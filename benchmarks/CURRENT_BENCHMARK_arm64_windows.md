# nvarray full benchmark (arm64, windows)

**2026-12-16 09:23 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1986/1997**
Median nvarray vs NumPy: **2.91× faster** · Average nvarray vs NumPy: **4.62× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: invert **NumPy wins** | 512 × 3, int64 | 470.0 | 1,370.0 | 2.91× slower |
| bitwise not **NumPy wins** | 1,024 elements | 418.0 | 909.2 | 2.18× slower |
| bitwise invert **NumPy wins** | 1,024 elements | 419.8 | 911.2 | 2.17× slower |
| invert **NumPy wins** | 1,024 elements | 419.3 | 897.2 | 2.14× slower |
| integer operator.invert **NumPy wins** | 1,024 elements, int64 | 446.8 | 880.0 | 1.97× slower |
| Arguments: array copy **NumPy wins** | 512 × 3, float64 | 100.0 | 110.0 | 1.10× slower |
| asarray **NumPy wins** | 3 elements | 77.0 | 81.5 | 1.06× slower |
| asarray **NumPy wins** | 1,024 elements | 77.0 | 81.5 | 1.06× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 76.5 | 80.0 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 76.5 | 79.5 | 1.04× slower |
| Array protocol: len | 3 int64 elements | 51.4 | 51.4 | same speed |
| Array protocol: len | 1,024 int64 elements | 51.4 | 51.3 | 1.00× faster |
| Array method: tolist | 3 elements | 100.2 | 99.6 | 1.01× faster |
| Array method: tobytes | 1,024 elements | 197.8 | 196.4 | 1.01× faster |
| Array method: tobytes | 3 elements | 81.4 | 78.7 | 1.03× faster |
| Array method: reshape | 1,024 elements | 137.4 | 129.2 | 1.06× faster |
| Arguments: array copy | 8 × 3, float64 | 100.0 | 90.0 | 1.11× faster |
| Arguments: asarray copy | 8 × 3, float64 | 100.0 | 90.0 | 1.11× faster |
| Arguments: asarray copy | 512 × 3, float64 | 100.0 | 90.0 | 1.11× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 55,615.0 | 49,871.5 | 1.12× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 50,584.0 | 45,292.0 | 1.12× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 112.5 | 100.5 | 1.12× faster |
| Array method: tolist.rows | 3 × 3 float64 | 156.0 | 138.0 | 1.13× faster |
| Array protocol: reversed | 3 int64 elements | 213.4 | 185.6 | 1.15× faster |
| Array method: transpose | 3 elements | 170.0 | 147.5 | 1.15× faster |
| Array method: tolist | 1,024 elements | 11,732.5 | 10,029.0 | 1.17× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,443.1 | 1,229.9 | 1.17× faster |
| Array method: transpose | 1,024 elements | 171.5 | 146.0 | 1.17× faster |
| Output reuse: isfinite | 512 × 3, float64 | 410.0 | 345.0 | 1.19× faster |
| Array method: reshape | 3 elements | 138.1 | 113.5 | 1.22× faster |
| Arguments: astype copy | 8 × 3, float64 | 110.0 | 90.0 | 1.22× faster |
| Arguments: astype copy | 512 × 3, float64 | 110.0 | 90.0 | 1.22× faster |
| Output reuse: isnan | 512 × 3, float64 | 430.0 | 350.0 | 1.23× faster |
| Array method: ravel | 3 elements | 97.5 | 79.3 | 1.23× faster |
| Array method: ravel | 1,024 elements | 97.7 | 79.1 | 1.24× faster |
| Output reuse: isinf | 512 × 3, float64 | 430.0 | 345.0 | 1.25× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 51,439.0 | 39,413.5 | 1.31× faster |
| float64 | scalar 1,024 | 104.5 | 79.0 | 1.32× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 46,913.0 | 35,421.0 | 1.32× faster |
| Output reuse: sqrt | 512 × 3, float64 | 770.0 | 580.0 | 1.33× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,641.9 | 1,233.6 | 1.33× faster |
| float64 | scalar 3 | 104.5 | 78.5 | 1.33× faster |
| mod | 3 elements | 270.7 | 201.7 | 1.34× faster |
| remainder | 3 elements | 270.2 | 201.0 | 1.34× faster |
| nvarray | 3 elements | 119.7 | 88.3 | 1.36× faster |
| zeros | 1,024 elements | 229.8 | 168.3 | 1.37× faster |
| zeros | 3 elements | 120.0 | 86.7 | 1.38× faster |
| iterable | 3 elements | 108.0 | 78.0 | 1.38× faster |
| iterable | 1,024 elements | 108.0 | 77.5 | 1.39× faster |
| Arguments: empty like shape | 8 × 3, float64 | 270.0 | 190.0 | 1.42× faster |
| empty | 3 elements | 119.9 | 84.1 | 1.43× faster |
| true divide | 3 elements | 248.7 | 172.9 | 1.44× faster |
| divide | 3 elements | 249.4 | 172.1 | 1.45× faster |
| nvarray | 1,024 elements | 230.1 | 158.6 | 1.45× faster |
| integer add | 1,024 elements, int64 | 461.9 | 317.9 | 1.45× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,810.0 | 3,950.0 | 1.47× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,815.0 | 3,950.0 | 1.47× faster |
| trunc | 3 elements | 248.0 | 168.0 | 1.48× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 300.0 | 200.0 | 1.50× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,284.2 | 1,514.7 | 1.51× faster |
| floor divide | 3 elements | 270.5 | 177.3 | 1.53× faster |
| frombuffer.writable | 3 elements | 161.5 | 104.5 | 1.55× faster |
| interp.periodic | 1,024 elements | 25,436.5 | 16,418.5 | 1.55× faster |
| Arguments: empty like shape | 512 × 3, float64 | 295.0 | 190.0 | 1.55× faster |
| empty | 1,024 elements | 141.4 | 91.0 | 1.55× faster |
| Output reuse: square | 8 × 3, float64 | 250.0 | 160.0 | 1.56× faster |
| integer operator.add | 1,024 elements, int64 | 478.9 | 306.0 | 1.57× faster |
| negative | 1,024 elements | 412.5 | 263.4 | 1.57× faster |
| sqrt | 1,024 elements | 610.5 | 389.3 | 1.57× faster |
| Output reuse: square | 512 × 3, float64 | 440.0 | 280.0 | 1.57× faster |
| integer add | 3 elements, int64 | 248.1 | 157.3 | 1.58× faster |
| abs | 1,024 elements | 416.3 | 263.2 | 1.58× faster |
| frombuffer.writable | 1,024 elements | 166.0 | 104.5 | 1.59× faster |
| array | 3 elements | 219.4 | 138.1 | 1.59× faster |
| fabs | 3 elements | 258.5 | 162.5 | 1.59× faster |
| absolute | 1,024 elements | 419.5 | 263.2 | 1.59× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,710.0 | 9,830.0 | 1.60× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 500.0 | 1.60× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 500.0 | 1.60× faster |
| ndim | 3 elements | 152.5 | 95.0 | 1.61× faster |
| Output reuse: exp | 8 × 3, float64 | 290.0 | 180.0 | 1.61× faster |
| empty like | 3 elements | 205.5 | 127.5 | 1.61× faster |
| ndim | 1,024 elements | 152.5 | 94.5 | 1.61× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,730.0 | 9,710.0 | 1.62× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,300.0 | 800.0 | 1.62× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,868.6 | 2,376.8 | 1.63× faster |
| Output reuse: rint | 512 × 3, float64 | 440.0 | 270.0 | 1.63× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,940.0 | 9,765.0 | 1.63× faster |
| integer minimum | 1,024 elements, int64 | 508.4 | 310.8 | 1.64× faster |
| integer maximum | 1,024 elements, int64 | 509.1 | 310.3 | 1.64× faster |
| left shift | 3 elements | 246.8 | 150.4 | 1.64× faster |
| sin out | 8 elements | 280.0 | 170.0 | 1.65× faster |
| integer subtract | 3 elements, int64 | 249.9 | 151.7 | 1.65× faster |
| Output reuse: radians | 8 × 3, float64 | 265.0 | 160.0 | 1.66× faster |
| right shift | 3 elements | 247.4 | 149.1 | 1.66× faster |
| integer multiply | 3 elements, int64 | 254.9 | 153.5 | 1.66× faster |
| Output reuse: clip | 512 × 3, float64 | 2,230.0 | 1,340.0 | 1.66× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| sqrt out | 512 elements | 450.0 | 270.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| Output reuse: log2 | 8 × 3, float64 | 300.0 | 180.0 | 1.67× faster |
| fromiter | 3 elements | 381.0 | 228.0 | 1.67× faster |
| Output reuse: divide | 512 × 3, float64 | 670.0 | 400.0 | 1.68× faster |
| integer not equal | 1,024 elements, int64 | 456.7 | 272.4 | 1.68× faster |
| frombuffer | 3 elements | 164.5 | 98.0 | 1.68× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,250.0 | 1.68× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,250.0 | 1.68× faster |
| frombuffer | 1,024 elements | 165.5 | 98.0 | 1.69× faster |
| integer floor divide | 3 elements, int64 | 251.1 | 148.4 | 1.69× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,100.0 | 650.0 | 1.69× faster |
| integer equal | 1,024 elements, int64 | 426.5 | 252.0 | 1.69× faster |
| arctan | 3 elements | 263.0 | 155.0 | 1.70× faster |
| Output reuse: maximum | 512 × 3, float64 | 900.0 | 530.0 | 1.70× faster |
| logical not | 1,024 elements | 665.0 | 391.0 | 1.70× faster |
| ones | 1,024 elements | 711.8 | 417.7 | 1.70× faster |
| Arguments: fromiter count | 8 Python integers | 495.0 | 290.0 | 1.71× faster |
| arcsin | 3 elements | 259.0 | 151.5 | 1.71× faster |
| integer less equal | 1,024 elements, int64 | 431.2 | 252.0 | 1.71× faster |
| Array method: copy | 3 elements | 163.9 | 95.7 | 1.71× faster |
| integer greater equal | 1,024 elements, int64 | 431.7 | 251.9 | 1.71× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 700.0 | 1.71× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 699.9 | 1.71× faster |
| integer pow | 3 elements, int64 | 250.8 | 146.2 | 1.72× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,390.0 | 810.0 | 1.72× faster |
| integer power | 3 elements, int64 | 250.4 | 145.9 | 1.72× faster |
| Output reuse: minimum | 512 × 3, float64 | 910.0 | 530.0 | 1.72× faster |
| arcsinh | 3 elements | 268.0 | 156.0 | 1.72× faster |
| integer less | 1,024 elements, int64 | 433.7 | 252.2 | 1.72× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 310.0 | 180.0 | 1.72× faster |
| Output reuse: log | 8 × 3, float64 | 310.0 | 180.0 | 1.72× faster |
| sinh | 3 elements | 261.0 | 151.5 | 1.72× faster |
| Array method: flatten | 3 elements | 165.1 | 95.6 | 1.73× faster |
| integer greater | 1,024 elements, int64 | 436.3 | 252.6 | 1.73× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,300.0 | 750.0 | 1.73× faster |
| Output reuse: degrees | 8 × 3, float64 | 260.0 | 150.0 | 1.73× faster |
| square | 3 elements | 255.0 | 147.0 | 1.73× faster |
| Output reuse: divmod | 8 × 3, float64 | 885.0 | 510.0 | 1.74× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,550.0 | 5,500.0 | 1.74× faster |
| Arguments: searchsorted right | 512 elements | 660.0 | 380.0 | 1.74× faster |
| Output reuse: arctan | 8 × 3, float64 | 330.0 | 190.0 | 1.74× faster |
| 3D vector component-wise division | pre-existing rows | 260.6 | 150.0 | 1.74× faster |
| rint | 3 elements | 252.0 | 145.0 | 1.74× faster |
| integer subtract | 1,024 elements, int64 | 469.0 | 269.8 | 1.74× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,515.0 | 870.0 | 1.74× faster |
| logical xor | 3 elements | 248.2 | 142.1 | 1.75× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 560.0 | 320.0 | 1.75× faster |
| bitwise and | 1,024 elements | 463.3 | 264.4 | 1.75× faster |
| 2D vector component-wise division | pre-existing rows | 258.0 | 147.2 | 1.75× faster |
| deg2rad | 3 elements | 226.0 | 128.8 | 1.75× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,300.0 | 5,300.0 | 1.75× faster |
| radians | 3 elements | 226.6 | 129.0 | 1.76× faster |
| copysign | 1,024 elements | 712.5 | 405.5 | 1.76× faster |
| Output reuse: trunc | 512 × 3, float64 | 440.0 | 250.0 | 1.76× faster |
| bitwise or | 3 elements | 249.4 | 141.7 | 1.76× faster |
| bitwise and | 3 elements | 249.1 | 141.5 | 1.76× faster |
| subtract | 1,024 elements | 479.3 | 272.1 | 1.76× faster |
| Output reuse: amax | 512 × 3, float64 | 9,290.0 | 5,270.0 | 1.76× faster |
| bitwise xor | 3 elements | 249.3 | 141.4 | 1.76× faster |
| Array protocol: unpickle | 3 int64 elements | 2,002.1 | 1,133.0 | 1.77× faster |
| bitwise xor | 1,024 elements | 462.8 | 261.9 | 1.77× faster |
| multiply | 1,024 elements | 481.5 | 271.3 | 1.77× faster |
| Output reuse: expm1 | 8 × 3, float64 | 320.0 | 180.0 | 1.78× faster |
| bitwise or | 1,024 elements | 464.6 | 260.8 | 1.78× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 330.0 | 185.0 | 1.78× faster |
| add | 1,024 elements | 491.1 | 275.2 | 1.78× faster |
| expm1 | 3 elements | 257.5 | 144.0 | 1.79× faster |
| Output reuse: tan | 512 × 3, float64 | 4,560.0 | 2,550.0 | 1.79× faster |
| exp | 3 elements | 258.5 | 144.5 | 1.79× faster |
| Output reuse: arcsin | 8 × 3, float64 | 340.0 | 190.0 | 1.79× faster |
| logical or | 3 elements | 252.2 | 140.8 | 1.79× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,150.0 | 1,200.0 | 1.79× faster |
| integer not equal | 3 elements, int64 | 249.0 | 138.6 | 1.80× faster |
| integer equal | 3 elements, int64 | 248.9 | 138.4 | 1.80× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 500.0 | 1.80× faster |
| Array method: astype | 3 elements | 202.5 | 112.5 | 1.80× faster |
| Output reuse: sinh | 8 × 3, float64 | 360.0 | 200.0 | 1.80× faster |
| Output reuse: floor | 512 × 3, float64 | 450.0 | 250.0 | 1.80× faster |
| Output reuse: ceil | 512 × 3, float64 | 450.0 | 250.0 | 1.80× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 499.9 | 1.80× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 900.0 | 499.9 | 1.80× faster |
| size | 3 elements | 183.0 | 101.5 | 1.80× faster |
| floor divide | 1,024 elements | 7,463.1 | 4,136.9 | 1.80× faster |
| integer mod | 3 elements, int64 | 251.3 | 139.2 | 1.81× faster |
| log1p | 3 elements | 267.0 | 147.5 | 1.81× faster |
| integer less equal | 3 elements, int64 | 250.7 | 138.3 | 1.81× faster |
| integer remainder | 3 elements, int64 | 252.3 | 139.1 | 1.81× faster |
| integer greater | 3 elements, int64 | 254.4 | 140.2 | 1.81× faster |
| integer less | 3 elements, int64 | 251.5 | 138.4 | 1.82× faster |
| Output reuse: signbit | 512 × 3, float64 | 400.0 | 220.0 | 1.82× faster |
| integer operator.not equal | 1,024 elements, int64 | 469.9 | 257.6 | 1.82× faster |
| log2 | 3 elements | 254.5 | 139.5 | 1.82× faster |
| trunc | 1,024 elements | 451.0 | 247.0 | 1.83× faster |
| size | 1,024 elements | 184.5 | 101.0 | 1.83× faster |
| Array method: prod | 1,024 elements | 1,691.0 | 925.0 | 1.83× faster |
| full | 1,024 elements | 663.0 | 362.5 | 1.83× faster |
| fmin | 1,024 elements | 532.5 | 291.0 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,100.0 | 600.0 | 1.83× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 550.0 | 300.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| Output reuse: abs | 512 × 3, float64 | 440.0 | 240.0 | 1.83× faster |
| greater | 3 elements | 258.5 | 140.6 | 1.84× faster |
| not equal | 3 elements | 256.4 | 139.4 | 1.84× faster |
| less | 3 elements | 255.5 | 138.6 | 1.84× faster |
| log | 3 elements | 254.5 | 138.0 | 1.84× faster |
| integer greater equal | 3 elements, int64 | 255.5 | 138.4 | 1.85× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| equal | 3 elements | 257.0 | 139.1 | 1.85× faster |
| arctan2 | 3 elements | 269.1 | 145.6 | 1.85× faster |
| log10 | 3 elements | 268.0 | 145.0 | 1.85× faster |
| operator.divmod | 3 elements | 583.5 | 315.5 | 1.85× faster |
| degrees | 3 elements | 227.7 | 123.0 | 1.85× faster |
| Output reuse: greater equal | 512 × 3, float64 | 760.0 | 410.0 | 1.85× faster |
| Output reuse: not equal | 512 × 3, float64 | 780.0 | 420.0 | 1.86× faster |
| copysign | 3 elements | 276.0 | 148.0 | 1.86× faster |
| greater equal | 3 elements | 258.6 | 138.5 | 1.87× faster |
| integer divmod | 3 elements, int64 | 561.6 | 300.6 | 1.87× faster |
| rad2deg | 3 elements | 230.3 | 123.2 | 1.87× faster |
| less equal | 3 elements | 259.4 | 138.7 | 1.87× faster |
| isnan | 1,024 elements | 427.0 | 228.0 | 1.87× faster |
| unique: return counts | 512 elements | 7,250.0 | 3,870.0 | 1.87× faster |
| Output reuse: floor divide | 8 × 3, float64 | 600.0 | 320.0 | 1.88× faster |
| Output reuse: negative | 512 × 3, float64 | 450.0 | 240.0 | 1.88× faster |
| Output reuse: amin | 512 × 3, float64 | 9,300.0 | 4,960.0 | 1.88× faster |
| Array method: copy | 1,024 elements | 335.5 | 178.8 | 1.88× faster |
| Output reuse: equal | 512 × 3, float64 | 770.0 | 410.0 | 1.88× faster |
| Output reuse: less | 512 × 3, float64 | 770.0 | 410.0 | 1.88× faster |
| Output reuse: less equal | 512 × 3, float64 | 770.0 | 410.0 | 1.88× faster |
| Output reuse: greater | 512 × 3, float64 | 770.0 | 410.0 | 1.88× faster |
| integer operator.equal | 1,024 elements, int64 | 446.1 | 237.4 | 1.88× faster |
| nanmax | 1,024 elements, finite/NaN | 1,743.5 | 926.0 | 1.88× faster |
| isscalar | 1,024 elements | 434.0 | 230.5 | 1.88× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,800.0 | 5,200.0 | 1.88× faster |
| integer operator.add | 3 elements, int64 | 261.4 | 138.6 | 1.89× faster |
| in-place floor divide | 1,024 elements | 1,700.0 | 900.0 | 1.89× faster |
| integer operator.greater equal | 1,024 elements, int64 | 448.3 | 237.1 | 1.89× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,400.0 | 5,500.0 | 1.89× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,080.0 | 1,100.0 | 1.89× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,500.0 | 5,550.0 | 1.89× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,650.0 | 1,400.0 | 1.89× faster |
| integer operator.less equal | 1,024 elements, int64 | 449.5 | 237.3 | 1.89× faster |
| Output reuse: log1p | 8 × 3, float64 | 360.0 | 190.0 | 1.89× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 950.0 | 500.0 | 1.90× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 950.0 | 500.0 | 1.90× faster |
| fmin.different | 1,024 elements | 504.5 | 265.5 | 1.90× faster |
| integer operator.less | 1,024 elements, int64 | 449.3 | 236.4 | 1.90× faster |
| isinf | 1,024 elements | 437.5 | 230.0 | 1.90× faster |
| logical and | 3 elements | 253.6 | 133.1 | 1.91× faster |
| nanmin | 1,024 elements, finite/NaN | 1,765.5 | 925.0 | 1.91× faster |
| integer operator.greater | 1,024 elements, int64 | 451.1 | 236.3 | 1.91× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,750.0 | 5,100.0 | 1.91× faster |
| integer operator.subtract | 1,024 elements, int64 | 483.2 | 252.5 | 1.91× faster |
| true divide | 1,024 elements | 488.6 | 255.1 | 1.92× faster |
| isscalar | 3 elements | 442.5 | 231.0 | 1.92× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,200.0 | 1.92× faster |
| Arguments: astype dtype | 8 × 3, float64 | 230.0 | 120.0 | 1.92× faster |
| sqrt out | 8 elements | 240.0 | 125.0 | 1.92× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 980.0 | 510.0 | 1.92× faster |
| divide | 1,024 elements | 490.9 | 255.3 | 1.92× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| Output reuse: power | 512 × 3, float64 | 10,120.0 | 5,260.0 | 1.92× faster |
| hypot | 3 elements | 252.1 | 131.0 | 1.92× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,400.0 | 1.93× faster |
| operator.xor | 1,024 elements | 474.5 | 245.5 | 1.93× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 910.0 | 470.0 | 1.94× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,500.0 | 4,900.0 | 1.94× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,500.0 | 4,900.0 | 1.94× faster |
| divmod | 1,024 elements | 7,908.7 | 4,076.1 | 1.94× faster |
| Output reuse: sign | 512 × 3, float64 | 990.0 | 510.0 | 1.94× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,100.0 | 5,200.0 | 1.94× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,515.0 | 780.0 | 1.94× faster |
| operator.left shift | 3 elements | 259.3 | 133.5 | 1.94× faster |
| Output reuse: log10 | 8 × 3, float64 | 350.0 | 180.0 | 1.94× faster |
| square | 1,024 elements | 451.5 | 232.0 | 1.95× faster |
| logical and | 1,024 elements | 1,000.9 | 514.0 | 1.95× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 481.2 | 246.7 | 1.95× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,150.0 | 5,200.0 | 1.95× faster |
| minimum | 1,024 elements | 490.6 | 251.0 | 1.95× faster |
| maximum | 1,024 elements | 486.5 | 248.3 | 1.96× faster |
| Output reuse: concatenate | 8 × 3, float64 | 550.0 | 280.0 | 1.96× faster |
| Output reuse: vecdot | 8 × 3, float64 | 570.0 | 290.0 | 1.97× faster |
| integer operator.subtract | 3 elements, int64 | 263.7 | 134.1 | 1.97× faster |
| Output reuse: copysign | 512 × 3, float64 | 955.0 | 485.0 | 1.97× faster |
| right shift | 1,024 elements | 520.7 | 264.3 | 1.97× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 485.0 | 246.1 | 1.97× faster |
| Array method: flatten | 1,024 elements | 353.4 | 179.1 | 1.97× faster |
| operator.right shift | 3 elements | 259.4 | 131.4 | 1.97× faster |
| operator.floordiv | 3 elements | 263.4 | 133.3 | 1.98× faster |
| concatenate | 3 elements | 413.5 | 209.0 | 1.98× faster |
| integer operator.multiply | 3 elements, int64 | 266.8 | 134.2 | 1.99× faster |
| integer maximum | 3 elements, int64 | 246.8 | 123.7 | 2.00× faster |
| integer multiply | 1,024 elements, int64 | 777.1 | 389.2 | 2.00× faster |
| integer minimum | 3 elements, int64 | 248.0 | 124.2 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 600.0 | 300.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,350.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,250.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,150.0 | 2.00× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 300.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 300.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,250.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 300.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,250.0 | 2.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 700.0 | 350.0 | 2.00× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 250.0 | 2.00× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 8,400.0 | 4,200.0 | 2.00× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,240.0 | 620.0 | 2.00× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 450.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 300.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 500.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 550.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 400.0 | 200.0 | 2.00× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 400.0 | 200.0 | 2.00× faster |
| Output reuse: rint | 8 × 3, float64 | 240.0 | 120.0 | 2.00× faster |
| Output reuse: sign | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: logical not | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| fmax | 1,024 elements | 531.0 | 264.5 | 2.01× faster |
| squeeze | 1 × 16 × 64 | 240.0 | 119.5 | 2.01× faster |
| full like | 1,024 elements | 807.5 | 402.0 | 2.01× faster |
| Array protocol: pickle | 3 int64 elements | 3,121.4 | 1,552.7 | 2.01× faster |
| around.decimals | 3 elements | 1,499.0 | 744.5 | 2.01× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,140.0 | 1,550.0 | 2.03× faster |
| rint | 1,024 elements | 450.5 | 222.0 | 2.03× faster |
| isfinite | 1,024 elements | 422.5 | 208.0 | 2.03× faster |
| integer operator.power | 3 elements, int64 | 262.1 | 128.6 | 2.04× faster |
| round.decimals | 3 elements | 1,486.0 | 728.0 | 2.04× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,450.0 | 1,200.0 | 2.04× faster |
| Output reuse: sqrt | 8 × 3, float64 | 245.0 | 120.0 | 2.04× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,920.0 | 940.0 | 2.04× faster |
| integer operator.bitwise and | 3 elements, int64 | 260.5 | 127.5 | 2.04× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,250.0 | 1,100.0 | 2.05× faster |
| sin | 3 elements | 238.5 | 116.3 | 2.05× faster |
| Array method: max | 1,024 elements | 497.4 | 241.9 | 2.06× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 330.0 | 160.0 | 2.06× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 320.0 | 155.0 | 2.06× faster |
| left shift | 1,024 elements | 506.7 | 245.2 | 2.07× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,200.0 | 3,000.0 | 2.07× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,350.0 | 1,620.0 | 2.07× faster |
| integer operator.bitwise or | 3 elements, int64 | 261.2 | 126.2 | 2.07× faster |
| minimum | 3 elements | 253.9 | 122.6 | 2.07× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 11,600.0 | 5,600.0 | 2.07× faster |
| Output reuse: cos | 8 × 3, float64 | 290.0 | 140.0 | 2.07× faster |
| operator.xor | 3 elements | 261.4 | 126.0 | 2.07× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 8,300.0 | 4,000.0 | 2.08× faster |
| shape | 3 elements | 165.0 | 79.5 | 2.08× faster |
| arccos | 3 elements | 236.2 | 113.8 | 2.08× faster |
| isinf | 3 elements | 259.5 | 125.0 | 2.08× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 810.0 | 390.0 | 2.08× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 810.0 | 390.0 | 2.08× faster |
| Output reuse: fmax | 512 × 3, float64 | 810.0 | 390.0 | 2.08× faster |
| Output reuse: fmin | 512 × 3, float64 | 810.0 | 390.0 | 2.08× faster |
| Array method: min | 1,024 elements | 503.5 | 242.4 | 2.08× faster |
| Arguments: bincount weights | 512 elements | 1,070.0 | 515.0 | 2.08× faster |
| result type | 1,024 elements | 143.2 | 68.9 | 2.08× faster |
| result type | 3 elements | 143.3 | 68.9 | 2.08× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| linspace: dtype=float64 | 512 samples | 3,250.0 | 1,560.0 | 2.08× faster |
| Output reuse: positive | 8 × 3, float64 | 250.0 | 120.0 | 2.08× faster |
| Output reuse: floor | 8 × 3, float64 | 250.0 | 120.0 | 2.08× faster |
| Output reuse: ceil | 8 × 3, float64 | 250.0 | 120.0 | 2.08× faster |
| Output reuse: arccos | 512 × 3, float64 | 5,480.0 | 2,625.0 | 2.09× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11,300.0 | 5,400.0 | 2.09× faster |
| maximum | 3 elements | 255.1 | 121.9 | 2.09× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 240.7 | 115.0 | 2.09× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 6,500.0 | 3,100.0 | 2.10× faster |
| operator.right shift | 1,024 elements | 534.5 | 254.4 | 2.10× faster |
| cos | 3 elements | 232.8 | 110.7 | 2.10× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 610.0 | 290.0 | 2.10× faster |
| integer operator.remainder | 3 elements, int64 | 262.5 | 124.7 | 2.11× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 970.0 | 460.0 | 2.11× faster |
| integer operator.multiply | 1,024 elements, int64 | 783.0 | 371.3 | 2.11× faster |
| signbit | 1,024 elements | 406.5 | 192.5 | 2.11× faster |
| shape | 1,024 elements | 165.0 | 78.0 | 2.12× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 6,800.0 | 3,200.0 | 2.12× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 850.0 | 400.0 | 2.12× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 850.0 | 400.0 | 2.12× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 850.0 | 400.0 | 2.12× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 850.0 | 400.0 | 2.12× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 850.0 | 400.0 | 2.12× faster |
| Output reuse: isfinite | 8 × 3, float64 | 255.0 | 120.0 | 2.12× faster |
| isnan | 3 elements | 260.5 | 122.5 | 2.13× faster |
| ones like | 1,024 elements | 949.0 | 446.0 | 2.13× faster |
| Output reuse: divmod | 512 × 3, float64 | 12,790.0 | 6,010.0 | 2.13× faster |
| where(condition): 1d | 512 elements | 1,150.0 | 540.0 | 2.13× faster |
| Output reuse: floor divide | 512 × 3, float64 | 12,525.0 | 5,860.0 | 2.14× faster |
| concatenate | 1,024 elements | 844.5 | 394.5 | 2.14× faster |
| integer operator.equal | 3 elements, int64 | 262.7 | 122.7 | 2.14× faster |
| where(condition): 2d | 8 × 2 | 450.0 | 210.0 | 2.14× faster |
| tan | 1,024 elements | 3,701.5 | 1,724.8 | 2.15× faster |
| integer operator.not equal | 3 elements, int64 | 263.9 | 122.8 | 2.15× faster |
| expm1 | 1,024 elements | 2,954.5 | 1,373.5 | 2.15× faster |
| Arguments: full like shape | 512 × 3, float64 | 990.0 | 460.0 | 2.15× faster |
| integer negative | 3 elements, int64 | 229.1 | 106.4 | 2.15× faster |
| Output reuse: exp | 512 × 3, float64 | 3,230.0 | 1,500.0 | 2.15× faster |
| tan | 3 elements | 237.3 | 110.2 | 2.15× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,300.0 | 2.15× faster |
| where(condition): 1d | 8 elements | 280.0 | 130.0 | 2.15× faster |
| copy | 1,024 elements | 509.5 | 236.0 | 2.16× faster |
| Output reuse: power | 8 × 3, float64 | 540.0 | 250.0 | 2.16× faster |
| signbit | 3 elements | 261.5 | 121.0 | 2.16× faster |
| integer operator.less equal | 3 elements, int64 | 265.7 | 122.7 | 2.17× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 650.0 | 300.0 | 2.17× faster |
| Output reuse: abs | 8 × 3, float64 | 260.0 | 120.0 | 2.17× faster |
| Output reuse: negative | 8 × 3, float64 | 260.0 | 120.0 | 2.17× faster |
| Output reuse: isinf | 8 × 3, float64 | 260.0 | 120.0 | 2.17× faster |
| Output reuse: invert | 8 × 3, int64 | 260.0 | 120.0 | 2.17× faster |
| operator.left shift | 1,024 elements | 510.9 | 235.3 | 2.17× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,250.0 | 1,035.0 | 2.17× faster |
| integer operator.less | 3 elements, int64 | 268.9 | 123.6 | 2.18× faster |
| exp | 1,024 elements | 2,303.0 | 1,058.5 | 2.18× faster |
| integer operator.greater equal | 3 elements, int64 | 267.2 | 122.8 | 2.18× faster |
| integer negative | 1,024 elements, int64 | 409.0 | 187.8 | 2.18× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,050.0 | 1,400.0 | 2.18× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 8,500.0 | 3,900.0 | 2.18× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,100.0 | 2.18× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 8,300.0 | 3,800.0 | 2.18× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 765.0 | 350.0 | 2.19× faster |
| bitwise not | 3 elements | 231.7 | 106.0 | 2.19× faster |
| integer operator.greater | 3 elements, int64 | 270.2 | 123.6 | 2.19× faster |
| not equal | 1,024 elements | 589.1 | 269.3 | 2.19× faster |
| Output reuse: arccos | 8 × 3, float64 | 340.0 | 155.0 | 2.19× faster |
| copy | 3 elements | 332.0 | 151.0 | 2.20× faster |
| integer absolute | 1,024 elements, int64 | 418.6 | 190.3 | 2.20× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 990.0 | 450.0 | 2.20× faster |
| Output reuse: tan | 8 × 3, float64 | 330.0 | 150.0 | 2.20× faster |
| isfinite | 3 elements | 270.0 | 122.5 | 2.20× faster |
| invert | 3 elements | 233.1 | 105.7 | 2.21× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,400.0 | 2.21× faster |
| Output reuse: add | 512 × 3, float64 | 620.0 | 280.0 | 2.21× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,020.0 | 460.0 | 2.22× faster |
| bitwise invert | 3 elements | 235.5 | 106.0 | 2.22× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,900.0 | 1,300.0 | 2.23× faster |
| fmin | 3 elements | 290.0 | 130.0 | 2.23× faster |
| transpose | 1 × 3 | 274.5 | 123.0 | 2.23× faster |
| integer abs | 1,024 elements, int64 | 424.8 | 190.3 | 2.23× faster |
| ceil | 1,024 elements | 412.3 | 184.7 | 2.23× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,800.0 | 1,700.0 | 2.24× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 1,700.0 | 2.24× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,900.0 | 850.0 | 2.24× faster |
| floor | 1,024 elements | 411.1 | 183.9 | 2.24× faster |
| sign | 3 elements | 236.2 | 105.6 | 2.24× faster |
| integer positive | 3 elements, int64 | 228.5 | 102.1 | 2.24× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,250.0 | 2.24× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,010.0 | 450.0 | 2.24× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,425.0 | 1,970.0 | 2.25× faster |
| arctan | 1,024 elements | 3,585.0 | 1,593.5 | 2.25× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 400.0 | 2.25× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 360.0 | 160.0 | 2.25× faster |
| Arguments: transpose axes | 512 × 3, float64 | 360.0 | 160.0 | 2.25× faster |
| Output reuse: sin | 8 × 3, float64 | 315.0 | 140.0 | 2.25× faster |
| integer abs | 3 elements, int64 | 231.1 | 102.7 | 2.25× faster |
| reshape | 1,024 elements | 437.0 | 194.0 | 2.25× faster |
| unravel index | 3 elements | 503.5 | 223.5 | 2.25× faster |
| fmax | 3 elements | 294.0 | 130.5 | 2.25× faster |
| integer positive | 1,024 elements, int64 | 414.0 | 183.3 | 2.26× faster |
| Output reuse: isnan | 8 × 3, float64 | 260.0 | 115.0 | 2.26× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,190.0 | 2,290.0 | 2.27× faster |
| integer absolute | 3 elements, int64 | 232.9 | 102.7 | 2.27× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,000.0 | 4,400.0 | 2.27× faster |
| Output reuse: trunc | 8 × 3, float64 | 250.0 | 110.0 | 2.27× faster |
| Output reuse: signbit | 8 × 3, float64 | 250.0 | 110.0 | 2.27× faster |
| Arguments: interp period | 512 elements | 10,730.0 | 4,720.0 | 2.27× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,050.0 | 4,400.0 | 2.28× faster |
| positive | 3 elements | 231.5 | 101.3 | 2.29× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,600.0 | 700.0 | 2.29× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,600.0 | 700.0 | 2.29× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,050.0 | 2.29× faster |
| Output reuse: multiply | 512 × 3, float64 | 640.0 | 280.0 | 2.29× faster |
| Output reuse: cos | 512 × 3, float64 | 4,170.0 | 1,820.0 | 2.29× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 550.0 | 240.0 | 2.29× faster |
| Output reuse: divide | 8 × 3, float64 | 390.0 | 170.0 | 2.29× faster |
| around.decimals | 1,024 elements | 2,123.5 | 925.5 | 2.29× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,000.0 | 2.30× faster |
| cos | 1,024 elements | 2,837.5 | 1,231.0 | 2.31× faster |
| bool | scalar 1,024 | 177.5 | 77.0 | 2.31× faster |
| bincount | 3 elements | 270.0 | 117.0 | 2.31× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 4,800.0 | 2.31× faster |
| Arguments: transpose axes | 8 × 3, float64 | 370.0 | 160.0 | 2.31× faster |
| Arguments: bincount weights | 8 elements | 370.0 | 160.0 | 2.31× faster |
| transpose | 16 × 64 | 283.5 | 122.5 | 2.31× faster |
| Array method: all | 1,024 elements | 1,127.2 | 487.0 | 2.31× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 300.0 | 129.5 | 2.32× faster |
| indices | 32 × 32 | 2,321.0 | 1,000.0 | 2.32× faster |
| linspace: retstep=True | 512 samples | 3,045.0 | 1,310.0 | 2.32× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,400.0 | 4,900.0 | 2.33× faster |
| bool | scalar 3 | 180.5 | 77.5 | 2.33× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,600.0 | 2,400.0 | 2.33× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,600.0 | 2,400.0 | 2.33× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 900.0 | 2.33× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 900.0 | 2.33× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 700.0 | 300.0 | 2.33× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 700.0 | 300.0 | 2.33× faster |
| Output reuse: fabs | 8 × 3, float64 | 280.0 | 120.0 | 2.33× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,200.0 | 6,500.0 | 2.34× faster |
| arange | 1,024 elements | 446.1 | 189.9 | 2.35× faster |
| sqrt | 3 elements | 223.9 | 95.2 | 2.35× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,350.0 | 5,250.0 | 2.35× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 400.0 | 170.0 | 2.35× faster |
| frombuffer.offset | 3 elements | 326.0 | 138.5 | 2.35× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,300.0 | 6,500.0 | 2.35× faster |
| count nonzero | 3 elements | 218.0 | 92.5 | 2.36× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,300.0 | 1,400.0 | 2.36× faster |
| less equal | 1,024 elements | 582.9 | 247.1 | 2.36× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,350.0 | 6,500.0 | 2.36× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,850.0 | 2,900.0 | 2.36× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,600.0 | 1,100.0 | 2.36× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 390.0 | 165.0 | 2.36× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,700.0 | 4,100.0 | 2.37× faster |
| greater equal | 1,024 elements | 585.8 | 247.6 | 2.37× faster |
| greater | 1,024 elements | 586.3 | 247.7 | 2.37× faster |
| Output reuse: subtract | 512 × 3, float64 | 640.0 | 270.0 | 2.37× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 5,100.0 | 2.37× faster |
| less | 1,024 elements | 586.1 | 246.9 | 2.37× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 950.0 | 400.0 | 2.38× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 950.0 | 400.0 | 2.38× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,500.0 | 5,260.0 | 2.38× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,450.0 | 6,500.0 | 2.38× faster |
| prod | 1,024 elements | 2,135.5 | 898.0 | 2.38× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,300.0 | 4,750.0 | 2.38× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,000.0 | 6,300.0 | 2.38× faster |
| equal | 1,024 elements | 587.9 | 246.7 | 2.38× faster |
| abs | 3 elements | 233.9 | 98.1 | 2.38× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,100.0 | 4,650.0 | 2.39× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 14,800.0 | 6,200.0 | 2.39× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,800.0 | 4,100.0 | 2.39× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,000.0 | 4,600.0 | 2.39× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 11,500.0 | 4,800.0 | 2.40× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 9,350.0 | 3,900.0 | 2.40× faster |
| round.decimals | 1,024 elements | 2,149.5 | 896.5 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 600.0 | 250.0 | 2.40× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 14,900.0 | 6,200.0 | 2.40× faster |
| 3D vector absolute value | pre-existing rows | 235.6 | 98.0 | 2.40× faster |
| negative | 3 elements | 233.8 | 97.0 | 2.41× faster |
| integer operator.negative | 1,024 elements, int64 | 437.0 | 181.2 | 2.41× faster |
| column stack | 1,024 elements | 2,223.0 | 921.0 | 2.41× faster |
| linspace: dtype=bool | 512 samples | 3,720.0 | 1,540.0 | 2.42× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,900.0 | 1,200.0 | 2.42× faster |
| Array method: max | 3 elements | 376.8 | 155.8 | 2.42× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,000.0 | 6,200.0 | 2.42× faster |
| ceil | 3 elements | 230.3 | 95.1 | 2.42× faster |
| 2D vector absolute value | pre-existing rows | 235.5 | 97.2 | 2.42× faster |
| absolute | 3 elements | 237.8 | 98.1 | 2.42× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 850.0 | 350.0 | 2.43× faster |
| Array method: min | 3 elements | 374.0 | 154.0 | 2.43× faster |
| arccos | 1,024 elements | 4,302.7 | 1,771.0 | 2.43× faster |
| arange | 3 elements | 261.3 | 107.5 | 2.43× faster |
| arcsin | 1,024 elements | 4,211.0 | 1,732.0 | 2.43× faster |
| Output reuse: sum | 512 × 3, float64 | 4,065.0 | 1,670.0 | 2.43× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,600.0 | 2,300.0 | 2.43× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,600.0 | 2,300.0 | 2.43× faster |
| Output reuse: add | 8 × 3, float64 | 390.0 | 160.0 | 2.44× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| Arguments: index range | 512 × 3, float64 | 17,120.0 | 7,000.0 | 2.45× faster |
| nonzero | 3 elements | 390.5 | 159.5 | 2.45× faster |
| integer divmod | 1,024 elements, int64 | 1,910.5 | 780.0 | 2.45× faster |
| pow | 1,024 elements | 6,834.4 | 2,787.8 | 2.45× faster |
| power | 1,024 elements | 6,840.8 | 2,788.3 | 2.45× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,160.0 | 2,510.0 | 2.45× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,100.0 | 2.45× faster |
| Arguments: tobytes order | 8 × 3, float64 | 270.0 | 110.0 | 2.45× faster |
| pow | 3 elements | 274.7 | 111.9 | 2.45× faster |
| power | 3 elements | 274.5 | 111.8 | 2.46× faster |
| logical not | 3 elements | 232.3 | 94.3 | 2.46× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,295.0 | 930.0 | 2.47× faster |
| where | 1,024 elements | 1,103.9 | 447.3 | 2.47× faster |
| operator.divmod | 1,024 elements | 1,978.9 | 801.7 | 2.47× faster |
| Output reuse: fmin | 8 × 3, float64 | 395.0 | 160.0 | 2.47× faster |
| fmin.different | 3 elements | 258.5 | 104.5 | 2.47× faster |
| integer operator.positive | 1,024 elements, int64 | 441.9 | 178.5 | 2.48× faster |
| integer operator.absolute | 1,024 elements, int64 | 452.3 | 182.7 | 2.48× faster |
| reshape | 3 elements | 440.0 | 177.5 | 2.48× faster |
| frombuffer.offset | 1,024 elements | 343.5 | 138.0 | 2.49× faster |
| isclose | 1,024 elements | 10,750.0 | 4,315.5 | 2.49× faster |
| normalize | 1,024 elements | 1,896.2 | 761.0 | 2.49× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,500.0 | 1,400.0 | 2.50× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,500.0 | 2,600.0 | 2.50× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,500.0 | 2,600.0 | 2.50× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 300.0 | 2.50× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 300.0 | 2.50× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 300.0 | 2.50× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 300.0 | 2.50× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 300.0 | 2.50× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 750.0 | 300.0 | 2.50× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 750.0 | 300.0 | 2.50× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 750.0 | 300.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 500.0 | 200.0 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,000.0 | 800.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 500.0 | 200.0 | 2.50× faster |
| in-place mod | 3 elements | 500.0 | 200.0 | 2.50× faster |
| in-place bitwise or | 3 elements | 500.0 | 200.0 | 2.50× faster |
| in-place bitwise xor | 3 elements | 500.0 | 200.0 | 2.50× faster |
| Output reuse: multiply | 8 × 3, float64 | 400.0 | 160.0 | 2.50× faster |
| Output reuse: fmax | 8 × 3, float64 | 400.0 | 160.0 | 2.50× faster |
| floor | 3 elements | 233.7 | 93.3 | 2.50× faster |
| fliplr | 3 elements | 261.5 | 104.0 | 2.51× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,800.0 | 2,700.0 | 2.52× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,800.0 | 2,700.0 | 2.52× faster |
| mod | 1,024 elements | 7,471.3 | 2,958.2 | 2.53× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,400.0 | 950.0 | 2.53× faster |
| fliplr | 1,024 elements | 261.5 | 103.5 | 2.53× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,100.0 | 3,600.0 | 2.53× faster |
| Output reuse: left shift | 512 × 3, int64 | 670.0 | 265.0 | 2.53× faster |
| diagonal | 1 × 3 | 454.0 | 179.0 | 2.54× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 660.0 | 260.0 | 2.54× faster |
| Output reuse: remainder | 8 × 3, float64 | 610.0 | 240.0 | 2.54× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,230.0 | 1,270.0 | 2.54× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| remainder | 1,024 elements | 7,501.5 | 2,946.5 | 2.55× faster |
| Arguments: reshape copy | 512 × 3, float64 | 970.0 | 380.0 | 2.55× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,540.0 | 995.0 | 2.55× faster |
| integer operator.negative | 3 elements, int64 | 254.3 | 99.6 | 2.55× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 900.0 | 2.56× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 900.0 | 2.56× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 900.0 | 2.56× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 665.0 | 260.0 | 2.56× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,050.0 | 800.0 | 2.56× faster |
| multiply | 3 elements | 250.3 | 97.4 | 2.57× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,400.0 | 2.57× faster |
| add | 3 elements | 257.9 | 100.2 | 2.57× faster |
| atleast 1d | 1,024 elements | 228.0 | 88.5 | 2.58× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 670.0 | 260.0 | 2.58× faster |
| Output reuse: right shift | 512 × 3, int64 | 670.0 | 260.0 | 2.58× faster |
| sum method: out | 8 × 4 × 3, float64 | 980.0 | 380.0 | 2.58× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,200.0 | 2.58× faster |
| subtract | 3 elements | 248.9 | 96.3 | 2.58× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,850.0 | 2,650.0 | 2.58× faster |
| diagonal | 32 × 32 | 461.5 | 178.0 | 2.59× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,060.0 | 1,180.0 | 2.59× faster |
| linspace: dtype=int64 | 512 samples | 4,060.0 | 1,565.0 | 2.59× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,500.0 | 2,500.0 | 2.60× faster |
| Output reuse: subtract | 8 × 3, float64 | 390.0 | 150.0 | 2.60× faster |
| Output reuse: copysign | 8 × 3, float64 | 390.0 | 150.0 | 2.60× faster |
| integer operator.invert | 3 elements, int64 | 258.8 | 99.5 | 2.60× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,650.0 | 1,400.0 | 2.61× faster |
| atleast 1d | 3 elements | 229.5 | 88.0 | 2.61× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,000.0 | 2,300.0 | 2.61× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,000.0 | 2,300.0 | 2.61× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,150.0 | 1,200.0 | 2.62× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,150.0 | 1,200.0 | 2.62× faster |
| integer pow | 1,024 elements, int64 | 1,297.6 | 494.1 | 2.63× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,050.0 | 2,300.0 | 2.63× faster |
| Output reuse: sin | 512 × 3, float64 | 4,530.0 | 1,720.0 | 2.63× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,900.0 | 1,100.0 | 2.64× faster |
| integer power | 1,024 elements, int64 | 1,295.0 | 491.0 | 2.64× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 509.1 | 192.8 | 2.64× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,700.0 | 1,400.0 | 2.64× faster |
| intp | scalar 1,024 | 198.5 | 75.0 | 2.65× faster |
| diag | 32 elements | 967.5 | 365.5 | 2.65× faster |
| divmod | 3 elements | 582.1 | 219.7 | 2.65× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,650.0 | 999.9 | 2.65× faster |
| int64 | scalar 3 | 199.0 | 75.0 | 2.65× faster |
| atleast 2d | 1,024 elements | 401.0 | 151.0 | 2.66× faster |
| integer floor divide | 1,024 elements, int64 | 1,399.5 | 526.3 | 2.66× faster |
| intp | scalar 3 | 198.5 | 74.5 | 2.66× faster |
| variable-count repeat | 8 elements, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 750.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,800.0 | 2,550.0 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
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
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| in-place power | 1,024 elements | 800.0 | 300.0 | 2.67× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 15,000.0 | 5,600.0 | 2.68× faster |
| atleast 2d | 3 elements | 404.5 | 151.0 | 2.68× faster |
| empty like | 1,024 elements | 329.5 | 123.0 | 2.68× faster |
| Arguments: tobytes order | 512 × 3, float64 | 965.0 | 360.0 | 2.68× faster |
| squeeze | 1 × 3 | 248.0 | 92.5 | 2.68× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,900.0 | 2,200.0 | 2.68× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,600.0 | 5,800.0 | 2.69× faster |
| 2D vector addition | indexed row, tuple as right operand | 515.3 | 191.5 | 2.69× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,300.0 | 2.69× faster |
| sinh | 1,024 elements | 4,927.5 | 1,830.0 | 2.69× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 510.8 | 189.7 | 2.69× faster |
| 2D vector unary plus | pre-existing rows | 256.2 | 95.1 | 2.69× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 515.0 | 191.0 | 2.70× faster |
| integer operator.positive | 3 elements, int64 | 257.3 | 95.3 | 2.70× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,000.0 | 2.70× faster |
| integer operator.absolute | 3 elements, int64 | 259.3 | 96.0 | 2.70× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,400.0 | 5,700.0 | 2.70× faster |
| Output reuse: sinh | 512 × 3, float64 | 7,160.0 | 2,650.0 | 2.70× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 3D vector unary plus | pre-existing rows | 259.2 | 95.3 | 2.72× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,800.0 | 2,500.0 | 2.72× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 14,700.0 | 5,400.0 | 2.72× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 533.6 | 195.7 | 2.73× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,550.0 | 5,700.0 | 2.73× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 513.4 | 188.1 | 2.73× faster |
| integer operator.power | 1,024 elements, int64 | 1,312.4 | 479.0 | 2.74× faster |
| array equiv | 3 elements | 1,085.5 | 396.0 | 2.74× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,900.0 | 4,700.0 | 2.74× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,000.0 | 2,550.0 | 2.75× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,000.0 | 4,000.0 | 2.75× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,600.0 | 2,400.0 | 2.75× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,100.0 | 400.0 | 2.75× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,200.0 | 800.0 | 2.75× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 400.0 | 2.75× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 400.0 | 2.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| 3D vector addition | indexed row, tuple as right operand | 536.1 | 194.5 | 2.76× faster |
| 2D vector addition | indexed row, tuple as left operand | 513.3 | 186.0 | 2.76× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,600.0 | 5,650.0 | 2.76× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 529.9 | 191.7 | 2.76× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,700.0 | 1,700.0 | 2.76× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,250.0 | 5,500.0 | 2.77× faster |
| Output reuse: clip | 8 × 3, float64 | 1,220.0 | 440.0 | 2.77× faster |
| integer mod | 1,024 elements, int64 | 1,400.0 | 504.6 | 2.77× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,500.0 | 900.0 | 2.78× faster |
| allclose | 1,024 elements | 11,737.5 | 4,225.5 | 2.78× faster |
| matmul | 1,024 elements | 904.4 | 325.4 | 2.78× faster |
| Array method: sum | 1,024 elements | 580.3 | 208.7 | 2.78× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,300.0 | 5,500.0 | 2.78× faster |
| integer remainder | 1,024 elements, int64 | 1,406.4 | 505.0 | 2.78× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 507.7 | 182.3 | 2.78× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 537.5 | 193.0 | 2.78× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,200.0 | 3,300.0 | 2.79× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,350.0 | 5,500.0 | 2.79× faster |
| flip | 1,024 elements | 347.5 | 124.5 | 2.79× faster |
| operator.floordiv | 1,024 elements | 1,415.8 | 507.2 | 2.79× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,700.0 | 2,400.0 | 2.79× faster |
| sign | 1,024 elements | 947.5 | 338.5 | 2.80× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 700.0 | 250.0 | 2.80× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 509.4 | 181.7 | 2.80× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,345.0 | 4,040.0 | 2.81× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,900.0 | 2,100.0 | 2.81× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,900.0 | 2,100.0 | 2.81× faster |
| vstack | 1,024 elements | 1,850.5 | 658.5 | 2.81× faster |
| linspace: endpoint=False | 512 samples | 2,840.0 | 1,010.0 | 2.81× faster |
| int64 | scalar 1,024 | 211.0 | 75.0 | 2.81× faster |
| unravel index | 1,024 elements | 1,969.5 | 699.5 | 2.82× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,700.0 | 3,800.0 | 2.82× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,300.0 | 3,300.0 | 2.82× faster |
| Output reuse: var | 512 × 3, float64 | 13,135.0 | 4,655.0 | 2.82× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,800.0 | 1,700.0 | 2.82× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 850.0 | 2.82× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,250.0 | 5,400.0 | 2.82× faster |
| Array method: prod | 3 elements | 468.0 | 165.5 | 2.83× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 538.7 | 190.5 | 2.83× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 850.0 | 300.0 | 2.83× faster |
| flip | 3 elements | 353.5 | 124.5 | 2.84× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,650.0 | 3,750.0 | 2.84× faster |
| Arguments: index range | 8 × 3, float64 | 1,250.0 | 440.0 | 2.84× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,080.0 | 380.0 | 2.84× faster |
| array equal | 3 elements | 913.5 | 321.0 | 2.85× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,100.0 | 3,900.0 | 2.85× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,410.8 | 495.2 | 2.85× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| Output reuse: maximum | 8 × 3, float64 | 400.0 | 140.0 | 2.86× faster |
| Output reuse: minimum | 8 × 3, float64 | 400.0 | 140.0 | 2.86× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 14,300.0 | 5,000.0 | 2.86× faster |
| diag | 3 elements | 743.0 | 259.5 | 2.86× faster |
| 3D vector addition | indexed row, tuple as left operand | 539.6 | 188.3 | 2.87× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,600.1 | 2,300.0 | 2.87× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 8,900.0 | 3,100.0 | 2.87× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 8,900.0 | 3,100.0 | 2.87× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 535.5 | 186.3 | 2.87× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,300.0 | 800.0 | 2.88× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 800.0 | 2.88× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 920.0 | 320.0 | 2.88× faster |
| sort | 3 elements, non-monotonic | 586.5 | 203.5 | 2.88× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 529.5 | 183.6 | 2.88× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,370.0 | 820.0 | 2.89× faster |
| log2 | 1,024 elements | 3,120.5 | 1,078.5 | 2.89× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 550.0 | 190.0 | 2.89× faster |
| Arguments: reshape copy | 8 × 3, float64 | 695.0 | 240.0 | 2.90× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,200.0 | 4,900.0 | 2.90× faster |
| outer | 1,024 elements | 7,164.5 | 2,472.0 | 2.90× faster |
| Array method: any | 3 elements | 731.5 | 252.0 | 2.90× faster |
| linalg.norm | 1,024 elements | 1,211.0 | 416.7 | 2.91× faster |
| log | 1,024 elements | 3,146.0 | 1,081.5 | 2.91× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,240.0 | 770.0 | 2.91× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,200.0 | 1,100.0 | 2.91× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,400.0 | 4,600.0 | 2.91× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D vector negation | pre-existing rows | 260.9 | 89.3 | 2.92× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,150.0 | 4,500.0 | 2.92× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,480.0 | 1,530.0 | 2.93× faster |
| Output reuse: equal | 8 × 3, float64 | 410.0 | 140.0 | 2.93× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,600.0 | 4,300.0 | 2.93× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 265.5 | 90.5 | 2.93× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,230.0 | 760.0 | 2.93× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,320.0 | 790.0 | 2.94× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,350.0 | 800.0 | 2.94× faster |
| Array method: astype | 1,024 elements | 628.3 | 213.8 | 2.94× faster |
| eye | 32 × 32 | 1,022.0 | 347.5 | 2.94× faster |
| Arguments: var correction | 512 × 3, float64 | 13,235.0 | 4,500.0 | 2.94× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,650.0 | 900.0 | 2.94× faster |
| Output reuse: log | 512 × 3, float64 | 4,510.0 | 1,530.0 | 2.95× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,180.0 | 4,470.0 | 2.95× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,900.0 | 2,000.0 | 2.95× faster |
| 3D vector addition | pre-existing rows | 262.6 | 89.0 | 2.95× faster |
| sort | 1,024 elements, non-monotonic, repeated | 11,506.0 | 3,897.5 | 2.95× faster |
| column stack | 3 elements | 1,278.5 | 433.0 | 2.95× faster |
| log1p | 1,024 elements | 4,857.5 | 1,641.5 | 2.96× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,010.0 | 1,355.0 | 2.96× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,350.0 | 4,510.0 | 2.96× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,540.0 | 520.0 | 2.96× faster |
| trace | 32 × 32 | 703.0 | 237.0 | 2.97× faster |
| Arguments: index tuple | 8 × 3, float64 | 920.0 | 310.0 | 2.97× faster |
| random.rand | 3 elements | 384.5 | 129.5 | 2.97× faster |
| where(condition): 2d | 512 × 2 | 4,520.0 | 1,520.0 | 2.97× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,950.0 | 2,000.0 | 2.97× faster |
| 3D vector negation | pre-existing rows | 268.2 | 90.1 | 2.98× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,400.0 | 4,500.0 | 2.98× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,000.0 | 2,350.0 | 2.98× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,060.0 | 2,370.0 | 2.98× faster |
| clip | 1,024 elements | 1,942.5 | 651.6 | 2.98× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,820.0 | 610.0 | 2.98× faster |
| eye | 2 × 2 | 734.0 | 246.0 | 2.98× faster |
| matmul | 3 elements | 466.0 | 155.9 | 2.99× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,615.0 | 540.0 | 2.99× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,825.0 | 610.0 | 2.99× faster |
| 2D vector addition | existing row, tuple as right operand | 422.1 | 140.7 | 3.00× faster |
| variable-count repeat | 8 elements, int64, contiguous | 900.0 | 300.0 | 3.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 900.0 | 300.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,000.0 | 2,000.0 | 3.00× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,600.0 | 2,200.0 | 3.00× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,900.0 | 4,300.0 | 3.00× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,200.0 | 4,400.0 | 3.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 300.0 | 3.00× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,100.0 | 700.0 | 3.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 200.0 | 3.00× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,100.0 | 1,700.0 | 3.00× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,100.0 | 1,700.0 | 3.00× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 600.0 | 200.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 600.0 | 200.0 | 3.00× faster |
| in-place power | 3 elements | 300.0 | 100.0 | 3.00× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,500.0 | 500.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,700.0 | 899.9 | 3.00× faster |
| squared distance | 1,024 elements | 1,347.8 | 449.1 | 3.00× faster |
| 2D vector addition | pre-existing rows | 262.3 | 87.4 | 3.00× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 412.6 | 137.3 | 3.01× faster |
| logical or | 1,024 elements | 1,010.5 | 336.2 | 3.01× faster |
| vstack | 3 elements | 1,327.0 | 441.0 | 3.01× faster |
| 2D vector subtraction | existing row, tuple as right operand | 422.1 | 139.9 | 3.02× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 420.3 | 139.3 | 3.02× faster |
| array equiv | 1,024 elements | 1,515.5 | 502.0 | 3.02× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,020.0 | 1,330.0 | 3.02× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,300.0 | 4,400.0 | 3.02× faster |
| arctan2 | 1,024 elements | 8,665.5 | 2,863.1 | 3.03× faster |
| Arguments: index tuple | 512 × 3, float64 | 940.0 | 310.0 | 3.03× faster |
| 2D vector subtraction | existing row, tuple as left operand | 419.2 | 138.2 | 3.03× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 13,050.0 | 4,300.0 | 3.03× faster |
| Output reuse: round | 512 × 3, float64 | 850.0 | 280.0 | 3.04× faster |
| Output reuse: less | 8 × 3, float64 | 395.0 | 130.0 | 3.04× faster |
| 3D vector subtraction | pre-existing rows | 260.7 | 85.7 | 3.04× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,000.0 | 2,300.0 | 3.04× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,500.0 | 4,100.0 | 3.05× faster |
| logical xor | 1,024 elements | 910.7 | 298.7 | 3.05× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,050.0 | 1,000.0 | 3.05× faster |
| Output reuse: std | 512 × 3, float64 | 13,755.0 | 4,500.0 | 3.06× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,300.0 | 750.0 | 3.07× faster |
| Output reuse: logical not | 512 × 3, float64 | 830.0 | 270.0 | 3.07× faster |
| Output reuse: less equal | 8 × 3, float64 | 400.0 | 130.0 | 3.08× faster |
| Output reuse: greater equal | 8 × 3, float64 | 400.0 | 130.0 | 3.08× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,200.0 | 3.08× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,400.0 | 1,100.0 | 3.09× faster |
| 3D vector component-wise multiplication | pre-existing rows | 261.7 | 84.6 | 3.09× faster |
| 2D vector subtraction | pre-existing rows | 260.8 | 84.3 | 3.09× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,000.0 | 4,200.0 | 3.10× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 1,000.0 | 3.10× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,200.0 | 2,000.0 | 3.10× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,240.0 | 400.0 | 3.10× faster |
| random.rand | 1,024 elements | 3,786.5 | 1,221.0 | 3.10× faster |
| 3D vector addition | existing row, tuple as right operand | 440.3 | 141.9 | 3.10× faster |
| array equal | 1,024 elements | 1,325.0 | 427.0 | 3.10× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 13,050.0 | 4,200.0 | 3.11× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,000.0 | 2,250.0 | 3.11× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 800.0 | 3.12× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 441.5 | 141.2 | 3.13× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,190.0 | 700.0 | 3.13× faster |
| 3D vector subtraction | existing row, tuple as right operand | 444.4 | 141.8 | 3.13× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,450.0 | 1,100.0 | 3.14× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,450.0 | 1,100.0 | 3.14× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 422.4 | 134.6 | 3.14× faster |
| 2D vector component-wise multiplication | pre-existing rows | 261.2 | 83.2 | 3.14× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 700.0 | 3.14× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 699.9 | 3.14× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,680.0 | 1,170.0 | 3.15× faster |
| trace | 1 × 3 | 696.0 | 221.0 | 3.15× faster |
| Arguments: searchsorted right | 8 elements | 630.0 | 200.0 | 3.15× faster |
| Output reuse: not equal | 8 × 3, float64 | 410.0 | 130.0 | 3.15× faster |
| Output reuse: greater | 8 × 3, float64 | 410.0 | 130.0 | 3.15× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,670.0 | 1,480.0 | 3.16× faster |
| 2D vector addition | existing row, tuple as left operand | 429.8 | 135.9 | 3.16× faster |
| 3D vector subtraction | existing row, tuple as left operand | 442.9 | 140.0 | 3.16× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,000.0 | 2,200.0 | 3.18× faster |
| integer true divide | 3 elements, int64 | 530.6 | 166.4 | 3.19× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,790.0 | 4,315.0 | 3.20× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 416.7 | 130.3 | 3.20× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,800.0 | 4,000.0 | 3.20× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 250.0 | 3.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 800.0 | 250.0 | 3.20× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 800.0 | 250.0 | 3.20× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 444.6 | 138.9 | 3.20× faster |
| Arguments: std correction | 512 × 3, float64 | 13,800.0 | 4,310.0 | 3.20× faster |
| 3D vector addition | existing row, tuple as left operand | 440.3 | 137.4 | 3.20× faster |
| integer divide | 3 elements, int64 | 537.4 | 167.6 | 3.21× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,900.0 | 4,325.0 | 3.21× faster |
| Arguments: fromiter count | 512 Python integers | 7,040.0 | 2,190.0 | 3.21× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,550.0 | 1,100.0 | 3.23× faster |
| determinant | 32 × 32 | 6,316.6 | 1,957.2 | 3.23× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,500.0 | 1,700.0 | 3.24× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,500.0 | 1,700.0 | 3.24× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,500.0 | 1,700.0 | 3.24× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,500.0 | 1,700.0 | 3.24× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,410.0 | 1,360.0 | 3.24× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,600.0 | 800.0 | 3.25× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,700.0 | 3,900.0 | 3.26× faster |
| take | 3 elements | 612.5 | 188.0 | 3.26× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 20,200.0 | 6,200.0 | 3.26× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,600.0 | 1,100.0 | 3.27× faster |
| diff | 1,024 elements | 1,529.0 | 467.0 | 3.27× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,245.0 | 380.0 | 3.28× faster |
| operator.matmul | 1,024 elements | 939.0 | 286.5 | 3.28× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,905.0 | 580.0 | 3.28× faster |
| Arguments: take clip | 8 × 3, float64 | 690.0 | 210.0 | 3.29× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,035.0 | 2,140.0 | 3.29× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 448.4 | 136.3 | 3.29× faster |
| Output reuse: positive | 512 × 3, float64 | 790.0 | 240.0 | 3.29× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,800.0 | 850.0 | 3.29× faster |
| repeat | 1,024 elements | 1,711.0 | 519.0 | 3.30× faster |
| linalg.det | 32 × 32 | 6,437.2 | 1,951.4 | 3.30× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 999.9 | 3.30× faster |
| diff | 3 elements | 1,283.5 | 388.5 | 3.30× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,720.0 | 520.0 | 3.31× faster |
| fromiter | 1,024 elements | 13,605.5 | 4,103.0 | 3.32× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 440.6 | 132.4 | 3.33× faster |
| meshgrid | two 32-element vectors | 6,963.5 | 2,091.5 | 3.33× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,000.0 | 300.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,000.0 | 900.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,000.0 | 6,000.0 | 3.33× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,000.0 | 300.0 | 3.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,000.0 | 300.0 | 3.33× faster |
| random.uniform | 1,024 elements | 4,567.0 | 1,369.5 | 3.33× faster |
| cumprod | 1,024 elements | 4,244.3 | 1,272.1 | 3.34× faster |
| count nonzero | 1,024 elements | 581.0 | 173.0 | 3.36× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,700.0 | 800.0 | 3.38× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,755.0 | 520.0 | 3.38× faster |
| Arguments: unique equal nan | 512 elements | 7,680.0 | 2,270.0 | 3.38× faster |
| Output reuse: hypot | 8 × 3, float64 | 440.0 | 130.0 | 3.38× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 440.0 | 130.0 | 3.38× faster |
| Output reuse: right shift | 8 × 3, int64 | 440.0 | 130.0 | 3.38× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,050.0 | 900.0 | 3.39× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 13,050.0 | 3,850.0 | 3.39× faster |
| stack | 1,024 elements | 1,828.9 | 539.4 | 3.39× faster |
| dot | 1,024 elements | 816.4 | 240.5 | 3.39× faster |
| in-place mod | 1,024 elements | 1,700.0 | 500.0 | 3.40× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 13,300.0 | 3,900.0 | 3.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,100.0 | 1,200.0 | 3.42× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,050.0 | 600.0 | 3.42× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,050.0 | 3.43× faster |
| inner | 1,024 elements | 955.5 | 278.5 | 3.43× faster |
| Output reuse: mean | 512 × 3, float64 | 5,260.0 | 1,530.0 | 3.44× faster |
| moveaxis | 1 × 3 | 1,684.0 | 489.5 | 3.44× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 441.2 | 128.2 | 3.44× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,550.0 | 450.0 | 3.44× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,450.0 | 999.9 | 3.45× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,250.0 | 650.0 | 3.46× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 450.0 | 130.0 | 3.46× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 450.0 | 130.0 | 3.46× faster |
| Output reuse: left shift | 8 × 3, int64 | 450.0 | 130.0 | 3.46× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,900.0 | 1,700.0 | 3.47× faster |
| moveaxis | 16 × 64 | 1,676.0 | 482.0 | 3.48× faster |
| positive | 1,024 elements | 639.3 | 183.1 | 3.49× faster |
| broadcast arrays | 1,024 elements | 822.0 | 235.0 | 3.50× faster |
| rollaxis | 1 × 3 | 516.0 | 147.5 | 3.50× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,150.0 | 900.0 | 3.50× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 200.0 | 3.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 200.0 | 3.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,100.0 | 600.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 700.0 | 200.0 | 3.50× faster |
| in-place bitwise and | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| in-place bitwise or | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| in-place bitwise xor | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| in-place left shift | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| in-place right shift | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| Arguments: astype dtype | 512 × 3, float64 | 875.0 | 250.0 | 3.50× faster |
| Output reuse: argmax | 8 × 3, float64 | 630.0 | 180.0 | 3.50× faster |
| Array protocol: iter | 3 int64 elements | 395.2 | 112.8 | 3.50× faster |
| rollaxis | 16 × 64 | 515.5 | 147.0 | 3.51× faster |
| vecdot | 3 elements | 438.5 | 125.0 | 3.51× faster |
| sin | 1,024 elements | 4,100.3 | 1,167.6 | 3.51× faster |
| broadcast arrays | 3 elements | 831.5 | 236.5 | 3.52× faster |
| all | 1,024 elements | 1,559.4 | 442.4 | 3.52× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,230.0 | 1,200.0 | 3.52× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 850.0 | 3.53× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,000.0 | 1,700.0 | 3.53× faster |
| integer operator.matmul | 3 elements, int64 | 472.6 | 133.9 | 3.53× faster |
| ravel multi index | 3 elements | 638.0 | 180.5 | 3.53× faster |
| identity | 32 × 32 | 1,337.5 | 377.5 | 3.54× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,970.0 | 1,120.0 | 3.54× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| Output reuse: argmin | 8 × 3, float64 | 640.0 | 180.0 | 3.56× faster |
| isneginf | 1,024 elements | 1,250.0 | 351.5 | 3.56× faster |
| Array protocol: iter | 1,024 int64 elements | 19,322.0 | 5,412.0 | 3.57× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,500.0 | 700.0 | 3.57× faster |
| Arguments: take wrap | 8 × 3, float64 | 715.0 | 200.0 | 3.57× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,635.0 | 5,480.6 | 3.58× faster |
| flatnonzero | 3 elements | 762.0 | 212.5 | 3.59× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,950.0 | 1,100.0 | 3.59× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,340.1 | 372.7 | 3.60× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 900.0 | 250.0 | 3.60× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,000.0 | 3.60× faster |
| Output reuse: prod | 512 × 3, float64 | 3,860.0 | 1,070.0 | 3.61× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,900.0 | 1,350.0 | 3.63× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,000.0 | 1,100.0 | 3.64× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,000.0 | 1,100.0 | 3.64× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,100.0 | 850.0 | 3.65× faster |
| arcsinh | 1,024 elements | 6,713.0 | 1,834.5 | 3.66× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 860.0 | 235.0 | 3.66× faster |
| where | 3 elements | 481.5 | 131.5 | 3.66× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 600.0 | 3.67× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 600.0 | 3.67× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,100.0 | 300.0 | 3.67× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,100.0 | 300.0 | 3.67× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,100.0 | 300.0 | 3.67× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 600.0 | 3.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 600.0 | 3.67× faster |
| distance | 1,024 elements | 1,812.0 | 493.8 | 3.67× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,200.0 | 2,500.0 | 3.68× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,200.0 | 2,500.0 | 3.68× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 810.0 | 220.0 | 3.68× faster |
| Arguments: full like shape | 8 × 3, float64 | 810.0 | 220.0 | 3.68× faster |
| squared length | 1,024 elements | 848.2 | 230.2 | 3.68× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,950.0 | 800.0 | 3.69× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,950.0 | 800.0 | 3.69× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 9,810.0 | 2,660.0 | 3.69× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 1,000.0 | 3.70× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,110.0 | 300.0 | 3.70× faster |
| identity | 2 × 2 | 1,020.0 | 275.0 | 3.71× faster |
| full like | 3 elements | 620.0 | 167.0 | 3.71× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,400.0 | 2,800.0 | 3.71× faster |
| ix  | 1,024 elements | 1,461.1 | 392.9 | 3.72× faster |
| cross | 1,024 × 3 | 16,600.0 | 4,452.7 | 3.73× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 2,600.0 | 3.73× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,120.0 | 300.0 | 3.73× faster |
| integer operator.true divide | 3 elements, int64 | 550.4 | 147.4 | 3.73× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,570.0 | 420.0 | 3.74× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 860.0 | 230.0 | 3.74× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,280.0 | 340.0 | 3.76× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,300.0 | 345.0 | 3.77× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,700.0 | 450.0 | 3.78× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 900.0 | 3.78× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 900.0 | 3.78× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,520.0 | 1,460.0 | 3.78× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,600.0 | 2,800.0 | 3.79× faster |
| Output reuse: stack | 8 × 3, float64 | 1,590.0 | 420.0 | 3.79× faster |
| unique: return index | 512 elements | 13,040.0 | 3,435.0 | 3.80× faster |
| broadcast shapes | 3 elements | 802.0 | 211.0 | 3.80× faster |
| argmax | 1,024 elements | 1,205.0 | 317.0 | 3.80× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 420.0 | 110.0 | 3.82× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,700.0 | 1,230.0 | 3.82× faster |
| broadcast shapes | 1,024 elements | 802.5 | 209.5 | 3.83× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,300.0 | 600.0 | 3.83× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,300.0 | 600.0 | 3.83× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,080.0 | 540.0 | 3.85× faster |
| Arguments: take clip | 512 × 3, float64 | 3,700.0 | 960.0 | 3.85× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,550.0 | 400.0 | 3.88× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,550.0 | 400.0 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,785.0 | 460.0 | 3.88× faster |
| searchsorted | 3 elements | 586.5 | 151.0 | 3.88× faster |
| full | 3 elements | 495.5 | 127.5 | 3.89× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 900.0 | 3.89× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 900.0 | 3.89× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,535.0 | 1,680.0 | 3.89× faster |
| ix  | 3 elements | 1,468.2 | 377.4 | 3.89× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,300.0 | 1,100.0 | 3.91× faster |
| interp.unordered | 1,024 elements | 41,907.0 | 10,707.5 | 3.91× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,195.0 | 560.0 | 3.92× faster |
| interp.unordered | 3 elements | 644.5 | 164.0 | 3.93× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,150.0 | 800.0 | 3.94× faster |
| Array protocol: repr | 1,024 int64 elements | 15,802.0 | 4,000.7 | 3.95× faster |
| Arguments: ones like shape | 8 × 3, float64 | 830.0 | 210.0 | 3.95× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 9,900.0 | 2,500.0 | 3.96× faster |
| repeat | 3 elements | 569.5 | 143.5 | 3.97× faster |
| ptp | 1,024 elements | 1,562.5 | 392.5 | 3.98× faster |
| stack | 3 elements | 1,366.8 | 342.9 | 3.99× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,400.0 | 600.0 | 4.00× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 600.0 | 4.00× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 200.0 | 4.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 200.0 | 4.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 200.0 | 4.00× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,760.0 | 440.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,600.0 | 400.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,400.0 | 350.0 | 4.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 800.0 | 200.0 | 4.00× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,640.0 | 410.0 | 4.00× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 899.9 | 4.00× faster |
| around | 1,024 elements | 870.0 | 217.0 | 4.01× faster |
| degrees | 1,024 elements | 1,201.5 | 298.7 | 4.02× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,610.0 | 400.0 | 4.03× faster |
| rad2deg | 1,024 elements | 1,207.8 | 298.9 | 4.04× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 770.0 | 190.0 | 4.05× faster |
| sin out | 512 elements | 2,720.0 | 670.0 | 4.06× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,420.0 | 1,330.0 | 4.08× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,900.0 | 1,200.0 | 4.08× faster |
| Array method: all | 3 elements | 638.9 | 155.6 | 4.11× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,650.0 | 400.0 | 4.12× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,920.0 | 950.0 | 4.13× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,500.0 | 1,330.0 | 4.14× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,110.0 | 510.0 | 4.14× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 650.0 | 4.15× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,745.0 | 420.0 | 4.15× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 600.0 | 4.17× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,500.0 | 600.0 | 4.17× faster |
| vecdot | 1,024 elements | 878.0 | 210.0 | 4.18× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 13,800.0 | 3,300.0 | 4.18× faster |
| operator.matmul | 3 elements | 492.0 | 117.5 | 4.19× faster |
| hypot | 1,024 elements | 3,035.7 | 723.0 | 4.20× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,100.0 | 500.0 | 4.20× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 500.0 | 4.20× faster |
| Array method: sum | 3 elements | 380.1 | 90.2 | 4.21× faster |
| cumsum | 1,024 elements | 4,258.5 | 1,010.0 | 4.22× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,800.0 | 900.0 | 4.22× faster |
| interp | 3 elements | 656.5 | 155.0 | 4.24× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 400.0 | 4.25× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,550.0 | 600.0 | 4.25× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,700.0 | 400.0 | 4.25× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 850.0 | 200.0 | 4.25× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,180.0 | 510.0 | 4.27× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,380.0 | 320.0 | 4.31× faster |
| integer true divide | 1,024 elements, int64 | 1,688.2 | 389.9 | 4.33× faster |
| Array method: mean | 1,024 elements | 1,557.5 | 359.5 | 4.33× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| broadcast to | 3 elements | 1,465.0 | 337.5 | 4.34× faster |
| integer divide | 1,024 elements, int64 | 1,688.6 | 388.8 | 4.34× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 13,500.0 | 3,100.0 | 4.35× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,050.0 | 700.0 | 4.36× faster |
| log10 | 1,024 elements | 4,714.0 | 1,081.5 | 4.36× faster |
| hstack | 1,024 elements | 1,429.4 | 327.1 | 4.37× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,750.0 | 400.0 | 4.38× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,750.0 | 400.0 | 4.38× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 800.0 | 4.38× faster |
| Array protocol: contains | 1,024 int64 elements | 1,137.1 | 259.9 | 4.38× faster |
| broadcast to | 1,024 elements | 1,474.5 | 337.0 | 4.38× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 31,100.0 | 7,095.0 | 4.38× faster |
| expand dims | 3 elements | 1,013.5 | 229.5 | 4.42× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,680.0 | 380.0 | 4.42× faster |
| round | 1,024 elements | 821.7 | 185.6 | 4.43× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 31,600.0 | 7,130.0 | 4.43× faster |
| expand dims | 1,024 elements | 1,024.0 | 230.5 | 4.44× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 27,875.0 | 6,270.0 | 4.45× faster |
| Output reuse: log10 | 512 × 3, float64 | 6,820.0 | 1,530.0 | 4.46× faster |
| 2D vector cross product | pre-existing rows | 315.0 | 70.5 | 4.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,600.0 | 800.0 | 4.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,600.0 | 800.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 400.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 400.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 400.0 | 4.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 400.0 | 4.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 900.0 | 200.0 | 4.50× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,700.0 | 600.0 | 4.50× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,700.0 | 600.0 | 4.50× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,700.0 | 600.0 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 900.0 | 200.0 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 900.0 | 200.0 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 900.0 | 200.0 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 900.0 | 200.0 | 4.50× faster |
| nansum | 1,024 elements, finite/NaN | 4,363.0 | 962.5 | 4.53× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,650.0 | 800.0 | 4.56× faster |
| argmax | 3 elements | 664.0 | 145.5 | 4.56× faster |
| isposinf | 1,024 elements | 1,610.0 | 351.5 | 4.58× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,560.0 | 340.0 | 4.59× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,520.0 | 330.0 | 4.61× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,699.9 | 368.1 | 4.62× faster |
| around | 3 elements | 654.5 | 141.5 | 4.63× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,230.0 | 480.0 | 4.65× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,500.0 | 6,120.0 | 4.66× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,565.0 | 550.0 | 4.66× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,200.0 | 900.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 600.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 299.9 | 4.67× faster |
| argmin | 3 elements | 656.5 | 140.5 | 4.67× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,570.0 | 550.0 | 4.67× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,900.0 | 620.0 | 4.68× faster |
| meshgrid | two 3-element vectors | 6,240.0 | 1,333.0 | 4.68× faster |
| Array method: any | 1,024 elements | 1,210.0 | 257.0 | 4.71× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,625.0 | 345.0 | 4.71× faster |
| array split | 1,024 elements | 3,802.5 | 805.0 | 4.72× faster |
| ravel multi index | 1,024 elements | 3,689.0 | 780.5 | 4.73× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,370.0 | 710.0 | 4.75× faster |
| fabs | 1,024 elements | 1,557.5 | 328.0 | 4.75× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 800.0 | 4.75× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 950.0 | 200.0 | 4.75× faster |
| inner | 3 elements | 517.0 | 108.5 | 4.76× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 650.0 | 4.77× faster |
| split | 1,024 elements | 4,217.5 | 884.0 | 4.77× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,480.0 | 310.0 | 4.77× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,300.0 | 900.0 | 4.78× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,895.0 | 2,070.0 | 4.78× faster |
| take | 1,024 elements | 2,455.5 | 512.5 | 4.79× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,490.0 | 310.0 | 4.81× faster |
| array split | 3 elements | 3,210.0 | 667.5 | 4.81× faster |
| split | 3 elements | 3,634.0 | 755.5 | 4.81× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,380.0 | 700.0 | 4.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,450.0 | 300.0 | 4.83× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,450.0 | 300.0 | 4.83× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,450.0 | 300.0 | 4.83× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,450.0 | 300.0 | 4.83× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,450.0 | 300.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,450.0 | 300.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,450.0 | 300.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,450.0 | 300.0 | 4.83× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 580.0 | 120.0 | 4.83× faster |
| sum | 1,024 elements | 1,080.8 | 222.4 | 4.86× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,915.0 | 2,040.0 | 4.86× faster |
| zeros like: dtype=bool | 8 elements | 730.0 | 150.0 | 4.87× faster |
| amax | 1,024 elements | 969.2 | 199.0 | 4.87× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,400.0 | 1,100.0 | 4.91× faster |
| argsort | 3 elements, non-monotonic | 774.0 | 157.5 | 4.91× faster |
| Output reuse: stack | 512 × 3, float64 | 4,475.0 | 910.0 | 4.92× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,870.0 | 380.0 | 4.92× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,630.0 | 330.0 | 4.94× faster |
| amin | 1,024 elements | 984.2 | 198.8 | 4.95× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,645.0 | 330.0 | 4.98× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,500.0 | 500.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 600.0 | 5.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,500.0 | 300.0 | 5.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,000.0 | 200.0 | 5.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,000.0 | 200.0 | 5.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,000.0 | 200.0 | 5.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,500.0 | 1,100.0 | 5.00× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,500.0 | 700.0 | 5.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 100.0 | 5.00× faster |
| in-place floor divide | 3 elements | 500.0 | 100.0 | 5.00× faster |
| in-place bitwise and | 3 elements | 500.0 | 100.0 | 5.00× faster |
| in-place left shift | 3 elements | 500.0 | 100.0 | 5.00× faster |
| in-place right shift | 3 elements | 500.0 | 100.0 | 5.00× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,220.0 | 5,040.0 | 5.00× faster |
| nonzero | 1,024 elements | 2,975.0 | 593.0 | 5.02× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,240.0 | 5,030.0 | 5.02× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,370.0 | 470.0 | 5.04× faster |
| Arguments: take wrap | 512 × 3, float64 | 4,750.0 | 940.0 | 5.05× faster |
| zeros like | 1,024 elements | 869.7 | 170.8 | 5.09× faster |
| Output reuse: amax | 8 × 3, float64 | 1,280.0 | 250.0 | 5.12× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,845.0 | 360.0 | 5.12× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 600.0 | 5.17× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 599.9 | 5.17× faster |
| zeros like: dtype=int | 512 elements | 880.0 | 170.0 | 5.18× faster |
| flatnonzero | 1,024 elements | 3,371.0 | 650.0 | 5.19× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,880.0 | 4,990.0 | 5.19× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,510.0 | 1,060.0 | 5.20× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 25,895.0 | 4,980.0 | 5.20× faster |
| zeros like: dtype=float | 512 elements | 890.0 | 170.0 | 5.24× faster |
| Output reuse: round | 8 × 3, float64 | 630.0 | 120.0 | 5.25× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,580.0 | 5,060.0 | 5.25× faster |
| dot | 3 elements | 385.5 | 73.3 | 5.26× faster |
| 3D vector dot product | pre-existing rows | 384.7 | 73.1 | 5.26× faster |
| Output reuse: amin | 8 × 3, float64 | 1,290.0 | 245.0 | 5.27× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,300.0 | 625.0 | 5.28× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,300.0 | 999.9 | 5.30× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 26,730.0 | 5,040.0 | 5.30× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,500.0 | 845.0 | 5.33× faster |
| array | 1,024 elements | 21,002.0 | 3,939.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,600.0 | 300.0 | 5.33× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 13,900.0 | 2,600.0 | 5.35× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 13,900.0 | 2,600.0 | 5.35× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,900.0 | 2,600.0 | 5.35× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,890.0 | 540.0 | 5.35× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,910.0 | 5,020.0 | 5.36× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,900.0 | 1,100.0 | 5.36× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,950.0 | 2,600.0 | 5.37× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 14,000.0 | 2,600.0 | 5.38× faster |
| 2D vector dot product | pre-existing rows | 386.1 | 71.7 | 5.38× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,650.0 | 2,700.0 | 5.43× faster |
| Array method: mean | 3 elements | 1,333.5 | 245.5 | 5.43× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,175.0 | 5,000.0 | 5.44× faster |
| interp | 1,024 elements | 4,799.5 | 880.0 | 5.45× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,500.0 | 2,650.0 | 5.47× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,200.0 | 400.0 | 5.50× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,200.0 | 400.0 | 5.50× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 14,300.0 | 2,600.0 | 5.50× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,300.0 | 600.0 | 5.50× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 600.0 | 5.50× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,100.0 | 200.0 | 5.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 600.0 | 5.50× faster |
| round | 3 elements | 605.1 | 109.9 | 5.51× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 14,400.1 | 2,600.0 | 5.54× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,550.0 | 1,000.0 | 5.55× faster |
| argwhere | 1,024 elements | 3,949.8 | 711.2 | 5.55× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,300.0 | 950.0 | 5.58× faster |
| radians | 1,024 elements | 1,198.1 | 214.3 | 5.59× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 14,600.0 | 2,600.0 | 5.62× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 550.0 | 5.64× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,700.0 | 2,600.0 | 5.65× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 900.0 | 5.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| deg2rad | 1,024 elements | 1,206.3 | 212.8 | 5.67× faster |
| Output reuse: radians | 512 × 3, float64 | 1,650.0 | 290.0 | 5.69× faster |
| zeros like: dtype=int | 8 elements | 740.0 | 130.0 | 5.69× faster |
| zeros like: dtype=float | 8 elements | 740.0 | 130.0 | 5.69× faster |
| zeros like: dtype=bool | 512 elements | 800.0 | 140.0 | 5.71× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,230.0 | 390.0 | 5.72× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,300.0 | 400.0 | 5.75× faster |
| ones like | 3 elements | 753.5 | 131.0 | 5.75× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,200.0 | 900.0 | 5.78× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,200.0 | 900.0 | 5.78× faster |
| unique: return index, return counts, return inverse | 512 elements | 20,865.0 | 3,605.0 | 5.79× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,580.0 | 445.0 | 5.80× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 15,100.0 | 2,600.0 | 5.81× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 600.0 | 5.83× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,570.0 | 440.0 | 5.84× faster |
| Output reuse: logical and | 8 × 3, float64 | 940.0 | 160.0 | 5.88× faster |
| argmin | 1,024 elements | 1,191.5 | 202.5 | 5.88× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,300.0 | 900.0 | 5.89× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,070.0 | 180.0 | 5.94× faster |
| ones | 3 elements | 529.4 | 88.4 | 5.99× faster |
| Arguments: unique options | 512 elements | 20,755.0 | 3,460.0 | 6.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 250.0 | 6.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 300.0 | 6.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 300.0 | 6.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 300.0 | 6.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 300.0 | 6.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 250.0 | 6.00× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 300.0 | 6.00× faster |
| diagflat | 32 elements | 2,538.0 | 422.0 | 6.01× faster |
| searchsorted | 1,024 elements | 9,589.0 | 1,591.0 | 6.03× faster |
| Output reuse: sum | 8 × 3, float64 | 1,210.0 | 200.0 | 6.05× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,040.0 | 170.0 | 6.12× faster |
| random.uniform | 3 elements | 1,049.0 | 171.0 | 6.13× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,110.0 | 180.0 | 6.17× faster |
| Output reuse: logical xor | 8 × 3, float64 | 925.0 | 150.0 | 6.17× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,550.0 | 250.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| Output reuse: prod | 8 × 3, float64 | 1,150.0 | 185.0 | 6.22× faster |
| ptp | 3 elements | 1,330.5 | 213.5 | 6.23× faster |
| bincount | 1,024 elements | 1,549.0 | 248.0 | 6.25× faster |
| Output reuse: logical or | 8 × 3, float64 | 940.0 | 150.0 | 6.27× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,150.0 | 500.0 | 6.30× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,150.0 | 500.0 | 6.30× faster |
| Arguments: interp period | 8 elements | 5,800.0 | 920.0 | 6.30× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,450.0 | 230.0 | 6.30× faster |
| random.randint | 1,024 elements | 8,101.0 | 1,280.5 | 6.33× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 300.0 | 6.33× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 300.0 | 6.33× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,900.0 | 300.0 | 6.33× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,900.0 | 300.0 | 6.33× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,800.0 | 600.0 | 6.33× faster |
| unique: return index | 8 elements | 2,745.0 | 430.0 | 6.38× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 250.0 | 6.40× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,715.0 | 420.0 | 6.46× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,300.0 | 200.0 | 6.50× faster |
| cumsum | 3 elements | 887.5 | 136.0 | 6.53× faster |
| Output reuse: take | 8 × 3, float64 | 980.0 | 150.0 | 6.53× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 500.0 | 6.60× faster |
| mean | 1,024 elements | 1,836.5 | 276.5 | 6.64× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,715.0 | 2,360.0 | 6.66× faster |
| Output reuse: all | 8 × 3, float64 | 1,200.0 | 180.0 | 6.67× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,145.0 | 1,220.0 | 6.68× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,700.0 | 550.0 | 6.73× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 400.0 | 6.75× faster |
| prod | 3 elements | 891.5 | 132.0 | 6.75× faster |
| Arguments: sort descending | 512 × 3, float64 | 8,310.0 | 1,230.0 | 6.76× faster |
| tile | 1,024 elements | 2,175.0 | 320.5 | 6.79× faster |
| hstack | 3 elements | 966.9 | 141.9 | 6.81× faster |
| squared length | 3 elements | 421.8 | 61.9 | 6.81× faster |
| 3D vector squared length | pre-existing rows | 423.0 | 61.9 | 6.83× faster |
| clip | 3 elements | 1,171.4 | 171.0 | 6.85× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,800.0 | 700.0 | 6.86× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,800.0 | 700.0 | 6.86× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,890.0 | 420.0 | 6.88× faster |
| zeros like | 3 elements | 682.1 | 98.3 | 6.94× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 13,901.5 | 2,002.5 | 6.94× faster |
| outer | 3 elements | 1,226.5 | 176.5 | 6.95× faster |
| any | 3 elements | 1,204.5 | 173.0 | 6.96× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,200.0 | 600.0 | 7.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 200.0 | 7.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 200.0 | 7.00× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,605.0 | 370.0 | 7.04× faster |
| diagflat | 3 elements | 2,214.5 | 314.5 | 7.04× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,200.0 | 170.0 | 7.06× faster |
| Output reuse: any | 8 × 3, float64 | 1,200.0 | 170.0 | 7.06× faster |
| 2D vector squared length | pre-existing rows | 429.1 | 60.6 | 7.08× faster |
| interp.periodic | 3 elements | 5,647.0 | 795.0 | 7.10× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,560.0 | 360.0 | 7.11× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,150.0 | 300.0 | 7.17× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,300.0 | 600.0 | 7.17× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,015.0 | 140.0 | 7.25× faster |
| isneginf | 3 elements | 874.5 | 120.5 | 7.26× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,200.0 | 300.0 | 7.33× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,150.0 | 699.9 | 7.36× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,200.0 | 700.0 | 7.43× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,900.0 | 1,600.0 | 7.44× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,310.0 | 310.0 | 7.45× faster |
| var | 1,024 elements | 5,470.5 | 733.5 | 7.46× faster |
| Arguments: index memoryview | 8 × 3, float64 | 970.0 | 130.0 | 7.46× faster |
| linspace: dtype=float64 | 8 samples | 2,770.0 | 370.0 | 7.49× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,820.0 | 1,710.0 | 7.50× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 200.0 | 7.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 200.0 | 7.50× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,460.0 | 1,660.0 | 7.51× faster |
| indices | 2 × 2 | 1,515.5 | 201.5 | 7.52× faster |
| linspace: dtype=int64 | 8 samples | 3,160.0 | 420.0 | 7.52× faster |
| cumprod | 3 elements | 802.2 | 106.4 | 7.54× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,470.0 | 1,650.0 | 7.56× faster |
| std | 1,024 elements | 5,853.0 | 767.5 | 7.63× faster |
| amax | 3 elements | 844.9 | 109.7 | 7.70× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,000.0 | 1,550.0 | 7.74× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,170.0 | 150.0 | 7.80× faster |
| Output reuse: isneginf | 8 × 3, float64 | 860.0 | 110.0 | 7.82× faster |
| amin | 3 elements | 850.0 | 108.3 | 7.85× faster |
| linspace: dtype=bool | 8 samples | 2,950.0 | 370.0 | 7.97× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,600.0 | 200.0 | 8.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,600.0 | 200.0 | 8.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 200.0 | 8.00× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,280.0 | 160.0 | 8.00× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,720.0 | 210.0 | 8.19× faster |
| Output reuse: take | 512 × 3, float64 | 3,460.0 | 410.0 | 8.44× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,110.0 | 250.0 | 8.44× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,200.0 | 260.0 | 8.46× faster |
| sum | 3 elements | 876.3 | 103.4 | 8.47× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,190.0 | 140.0 | 8.50× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,550.0 | 300.0 | 8.50× faster |
| linspace: retstep=True | 8 samples | 2,580.0 | 300.0 | 8.60× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,730.0 | 200.0 | 8.65× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 300.0 | 8.67× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,600.0 | 300.0 | 8.67× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,245.0 | 1,515.0 | 8.74× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,245.0 | 370.0 | 8.77× faster |
| squared distance | 3 elements | 660.1 | 75.2 | 8.78× faster |
| roll | 1,024 elements | 3,891.0 | 441.5 | 8.81× faster |
| linspace: endpoint=False | 8 samples | 2,400.0 | 270.0 | 8.89× faster |
| 3D vector squared distance | pre-existing rows | 669.3 | 75.1 | 8.91× faster |
| isposinf | 3 elements | 1,061.0 | 119.0 | 8.92× faster |
| linspace | 1,024 elements | 3,186.2 | 353.5 | 9.01× faster |
| Output reuse: any | 512 × 3, float64 | 4,310.0 | 475.0 | 9.07× faster |
| any | 1,024 elements | 1,603.0 | 173.5 | 9.24× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,500.0 | 700.0 | 9.29× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,500.0 | 700.0 | 9.29× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,500.0 | 700.0 | 9.29× faster |
| 2D vector squared distance | pre-existing rows | 670.7 | 72.2 | 9.29× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,550.0 | 700.0 | 9.36× faster |
| 3D vector distance | pre-existing rows | 1,081.8 | 115.4 | 9.37× faster |
| all | 3 elements | 1,063.4 | 113.3 | 9.39× faster |
| nansum | 3 elements, finite/NaN | 2,263.0 | 238.5 | 9.49× faster |
| distance | 3 elements | 1,097.2 | 115.6 | 9.49× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,900.0 | 200.0 | 9.50× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,900.0 | 200.0 | 9.50× faster |
| 2D vector distance | pre-existing rows | 1,087.2 | 114.1 | 9.53× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,210.0 | 230.0 | 9.61× faster |
| linalg.norm | 3 elements | 778.3 | 80.8 | 9.63× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,800.0 | 700.0 | 9.71× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,070.0 | 110.0 | 9.73× faster |
| Output reuse: all | 512 × 3, float64 | 4,625.0 | 475.0 | 9.74× faster |
| 3D vector length (norm) | pre-existing rows | 783.8 | 80.2 | 9.77× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,850.0 | 700.0 | 9.79× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,770.0 | 180.0 | 9.83× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,900.0 | 700.0 | 9.86× faster |
| 2D vector length (norm) | pre-existing rows | 788.2 | 78.9 | 9.99× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 250.0 | 10.00× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,000.0 | 700.0 | 10.00× faster |
| mean | 3 elements | 1,572.0 | 156.5 | 10.04× faster |
| random.randint | 3 elements | 2,352.0 | 232.0 | 10.14× faster |
| determinant | 3 × 3 | 1,400.3 | 136.5 | 10.26× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,750.0 | 170.0 | 10.29× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,100.0 | 200.0 | 10.50× faster |
| linalg.det | 3 × 3 | 1,434.2 | 136.5 | 10.51× faster |
| Output reuse: mean | 8 × 3, float64 | 2,225.0 | 210.0 | 10.60× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,200.0 | 300.0 | 10.67× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,200.0 | 300.0 | 10.67× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,830.0 | 170.0 | 10.76× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,955.0 | 730.0 | 10.90× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 200.0 | 11.00× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,700.0 | 600.0 | 11.17× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,400.0 | 300.0 | 11.33× faster |
| tile | 3 elements | 1,659.5 | 144.0 | 11.52× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,500.0 | 300.0 | 11.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,500.0 | 300.0 | 11.67× faster |
| Output reuse: var | 8 × 3, float64 | 5,165.0 | 440.0 | 11.74× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,530.0 | 130.0 | 11.77× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,600.0 | 300.0 | 12.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,600.0 | 300.0 | 12.00× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 13,350.0 | 1,110.0 | 12.03× faster |
| argwhere | 3 elements | 1,317.9 | 105.1 | 12.54× faster |
| mean method: out | 512 × 4 × 3, float64 | 26,700.0 | 2,120.0 | 12.59× faster |
| normalize | 3 elements | 1,209.2 | 96.0 | 12.60× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,300.0 | 500.0 | 12.60× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,890.0 | 150.0 | 12.60× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 26,795.0 | 2,120.0 | 12.64× faster |
| unique: return counts | 8 elements | 4,810.0 | 380.0 | 12.66× faster |
| linspace: array endpoints, axis=1 | 512 samples | 11,835.0 | 920.0 | 12.86× faster |
| Output reuse: std | 8 × 3, float64 | 5,480.0 | 425.0 | 12.89× faster |
| 3D vector normalization | pre-existing rows | 1,246.3 | 96.2 | 12.96× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,090.0 | 2,090.0 | 12.96× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,135.0 | 2,080.0 | 13.05× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,355.0 | 640.0 | 13.05× faster |
| roll | 3 elements | 3,544.0 | 270.0 | 13.13× faster |
| nanmax | 3 elements, finite/NaN | 1,609.0 | 122.0 | 13.19× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,300.0 | 250.0 | 13.20× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,600.0 | 500.0 | 13.20× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,600.0 | 500.0 | 13.20× faster |
| 2D vector normalization | pre-existing rows | 1,245.8 | 93.5 | 13.32× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,670.0 | 200.0 | 13.35× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,700.0 | 500.0 | 13.40× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 200.0 | 13.50× faster |
| nanmin | 3 elements, finite/NaN | 1,612.5 | 119.0 | 13.55× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,800.0 | 500.0 | 13.60× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,500.0 | 400.0 | 13.75× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,900.0 | 500.0 | 13.80× faster |
| linspace | 3 elements | 2,442.2 | 176.9 | 13.81× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,050.0 | 500.0 | 14.10× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,100.0 | 500.0 | 14.20× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,750.0 | 400.0 | 14.38× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,800.0 | 400.0 | 14.50× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,850.0 | 400.0 | 14.62× faster |
| Array protocol: contains | 3 int64 elements | 889.3 | 60.6 | 14.67× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,295.0 | 490.0 | 14.89× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,685.0 | 1,990.0 | 14.92× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,000.0 | 400.0 | 15.00× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,050.0 | 400.0 | 15.12× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,050.0 | 400.0 | 15.12× faster |
| Arguments: unique equal nan | 8 elements | 4,750.0 | 310.0 | 15.32× faster |
| random.seed | seed value | 1,429.0 | 93.0 | 15.37× faster |
| Arguments: unique options | 8 elements | 8,180.0 | 530.0 | 15.43× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,015.0 | 1,620.0 | 15.44× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,285.0 | 470.0 | 15.50× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,195.0 | 1,620.0 | 15.55× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,390.0 | 1,940.0 | 15.66× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,460.0 | 340.0 | 16.06× faster |
| Arguments: var correction | 8 × 3, float64 | 5,280.0 | 325.0 | 16.25× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,520.0 | 155.0 | 16.26× faster |
| sum function: out | 512 × 4 × 3, float64 | 25,535.0 | 1,570.0 | 16.26× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 25,760.0 | 1,565.0 | 16.46× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,335.0 | 1,990.0 | 16.75× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 33,680.0 | 1,950.0 | 17.27× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,290.0 | 300.0 | 17.63× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,690.0 | 310.0 | 18.35× faster |
| Arguments: std correction | 8 × 3, float64 | 5,600.0 | 300.0 | 18.67× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,595.0 | 290.0 | 19.29× faster |
| Output reuse: ptp | 512 × 3, float64 | 18,030.0 | 840.0 | 21.46× faster |
| unique | 3 elements | 4,500.0 | 196.6 | 22.89× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 17,185.0 | 670.0 | 25.65× faster |
| unique | 1,024 elements | 12,317.0 | 436.5 | 28.22× faster |
| isclose | 3 elements | 8,021.5 | 274.0 | 29.28× faster |
| std | 3 elements | 4,934.5 | 158.0 | 31.23× faster |
| unique: axis=0, return index | 8 × 2 | 13,960.0 | 410.0 | 34.05× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 19,560.0 | 560.0 | 34.93× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 186,595.0 | 5,250.0 | 35.54× faster |
| unique: axis=0, return counts | 512 × 2 | 137,130.0 | 3,820.0 | 35.90× faster |
| unique: axis=0, return counts | 8 × 2 | 15,810.0 | 440.0 | 35.93× faster |
| var | 3 elements | 4,573.5 | 125.5 | 36.44× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 153,150.0 | 3,785.0 | 40.46× faster |
| unique: axis=0, return index | 512 × 2 | 145,105.0 | 3,470.0 | 41.82× faster |
| allclose | 3 elements | 9,068.5 | 184.5 | 49.15× faster |
| 3D vector cross product | pre-existing rows | 9,735.0 | 97.8 | 99.54× faster |
| cross | 3 elements | 9,843.0 | 97.7 | 100.75× faster |
| Array protocol: repr | 3 int64 elements | 11,266.5 | 86.1 | 130.85× faster |
| coplanar | 4 points | 12,280.0 | 66.0 | 186.06× faster |
| coplanar | 1,024 points | 748,813.5 | 987.5 | 758.29× faster |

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

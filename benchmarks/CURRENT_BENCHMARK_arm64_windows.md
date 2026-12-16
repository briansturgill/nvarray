# nvarray full benchmark (arm64, windows)

**2026-12-16 06:27 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1989/1997**
Median nvarray vs NumPy: **2.86× faster** · Average nvarray vs NumPy: **4.58× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| asarray **NumPy wins** | 1,024 elements | 76.5 | 81.5 | 1.07× slower |
| asarray **NumPy wins** | 3 elements | 77.5 | 81.5 | 1.05× slower |
| Array method: tobytes **NumPy wins** | 3 elements | 81.2 | 82.5 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 79.0 | 79.5 | 1.01× slower |
| Array protocol: len | 3 int64 elements | 51.2 | 51.2 | same speed |
| Array method: tobytes | 1,024 elements | 197.2 | 197.2 | same speed |
| Arguments: array copy | 8 × 3, float64 | 100.0 | 100.0 | same speed |
| ascontiguousarray | 3 elements | 79.0 | 79.0 | same speed |
| Array protocol: len | 1,024 int64 elements | 51.8 | 51.3 | 1.01× faster |
| Array method: tolist | 3 elements | 100.3 | 92.8 | 1.08× faster |
| Arguments: asarray copy | 8 × 3, float64 | 100.0 | 90.0 | 1.11× faster |
| Arguments: array copy | 512 × 3, float64 | 100.0 | 90.0 | 1.11× faster |
| Arguments: asarray copy | 512 × 3, float64 | 100.0 | 90.0 | 1.11× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 50,756.5 | 45,093.0 | 1.13× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 55,811.0 | 49,452.5 | 1.13× faster |
| Array method: reshape | 1,024 elements | 136.7 | 121.0 | 1.13× faster |
| Array protocol: reversed | 3 int64 elements | 208.2 | 179.1 | 1.16× faster |
| Array method: tolist | 1,024 elements | 11,657.0 | 10,007.0 | 1.16× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,367.2 | 1,163.0 | 1.18× faster |
| Array method: transpose | 1,024 elements | 170.0 | 142.0 | 1.20× faster |
| Output reuse: isnan | 512 × 3, float64 | 420.0 | 350.0 | 1.20× faster |
| Array method: transpose | 3 elements | 170.0 | 141.5 | 1.20× faster |
| Output reuse: isfinite | 512 × 3, float64 | 415.0 | 345.0 | 1.20× faster |
| Arguments: astype copy | 8 × 3, float64 | 110.0 | 90.0 | 1.22× faster |
| Arguments: astype copy | 512 × 3, float64 | 110.0 | 90.0 | 1.22× faster |
| Array method: tolist.rows | 3 × 3 float64 | 157.0 | 126.5 | 1.24× faster |
| Output reuse: isinf | 512 × 3, float64 | 440.0 | 350.0 | 1.26× faster |
| Array method: reshape | 3 elements | 136.9 | 108.7 | 1.26× faster |
| Array method: ravel | 3 elements | 98.5 | 76.1 | 1.29× faster |
| Array method: ravel | 1,024 elements | 98.7 | 76.0 | 1.30× faster |
| Output reuse: sqrt | 512 × 3, float64 | 780.0 | 590.0 | 1.32× faster |
| float64 | scalar 3 | 104.5 | 78.5 | 1.33× faster |
| float64 | scalar 1,024 | 105.5 | 79.0 | 1.34× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,550.0 | 1,150.0 | 1.35× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 51,696.0 | 38,336.0 | 1.35× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,585.3 | 1,162.2 | 1.36× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 112.0 | 82.0 | 1.37× faster |
| iterable | 3 elements | 108.0 | 78.0 | 1.38× faster |
| iterable | 1,024 elements | 107.5 | 77.5 | 1.39× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,600.0 | 1,150.0 | 1.39× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,830.0 | 4,170.0 | 1.40× faster |
| isnan | 1,024 elements | 424.5 | 302.0 | 1.41× faster |
| zeros | 1,024 elements | 229.2 | 162.8 | 1.41× faster |
| isinf | 1,024 elements | 428.5 | 303.0 | 1.41× faster |
| Arguments: bincount weights | 512 elements | 1,065.0 | 750.0 | 1.42× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 47,165.0 | 33,111.0 | 1.42× faster |
| mod | 3 elements | 271.3 | 184.9 | 1.47× faster |
| remainder | 3 elements | 272.0 | 184.8 | 1.47× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,840.0 | 3,950.0 | 1.48× faster |
| integer not equal | 1,024 elements, int64 | 461.6 | 311.1 | 1.48× faster |
| nvarray | 1,024 elements | 229.6 | 154.2 | 1.49× faster |
| true divide | 3 elements | 245.0 | 163.6 | 1.50× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 800.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 300.0 | 200.0 | 1.50× faster |
| Output reuse: degrees | 8 × 3, float64 | 270.0 | 180.0 | 1.50× faster |
| Output reuse: trunc | 512 × 3, float64 | 450.0 | 300.0 | 1.50× faster |
| divide | 3 elements | 245.2 | 163.3 | 1.50× faster |
| fmax | 1,024 elements | 527.5 | 349.0 | 1.51× faster |
| fmin.different | 1,024 elements | 490.0 | 324.0 | 1.51× faster |
| zeros | 3 elements | 119.5 | 79.0 | 1.51× faster |
| fmin | 1,024 elements | 530.0 | 350.0 | 1.51× faster |
| trunc | 3 elements | 255.0 | 167.0 | 1.53× faster |
| nvarray | 3 elements | 119.5 | 78.0 | 1.53× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 1,500.0 | 1.53× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,253.3 | 1,457.3 | 1.55× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,400.0 | 1,550.0 | 1.55× faster |
| empty | 3 elements | 120.2 | 77.6 | 1.55× faster |
| interp.periodic | 1,024 elements | 25,444.5 | 16,401.5 | 1.55× faster |
| Output reuse: square | 8 × 3, float64 | 250.0 | 160.0 | 1.56× faster |
| integer less equal | 1,024 elements, int64 | 430.4 | 274.4 | 1.57× faster |
| integer add | 3 elements, int64 | 249.6 | 159.1 | 1.57× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,100.0 | 700.0 | 1.57× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,100.0 | 700.0 | 1.57× faster |
| power | 1,024 elements | 6,824.1 | 4,325.7 | 1.58× faster |
| integer less | 1,024 elements, int64 | 435.7 | 276.1 | 1.58× faster |
| abs | 1,024 elements | 410.7 | 259.3 | 1.58× faster |
| integer greater | 1,024 elements, int64 | 437.6 | 275.7 | 1.59× faster |
| Arguments: empty like shape | 8 × 3, float64 | 270.0 | 170.0 | 1.59× faster |
| pow | 1,024 elements | 6,832.0 | 4,300.4 | 1.59× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,817.7 | 2,402.2 | 1.59× faster |
| sqrt | 1,024 elements | 618.6 | 388.5 | 1.59× faster |
| integer greater equal | 1,024 elements, int64 | 435.8 | 273.3 | 1.59× faster |
| integer equal | 1,024 elements, int64 | 439.3 | 274.9 | 1.60× faster |
| absolute | 1,024 elements | 414.2 | 258.9 | 1.60× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 500.0 | 1.60× faster |
| negative | 1,024 elements | 415.9 | 259.5 | 1.60× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,250.0 | 1,400.0 | 1.61× faster |
| integer operator.not equal | 1,024 elements, int64 | 479.3 | 297.5 | 1.61× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,300.0 | 1.62× faster |
| square | 3 elements | 257.0 | 158.5 | 1.62× faster |
| Output reuse: signbit | 512 × 3, float64 | 390.0 | 240.0 | 1.62× faster |
| Output reuse: rint | 512 × 3, float64 | 440.0 | 270.0 | 1.63× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,700.0 | 1,650.0 | 1.64× faster |
| floor divide | 3 elements | 271.0 | 165.4 | 1.64× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,720.0 | 9,570.0 | 1.64× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,400.0 | 1.64× faster |
| ndim | 1,024 elements | 154.5 | 94.0 | 1.64× faster |
| sin out | 8 elements | 280.0 | 170.0 | 1.65× faster |
| ndim | 3 elements | 154.5 | 93.5 | 1.65× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,150.0 | 1,300.0 | 1.65× faster |
| integer maximum | 1,024 elements, int64 | 507.0 | 304.7 | 1.66× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| Output reuse: log | 8 × 3, float64 | 300.0 | 180.0 | 1.67× faster |
| Output reuse: trunc | 8 × 3, float64 | 250.0 | 150.0 | 1.67× faster |
| Output reuse: square | 512 × 3, float64 | 450.0 | 270.0 | 1.67× faster |
| integer minimum | 1,024 elements, int64 | 507.6 | 304.4 | 1.67× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 16,010.0 | 9,600.0 | 1.67× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,980.0 | 9,580.0 | 1.67× faster |
| logical not | 1,024 elements | 669.5 | 398.9 | 1.68× faster |
| trunc | 1,024 elements | 446.5 | 265.0 | 1.68× faster |
| var | 1,024 elements | 5,498.0 | 3,257.5 | 1.69× faster |
| Output reuse: clip | 512 × 3, float64 | 2,250.0 | 1,330.0 | 1.69× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,300.0 | 1.69× faster |
| Output reuse: maximum | 512 × 3, float64 | 900.0 | 530.0 | 1.70× faster |
| right shift | 3 elements | 252.9 | 148.7 | 1.70× faster |
| Arguments: empty like shape | 512 × 3, float64 | 290.0 | 170.0 | 1.71× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,050.0 | 1,200.0 | 1.71× faster |
| integer operator.less | 1,024 elements, int64 | 446.1 | 260.7 | 1.71× faster |
| integer operator.less equal | 1,024 elements, int64 | 448.6 | 262.0 | 1.71× faster |
| integer operator.greater | 1,024 elements, int64 | 448.0 | 261.5 | 1.71× faster |
| integer operator.equal | 1,024 elements, int64 | 448.5 | 261.7 | 1.71× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 700.0 | 1.71× faster |
| Output reuse: minimum | 512 × 3, float64 | 910.0 | 530.0 | 1.72× faster |
| integer operator.greater equal | 1,024 elements, int64 | 448.3 | 260.6 | 1.72× faster |
| sqrt out | 512 elements | 465.0 | 270.0 | 1.72× faster |
| empty | 1,024 elements | 141.8 | 82.3 | 1.72× faster |
| ones | 1,024 elements | 710.2 | 412.1 | 1.72× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,300.0 | 7,700.0 | 1.73× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,330.0 | 770.0 | 1.73× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,950.0 | 1,700.0 | 1.74× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,200.0 | 5,300.0 | 1.74× faster |
| fabs | 3 elements | 259.0 | 149.0 | 1.74× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,305.0 | 750.0 | 1.74× faster |
| integer subtract | 3 elements, int64 | 250.6 | 143.9 | 1.74× faster |
| Output reuse: divide | 512 × 3, float64 | 680.0 | 390.0 | 1.74× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,000.0 | 7,450.0 | 1.74× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 700.0 | 400.0 | 1.75× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 12,800.0 | 7,300.0 | 1.75× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,510.0 | 860.0 | 1.76× faster |
| Arguments: searchsorted right | 512 elements | 650.0 | 370.0 | 1.76× faster |
| left shift | 3 elements | 251.3 | 143.0 | 1.76× faster |
| Output reuse: amax | 512 × 3, float64 | 9,280.0 | 5,280.0 | 1.76× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,500.0 | 5,400.0 | 1.76× faster |
| fromiter | 3 elements | 381.5 | 216.5 | 1.76× faster |
| integer multiply | 3 elements, int64 | 251.8 | 142.8 | 1.76× faster |
| var | 3 elements | 4,601.0 | 2,607.5 | 1.76× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,000.0 | 1,700.0 | 1.76× faster |
| Output reuse: exp | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| integer subtract | 1,024 elements, int64 | 470.6 | 266.5 | 1.77× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| empty like | 3 elements | 204.5 | 115.5 | 1.77× faster |
| Output reuse: radians | 8 × 3, float64 | 275.0 | 155.0 | 1.77× faster |
| array | 3 elements | 220.0 | 123.9 | 1.78× faster |
| Output reuse: expm1 | 8 × 3, float64 | 320.0 | 180.0 | 1.78× faster |
| fmin | 3 elements | 286.5 | 161.0 | 1.78× faster |
| Output reuse: tan | 512 × 3, float64 | 4,565.0 | 2,560.0 | 1.78× faster |
| add | 1,024 elements | 479.4 | 268.5 | 1.79× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,400.0 | 7,500.0 | 1.79× faster |
| integer floor divide | 3 elements, int64 | 250.1 | 139.8 | 1.79× faster |
| Output reuse: divmod | 8 × 3, float64 | 895.0 | 500.0 | 1.79× faster |
| where(condition): 2d | 8 × 2 | 430.0 | 240.0 | 1.79× faster |
| 3D vector component-wise division | pre-existing rows | 259.6 | 144.8 | 1.79× faster |
| frombuffer.writable | 3 elements | 161.0 | 89.5 | 1.80× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 500.0 | 1.80× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 500.0 | 1.80× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 500.0 | 1.80× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 500.0 | 1.80× faster |
| Output reuse: sinh | 8 × 3, float64 | 360.0 | 200.0 | 1.80× faster |
| Output reuse: floor | 512 × 3, float64 | 450.0 | 250.0 | 1.80× faster |
| Output reuse: ceil | 512 × 3, float64 | 450.0 | 250.0 | 1.80× faster |
| subtract | 1,024 elements | 476.0 | 263.9 | 1.80× faster |
| Array protocol: unpickle | 3 int64 elements | 1,939.2 | 1,074.8 | 1.80× faster |
| size | 1,024 elements | 180.5 | 100.0 | 1.80× faster |
| integer pow | 3 elements, int64 | 249.1 | 137.7 | 1.81× faster |
| Array method: copy | 3 elements | 163.4 | 90.2 | 1.81× faster |
| square | 1,024 elements | 435.0 | 240.0 | 1.81× faster |
| Array method: flatten | 3 elements | 164.4 | 90.7 | 1.81× faster |
| Arguments: fromiter count | 8 Python integers | 490.0 | 270.0 | 1.81× faster |
| integer power | 3 elements, int64 | 249.7 | 137.4 | 1.82× faster |
| multiply | 1,024 elements | 479.4 | 263.7 | 1.82× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| size | 3 elements | 181.0 | 99.5 | 1.82× faster |
| fmax | 3 elements | 293.0 | 161.0 | 1.82× faster |
| floor divide | 1,024 elements | 7,500.0 | 4,118.1 | 1.82× faster |
| bitwise or | 1,024 elements | 466.2 | 255.9 | 1.82× faster |
| Output reuse: log2 | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| isfinite | 1,024 elements | 421.0 | 230.5 | 1.83× faster |
| bitwise xor | 1,024 elements | 463.0 | 253.3 | 1.83× faster |
| bitwise and | 1,024 elements | 468.4 | 256.1 | 1.83× faster |
| Array method: prod | 1,024 elements | 1,680.5 | 917.5 | 1.83× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 330.0 | 180.0 | 1.83× faster |
| Output reuse: arctan | 8 × 3, float64 | 330.0 | 180.0 | 1.83× faster |
| copysign | 1,024 elements | 710.0 | 386.0 | 1.84× faster |
| Output reuse: arcsin | 8 × 3, float64 | 350.0 | 190.0 | 1.84× faster |
| sinh | 3 elements | 262.5 | 142.0 | 1.85× faster |
| frombuffer.writable | 1,024 elements | 165.5 | 89.5 | 1.85× faster |
| bitwise or | 3 elements | 249.8 | 135.0 | 1.85× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 315.0 | 170.0 | 1.85× faster |
| Output reuse: negative | 512 × 3, float64 | 445.0 | 240.0 | 1.85× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 1,400.0 | 1.86× faster |
| unique: return counts | 512 elements | 7,220.0 | 3,870.0 | 1.87× faster |
| where(condition): 1d | 8 elements | 280.0 | 150.0 | 1.87× faster |
| rint | 3 elements | 249.5 | 133.5 | 1.87× faster |
| Output reuse: amin | 512 × 3, float64 | 9,285.0 | 4,960.0 | 1.87× faster |
| expm1 | 3 elements | 252.5 | 134.5 | 1.88× faster |
| Output reuse: abs | 512 × 3, float64 | 460.0 | 245.0 | 1.88× faster |
| Output reuse: equal | 512 × 3, float64 | 770.0 | 410.0 | 1.88× faster |
| Output reuse: greater | 512 × 3, float64 | 770.0 | 410.0 | 1.88× faster |
| arctan | 3 elements | 262.0 | 139.5 | 1.88× faster |
| arcsin | 3 elements | 265.0 | 141.0 | 1.88× faster |
| bitwise and | 3 elements | 250.5 | 133.1 | 1.88× faster |
| arcsinh | 3 elements | 276.0 | 146.5 | 1.88× faster |
| 2D vector component-wise division | pre-existing rows | 268.5 | 142.4 | 1.89× faster |
| not equal | 1,024 elements | 585.6 | 310.5 | 1.89× faster |
| logical xor | 3 elements | 250.8 | 132.8 | 1.89× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,800.0 | 1.89× faster |
| in-place floor divide | 1,024 elements | 1,700.0 | 900.0 | 1.89× faster |
| Arguments: sort descending | 512 × 3, float64 | 8,280.0 | 4,380.0 | 1.89× faster |
| Output reuse: log1p | 8 × 3, float64 | 360.0 | 190.0 | 1.89× faster |
| nanmin | 1,024 elements, finite/NaN | 1,744.0 | 919.5 | 1.90× faster |
| nanmax | 1,024 elements, finite/NaN | 1,753.5 | 923.0 | 1.90× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 760.0 | 400.0 | 1.90× faster |
| exp | 3 elements | 247.0 | 130.0 | 1.90× faster |
| integer mod | 3 elements, int64 | 252.0 | 132.6 | 1.90× faster |
| Array method: copy | 1,024 elements | 340.3 | 178.9 | 1.90× faster |
| Output reuse: not equal | 512 × 3, float64 | 780.0 | 410.0 | 1.90× faster |
| Output reuse: less | 512 × 3, float64 | 780.0 | 410.0 | 1.90× faster |
| Output reuse: less equal | 512 × 3, float64 | 780.0 | 410.0 | 1.90× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,750.0 | 6,700.1 | 1.90× faster |
| bitwise xor | 3 elements | 252.3 | 132.5 | 1.90× faster |
| full | 1,024 elements | 672.5 | 352.5 | 1.91× faster |
| squeeze | 1 × 16 × 64 | 240.5 | 126.0 | 1.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,200.0 | 6,900.0 | 1.91× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,200.0 | 6,900.0 | 1.91× faster |
| Output reuse: greater equal | 512 × 3, float64 | 785.0 | 410.0 | 1.91× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 900.0 | 470.0 | 1.91× faster |
| integer not equal | 3 elements, int64 | 251.9 | 131.5 | 1.92× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,850.0 | 6,700.0 | 1.92× faster |
| integer operator.subtract | 1,024 elements, int64 | 479.6 | 249.5 | 1.92× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| sqrt out | 8 elements | 250.0 | 130.0 | 1.92× faster |
| fmin.different | 3 elements | 257.0 | 133.5 | 1.93× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,350.0 | 1.93× faster |
| integer less equal | 3 elements, int64 | 249.8 | 129.7 | 1.93× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,700.0 | 1,400.0 | 1.93× faster |
| divide | 1,024 elements | 483.3 | 250.6 | 1.93× faster |
| integer remainder | 3 elements, int64 | 253.7 | 131.5 | 1.93× faster |
| integer greater equal | 3 elements, int64 | 250.1 | 129.5 | 1.93× faster |
| isscalar | 1,024 elements | 432.0 | 223.5 | 1.93× faster |
| integer less | 3 elements, int64 | 250.9 | 129.8 | 1.93× faster |
| integer equal | 3 elements, int64 | 250.3 | 129.4 | 1.93× faster |
| Output reuse: power | 512 × 3, float64 | 10,160.0 | 5,250.0 | 1.94× faster |
| Output reuse: floor divide | 8 × 3, float64 | 600.0 | 310.0 | 1.94× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 310.0 | 160.0 | 1.94× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 310.0 | 160.0 | 1.94× faster |
| log1p | 3 elements | 266.5 | 137.5 | 1.94× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 471.2 | 242.9 | 1.94× faster |
| signbit | 3 elements | 247.5 | 127.5 | 1.94× faster |
| log10 | 3 elements | 265.0 | 136.5 | 1.94× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,515.0 | 780.0 | 1.94× faster |
| divmod | 1,024 elements | 7,869.7 | 4,051.1 | 1.94× faster |
| true divide | 1,024 elements | 486.5 | 250.4 | 1.94× faster |
| signbit | 1,024 elements | 401.5 | 206.5 | 1.94× faster |
| Arguments: bincount weights | 8 elements | 370.0 | 190.0 | 1.95× faster |
| integer greater | 3 elements, int64 | 252.2 | 129.5 | 1.95× faster |
| frombuffer | 3 elements | 166.0 | 85.0 | 1.95× faster |
| frombuffer | 1,024 elements | 166.0 | 85.0 | 1.95× faster |
| logical or | 3 elements | 255.8 | 130.5 | 1.96× faster |
| integer operator.add | 3 elements, int64 | 262.6 | 133.9 | 1.96× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 570.0 | 290.0 | 1.97× faster |
| Array method: flatten | 1,024 elements | 352.3 | 178.9 | 1.97× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,930.0 | 980.0 | 1.97× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 477.4 | 241.9 | 1.97× faster |
| not equal | 3 elements | 258.6 | 131.0 | 1.97× faster |
| maximum | 1,024 elements | 486.9 | 246.6 | 1.97× faster |
| greater | 3 elements | 257.0 | 130.1 | 1.98× faster |
| logical and | 1,024 elements | 1,000.3 | 506.2 | 1.98× faster |
| Output reuse: copysign | 512 × 3, float64 | 970.0 | 490.0 | 1.98× faster |
| less | 3 elements | 258.1 | 130.2 | 1.98× faster |
| radians | 3 elements | 231.8 | 116.8 | 1.98× faster |
| operator.xor | 1,024 elements | 479.5 | 241.3 | 1.99× faster |
| arctan2 | 3 elements | 269.4 | 135.5 | 1.99× faster |
| right shift | 1,024 elements | 519.2 | 261.1 | 1.99× faster |
| equal | 3 elements | 259.2 | 130.1 | 1.99× faster |
| greater equal | 3 elements | 259.3 | 130.1 | 1.99× faster |
| integer multiply | 1,024 elements, int64 | 764.1 | 383.3 | 1.99× faster |
| less equal | 3 elements | 259.1 | 129.9 | 1.99× faster |
| minimum | 1,024 elements | 489.6 | 245.0 | 2.00× faster |
| operator.divmod | 3 elements | 563.4 | 281.9 | 2.00× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 799.9 | 400.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,200.0 | 600.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 600.0 | 300.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 350.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,250.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 500.0 | 250.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 500.0 | 250.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 450.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 450.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 300.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 400.0 | 200.0 | 2.00× faster |
| deg2rad | 3 elements | 234.0 | 117.0 | 2.00× faster |
| Output reuse: abs | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: logical not | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: invert | 512 × 3, int64 | 460.0 | 230.0 | 2.00× faster |
| isscalar | 3 elements | 434.0 | 217.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 499.9 | 2.00× faster |
| Array method: astype | 3 elements | 203.5 | 101.3 | 2.01× faster |
| rint | 1,024 elements | 432.0 | 215.0 | 2.01× faster |
| degrees | 3 elements | 226.3 | 112.3 | 2.02× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 970.0 | 480.0 | 2.02× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 8,400.0 | 4,150.0 | 2.02× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 8,300.0 | 4,100.0 | 2.02× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 6,700.0 | 3,300.0 | 2.03× faster |
| isfinite | 3 elements | 263.0 | 129.5 | 2.03× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,100.0 | 3,000.0 | 2.03× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,850.0 | 1,400.0 | 2.04× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,500.0 | 2,700.0 | 2.04× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,500.0 | 2,700.0 | 2.04× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,500.0 | 2,700.0 | 2.04× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,000.0 | 4,900.0 | 2.04× faster |
| operator.left shift | 3 elements | 263.6 | 129.1 | 2.04× faster |
| isnan | 3 elements | 259.5 | 127.0 | 2.04× faster |
| isinf | 3 elements | 258.5 | 126.5 | 2.04× faster |
| Array protocol: pickle | 3 int64 elements | 3,139.7 | 1,533.0 | 2.05× faster |
| rad2deg | 3 elements | 230.0 | 112.1 | 2.05× faster |
| integer operator.subtract | 3 elements, int64 | 263.4 | 128.3 | 2.05× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,960.0 | 1,440.0 | 2.06× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,700.0 | 5,200.0 | 2.06× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,700.0 | 5,200.0 | 2.06× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,700.0 | 2.06× faster |
| log2 | 3 elements | 266.0 | 129.0 | 2.06× faster |
| integer operator.multiply | 3 elements, int64 | 263.6 | 127.7 | 2.06× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,125.0 | 3,930.0 | 2.07× faster |
| log | 3 elements | 264.0 | 127.5 | 2.07× faster |
| left shift | 1,024 elements | 501.3 | 242.1 | 2.07× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,900.0 | 1,400.0 | 2.07× faster |
| Output reuse: vecdot | 8 × 3, float64 | 580.0 | 280.0 | 2.07× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,600.0 | 2,700.0 | 2.07× faster |
| Output reuse: concatenate | 8 × 3, float64 | 560.0 | 270.0 | 2.07× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,245.0 | 600.0 | 2.08× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 810.0 | 390.0 | 2.08× faster |
| linspace: dtype=float64 | 512 samples | 3,220.0 | 1,550.0 | 2.08× faster |
| operator.floordiv | 3 elements | 262.4 | 126.2 | 2.08× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,400.0 | 5,000.0 | 2.08× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,300.0 | 4,950.0 | 2.08× faster |
| logical and | 3 elements | 256.0 | 123.0 | 2.08× faster |
| Output reuse: sqrt | 8 × 3, float64 | 250.0 | 120.0 | 2.08× faster |
| Output reuse: ceil | 8 × 3, float64 | 250.0 | 120.0 | 2.08× faster |
| Output reuse: rint | 8 × 3, float64 | 250.0 | 120.0 | 2.08× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,160.0 | 1,035.0 | 2.09× faster |
| operator.right shift | 3 elements | 262.9 | 125.9 | 2.09× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 11,500.0 | 5,500.0 | 2.09× faster |
| Arguments: astype dtype | 8 × 3, float64 | 230.0 | 110.0 | 2.09× faster |
| Output reuse: arccos | 512 × 3, float64 | 5,500.0 | 2,630.0 | 2.09× faster |
| integer divmod | 3 elements, int64 | 555.5 | 265.5 | 2.09× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11,300.0 | 5,400.0 | 2.09× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,200.0 | 1,050.0 | 2.10× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,050.0 | 2.10× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 6,500.0 | 3,100.0 | 2.10× faster |
| full like | 1,024 elements | 824.0 | 392.5 | 2.10× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,050.0 | 500.0 | 2.10× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,360.0 | 1,600.0 | 2.10× faster |
| shape | 1,024 elements | 165.0 | 78.5 | 2.10× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 820.0 | 390.0 | 2.10× faster |
| bincount | 3 elements | 273.5 | 130.0 | 2.10× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,100.0 | 4,800.0 | 2.10× faster |
| operator.right shift | 1,024 elements | 532.2 | 252.4 | 2.11× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,700.0 | 4,600.0 | 2.11× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,700.0 | 4,600.0 | 2.11× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,900.0 | 900.0 | 2.11× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| Output reuse: log10 | 8 × 3, float64 | 360.0 | 170.0 | 2.12× faster |
| integer operator.multiply | 1,024 elements, int64 | 776.8 | 365.9 | 2.12× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 800.0 | 2.12× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,550.0 | 1,200.0 | 2.12× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,550.0 | 1,200.0 | 2.12× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 850.0 | 400.0 | 2.12× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 850.0 | 400.0 | 2.12× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 850.0 | 400.0 | 2.12× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 850.0 | 400.0 | 2.12× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 850.0 | 400.0 | 2.12× faster |
| integer operator.power | 3 elements, int64 | 262.8 | 123.6 | 2.13× faster |
| Output reuse: divmod | 512 × 3, float64 | 12,780.0 | 6,010.0 | 2.13× faster |
| less equal | 1,024 elements | 582.1 | 273.6 | 2.13× faster |
| Output reuse: sign | 512 × 3, float64 | 1,000.0 | 470.0 | 2.13× faster |
| Output reuse: fmax | 512 × 3, float64 | 810.0 | 380.0 | 2.13× faster |
| greater equal | 1,024 elements | 585.2 | 274.4 | 2.13× faster |
| less | 1,024 elements | 582.3 | 273.0 | 2.13× faster |
| Output reuse: floor divide | 512 × 3, float64 | 12,500.0 | 5,860.0 | 2.13× faster |
| shape | 3 elements | 166.5 | 78.0 | 2.13× faster |
| equal | 1,024 elements | 585.3 | 273.9 | 2.14× faster |
| greater | 1,024 elements | 586.6 | 274.0 | 2.14× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,400.0 | 2.14× faster |
| Output reuse: cos | 8 × 3, float64 | 300.0 | 140.0 | 2.14× faster |
| round.decimals | 3 elements | 1,495.5 | 695.0 | 2.15× faster |
| expm1 | 1,024 elements | 2,954.0 | 1,371.0 | 2.15× faster |
| tan | 1,024 elements | 3,704.9 | 1,719.2 | 2.16× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 410.0 | 190.0 | 2.16× faster |
| Output reuse: fmin | 512 × 3, float64 | 820.0 | 380.0 | 2.16× faster |
| hypot | 3 elements | 252.4 | 116.9 | 2.16× faster |
| integer maximum | 3 elements, int64 | 248.8 | 115.2 | 2.16× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,700.0 | 1,250.0 | 2.16× faster |
| Output reuse: exp | 512 × 3, float64 | 3,220.0 | 1,490.0 | 2.16× faster |
| Output reuse: tan | 8 × 3, float64 | 335.0 | 155.0 | 2.16× faster |
| ones like | 1,024 elements | 953.5 | 440.5 | 2.16× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 650.0 | 300.0 | 2.17× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 650.0 | 300.0 | 2.17× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 650.0 | 300.0 | 2.17× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 650.0 | 300.0 | 2.17× faster |
| Arguments: tobytes order | 8 × 3, float64 | 260.0 | 120.0 | 2.17× faster |
| Output reuse: negative | 8 × 3, float64 | 260.0 | 120.0 | 2.17× faster |
| Output reuse: positive | 8 × 3, float64 | 260.0 | 120.0 | 2.17× faster |
| where(condition): 1d | 512 elements | 1,130.0 | 520.0 | 2.17× faster |
| integer minimum | 3 elements, int64 | 248.4 | 114.0 | 2.18× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 8,500.0 | 3,900.0 | 2.18× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,100.0 | 2.18× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 1,100.0 | 2.18× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,550.0 | 3,000.0 | 2.18× faster |
| exp | 1,024 elements | 2,294.0 | 1,050.0 | 2.18× faster |
| integer operator.bitwise or | 3 elements, int64 | 263.5 | 120.5 | 2.19× faster |
| integer operator.remainder | 3 elements, int64 | 265.1 | 121.0 | 2.19× faster |
| Output reuse: arccos | 8 × 3, float64 | 340.0 | 155.0 | 2.19× faster |
| integer operator.bitwise and | 3 elements, int64 | 263.9 | 120.3 | 2.19× faster |
| integer add | 1,024 elements, int64 | 465.5 | 212.1 | 2.19× faster |
| copysign | 3 elements | 276.0 | 125.5 | 2.20× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| Output reuse: power | 8 × 3, float64 | 550.0 | 250.0 | 2.20× faster |
| operator.xor | 3 elements | 264.3 | 120.1 | 2.20× faster |
| operator.left shift | 1,024 elements | 514.0 | 233.4 | 2.20× faster |
| copy | 1,024 elements | 507.0 | 230.0 | 2.20× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,650.0 | 1,200.0 | 2.21× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,650.0 | 1,200.0 | 2.21× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,650.0 | 1,200.0 | 2.21× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,650.0 | 1,200.0 | 2.21× faster |
| result type | 1,024 elements | 143.3 | 64.8 | 2.21× faster |
| result type | 3 elements | 143.2 | 64.7 | 2.21× faster |
| integer absolute | 3 elements, int64 | 233.1 | 105.3 | 2.21× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,400.0 | 2.21× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 620.0 | 280.0 | 2.21× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 8,200.0 | 3,700.0 | 2.22× faster |
| maximum | 3 elements | 255.4 | 115.2 | 2.22× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,940.0 | 875.0 | 2.22× faster |
| count nonzero | 3 elements | 218.5 | 98.5 | 2.22× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,000.0 | 900.0 | 2.22× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 241.5 | 108.4 | 2.23× faster |
| copy | 3 elements | 311.5 | 139.5 | 2.23× faster |
| minimum | 3 elements | 255.3 | 114.3 | 2.23× faster |
| concatenate | 3 elements | 416.0 | 186.0 | 2.24× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,410.0 | 1,970.0 | 2.24× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,250.0 | 2.24× faster |
| around.decimals | 3 elements | 1,473.5 | 657.5 | 2.24× faster |
| integer positive | 1,024 elements, int64 | 412.2 | 183.6 | 2.25× faster |
| Array method: max | 1,024 elements | 495.3 | 220.4 | 2.25× faster |
| Array method: min | 1,024 elements | 499.2 | 222.1 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 899.9 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 899.9 | 400.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 800.0 | 2.25× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 400.0 | 2.25× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 400.0 | 2.25× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 900.0 | 400.0 | 2.25× faster |
| Arguments: transpose axes | 8 × 3, float64 | 360.0 | 160.0 | 2.25× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 360.0 | 160.0 | 2.25× faster |
| Arguments: transpose axes | 512 × 3, float64 | 360.0 | 160.0 | 2.25× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 990.0 | 440.0 | 2.25× faster |
| Output reuse: sign | 8 × 3, float64 | 270.0 | 120.0 | 2.25× faster |
| Output reuse: add | 512 × 3, float64 | 630.0 | 280.0 | 2.25× faster |
| integer positive | 3 elements, int64 | 230.9 | 102.6 | 2.25× faster |
| integer abs | 1,024 elements, int64 | 418.1 | 185.0 | 2.26× faster |
| arctan | 1,024 elements | 3,583.0 | 1,585.0 | 2.26× faster |
| Output reuse: floor | 8 × 3, float64 | 260.0 | 115.0 | 2.26× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,185.0 | 2,290.0 | 2.26× faster |
| integer operator.equal | 3 elements, int64 | 264.6 | 116.8 | 2.27× faster |
| integer negative | 1,024 elements, int64 | 412.9 | 182.0 | 2.27× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,100.0 | 2.27× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,100.0 | 2.27× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,000.0 | 440.0 | 2.27× faster |
| Output reuse: invert | 8 × 3, int64 | 250.0 | 110.0 | 2.27× faster |
| integer operator.less | 3 elements, int64 | 265.6 | 116.8 | 2.27× faster |
| integer operator.less equal | 3 elements, int64 | 265.4 | 116.7 | 2.27× faster |
| integer operator.greater | 3 elements, int64 | 267.7 | 117.6 | 2.28× faster |
| Arguments: interp period | 512 elements | 10,720.0 | 4,705.0 | 2.28× faster |
| positive | 3 elements | 234.9 | 103.0 | 2.28× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 5,300.0 | 2.28× faster |
| integer negative | 3 elements, int64 | 228.8 | 100.2 | 2.28× faster |
| tan | 3 elements | 236.3 | 103.4 | 2.29× faster |
| Output reuse: sin | 8 × 3, float64 | 320.0 | 140.0 | 2.29× faster |
| integer operator.not equal | 3 elements, int64 | 267.2 | 116.8 | 2.29× faster |
| integer operator.greater equal | 3 elements, int64 | 268.2 | 117.1 | 2.29× faster |
| arccos | 3 elements | 240.3 | 104.9 | 2.29× faster |
| Output reuse: cos | 512 × 3, float64 | 4,170.0 | 1,820.0 | 2.29× faster |
| floor | 1,024 elements | 411.5 | 179.4 | 2.29× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,900.0 | 1,700.0 | 2.29× faster |
| ceil | 1,024 elements | 412.6 | 179.8 | 2.29× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,010.0 | 440.0 | 2.30× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,350.0 | 2.30× faster |
| Output reuse: multiply | 512 × 3, float64 | 620.0 | 270.0 | 2.30× faster |
| bitwise not | 1,024 elements | 416.7 | 181.2 | 2.30× faster |
| integer absolute | 1,024 elements, int64 | 425.7 | 185.1 | 2.30× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,000.0 | 2.30× faster |
| cos | 3 elements | 232.9 | 101.2 | 2.30× faster |
| invert | 1,024 elements | 417.8 | 181.3 | 2.30× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,850.0 | 800.0 | 2.31× faster |
| cos | 1,024 elements | 2,832.9 | 1,224.7 | 2.31× faster |
| transpose | 1 × 3 | 290.5 | 125.5 | 2.31× faster |
| Output reuse: isfinite | 8 × 3, float64 | 255.0 | 110.0 | 2.32× faster |
| invert | 3 elements | 234.6 | 100.9 | 2.33× faster |
| sin | 3 elements | 238.5 | 102.5 | 2.33× faster |
| bitwise invert | 1,024 elements | 422.2 | 181.4 | 2.33× faster |
| logical not | 3 elements | 234.4 | 100.5 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 700.0 | 300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 700.0 | 300.0 | 2.33× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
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
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 700.0 | 300.0 | 2.33× faster |
| Output reuse: fabs | 8 × 3, float64 | 280.0 | 120.0 | 2.33× faster |
| Output reuse: subtract | 512 × 3, float64 | 630.0 | 270.0 | 2.33× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 985.0 | 420.0 | 2.35× faster |
| transpose | 16 × 64 | 294.5 | 125.5 | 2.35× faster |
| Output reuse: fmax | 8 × 3, float64 | 400.0 | 170.0 | 2.35× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,300.0 | 6,500.0 | 2.35× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,300.0 | 6,500.0 | 2.35× faster |
| linspace: retstep=True | 512 samples | 3,060.0 | 1,300.0 | 2.35× faster |
| integer operator.add | 1,024 elements, int64 | 475.4 | 201.8 | 2.36× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,350.0 | 6,500.0 | 2.36× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 4,700.0 | 2.36× faster |
| concatenate | 1,024 elements | 868.0 | 367.5 | 2.36× faster |
| Output reuse: isnan | 8 × 3, float64 | 260.0 | 110.0 | 2.36× faster |
| Output reuse: isinf | 8 × 3, float64 | 260.0 | 110.0 | 2.36× faster |
| Output reuse: signbit | 8 × 3, float64 | 260.0 | 110.0 | 2.36× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 14,900.0 | 6,300.0 | 2.37× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,300.0 | 5,200.0 | 2.37× faster |
| bitwise invert | 3 elements | 234.8 | 99.2 | 2.37× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 14,950.0 | 6,300.0 | 2.37× faster |
| prod | 1,024 elements | 2,136.5 | 900.0 | 2.37× faster |
| integer abs | 3 elements, int64 | 232.7 | 98.0 | 2.37× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,850.0 | 1,200.0 | 2.38× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 11,400.0 | 4,800.0 | 2.38× faster |
| Output reuse: divide | 8 × 3, float64 | 380.0 | 160.0 | 2.38× faster |
| arange | 1,024 elements | 445.7 | 187.2 | 2.38× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,520.0 | 5,250.0 | 2.38× faster |
| bool | scalar 1,024 | 182.5 | 76.5 | 2.39× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,300.0 | 6,400.0 | 2.39× faster |
| bitwise not | 3 elements | 237.4 | 99.3 | 2.39× faster |
| Array method: all | 1,024 elements | 1,122.3 | 469.1 | 2.39× faster |
| indices | 32 × 32 | 2,333.0 | 974.5 | 2.39× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 250.0 | 2.40× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,400.0 | 999.9 | 2.40× faster |
| integer operator.negative | 1,024 elements, int64 | 417.9 | 173.9 | 2.40× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,050.0 | 6,250.0 | 2.41× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,650.0 | 1,100.0 | 2.41× faster |
| fliplr | 1,024 elements | 263.0 | 109.0 | 2.41× faster |
| bool | scalar 3 | 183.5 | 76.0 | 2.41× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| around.decimals | 1,024 elements | 2,142.0 | 884.5 | 2.42× faster |
| sign | 3 elements | 237.4 | 97.9 | 2.42× faster |
| integer operator.positive | 1,024 elements, int64 | 425.6 | 175.4 | 2.43× faster |
| arccos | 1,024 elements | 4,278.2 | 1,763.1 | 2.43× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 700.0 | 2.43× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 700.0 | 2.43× faster |
| round.decimals | 1,024 elements | 2,136.0 | 877.5 | 2.43× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,600.0 | 2,300.0 | 2.43× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,600.0 | 2,300.0 | 2.43× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,600.0 | 2,300.0 | 2.43× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,600.0 | 2,300.0 | 2.43× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,350.0 | 6,300.0 | 2.44× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,900.0 | 1,600.0 | 2.44× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 390.0 | 160.0 | 2.44× faster |
| Output reuse: add | 8 × 3, float64 | 390.0 | 160.0 | 2.44× faster |
| Output reuse: multiply | 8 × 3, float64 | 390.0 | 160.0 | 2.44× faster |
| integer operator.absolute | 1,024 elements, int64 | 430.9 | 176.7 | 2.44× faster |
| arcsin | 1,024 elements | 4,212.5 | 1,727.0 | 2.44× faster |
| sqrt | 3 elements | 223.5 | 91.4 | 2.45× faster |
| Output reuse: sum | 512 × 3, float64 | 4,060.0 | 1,660.0 | 2.45× faster |
| reshape | 1,024 elements | 438.5 | 179.0 | 2.45× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,005.0 | 410.0 | 2.45× faster |
| operator.divmod | 1,024 elements | 1,928.5 | 786.2 | 2.45× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,100.0 | 2.45× faster |
| Arguments: index range | 512 × 3, float64 | 17,120.0 | 6,970.0 | 2.46× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,160.0 | 2,500.0 | 2.46× faster |
| Output reuse: subtract | 8 × 3, float64 | 395.0 | 160.0 | 2.47× faster |
| isclose | 1,024 elements | 10,608.0 | 4,290.0 | 2.47× faster |
| linspace: dtype=bool | 512 samples | 3,740.0 | 1,510.0 | 2.48× faster |
| Output reuse: right shift | 512 × 3, int64 | 660.0 | 265.0 | 2.49× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,500.0 | 2,600.0 | 2.50× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 300.0 | 2.50× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 300.0 | 2.50× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 300.0 | 2.50× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 300.0 | 2.50× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,500.0 | 1,400.0 | 2.50× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 500.0 | 200.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 500.0 | 200.0 | 2.50× faster |
| in-place power | 1,024 elements | 750.0 | 300.0 | 2.50× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 400.0 | 160.0 | 2.50× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,305.0 | 920.0 | 2.51× faster |
| fliplr | 3 elements | 273.5 | 109.0 | 2.51× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 9,300.0 | 3,700.0 | 2.51× faster |
| Output reuse: fmin | 8 × 3, float64 | 390.0 | 155.0 | 2.52× faster |
| abs | 3 elements | 233.7 | 92.8 | 2.52× faster |
| unravel index | 3 elements | 501.5 | 199.0 | 2.52× faster |
| pow | 3 elements | 270.8 | 107.3 | 2.52× faster |
| mod | 1,024 elements | 7,455.6 | 2,952.6 | 2.53× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,100.0 | 3,600.0 | 2.53× faster |
| power | 3 elements | 270.9 | 107.1 | 2.53× faster |
| integer divmod | 1,024 elements, int64 | 1,901.8 | 749.9 | 2.54× faster |
| integer operator.invert | 1,024 elements, int64 | 427.2 | 168.4 | 2.54× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,300.0 | 2.54× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 660.0 | 260.0 | 2.54× faster |
| Output reuse: left shift | 512 × 3, int64 | 660.0 | 260.0 | 2.54× faster |
| where | 1,024 elements | 1,095.8 | 431.6 | 2.54× faster |
| 3D vector absolute value | pre-existing rows | 235.2 | 92.5 | 2.54× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 560.0 | 220.0 | 2.55× faster |
| normalize | 1,024 elements | 1,886.9 | 738.4 | 2.56× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 900.0 | 2.56× faster |
| remainder | 1,024 elements | 7,481.7 | 2,924.4 | 2.56× faster |
| absolute | 3 elements | 237.2 | 92.6 | 2.56× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,000.0 | 3,900.0 | 2.56× faster |
| atleast 1d | 3 elements | 229.5 | 89.5 | 2.56× faster |
| take | 1,024 elements | 2,452.5 | 955.0 | 2.57× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 700.0 | 2.57× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,900.0 | 3,850.0 | 2.57× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,700.0 | 4,550.0 | 2.57× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 900.0 | 350.0 | 2.57× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 900.0 | 350.0 | 2.57× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 350.0 | 2.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 350.0 | 2.57× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,300.0 | 4,000.0 | 2.58× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,550.0 | 990.0 | 2.58× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 670.0 | 260.0 | 2.58× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 670.0 | 260.0 | 2.58× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,600.0 | 4,500.0 | 2.58× faster |
| atleast 1d | 1,024 elements | 229.5 | 89.0 | 2.58× faster |
| 2D vector absolute value | pre-existing rows | 236.9 | 91.8 | 2.58× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,200.0 | 2.58× faster |
| negative | 3 elements | 234.4 | 90.5 | 2.59× faster |
| column stack | 1,024 elements | 2,262.5 | 872.0 | 2.59× faster |
| logical or | 1,024 elements | 1,000.0 | 384.8 | 2.60× faster |
| linspace: dtype=int64 | 512 samples | 4,030.0 | 1,550.0 | 2.60× faster |
| logical xor | 1,024 elements | 908.5 | 349.3 | 2.60× faster |
| integer pow | 1,024 elements, int64 | 1,291.9 | 496.7 | 2.60× faster |
| Output reuse: remainder | 8 × 3, float64 | 600.0 | 230.0 | 2.61× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,700.0 | 650.0 | 2.62× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,150.0 | 1,200.0 | 2.62× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 14,700.0 | 5,600.0 | 2.62× faster |
| Output reuse: sinh | 512 × 3, float64 | 7,145.0 | 2,720.0 | 2.63× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,300.0 | 4,300.0 | 2.63× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,300.0 | 4,300.0 | 2.63× faster |
| Output reuse: sin | 512 × 3, float64 | 4,520.0 | 1,720.0 | 2.63× faster |
| add | 3 elements | 251.9 | 95.7 | 2.63× faster |
| atleast 2d | 3 elements | 399.0 | 151.5 | 2.63× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,550.0 | 4,000.0 | 2.64× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,220.0 | 1,220.0 | 2.64× faster |
| intp | scalar 3 | 198.0 | 75.0 | 2.64× faster |
| intp | scalar 1,024 | 198.0 | 75.0 | 2.64× faster |
| arange | 3 elements | 259.5 | 98.2 | 2.64× faster |
| atleast 2d | 1,024 elements | 399.5 | 151.0 | 2.65× faster |
| int64 | scalar 3 | 198.5 | 75.0 | 2.65× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 305.0 | 115.0 | 2.65× faster |
| integer power | 1,024 elements, int64 | 1,293.9 | 486.3 | 2.66× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 799.9 | 300.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 799.9 | 300.0 | 2.67× faster |
| variable-count repeat | 8 elements, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| variable-count repeat | 8 elements, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,200.0 | 4,200.0 | 2.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 800.0 | 300.0 | 2.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 600.0 | 2.67× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,400.0 | 2,400.0 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,000.0 | 750.0 | 2.67× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 800.0 | 300.0 | 2.67× faster |
| integer divide | 1,024 elements, int64 | 1,676.3 | 628.3 | 2.67× faster |
| integer floor divide | 1,024 elements, int64 | 1,395.5 | 522.3 | 2.67× faster |
| integer true divide | 1,024 elements, int64 | 1,681.4 | 628.3 | 2.68× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 15,000.0 | 5,600.0 | 2.68× faster |
| ceil | 3 elements | 231.3 | 85.9 | 2.69× faster |
| floor | 3 elements | 231.7 | 86.0 | 2.69× faster |
| Arguments: tobytes order | 512 × 3, float64 | 970.0 | 360.0 | 2.69× faster |
| sinh | 1,024 elements | 4,921.0 | 1,825.5 | 2.70× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,700.0 | 5,800.0 | 2.71× faster |
| reshape | 3 elements | 466.5 | 172.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,450.0 | 900.0 | 2.72× faster |
| Arguments: reshape copy | 512 × 3, float64 | 980.0 | 360.0 | 2.72× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 505.1 | 185.5 | 2.72× faster |
| Array method: max | 3 elements | 376.1 | 138.0 | 2.73× faster |
| integer operator.power | 1,024 elements, int64 | 1,303.5 | 478.2 | 2.73× faster |
| int64 | scalar 1,024 | 204.5 | 75.0 | 2.73× faster |
| Array method: min | 3 elements | 378.4 | 138.7 | 2.73× faster |
| operator.floordiv | 1,024 elements | 1,408.2 | 513.9 | 2.74× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,100.0 | 4,050.0 | 2.74× faster |
| 2D vector addition | indexed row, tuple as right operand | 515.7 | 187.8 | 2.75× faster |
| integer operator.negative | 3 elements, int64 | 246.1 | 89.6 | 2.75× faster |
| multiply | 3 elements | 250.8 | 91.3 | 2.75× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 800.0 | 2.75× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,600.0 | 2,400.0 | 2.75× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,600.0 | 2,400.0 | 2.75× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,200.0 | 800.0 | 2.75× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 4,950.0 | 1,800.0 | 2.75× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 550.0 | 200.0 | 2.75× faster |
| in-place right shift | 3 elements | 550.0 | 200.0 | 2.75× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,700.0 | 5,700.0 | 2.75× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,100.0 | 3,300.0 | 2.76× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,600.0 | 5,650.0 | 2.76× faster |
| frombuffer.offset | 1,024 elements | 335.5 | 121.5 | 2.76× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,200.0 | 5,500.0 | 2.76× faster |
| frombuffer.offset | 3 elements | 336.5 | 121.5 | 2.77× faster |
| integer operator.invert | 3 elements, int64 | 247.5 | 89.3 | 2.77× faster |
| Array method: prod | 3 elements | 445.5 | 160.5 | 2.78× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,500.0 | 900.0 | 2.78× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,000.0 | 1,800.0 | 2.78× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,500.0 | 899.9 | 2.78× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 514.8 | 185.3 | 2.78× faster |
| integer operator.positive | 3 elements, int64 | 244.8 | 88.1 | 2.78× faster |
| subtract | 3 elements | 254.5 | 91.5 | 2.78× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,350.0 | 4,080.0 | 2.78× faster |
| squeeze | 1 × 3 | 250.5 | 90.0 | 2.78× faster |
| allclose | 1,024 elements | 11,701.5 | 4,204.0 | 2.78× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,697.3 | 609.3 | 2.79× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,600.0 | 5,600.0 | 2.79× faster |
| Output reuse: copysign | 8 × 3, float64 | 390.0 | 140.0 | 2.79× faster |
| Array method: sum | 1,024 elements | 570.8 | 204.9 | 2.79× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,200.0 | 3,300.0 | 2.79× faster |
| integer mod | 1,024 elements, int64 | 1,401.9 | 502.8 | 2.79× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,600.0 | 3,800.0 | 2.79× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,000.0 | 2,150.0 | 2.79× faster |
| 2D vector unary plus | pre-existing rows | 246.9 | 88.2 | 2.80× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,400.0 | 5,500.0 | 2.80× faster |
| in-place bitwise or | 1,024 elements | 700.0 | 250.0 | 2.80× faster |
| 3D vector unary plus | pre-existing rows | 246.7 | 88.0 | 2.80× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 14,300.0 | 5,100.0 | 2.80× faster |
| sign | 1,024 elements | 944.8 | 336.9 | 2.80× faster |
| integer remainder | 1,024 elements, int64 | 1,401.9 | 499.5 | 2.81× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,050.0 | 2,150.0 | 2.81× faster |
| integer operator.absolute | 3 elements, int64 | 245.5 | 87.2 | 2.82× faster |
| sort | 1,024 elements, non-monotonic, repeated | 11,019.5 | 3,908.5 | 2.82× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,100.0 | 5,000.0 | 2.82× faster |
| Output reuse: maximum | 8 × 3, float64 | 395.0 | 140.0 | 2.82× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 507.5 | 179.8 | 2.82× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 500.5 | 177.3 | 2.82× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,800.0 | 1,700.0 | 2.82× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 850.0 | 2.82× faster |
| linspace: endpoint=False | 512 samples | 2,800.0 | 990.0 | 2.83× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,055.0 | 1,080.0 | 2.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,300.0 | 5,400.0 | 2.83× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 850.0 | 300.0 | 2.83× faster |
| matmul | 1,024 elements | 903.5 | 318.5 | 2.84× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 530.8 | 187.0 | 2.84× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,360.0 | 830.0 | 2.84× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 538.1 | 188.9 | 2.85× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,550.0 | 4,400.0 | 2.85× faster |
| sum method: out | 8 × 4 × 3, float64 | 970.0 | 340.0 | 2.85× faster |
| Output reuse: var | 512 × 3, float64 | 13,190.0 | 4,620.0 | 2.85× faster |
| 2D vector addition | indexed row, tuple as left operand | 512.1 | 179.3 | 2.86× faster |
| variable-count repeat | 8 elements, int64, reversed | 999.9 | 350.0 | 2.86× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,000.0 | 2,100.0 | 2.86× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,000.0 | 350.0 | 2.86× faster |
| Output reuse: minimum | 8 × 3, float64 | 400.0 | 140.0 | 2.86× faster |
| unravel index | 1,024 elements | 1,964.5 | 687.0 | 2.86× faster |
| 3D vector addition | indexed row, tuple as right operand | 541.4 | 189.3 | 2.86× faster |
| nonzero | 3 elements | 401.5 | 140.0 | 2.87× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 517.8 | 180.5 | 2.87× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,600.0 | 2,300.0 | 2.87× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,500.0 | 5,400.0 | 2.87× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 8,900.0 | 3,100.0 | 2.87× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 8,900.0 | 3,100.0 | 2.87× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,300.0 | 800.0 | 2.88× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 504.6 | 175.2 | 2.88× faster |
| flip | 1,024 elements | 361.5 | 125.5 | 2.88× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,900.0 | 1,700.0 | 2.88× faster |
| flip | 3 elements | 361.0 | 125.0 | 2.89× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 900.0 | 2.89× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 13,000.0 | 4,500.0 | 2.89× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,700.0 | 3,700.0 | 2.89× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,408.4 | 486.7 | 2.89× faster |
| log2 | 1,024 elements | 3,117.5 | 1,076.5 | 2.90× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 517.2 | 178.5 | 2.90× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,750.0 | 4,400.0 | 2.90× faster |
| log | 1,024 elements | 3,137.5 | 1,075.0 | 2.92× faster |
| where(condition): 2d | 512 × 2 | 4,500.0 | 1,540.0 | 2.92× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 13,150.0 | 4,500.0 | 2.92× faster |
| outer | 1,024 elements | 7,218.5 | 2,470.0 | 2.92× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| array equiv | 3 elements | 1,059.5 | 361.5 | 2.93× faster |
| linalg.norm | 1,024 elements | 1,202.7 | 410.2 | 2.93× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,490.0 | 1,530.0 | 2.93× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,260.0 | 770.0 | 2.94× faster |
| Output reuse: log | 512 × 3, float64 | 4,520.0 | 1,540.0 | 2.94× faster |
| 3D vector addition | indexed row, tuple as left operand | 537.1 | 182.9 | 2.94× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,500.0 | 4,250.0 | 2.94× faster |
| empty like | 1,024 elements | 332.5 | 113.0 | 2.94× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,650.0 | 900.0 | 2.94× faster |
| array equiv | 1,024 elements | 1,492.0 | 506.5 | 2.95× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 560.0 | 190.0 | 2.95× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,500.0 | 2,200.0 | 2.95× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,550.0 | 1,200.0 | 2.96× faster |
| log1p | 1,024 elements | 4,852.0 | 1,639.5 | 2.96× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 543.9 | 183.7 | 2.96× faster |
| Output reuse: less | 8 × 3, float64 | 415.0 | 140.0 | 2.96× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 920.0 | 310.0 | 2.97× faster |
| array equal | 3 elements | 888.5 | 299.0 | 2.97× faster |
| Arguments: var correction | 512 × 3, float64 | 13,295.0 | 4,470.0 | 2.97× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,270.0 | 4,460.0 | 2.98× faster |
| Arguments: index range | 8 × 3, float64 | 1,250.0 | 420.0 | 2.98× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,060.0 | 2,370.0 | 2.98× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 531.4 | 178.3 | 2.98× faster |
| array equal | 1,024 elements | 1,324.5 | 444.0 | 2.98× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,365.0 | 4,480.0 | 2.98× faster |
| diagonal | 32 × 32 | 465.5 | 156.0 | 2.98× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 542.9 | 181.8 | 2.99× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,270.0 | 760.0 | 2.99× faster |
| diagonal | 1 × 3 | 466.0 | 155.5 | 3.00× faster |
| in-place mod | 3 elements | 599.9 | 200.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 899.9 | 300.0 | 3.00× faster |
| variable-count repeat | 8 elements, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 800.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 500.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,600.0 | 2,200.0 | 3.00× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,900.0 | 2,300.0 | 3.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,100.0 | 700.0 | 3.00× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,200.0 | 400.0 | 3.00× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 300.0 | 100.0 | 3.00× faster |
| in-place power | 3 elements | 300.0 | 100.0 | 3.00× faster |
| Output reuse: round | 512 × 3, float64 | 840.0 | 280.0 | 3.00× faster |
| arctan2 | 1,024 elements | 8,663.8 | 2,886.4 | 3.00× faster |
| diag | 32 elements | 982.0 | 326.0 | 3.01× faster |
| Output reuse: cumprod | 512 × 3, float64 | 3,980.0 | 1,320.0 | 3.02× faster |
| divmod | 3 elements | 599.1 | 198.6 | 3.02× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 13,000.0 | 4,300.0 | 3.02× faster |
| 3D vector negation | pre-existing rows | 250.5 | 82.7 | 3.03× faster |
| Array method: astype | 1,024 elements | 627.2 | 206.7 | 3.03× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 760.0 | 250.0 | 3.04× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,000.0 | 2,300.0 | 3.04× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,000.0 | 2,300.0 | 3.04× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,055.0 | 1,330.0 | 3.05× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,100.0 | 2,000.0 | 3.05× faster |
| clip | 1,024 elements | 1,948.7 | 638.7 | 3.05× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,750.0 | 900.0 | 3.06× faster |
| trace | 32 × 32 | 727.0 | 237.5 | 3.06× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,500.0 | 490.0 | 3.06× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,050.0 | 2,300.0 | 3.07× faster |
| 3D vector addition | pre-existing rows | 264.0 | 86.0 | 3.07× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,900.0 | 4,200.0 | 3.07× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 430.0 | 140.0 | 3.07× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,600.0 | 4,100.0 | 3.07× faster |
| Output reuse: logical not | 512 × 3, float64 | 830.0 | 270.0 | 3.07× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,630.0 | 530.0 | 3.08× faster |
| 2D vector negation | pre-existing rows | 251.9 | 81.9 | 3.08× faster |
| Output reuse: equal | 8 × 3, float64 | 400.0 | 130.0 | 3.08× faster |
| Output reuse: greater equal | 8 × 3, float64 | 400.0 | 130.0 | 3.08× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,540.0 | 500.0 | 3.08× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,080.0 | 350.0 | 3.09× faster |
| squared distance | 1,024 elements | 1,345.1 | 435.7 | 3.09× faster |
| 2D vector addition | existing row, tuple as right operand | 426.4 | 138.1 | 3.09× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,400.0 | 1,100.0 | 3.09× faster |
| Output reuse: std | 512 × 3, float64 | 13,755.0 | 4,450.0 | 3.09× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,500.0 | 2,100.0 | 3.10× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,500.0 | 2,100.0 | 3.10× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 1,000.0 | 3.10× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,000.0 | 3.10× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,000.0 | 3.10× faster |
| 2D vector subtraction | existing row, tuple as right operand | 418.3 | 134.8 | 3.10× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,900.0 | 1,900.0 | 3.11× faster |
| integer true divide | 3 elements, int64 | 522.4 | 168.2 | 3.11× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,805.0 | 580.0 | 3.11× faster |
| 2D vector addition | pre-existing rows | 263.4 | 84.5 | 3.12× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,810.0 | 580.0 | 3.12× faster |
| Output reuse: clip | 8 × 3, float64 | 1,250.0 | 400.0 | 3.12× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,950.0 | 1,900.0 | 3.13× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,950.0 | 1,900.0 | 3.13× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 421.9 | 134.7 | 3.13× faster |
| Array method: any | 3 elements | 735.0 | 234.5 | 3.13× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,450.0 | 1,100.0 | 3.14× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,450.0 | 1,100.0 | 3.14× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 700.0 | 3.14× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 700.0 | 3.14× faster |
| isneginf | 1,024 elements | 1,294.0 | 411.5 | 3.14× faster |
| diag | 3 elements | 733.5 | 233.0 | 3.15× faster |
| Output reuse: not equal | 8 × 3, float64 | 410.0 | 130.0 | 3.15× faster |
| Output reuse: less equal | 8 × 3, float64 | 410.0 | 130.0 | 3.15× faster |
| Output reuse: greater | 8 × 3, float64 | 410.0 | 130.0 | 3.15× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,000.0 | 1,900.0 | 3.16× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,340.0 | 740.0 | 3.16× faster |
| random.rand | 1,024 elements | 3,841.5 | 1,214.5 | 3.16× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,220.0 | 700.0 | 3.17× faster |
| 3D vector addition | existing row, tuple as right operand | 441.4 | 139.0 | 3.18× faster |
| 3D vector subtraction | pre-existing rows | 262.9 | 82.7 | 3.18× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,000.0 | 2,200.0 | 3.18× faster |
| Arguments: reshape copy | 8 × 3, float64 | 700.0 | 220.0 | 3.18× faster |
| vstack | 1,024 elements | 1,908.5 | 598.5 | 3.19× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,670.0 | 1,460.0 | 3.20× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 500.0 | 3.20× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 250.0 | 3.20× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 800.0 | 250.0 | 3.20× faster |
| Output reuse: positive | 512 × 3, float64 | 800.0 | 250.0 | 3.20× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,765.0 | 4,300.0 | 3.20× faster |
| matmul | 3 elements | 463.1 | 144.4 | 3.21× faster |
| linalg.det | 32 × 32 | 6,316.6 | 1,967.8 | 3.21× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,100.0 | 1,900.0 | 3.21× faster |
| Arguments: fromiter count | 512 Python integers | 7,020.0 | 2,180.0 | 3.22× faster |
| Arguments: std correction | 512 × 3, float64 | 13,850.0 | 4,300.0 | 3.22× faster |
| eye | 32 × 32 | 1,027.5 | 318.5 | 3.23× faster |
| 3D vector component-wise multiplication | pre-existing rows | 264.0 | 81.8 | 3.23× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,930.0 | 4,310.0 | 3.23× faster |
| 3D vector subtraction | existing row, tuple as right operand | 445.0 | 137.5 | 3.24× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,370.0 | 1,350.0 | 3.24× faster |
| 2D vector subtraction | existing row, tuple as left operand | 424.8 | 130.9 | 3.25× faster |
| 2D vector subtraction | pre-existing rows | 263.9 | 81.2 | 3.25× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,900.0 | 1,200.0 | 3.25× faster |
| count nonzero | 1,024 elements | 584.0 | 179.5 | 3.25× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 440.1 | 135.2 | 3.26× faster |
| sort | 3 elements, non-monotonic | 588.0 | 180.5 | 3.26× faster |
| 2D vector component-wise multiplication | pre-existing rows | 262.3 | 80.5 | 3.26× faster |
| dot | 1,024 elements | 813.5 | 249.4 | 3.26× faster |
| random.rand | 3 elements | 396.5 | 121.5 | 3.26× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 411.9 | 126.2 | 3.26× faster |
| trace | 1 × 3 | 705.0 | 216.0 | 3.26× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 20,250.0 | 6,200.0 | 3.27× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 427.0 | 130.3 | 3.28× faster |
| determinant | 32 × 32 | 6,344.9 | 1,935.0 | 3.28× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,900.0 | 2,100.0 | 3.29× faster |
| Arguments: take clip | 8 × 3, float64 | 690.0 | 210.0 | 3.29× faster |
| Arguments: index tuple | 512 × 3, float64 | 920.0 | 280.0 | 3.29× faster |
| 2D vector addition | existing row, tuple as left operand | 428.2 | 130.3 | 3.29× faster |
| eye | 2 × 2 | 712.0 | 216.5 | 3.29× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,100.0 | 1,850.0 | 3.30× faster |
| vecdot | 3 elements | 435.5 | 132.0 | 3.30× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,345.0 | 710.0 | 3.30× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 421.8 | 127.6 | 3.31× faster |
| Arguments: searchsorted right | 8 elements | 630.0 | 190.0 | 3.32× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,010.0 | 2,110.0 | 3.32× faster |
| integer divide | 3 elements, int64 | 529.7 | 159.4 | 3.32× faster |
| fromiter | 1,024 elements | 13,605.0 | 4,093.0 | 3.32× faster |
| column stack | 3 elements | 1,277.5 | 383.5 | 3.33× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,000.0 | 2,100.0 | 3.33× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,000.0 | 6,000.0 | 3.33× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,000.0 | 300.0 | 3.33× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,000.0 | 300.0 | 3.33× faster |
| in-place bitwise and | 3 elements | 500.0 | 150.0 | 3.33× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,870.0 | 560.0 | 3.34× faster |
| operator.matmul | 1,024 elements | 932.5 | 278.5 | 3.35× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 432.9 | 128.9 | 3.36× faster |
| cumprod | 1,024 elements | 4,257.0 | 1,266.9 | 3.36× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,700.0 | 1,100.0 | 3.36× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,700.0 | 1,100.0 | 3.36× faster |
| 3D vector subtraction | existing row, tuple as left operand | 448.0 | 132.9 | 3.37× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,100.0 | 2,100.0 | 3.38× faster |
| rollaxis | 16 × 64 | 512.5 | 151.5 | 3.38× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,220.0 | 360.0 | 3.39× faster |
| Arguments: unique equal nan | 512 elements | 7,695.0 | 2,270.0 | 3.39× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,900.0 | 1,150.0 | 3.39× faster |
| in-place mod | 1,024 elements | 1,700.0 | 500.0 | 3.40× faster |
| rollaxis | 1 × 3 | 512.0 | 150.0 | 3.41× faster |
| 3D vector addition | existing row, tuple as left operand | 450.4 | 131.9 | 3.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,100.0 | 1,200.0 | 3.42× faster |
| random.uniform | 1,024 elements | 4,626.0 | 1,351.5 | 3.42× faster |
| repeat | 1,024 elements | 1,738.0 | 507.5 | 3.42× faster |
| positive | 1,024 elements | 631.3 | 183.6 | 3.44× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 441.6 | 128.4 | 3.44× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 454.5 | 132.0 | 3.44× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,240.0 | 360.0 | 3.44× faster |
| inner | 1,024 elements | 949.5 | 274.5 | 3.46× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 450.0 | 130.0 | 3.46× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 450.0 | 130.0 | 3.46× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 450.0 | 130.0 | 3.46× faster |
| Output reuse: left shift | 8 × 3, int64 | 450.0 | 130.0 | 3.46× faster |
| Output reuse: right shift | 8 × 3, int64 | 450.0 | 130.0 | 3.46× faster |
| diff | 1,024 elements | 1,542.0 | 444.5 | 3.47× faster |
| Output reuse: mean | 512 × 3, float64 | 5,305.0 | 1,525.0 | 3.48× faster |
| Arguments: index tuple | 8 × 3, float64 | 940.0 | 270.0 | 3.48× faster |
| vstack | 3 elements | 1,385.5 | 396.5 | 3.49× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 200.0 | 3.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 200.0 | 3.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 200.0 | 3.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 200.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 700.0 | 200.0 | 3.50× faster |
| in-place bitwise and | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| in-place bitwise xor | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| in-place right shift | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| Output reuse: argmax | 8 × 3, float64 | 630.0 | 180.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 399.9 | 3.50× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,150.0 | 2,600.0 | 3.52× faster |
| Arguments: astype dtype | 512 × 3, float64 | 880.0 | 250.0 | 3.52× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,235.0 | 1,200.0 | 3.53× faster |
| sin | 1,024 elements | 4,098.6 | 1,160.0 | 3.53× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,680.0 | 475.0 | 3.54× faster |
| Output reuse: hypot | 8 × 3, float64 | 460.0 | 130.0 | 3.54× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,900.0 | 1,100.0 | 3.55× faster |
| Arguments: take wrap | 8 × 3, float64 | 710.0 | 200.0 | 3.55× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 700.0 | 3.57× faster |
| diff | 3 elements | 1,303.0 | 364.0 | 3.58× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,600.0 | 2,950.0 | 3.59× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,600.0 | 1,000.0 | 3.60× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 250.0 | 3.60× faster |
| meshgrid | two 32-element vectors | 7,059.5 | 1,959.5 | 3.60× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,940.0 | 1,090.0 | 3.61× faster |
| ravel multi index | 3 elements | 611.5 | 169.0 | 3.62× faster |
| all | 1,024 elements | 1,547.3 | 427.6 | 3.62× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 800.0 | 3.62× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,450.0 | 400.0 | 3.62× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,000.0 | 1,650.0 | 3.64× faster |
| Output reuse: prod | 512 × 3, float64 | 3,860.0 | 1,060.0 | 3.64× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 430.2 | 118.1 | 3.64× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,850.0 | 1,600.0 | 3.66× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 900.0 | 3.67× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 600.0 | 3.67× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 600.0 | 3.67× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,100.0 | 300.0 | 3.67× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,100.0 | 300.0 | 3.67× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,100.0 | 300.0 | 3.67× faster |
| in-place bitwise or | 3 elements | 550.0 | 150.0 | 3.67× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,760.0 | 480.0 | 3.67× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,760.0 | 480.0 | 3.67× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 260.5 | 71.0 | 3.67× faster |
| squared length | 1,024 elements | 849.7 | 231.3 | 3.67× faster |
| Array protocol: iter | 3 int64 elements | 386.9 | 105.3 | 3.67× faster |
| Array protocol: iter | 1,024 int64 elements | 19,253.5 | 5,233.6 | 3.68× faster |
| arcsinh | 1,024 elements | 6,710.5 | 1,822.5 | 3.68× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,659.0 | 5,331.4 | 3.69× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,600.0 | 2,600.0 | 3.69× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 9,805.0 | 2,650.0 | 3.70× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,850.0 | 499.9 | 3.70× faster |
| take | 3 elements | 617.0 | 166.5 | 3.71× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,300.0 | 350.0 | 3.71× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,300.0 | 350.0 | 3.71× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,600.0 | 2,850.0 | 3.72× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,350.0 | 361.8 | 3.73× faster |
| Output reuse: stack | 8 × 3, float64 | 1,570.0 | 420.0 | 3.74× faster |
| cross | 1,024 × 3 | 16,611.0 | 4,441.7 | 3.74× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 750.0 | 200.0 | 3.75× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 750.0 | 200.0 | 3.75× faster |
| moveaxis | 1 × 3 | 1,719.5 | 457.0 | 3.76× faster |
| distance | 1,024 elements | 1,784.9 | 474.2 | 3.76× faster |
| Output reuse: argmin | 8 × 3, float64 | 640.0 | 170.0 | 3.76× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,900.0 | 1,300.0 | 3.77× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,900.0 | 1,300.0 | 3.77× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 900.0 | 3.78× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 3,400.0 | 900.0 | 3.78× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 899.9 | 3.78× faster |
| integer operator.true divide | 3 elements, int64 | 536.3 | 141.8 | 3.78× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,650.0 | 700.0 | 3.79× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,600.0 | 950.0 | 3.79× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,800.0 | 999.9 | 3.80× faster |
| moveaxis | 16 × 64 | 1,736.5 | 456.5 | 3.80× faster |
| integer operator.matmul | 3 elements, int64 | 471.0 | 123.8 | 3.80× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,520.0 | 1,450.0 | 3.81× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,365.0 | 1,670.0 | 3.81× faster |
| stack | 1,024 elements | 1,898.9 | 497.5 | 3.82× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 550.0 | 3.82× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,200.0 | 1,100.0 | 3.82× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 840.0 | 220.0 | 3.82× faster |
| broadcast arrays | 3 elements | 832.5 | 218.0 | 3.82× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,280.0 | 335.0 | 3.82× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,670.0 | 1,220.0 | 3.83× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,300.0 | 600.0 | 3.83× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 845.0 | 220.0 | 3.84× faster |
| isposinf | 1,024 elements | 1,587.0 | 412.0 | 3.85× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 810.0 | 210.0 | 3.86× faster |
| argmax | 1,024 elements | 1,206.5 | 311.5 | 3.87× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 2,500.0 | 3.88× faster |
| Arguments: take clip | 512 × 3, float64 | 3,690.0 | 950.0 | 3.88× faster |
| broadcast arrays | 1,024 elements | 826.0 | 212.5 | 3.89× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 900.0 | 3.89× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 900.0 | 3.89× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 900.0 | 3.89× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,325.0 | 340.0 | 3.90× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,900.0 | 1,000.0 | 3.90× faster |
| Arguments: full like shape | 8 × 3, float64 | 820.0 | 210.0 | 3.90× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,350.0 | 600.0 | 3.92× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,650.0 | 420.0 | 3.93× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,150.0 | 800.0 | 3.94× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,150.0 | 800.0 | 3.94× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 9,900.0 | 2,500.0 | 3.96× faster |
| degrees | 1,024 elements | 1,203.9 | 303.4 | 3.97× faster |
| interp.unordered | 3 elements | 639.5 | 161.0 | 3.97× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,630.0 | 410.0 | 3.98× faster |
| identity | 32 × 32 | 1,368.5 | 344.0 | 3.98× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,870.0 | 470.0 | 3.98× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,115.0 | 280.0 | 3.98× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,115.0 | 280.0 | 3.98× faster |
| rad2deg | 1,024 elements | 1,199.3 | 300.1 | 4.00× faster |
| unique: return index | 512 elements | 13,215.0 | 3,305.0 | 4.00× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,400.0 | 600.0 | 4.00× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 350.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 350.0 | 4.00× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 200.0 | 4.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 200.0 | 4.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 200.0 | 4.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,000.0 | 250.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 800.0 | 200.0 | 4.00× faster |
| in-place left shift | 1,024 elements | 800.0 | 200.0 | 4.00× faster |
| full like | 3 elements | 622.0 | 154.5 | 4.03× faster |
| Array protocol: repr | 1,024 int64 elements | 15,832.0 | 3,930.8 | 4.03× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,570.0 | 880.0 | 4.06× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,360.0 | 1,320.0 | 4.06× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,250.0 | 800.0 | 4.06× faster |
| ix  | 1,024 elements | 1,461.4 | 359.6 | 4.06× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,565.0 | 385.0 | 4.06× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 775.0 | 190.0 | 4.08× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,455.0 | 1,330.0 | 4.10× faster |
| full | 3 elements | 480.5 | 117.0 | 4.11× faster |
| flatnonzero | 3 elements | 764.5 | 186.0 | 4.11× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 900.0 | 4.11× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 800.0 | 4.12× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| ix  | 3 elements | 1,457.8 | 353.0 | 4.13× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,450.0 | 350.0 | 4.14× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 580.0 | 140.0 | 4.14× faster |
| sin out | 512 elements | 2,720.0 | 655.0 | 4.15× faster |
| where | 3 elements | 491.0 | 118.1 | 4.16× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 600.0 | 4.17× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,500.0 | 600.0 | 4.17× faster |
| vecdot | 1,024 elements | 888.0 | 213.0 | 4.17× faster |
| Arguments: ones like shape | 8 × 3, float64 | 835.0 | 200.0 | 4.17× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 13,800.0 | 3,300.0 | 4.18× faster |
| broadcast shapes | 3 elements | 818.0 | 195.5 | 4.18× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,100.0 | 500.0 | 4.20× faster |
| broadcast shapes | 1,024 elements | 823.0 | 195.5 | 4.21× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,100.0 | 260.0 | 4.23× faster |
| cumsum | 1,024 elements | 4,259.5 | 1,004.0 | 4.24× faster |
| hypot | 1,024 elements | 3,028.3 | 713.0 | 4.25× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,550.0 | 600.0 | 4.25× faster |
| searchsorted | 3 elements | 592.0 | 139.0 | 4.26× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,200.0 | 750.0 | 4.27× faster |
| identity | 2 × 2 | 1,041.0 | 243.5 | 4.28× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,755.0 | 410.0 | 4.28× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 350.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 350.0 | 4.29× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,800.0 | 420.0 | 4.29× faster |
| ptp | 1,024 elements | 1,577.0 | 366.5 | 4.30× faster |
| interp | 3 elements | 657.0 | 152.5 | 4.31× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,300.0 | 300.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,300.0 | 300.0 | 4.33× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,600.0 | 600.0 | 4.33× faster |
| stack | 3 elements | 1,348.1 | 310.8 | 4.34× faster |
| Array protocol: contains | 1,024 int64 elements | 1,132.2 | 259.9 | 4.36× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,135.0 | 490.0 | 4.36× faster |
| around | 1,024 elements | 911.5 | 209.0 | 4.36× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,215.0 | 505.0 | 4.39× faster |
| log10 | 1,024 elements | 4,716.0 | 1,075.0 | 4.39× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,625.0 | 370.0 | 4.39× faster |
| Array method: sum | 3 elements | 378.2 | 86.0 | 4.40× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,200.0 | 500.0 | 4.40× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 500.0 | 4.40× faster |
| round | 1,024 elements | 800.2 | 181.2 | 4.42× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,550.0 | 350.0 | 4.43× faster |
| expand dims | 1,024 elements | 1,047.5 | 236.0 | 4.44× faster |
| expand dims | 3 elements | 1,042.5 | 234.5 | 4.45× faster |
| Output reuse: log10 | 512 × 3, float64 | 6,820.0 | 1,530.0 | 4.46× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 13,400.0 | 3,000.0 | 4.47× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,100.0 | 470.0 | 4.47× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 31,115.0 | 6,945.0 | 4.48× faster |
| 2D vector cross product | pre-existing rows | 316.0 | 70.5 | 4.48× faster |
| interp.unordered | 1,024 elements | 50,098.5 | 11,146.0 | 4.49× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 400.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 400.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 400.0 | 4.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,150.0 | 700.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,350.0 | 300.0 | 4.50× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,800.0 | 400.0 | 4.50× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,700.0 | 600.0 | 4.50× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,700.0 | 600.0 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 900.0 | 200.0 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 900.0 | 200.0 | 4.50× faster |
| repeat | 3 elements | 571.5 | 127.0 | 4.50× faster |
| Array method: mean | 1,024 elements | 1,567.5 | 347.5 | 4.51× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,760.0 | 390.0 | 4.51× faster |
| operator.matmul | 3 elements | 492.0 | 109.0 | 4.51× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 350.0 | 4.57× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 350.0 | 4.57× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,600.0 | 350.0 | 4.57× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 600.0 | 4.58× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 31,400.0 | 6,850.0 | 4.58× faster |
| Array method: all | 3 elements | 634.3 | 137.5 | 4.61× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,390.0 | 300.0 | 4.63× faster |
| hstack | 1,024 elements | 1,485.7 | 319.8 | 4.65× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,560.0 | 550.0 | 4.65× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 27,810.0 | 5,970.0 | 4.66× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 700.0 | 150.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,400.0 | 299.9 | 4.67× faster |
| nansum | 1,024 elements, finite/NaN | 4,445.5 | 945.0 | 4.70× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,540.0 | 325.0 | 4.74× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,560.0 | 540.0 | 4.74× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,800.0 | 800.0 | 4.75× faster |
| std | 1,024 elements | 5,843.0 | 1,220.0 | 4.79× faster |
| ravel multi index | 1,024 elements | 3,675.0 | 767.0 | 4.79× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 500.0 | 4.80× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,400.0 | 500.0 | 4.80× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,910.0 | 2,060.0 | 4.81× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,215.0 | 460.0 | 4.82× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,220.0 | 460.0 | 4.83× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,900.0 | 2,050.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,450.0 | 300.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,450.0 | 300.0 | 4.83× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,450.0 | 300.0 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,450.0 | 300.0 | 4.83× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,645.0 | 5,925.0 | 4.83× faster |
| argmin | 3 elements | 668.5 | 138.0 | 4.84× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,650.0 | 340.0 | 4.85× faster |
| Output reuse: amax | 8 × 3, float64 | 1,270.0 | 260.0 | 4.88× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,400.0 | 900.0 | 4.89× faster |
| fabs | 1,024 elements | 1,534.5 | 313.5 | 4.89× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,400.0 | 1,100.0 | 4.91× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,400.0 | 1,100.0 | 4.91× faster |
| argmax | 3 elements | 669.0 | 136.0 | 4.92× faster |
| inner | 3 elements | 521.0 | 105.5 | 4.94× faster |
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
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 600.0 | 5.00× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,550.0 | 310.0 | 5.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,500.0 | 300.0 | 5.00× faster |
| in-place floor divide | 3 elements | 500.0 | 100.0 | 5.00× faster |
| in-place left shift | 3 elements | 500.0 | 100.0 | 5.00× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,450.0 | 290.0 | 5.00× faster |
| Arguments: take wrap | 512 × 3, float64 | 4,750.0 | 950.0 | 5.00× faster |
| Output reuse: stack | 512 × 3, float64 | 4,485.0 | 890.0 | 5.04× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,365.0 | 5,005.0 | 5.07× faster |
| broadcast to | 3 elements | 1,489.5 | 293.5 | 5.07× faster |
| sum | 1,024 elements | 1,075.3 | 211.8 | 5.08× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 13,800.0 | 2,700.0 | 5.11× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,525.0 | 4,990.0 | 5.12× faster |
| broadcast to | 1,024 elements | 1,504.5 | 294.0 | 5.12× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,985.0 | 580.0 | 5.15× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,900.0 | 2,700.0 | 5.15× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,550.0 | 300.0 | 5.17× faster |
| Output reuse: round | 8 × 3, float64 | 620.0 | 120.0 | 5.17× faster |
| zeros like: dtype=int | 512 elements | 880.0 | 170.0 | 5.18× faster |
| zeros like: dtype=float | 512 elements | 880.0 | 170.0 | 5.18× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 14,000.0 | 2,700.0 | 5.19× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,505.0 | 1,060.0 | 5.19× faster |
| zeros like | 1,024 elements | 856.9 | 164.9 | 5.20× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| argsort | 3 elements, non-monotonic | 765.0 | 147.0 | 5.20× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,310.0 | 635.0 | 5.21× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,830.0 | 4,955.0 | 5.21× faster |
| Array method: any | 1,024 elements | 1,231.0 | 236.0 | 5.22× faster |
| meshgrid | two 3-element vectors | 6,334.0 | 1,212.0 | 5.23× faster |
| dot | 3 elements | 381.7 | 73.0 | 5.23× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 25,865.0 | 4,940.0 | 5.24× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 13,900.0 | 2,650.0 | 5.25× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,200.0 | 800.0 | 5.25× faster |
| array | 1,024 elements | 20,964.0 | 3,974.9 | 5.27× faster |
| 3D vector dot product | pre-existing rows | 383.7 | 72.6 | 5.29× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,480.0 | 280.0 | 5.29× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,610.0 | 5,030.0 | 5.29× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,800.0 | 2,600.0 | 5.31× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 600.0 | 5.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 599.9 | 5.33× faster |
| amin | 1,024 elements | 965.1 | 180.8 | 5.34× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,790.0 | 710.0 | 5.34× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 26,815.0 | 5,010.0 | 5.35× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,375.0 | 630.0 | 5.36× faster |
| 2D vector dot product | pre-existing rows | 383.6 | 71.5 | 5.37× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,510.0 | 840.0 | 5.37× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,500.0 | 2,700.0 | 5.37× faster |
| Output reuse: amin | 8 × 3, float64 | 1,290.0 | 240.0 | 5.38× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 500.0 | 5.40× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,700.0 | 500.0 | 5.40× faster |
| around | 3 elements | 675.0 | 125.0 | 5.40× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,920.0 | 4,980.0 | 5.41× faster |
| amax | 1,024 elements | 981.9 | 180.9 | 5.43× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 700.0 | 5.43× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 14,150.0 | 2,600.0 | 5.44× faster |
| zeros like: dtype=bool | 8 elements | 735.0 | 135.0 | 5.44× faster |
| interp | 1,024 elements | 4,777.0 | 876.5 | 5.45× faster |
| nonzero | 1,024 elements | 3,081.0 | 565.0 | 5.45× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,000.0 | 1,100.0 | 5.45× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,125.0 | 4,960.0 | 5.47× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 14,500.0 | 2,650.0 | 5.47× faster |
| flatnonzero | 1,024 elements | 3,339.0 | 610.0 | 5.47× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,200.0 | 400.0 | 5.50× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,200.0 | 400.0 | 5.50× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 600.0 | 5.50× faster |
| in-place bitwise xor | 3 elements | 550.0 | 100.0 | 5.50× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,370.0 | 430.0 | 5.51× faster |
| array split | 1,024 elements | 3,891.0 | 704.5 | 5.52× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,660.0 | 300.0 | 5.53× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,320.0 | 600.0 | 5.53× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,850.0 | 515.0 | 5.53× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,400.0 | 2,600.0 | 5.54× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 14,500.0 | 2,600.0 | 5.58× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,500.0 | 2,600.0 | 5.58× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,400.0 | 250.0 | 5.60× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| array split | 3 elements | 3,253.5 | 580.5 | 5.60× faster |
| split | 1,024 elements | 4,301.0 | 767.0 | 5.61× faster |
| split | 3 elements | 3,679.5 | 654.5 | 5.62× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 14,700.0 | 2,600.0 | 5.65× faster |
| argwhere | 1,024 elements | 3,969.6 | 701.0 | 5.66× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 900.0 | 5.67× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,100.0 | 900.0 | 5.67× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,100.0 | 900.0 | 5.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,400.0 | 600.0 | 5.67× faster |
| Array method: mean | 3 elements | 1,330.5 | 234.0 | 5.69× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,850.0 | 325.0 | 5.69× faster |
| zeros like: dtype=int | 8 elements | 740.0 | 130.0 | 5.69× faster |
| zeros like: dtype=float | 8 elements | 740.0 | 130.0 | 5.69× faster |
| zeros like: dtype=bool | 512 elements | 800.0 | 140.0 | 5.71× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,300.0 | 400.0 | 5.75× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,450.0 | 600.0 | 5.75× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,200.0 | 900.0 | 5.78× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,200.0 | 900.0 | 5.78× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,560.0 | 440.0 | 5.82× faster |
| deg2rad | 1,024 elements | 1,200.4 | 206.2 | 5.82× faster |
| radians | 1,024 elements | 1,200.4 | 206.1 | 5.82× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,500.0 | 600.0 | 5.83× faster |
| Output reuse: logical and | 8 × 3, float64 | 940.0 | 160.0 | 5.88× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,700.0 | 799.9 | 5.88× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,000.0 | 850.0 | 5.88× faster |
| Output reuse: radians | 512 × 3, float64 | 1,650.0 | 280.0 | 5.89× faster |
| bincount | 1,024 elements | 1,539.0 | 260.0 | 5.92× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,650.0 | 950.0 | 5.95× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 250.0 | 6.00× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 600.0 | 6.00× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,050.0 | 175.0 | 6.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,600.0 | 600.0 | 6.00× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,060.0 | 175.0 | 6.06× faster |
| argmin | 1,024 elements | 1,210.0 | 199.5 | 6.07× faster |
| unique: return index, return counts, return inverse | 512 elements | 21,115.0 | 3,440.0 | 6.14× faster |
| searchsorted | 1,024 elements | 9,700.0 | 1,575.5 | 6.16× faster |
| round | 3 elements | 599.8 | 96.8 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,260.0 | 360.0 | 6.28× faster |
| Arguments: unique options | 512 elements | 20,635.0 | 3,280.0 | 6.29× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,150.0 | 500.0 | 6.30× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,150.0 | 500.0 | 6.30× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,270.0 | 360.0 | 6.31× faster |
| ones like | 3 elements | 767.5 | 121.5 | 6.32× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,770.0 | 280.0 | 6.32× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,900.0 | 300.0 | 6.33× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,900.0 | 300.0 | 6.33× faster |
| unique: return index | 8 elements | 2,705.0 | 425.0 | 6.36× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,555.0 | 400.0 | 6.39× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,470.0 | 230.0 | 6.39× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| random.randint | 1,024 elements | 8,122.5 | 1,261.5 | 6.44× faster |
| ones | 3 elements | 528.2 | 81.9 | 6.45× faster |
| Arguments: interp period | 8 elements | 5,815.0 | 900.0 | 6.46× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,250.0 | 500.0 | 6.50× faster |
| Output reuse: logical xor | 8 × 3, float64 | 920.0 | 140.0 | 6.57× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 500.0 | 6.60× faster |
| prod | 3 elements | 888.0 | 133.5 | 6.65× faster |
| Output reuse: sum | 8 × 3, float64 | 1,200.0 | 180.0 | 6.67× faster |
| Output reuse: logical or | 8 × 3, float64 | 940.0 | 140.0 | 6.71× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,700.0 | 550.0 | 6.73× faster |
| mean | 1,024 elements | 1,796.5 | 266.5 | 6.74× faster |
| diagflat | 32 elements | 2,519.5 | 373.0 | 6.75× faster |
| Output reuse: prod | 8 × 3, float64 | 1,150.0 | 170.0 | 6.76× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,710.0 | 2,320.0 | 6.77× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,750.0 | 700.0 | 6.79× faster |
| squared length | 3 elements | 422.2 | 62.1 | 6.80× faster |
| 3D vector squared length | pre-existing rows | 421.9 | 61.8 | 6.83× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 13,563.0 | 1,980.0 | 6.85× faster |
| outer | 3 elements | 1,184.0 | 171.0 | 6.92× faster |
| cumsum | 3 elements | 889.0 | 128.0 | 6.95× faster |
| 2D vector squared length | pre-existing rows | 423.1 | 60.6 | 6.98× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,200.0 | 600.0 | 7.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,400.0 | 200.0 | 7.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,200.0 | 600.0 | 7.00× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,730.0 | 390.0 | 7.00× faster |
| Output reuse: take | 8 × 3, float64 | 980.0 | 140.0 | 7.00× faster |
| ptp | 3 elements | 1,366.5 | 195.0 | 7.01× faster |
| isneginf | 3 elements | 849.0 | 120.5 | 7.05× faster |
| tile | 1,024 elements | 2,225.5 | 311.0 | 7.16× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,100.0 | 700.0 | 7.29× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,100.0 | 700.0 | 7.29× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,650.0 | 500.0 | 7.30× faster |
| random.uniform | 3 elements | 1,104.0 | 151.0 | 7.31× faster |
| Output reuse: any | 8 × 3, float64 | 1,215.0 | 165.0 | 7.36× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,105.0 | 150.0 | 7.37× faster |
| Output reuse: all | 8 × 3, float64 | 1,180.0 | 160.0 | 7.38× faster |
| any | 3 elements | 1,165.5 | 157.5 | 7.40× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,040.0 | 140.0 | 7.43× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,900.0 | 1,600.0 | 7.44× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| zeros like | 3 elements | 682.4 | 89.7 | 7.61× faster |
| Arguments: index memoryview | 8 × 3, float64 | 990.0 | 130.0 | 7.62× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,220.0 | 160.0 | 7.62× faster |
| interp.periodic | 3 elements | 5,594.0 | 730.5 | 7.66× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,300.0 | 300.0 | 7.67× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,550.0 | 200.0 | 7.75× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,600.0 | 335.0 | 7.76× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,850.0 | 1,650.0 | 7.79× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,575.0 | 1,610.0 | 7.81× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,580.0 | 330.0 | 7.82× faster |
| Output reuse: isneginf | 8 × 3, float64 | 860.0 | 110.0 | 7.82× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,525.0 | 1,600.0 | 7.83× faster |
| hstack | 3 elements | 968.4 | 123.1 | 7.87× faster |
| linspace: dtype=float64 | 8 samples | 2,770.0 | 350.0 | 7.91× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,000.0 | 1,500.0 | 8.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 200.0 | 8.00× faster |
| diagflat | 3 elements | 2,219.5 | 277.0 | 8.01× faster |
| clip | 3 elements | 1,189.1 | 147.8 | 8.05× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,920.0 | 360.0 | 8.11× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,310.0 | 160.0 | 8.19× faster |
| cumprod | 3 elements | 790.5 | 96.5 | 8.19× faster |
| linspace: dtype=int64 | 8 samples | 3,230.0 | 390.0 | 8.28× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 300.0 | 8.33× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,500.0 | 300.0 | 8.33× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,500.0 | 300.0 | 8.33× faster |
| Output reuse: take | 512 × 3, float64 | 3,460.0 | 410.0 | 8.44× faster |
| isposinf | 3 elements | 1,031.0 | 121.5 | 8.49× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,705.0 | 200.0 | 8.53× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,200.0 | 140.0 | 8.57× faster |
| amax | 3 elements | 848.9 | 98.9 | 8.58× faster |
| amin | 3 elements | 847.8 | 98.5 | 8.61× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,110.0 | 245.0 | 8.61× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,730.0 | 200.0 | 8.65× faster |
| 3D vector squared distance | pre-existing rows | 660.8 | 76.2 | 8.67× faster |
| linspace: dtype=bool | 8 samples | 2,950.0 | 340.0 | 8.68× faster |
| squared distance | 3 elements | 668.3 | 76.5 | 8.74× faster |
| indices | 2 × 2 | 1,556.5 | 176.5 | 8.82× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,800.0 | 200.0 | 9.00× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,600.0 | 400.0 | 9.00× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,600.0 | 400.0 | 9.00× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,305.0 | 1,455.0 | 9.14× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,195.0 | 240.0 | 9.15× faster |
| Output reuse: any | 512 × 3, float64 | 4,315.0 | 470.0 | 9.18× faster |
| 2D vector squared distance | pre-existing rows | 669.1 | 72.8 | 9.19× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,210.0 | 240.0 | 9.21× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,500.0 | 700.0 | 9.29× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,500.0 | 700.0 | 9.29× faster |
| roll | 1,024 elements | 3,875.0 | 417.0 | 9.29× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,550.0 | 700.0 | 9.36× faster |
| linspace | 1,024 elements | 3,159.4 | 337.4 | 9.36× faster |
| sum | 3 elements | 876.6 | 93.3 | 9.40× faster |
| linspace: endpoint=False | 8 samples | 2,360.0 | 250.0 | 9.44× faster |
| linspace: retstep=True | 8 samples | 2,560.0 | 270.0 | 9.48× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,650.0 | 700.0 | 9.50× faster |
| 3D vector distance | pre-existing rows | 1,075.0 | 112.9 | 9.52× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,065.0 | 110.0 | 9.68× faster |
| distance | 3 elements | 1,089.5 | 112.4 | 9.69× faster |
| 2D vector distance | pre-existing rows | 1,075.9 | 109.2 | 9.85× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,900.0 | 700.0 | 9.86× faster |
| linalg.norm | 3 elements | 772.1 | 77.4 | 9.98× faster |
| Output reuse: all | 512 × 3, float64 | 4,590.0 | 460.0 | 9.98× faster |
| 3D vector length (norm) | pre-existing rows | 775.2 | 77.6 | 9.99× faster |
| determinant | 3 × 3 | 1,395.8 | 138.9 | 10.05× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,335.0 | 330.0 | 10.11× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,730.0 | 170.0 | 10.18× faster |
| linalg.det | 3 × 3 | 1,420.9 | 138.9 | 10.23× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,050.0 | 200.0 | 10.25× faster |
| any | 1,024 elements | 1,623.5 | 157.5 | 10.31× faster |
| 2D vector length (norm) | pre-existing rows | 783.0 | 75.8 | 10.33× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 200.0 | 10.50× faster |
| nansum | 3 elements, finite/NaN | 2,279.5 | 216.0 | 10.55× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 650.0 | 10.62× faster |
| mean | 3 elements | 1,593.5 | 147.5 | 10.80× faster |
| all | 3 elements | 1,055.9 | 97.2 | 10.86× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,865.0 | 170.0 | 10.97× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,600.0 | 600.0 | 11.00× faster |
| random.randint | 3 elements | 2,344.5 | 212.0 | 11.06× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,900.0 | 600.0 | 11.50× faster |
| Output reuse: mean | 8 × 3, float64 | 2,220.0 | 190.0 | 11.68× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,150.0 | 600.0 | 11.92× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,570.0 | 130.0 | 12.08× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 13,330.0 | 1,100.0 | 12.12× faster |
| unique: return counts | 8 elements | 4,800.0 | 390.0 | 12.31× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,965.0 | 645.0 | 12.35× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 200.0 | 12.50× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,880.0 | 150.0 | 12.53× faster |
| tile | 3 elements | 1,677.0 | 132.0 | 12.70× faster |
| mean method: out | 512 × 4 × 3, float64 | 26,680.0 | 2,100.0 | 12.70× faster |
| Output reuse: var | 8 × 3, float64 | 5,270.0 | 410.0 | 12.85× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 26,740.0 | 2,080.0 | 12.86× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,450.0 | 500.0 | 12.90× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,090.0 | 2,060.0 | 13.15× faster |
| linspace: array endpoints, axis=1 | 512 samples | 11,875.0 | 900.0 | 13.19× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,600.0 | 500.0 | 13.20× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,600.0 | 500.0 | 13.20× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,600.0 | 500.0 | 13.20× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,010.0 | 2,040.0 | 13.24× faster |
| nanmax | 3 elements, finite/NaN | 1,619.0 | 122.0 | 13.27× faster |
| nanmin | 3 elements, finite/NaN | 1,586.5 | 119.5 | 13.28× faster |
| Output reuse: std | 8 × 3, float64 | 5,530.0 | 410.0 | 13.49× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 200.0 | 13.50× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,450.0 | 400.0 | 13.62× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,350.0 | 610.0 | 13.69× faster |
| normalize | 3 elements | 1,200.7 | 87.4 | 13.74× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,640.0 | 190.0 | 13.89× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,000.0 | 500.0 | 14.00× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,050.0 | 500.0 | 14.10× faster |
| argwhere | 3 elements | 1,328.3 | 94.2 | 14.10× faster |
| 3D vector normalization | pre-existing rows | 1,234.5 | 87.4 | 14.12× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,700.0 | 400.0 | 14.25× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,150.0 | 500.0 | 14.30× faster |
| 2D vector normalization | pre-existing rows | 1,226.9 | 85.6 | 14.33× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,900.0 | 400.0 | 14.75× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,510.0 | 170.0 | 14.76× faster |
| Arguments: unique equal nan | 8 elements | 4,605.0 | 310.0 | 14.85× faster |
| roll | 3 elements | 3,513.5 | 236.5 | 14.86× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,950.0 | 400.0 | 14.88× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,390.0 | 495.0 | 14.93× faster |
| Array protocol: contains | 3 int64 elements | 893.3 | 59.7 | 14.96× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,000.0 | 400.0 | 15.00× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,000.0 | 400.0 | 15.00× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,605.0 | 1,950.0 | 15.18× faster |
| random.seed | seed value | 1,426.5 | 93.0 | 15.34× faster |
| linspace | 3 elements | 2,433.3 | 158.1 | 15.39× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,200.0 | 400.0 | 15.50× faster |
| sum method: out | 512 × 4 × 3, float64 | 24,820.0 | 1,580.0 | 15.71× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,300.0 | 400.0 | 15.75× faster |
| Arguments: unique options | 8 elements | 8,245.0 | 520.0 | 15.86× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,320.0 | 1,910.0 | 15.87× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,025.0 | 1,570.0 | 15.94× faster |
| sum function: out | 512 × 4 × 3, float64 | 25,565.0 | 1,540.0 | 16.60× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 25,700.0 | 1,540.0 | 16.69× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,245.0 | 1,970.0 | 16.88× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,365.0 | 435.0 | 16.93× faster |
| Arguments: var correction | 8 × 3, float64 | 5,305.0 | 310.0 | 17.11× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,480.0 | 320.0 | 17.12× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 33,750.0 | 1,910.0 | 17.67× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,670.0 | 310.0 | 18.29× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,265.0 | 280.0 | 18.80× faster |
| Arguments: std correction | 8 × 3, float64 | 5,590.0 | 290.0 | 19.28× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,600.0 | 290.0 | 19.31× faster |
| Output reuse: ptp | 512 × 3, float64 | 18,050.0 | 830.0 | 21.75× faster |
| std | 3 elements | 4,959.0 | 193.0 | 25.69× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 17,565.0 | 650.0 | 27.02× faster |
| unique | 1,024 elements | 12,272.0 | 433.4 | 28.32× faster |
| isclose | 3 elements | 8,038.5 | 251.0 | 32.03× faster |
| unique | 3 elements | 6,300.0 | 188.3 | 33.46× faster |
| unique: axis=0, return index | 8 × 2 | 14,070.0 | 400.0 | 35.17× faster |
| unique: axis=0, return counts | 512 × 2 | 135,830.0 | 3,800.0 | 35.74× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 187,930.0 | 5,250.0 | 35.80× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 19,665.0 | 530.0 | 37.10× faster |
| unique: axis=0, return counts | 8 × 2 | 16,140.0 | 400.0 | 40.35× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 153,785.0 | 3,750.0 | 41.01× faster |
| unique: axis=0, return index | 512 × 2 | 144,970.0 | 3,470.0 | 41.78× faster |
| allclose | 3 elements | 9,050.0 | 169.0 | 53.55× faster |
| 3D vector cross product | pre-existing rows | 9,816.0 | 94.4 | 103.98× faster |
| cross | 3 elements | 9,854.0 | 94.5 | 104.28× faster |
| Array protocol: repr | 3 int64 elements | 11,359.5 | 81.9 | 138.70× faster |
| coplanar | 4 points | 12,215.0 | 63.0 | 193.89× faster |
| coplanar | 1,024 points | 744,602.0 | 986.5 | 754.79× faster |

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

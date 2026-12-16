# nvarray full benchmark (arm64, windows)

**2026-12-16 05:52 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1989/1997**
Median nvarray vs NumPy: **2.78× faster** · Average nvarray vs NumPy: **4.45× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| asarray **NumPy wins** | 3 elements | 76.5 | 81.5 | 1.07× slower |
| asarray **NumPy wins** | 1,024 elements | 77.0 | 82.0 | 1.06× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 77.0 | 81.5 | 1.06× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 77.5 | 81.0 | 1.05× slower |
| Array protocol: len | 1,024 int64 elements | 51.3 | 51.3 | same speed |
| Arguments: array copy | 8 × 3, float64 | 100.0 | 100.0 | same speed |
| Arguments: array copy | 512 × 3, float64 | 100.0 | 100.0 | same speed |
| Arguments: asarray copy | 512 × 3, float64 | 100.0 | 100.0 | same speed |
| Array protocol: len | 3 int64 elements | 51.3 | 51.1 | 1.00× faster |
| Array method: tolist | 3 elements | 100.1 | 98.5 | 1.02× faster |
| Array method: tobytes | 1,024 elements | 197.7 | 193.1 | 1.02× faster |
| Array method: tobytes | 3 elements | 81.4 | 78.4 | 1.04× faster |
| Array method: reshape | 1,024 elements | 136.7 | 129.0 | 1.06× faster |
| Array protocol: reversed | 3 int64 elements | 207.0 | 188.2 | 1.10× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 50,352.5 | 45,489.0 | 1.11× faster |
| Arguments: asarray copy | 8 × 3, float64 | 100.0 | 90.0 | 1.11× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 112.0 | 100.0 | 1.12× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 56,079.0 | 49,540.5 | 1.13× faster |
| Array method: tolist.rows | 3 × 3 float64 | 157.0 | 138.5 | 1.13× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,333.6 | 1,170.3 | 1.14× faster |
| Array method: transpose | 1,024 elements | 170.5 | 148.0 | 1.15× faster |
| Arguments: astype copy | 512 × 3, float64 | 110.0 | 95.0 | 1.16× faster |
| Array method: transpose | 3 elements | 172.0 | 148.5 | 1.16× faster |
| Array method: tolist | 1,024 elements | 11,602.0 | 9,921.8 | 1.17× faster |
| Array method: reshape | 3 elements | 136.9 | 114.2 | 1.20× faster |
| Output reuse: isfinite | 512 × 3, float64 | 420.0 | 350.0 | 1.20× faster |
| Arguments: astype copy | 8 × 3, float64 | 110.0 | 90.0 | 1.22× faster |
| Output reuse: isnan | 512 × 3, float64 | 430.0 | 350.0 | 1.23× faster |
| Output reuse: isinf | 512 × 3, float64 | 430.0 | 350.0 | 1.23× faster |
| Array method: ravel | 1,024 elements | 97.8 | 79.3 | 1.23× faster |
| Array method: ravel | 3 elements | 97.7 | 79.2 | 1.23× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 46,664.5 | 35,485.5 | 1.32× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 51,926.0 | 39,460.0 | 1.32× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,535.5 | 1,164.6 | 1.32× faster |
| float64 | scalar 1,024 | 104.0 | 78.5 | 1.32× faster |
| Output reuse: sqrt | 512 × 3, float64 | 770.0 | 580.0 | 1.33× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,600.0 | 1,200.0 | 1.33× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,600.0 | 1,200.0 | 1.33× faster |
| nvarray | 3 elements | 119.9 | 89.7 | 1.34× faster |
| float64 | scalar 3 | 105.0 | 78.5 | 1.34× faster |
| isinf | 1,024 elements | 418.5 | 309.5 | 1.35× faster |
| remainder | 3 elements | 269.8 | 199.5 | 1.35× faster |
| mod | 3 elements | 270.9 | 200.1 | 1.35× faster |
| isnan | 1,024 elements | 422.0 | 311.0 | 1.36× faster |
| identity | 2 × 2 | 1,039.0 | 763.0 | 1.36× faster |
| zeros | 1,024 elements | 231.8 | 168.6 | 1.37× faster |
| zeros | 3 elements | 119.3 | 86.4 | 1.38× faster |
| iterable | 3 elements | 108.0 | 78.0 | 1.38× faster |
| iterable | 1,024 elements | 108.0 | 77.5 | 1.39× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,840.0 | 4,150.0 | 1.41× faster |
| true divide | 3 elements | 242.8 | 172.5 | 1.41× faster |
| empty | 3 elements | 120.0 | 85.2 | 1.41× faster |
| Output reuse: divmod | 8 × 3, float64 | 890.0 | 630.0 | 1.41× faster |
| divide | 3 elements | 244.6 | 172.6 | 1.42× faster |
| Arguments: empty like shape | 8 × 3, float64 | 270.0 | 190.0 | 1.42× faster |
| integer not equal | 1,024 elements, int64 | 455.6 | 317.9 | 1.43× faster |
| Arguments: bincount weights | 512 elements | 1,075.0 | 750.0 | 1.43× faster |
| trunc | 3 elements | 249.0 | 173.5 | 1.44× faster |
| nvarray | 1,024 elements | 231.5 | 160.8 | 1.44× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,500.0 | 1.44× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,500.0 | 1.44× faster |
| minimum | 1,024 elements | 489.9 | 336.4 | 1.46× faster |
| fmin | 1,024 elements | 526.5 | 358.0 | 1.47× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,830.0 | 3,950.0 | 1.48× faster |
| maximum | 1,024 elements | 497.4 | 336.3 | 1.48× faster |
| fmin.different | 1,024 elements | 492.5 | 332.5 | 1.48× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 980.0 | 660.0 | 1.48× faster |
| fmax | 1,024 elements | 537.5 | 361.0 | 1.49× faster |
| floor divide | 3 elements | 270.9 | 180.8 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 450.0 | 300.0 | 1.50× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 800.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 300.0 | 200.0 | 1.50× faster |
| in-place power | 3 elements | 300.0 | 200.0 | 1.50× faster |
| Output reuse: degrees | 8 × 3, float64 | 270.0 | 180.0 | 1.50× faster |
| Output reuse: trunc | 512 × 3, float64 | 450.0 | 300.0 | 1.50× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,200.0 | 1,450.0 | 1.52× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,780.0 | 2,490.0 | 1.52× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,500.0 | 8,200.0 | 1.52× faster |
| integer less equal | 1,024 elements, int64 | 432.0 | 283.1 | 1.53× faster |
| integer less | 1,024 elements, int64 | 431.3 | 282.1 | 1.53× faster |
| empty | 1,024 elements | 141.2 | 92.3 | 1.53× faster |
| integer greater | 1,024 elements, int64 | 432.5 | 282.3 | 1.53× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,227.0 | 1,452.7 | 1.53× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 1,500.0 | 1.53× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,000.0 | 1,300.0 | 1.54× faster |
| integer equal | 1,024 elements, int64 | 434.3 | 281.7 | 1.54× faster |
| interp.periodic | 1,024 elements | 25,378.0 | 16,442.5 | 1.54× faster |
| array | 3 elements | 219.7 | 141.1 | 1.56× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,800.0 | 8,200.0 | 1.56× faster |
| abs | 1,024 elements | 413.5 | 264.8 | 1.56× faster |
| Output reuse: square | 8 × 3, float64 | 250.0 | 160.0 | 1.56× faster |
| integer add | 3 elements, int64 | 246.8 | 157.9 | 1.56× faster |
| Arguments: transpose axes | 512 × 3, float64 | 360.0 | 230.0 | 1.57× faster |
| frombuffer.writable | 1,024 elements | 164.0 | 104.5 | 1.57× faster |
| integer greater equal | 1,024 elements, int64 | 439.9 | 280.2 | 1.57× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,200.0 | 1,400.0 | 1.57× faster |
| Output reuse: square | 512 × 3, float64 | 440.0 | 280.0 | 1.57× faster |
| integer operator.not equal | 1,024 elements, int64 | 476.4 | 303.0 | 1.57× faster |
| frombuffer.writable | 3 elements | 164.5 | 104.5 | 1.57× faster |
| absolute | 1,024 elements | 417.9 | 265.2 | 1.58× faster |
| pow | 1,024 elements | 6,828.9 | 4,331.6 | 1.58× faster |
| negative | 1,024 elements | 416.7 | 263.9 | 1.58× faster |
| power | 1,024 elements | 6,832.7 | 4,325.0 | 1.58× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,800.0 | 8,100.0 | 1.58× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,800.0 | 8,100.0 | 1.58× faster |
| around.decimals | 1,024 elements | 2,096.0 | 1,325.5 | 1.58× faster |
| sqrt | 1,024 elements | 616.3 | 389.6 | 1.58× faster |
| square | 3 elements | 260.5 | 164.5 | 1.58× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,794.4 | 2,393.9 | 1.59× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 1,450.0 | 1.59× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,805.0 | 9,955.0 | 1.59× faster |
| where(condition): 1d | 8 elements | 270.0 | 170.0 | 1.59× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,400.0 | 7,800.0 | 1.59× faster |
| round.decimals | 1,024 elements | 2,112.5 | 1,323.0 | 1.60× faster |
| ndim | 3 elements | 152.5 | 95.5 | 1.60× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,500.0 | 7,800.0 | 1.60× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,250.0 | 1,400.0 | 1.61× faster |
| var | 1,024 elements | 5,525.0 | 3,436.5 | 1.61× faster |
| fmax | 3 elements | 278.5 | 173.0 | 1.61× faster |
| ndim | 1,024 elements | 153.0 | 95.0 | 1.61× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,300.0 | 1.62× faster |
| arcsin | 3 elements | 252.0 | 156.0 | 1.62× faster |
| fabs | 3 elements | 261.0 | 161.5 | 1.62× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,750.0 | 1,700.0 | 1.62× faster |
| integer subtract | 3 elements, int64 | 249.6 | 154.1 | 1.62× faster |
| Arguments: empty like shape | 512 × 3, float64 | 300.0 | 185.0 | 1.62× faster |
| logical not | 1,024 elements | 668.1 | 411.9 | 1.62× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,685.0 | 9,660.0 | 1.62× faster |
| Output reuse: signbit | 512 × 3, float64 | 390.0 | 240.0 | 1.62× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,870.0 | 9,740.0 | 1.63× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,200.0 | 1,350.0 | 1.63× faster |
| Output reuse: rint | 512 × 3, float64 | 440.0 | 270.0 | 1.63× faster |
| var | 3 elements | 4,588.0 | 2,805.5 | 1.64× faster |
| Arguments: transpose axes | 8 × 3, float64 | 360.0 | 220.0 | 1.64× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,050.0 | 1,250.0 | 1.64× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,400.0 | 1.64× faster |
| fromiter | 3 elements | 378.5 | 230.0 | 1.65× faster |
| log1p | 3 elements | 257.5 | 156.0 | 1.65× faster |
| left shift | 3 elements | 249.5 | 150.5 | 1.66× faster |
| integer multiply | 3 elements, int64 | 251.5 | 151.7 | 1.66× faster |
| right shift | 3 elements | 246.1 | 148.2 | 1.66× faster |
| fmin | 3 elements | 286.0 | 172.0 | 1.66× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 999.9 | 600.0 | 1.67× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,000.0 | 1,200.0 | 1.67× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| sqrt out | 512 elements | 450.0 | 270.0 | 1.67× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| Output reuse: log2 | 8 × 3, float64 | 300.0 | 180.0 | 1.67× faster |
| Output reuse: trunc | 8 × 3, float64 | 250.0 | 150.0 | 1.67× faster |
| integer operator.less | 1,024 elements, int64 | 447.0 | 267.5 | 1.67× faster |
| integer operator.greater equal | 1,024 elements, int64 | 444.5 | 266.0 | 1.67× faster |
| Array method: flatten | 3 elements | 164.4 | 98.3 | 1.67× faster |
| empty like | 3 elements | 207.5 | 124.0 | 1.67× faster |
| integer operator.greater | 1,024 elements, int64 | 446.5 | 266.6 | 1.67× faster |
| integer pow | 3 elements, int64 | 247.7 | 147.8 | 1.68× faster |
| bitwise and | 1,024 elements | 470.3 | 280.6 | 1.68× faster |
| integer floor divide | 3 elements, int64 | 248.2 | 147.9 | 1.68× faster |
| integer power | 3 elements, int64 | 248.7 | 148.0 | 1.68× faster |
| trunc | 1,024 elements | 454.0 | 270.0 | 1.68× faster |
| Array method: copy | 3 elements | 164.3 | 97.7 | 1.68× faster |
| Output reuse: clip | 512 × 3, float64 | 2,240.0 | 1,330.0 | 1.68× faster |
| deg2rad | 3 elements | 225.0 | 133.4 | 1.69× faster |
| integer operator.equal | 1,024 elements, int64 | 449.9 | 266.6 | 1.69× faster |
| 3D vector component-wise division | pre-existing rows | 256.8 | 152.1 | 1.69× faster |
| Output reuse: maximum | 512 × 3, float64 | 895.0 | 530.0 | 1.69× faster |
| Arguments: fromiter count | 8 Python integers | 490.0 | 290.0 | 1.69× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,300.0 | 1.69× faster |
| integer operator.less equal | 1,024 elements, int64 | 449.0 | 265.3 | 1.69× faster |
| frombuffer | 1,024 elements | 166.0 | 98.0 | 1.69× faster |
| integer maximum | 1,024 elements, int64 | 516.9 | 304.2 | 1.70× faster |
| ones | 1,024 elements | 711.5 | 418.5 | 1.70× faster |
| rint | 3 elements | 247.0 | 145.0 | 1.70× faster |
| sin out | 8 elements | 290.0 | 170.0 | 1.71× faster |
| Output reuse: exp | 8 × 3, float64 | 290.0 | 170.0 | 1.71× faster |
| Arguments: searchsorted right | 512 elements | 650.0 | 380.0 | 1.71× faster |
| radians | 3 elements | 228.9 | 133.7 | 1.71× faster |
| integer minimum | 1,024 elements, int64 | 516.0 | 301.1 | 1.71× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 700.0 | 1.71× faster |
| frombuffer | 3 elements | 168.0 | 98.0 | 1.71× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,200.0 | 699.9 | 1.71× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,390.0 | 810.0 | 1.72× faster |
| sinh | 3 elements | 260.0 | 151.5 | 1.72× faster |
| logical xor | 3 elements | 247.9 | 144.4 | 1.72× faster |
| Output reuse: minimum | 512 × 3, float64 | 910.0 | 530.0 | 1.72× faster |
| Output reuse: radians | 8 × 3, float64 | 275.0 | 160.0 | 1.72× faster |
| where(condition): 2d | 8 × 2 | 430.0 | 250.0 | 1.72× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,515.0 | 880.0 | 1.72× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,500.0 | 5,500.0 | 1.73× faster |
| arcsinh | 3 elements | 270.5 | 156.5 | 1.73× faster |
| bitwise or | 3 elements | 248.7 | 143.8 | 1.73× faster |
| 2D vector component-wise division | pre-existing rows | 256.5 | 148.2 | 1.73× faster |
| Output reuse: floor | 512 × 3, float64 | 450.0 | 260.0 | 1.73× faster |
| bitwise and | 3 elements | 247.1 | 142.7 | 1.73× faster |
| integer subtract | 1,024 elements, int64 | 471.4 | 271.9 | 1.73× faster |
| bitwise xor | 3 elements | 249.4 | 143.8 | 1.73× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,200.0 | 7,600.0 | 1.74× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,200.0 | 7,600.0 | 1.74× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 12,700.0 | 7,300.0 | 1.74× faster |
| add | 1,024 elements | 485.4 | 279.0 | 1.74× faster |
| log10 | 3 elements | 260.5 | 149.5 | 1.74× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 700.0 | 400.0 | 1.75× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 700.0 | 400.0 | 1.75× faster |
| fmin.different | 3 elements | 257.0 | 146.5 | 1.75× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 12,900.0 | 7,350.0 | 1.76× faster |
| Array protocol: unpickle | 3 int64 elements | 1,949.4 | 1,110.1 | 1.76× faster |
| rad2deg | 3 elements | 228.9 | 130.2 | 1.76× faster |
| degrees | 3 elements | 229.5 | 130.5 | 1.76× faster |
| subtract | 1,024 elements | 483.1 | 274.5 | 1.76× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,320.0 | 750.0 | 1.76× faster |
| Output reuse: negative | 512 × 3, float64 | 440.0 | 250.0 | 1.76× faster |
| multiply | 1,024 elements | 482.2 | 273.5 | 1.76× faster |
| Output reuse: arctan | 8 × 3, float64 | 335.0 | 190.0 | 1.76× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,000.0 | 1,700.0 | 1.76× faster |
| Output reuse: amax | 512 × 3, float64 | 9,300.0 | 5,270.0 | 1.76× faster |
| Output reuse: divide | 512 × 3, float64 | 690.0 | 390.0 | 1.77× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,100.0 | 7,400.0 | 1.77× faster |
| logical or | 3 elements | 253.2 | 143.0 | 1.77× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,400.0 | 5,300.0 | 1.77× faster |
| arctan | 3 elements | 264.5 | 149.0 | 1.78× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 450.0 | 1.78× faster |
| copysign | 1,024 elements | 708.0 | 397.5 | 1.78× faster |
| isfinite | 1,024 elements | 419.5 | 235.5 | 1.78× faster |
| integer less equal | 3 elements, int64 | 248.6 | 139.5 | 1.78× faster |
| Output reuse: expm1 | 8 × 3, float64 | 330.0 | 185.0 | 1.78× faster |
| Output reuse: tan | 512 × 3, float64 | 4,570.0 | 2,560.0 | 1.79× faster |
| bitwise xor | 1,024 elements | 467.9 | 262.0 | 1.79× faster |
| size | 1,024 elements | 180.0 | 100.5 | 1.79× faster |
| Array method: astype | 3 elements | 202.2 | 112.8 | 1.79× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,100.0 | 7,300.0 | 1.79× faster |
| integer remainder | 3 elements, int64 | 250.9 | 139.7 | 1.80× faster |
| bitwise or | 1,024 elements | 482.4 | 268.2 | 1.80× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 450.0 | 250.0 | 1.80× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 500.0 | 1.80× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 500.0 | 1.80× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 500.0 | 1.80× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 500.0 | 1.80× faster |
| Arguments: bincount weights | 8 elements | 360.0 | 200.0 | 1.80× faster |
| Output reuse: sinh | 8 × 3, float64 | 360.0 | 200.0 | 1.80× faster |
| Output reuse: ceil | 512 × 3, float64 | 450.0 | 250.0 | 1.80× faster |
| integer mod | 3 elements, int64 | 251.7 | 139.8 | 1.80× faster |
| floor divide | 1,024 elements | 7,504.1 | 4,161.4 | 1.80× faster |
| integer not equal | 3 elements, int64 | 248.7 | 137.8 | 1.80× faster |
| size | 3 elements | 181.5 | 100.5 | 1.81× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 760.0 | 420.0 | 1.81× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,700.0 | 7,000.0 | 1.81× faster |
| integer equal | 3 elements, int64 | 248.2 | 136.8 | 1.81× faster |
| less equal | 3 elements | 256.1 | 141.1 | 1.82× faster |
| expm1 | 3 elements | 262.5 | 144.5 | 1.82× faster |
| log2 | 3 elements | 256.5 | 141.0 | 1.82× faster |
| integer greater | 3 elements, int64 | 251.8 | 138.3 | 1.82× faster |
| integer less | 3 elements, int64 | 249.1 | 136.8 | 1.82× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| Output reuse: log | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| square | 1,024 elements | 450.5 | 247.0 | 1.82× faster |
| operator.divmod | 3 elements | 557.1 | 305.0 | 1.83× faster |
| Array method: prod | 1,024 elements | 1,697.0 | 929.0 | 1.83× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,800.0 | 7,000.0 | 1.83× faster |
| not equal | 3 elements | 256.4 | 140.1 | 1.83× faster |
| full | 1,024 elements | 663.5 | 362.5 | 1.83× faster |
| Array method: copy | 1,024 elements | 333.6 | 182.2 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,100.0 | 600.0 | 1.83× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 330.0 | 180.0 | 1.83× faster |
| integer greater equal | 3 elements, int64 | 251.0 | 136.9 | 1.83× faster |
| exp | 3 elements | 255.5 | 139.0 | 1.84× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 570.0 | 310.0 | 1.84× faster |
| greater | 3 elements | 256.1 | 139.2 | 1.84× faster |
| not equal | 1,024 elements | 584.0 | 317.2 | 1.84× faster |
| Output reuse: arcsin | 8 × 3, float64 | 350.0 | 190.0 | 1.84× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,950.0 | 1,600.0 | 1.84× faster |
| arctan2 | 3 elements | 268.9 | 145.7 | 1.85× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,200.0 | 650.0 | 1.85× faster |
| sqrt out | 8 elements | 240.0 | 130.0 | 1.85× faster |
| greater equal | 3 elements | 256.9 | 139.1 | 1.85× faster |
| equal | 3 elements | 255.7 | 138.0 | 1.85× faster |
| less | 3 elements | 255.2 | 137.7 | 1.85× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 8,400.0 | 4,500.0 | 1.87× faster |
| bincount | 3 elements | 275.5 | 147.5 | 1.87× faster |
| integer operator.add | 3 elements, int64 | 260.1 | 139.1 | 1.87× faster |
| unique: return counts | 512 elements | 7,230.0 | 3,860.0 | 1.87× faster |
| isnan | 3 elements | 251.0 | 134.0 | 1.87× faster |
| Output reuse: amin | 512 × 3, float64 | 9,295.0 | 4,960.0 | 1.87× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 750.0 | 400.0 | 1.88× faster |
| Output reuse: floor divide | 8 × 3, float64 | 600.0 | 320.0 | 1.88× faster |
| Output reuse: abs | 512 × 3, float64 | 450.0 | 240.0 | 1.88× faster |
| Output reuse: not equal | 512 × 3, float64 | 770.0 | 410.0 | 1.88× faster |
| Output reuse: less | 512 × 3, float64 | 770.0 | 410.0 | 1.88× faster |
| Output reuse: greater | 512 × 3, float64 | 770.0 | 410.0 | 1.88× faster |
| Output reuse: greater equal | 512 × 3, float64 | 770.0 | 410.0 | 1.88× faster |
| logical and | 3 elements | 253.1 | 134.6 | 1.88× faster |
| nanmax | 1,024 elements, finite/NaN | 1,758.5 | 934.0 | 1.88× faster |
| Output reuse: power | 512 × 3, float64 | 10,115.0 | 5,370.0 | 1.88× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,510.0 | 800.0 | 1.89× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 850.0 | 450.0 | 1.89× faster |
| Arguments: sort descending | 512 × 3, float64 | 8,315.0 | 4,400.0 | 1.89× faster |
| Output reuse: log1p | 8 × 3, float64 | 360.0 | 190.0 | 1.89× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 950.0 | 500.0 | 1.90× faster |
| Output reuse: equal | 512 × 3, float64 | 780.0 | 410.0 | 1.90× faster |
| Output reuse: less equal | 512 × 3, float64 | 780.0 | 410.0 | 1.90× faster |
| integer divmod | 3 elements, int64 | 550.2 | 288.6 | 1.91× faster |
| signbit | 3 elements | 255.5 | 134.0 | 1.91× faster |
| integer operator.subtract | 1,024 elements, int64 | 484.9 | 254.0 | 1.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| true divide | 1,024 elements | 488.6 | 255.5 | 1.91× faster |
| log | 3 elements | 262.0 | 137.0 | 1.91× faster |
| divide | 1,024 elements | 490.4 | 255.3 | 1.92× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| operator.xor | 1,024 elements | 478.7 | 248.6 | 1.93× faster |
| Output reuse: concatenate | 8 × 3, float64 | 560.0 | 290.0 | 1.93× faster |
| Array method: flatten | 1,024 elements | 353.5 | 183.0 | 1.93× faster |
| integer operator.subtract | 3 elements, int64 | 261.9 | 135.5 | 1.93× faster |
| signbit | 1,024 elements | 405.0 | 209.5 | 1.93× faster |
| logical and | 1,024 elements | 997.0 | 515.3 | 1.93× faster |
| hypot | 3 elements | 250.8 | 129.6 | 1.94× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 910.0 | 470.0 | 1.94× faster |
| Output reuse: copysign | 512 × 3, float64 | 950.0 | 490.0 | 1.94× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,800.0 | 1.94× faster |
| operator.left shift | 3 elements | 259.9 | 133.6 | 1.95× faster |
| divmod | 1,024 elements | 7,913.8 | 4,066.5 | 1.95× faster |
| isinf | 3 elements | 260.0 | 133.5 | 1.95× faster |
| isscalar | 1,024 elements | 443.5 | 227.5 | 1.95× faster |
| isfinite | 3 elements | 260.5 | 133.5 | 1.95× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,350.0 | 1,200.0 | 1.96× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,350.0 | 1,200.0 | 1.96× faster |
| integer operator.multiply | 3 elements, int64 | 261.7 | 133.6 | 1.96× faster |
| right shift | 1,024 elements | 518.3 | 264.4 | 1.96× faster |
| full like | 1,024 elements | 827.0 | 421.5 | 1.96× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,650.0 | 1,350.0 | 1.96× faster |
| operator.floordiv | 3 elements | 262.9 | 133.9 | 1.96× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,500.0 | 2,800.0 | 1.96× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,500.0 | 2,800.0 | 1.96× faster |
| copysign | 3 elements | 274.0 | 139.0 | 1.97× faster |
| operator.right shift | 3 elements | 260.6 | 132.2 | 1.97× faster |
| isscalar | 3 elements | 436.0 | 221.0 | 1.97× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 483.2 | 244.9 | 1.97× faster |
| round.decimals | 3 elements | 1,460.0 | 738.5 | 1.98× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,550.0 | 2,800.0 | 1.98× faster |
| integer multiply | 1,024 elements, int64 | 771.2 | 388.1 | 1.99× faster |
| around.decimals | 3 elements | 1,473.5 | 741.5 | 1.99× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 492.9 | 248.0 | 1.99× faster |
| squeeze | 1 × 16 × 64 | 241.5 | 121.5 | 1.99× faster |
| rint | 1,024 elements | 441.0 | 221.5 | 1.99× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 600.0 | 300.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,500.0 | 2,750.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,250.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 1,250.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,250.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 300.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 300.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 300.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 300.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,250.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,220.0 | 610.0 | 2.00× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 500.0 | 250.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,100.0 | 550.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 300.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 500.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 400.0 | 200.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 300.0 | 150.0 | 2.00× faster |
| in-place floor divide | 1,024 elements | 1,700.0 | 850.0 | 2.00× faster |
| Arguments: astype dtype | 8 × 3, float64 | 230.0 | 115.0 | 2.00× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 320.0 | 160.0 | 2.00× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 320.0 | 160.0 | 2.00× faster |
| Output reuse: logical not | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: invert | 512 × 3, int64 | 460.0 | 230.0 | 2.00× faster |
| Array protocol: pickle | 3 int64 elements | 3,094.1 | 1,546.3 | 2.00× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 241.2 | 120.0 | 2.01× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 8,250.0 | 4,100.0 | 2.01× faster |
| integer operator.power | 3 elements, int64 | 260.5 | 129.0 | 2.02× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,100.0 | 5,000.0 | 2.02× faster |
| nanmin | 1,024 elements, finite/NaN | 1,873.0 | 927.0 | 2.02× faster |
| concatenate | 3 elements | 413.5 | 204.0 | 2.03× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,910.0 | 940.0 | 2.03× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,300.0 | 3,100.0 | 2.03× faster |
| operator.xor | 3 elements | 261.8 | 128.8 | 2.03× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,600.0 | 5,200.0 | 2.04× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,600.0 | 5,200.0 | 2.04× faster |
| copy | 3 elements | 313.0 | 153.5 | 2.04× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,000.0 | 4,900.0 | 2.04× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,450.0 | 1,200.0 | 2.04× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,600.0 | 4,700.0 | 2.04× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,600.0 | 4,700.0 | 2.04× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,050.0 | 4,900.0 | 2.05× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 800.0 | 390.0 | 2.05× faster |
| Output reuse: fmin | 512 × 3, float64 | 800.0 | 390.0 | 2.05× faster |
| linspace: dtype=float64 | 512 samples | 3,250.0 | 1,580.0 | 2.06× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,300.0 | 5,000.0 | 2.06× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,360.0 | 1,630.0 | 2.06× faster |
| Output reuse: tan | 8 × 3, float64 | 330.0 | 160.0 | 2.06× faster |
| integer operator.bitwise and | 3 elements, int64 | 260.5 | 126.3 | 2.06× faster |
| left shift | 1,024 elements | 506.1 | 245.3 | 2.06× faster |
| less equal | 1,024 elements | 588.4 | 285.0 | 2.06× faster |
| Array method: min | 1,024 elements | 495.5 | 239.9 | 2.07× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,160.0 | 3,940.0 | 2.07× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 810.0 | 390.0 | 2.08× faster |
| Output reuse: fmax | 512 × 3, float64 | 810.0 | 390.0 | 2.08× faster |
| integer operator.bitwise or | 3 elements, int64 | 262.8 | 126.5 | 2.08× faster |
| less | 1,024 elements | 581.0 | 279.6 | 2.08× faster |
| equal | 1,024 elements | 585.0 | 281.2 | 2.08× faster |
| arccos | 3 elements | 236.1 | 113.4 | 2.08× faster |
| sin | 3 elements | 236.4 | 113.5 | 2.08× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| Output reuse: floor | 8 × 3, float64 | 250.0 | 120.0 | 2.08× faster |
| greater | 1,024 elements | 586.3 | 281.4 | 2.08× faster |
| greater equal | 1,024 elements | 585.6 | 280.9 | 2.08× faster |
| Output reuse: divmod | 512 × 3, float64 | 12,770.0 | 6,125.0 | 2.08× faster |
| Output reuse: sign | 512 × 3, float64 | 980.0 | 470.0 | 2.09× faster |
| Output reuse: arccos | 512 × 3, float64 | 5,490.0 | 2,630.0 | 2.09× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 11,500.0 | 5,500.0 | 2.09× faster |
| logical not | 3 elements | 228.8 | 109.4 | 2.09× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11,300.0 | 5,400.0 | 2.09× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 6,700.1 | 3,200.0 | 2.09× faster |
| repeat | 1,024 elements | 1,725.0 | 823.5 | 2.09× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,200.0 | 1,050.0 | 2.10× faster |
| tan | 3 elements | 234.3 | 111.5 | 2.10× faster |
| Array method: max | 1,024 elements | 498.3 | 236.9 | 2.10× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 400.0 | 190.0 | 2.11× faster |
| integer operator.remainder | 3 elements, int64 | 263.5 | 125.1 | 2.11× faster |
| Output reuse: vecdot | 8 × 3, float64 | 590.0 | 280.0 | 2.11× faster |
| operator.right shift | 1,024 elements | 536.5 | 254.4 | 2.11× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 8,450.0 | 4,000.0 | 2.11× faster |
| copy | 1,024 elements | 507.0 | 240.0 | 2.11× faster |
| cos | 3 elements | 231.1 | 109.2 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,700.0 | 2.12× faster |
| Output reuse: log10 | 8 × 3, float64 | 360.0 | 170.0 | 2.12× faster |
| result type | 3 elements | 143.4 | 67.6 | 2.12× faster |
| result type | 1,024 elements | 143.2 | 67.4 | 2.12× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 850.0 | 400.0 | 2.12× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 850.0 | 400.0 | 2.12× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 850.0 | 400.0 | 2.12× faster |
| Output reuse: positive | 8 × 3, float64 | 255.0 | 120.0 | 2.12× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 799.9 | 2.13× faster |
| ones like | 1,024 elements | 948.5 | 446.0 | 2.13× faster |
| integer operator.multiply | 1,024 elements, int64 | 789.8 | 371.1 | 2.13× faster |
| Output reuse: floor divide | 512 × 3, float64 | 12,520.0 | 5,875.0 | 2.13× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,350.0 | 1,100.0 | 2.14× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,350.0 | 1,100.0 | 2.14× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 620.0 | 290.0 | 2.14× faster |
| shape | 3 elements | 168.0 | 78.5 | 2.14× faster |
| integer operator.less equal | 3 elements, int64 | 262.9 | 122.8 | 2.14× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 1,400.0 | 2.14× faster |
| Output reuse: cos | 8 × 3, float64 | 300.0 | 140.0 | 2.14× faster |
| integer operator.equal | 3 elements, int64 | 262.7 | 122.5 | 2.14× faster |
| tan | 1,024 elements | 3,698.8 | 1,723.4 | 2.15× faster |
| where(condition): 1d | 512 elements | 1,160.0 | 540.0 | 2.15× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 990.0 | 460.0 | 2.15× faster |
| integer operator.not equal | 3 elements, int64 | 263.5 | 122.4 | 2.15× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,300.0 | 2.15× faster |
| shape | 1,024 elements | 168.0 | 78.0 | 2.15× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,920.0 | 890.0 | 2.16× faster |
| integer operator.greater equal | 3 elements, int64 | 263.9 | 122.2 | 2.16× faster |
| expm1 | 1,024 elements | 2,962.0 | 1,370.5 | 2.16× faster |
| integer operator.greater | 3 elements, int64 | 267.3 | 123.4 | 2.17× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 650.0 | 300.0 | 2.17× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 650.0 | 300.0 | 2.17× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 650.0 | 300.0 | 2.17× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 6,500.0 | 3,000.0 | 2.17× faster |
| Output reuse: ceil | 8 × 3, float64 | 260.0 | 120.0 | 2.17× faster |
| Output reuse: sign | 8 × 3, float64 | 260.0 | 120.0 | 2.17× faster |
| integer minimum | 3 elements, int64 | 248.2 | 114.5 | 2.17× faster |
| Output reuse: exp | 512 × 3, float64 | 3,230.0 | 1,490.0 | 2.17× faster |
| Output reuse: negative | 8 × 3, float64 | 250.0 | 115.0 | 2.17× faster |
| Output reuse: sqrt | 8 × 3, float64 | 250.0 | 115.0 | 2.17× faster |
| Output reuse: rint | 8 × 3, float64 | 250.0 | 115.0 | 2.17× faster |
| exp | 1,024 elements | 2,296.0 | 1,055.0 | 2.18× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,100.0 | 2.18× faster |
| integer add | 1,024 elements, int64 | 468.4 | 214.6 | 2.18× faster |
| integer operator.less | 3 elements, int64 | 267.3 | 122.4 | 2.18× faster |
| integer negative | 3 elements, int64 | 231.0 | 105.7 | 2.19× faster |
| integer maximum | 3 elements, int64 | 249.5 | 114.1 | 2.19× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,050.0 | 2.19× faster |
| operator.left shift | 1,024 elements | 517.9 | 236.2 | 2.19× faster |
| integer positive | 3 elements, int64 | 228.8 | 104.3 | 2.19× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,000.0 | 2.20× faster |
| Output reuse: power | 8 × 3, float64 | 550.0 | 250.0 | 2.20× faster |
| positive | 3 elements | 229.1 | 103.9 | 2.21× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,360.0 | 1,970.0 | 2.21× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 8,200.0 | 3,700.0 | 2.22× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,010.0 | 455.0 | 2.22× faster |
| integer abs | 3 elements, int64 | 229.6 | 103.4 | 2.22× faster |
| bitwise not | 3 elements | 231.2 | 104.1 | 2.22× faster |
| integer abs | 1,024 elements, int64 | 420.5 | 189.3 | 2.22× faster |
| integer absolute | 3 elements, int64 | 229.7 | 103.4 | 2.22× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,955.0 | 1,330.0 | 2.22× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 1,350.0 | 2.22× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,000.0 | 900.0 | 2.22× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,000.0 | 900.0 | 2.22× faster |
| invert | 3 elements | 231.4 | 104.1 | 2.22× faster |
| concatenate | 1,024 elements | 859.5 | 386.5 | 2.22× faster |
| integer negative | 1,024 elements, int64 | 416.0 | 186.8 | 2.23× faster |
| Output reuse: invert | 8 × 3, int64 | 245.0 | 110.0 | 2.23× faster |
| bitwise invert | 3 elements | 231.4 | 103.8 | 2.23× faster |
| Output reuse: add | 512 × 3, float64 | 625.0 | 280.0 | 2.23× faster |
| floor | 1,024 elements | 409.4 | 183.1 | 2.24× faster |
| sign | 3 elements | 234.4 | 104.8 | 2.24× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,010.0 | 450.0 | 2.24× faster |
| bitwise not | 1,024 elements | 414.7 | 184.6 | 2.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 899.9 | 400.0 | 2.25× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 800.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 800.0 | 2.25× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 900.0 | 400.0 | 2.25× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 360.0 | 160.0 | 2.25× faster |
| Output reuse: fabs | 8 × 3, float64 | 270.0 | 120.0 | 2.25× faster |
| arctan | 1,024 elements | 3,583.5 | 1,587.0 | 2.26× faster |
| integer positive | 1,024 elements, int64 | 423.7 | 187.6 | 2.26× faster |
| invert | 1,024 elements | 417.2 | 184.7 | 2.26× faster |
| Output reuse: subtract | 512 × 3, float64 | 610.0 | 270.0 | 2.26× faster |
| maximum | 3 elements | 252.7 | 111.8 | 2.26× faster |
| minimum | 3 elements | 253.2 | 112.0 | 2.26× faster |
| Output reuse: abs | 8 × 3, float64 | 260.0 | 115.0 | 2.26× faster |
| ceil | 1,024 elements | 418.0 | 184.8 | 2.26× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,180.0 | 2,290.0 | 2.26× faster |
| integer absolute | 1,024 elements, int64 | 427.3 | 188.7 | 2.26× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 750.0 | 2.27× faster |
| Output reuse: arccos | 8 × 3, float64 | 340.0 | 150.0 | 2.27× faster |
| transpose | 1 × 3 | 281.5 | 124.0 | 2.27× faster |
| Output reuse: isnan | 8 × 3, float64 | 250.0 | 110.0 | 2.27× faster |
| Output reuse: isinf | 8 × 3, float64 | 250.0 | 110.0 | 2.27× faster |
| Output reuse: signbit | 8 × 3, float64 | 250.0 | 110.0 | 2.27× faster |
| Arguments: interp period | 512 elements | 10,710.0 | 4,710.0 | 2.27× faster |
| transpose | 16 × 64 | 283.5 | 124.5 | 2.28× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,025.0 | 450.0 | 2.28× faster |
| linspace: retstep=True | 512 samples | 3,030.0 | 1,330.0 | 2.28× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 700.0 | 2.29× faster |
| Output reuse: sin | 8 × 3, float64 | 320.0 | 140.0 | 2.29× faster |
| bitwise invert | 1,024 elements | 422.1 | 184.6 | 2.29× faster |
| reshape | 1,024 elements | 446.0 | 195.0 | 2.29× faster |
| Output reuse: cos | 512 × 3, float64 | 4,170.0 | 1,820.0 | 2.29× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 550.0 | 240.0 | 2.29× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,900.0 | 1,700.0 | 2.29× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,900.0 | 1,700.0 | 2.29× faster |
| Output reuse: add | 8 × 3, float64 | 390.0 | 170.0 | 2.29× faster |
| Output reuse: multiply | 512 × 3, float64 | 620.0 | 270.0 | 2.30× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,000.0 | 2.30× faster |
| cos | 1,024 elements | 2,834.3 | 1,231.7 | 2.30× faster |
| bool | scalar 3 | 179.0 | 77.5 | 2.31× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,040.0 | 450.0 | 2.31× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 4,800.0 | 2.31× faster |
| bool | scalar 1,024 | 179.5 | 77.5 | 2.32× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,300.0 | 5,300.0 | 2.32× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,250.0 | 1,400.0 | 2.32× faster |
| nonzero | 3 elements | 371.0 | 159.5 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 700.0 | 300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 700.0 | 300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 700.0 | 300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 700.0 | 300.0 | 2.33× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,600.0 | 2,400.0 | 2.33× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| in-place bitwise and | 1,024 elements | 700.0 | 300.0 | 2.33× faster |
| sqrt | 3 elements | 225.2 | 96.5 | 2.33× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 302.0 | 129.0 | 2.34× faster |
| Array method: all | 1,024 elements | 1,131.2 | 482.7 | 2.34× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,800.0 | 2,900.0 | 2.34× faster |
| indices | 32 × 32 | 2,341.5 | 998.5 | 2.35× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 11,500.0 | 4,900.0 | 2.35× faster |
| abs | 3 elements | 232.6 | 98.9 | 2.35× faster |
| unravel index | 3 elements | 514.0 | 218.5 | 2.35× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 400.0 | 170.0 | 2.35× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,300.0 | 6,500.0 | 2.35× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,300.0 | 6,500.0 | 2.35× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,300.0 | 6,500.0 | 2.35× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,300.0 | 6,500.0 | 2.35× faster |
| count nonzero | 3 elements | 219.0 | 93.0 | 2.35× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,650.0 | 700.0 | 2.36× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,300.0 | 1,400.0 | 2.36× faster |
| absolute | 3 elements | 234.3 | 99.2 | 2.36× faster |
| Arguments: tobytes order | 8 × 3, float64 | 260.0 | 110.0 | 2.36× faster |
| Output reuse: isfinite | 8 × 3, float64 | 260.0 | 110.0 | 2.36× faster |
| frombuffer.offset | 1,024 elements | 322.0 | 136.0 | 2.37× faster |
| pow | 3 elements | 267.5 | 112.8 | 2.37× faster |
| integer operator.positive | 1,024 elements, int64 | 432.1 | 182.1 | 2.37× faster |
| power | 3 elements | 267.5 | 112.7 | 2.37× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,000.0 | 5,050.0 | 2.38× faster |
| 3D vector absolute value | pre-existing rows | 235.5 | 99.1 | 2.38× faster |
| integer operator.add | 1,024 elements, int64 | 484.3 | 203.6 | 2.38× faster |
| prod | 1,024 elements | 2,146.0 | 902.0 | 2.38× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,520.0 | 5,260.0 | 2.38× faster |
| integer operator.negative | 1,024 elements, int64 | 428.5 | 180.0 | 2.38× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,000.0 | 6,300.0 | 2.38× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,000.0 | 6,300.0 | 2.38× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,000.0 | 6,300.0 | 2.38× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,000.0 | 6,300.0 | 2.38× faster |
| 2D vector absolute value | pre-existing rows | 235.2 | 98.4 | 2.39× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,500.0 | 2,300.0 | 2.39× faster |
| operator.divmod | 1,024 elements | 1,923.2 | 801.4 | 2.40× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,000.0 | 2.40× faster |
| linspace: dtype=bool | 512 samples | 3,715.0 | 1,540.0 | 2.41× faster |
| integer operator.absolute | 1,024 elements, int64 | 440.1 | 182.2 | 2.42× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| negative | 3 elements | 233.3 | 96.5 | 2.42× faster |
| Output reuse: sum | 512 × 3, float64 | 4,040.0 | 1,670.0 | 2.42× faster |
| integer divmod | 1,024 elements, int64 | 1,906.3 | 787.0 | 2.42× faster |
| linspace: endpoint=False | 512 samples | 2,810.0 | 1,160.0 | 2.42× faster |
| arange | 1,024 elements | 463.6 | 190.6 | 2.43× faster |
| arange | 3 elements | 258.8 | 106.4 | 2.43× faster |
| arcsin | 1,024 elements | 4,226.0 | 1,736.0 | 2.43× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,600.0 | 2,300.0 | 2.43× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,600.0 | 2,300.0 | 2.43× faster |
| Output reuse: subtract | 8 × 3, float64 | 390.0 | 160.0 | 2.44× faster |
| Output reuse: multiply | 8 × 3, float64 | 390.0 | 160.0 | 2.44× faster |
| Output reuse: divide | 8 × 3, float64 | 390.0 | 160.0 | 2.44× faster |
| Output reuse: fmax | 8 × 3, float64 | 390.0 | 160.0 | 2.44× faster |
| Output reuse: fmin | 8 × 3, float64 | 390.0 | 160.0 | 2.44× faster |
| integer operator.absolute | 3 elements, int64 | 241.5 | 98.9 | 2.44× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 450.0 | 2.44× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 660.0 | 270.0 | 2.44× faster |
| Output reuse: left shift | 512 × 3, int64 | 660.0 | 270.0 | 2.44× faster |
| Output reuse: right shift | 512 × 3, int64 | 660.0 | 270.0 | 2.44× faster |
| frombuffer.offset | 3 elements | 332.5 | 136.0 | 2.44× faster |
| column stack | 1,024 elements | 2,231.5 | 912.5 | 2.45× faster |
| Arguments: index range | 512 × 3, float64 | 17,150.0 | 7,010.0 | 2.45× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 9,300.0 | 3,800.0 | 2.45× faster |
| reshape | 3 elements | 446.0 | 182.0 | 2.45× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,280.0 | 930.0 | 2.45× faster |
| ceil | 3 elements | 230.1 | 93.8 | 2.45× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| where | 1,024 elements | 1,100.9 | 446.6 | 2.47× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,165.0 | 2,500.0 | 2.47× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,400.0 | 4,600.0 | 2.48× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 670.0 | 270.0 | 2.48× faster |
| Array method: min | 3 elements | 379.0 | 152.5 | 2.49× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,200.0 | 4,100.0 | 2.49× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,200.0 | 4,100.0 | 2.49× faster |
| 2D vector unary plus | pre-existing rows | 243.4 | 97.6 | 2.49× faster |
| isclose | 1,024 elements | 10,762.0 | 4,311.0 | 2.50× faster |
| normalize | 1,024 elements | 1,896.6 | 759.4 | 2.50× faster |
| integer operator.invert | 3 elements, int64 | 242.9 | 97.2 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 999.9 | 400.0 | 2.50× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 400.0 | 2.50× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,500.0 | 1,400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,750.0 | 1,100.0 | 2.50× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 500.0 | 200.0 | 2.50× faster |
| in-place mod | 3 elements | 500.0 | 200.0 | 2.50× faster |
| in-place bitwise and | 3 elements | 500.0 | 200.0 | 2.50× faster |
| in-place bitwise xor | 3 elements | 500.0 | 200.0 | 2.50× faster |
| in-place left shift | 3 elements | 500.0 | 200.0 | 2.50× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 400.0 | 160.0 | 2.50× faster |
| diagonal | 1 × 3 | 447.5 | 179.0 | 2.50× faster |
| add | 3 elements | 250.1 | 100.0 | 2.50× faster |
| logical or | 1,024 elements | 997.5 | 398.6 | 2.50× faster |
| Array method: max | 3 elements | 373.0 | 149.0 | 2.50× faster |
| diagonal | 32 × 32 | 447.0 | 178.5 | 2.50× faster |
| integer operator.positive | 3 elements, int64 | 245.1 | 97.8 | 2.51× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,900.0 | 3,950.0 | 2.51× faster |
| logical xor | 1,024 elements | 906.2 | 360.9 | 2.51× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,800.0 | 3,900.0 | 2.51× faster |
| floor | 3 elements | 231.5 | 92.0 | 2.52× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,800.0 | 2,700.0 | 2.52× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,300.0 | 2,500.0 | 2.52× faster |
| remainder | 1,024 elements | 7,520.7 | 2,982.1 | 2.52× faster |
| mod | 1,024 elements | 7,477.2 | 2,964.5 | 2.52× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,100.0 | 4,400.0 | 2.52× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,400.0 | 950.0 | 2.53× faster |
| 3D vector unary plus | pre-existing rows | 246.4 | 97.5 | 2.53× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,100.0 | 3,600.0 | 2.53× faster |
| fliplr | 3 elements | 270.5 | 107.0 | 2.53× faster |
| integer operator.invert | 1,024 elements, int64 | 439.7 | 173.9 | 2.53× faster |
| Output reuse: copysign | 8 × 3, float64 | 380.0 | 150.0 | 2.53× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,550.0 | 4,550.0 | 2.54× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,300.0 | 2.54× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 660.0 | 260.0 | 2.54× faster |
| Output reuse: remainder | 8 × 3, float64 | 610.0 | 240.0 | 2.54× faster |
| subtract | 3 elements | 247.9 | 97.5 | 2.54× faster |
| linspace: dtype=int64 | 512 samples | 4,030.0 | 1,585.0 | 2.54× faster |
| integer operator.negative | 3 elements, int64 | 246.0 | 96.7 | 2.54× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,200.0 | 4,400.0 | 2.55× faster |
| take | 1,024 elements | 2,490.5 | 976.0 | 2.55× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 900.0 | 2.56× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 900.0 | 2.56× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 900.0 | 2.56× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,400.0 | 2,500.0 | 2.56× faster |
| atleast 1d | 3 elements | 228.5 | 89.0 | 2.57× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 700.0 | 2.57× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,400.0 | 2.57× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 900.0 | 350.0 | 2.57× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 350.0 | 2.57× faster |
| atleast 1d | 1,024 elements | 229.0 | 89.0 | 2.57× faster |
| integer power | 1,024 elements, int64 | 1,297.3 | 503.7 | 2.58× faster |
| multiply | 3 elements | 248.2 | 96.2 | 2.58× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,200.0 | 2.58× faster |
| integer pow | 1,024 elements, int64 | 1,297.7 | 502.1 | 2.58× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,500.0 | 2,500.0 | 2.60× faster |
| arccos | 1,024 elements | 4,600.6 | 1,769.4 | 2.60× faster |
| squeeze | 1 × 3 | 248.0 | 95.0 | 2.61× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,350.0 | 900.0 | 2.61× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,240.0 | 1,240.0 | 2.61× faster |
| fliplr | 1,024 elements | 281.0 | 107.5 | 2.61× faster |
| divmod | 3 elements | 571.4 | 218.5 | 2.62× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,400.0 | 1,300.0 | 2.62× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,590.0 | 990.0 | 2.62× faster |
| 2D vector addition | indexed row, tuple as right operand | 507.9 | 194.0 | 2.62× faster |
| sum method: out | 8 × 4 × 3, float64 | 970.0 | 370.0 | 2.62× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,150.0 | 1,200.0 | 2.62× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 14,700.0 | 5,600.0 | 2.62× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,450.0 | 2,450.0 | 2.63× faster |
| Output reuse: sin | 512 × 3, float64 | 4,530.0 | 1,720.0 | 2.63× faster |
| integer floor divide | 1,024 elements, int64 | 1,403.6 | 531.3 | 2.64× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,100.0 | 4,200.0 | 2.64× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,700.0 | 1,400.0 | 2.64× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 510.9 | 192.9 | 2.65× faster |
| int64 | scalar 3 | 199.0 | 75.0 | 2.65× faster |
| integer divide | 1,024 elements, int64 | 1,706.6 | 642.1 | 2.66× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 511.3 | 192.2 | 2.66× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 799.9 | 300.0 | 2.67× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 799.9 | 300.0 | 2.67× faster |
| variable-count repeat | 8 elements, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 800.0 | 300.0 | 2.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 600.0 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 900.0 | 2.67× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 800.0 | 300.0 | 2.67× faster |
| in-place power | 1,024 elements | 800.0 | 300.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,400.0 | 899.9 | 2.67× faster |
| integer true divide | 1,024 elements, int64 | 1,707.9 | 640.0 | 2.67× faster |
| array equiv | 3 elements | 1,043.5 | 390.0 | 2.68× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 506.6 | 189.3 | 2.68× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 15,000.0 | 5,600.0 | 2.68× faster |
| sinh | 1,024 elements | 4,927.5 | 1,838.0 | 2.68× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,900.0 | 2,200.0 | 2.68× faster |
| atleast 2d | 1,024 elements | 398.0 | 148.0 | 2.69× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,500.0 | 1,300.0 | 2.69× faster |
| Arguments: tobytes order | 512 × 3, float64 | 970.0 | 360.0 | 2.69× faster |
| Array method: prod | 3 elements | 443.5 | 164.5 | 2.70× faster |
| integer operator.power | 1,024 elements, int64 | 1,313.0 | 487.0 | 2.70× faster |
| Output reuse: sinh | 512 × 3, float64 | 7,150.0 | 2,650.0 | 2.70× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 513.6 | 189.3 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| empty like | 1,024 elements | 331.5 | 122.0 | 2.72× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,250.0 | 2.72× faster |
| 3D vector addition | indexed row, tuple as right operand | 529.9 | 194.7 | 2.72× faster |
| Arguments: reshape copy | 512 × 3, float64 | 980.0 | 360.0 | 2.72× faster |
| matmul | 1,024 elements | 897.2 | 329.2 | 2.73× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 501.6 | 184.0 | 2.73× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,000.0 | 2,200.0 | 2.73× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,000.0 | 2,200.0 | 2.73× faster |
| atleast 2d | 3 elements | 405.0 | 148.5 | 2.73× faster |
| integer remainder | 1,024 elements, int64 | 1,402.9 | 513.0 | 2.73× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,600.0 | 5,700.0 | 2.74× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,600.0 | 5,700.0 | 2.74× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,600.0 | 5,700.0 | 2.74× faster |
| diag | 32 elements | 976.0 | 356.5 | 2.74× faster |
| Array method: sum | 1,024 elements | 572.2 | 208.8 | 2.74× faster |
| 2D vector addition | indexed row, tuple as left operand | 511.9 | 186.7 | 2.74× faster |
| array equiv | 1,024 elements | 1,461.5 | 532.5 | 2.74× faster |
| integer mod | 1,024 elements, int64 | 1,405.1 | 511.6 | 2.75× faster |
| int64 | scalar 1,024 | 206.0 | 75.0 | 2.75× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 535.8 | 195.0 | 2.75× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 504.3 | 183.4 | 2.75× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 800.0 | 2.75× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,100.0 | 400.0 | 2.75× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,200.0 | 800.0 | 2.75× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 400.0 | 2.75× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,150.0 | 5,500.0 | 2.75× faster |
| Arguments: index range | 8 × 3, float64 | 1,240.0 | 450.0 | 2.76× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,900.0 | 2,500.0 | 2.76× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,900.0 | 2,500.0 | 2.76× faster |
| intp | scalar 3 | 207.0 | 75.0 | 2.76× faster |
| array equal | 3 elements | 891.5 | 323.0 | 2.76× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,200.0 | 5,500.0 | 2.76× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,200.0 | 5,500.0 | 2.76× faster |
| operator.floordiv | 1,024 elements | 1,412.1 | 510.8 | 2.76× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,200.0 | 4,050.0 | 2.77× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 528.6 | 191.1 | 2.77× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,340.0 | 4,090.0 | 2.77× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,100.0 | 2,200.0 | 2.77× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,150.0 | 3,300.0 | 2.77× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,719.7 | 619.0 | 2.78× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 531.8 | 191.3 | 2.78× faster |
| intp | scalar 1,024 | 208.5 | 75.0 | 2.78× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,300.0 | 5,500.0 | 2.78× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,600.0 | 5,600.0 | 2.79× faster |
| Output reuse: maximum | 8 × 3, float64 | 390.0 | 140.0 | 2.79× faster |
| Output reuse: minimum | 8 × 3, float64 | 390.0 | 140.0 | 2.79× faster |
| unravel index | 1,024 elements | 1,940.0 | 696.0 | 2.79× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,750.0 | 1,700.0 | 2.79× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 548.0 | 196.0 | 2.80× faster |
| 3D vector negation | pre-existing rows | 248.8 | 88.9 | 2.80× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 250.0 | 2.80× faster |
| 3D vector addition | indexed row, tuple as left operand | 534.0 | 190.2 | 2.81× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 520.6 | 185.4 | 2.81× faster |
| sign | 1,024 elements | 950.9 | 338.4 | 2.81× faster |
| where(condition): 2d | 512 × 2 | 4,245.0 | 1,510.0 | 2.81× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,065.0 | 1,090.0 | 2.81× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,100.0 | 5,000.0 | 2.82× faster |
| 2D vector negation | pre-existing rows | 249.1 | 88.3 | 2.82× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,414.3 | 501.2 | 2.82× faster |
| Output reuse: var | 512 × 3, float64 | 13,085.0 | 4,635.0 | 2.82× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,400.0 | 850.0 | 2.82× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,500.0 | 2,300.0 | 2.83× faster |
| variable-count repeat | 8 elements, int64, contiguous | 850.0 | 300.0 | 2.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,800.0 | 2,400.0 | 2.83× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 850.0 | 300.0 | 2.83× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 850.0 | 300.0 | 2.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 850.0 | 300.0 | 2.83× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 850.0 | 300.0 | 2.83× faster |
| allclose | 1,024 elements | 11,963.0 | 4,221.0 | 2.83× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 529.2 | 186.5 | 2.84× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,050.0 | 370.0 | 2.84× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 8,800.0 | 3,100.0 | 2.84× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 14,200.0 | 5,000.0 | 2.84× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,330.0 | 820.0 | 2.84× faster |
| flip | 1,024 elements | 359.5 | 126.0 | 2.85× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,700.0 | 3,750.0 | 2.85× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,000.0 | 700.0 | 2.86× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 260.0 | 91.0 | 2.86× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,150.0 | 3,200.0 | 2.86× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,290.0 | 800.0 | 2.86× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 430.0 | 150.0 | 2.87× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,600.0 | 2,300.0 | 2.87× faster |
| Output reuse: clip | 8 × 3, float64 | 1,235.0 | 430.0 | 2.87× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,900.0 | 2,400.0 | 2.88× faster |
| array equal | 1,024 elements | 1,327.5 | 461.5 | 2.88× faster |
| log2 | 1,024 elements | 3,127.5 | 1,084.5 | 2.88× faster |
| diag | 3 elements | 747.0 | 259.0 | 2.88× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 900.0 | 2.89× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,600.0 | 900.0 | 2.89× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,500.0 | 2,250.0 | 2.89× faster |
| Arguments: index tuple | 512 × 3, float64 | 910.0 | 315.0 | 2.89× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 550.0 | 190.0 | 2.89× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,230.0 | 770.0 | 2.90× faster |
| linalg.norm | 1,024 elements | 1,205.0 | 416.0 | 2.90× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,800.0 | 2,000.0 | 2.90× faster |
| sort | 1,024 elements, non-monotonic, repeated | 11,474.0 | 3,955.0 | 2.90× faster |
| flip | 3 elements | 367.0 | 126.5 | 2.90× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 930.0 | 320.0 | 2.91× faster |
| log | 1,024 elements | 3,139.0 | 1,080.0 | 2.91× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,400.0 | 2,200.0 | 2.91× faster |
| 2D vector subtraction | existing row, tuple as right operand | 412.4 | 141.4 | 2.92× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,200.0 | 2.92× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,800.0 | 3,700.0 | 2.92× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,220.0 | 760.0 | 2.92× faster |
| matmul | 3 elements | 464.2 | 158.9 | 2.92× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 416.6 | 142.3 | 2.93× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,480.0 | 1,530.0 | 2.93× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,050.0 | 700.0 | 2.93× faster |
| outer | 1,024 elements | 7,192.0 | 2,455.0 | 2.93× faster |
| column stack | 3 elements | 1,268.5 | 432.5 | 2.93× faster |
| Arguments: var correction | 512 × 3, float64 | 13,215.0 | 4,500.0 | 2.94× faster |
| log1p | 1,024 elements | 4,857.0 | 1,652.0 | 2.94× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,000.0 | 1,700.0 | 2.94× faster |
| 3D vector addition | pre-existing rows | 261.5 | 88.7 | 2.95× faster |
| eye | 32 × 32 | 1,026.0 | 348.0 | 2.95× faster |
| 2D vector addition | existing row, tuple as right operand | 420.8 | 142.7 | 2.95× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,900.0 | 2,000.0 | 2.95× faster |
| sort | 3 elements, non-monotonic | 591.5 | 200.5 | 2.95× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,160.0 | 4,460.0 | 2.95× faster |
| Output reuse: log | 512 × 3, float64 | 4,515.0 | 1,530.0 | 2.95× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,050.0 | 2.95× faster |
| Array method: astype | 1,024 elements | 630.5 | 213.4 | 2.95× faster |
| eye | 2 × 2 | 720.5 | 243.5 | 2.96× faster |
| Output reuse: cumprod | 512 × 3, float64 | 3,970.0 | 1,340.0 | 2.96× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,310.0 | 4,490.0 | 2.96× faster |
| vstack | 1,024 elements | 1,886.5 | 636.0 | 2.97× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 8,900.0 | 3,000.0 | 2.97× faster |
| Arguments: index tuple | 8 × 3, float64 | 920.0 | 310.0 | 2.97× faster |
| meshgrid | two 32-element vectors | 6,967.0 | 2,344.5 | 2.97× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,060.0 | 2,370.0 | 2.98× faster |
| clip | 1,024 elements | 1,932.0 | 648.4 | 2.98× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,810.0 | 605.0 | 2.99× faster |
| 2D vector addition | pre-existing rows | 261.5 | 87.3 | 3.00× faster |
| Array method: any | 3 elements | 741.5 | 247.5 | 3.00× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,800.0 | 1,600.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,400.0 | 800.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 800.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,900.0 | 2,300.0 | 3.00× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,900.0 | 2,300.0 | 3.00× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,000.0 | 2,000.0 | 3.00× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 200.0 | 3.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 200.0 | 3.00× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 800.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 600.0 | 200.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 600.0 | 200.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 300.0 | 100.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 300.0 | 100.0 | 3.00× faster |
| Arguments: reshape copy | 8 × 3, float64 | 690.0 | 230.0 | 3.00× faster |
| Output reuse: greater equal | 8 × 3, float64 | 390.0 | 130.0 | 3.00× faster |
| 2D vector subtraction | existing row, tuple as left operand | 417.1 | 138.9 | 3.00× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,805.0 | 600.0 | 3.01× faster |
| arctan2 | 1,024 elements | 8,663.8 | 2,866.2 | 3.02× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,050.0 | 2,000.0 | 3.02× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 421.1 | 139.1 | 3.03× faster |
| squared distance | 1,024 elements | 1,361.1 | 449.6 | 3.03× faster |
| Output reuse: std | 512 × 3, float64 | 13,605.0 | 4,485.0 | 3.03× faster |
| 3D vector addition | existing row, tuple as right operand | 438.0 | 144.2 | 3.04× faster |
| Output reuse: less equal | 8 × 3, float64 | 395.0 | 130.0 | 3.04× faster |
| 2D vector addition | existing row, tuple as left operand | 417.3 | 137.3 | 3.04× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,520.0 | 500.0 | 3.04× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,000.0 | 2,300.0 | 3.04× faster |
| 3D vector subtraction | pre-existing rows | 260.4 | 85.5 | 3.05× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,050.0 | 1,000.0 | 3.05× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,050.0 | 1,000.0 | 3.05× faster |
| 3D vector component-wise multiplication | pre-existing rows | 260.6 | 85.1 | 3.06× faster |
| isneginf | 1,024 elements | 1,286.0 | 419.0 | 3.07× faster |
| Output reuse: round | 512 × 3, float64 | 860.0 | 280.0 | 3.07× faster |
| Output reuse: logical not | 512 × 3, float64 | 830.0 | 270.0 | 3.07× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,120.0 | 1,340.0 | 3.07× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| Output reuse: equal | 8 × 3, float64 | 400.0 | 130.0 | 3.08× faster |
| Output reuse: not equal | 8 × 3, float64 | 400.0 | 130.0 | 3.08× faster |
| Output reuse: less | 8 × 3, float64 | 400.0 | 130.0 | 3.08× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 413.2 | 134.1 | 3.08× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,400.0 | 1,100.0 | 3.09× faster |
| random.rand | 1,024 elements | 3,789.5 | 1,224.0 | 3.10× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,000.0 | 3.10× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,240.0 | 400.0 | 3.10× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,100.0 | 1,000.0 | 3.10× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,550.0 | 500.0 | 3.10× faster |
| 2D vector subtraction | pre-existing rows | 261.3 | 84.2 | 3.10× faster |
| random.rand | 3 elements | 416.0 | 134.0 | 3.10× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,900.0 | 1,900.0 | 3.11× faster |
| Arguments: take clip | 8 × 3, float64 | 715.0 | 230.0 | 3.11× faster |
| 3D vector subtraction | existing row, tuple as left operand | 437.6 | 140.7 | 3.11× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 447.8 | 143.9 | 3.11× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 412.6 | 132.5 | 3.11× faster |
| 3D vector subtraction | existing row, tuple as right operand | 447.4 | 143.6 | 3.12× faster |
| 2D vector component-wise multiplication | pre-existing rows | 260.2 | 83.4 | 3.12× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 780.0 | 250.0 | 3.12× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,310.0 | 740.0 | 3.12× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,000.0 | 1,600.0 | 3.12× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,900.1 | 2,200.0 | 3.14× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,665.0 | 530.0 | 3.14× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 700.0 | 3.14× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 700.0 | 3.14× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,655.0 | 1,480.0 | 3.15× faster |
| trace | 32 × 32 | 735.5 | 233.5 | 3.15× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,150.0 | 1,000.0 | 3.15× faster |
| Output reuse: greater | 8 × 3, float64 | 410.0 | 130.0 | 3.15× faster |
| integer divide | 3 elements, int64 | 534.5 | 169.3 | 3.16× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,000.0 | 1,900.0 | 3.16× faster |
| Output reuse: positive | 512 × 3, float64 | 790.0 | 250.0 | 3.16× faster |
| 3D vector addition | existing row, tuple as left operand | 438.7 | 138.8 | 3.16× faster |
| integer true divide | 3 elements, int64 | 534.2 | 168.8 | 3.16× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| Arguments: take wrap | 8 × 3, float64 | 730.0 | 230.0 | 3.17× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 446.7 | 140.6 | 3.18× faster |
| operator.matmul | 1,024 elements | 927.5 | 291.0 | 3.19× faster |
| Arguments: fromiter count | 512 Python integers | 7,020.0 | 2,200.0 | 3.19× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,220.0 | 695.0 | 3.19× faster |
| Arguments: std correction | 512 × 3, float64 | 13,805.0 | 4,320.0 | 3.20× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 250.0 | 3.20× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 250.0 | 3.20× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 250.0 | 3.20× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 250.0 | 3.20× faster |
| Arguments: searchsorted right | 8 elements | 640.0 | 200.0 | 3.20× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,805.0 | 4,310.0 | 3.20× faster |
| vstack | 3 elements | 1,372.5 | 428.0 | 3.21× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 435.2 | 135.7 | 3.21× faster |
| Output reuse: hypot | 8 × 3, float64 | 450.0 | 140.0 | 3.21× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,910.0 | 4,320.0 | 3.22× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,405.0 | 1,360.0 | 3.24× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,300.0 | 400.0 | 3.25× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,600.0 | 800.0 | 3.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 650.0 | 200.0 | 3.25× faster |
| linalg.det | 32 × 32 | 6,360.0 | 1,955.9 | 3.25× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 20,200.0 | 6,200.0 | 3.26× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 1,100.0 | 3.27× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 438.0 | 133.8 | 3.27× faster |
| trace | 1 × 3 | 715.5 | 218.0 | 3.28× faster |
| diff | 3 elements | 1,295.5 | 394.0 | 3.29× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,250.0 | 380.0 | 3.29× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 433.1 | 131.6 | 3.29× faster |
| fromiter | 1,024 elements | 13,597.5 | 4,112.5 | 3.31× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,085.0 | 2,140.0 | 3.31× faster |
| count nonzero | 1,024 elements | 577.0 | 173.5 | 3.33× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,300.0 | 6,100.0 | 3.33× faster |
| determinant | 32 × 32 | 6,411.2 | 1,925.8 | 3.33× faster |
| diff | 1,024 elements | 1,581.0 | 474.5 | 3.33× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 999.9 | 300.0 | 3.33× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,000.0 | 300.0 | 3.33× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,000.0 | 300.0 | 3.33× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,000.0 | 900.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 900.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 450.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 450.0 | 3.33× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,000.0 | 300.0 | 3.33× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,000.0 | 300.0 | 3.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,000.0 | 300.0 | 3.33× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,735.0 | 520.0 | 3.34× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,870.0 | 560.0 | 3.34× faster |
| random.uniform | 1,024 elements | 4,586.5 | 1,373.0 | 3.34× faster |
| Arguments: unique equal nan | 512 elements | 7,600.0 | 2,270.0 | 3.35× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,900.0 | 3,850.0 | 3.35× faster |
| cumprod | 1,024 elements | 4,272.7 | 1,274.9 | 3.35× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,700.0 | 1,700.0 | 3.35× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,100.0 | 3.36× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,750.0 | 520.0 | 3.37× faster |
| dot | 1,024 elements | 819.5 | 243.0 | 3.37× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| positive | 1,024 elements | 634.6 | 187.6 | 3.38× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 440.0 | 130.0 | 3.38× faster |
| inner | 1,024 elements | 946.0 | 279.0 | 3.39× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,900.0 | 3,800.0 | 3.39× faster |
| rollaxis | 1 × 3 | 511.5 | 150.5 | 3.40× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 850.0 | 250.0 | 3.40× faster |
| in-place mod | 1,024 elements | 1,700.0 | 500.0 | 3.40× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,800.0 | 1,700.0 | 3.41× faster |
| Array protocol: iter | 3 int64 elements | 391.1 | 114.5 | 3.42× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,100.0 | 1,200.0 | 3.42× faster |
| rollaxis | 16 × 64 | 515.5 | 150.5 | 3.43× faster |
| integer operator.matmul | 3 elements, int64 | 468.3 | 136.6 | 3.43× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,050.0 | 3.43× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 700.0 | 3.43× faster |
| Output reuse: mean | 512 × 3, float64 | 5,250.0 | 1,530.0 | 3.43× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| broadcast arrays | 3 elements | 829.0 | 240.5 | 3.45× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 450.0 | 130.0 | 3.46× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 450.0 | 130.0 | 3.46× faster |
| Output reuse: left shift | 8 × 3, int64 | 450.0 | 130.0 | 3.46× faster |
| Output reuse: right shift | 8 × 3, int64 | 450.0 | 130.0 | 3.46× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,670.0 | 480.0 | 3.48× faster |
| broadcast arrays | 1,024 elements | 836.5 | 240.0 | 3.49× faster |
| take | 3 elements | 651.5 | 186.5 | 3.49× faster |
| Array protocol: iter | 1,024 int64 elements | 19,395.0 | 5,550.0 | 3.49× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,649.0 | 5,621.2 | 3.50× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,500.0 | 3,000.0 | 3.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 600.0 | 3.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 200.0 | 3.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 700.0 | 200.0 | 3.50× faster |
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
| Arguments: astype dtype | 512 × 3, float64 | 875.0 | 250.0 | 3.50× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,235.0 | 1,205.0 | 3.51× faster |
| ravel multi index | 3 elements | 640.0 | 182.0 | 3.52× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,950.0 | 1,120.0 | 3.53× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,200.0 | 2,600.0 | 3.54× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,200.0 | 2,600.0 | 3.54× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| sin | 1,024 elements | 4,146.4 | 1,163.9 | 3.56× faster |
| stack | 1,024 elements | 1,895.8 | 531.7 | 3.57× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,346.4 | 376.6 | 3.58× faster |
| vecdot | 3 elements | 445.5 | 124.5 | 3.58× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 950.0 | 3.58× faster |
| Output reuse: prod | 512 × 3, float64 | 3,830.0 | 1,070.0 | 3.58× faster |
| all | 1,024 elements | 1,560.9 | 435.7 | 3.58× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,950.0 | 1,100.0 | 3.59× faster |
| identity | 32 × 32 | 1,350.0 | 375.5 | 3.60× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,600.0 | 1,000.0 | 3.60× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,000.0 | 3.60× faster |
| moveaxis | 16 × 64 | 1,728.0 | 480.0 | 3.60× faster |
| integer operator.true divide | 3 elements, int64 | 541.5 | 150.0 | 3.61× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,450.0 | 400.0 | 3.62× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,450.0 | 400.0 | 3.62× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 870.0 | 240.0 | 3.62× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,270.0 | 350.0 | 3.63× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,560.0 | 980.0 | 3.63× faster |
| moveaxis | 1 × 3 | 1,727.0 | 475.0 | 3.64× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 4,000.0 | 1,100.0 | 3.64× faster |
| cross | 1,024 × 3 | 16,508.0 | 4,506.9 | 3.66× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 600.0 | 3.67× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,100.0 | 300.0 | 3.67× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,100.0 | 300.0 | 3.67× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 9,810.0 | 2,670.0 | 3.67× faster |
| ix  | 1,024 elements | 1,466.0 | 398.4 | 3.68× faster |
| distance | 1,024 elements | 1,830.0 | 496.9 | 3.68× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,050.0 | 3,000.0 | 3.68× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,500.0 | 950.0 | 3.68× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,500.0 | 950.0 | 3.68× faster |
| flatnonzero | 3 elements | 776.0 | 210.5 | 3.69× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,550.0 | 420.0 | 3.69× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,600.0 | 2,600.0 | 3.69× faster |
| arcsinh | 1,024 elements | 6,755.5 | 1,829.0 | 3.69× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,850.0 | 500.0 | 3.70× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,110.0 | 300.0 | 3.70× faster |
| squared length | 1,024 elements | 853.6 | 230.6 | 3.70× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 815.0 | 220.0 | 3.70× faster |
| rad2deg | 1,024 elements | 1,203.2 | 324.4 | 3.71× faster |
| ix  | 3 elements | 1,466.0 | 393.2 | 3.73× faster |
| Output reuse: argmax | 8 × 3, float64 | 635.0 | 170.0 | 3.74× faster |
| where | 3 elements | 480.6 | 128.6 | 3.74× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 860.0 | 230.0 | 3.74× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,525.0 | 1,470.0 | 3.76× faster |
| Output reuse: argmin | 8 × 3, float64 | 640.0 | 170.0 | 3.76× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,130.0 | 300.0 | 3.77× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,370.0 | 1,680.0 | 3.79× faster |
| degrees | 1,024 elements | 1,203.2 | 315.9 | 3.81× faster |
| Arguments: take clip | 512 × 3, float64 | 3,735.0 | 980.0 | 3.81× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,100.0 | 550.0 | 3.82× faster |
| argmax | 1,024 elements | 1,210.0 | 316.5 | 3.82× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,800.0 | 470.0 | 3.83× faster |
| full like | 3 elements | 636.0 | 166.0 | 3.83× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,675.0 | 1,220.0 | 3.83× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,300.0 | 600.0 | 3.83× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,300.0 | 600.0 | 3.83× faster |
| Output reuse: stack | 8 × 3, float64 | 1,610.0 | 420.0 | 3.83× faster |
| full | 3 elements | 483.0 | 126.0 | 3.83× faster |
| Arguments: full like shape | 8 × 3, float64 | 825.0 | 215.0 | 3.84× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,885.0 | 490.0 | 3.85× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,310.0 | 340.0 | 3.85× faster |
| unique: return index | 512 elements | 13,245.0 | 3,430.0 | 3.86× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,550.0 | 400.0 | 3.88× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,550.0 | 400.0 | 3.88× faster |
| interp.unordered | 3 elements | 641.5 | 165.5 | 3.88× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 900.0 | 3.89× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 900.0 | 3.89× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,150.0 | 550.0 | 3.91× faster |
| searchsorted | 3 elements | 586.0 | 149.5 | 3.92× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 9,800.0 | 2,500.0 | 3.92× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,650.0 | 420.0 | 3.93× faster |
| stack | 3 elements | 1,339.9 | 340.5 | 3.94× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,090.0 | 530.0 | 3.94× faster |
| isposinf | 1,024 elements | 1,652.5 | 418.5 | 3.95× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,620.0 | 410.0 | 3.95× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,620.0 | 410.0 | 3.95× faster |
| Array protocol: repr | 1,024 int64 elements | 15,841.0 | 3,998.8 | 3.96× faster |
| Arguments: ones like shape | 8 × 3, float64 | 835.0 | 210.0 | 3.98× faster |
| broadcast shapes | 1,024 elements | 815.0 | 204.0 | 4.00× faster |
| broadcast shapes | 3 elements | 817.5 | 204.5 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 799.9 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 799.9 | 200.0 | 4.00× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 600.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 350.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 850.0 | 4.00× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 850.0 | 4.00× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 200.0 | 4.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,400.0 | 350.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 800.0 | 200.0 | 4.00× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,200.0 | 1,050.0 | 4.00× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,350.0 | 1,330.0 | 4.02× faster |
| sin out | 512 elements | 2,720.0 | 675.0 | 4.03× faster |
| Array method: sum | 3 elements | 367.1 | 90.9 | 4.04× faster |
| around | 1,024 elements | 875.0 | 216.0 | 4.05× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 770.0 | 190.0 | 4.05× faster |
| operator.matmul | 3 elements | 494.0 | 121.5 | 4.07× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,100.0 | 270.0 | 4.07× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,470.0 | 1,340.0 | 4.08× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,760.0 | 430.0 | 4.09× faster |
| repeat | 3 elements | 588.0 | 143.5 | 4.10× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,090.0 | 510.0 | 4.10× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 900.0 | 4.11× faster |
| Array method: mean | 1,024 elements | 1,526.5 | 371.0 | 4.11× faster |
| interp.unordered | 1,024 elements | 43,896.5 | 10,666.5 | 4.12× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| ptp | 1,024 elements | 1,591.5 | 385.0 | 4.13× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 580.0 | 140.0 | 4.14× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,500.0 | 600.0 | 4.17× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 600.0 | 4.17× faster |
| vecdot | 1,024 elements | 884.0 | 211.0 | 4.19× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,720.0 | 410.0 | 4.20× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 500.0 | 4.20× faster |
| interp | 3 elements | 662.5 | 157.5 | 4.21× faster |
| hypot | 1,024 elements | 3,031.2 | 720.2 | 4.21× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,950.0 | 700.0 | 4.21× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,800.0 | 900.0 | 4.22× faster |
| cumsum | 1,024 elements | 4,280.5 | 1,012.5 | 4.23× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 850.0 | 4.24× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 400.0 | 4.25× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,700.0 | 400.0 | 4.25× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,700.0 | 400.0 | 4.25× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 850.0 | 200.0 | 4.25× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 350.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 350.0 | 4.29× faster |
| Array method: all | 3 elements | 648.5 | 151.2 | 4.29× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 13,800.0 | 3,200.0 | 4.31× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,300.0 | 300.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,300.0 | 300.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,300.0 | 300.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,300.0 | 300.0 | 4.33× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,600.0 | 600.0 | 4.33× faster |
| log10 | 1,024 elements | 4,713.5 | 1,085.5 | 4.34× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,050.0 | 700.0 | 4.36× faster |
| Array protocol: contains | 1,024 int64 elements | 1,131.4 | 259.5 | 4.36× faster |
| meshgrid | two 3-element vectors | 6,348.5 | 1,455.5 | 4.36× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,750.0 | 400.0 | 4.38× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,500.0 | 800.0 | 4.38× faster |
| expand dims | 1,024 elements | 1,034.0 | 234.5 | 4.41× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,370.0 | 310.0 | 4.42× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,210.0 | 500.0 | 4.42× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,550.0 | 350.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D vector cross product | pre-existing rows | 314.0 | 70.7 | 4.44× faster |
| broadcast to | 1,024 elements | 1,484.0 | 334.0 | 4.44× faster |
| Output reuse: log10 | 512 × 3, float64 | 6,820.0 | 1,530.0 | 4.46× faster |
| broadcast to | 3 elements | 1,493.0 | 333.5 | 4.48× faster |
| expand dims | 3 elements | 1,045.5 | 233.5 | 4.48× faster |
| hstack | 1,024 elements | 1,452.3 | 324.2 | 4.48× faster |
| round | 1,024 elements | 829.2 | 184.9 | 4.48× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 31,090.0 | 6,920.0 | 4.49× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 400.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 400.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 400.0 | 4.50× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 600.0 | 4.50× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 13,500.0 | 3,000.0 | 4.50× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,250.0 | 500.0 | 4.50× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,700.0 | 600.0 | 4.50× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,700.0 | 600.0 | 4.50× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,700.0 | 600.0 | 4.50× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,190.0 | 480.0 | 4.56× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 350.0 | 4.57× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 350.0 | 4.57× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,510.0 | 330.0 | 4.58× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 31,450.0 | 6,860.0 | 4.58× faster |
| nansum | 1,024 elements, finite/NaN | 4,399.5 | 958.0 | 4.59× faster |
| inner | 3 elements | 505.5 | 110.0 | 4.60× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,615.0 | 350.0 | 4.61× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,530.0 | 330.0 | 4.64× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,250.0 | 700.0 | 4.64× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,555.0 | 550.0 | 4.65× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,400.0 | 300.0 | 4.67× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,200.0 | 900.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,315.0 | 710.0 | 4.67× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,570.0 | 550.0 | 4.67× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 27,825.0 | 5,950.0 | 4.68× faster |
| argmax | 3 elements | 673.5 | 144.0 | 4.68× faster |
| ravel multi index | 1,024 elements | 3,689.5 | 787.5 | 4.69× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,350.0 | 500.0 | 4.70× faster |
| argmin | 3 elements | 665.5 | 141.5 | 4.70× faster |
| fabs | 1,024 elements | 1,531.0 | 324.5 | 4.72× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,340.0 | 705.0 | 4.74× faster |
| std | 1,024 elements | 5,909.5 | 1,243.5 | 4.75× faster |
| array split | 1,024 elements | 3,901.0 | 814.5 | 4.79× faster |
| split | 1,024 elements | 4,270.5 | 890.5 | 4.80× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,910.0 | 2,065.0 | 4.80× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,935.0 | 610.0 | 4.81× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,450.0 | 300.0 | 4.83× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,450.0 | 300.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,450.0 | 300.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,450.0 | 300.0 | 4.83× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,450.0 | 300.0 | 4.83× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,450.0 | 300.0 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,450.0 | 300.0 | 4.83× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,450.0 | 300.0 | 4.83× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,450.0 | 300.0 | 4.83× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,500.0 | 5,890.0 | 4.84× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,880.0 | 2,040.0 | 4.84× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,700.0 | 350.0 | 4.86× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,460.0 | 300.0 | 4.87× faster |
| Output reuse: stack | 512 × 3, float64 | 4,440.0 | 910.0 | 4.88× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,400.0 | 900.0 | 4.89× faster |
| Array method: any | 1,024 elements | 1,212.0 | 247.5 | 4.90× faster |
| around | 3 elements | 674.0 | 137.5 | 4.90× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,400.0 | 1,100.0 | 4.91× faster |
| amax | 1,024 elements | 966.0 | 196.0 | 4.93× faster |
| split | 3 elements | 3,710.0 | 752.5 | 4.93× faster |
| Arguments: take wrap | 512 × 3, float64 | 4,790.0 | 970.0 | 4.94× faster |
| zeros like | 1,024 elements | 847.4 | 171.0 | 4.96× faster |
| array split | 3 elements | 3,280.5 | 661.0 | 4.96× faster |
| sum | 1,024 elements | 1,087.4 | 218.4 | 4.98× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,170.0 | 5,040.0 | 4.99× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 600.0 | 5.00× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,500.0 | 500.0 | 5.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,000.0 | 200.0 | 5.00× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,500.0 | 1,100.0 | 5.00× faster |
| in-place floor divide | 3 elements | 500.0 | 100.0 | 5.00× faster |
| in-place bitwise or | 3 elements | 500.0 | 100.0 | 5.00× faster |
| in-place right shift | 3 elements | 500.0 | 100.0 | 5.00× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,170.0 | 5,030.0 | 5.00× faster |
| amin | 1,024 elements | 976.7 | 194.9 | 5.01× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,365.0 | 470.0 | 5.03× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,670.0 | 330.0 | 5.06× faster |
| nonzero | 1,024 elements | 2,968.0 | 585.5 | 5.07× faster |
| Output reuse: amax | 8 × 3, float64 | 1,270.0 | 250.0 | 5.08× faster |
| argsort | 3 elements, non-monotonic | 781.5 | 152.5 | 5.12× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,900.0 | 2,700.0 | 5.15× faster |
| Output reuse: amin | 8 × 3, float64 | 1,290.0 | 250.0 | 5.16× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,500.0 | 1,065.0 | 5.16× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 13,950.0 | 2,700.0 | 5.17× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,860.0 | 360.0 | 5.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,550.0 | 300.0 | 5.17× faster |
| zeros like: dtype=float | 512 elements | 880.0 | 170.0 | 5.18× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,840.0 | 4,990.0 | 5.18× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,200.0 | 999.9 | 5.20× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 25,855.0 | 4,970.0 | 5.20× faster |
| 3D vector dot product | pre-existing rows | 385.2 | 73.8 | 5.22× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,525.0 | 5,070.0 | 5.23× faster |
| dot | 3 elements | 386.3 | 73.8 | 5.23× faster |
| zeros like: dtype=int | 512 elements | 890.0 | 170.0 | 5.24× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,100.0 | 400.0 | 5.25× faster |
| zeros like: dtype=int | 8 elements | 735.0 | 140.0 | 5.25× faster |
| Output reuse: round | 8 × 3, float64 | 630.0 | 120.0 | 5.25× faster |
| array | 1,024 elements | 20,978.0 | 3,994.7 | 5.25× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| zeros like: dtype=bool | 8 elements | 740.0 | 140.0 | 5.29× faster |
| 2D vector dot product | pre-existing rows | 383.0 | 72.4 | 5.29× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 26,720.0 | 5,050.0 | 5.29× faster |
| Array method: mean | 3 elements | 1,318.5 | 248.5 | 5.31× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 13,800.0 | 2,600.0 | 5.31× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 600.0 | 5.33× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,900.0 | 2,600.0 | 5.35× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,900.0 | 5,015.0 | 5.36× faster |
| zeros like: dtype=bool | 512 elements | 805.0 | 150.0 | 5.37× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,900.0 | 540.0 | 5.37× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 500.0 | 5.40× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,950.0 | 1,100.0 | 5.41× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,130.0 | 5,010.0 | 5.42× faster |
| flatnonzero | 1,024 elements | 3,464.0 | 639.5 | 5.42× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,500.0 | 830.0 | 5.42× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 14,100.0 | 2,600.0 | 5.42× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 700.0 | 5.43× faster |
| interp | 1,024 elements | 4,790.5 | 881.5 | 5.43× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 14,200.0 | 2,600.0 | 5.46× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 14,500.0 | 2,650.0 | 5.47× faster |
| deg2rad | 1,024 elements | 1,201.0 | 219.2 | 5.48× faster |
| radians | 1,024 elements | 1,201.6 | 219.2 | 5.48× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 600.0 | 5.50× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,400.0 | 2,600.0 | 5.54× faster |
| bincount | 1,024 elements | 1,541.5 | 278.0 | 5.54× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,500.0 | 2,600.0 | 5.58× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,350.0 | 599.9 | 5.58× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,600.0 | 1,000.0 | 5.60× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 14,600.0 | 2,600.0 | 5.62× faster |
| zeros like: dtype=float | 8 elements | 730.0 | 130.0 | 5.62× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,250.0 | 400.0 | 5.62× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,250.0 | 400.0 | 5.62× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,250.0 | 400.0 | 5.62× faster |
| Output reuse: logical and | 8 × 3, float64 | 930.0 | 165.0 | 5.64× faster |
| argwhere | 1,024 elements | 4,015.6 | 711.9 | 5.64× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,700.0 | 2,600.0 | 5.65× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 900.0 | 5.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,400.0 | 600.0 | 5.67× faster |
| round | 3 elements | 609.4 | 107.0 | 5.70× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,565.0 | 450.0 | 5.70× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,300.0 | 575.0 | 5.74× faster |
| Output reuse: radians | 512 × 3, float64 | 1,640.0 | 285.0 | 5.75× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,200.0 | 900.0 | 5.78× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,200.0 | 900.0 | 5.78× faster |
| unique: return index, return counts, return inverse | 512 elements | 20,780.0 | 3,585.0 | 5.80× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,555.0 | 440.0 | 5.81× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 15,100.0 | 2,600.0 | 5.81× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 550.0 | 5.82× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,750.0 | 300.0 | 5.83× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,500.0 | 600.0 | 5.83× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,500.0 | 600.0 | 5.83× faster |
| ones like | 3 elements | 767.0 | 130.0 | 5.90× faster |
| argmin | 1,024 elements | 1,210.0 | 204.0 | 5.93× faster |
| ones | 3 elements | 527.6 | 88.6 | 5.95× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 300.0 | 6.00× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,400.0 | 900.0 | 6.00× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,100.0 | 850.0 | 6.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 250.0 | 6.00× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 600.0 | 6.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,600.0 | 600.0 | 6.00× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,080.0 | 180.0 | 6.00× faster |
| Output reuse: logical xor | 8 × 3, float64 | 900.0 | 150.0 | 6.00× faster |
| Arguments: unique options | 512 elements | 20,730.0 | 3,430.0 | 6.04× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,030.0 | 170.0 | 6.06× faster |
| searchsorted | 1,024 elements | 9,662.5 | 1,591.0 | 6.07× faster |
| Output reuse: sum | 8 × 3, float64 | 1,170.0 | 190.0 | 6.16× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,710.0 | 440.0 | 6.16× faster |
| Arguments: interp period | 8 elements | 5,790.0 | 940.0 | 6.16× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,850.0 | 300.0 | 6.17× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,700.0 | 600.0 | 6.17× faster |
| unique: return index | 8 elements | 2,715.0 | 440.0 | 6.17× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| random.uniform | 3 elements | 1,085.5 | 174.5 | 6.22× faster |
| diagflat | 32 elements | 2,562.5 | 411.0 | 6.23× faster |
| random.randint | 1,024 elements | 8,123.5 | 1,286.0 | 6.32× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,900.0 | 300.0 | 6.33× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,900.0 | 300.0 | 6.33× faster |
| Output reuse: prod | 8 × 3, float64 | 1,140.0 | 180.0 | 6.33× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,460.0 | 230.0 | 6.35× faster |
| cumsum | 3 elements | 890.0 | 140.0 | 6.36× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| ptp | 3 elements | 1,353.5 | 210.5 | 6.43× faster |
| prod | 3 elements | 889.0 | 137.0 | 6.49× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,820.0 | 280.0 | 6.50× faster |
| Output reuse: logical or | 8 × 3, float64 | 920.0 | 140.0 | 6.57× faster |
| isneginf | 3 elements | 842.5 | 128.0 | 6.58× faster |
| mean | 1,024 elements | 1,812.5 | 274.5 | 6.60× faster |
| hstack | 3 elements | 966.7 | 144.5 | 6.69× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,700.0 | 700.0 | 6.71× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,700.0 | 700.0 | 6.71× faster |
| tile | 1,024 elements | 2,167.5 | 321.0 | 6.75× faster |
| Output reuse: take | 8 × 3, float64 | 1,015.0 | 150.0 | 6.77× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,050.0 | 450.0 | 6.78× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,400.0 | 500.0 | 6.80× faster |
| squared length | 3 elements | 427.9 | 62.6 | 6.84× faster |
| 3D vector squared length | pre-existing rows | 428.2 | 62.5 | 6.85× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,850.0 | 2,290.0 | 6.92× faster |
| outer | 3 elements | 1,214.0 | 175.0 | 6.94× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 13,801.0 | 1,982.0 | 6.96× faster |
| 2D vector squared length | pre-existing rows | 426.7 | 61.1 | 6.98× faster |
| any | 3 elements | 1,163.5 | 166.5 | 6.99× faster |
| zeros like | 3 elements | 686.3 | 98.1 | 7.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,200.0 | 600.0 | 7.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,200.0 | 600.0 | 7.00× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,500.0 | 500.0 | 7.00× faster |
| clip | 3 elements | 1,173.0 | 167.4 | 7.01× faster |
| Arguments: index memoryview | 8 × 3, float64 | 985.0 | 140.0 | 7.04× faster |
| Output reuse: all | 8 × 3, float64 | 1,200.0 | 170.0 | 7.06× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,615.0 | 370.0 | 7.07× faster |
| interp.periodic | 3 elements | 5,641.5 | 798.0 | 7.07× faster |
| diagflat | 3 elements | 2,232.5 | 315.0 | 7.09× faster |
| Output reuse: any | 8 × 3, float64 | 1,210.0 | 170.0 | 7.12× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,920.0 | 410.0 | 7.12× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,570.0 | 360.0 | 7.14× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,220.0 | 170.0 | 7.18× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,010.0 | 140.0 | 7.21× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,200.0 | 300.0 | 7.33× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,150.0 | 1,650.0 | 7.36× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,290.0 | 310.0 | 7.39× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,200.0 | 700.0 | 7.43× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,900.0 | 1,600.0 | 7.44× faster |
| linspace: dtype=float64 | 8 samples | 2,800.0 | 375.0 | 7.47× faster |
| linspace: dtype=int64 | 8 samples | 3,180.0 | 425.0 | 7.48× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,720.0 | 1,700.0 | 7.48× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 200.0 | 7.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,390.0 | 1,640.0 | 7.55× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,300.0 | 700.0 | 7.57× faster |
| indices | 2 × 2 | 1,505.5 | 198.0 | 7.60× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,525.0 | 1,640.0 | 7.64× faster |
| cumprod | 3 elements | 806.8 | 105.2 | 7.67× faster |
| Output reuse: isneginf | 8 × 3, float64 | 850.0 | 110.0 | 7.73× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,185.0 | 150.0 | 7.90× faster |
| amin | 3 elements | 845.2 | 106.9 | 7.91× faster |
| amax | 3 elements | 852.7 | 107.2 | 7.95× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,195.0 | 150.0 | 7.97× faster |
| linspace: dtype=bool | 8 samples | 2,990.0 | 360.0 | 8.31× faster |
| isposinf | 3 elements | 1,068.0 | 128.5 | 8.31× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 300.0 | 8.33× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,500.0 | 300.0 | 8.33× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,500.0 | 300.0 | 8.33× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,710.0 | 205.0 | 8.34× faster |
| Output reuse: take | 512 × 3, float64 | 3,450.0 | 410.0 | 8.41× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,700.0 | 200.0 | 8.50× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,290.0 | 150.0 | 8.60× faster |
| linspace: retstep=True | 8 samples | 2,590.0 | 300.0 | 8.63× faster |
| roll | 1,024 elements | 3,970.5 | 458.5 | 8.66× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 300.0 | 8.67× faster |
| 3D vector squared distance | pre-existing rows | 663.9 | 76.4 | 8.69× faster |
| linspace: endpoint=False | 8 samples | 2,390.0 | 275.0 | 8.69× faster |
| squared distance | 3 elements | 667.4 | 76.6 | 8.71× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,315.0 | 380.0 | 8.72× faster |
| sum | 3 elements | 876.8 | 100.4 | 8.73× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,100.0 | 240.0 | 8.75× faster |
| linspace | 1,024 elements | 3,166.8 | 355.8 | 8.90× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,600.0 | 400.0 | 9.00× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,270.0 | 1,465.0 | 9.06× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,650.0 | 400.0 | 9.12× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,400.0 | 700.0 | 9.14× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,400.0 | 700.0 | 9.14× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,400.0 | 700.0 | 9.14× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,400.0 | 700.0 | 9.14× faster |
| 2D vector squared distance | pre-existing rows | 668.8 | 73.1 | 9.15× faster |
| Output reuse: any | 512 × 3, float64 | 4,320.0 | 470.0 | 9.19× faster |
| distance | 3 elements | 1,084.7 | 117.6 | 9.22× faster |
| 3D vector distance | pre-existing rows | 1,078.3 | 115.8 | 9.31× faster |
| 2D vector distance | pre-existing rows | 1,065.2 | 114.1 | 9.34× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,170.0 | 230.0 | 9.43× faster |
| 3D vector length (norm) | pre-existing rows | 776.9 | 82.2 | 9.45× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,180.0 | 230.0 | 9.48× faster |
| linalg.norm | 3 elements | 781.6 | 82.4 | 9.49× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,050.0 | 110.0 | 9.55× faster |
| nansum | 3 elements, finite/NaN | 2,242.5 | 234.0 | 9.58× faster |
| 2D vector length (norm) | pre-existing rows | 772.1 | 80.5 | 9.59× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,800.1 | 700.0 | 9.71× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,850.0 | 700.0 | 9.79× faster |
| any | 1,024 elements | 1,622.5 | 165.5 | 9.80× faster |
| Output reuse: all | 512 × 3, float64 | 4,610.0 | 470.0 | 9.81× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,900.0 | 700.0 | 9.86× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 700.0 | 9.86× faster |
| determinant | 3 × 3 | 1,374.8 | 139.0 | 9.89× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,000.0 | 200.0 | 10.00× faster |
| mean | 3 elements | 1,564.5 | 155.5 | 10.06× faster |
| all | 3 elements | 1,069.3 | 105.6 | 10.13× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,830.0 | 180.0 | 10.17× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,730.0 | 170.0 | 10.18× faster |
| random.randint | 3 elements | 2,383.0 | 233.0 | 10.23× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 13,345.0 | 1,290.0 | 10.34× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 200.0 | 10.50× faster |
| linalg.det | 3 × 3 | 1,438.3 | 136.6 | 10.53× faster |
| Output reuse: mean | 8 × 3, float64 | 2,205.0 | 200.0 | 11.03× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,915.0 | 690.0 | 11.47× faster |
| tile | 3 elements | 1,673.5 | 144.0 | 11.62× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,540.0 | 130.0 | 11.85× faster |
| unique: return counts | 8 elements | 4,775.0 | 400.0 | 11.94× faster |
| Output reuse: var | 8 × 3, float64 | 5,210.0 | 420.0 | 12.40× faster |
| mean method: out | 512 × 4 × 3, float64 | 26,670.0 | 2,130.0 | 12.52× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 26,675.0 | 2,115.0 | 12.61× faster |
| linspace: array endpoints, axis=1 | 512 samples | 11,810.0 | 930.0 | 12.70× faster |
| argwhere | 3 elements | 1,347.3 | 105.9 | 12.72× faster |
| roll | 3 elements | 3,541.0 | 278.0 | 12.74× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,400.0 | 500.0 | 12.80× faster |
| Output reuse: std | 8 × 3, float64 | 5,510.0 | 430.0 | 12.81× faster |
| nanmax | 3 elements, finite/NaN | 1,665.5 | 129.5 | 12.86× faster |
| normalize | 3 elements | 1,212.2 | 93.5 | 12.96× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,500.0 | 500.0 | 13.00× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,500.0 | 500.0 | 13.00× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,050.0 | 2,080.0 | 13.00× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,095.0 | 2,080.0 | 13.03× faster |
| 3D vector normalization | pre-existing rows | 1,233.4 | 93.6 | 13.18× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,600.0 | 500.0 | 13.20× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,600.0 | 500.0 | 13.20× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,270.0 | 550.0 | 13.22× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,650.0 | 200.0 | 13.25× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,175.0 | 610.0 | 13.40× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,400.0 | 400.0 | 13.50× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 200.0 | 13.50× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,890.0 | 140.0 | 13.50× faster |
| 2D vector normalization | pre-existing rows | 1,235.6 | 91.1 | 13.56× faster |
| linspace | 3 elements | 2,429.9 | 178.4 | 13.62× faster |
| nanmin | 3 elements, finite/NaN | 1,646.0 | 120.5 | 13.66× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,000.0 | 500.0 | 14.00× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,000.0 | 500.0 | 14.00× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,650.0 | 400.0 | 14.12× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,150.0 | 500.0 | 14.30× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,800.0 | 400.0 | 14.50× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,900.0 | 400.0 | 14.75× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,900.0 | 400.0 | 14.75× faster |
| Array protocol: contains | 3 int64 elements | 883.4 | 59.6 | 14.82× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,585.0 | 1,990.0 | 14.87× faster |
| Arguments: unique equal nan | 8 elements | 4,635.0 | 310.0 | 14.95× faster |
| random.seed | seed value | 1,425.5 | 94.5 | 15.08× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,280.0 | 480.0 | 15.17× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,150.0 | 400.0 | 15.37× faster |
| sum method: out | 512 × 4 × 3, float64 | 24,880.0 | 1,605.0 | 15.50× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,270.0 | 1,940.0 | 15.60× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,500.0 | 160.0 | 15.62× faster |
| Arguments: unique options | 8 elements | 8,300.0 | 530.0 | 15.66× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,085.0 | 1,600.0 | 15.68× faster |
| sum function: out | 512 × 4 × 3, float64 | 25,500.0 | 1,570.0 | 16.24× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,550.0 | 400.0 | 16.38× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 25,720.0 | 1,570.0 | 16.38× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,245.0 | 2,000.0 | 16.62× faster |
| Arguments: var correction | 8 × 3, float64 | 5,280.0 | 310.0 | 17.03× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,495.0 | 320.0 | 17.17× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 33,745.0 | 1,950.0 | 17.31× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,680.0 | 320.0 | 17.75× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,240.0 | 290.0 | 18.07× faster |
| Arguments: std correction | 8 × 3, float64 | 5,585.0 | 300.0 | 18.62× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,750.0 | 300.0 | 19.17× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,585.0 | 290.0 | 19.26× faster |
| unique | 3 elements | 4,100.0 | 196.6 | 20.85× faster |
| Output reuse: ptp | 512 × 3, float64 | 18,000.0 | 830.0 | 21.69× faster |
| std | 3 elements | 4,898.5 | 214.0 | 22.89× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 17,265.0 | 670.0 | 25.77× faster |
| unique | 1,024 elements | 12,301.0 | 440.1 | 27.95× faster |
| isclose | 3 elements | 8,283.5 | 270.0 | 30.68× faster |
| unique: axis=0, return index | 8 × 2 | 13,905.0 | 410.0 | 33.91× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 19,450.0 | 560.0 | 34.73× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 186,330.0 | 5,255.0 | 35.46× faster |
| unique: axis=0, return counts | 512 × 2 | 135,890.0 | 3,815.0 | 35.62× faster |
| unique: axis=0, return counts | 8 × 2 | 15,975.0 | 410.0 | 38.96× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 152,940.0 | 3,800.0 | 40.25× faster |
| unique: axis=0, return index | 512 × 2 | 144,990.0 | 3,510.0 | 41.31× faster |
| allclose | 3 elements | 9,234.0 | 183.5 | 50.32× faster |
| 3D vector cross product | pre-existing rows | 9,757.0 | 98.9 | 98.66× faster |
| cross | 3 elements | 9,745.0 | 98.7 | 98.73× faster |
| Array protocol: repr | 3 int64 elements | 11,197.5 | 87.8 | 127.53× faster |
| coplanar | 4 points | 12,371.0 | 66.5 | 186.03× faster |
| coplanar | 1,024 points | 753,547.5 | 988.0 | 762.70× faster |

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

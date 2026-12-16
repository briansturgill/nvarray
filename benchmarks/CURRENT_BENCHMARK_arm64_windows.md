# nvarray full benchmark (arm64, windows)

**2026-12-16 04:05 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1988/1997**
Median nvarray vs NumPy: **2.79× faster** · Average nvarray vs NumPy: **4.51× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| asarray **NumPy wins** | 3 elements | 76.5 | 81.5 | 1.07× slower |
| asarray **NumPy wins** | 1,024 elements | 76.5 | 81.5 | 1.07× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 76.5 | 79.5 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 76.5 | 79.5 | 1.04× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 51.2 | 51.3 | 1.00× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 51.2 | 51.3 | 1.00× slower |
| Arguments: array copy | 8 × 3, float64 | 100.0 | 100.0 | same speed |
| Arguments: array copy | 512 × 3, float64 | 100.0 | 100.0 | same speed |
| Arguments: asarray copy | 512 × 3, float64 | 100.0 | 100.0 | same speed |
| Array protocol: reversed | 3 int64 elements | 206.6 | 201.3 | 1.03× faster |
| Array method: tobytes | 1,024 elements | 198.2 | 191.4 | 1.04× faster |
| Array method: tobytes | 3 elements | 81.3 | 77.1 | 1.05× faster |
| Array method: tolist | 3 elements | 100.6 | 94.6 | 1.06× faster |
| Arguments: asarray copy | 8 × 3, float64 | 100.0 | 90.0 | 1.11× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 55,327.5 | 49,096.5 | 1.13× faster |
| Array method: reshape | 1,024 elements | 137.5 | 120.3 | 1.14× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 50,253.0 | 43,574.0 | 1.15× faster |
| Array method: tolist | 1,024 elements | 11,694.0 | 10,020.3 | 1.17× faster |
| Output reuse: isfinite | 512 × 3, float64 | 420.0 | 350.0 | 1.20× faster |
| Array method: transpose | 1,024 elements | 176.0 | 144.5 | 1.22× faster |
| Arguments: astype copy | 8 × 3, float64 | 110.0 | 90.0 | 1.22× faster |
| Output reuse: isnan | 512 × 3, float64 | 430.0 | 350.0 | 1.23× faster |
| Output reuse: isinf | 512 × 3, float64 | 430.0 | 350.0 | 1.23× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,442.2 | 1,172.9 | 1.23× faster |
| Array method: transpose | 3 elements | 179.0 | 145.5 | 1.23× faster |
| Array method: tolist.rows | 3 × 3 float64 | 156.0 | 126.0 | 1.24× faster |
| Array method: reshape | 3 elements | 137.4 | 109.3 | 1.26× faster |
| Array method: ravel | 1,024 elements | 97.9 | 76.4 | 1.28× faster |
| Array method: ravel | 3 elements | 98.1 | 76.2 | 1.29× faster |
| add | 3 elements | 248.9 | 188.9 | 1.32× faster |
| float64 | scalar 3 | 104.5 | 79.0 | 1.32× faster |
| Output reuse: sqrt | 512 × 3, float64 | 770.0 | 580.0 | 1.33× faster |
| float64 | scalar 1,024 | 104.5 | 78.5 | 1.33× faster |
| Arguments: astype copy | 512 × 3, float64 | 120.0 | 90.0 | 1.33× faster |
| integer divmod | 1,024 elements, int64 | 1,915.8 | 1,432.6 | 1.34× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,347.7 | 1,005.0 | 1.34× faster |
| operator.divmod | 1,024 elements | 1,951.2 | 1,448.9 | 1.35× faster |
| power | 3 elements | 271.4 | 201.3 | 1.35× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 51,205.0 | 37,827.5 | 1.35× faster |
| pow | 3 elements | 271.8 | 200.2 | 1.36× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 112.5 | 82.5 | 1.36× faster |
| subtract | 3 elements | 248.6 | 182.3 | 1.36× faster |
| true divide | 1,024 elements | 489.4 | 357.7 | 1.37× faster |
| divide | 1,024 elements | 488.2 | 356.8 | 1.37× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,770.0 | 4,160.0 | 1.39× faster |
| multiply | 3 elements | 249.5 | 179.3 | 1.39× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,805.0 | 4,160.0 | 1.40× faster |
| integer floor divide | 1,024 elements, int64 | 1,400.6 | 999.3 | 1.40× faster |
| iterable | 1,024 elements | 110.0 | 78.0 | 1.41× faster |
| integer minimum | 1,024 elements, int64 | 513.2 | 363.5 | 1.41× faster |
| Arguments: bincount weights | 512 elements | 1,060.0 | 750.0 | 1.41× faster |
| zeros | 1,024 elements | 229.9 | 162.4 | 1.42× faster |
| iterable | 3 elements | 110.5 | 78.0 | 1.42× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,657.3 | 1,169.3 | 1.42× faster |
| isinf | 1,024 elements | 430.0 | 303.0 | 1.42× faster |
| integer maximum | 1,024 elements, int64 | 516.2 | 363.5 | 1.42× faster |
| Output reuse: degrees | 8 × 3, float64 | 270.0 | 190.0 | 1.42× faster |
| isnan | 1,024 elements | 435.5 | 304.5 | 1.43× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 46,734.0 | 32,605.0 | 1.43× faster |
| operator.floordiv | 1,024 elements | 1,412.4 | 984.4 | 1.43× faster |
| nvarray | 1,024 elements | 229.8 | 159.7 | 1.44× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,500.0 | 1.44× faster |
| maximum | 1,024 elements | 490.0 | 338.1 | 1.45× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,600.0 | 1,100.0 | 1.45× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,600.0 | 1,100.0 | 1.45× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,050.0 | 1,400.0 | 1.46× faster |
| remainder | 3 elements | 272.8 | 186.2 | 1.47× faster |
| minimum | 1,024 elements | 498.7 | 337.9 | 1.48× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 2,500.0 | 1.48× faster |
| integer not equal | 1,024 elements, int64 | 461.4 | 311.7 | 1.48× faster |
| mod | 3 elements | 275.2 | 185.2 | 1.49× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 800.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 300.0 | 200.0 | 1.50× faster |
| Arguments: empty like shape | 8 × 3, float64 | 270.0 | 180.0 | 1.50× faster |
| Output reuse: trunc | 512 × 3, float64 | 450.0 | 300.0 | 1.50× faster |
| fmin.different | 1,024 elements | 495.0 | 330.0 | 1.50× faster |
| fmax | 1,024 elements | 526.0 | 349.5 | 1.51× faster |
| zeros | 3 elements | 119.7 | 79.5 | 1.51× faster |
| fmin | 1,024 elements | 525.0 | 347.0 | 1.51× faster |
| nvarray | 3 elements | 119.6 | 79.0 | 1.51× faster |
| Output reuse: rint | 512 × 3, float64 | 440.0 | 290.0 | 1.52× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,198.8 | 1,448.7 | 1.52× faster |
| Output reuse: exp | 8 × 3, float64 | 290.0 | 190.0 | 1.53× faster |
| empty | 3 elements | 119.8 | 78.3 | 1.53× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 1,500.0 | 1.53× faster |
| interp.periodic | 1,024 elements | 25,297.5 | 16,417.0 | 1.54× faster |
| Output reuse: divmod | 8 × 3, float64 | 900.0 | 580.0 | 1.55× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 450.0 | 290.0 | 1.55× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 980.0 | 630.0 | 1.56× faster |
| 3D vector addition | pre-existing rows | 261.3 | 167.6 | 1.56× faster |
| square | 3 elements | 247.5 | 158.5 | 1.56× faster |
| Output reuse: square | 8 × 3, float64 | 250.0 | 160.0 | 1.56× faster |
| divide | 3 elements | 242.7 | 155.2 | 1.56× faster |
| true divide | 3 elements | 242.4 | 155.0 | 1.56× faster |
| integer greater | 1,024 elements, int64 | 432.9 | 276.3 | 1.57× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,100.0 | 700.0 | 1.57× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 440.0 | 280.0 | 1.57× faster |
| sqrt | 1,024 elements | 612.4 | 389.6 | 1.57× faster |
| integer greater equal | 1,024 elements, int64 | 436.1 | 277.1 | 1.57× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,220.0 | 1,410.0 | 1.57× faster |
| 2D vector addition | pre-existing rows | 261.1 | 165.5 | 1.58× faster |
| pow | 1,024 elements | 6,831.0 | 4,326.8 | 1.58× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,780.0 | 2,390.0 | 1.58× faster |
| frombuffer.writable | 1,024 elements | 163.0 | 103.0 | 1.58× faster |
| integer less equal | 1,024 elements, int64 | 436.0 | 275.4 | 1.58× faster |
| negative | 1,024 elements | 411.2 | 259.4 | 1.59× faster |
| integer equal | 1,024 elements, int64 | 436.9 | 275.6 | 1.59× faster |
| abs | 1,024 elements | 409.9 | 258.3 | 1.59× faster |
| 3D vector component-wise multiplication | pre-existing rows | 260.6 | 164.2 | 1.59× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,700.0 | 8,000.0 | 1.59× faster |
| Output reuse: radians | 8 × 3, float64 | 270.0 | 170.0 | 1.59× faster |
| frombuffer.writable | 3 elements | 163.0 | 102.5 | 1.59× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,900.0 | 8,100.0 | 1.59× faster |
| power | 1,024 elements | 6,836.1 | 4,290.3 | 1.59× faster |
| 3D vector subtraction | pre-existing rows | 264.1 | 165.4 | 1.60× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,655.0 | 9,780.0 | 1.60× faster |
| trunc | 3 elements | 257.0 | 160.5 | 1.60× faster |
| integer operator.not equal | 1,024 elements, int64 | 476.9 | 297.6 | 1.60× faster |
| integer less | 1,024 elements, int64 | 441.0 | 274.9 | 1.60× faster |
| absolute | 1,024 elements | 414.4 | 258.2 | 1.60× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 450.0 | 280.0 | 1.61× faster |
| 2D vector component-wise multiplication | pre-existing rows | 260.8 | 161.8 | 1.61× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,300.0 | 1.62× faster |
| around.decimals | 1,024 elements | 2,138.5 | 1,323.5 | 1.62× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 665.0 | 410.0 | 1.62× faster |
| 2D vector subtraction | pre-existing rows | 264.6 | 163.1 | 1.62× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,775.0 | 9,720.0 | 1.62× faster |
| round.decimals | 1,024 elements | 2,128.0 | 1,310.0 | 1.62× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 650.0 | 400.0 | 1.62× faster |
| frombuffer | 1,024 elements | 165.0 | 101.5 | 1.63× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,700.0 | 7,800.0 | 1.63× faster |
| Output reuse: square | 512 × 3, float64 | 440.0 | 270.0 | 1.63× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,822.6 | 2,341.1 | 1.63× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 670.0 | 410.0 | 1.63× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,890.0 | 9,700.0 | 1.64× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,800.0 | 7,800.0 | 1.64× faster |
| fabs | 3 elements | 248.0 | 151.0 | 1.64× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 13,000.0 | 7,900.0 | 1.65× faster |
| sin out | 8 elements | 280.0 | 170.0 | 1.65× faster |
| frombuffer | 3 elements | 167.0 | 101.0 | 1.65× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,290.0 | 780.0 | 1.65× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 13,300.0 | 8,000.0 | 1.66× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| Output reuse: trunc | 8 × 3, float64 | 250.0 | 150.0 | 1.67× faster |
| Output reuse: signbit | 512 × 3, float64 | 400.0 | 240.0 | 1.67× faster |
| Output reuse: round | 512 × 3, float64 | 850.0 | 510.0 | 1.67× faster |
| ndim | 3 elements | 155.0 | 93.0 | 1.67× faster |
| logical not | 1,024 elements | 663.6 | 397.9 | 1.67× faster |
| empty | 1,024 elements | 141.3 | 84.7 | 1.67× faster |
| trunc | 1,024 elements | 440.0 | 263.5 | 1.67× faster |
| floor divide | 3 elements | 273.9 | 163.9 | 1.67× faster |
| ndim | 1,024 elements | 155.5 | 93.0 | 1.67× faster |
| Arguments: fromiter count | 8 Python integers | 485.0 | 290.0 | 1.67× faster |
| integer add | 3 elements, int64 | 247.5 | 147.9 | 1.67× faster |
| var | 3 elements | 4,579.5 | 2,726.5 | 1.68× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,250.0 | 1.68× faster |
| Array protocol: unpickle | 3 int64 elements | 1,915.5 | 1,135.8 | 1.69× faster |
| where(condition): 1d | 8 elements | 270.0 | 160.0 | 1.69× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,700.0 | 1,600.0 | 1.69× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,300.0 | 1.69× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,300.0 | 1.69× faster |
| fromiter | 3 elements | 379.0 | 223.5 | 1.70× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,550.0 | 1,500.0 | 1.70× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 850.0 | 500.0 | 1.70× faster |
| sqrt out | 512 elements | 460.0 | 270.0 | 1.70× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,900.0 | 1,700.0 | 1.71× faster |
| Arguments: empty like shape | 512 × 3, float64 | 290.0 | 170.0 | 1.71× faster |
| Output reuse: minimum | 512 × 3, float64 | 905.0 | 530.0 | 1.71× faster |
| Arguments: transpose axes | 8 × 3, float64 | 360.0 | 210.0 | 1.71× faster |
| Arguments: transpose axes | 512 × 3, float64 | 360.0 | 210.0 | 1.71× faster |
| Output reuse: maximum | 512 × 3, float64 | 910.0 | 530.0 | 1.72× faster |
| var | 1,024 elements | 5,516.0 | 3,212.5 | 1.72× faster |
| Output reuse: clip | 512 × 3, float64 | 2,250.0 | 1,310.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 1,800.0 | 1.72× faster |
| integer operator.less equal | 1,024 elements, int64 | 450.9 | 261.2 | 1.73× faster |
| integer operator.equal | 1,024 elements, int64 | 449.6 | 260.2 | 1.73× faster |
| Output reuse: expm1 | 8 × 3, float64 | 320.0 | 185.0 | 1.73× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,525.0 | 880.0 | 1.73× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,500.0 | 1.73× faster |
| copysign | 3 elements | 276.5 | 159.5 | 1.73× faster |
| integer operator.greater equal | 1,024 elements, int64 | 454.2 | 261.9 | 1.73× faster |
| ones | 1,024 elements | 712.3 | 410.2 | 1.74× faster |
| Output reuse: arctan | 8 × 3, float64 | 330.0 | 190.0 | 1.74× faster |
| integer operator.greater | 1,024 elements, int64 | 454.6 | 261.1 | 1.74× faster |
| left shift | 3 elements | 246.9 | 141.7 | 1.74× faster |
| array | 3 elements | 220.2 | 126.2 | 1.74× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,150.0 | 1,800.0 | 1.75× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 700.0 | 400.0 | 1.75× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 700.0 | 400.0 | 1.75× faster |
| integer operator.less | 1,024 elements, int64 | 458.5 | 261.3 | 1.75× faster |
| Output reuse: divide | 512 × 3, float64 | 685.0 | 390.0 | 1.76× faster |
| Output reuse: ceil | 512 × 3, float64 | 440.0 | 250.0 | 1.76× faster |
| Output reuse: log | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| radians | 3 elements | 227.8 | 128.9 | 1.77× faster |
| Output reuse: amax | 512 × 3, float64 | 9,300.0 | 5,260.0 | 1.77× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,550.0 | 5,400.0 | 1.77× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,200.0 | 5,200.0 | 1.77× faster |
| right shift | 3 elements | 246.9 | 139.5 | 1.77× faster |
| empty like | 3 elements | 204.5 | 115.5 | 1.77× faster |
| atleast 1d | 1,024 elements | 227.5 | 128.0 | 1.78× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 1,800.0 | 1.78× faster |
| Output reuse: tan | 512 × 3, float64 | 4,560.0 | 2,560.0 | 1.78× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,400.0 | 1.79× faster |
| integer floor divide | 3 elements, int64 | 247.6 | 138.6 | 1.79× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,400.0 | 7,500.0 | 1.79× faster |
| Output reuse: arcsin | 8 × 3, float64 | 340.0 | 190.0 | 1.79× faster |
| where(condition): 2d | 8 × 2 | 430.0 | 240.0 | 1.79× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 500.0 | 1.80× faster |
| Output reuse: sinh | 8 × 3, float64 | 360.0 | 200.0 | 1.80× faster |
| Output reuse: floor | 512 × 3, float64 | 450.0 | 250.0 | 1.80× faster |
| arctan | 3 elements | 261.0 | 145.0 | 1.80× faster |
| add | 1,024 elements | 476.8 | 264.8 | 1.80× faster |
| integer subtract | 3 elements, int64 | 249.5 | 138.5 | 1.80× faster |
| atleast 1d | 3 elements | 229.0 | 127.0 | 1.80× faster |
| rad2deg | 3 elements | 225.9 | 125.2 | 1.80× faster |
| fmin.different | 3 elements | 256.5 | 142.0 | 1.81× faster |
| fmax | 3 elements | 292.0 | 161.5 | 1.81× faster |
| floor divide | 1,024 elements | 7,498.1 | 4,145.5 | 1.81× faster |
| size | 3 elements | 181.0 | 100.0 | 1.81× faster |
| size | 1,024 elements | 181.0 | 100.0 | 1.81× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 12,950.0 | 7,150.0 | 1.81× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,600.0 | 7,500.0 | 1.81× faster |
| fmin | 3 elements | 291.5 | 160.5 | 1.82× faster |
| deg2rad | 3 elements | 227.6 | 125.3 | 1.82× faster |
| expm1 | 3 elements | 255.0 | 140.0 | 1.82× faster |
| Array method: prod | 1,024 elements | 1,695.0 | 930.5 | 1.82× faster |
| integer subtract | 1,024 elements, int64 | 471.3 | 258.7 | 1.82× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,300.0 | 7,300.0 | 1.82× faster |
| integer multiply | 3 elements, int64 | 251.4 | 137.9 | 1.82× faster |
| Array method: flatten | 3 elements | 169.0 | 92.7 | 1.82× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 1,700.0 | 1.82× faster |
| Output reuse: log2 | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,370.0 | 750.0 | 1.83× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 750.0 | 410.0 | 1.83× faster |
| degrees | 3 elements | 228.9 | 124.9 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,100.0 | 600.0 | 1.83× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,100.0 | 600.0 | 1.83× faster |
| Arguments: searchsorted right | 512 elements | 660.0 | 360.0 | 1.83× faster |
| full | 1,024 elements | 657.5 | 358.0 | 1.84× faster |
| arcsinh | 3 elements | 272.0 | 148.0 | 1.84× faster |
| Output reuse: greater equal | 512 × 3, float64 | 775.0 | 420.0 | 1.85× faster |
| isfinite | 1,024 elements | 425.0 | 229.0 | 1.86× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,000.0 | 7,000.0 | 1.86× faster |
| Output reuse: less equal | 512 × 3, float64 | 780.0 | 420.0 | 1.86× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,400.0 | 7,200.0 | 1.86× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,850.0 | 6,900.0 | 1.86× faster |
| rint | 3 elements | 248.0 | 133.0 | 1.86× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,975.0 | 8,560.0 | 1.87× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 560.0 | 300.0 | 1.87× faster |
| sinh | 3 elements | 266.0 | 142.5 | 1.87× faster |
| bitwise or | 1,024 elements | 469.8 | 251.4 | 1.87× faster |
| subtract | 1,024 elements | 481.8 | 257.8 | 1.87× faster |
| arcsin | 3 elements | 263.0 | 140.5 | 1.87× faster |
| Output reuse: amin | 512 × 3, float64 | 9,285.0 | 4,960.0 | 1.87× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,500.0 | 7,200.0 | 1.88× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 1,200.0 | 1.88× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,000.0 | 1,600.0 | 1.88× faster |
| Output reuse: abs | 512 × 3, float64 | 450.0 | 240.0 | 1.88× faster |
| Output reuse: negative | 512 × 3, float64 | 450.0 | 240.0 | 1.88× faster |
| bitwise and | 1,024 elements | 469.7 | 250.5 | 1.88× faster |
| square | 1,024 elements | 446.5 | 238.0 | 1.88× faster |
| integer pow | 3 elements, int64 | 247.3 | 131.7 | 1.88× faster |
| unique: return counts | 512 elements | 7,225.0 | 3,845.0 | 1.88× faster |
| bitwise xor | 1,024 elements | 472.2 | 250.9 | 1.88× faster |
| multiply | 1,024 elements | 485.5 | 257.8 | 1.88× faster |
| integer power | 3 elements, int64 | 247.0 | 131.0 | 1.89× faster |
| copysign | 1,024 elements | 721.5 | 381.5 | 1.89× faster |
| flip | 1,024 elements | 350.0 | 185.0 | 1.89× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,650.0 | 1,400.0 | 1.89× faster |
| integer remainder | 3 elements, int64 | 251.4 | 132.8 | 1.89× faster |
| Output reuse: log1p | 8 × 3, float64 | 360.0 | 190.0 | 1.89× faster |
| integer mod | 3 elements, int64 | 251.5 | 132.5 | 1.90× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,510.0 | 795.0 | 1.90× faster |
| 3D vector component-wise division | pre-existing rows | 260.3 | 137.0 | 1.90× faster |
| Output reuse: equal | 512 × 3, float64 | 780.0 | 410.0 | 1.90× faster |
| Output reuse: not equal | 512 × 3, float64 | 780.0 | 410.0 | 1.90× faster |
| Output reuse: greater | 512 × 3, float64 | 780.0 | 410.0 | 1.90× faster |
| Arguments: sort descending | 512 × 3, float64 | 8,325.0 | 4,370.0 | 1.91× faster |
| integer equal | 3 elements, int64 | 247.3 | 129.8 | 1.91× faster |
| logical xor | 3 elements | 250.8 | 131.6 | 1.91× faster |
| nanmax | 1,024 elements, finite/NaN | 1,767.5 | 926.5 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| bincount | 3 elements | 264.5 | 138.5 | 1.91× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 900.0 | 470.0 | 1.91× faster |
| exp | 3 elements | 250.0 | 130.5 | 1.92× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,150.0 | 600.0 | 1.92× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| integer not equal | 3 elements, int64 | 249.2 | 130.0 | 1.92× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| integer greater | 3 elements, int64 | 250.6 | 130.1 | 1.93× faster |
| Output reuse: less | 512 × 3, float64 | 790.0 | 410.0 | 1.93× faster |
| Output reuse: power | 512 × 3, float64 | 10,120.0 | 5,250.0 | 1.93× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| Array method: astype | 3 elements | 202.5 | 105.0 | 1.93× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,930.0 | 1,000.0 | 1.93× faster |
| not equal | 1,024 elements | 599.4 | 310.4 | 1.93× faster |
| bitwise or | 3 elements | 249.8 | 129.3 | 1.93× faster |
| flip | 3 elements | 357.5 | 185.0 | 1.93× faster |
| integer greater equal | 3 elements, int64 | 251.2 | 129.9 | 1.93× faster |
| bitwise and | 3 elements | 248.5 | 128.5 | 1.93× faster |
| signbit | 1,024 elements | 403.5 | 208.5 | 1.94× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| integer less equal | 3 elements, int64 | 250.7 | 129.3 | 1.94× faster |
| isscalar | 1,024 elements | 436.5 | 225.0 | 1.94× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 330.0 | 170.0 | 1.94× faster |
| bitwise xor | 3 elements | 249.3 | 128.4 | 1.94× faster |
| 2D vector component-wise division | pre-existing rows | 260.8 | 134.3 | 1.94× faster |
| log1p | 3 elements | 268.0 | 138.0 | 1.94× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,800.0 | 1.94× faster |
| log | 3 elements | 248.0 | 127.5 | 1.95× faster |
| integer less | 3 elements, int64 | 252.1 | 129.4 | 1.95× faster |
| not equal | 3 elements | 258.7 | 132.4 | 1.95× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,150.0 | 1,100.0 | 1.95× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,150.0 | 1,100.0 | 1.95× faster |
| Output reuse: invert | 512 × 3, int64 | 450.0 | 230.0 | 1.96× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,350.0 | 1,200.0 | 1.96× faster |
| log10 | 3 elements | 261.5 | 133.5 | 1.96× faster |
| sqrt out | 8 elements | 245.0 | 125.0 | 1.96× faster |
| less equal | 3 elements | 255.6 | 130.4 | 1.96× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,500.0 | 2,800.0 | 1.96× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,500.0 | 2,800.0 | 1.96× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,500.0 | 2,800.0 | 1.96× faster |
| equal | 3 elements | 255.9 | 130.2 | 1.97× faster |
| logical or | 3 elements | 257.3 | 130.9 | 1.97× faster |
| log2 | 3 elements | 257.5 | 131.0 | 1.97× faster |
| arctan2 | 3 elements | 268.0 | 136.3 | 1.97× faster |
| Array method: copy | 3 elements | 182.2 | 92.6 | 1.97× faster |
| Output reuse: floor divide | 8 × 3, float64 | 610.0 | 310.0 | 1.97× faster |
| logical and | 1,024 elements | 1,008.2 | 511.2 | 1.97× faster |
| nanmin | 1,024 elements, finite/NaN | 1,828.5 | 927.0 | 1.97× faster |
| less | 3 elements | 257.4 | 130.2 | 1.98× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,000.0 | 5,050.0 | 1.98× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,300.0 | 5,200.0 | 1.98× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,600.0 | 5,350.0 | 1.98× faster |
| right shift | 1,024 elements | 517.3 | 260.4 | 1.99× faster |
| divmod | 1,024 elements | 7,948.8 | 3,989.3 | 1.99× faster |
| isscalar | 3 elements | 444.5 | 223.0 | 1.99× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 479.8 | 240.7 | 1.99× faster |
| integer operator.subtract | 1,024 elements, int64 | 484.4 | 242.9 | 1.99× faster |
| greater | 3 elements | 260.2 | 130.4 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 600.0 | 300.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,600.0 | 2,800.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,600.0 | 4,800.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 300.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 300.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,250.0 | 2.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,250.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,250.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 350.0 | 2.00× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 8,400.0 | 4,200.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,100.0 | 550.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 300.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 500.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 400.0 | 200.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 300.0 | 150.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 300.0 | 150.0 | 2.00× faster |
| Output reuse: log10 | 8 × 3, float64 | 360.0 | 180.0 | 2.00× faster |
| Output reuse: logical not | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: copysign | 512 × 3, float64 | 960.0 | 480.0 | 2.00× faster |
| greater equal | 3 elements | 261.4 | 130.2 | 2.01× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,650.0 | 5,300.0 | 2.01× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,050.0 | 5,000.0 | 2.01× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,580.0 | 1,780.0 | 2.01× faster |
| operator.xor | 1,024 elements | 484.0 | 240.6 | 2.01× faster |
| integer power | 1,024 elements, int64 | 1,294.3 | 643.4 | 2.01× faster |
| integer pow | 1,024 elements, int64 | 1,296.5 | 643.5 | 2.01× faster |
| rint | 1,024 elements | 437.0 | 216.0 | 2.02× faster |
| operator.divmod | 3 elements | 559.3 | 276.1 | 2.03× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,450.0 | 1,700.0 | 2.03× faster |
| signbit | 3 elements | 260.0 | 128.0 | 2.03× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,100.0 | 3,000.0 | 2.03× faster |
| isinf | 3 elements | 258.5 | 127.0 | 2.04× faster |
| Output reuse: concatenate | 8 × 3, float64 | 550.0 | 270.0 | 2.04× faster |
| Output reuse: fmax | 512 × 3, float64 | 805.0 | 395.0 | 2.04× faster |
| integer operator.add | 3 elements, int64 | 259.7 | 127.4 | 2.04× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,200.0 | 5,000.0 | 2.04× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,600.0 | 4,700.0 | 2.04× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 491.8 | 240.7 | 2.04× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11,300.0 | 5,500.0 | 2.05× faster |
| Arguments: bincount weights | 8 elements | 370.0 | 180.0 | 2.06× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,500.0 | 1,700.0 | 2.06× faster |
| Array protocol: pickle | 3 int64 elements | 3,116.4 | 1,512.0 | 2.06× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 330.0 | 160.0 | 2.06× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 1,500.0 | 2.07× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,230.0 | 595.0 | 2.07× faster |
| integer multiply | 1,024 elements, int64 | 776.9 | 375.2 | 2.07× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,900.0 | 1,400.0 | 2.07× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,130.0 | 3,920.0 | 2.07× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 8,300.0 | 4,000.0 | 2.08× faster |
| diagonal | 1 × 3 | 475.5 | 229.0 | 2.08× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 810.0 | 390.0 | 2.08× faster |
| Output reuse: fmin | 512 × 3, float64 | 810.0 | 390.0 | 2.08× faster |
| left shift | 1,024 elements | 501.4 | 241.2 | 2.08× faster |
| integer operator.power | 1,024 elements, int64 | 1,306.6 | 628.4 | 2.08× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| Output reuse: abs | 8 × 3, float64 | 250.0 | 120.0 | 2.08× faster |
| Output reuse: negative | 8 × 3, float64 | 250.0 | 120.0 | 2.08× faster |
| Output reuse: sqrt | 8 × 3, float64 | 250.0 | 120.0 | 2.08× faster |
| Output reuse: floor | 8 × 3, float64 | 250.0 | 120.0 | 2.08× faster |
| Output reuse: ceil | 8 × 3, float64 | 250.0 | 120.0 | 2.08× faster |
| Output reuse: rint | 8 × 3, float64 | 250.0 | 120.0 | 2.08× faster |
| Output reuse: invert | 8 × 3, int64 | 250.0 | 120.0 | 2.08× faster |
| Array method: copy | 1,024 elements | 372.1 | 178.6 | 2.08× faster |
| Output reuse: arccos | 512 × 3, float64 | 5,480.0 | 2,630.0 | 2.08× faster |
| operator.left shift | 3 elements | 263.0 | 126.2 | 2.08× faster |
| full like | 1,024 elements | 832.5 | 399.0 | 2.09× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,350.0 | 1,605.0 | 2.09× faster |
| Output reuse: vecdot | 8 × 3, float64 | 585.0 | 280.0 | 2.09× faster |
| linspace: dtype=float64 | 512 samples | 3,260.0 | 1,560.0 | 2.09× faster |
| isnan | 3 elements | 265.5 | 127.0 | 2.09× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| Output reuse: divmod | 512 × 3, float64 | 12,760.0 | 6,095.0 | 2.09× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 6,700.1 | 3,200.0 | 2.09× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,050.0 | 2.10× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 11,550.0 | 5,500.0 | 2.10× faster |
| diagonal | 32 × 32 | 485.5 | 231.0 | 2.10× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 400.0 | 190.0 | 2.11× faster |
| isfinite | 3 elements | 267.5 | 127.0 | 2.11× faster |
| Output reuse: sign | 512 × 3, float64 | 990.0 | 470.0 | 2.11× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,950.0 | 1,400.0 | 2.11× faster |
| shape | 3 elements | 166.5 | 79.0 | 2.11× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,900.0 | 900.0 | 2.11× faster |
| integer divmod | 3 elements, int64 | 559.0 | 264.6 | 2.11× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,000.0 | 1,420.0 | 2.11× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| operator.right shift | 3 elements | 262.6 | 123.9 | 2.12× faster |
| less equal | 1,024 elements | 580.9 | 274.0 | 2.12× faster |
| operator.floordiv | 3 elements | 263.8 | 124.2 | 2.12× faster |
| operator.right shift | 1,024 elements | 537.8 | 253.1 | 2.12× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 800.0 | 2.12× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 850.0 | 400.0 | 2.12× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 850.0 | 400.0 | 2.12× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 850.0 | 400.0 | 2.12× faster |
| around.decimals | 3 elements | 1,501.0 | 705.5 | 2.13× faster |
| Output reuse: tan | 8 × 3, float64 | 330.0 | 155.0 | 2.13× faster |
| less | 1,024 elements | 586.8 | 275.6 | 2.13× faster |
| hypot | 3 elements | 250.4 | 117.5 | 2.13× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 6,500.0 | 3,050.0 | 2.13× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 810.0 | 380.0 | 2.13× faster |
| Output reuse: exp | 512 × 3, float64 | 3,220.0 | 1,510.0 | 2.13× faster |
| repeat | 1,024 elements | 1,732.0 | 812.0 | 2.13× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 238.8 | 111.8 | 2.14× faster |
| equal | 1,024 elements | 585.2 | 273.9 | 2.14× faster |
| Output reuse: floor divide | 512 × 3, float64 | 12,530.0 | 5,860.0 | 2.14× faster |
| Output reuse: power | 8 × 3, float64 | 535.0 | 250.0 | 2.14× faster |
| shape | 1,024 elements | 168.0 | 78.5 | 2.14× faster |
| integer operator.multiply | 3 elements, int64 | 260.7 | 121.8 | 2.14× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,400.0 | 2.14× faster |
| Output reuse: cos | 8 × 3, float64 | 300.0 | 140.0 | 2.14× faster |
| Array method: flatten | 1,024 elements | 385.4 | 179.3 | 2.15× faster |
| greater | 1,024 elements | 590.7 | 274.5 | 2.15× faster |
| greater equal | 1,024 elements | 590.5 | 274.4 | 2.15× faster |
| copy | 3 elements | 311.0 | 144.5 | 2.15× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,300.0 | 2.15× faster |
| logical and | 3 elements | 257.8 | 119.6 | 2.16× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 8,200.0 | 3,800.0 | 2.16× faster |
| tan | 1,024 elements | 3,707.9 | 1,715.0 | 2.16× faster |
| expm1 | 1,024 elements | 2,954.0 | 1,366.0 | 2.16× faster |
| integer operator.subtract | 3 elements, int64 | 264.3 | 122.2 | 2.16× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 650.0 | 300.0 | 2.17× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 650.0 | 300.0 | 2.17× faster |
| copy | 1,024 elements | 503.5 | 232.0 | 2.17× faster |
| integer operator.multiply | 1,024 elements, int64 | 784.3 | 360.4 | 2.18× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,050.0 | 1,400.0 | 2.18× faster |
| ones like | 1,024 elements | 968.5 | 444.5 | 2.18× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 8,500.0 | 3,900.0 | 2.18× faster |
| Arguments: astype dtype | 8 × 3, float64 | 240.0 | 110.0 | 2.18× faster |
| exp | 1,024 elements | 2,290.0 | 1,049.0 | 2.18× faster |
| operator.left shift | 1,024 elements | 514.4 | 234.7 | 2.19× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,930.0 | 880.0 | 2.19× faster |
| result type | 3 elements | 143.3 | 65.2 | 2.20× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,000.0 | 2.20× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 550.0 | 250.0 | 2.20× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 330.0 | 150.0 | 2.20× faster |
| Array method: max | 1,024 elements | 494.9 | 224.6 | 2.20× faster |
| result type | 1,024 elements | 143.5 | 65.1 | 2.20× faster |
| integer add | 1,024 elements, int64 | 468.3 | 212.2 | 2.21× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,650.0 | 1,200.0 | 2.21× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,650.0 | 1,200.0 | 2.21× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,650.0 | 1,200.0 | 2.21× faster |
| where(condition): 1d | 512 elements | 1,150.0 | 520.0 | 2.21× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,360.0 | 1,970.0 | 2.21× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,400.0 | 2.21× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 620.0 | 280.0 | 2.21× faster |
| Array method: min | 1,024 elements | 490.4 | 221.1 | 2.22× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,000.0 | 900.0 | 2.22× faster |
| integer operator.remainder | 3 elements, int64 | 263.2 | 118.4 | 2.22× faster |
| integer operator.power | 3 elements, int64 | 259.9 | 116.9 | 2.22× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 980.0 | 440.0 | 2.23× faster |
| operator.xor | 3 elements | 263.9 | 118.4 | 2.23× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 1,700.0 | 2.24× faster |
| round.decimals | 3 elements | 1,476.0 | 660.0 | 2.24× faster |
| squeeze | 1 × 16 × 64 | 240.5 | 107.5 | 2.24× faster |
| integer operator.bitwise and | 3 elements, int64 | 265.0 | 118.4 | 2.24× faster |
| integer operator.bitwise or | 3 elements, int64 | 265.7 | 118.5 | 2.24× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 899.9 | 400.0 | 2.25× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 400.0 | 2.25× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 900.0 | 400.0 | 2.25× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 360.0 | 160.0 | 2.25× faster |
| Output reuse: sign | 8 × 3, float64 | 270.0 | 120.0 | 2.25× faster |
| arccos | 3 elements | 235.9 | 104.8 | 2.25× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 970.0 | 430.0 | 2.26× faster |
| tan | 3 elements | 234.6 | 103.9 | 2.26× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,180.0 | 2,290.0 | 2.26× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,020.0 | 450.0 | 2.27× faster |
| Output reuse: arccos | 8 × 3, float64 | 340.0 | 150.0 | 2.27× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,100.0 | 2.27× faster |
| Output reuse: isfinite | 8 × 3, float64 | 250.0 | 110.0 | 2.27× faster |
| Output reuse: signbit | 8 × 3, float64 | 250.0 | 110.0 | 2.27× faster |
| logical not | 3 elements | 230.7 | 101.4 | 2.28× faster |
| arctan | 1,024 elements | 3,610.5 | 1,585.0 | 2.28× faster |
| sin | 3 elements | 237.4 | 104.2 | 2.28× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,400.0 | 2,800.0 | 2.29× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 350.0 | 2.29× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 350.0 | 2.29× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 800.0 | 350.0 | 2.29× faster |
| Output reuse: sin | 8 × 3, float64 | 320.0 | 140.0 | 2.29× faster |
| Output reuse: add | 512 × 3, float64 | 640.0 | 280.0 | 2.29× faster |
| bool | scalar 3 | 176.0 | 77.0 | 2.29× faster |
| bitwise invert | 1,024 elements | 414.9 | 181.5 | 2.29× faster |
| Output reuse: cos | 512 × 3, float64 | 4,165.0 | 1,820.0 | 2.29× faster |
| minimum | 3 elements | 255.9 | 111.8 | 2.29× faster |
| integer positive | 1,024 elements, int64 | 420.6 | 183.6 | 2.29× faster |
| Output reuse: multiply | 512 × 3, float64 | 630.0 | 275.0 | 2.29× faster |
| floor | 1,024 elements | 412.2 | 179.9 | 2.29× faster |
| integer operator.equal | 3 elements, int64 | 265.7 | 115.8 | 2.29× faster |
| integer operator.greater equal | 3 elements, int64 | 266.7 | 116.1 | 2.30× faster |
| atleast 2d | 3 elements | 400.0 | 174.0 | 2.30× faster |
| cos | 3 elements | 231.3 | 100.6 | 2.30× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| atleast 2d | 1,024 elements | 398.0 | 173.0 | 2.30× faster |
| linspace: retstep=True | 512 samples | 3,015.0 | 1,310.0 | 2.30× faster |
| maximum | 3 elements | 256.9 | 111.6 | 2.30× faster |
| integer absolute | 1,024 elements, int64 | 425.5 | 184.7 | 2.30× faster |
| invert | 3 elements | 230.3 | 99.9 | 2.31× faster |
| integer operator.not equal | 3 elements, int64 | 267.9 | 116.2 | 2.31× faster |
| ceil | 1,024 elements | 415.0 | 180.0 | 2.31× faster |
| invert | 1,024 elements | 419.5 | 181.9 | 2.31× faster |
| integer negative | 1,024 elements, int64 | 421.9 | 182.9 | 2.31× faster |
| bitwise not | 3 elements | 230.8 | 100.0 | 2.31× faster |
| integer negative | 3 elements, int64 | 232.3 | 100.6 | 2.31× faster |
| integer operator.less equal | 3 elements, int64 | 267.7 | 115.8 | 2.31× faster |
| cos | 1,024 elements | 2,833.1 | 1,225.5 | 2.31× faster |
| integer abs | 1,024 elements, int64 | 427.1 | 184.7 | 2.31× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,550.0 | 2,400.0 | 2.31× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,550.0 | 2,400.0 | 2.31× faster |
| integer operator.greater | 3 elements, int64 | 268.8 | 116.0 | 2.32× faster |
| Arguments: interp period | 512 elements | 10,795.0 | 4,650.0 | 2.32× faster |
| concatenate | 3 elements | 426.0 | 183.5 | 2.32× faster |
| bitwise not | 1,024 elements | 422.4 | 181.8 | 2.32× faster |
| positive | 3 elements | 232.0 | 99.5 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 699.9 | 300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 700.0 | 300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 700.0 | 300.0 | 2.33× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,600.0 | 2,400.0 | 2.33× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,600.0 | 2,400.0 | 2.33× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 700.0 | 300.0 | 2.33× faster |
| Output reuse: fabs | 8 × 3, float64 | 280.0 | 120.0 | 2.33× faster |
| Output reuse: subtract | 512 × 3, float64 | 630.0 | 270.0 | 2.33× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 299.9 | 2.33× faster |
| integer operator.less | 3 elements, int64 | 270.0 | 115.6 | 2.34× faster |
| integer positive | 3 elements, int64 | 233.9 | 100.0 | 2.34× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,030.0 | 440.0 | 2.34× faster |
| bool | scalar 1,024 | 180.5 | 77.0 | 2.34× faster |
| indices | 32 × 32 | 2,317.0 | 987.0 | 2.35× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| in-place floor divide | 1,024 elements | 1,650.0 | 700.0 | 2.36× faster |
| bitwise invert | 3 elements | 235.5 | 99.9 | 2.36× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 4,700.0 | 2.36× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,050.0 | 5,100.0 | 2.36× faster |
| Arguments: tobytes order | 8 × 3, float64 | 260.0 | 110.0 | 2.36× faster |
| Output reuse: positive | 8 × 3, float64 | 260.0 | 110.0 | 2.36× faster |
| Output reuse: isnan | 8 × 3, float64 | 260.0 | 110.0 | 2.36× faster |
| Output reuse: isinf | 8 × 3, float64 | 260.0 | 110.0 | 2.36× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,300.0 | 5,200.0 | 2.37× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,850.0 | 1,200.0 | 2.38× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 950.0 | 400.0 | 2.38× faster |
| integer operator.add | 1,024 elements, int64 | 479.4 | 201.3 | 2.38× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,520.0 | 5,250.0 | 2.38× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,800.0 | 4,100.0 | 2.39× faster |
| count nonzero | 3 elements | 220.0 | 92.0 | 2.39× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,300.0 | 4,300.0 | 2.40× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 11,500.0 | 4,800.0 | 2.40× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 750.0 | 2.40× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 250.0 | 2.40× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,000.0 | 2.40× faster |
| prod | 1,024 elements | 2,155.0 | 897.0 | 2.40× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,150.0 | 6,300.0 | 2.40× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,400.0 | 6,400.0 | 2.41× faster |
| integer operator.negative | 1,024 elements, int64 | 424.6 | 176.3 | 2.41× faster |
| arccos | 1,024 elements | 4,249.9 | 1,764.5 | 2.41× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,650.0 | 1,100.0 | 2.41× faster |
| concatenate | 1,024 elements | 874.5 | 362.5 | 2.41× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,200.0 | 6,300.0 | 2.41× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,700.0 | 6,500.0 | 2.42× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,500.0 | 6,400.0 | 2.42× faster |
| integer absolute | 3 elements, int64 | 238.5 | 98.4 | 2.42× faster |
| sign | 3 elements | 237.2 | 97.8 | 2.43× faster |
| Array method: all | 1,024 elements | 1,138.3 | 468.9 | 2.43× faster |
| integer abs | 3 elements, int64 | 239.2 | 98.5 | 2.43× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 700.0 | 2.43× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,200.0 | 4,200.0 | 2.43× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 850.0 | 350.0 | 2.43× faster |
| Output reuse: sum | 512 × 3, float64 | 4,040.0 | 1,660.0 | 2.43× faster |
| integer operator.positive | 1,024 elements, int64 | 431.3 | 177.1 | 2.44× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,600.0 | 6,400.0 | 2.44× faster |
| Output reuse: add | 8 × 3, float64 | 390.0 | 160.0 | 2.44× faster |
| Output reuse: subtract | 8 × 3, float64 | 390.0 | 160.0 | 2.44× faster |
| Output reuse: multiply | 8 × 3, float64 | 390.0 | 160.0 | 2.44× faster |
| Output reuse: divide | 8 × 3, float64 | 390.0 | 160.0 | 2.44× faster |
| Output reuse: fmin | 8 × 3, float64 | 390.0 | 160.0 | 2.44× faster |
| integer maximum | 3 elements, int64 | 247.5 | 101.5 | 2.44× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,200.0 | 900.0 | 2.44× faster |
| arange | 1,024 elements | 447.9 | 183.2 | 2.44× faster |
| integer minimum | 3 elements, int64 | 248.2 | 101.5 | 2.45× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,250.0 | 4,600.0 | 2.45× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,800.0 | 4,000.0 | 2.45× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,200.0 | 6,200.0 | 2.45× faster |
| linspace: dtype=bool | 512 samples | 3,730.0 | 1,520.0 | 2.45× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,550.0 | 4,700.0 | 2.46× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,400.0 | 2,600.0 | 2.46× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 650.0 | 2.46× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,160.0 | 2,500.0 | 2.46× faster |
| arcsin | 1,024 elements | 4,248.5 | 1,724.0 | 2.46× faster |
| Arguments: index range | 512 × 3, float64 | 17,180.0 | 6,965.0 | 2.47× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,300.0 | 6,200.0 | 2.47× faster |
| isclose | 1,024 elements | 10,586.5 | 4,280.5 | 2.47× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,015.0 | 410.0 | 2.48× faster |
| unravel index | 3 elements | 513.5 | 206.5 | 2.49× faster |
| sqrt | 3 elements | 225.8 | 90.7 | 2.49× faster |
| integer operator.absolute | 1,024 elements, int64 | 445.7 | 178.7 | 2.49× faster |
| reshape | 1,024 elements | 444.5 | 178.0 | 2.50× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 300.0 | 2.50× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 300.0 | 2.50× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 300.0 | 2.50× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 300.0 | 2.50× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 750.0 | 300.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 500.0 | 200.0 | 2.50× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 400.0 | 2.50× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 500.0 | 200.0 | 2.50× faster |
| in-place power | 1,024 elements | 750.0 | 300.0 | 2.50× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 400.0 | 160.0 | 2.50× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 400.0 | 160.0 | 2.50× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,300.0 | 920.0 | 2.50× faster |
| Output reuse: fmax | 8 × 3, float64 | 400.0 | 160.0 | 2.50× faster |
| reshape | 3 elements | 440.0 | 176.0 | 2.50× faster |
| where | 1,024 elements | 1,099.3 | 438.1 | 2.51× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 9,300.0 | 3,700.0 | 2.51× faster |
| absolute | 3 elements | 233.4 | 92.2 | 2.53× faster |
| remainder | 1,024 elements | 7,485.4 | 2,952.4 | 2.54× faster |
| Output reuse: right shift | 512 × 3, int64 | 660.0 | 260.0 | 2.54× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,700.0 | 4,600.0 | 2.54× faster |
| take | 1,024 elements | 2,452.5 | 964.0 | 2.54× faster |
| 3D vector absolute value | pre-existing rows | 234.1 | 92.0 | 2.54× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,200.0 | 4,400.0 | 2.55× faster |
| mod | 1,024 elements | 7,491.4 | 2,936.9 | 2.55× faster |
| integer operator.invert | 1,024 elements, int64 | 434.0 | 170.1 | 2.55× faster |
| abs | 3 elements | 236.1 | 92.4 | 2.56× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 900.0 | 2.56× faster |
| Output reuse: left shift | 512 × 3, int64 | 665.0 | 260.0 | 2.56× faster |
| variable-count repeat | 8 elements, int64, reversed | 900.0 | 350.0 | 2.57× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 700.0 | 2.57× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 900.0 | 350.0 | 2.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 350.0 | 2.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 350.0 | 2.57× faster |
| normalize | 1,024 elements | 1,898.4 | 737.3 | 2.57× faster |
| column stack | 1,024 elements | 2,220.5 | 860.5 | 2.58× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,200.0 | 2.58× faster |
| negative | 3 elements | 234.6 | 90.6 | 2.59× faster |
| 2D vector absolute value | pre-existing rows | 235.7 | 91.0 | 2.59× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,565.0 | 990.0 | 2.59× faster |
| linspace: array endpoints, axis=1 | 512 samples | 11,725.0 | 4,510.0 | 2.60× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,100.0 | 3,500.0 | 2.60× faster |
| linspace: dtype=int64 | 512 samples | 4,060.0 | 1,560.0 | 2.60× faster |
| transpose | 1 × 3 | 281.5 | 108.0 | 2.61× faster |
| logical or | 1,024 elements | 1,007.5 | 386.2 | 2.61× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,400.0 | 1,300.0 | 2.62× faster |
| 3D vector unary plus | pre-existing rows | 243.6 | 92.9 | 2.62× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,150.0 | 1,200.0 | 2.62× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,150.0 | 1,200.0 | 2.62× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,100.0 | 800.0 | 2.62× faster |
| logical xor | 1,024 elements | 912.6 | 346.7 | 2.63× faster |
| Output reuse: sin | 512 × 3, float64 | 4,530.0 | 1,720.0 | 2.63× faster |
| intp | scalar 3 | 198.0 | 75.0 | 2.64× faster |
| ceil | 3 elements | 231.4 | 87.6 | 2.64× faster |
| 2D vector unary plus | pre-existing rows | 245.7 | 92.9 | 2.64× faster |
| Output reuse: round | 8 × 3, float64 | 635.0 | 240.0 | 2.65× faster |
| transpose | 16 × 64 | 286.0 | 108.0 | 2.65× faster |
| Output reuse: remainder | 8 × 3, float64 | 610.0 | 230.0 | 2.65× faster |
| intp | scalar 1,024 | 199.0 | 75.0 | 2.65× faster |
| integer operator.invert | 3 elements, int64 | 243.5 | 91.5 | 2.66× faster |
| int64 | scalar 3 | 198.5 | 74.5 | 2.66× faster |
| variable-count repeat | 8 elements, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| variable-count repeat | 8 elements, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 800.0 | 300.0 | 2.67× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 750.0 | 2.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,400.0 | 2,400.0 | 2.67× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,400.0 | 2,400.0 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 900.0 | 2.67× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 800.0 | 300.0 | 2.67× faster |
| Output reuse: minimum | 8 × 3, float64 | 400.0 | 150.0 | 2.67× faster |
| integer operator.negative | 3 elements, int64 | 244.8 | 91.7 | 2.67× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 14,700.0 | 5,500.0 | 2.67× faster |
| integer operator.positive | 3 elements, int64 | 246.1 | 92.0 | 2.68× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,240.0 | 1,210.0 | 2.68× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 15,000.0 | 5,600.0 | 2.68× faster |
| floor | 3 elements | 231.8 | 86.5 | 2.68× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,150.0 | 800.0 | 2.69× faster |
| arange | 3 elements | 258.4 | 95.8 | 2.70× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 307.5 | 114.0 | 2.70× faster |
| int64 | scalar 1,024 | 201.0 | 74.5 | 2.70× faster |
| frombuffer.offset | 3 elements | 323.0 | 119.5 | 2.70× faster |
| sinh | 1,024 elements | 4,928.0 | 1,822.5 | 2.70× faster |
| Arguments: reshape copy | 512 × 3, float64 | 975.0 | 360.0 | 2.71× faster |
| Output reuse: sinh | 512 × 3, float64 | 7,150.0 | 2,640.0 | 2.71× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| Array method: min | 3 elements | 373.2 | 137.0 | 2.72× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 1,100.0 | 2.73× faster |
| integer divide | 1,024 elements, int64 | 1,692.8 | 619.0 | 2.73× faster |
| nonzero | 3 elements | 394.0 | 143.5 | 2.75× faster |
| squeeze | 1 × 3 | 248.5 | 90.5 | 2.75× faster |
| Array method: prod | 3 elements | 442.5 | 161.0 | 2.75× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 800.0 | 2.75× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,650.0 | 600.0 | 2.75× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 800.0 | 2.75× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,100.0 | 400.0 | 2.75× faster |
| in-place left shift | 3 elements | 550.0 | 200.0 | 2.75× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,300.0 | 4,100.0 | 2.76× faster |
| Array method: max | 3 elements | 385.9 | 139.6 | 2.76× faster |
| frombuffer.offset | 1,024 elements | 333.5 | 120.5 | 2.77× faster |
| integer true divide | 1,024 elements, int64 | 1,692.3 | 610.7 | 2.77× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,799.9 | 5,700.0 | 2.77× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,150.0 | 3,300.0 | 2.77× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,100.0 | 4,000.0 | 2.77× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,350.0 | 4,080.0 | 2.78× faster |
| linspace: endpoint=False | 512 samples | 2,810.0 | 1,010.0 | 2.78× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,400.0 | 2,300.0 | 2.78× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,400.0 | 2,300.0 | 2.78× faster |
| integer remainder | 1,024 elements, int64 | 1,395.3 | 500.9 | 2.79× faster |
| Arguments: tobytes order | 512 × 3, float64 | 975.0 | 350.0 | 2.79× faster |
| Output reuse: copysign | 8 × 3, float64 | 390.0 | 140.0 | 2.79× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,200.0 | 3,300.0 | 2.79× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,900.0 | 5,700.0 | 2.79× faster |
| integer mod | 1,024 elements, int64 | 1,396.5 | 500.5 | 2.79× faster |
| array equiv | 1,024 elements | 1,462.0 | 523.5 | 2.79× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 250.0 | 2.80× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 250.0 | 2.80× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,000.0 | 5,000.0 | 2.80× faster |
| Array method: sum | 1,024 elements | 576.5 | 205.2 | 2.81× faster |
| sign | 1,024 elements | 940.9 | 334.6 | 2.81× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,700.0 | 3,800.0 | 2.82× faster |
| allclose | 1,024 elements | 11,897.0 | 4,220.0 | 2.82× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,800.0 | 5,600.0 | 2.82× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,800.0 | 5,600.0 | 2.82× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 528.5 | 187.3 | 2.82× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,800.0 | 1,700.0 | 2.82× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 850.0 | 2.82× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 850.0 | 2.82× faster |
| sum method: out | 8 × 4 × 3, float64 | 960.0 | 340.0 | 2.82× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 850.0 | 2.82× faster |
| where(condition): 2d | 512 × 2 | 4,295.0 | 1,520.0 | 2.83× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 507.8 | 179.6 | 2.83× faster |
| 2D vector addition | indexed row, tuple as right operand | 508.8 | 179.9 | 2.83× faster |
| integer operator.absolute | 3 elements, int64 | 248.9 | 87.9 | 2.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 850.0 | 300.0 | 2.83× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 850.0 | 300.0 | 2.83× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 850.0 | 300.0 | 2.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 850.0 | 300.0 | 2.83× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 506.2 | 178.5 | 2.84× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 14,200.0 | 5,000.0 | 2.84× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,330.0 | 820.0 | 2.84× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 1,300.0 | 2.85× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 1,300.0 | 2.85× faster |
| array equiv | 3 elements | 1,045.0 | 367.0 | 2.85× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,000.0 | 1,050.0 | 2.86× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,000.0 | 2,100.0 | 2.86× faster |
| Output reuse: maximum | 8 × 3, float64 | 400.0 | 140.0 | 2.86× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,260.0 | 4,640.0 | 2.86× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,717.7 | 601.0 | 2.86× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,450.0 | 5,400.0 | 2.86× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,090.0 | 1,080.0 | 2.86× faster |
| unravel index | 1,024 elements | 1,979.0 | 690.5 | 2.87× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,510.0 | 2,620.0 | 2.87× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,412.3 | 492.2 | 2.87× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,500.0 | 5,400.0 | 2.87× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,500.0 | 5,400.0 | 2.87× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 8,900.0 | 3,100.0 | 2.87× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 8,900.0 | 3,100.0 | 2.87× faster |
| Output reuse: var | 512 × 3, float64 | 13,250.0 | 4,610.0 | 2.87× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 508.3 | 176.8 | 2.88× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,300.0 | 800.0 | 2.88× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,650.0 | 3,700.0 | 2.88× faster |
| log2 | 1,024 elements | 3,106.5 | 1,077.5 | 2.88× faster |
| array equal | 3 elements | 879.5 | 305.0 | 2.88× faster |
| matmul | 1,024 elements | 906.4 | 314.1 | 2.89× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,050.0 | 1,750.0 | 2.89× faster |
| fliplr | 3 elements | 265.5 | 92.0 | 2.89× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,600.0 | 5,400.0 | 2.89× faster |
| sort | 1,024 elements, non-monotonic, repeated | 11,278.0 | 3,896.0 | 2.89× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 725.0 | 250.0 | 2.90× faster |
| 2D vector addition | indexed row, tuple as left operand | 512.9 | 176.6 | 2.90× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,050.0 | 1,050.0 | 2.90× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,100.0 | 2,100.0 | 2.90× faster |
| array equal | 1,024 elements | 1,303.0 | 448.5 | 2.91× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 516.4 | 177.6 | 2.91× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,100.0 | 2.91× faster |
| Arguments: searchsorted right | 8 elements | 640.0 | 220.0 | 2.91× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 528.7 | 181.7 | 2.91× faster |
| outer | 1,024 elements | 7,129.5 | 2,449.0 | 2.91× faster |
| log | 1,024 elements | 3,135.0 | 1,075.5 | 2.91× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,200.0 | 2.92× faster |
| divmod | 3 elements | 574.5 | 196.5 | 2.92× faster |
| Arguments: index range | 8 × 3, float64 | 1,230.0 | 420.0 | 2.93× faster |
| linalg.norm | 1,024 elements | 1,205.8 | 411.2 | 2.93× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,500.0 | 850.0 | 2.94× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,500.0 | 1,530.0 | 2.94× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,150.0 | 4,470.0 | 2.94× faster |
| fliplr | 1,024 elements | 271.0 | 92.0 | 2.95× faster |
| empty like | 1,024 elements | 334.5 | 113.5 | 2.95× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 560.0 | 190.0 | 2.95× faster |
| Output reuse: log | 512 × 3, float64 | 4,510.0 | 1,530.0 | 2.95× faster |
| 3D vector addition | indexed row, tuple as right operand | 535.6 | 181.6 | 2.95× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,900.0 | 2,000.0 | 2.95× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,500.0 | 2,200.0 | 2.95× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,500.0 | 2,200.0 | 2.95× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,800.0 | 2,300.0 | 2.96× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 533.5 | 180.3 | 2.96× faster |
| Arguments: var correction | 512 × 3, float64 | 13,250.0 | 4,475.0 | 2.96× faster |
| log1p | 1,024 elements | 4,854.0 | 1,637.5 | 2.96× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,315.0 | 4,490.0 | 2.97× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 510.7 | 172.2 | 2.97× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 920.0 | 310.0 | 2.97× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 532.6 | 179.3 | 2.97× faster |
| diag | 32 elements | 982.0 | 330.5 | 2.97× faster |
| Output reuse: clip | 8 × 3, float64 | 1,250.0 | 420.0 | 2.98× faster |
| Arguments: reshape copy | 8 × 3, float64 | 685.0 | 230.0 | 2.98× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,060.0 | 2,370.0 | 2.98× faster |
| 3D vector addition | indexed row, tuple as left operand | 533.7 | 178.1 | 3.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 899.9 | 300.0 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 600.0 | 200.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,800.0 | 1,600.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,700.0 | 1,900.0 | 3.00× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,900.0 | 2,300.0 | 3.00× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,900.0 | 2,300.0 | 3.00× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,900.0 | 2,300.0 | 3.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,100.0 | 1,700.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 600.0 | 200.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 600.0 | 200.0 | 3.00× faster |
| in-place power | 3 elements | 300.0 | 100.0 | 3.00× faster |
| in-place bitwise or | 3 elements | 600.0 | 200.0 | 3.00× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 420.0 | 140.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 900.0 | 299.9 | 3.00× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 511.8 | 170.3 | 3.01× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 539.4 | 179.4 | 3.01× faster |
| 3D vector negation | pre-existing rows | 249.1 | 82.8 | 3.01× faster |
| Array method: astype | 1,024 elements | 633.1 | 210.2 | 3.01× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,500.0 | 2,150.0 | 3.02× faster |
| arctan2 | 1,024 elements | 8,666.8 | 2,854.0 | 3.04× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,040.0 | 1,330.0 | 3.04× faster |
| 2D vector negation | pre-existing rows | 249.7 | 82.1 | 3.04× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,100.0 | 2,000.0 | 3.05× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,800.0 | 1,900.0 | 3.05× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,600.0 | 850.0 | 3.06× faster |
| squared distance | 1,024 elements | 1,337.3 | 436.4 | 3.06× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,300.0 | 750.0 | 3.07× faster |
| Output reuse: logical not | 512 × 3, float64 | 830.0 | 270.0 | 3.07× faster |
| Output reuse: less equal | 8 × 3, float64 | 400.0 | 130.0 | 3.08× faster |
| clip | 1,024 elements | 1,968.4 | 639.3 | 3.08× faster |
| 2D vector addition | existing row, tuple as right operand | 414.9 | 134.7 | 3.08× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 531.0 | 172.1 | 3.09× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,400.0 | 1,100.0 | 3.09× faster |
| Output reuse: std | 512 × 3, float64 | 13,785.0 | 4,450.0 | 3.10× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,100.0 | 1,000.0 | 3.10× faster |
| random.rand | 1,024 elements | 3,790.5 | 1,221.0 | 3.10× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,900.0 | 1,900.0 | 3.11× faster |
| 2D vector subtraction | existing row, tuple as right operand | 416.2 | 133.8 | 3.11× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 410.4 | 131.8 | 3.11× faster |
| Output reuse: less | 8 × 3, float64 | 405.0 | 130.0 | 3.12× faster |
| isneginf | 1,024 elements | 1,279.0 | 410.5 | 3.12× faster |
| Array method: any | 3 elements | 737.0 | 236.5 | 3.12× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,250.0 | 720.0 | 3.12× faster |
| eye | 32 × 32 | 1,025.5 | 327.5 | 3.13× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,065.0 | 340.0 | 3.13× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,820.0 | 580.0 | 3.14× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,230.0 | 710.0 | 3.14× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,600.0 | 2,100.0 | 3.14× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 700.0 | 3.14× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 700.0 | 3.14× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 411.0 | 130.7 | 3.14× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,670.0 | 530.0 | 3.15× faster |
| Output reuse: equal | 8 × 3, float64 | 410.0 | 130.0 | 3.15× faster |
| Output reuse: not equal | 8 × 3, float64 | 410.0 | 130.0 | 3.15× faster |
| Output reuse: greater | 8 × 3, float64 | 410.0 | 130.0 | 3.15× faster |
| Output reuse: greater equal | 8 × 3, float64 | 410.0 | 130.0 | 3.15× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,670.0 | 1,480.0 | 3.16× faster |
| random.rand | 3 elements | 401.0 | 127.0 | 3.16× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,835.0 | 580.0 | 3.16× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 950.0 | 300.0 | 3.17× faster |
| 2D vector addition | existing row, tuple as left operand | 415.6 | 131.1 | 3.17× faster |
| diag | 3 elements | 753.5 | 237.0 | 3.18× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,100.0 | 3.18× faster |
| vstack | 1,024 elements | 1,850.5 | 581.5 | 3.18× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,900.0 | 1,850.0 | 3.19× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,745.0 | 4,300.0 | 3.20× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 500.0 | 3.20× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 800.0 | 250.0 | 3.20× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 800.0 | 250.0 | 3.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 800.0 | 250.0 | 3.20× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,210.0 | 690.0 | 3.20× faster |
| Arguments: fromiter count | 512 Python integers | 7,020.0 | 2,190.0 | 3.21× faster |
| 3D vector addition | existing row, tuple as right operand | 435.7 | 135.8 | 3.21× faster |
| sort | 3 elements, non-monotonic | 590.5 | 184.0 | 3.21× faster |
| Arguments: std correction | 512 × 3, float64 | 13,845.0 | 4,310.0 | 3.21× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,510.0 | 470.0 | 3.21× faster |
| matmul | 3 elements | 472.2 | 146.9 | 3.21× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,910.0 | 4,310.0 | 3.23× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,390.0 | 1,360.0 | 3.23× faster |
| trace | 32 × 32 | 705.5 | 218.0 | 3.24× faster |
| eye | 2 × 2 | 728.5 | 225.0 | 3.24× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 650.0 | 200.0 | 3.25× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 437.0 | 133.8 | 3.27× faster |
| 2D vector subtraction | existing row, tuple as left operand | 432.2 | 132.0 | 3.27× faster |
| 3D vector subtraction | existing row, tuple as left operand | 439.2 | 134.1 | 3.28× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 413.9 | 126.2 | 3.28× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,900.0 | 2,100.0 | 3.29× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,900.1 | 2,100.0 | 3.29× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 20,400.0 | 6,200.0 | 3.29× faster |
| Output reuse: positive | 512 × 3, float64 | 790.0 | 240.0 | 3.29× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,950.0 | 1,800.0 | 3.31× faster |
| operator.matmul | 1,024 elements | 929.5 | 281.0 | 3.31× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,950.0 | 2,100.0 | 3.31× faster |
| 3D vector subtraction | existing row, tuple as right operand | 449.6 | 135.8 | 3.31× faster |
| determinant | 32 × 32 | 6,373.7 | 1,923.7 | 3.31× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,150.0 | 950.0 | 3.32× faster |
| fromiter | 1,024 elements | 13,615.0 | 4,101.5 | 3.32× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 19,950.0 | 6,000.0 | 3.33× faster |
| linalg.det | 32 × 32 | 6,386.4 | 1,919.8 | 3.33× faster |
| 3D vector addition | existing row, tuple as left operand | 443.8 | 133.2 | 3.33× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,000.0 | 300.0 | 3.33× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,000.0 | 2,100.0 | 3.33× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,000.0 | 1,800.0 | 3.33× faster |
| in-place bitwise xor | 3 elements | 500.0 | 150.0 | 3.33× faster |
| Arguments: take clip | 8 × 3, float64 | 700.0 | 210.0 | 3.33× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,340.0 | 700.0 | 3.34× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 443.5 | 132.5 | 3.35× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,545.0 | 460.0 | 3.36× faster |
| cumprod | 1,024 elements | 4,263.5 | 1,269.2 | 3.36× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 414.7 | 123.4 | 3.36× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,050.0 | 1,200.0 | 3.38× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 800.0 | 3.38× faster |
| Arguments: unique equal nan | 512 elements | 7,690.0 | 2,270.0 | 3.39× faster |
| Arguments: index tuple | 512 × 3, float64 | 915.0 | 270.0 | 3.39× faster |
| random.uniform | 1,024 elements | 4,605.0 | 1,358.5 | 3.39× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 13,400.0 | 3,950.0 | 3.39× faster |
| dot | 1,024 elements | 814.9 | 240.1 | 3.39× faster |
| count nonzero | 1,024 elements | 588.0 | 173.0 | 3.40× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,400.0 | 1,000.0 | 3.40× faster |
| in-place mod | 1,024 elements | 1,700.0 | 500.0 | 3.40× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 3,400.0 | 999.9 | 3.40× faster |
| inner | 1,024 elements | 947.0 | 278.5 | 3.40× faster |
| Arguments: index tuple | 8 × 3, float64 | 920.0 | 270.0 | 3.41× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 700.0 | 3.43× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,750.0 | 800.0 | 3.44× faster |
| positive | 1,024 elements | 633.2 | 183.6 | 3.45× faster |
| Output reuse: mean | 512 × 3, float64 | 5,245.0 | 1,520.0 | 3.45× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,250.0 | 360.0 | 3.47× faster |
| Arguments: take wrap | 8 × 3, float64 | 730.0 | 210.0 | 3.48× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 435.4 | 125.2 | 3.48× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,880.0 | 540.0 | 3.48× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 446.0 | 128.1 | 3.48× faster |
| vecdot | 3 elements | 444.0 | 127.5 | 3.48× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,645.0 | 1,330.0 | 3.49× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,500.0 | 3,000.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 13,300.0 | 3,800.0 | 3.50× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 200.0 | 3.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,850.0 | 1,100.0 | 3.50× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,900.0 | 1,400.0 | 3.50× faster |
| in-place bitwise and | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| in-place bitwise or | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| in-place bitwise xor | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| in-place right shift | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,680.0 | 480.0 | 3.50× faster |
| column stack | 3 elements | 1,304.0 | 372.5 | 3.50× faster |
| vstack | 3 elements | 1,365.0 | 389.0 | 3.51× faster |
| Output reuse: left shift | 8 × 3, int64 | 440.0 | 125.0 | 3.52× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,230.0 | 1,200.0 | 3.52× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,270.0 | 360.0 | 3.53× faster |
| sin | 1,024 elements | 4,093.0 | 1,158.8 | 3.53× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,200.0 | 2,600.0 | 3.54× faster |
| Output reuse: hypot | 8 × 3, float64 | 460.0 | 130.0 | 3.54× faster |
| Arguments: astype dtype | 512 × 3, float64 | 885.0 | 250.0 | 3.54× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,900.0 | 1,100.0 | 3.55× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 6,990.0 | 1,970.0 | 3.55× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,300.0 | 2,900.0 | 3.55× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| integer divide | 3 elements, int64 | 532.9 | 149.3 | 3.57× faster |
| integer true divide | 3 elements, int64 | 533.4 | 149.2 | 3.58× faster |
| trace | 1 × 3 | 701.5 | 196.0 | 3.58× faster |
| diff | 1,024 elements | 1,561.5 | 435.0 | 3.59× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,850.0 | 1,350.0 | 3.59× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,700.0 | 750.0 | 3.60× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,000.0 | 3.60× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,960.0 | 1,100.0 | 3.60× faster |
| stack | 1,024 elements | 1,820.2 | 505.6 | 3.60× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 432.5 | 120.1 | 3.60× faster |
| rollaxis | 16 × 64 | 513.5 | 142.5 | 3.60× faster |
| rollaxis | 1 × 3 | 510.5 | 141.5 | 3.61× faster |
| ravel multi index | 3 elements | 633.5 | 175.5 | 3.61× faster |
| Output reuse: prod | 512 × 3, float64 | 3,830.0 | 1,060.0 | 3.61× faster |
| Array protocol: iter | 3 int64 elements | 397.2 | 109.6 | 3.62× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 800.0 | 3.62× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,800.0 | 1,600.0 | 3.62× faster |
| diff | 3 elements | 1,278.5 | 351.5 | 3.64× faster |
| take | 3 elements | 622.5 | 171.0 | 3.64× faster |
| all | 1,024 elements | 1,568.3 | 430.4 | 3.64× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,850.0 | 1,600.0 | 3.66× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,150.0 | 2,500.0 | 3.66× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,100.0 | 300.0 | 3.67× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,100.0 | 300.0 | 3.67× faster |
| Output reuse: right shift | 8 × 3, int64 | 440.0 | 120.0 | 3.67× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,730.0 | 470.0 | 3.68× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 9,810.0 | 2,665.0 | 3.68× faster |
| arcsinh | 1,024 elements | 6,713.0 | 1,822.0 | 3.68× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,623.0 | 5,324.1 | 3.69× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,950.0 | 800.0 | 3.69× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,950.0 | 800.0 | 3.69× faster |
| Array protocol: iter | 1,024 int64 elements | 19,335.5 | 5,238.2 | 3.69× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,150.0 | 850.0 | 3.71× faster |
| squared length | 1,024 elements | 853.2 | 230.2 | 3.71× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 261.5 | 70.5 | 3.71× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,600.0 | 700.0 | 3.71× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,750.0 | 470.0 | 3.72× faster |
| integer operator.matmul | 3 elements, int64 | 470.2 | 126.0 | 3.73× faster |
| Output reuse: argmin | 8 × 3, float64 | 635.0 | 170.0 | 3.74× faster |
| meshgrid | two 32-element vectors | 6,958.5 | 1,860.0 | 3.74× faster |
| distance | 1,024 elements | 1,784.2 | 476.6 | 3.74× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 750.0 | 200.0 | 3.75× faster |
| in-place left shift | 1,024 elements | 750.0 | 200.0 | 3.75× faster |
| cross | 1,024 × 3 | 16,675.0 | 4,421.2 | 3.77× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 900.0 | 3.78× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 899.9 | 3.78× faster |
| Arguments: full like shape | 8 × 3, float64 | 800.0 | 210.0 | 3.81× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,200.0 | 1,100.0 | 3.82× faster |
| broadcast arrays | 1,024 elements | 813.5 | 213.0 | 3.82× faster |
| Output reuse: argmax | 8 × 3, float64 | 650.0 | 170.0 | 3.82× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,665.0 | 1,220.0 | 3.82× faster |
| degrees | 1,024 elements | 1,200.3 | 313.9 | 3.82× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,645.0 | 430.0 | 3.83× faster |
| rad2deg | 1,024 elements | 1,204.3 | 314.5 | 3.83× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,300.0 | 600.0 | 3.83× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,300.0 | 600.0 | 3.83× faster |
| Arguments: take clip | 512 × 3, float64 | 3,680.0 | 960.0 | 3.83× faster |
| interp.unordered | 3 elements | 643.0 | 167.0 | 3.85× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 810.0 | 210.0 | 3.86× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,590.0 | 1,445.0 | 3.87× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,550.0 | 400.0 | 3.88× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 2,500.0 | 3.88× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,490.0 | 1,670.0 | 3.89× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 900.0 | 3.89× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 900.0 | 3.89× faster |
| full like | 3 elements | 627.5 | 161.0 | 3.90× faster |
| isposinf | 1,024 elements | 1,605.5 | 411.5 | 3.90× faster |
| Array protocol: repr | 1,024 int64 elements | 15,694.0 | 4,020.4 | 3.90× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,290.0 | 330.0 | 3.91× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,330.0 | 340.0 | 3.91× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,880.0 | 480.0 | 3.92× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,120.0 | 285.0 | 3.93× faster |
| searchsorted | 3 elements | 584.0 | 148.5 | 3.93× faster |
| argmax | 1,024 elements | 1,195.0 | 303.0 | 3.94× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 9,900.0 | 2,500.0 | 3.96× faster |
| broadcast arrays | 3 elements | 824.5 | 207.0 | 3.98× faster |
| unique: return index | 512 elements | 13,085.0 | 3,280.0 | 3.99× faster |
| full | 3 elements | 479.0 | 120.0 | 3.99× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 799.9 | 200.0 | 4.00× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 600.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,600.0 | 400.0 | 4.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,000.0 | 250.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 800.0 | 200.0 | 4.00× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 800.0 | 200.0 | 4.00× faster |
| identity | 32 × 32 | 1,398.0 | 349.5 | 4.00× faster |
| flatnonzero | 3 elements | 780.0 | 194.5 | 4.01× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,650.0 | 410.0 | 4.02× faster |
| ix  | 1,024 elements | 1,457.6 | 360.0 | 4.05× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 770.0 | 190.0 | 4.05× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,350.0 | 1,320.0 | 4.05× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,140.0 | 280.0 | 4.07× faster |
| where | 3 elements | 489.2 | 120.1 | 4.07× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,570.0 | 385.0 | 4.08× faster |
| Output reuse: stack | 8 × 3, float64 | 1,635.0 | 400.0 | 4.09× faster |
| moveaxis | 1 × 3 | 1,711.0 | 418.0 | 4.09× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 860.0 | 210.0 | 4.10× faster |
| moveaxis | 16 × 64 | 1,707.0 | 416.5 | 4.10× faster |
| broadcast shapes | 1,024 elements | 805.5 | 196.5 | 4.10× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,050.0 | 500.0 | 4.10× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,455.0 | 1,330.0 | 4.10× faster |
| integer operator.true divide | 3 elements, int64 | 548.9 | 133.7 | 4.11× faster |
| broadcast shapes | 3 elements | 811.0 | 197.5 | 4.11× faster |
| sin out | 512 elements | 2,720.0 | 660.0 | 4.12× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,300.0 | 800.0 | 4.12× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| Arguments: ones like shape | 8 × 3, float64 | 825.0 | 200.0 | 4.12× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 870.0 | 210.0 | 4.14× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 580.0 | 140.0 | 4.14× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,700.0 | 650.0 | 4.15× faster |
| identity | 2 × 2 | 1,037.5 | 249.5 | 4.16× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,500.0 | 600.0 | 4.17× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,500.0 | 600.0 | 4.17× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,800.0 | 430.0 | 4.19× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,090.0 | 260.0 | 4.19× faster |
| interp | 3 elements | 663.0 | 158.0 | 4.20× faster |
| ix  | 3 elements | 1,471.7 | 350.5 | 4.20× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 500.0 | 4.20× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,950.0 | 700.0 | 4.21× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,950.0 | 700.0 | 4.21× faster |
| around | 1,024 elements | 881.0 | 209.0 | 4.22× faster |
| cumsum | 1,024 elements | 4,266.5 | 1,004.0 | 4.25× faster |
| hypot | 1,024 elements | 3,027.3 | 712.0 | 4.25× faster |
| ptp | 1,024 elements | 1,554.0 | 365.0 | 4.26× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,090.0 | 490.0 | 4.27× faster |
| vecdot | 1,024 elements | 885.5 | 207.5 | 4.27× faster |
| Array method: sum | 3 elements | 370.5 | 86.7 | 4.27× faster |
| operator.matmul | 3 elements | 487.5 | 114.0 | 4.28× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 13,700.0 | 3,200.0 | 4.28× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 350.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 350.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,300.0 | 300.0 | 4.33× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,600.0 | 600.0 | 4.33× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,170.0 | 500.0 | 4.34× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,740.0 | 400.0 | 4.35× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,610.0 | 370.0 | 4.35× faster |
| Array protocol: contains | 1,024 int64 elements | 1,133.3 | 259.4 | 4.37× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,750.0 | 400.0 | 4.38× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| log10 | 1,024 elements | 4,704.5 | 1,072.5 | 4.39× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,200.0 | 500.0 | 4.40× faster |
| Array method: mean | 1,024 elements | 1,565.5 | 354.0 | 4.42× faster |
| stack | 3 elements | 1,362.9 | 308.1 | 4.42× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,730.0 | 390.0 | 4.44× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,550.0 | 800.0 | 4.44× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,090.0 | 470.0 | 4.45× faster |
| Output reuse: log10 | 512 × 3, float64 | 6,830.0 | 1,530.0 | 4.46× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 30,995.0 | 6,935.0 | 4.47× faster |
| 2D vector cross product | pre-existing rows | 314.1 | 70.1 | 4.48× faster |
| hstack | 1,024 elements | 1,413.3 | 314.5 | 4.49× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 400.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 400.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 400.0 | 4.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,350.0 | 300.0 | 4.50× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 600.0 | 4.50× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 800.0 | 4.50× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 13,500.0 | 3,000.0 | 4.50× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,350.0 | 300.0 | 4.50× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,800.0 | 400.0 | 4.50× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,700.0 | 600.0 | 4.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 900.0 | 200.0 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 900.0 | 200.0 | 4.50× faster |
| round | 1,024 elements | 815.8 | 181.0 | 4.51× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,500.0 | 550.0 | 4.55× faster |
| repeat | 3 elements | 600.0 | 132.0 | 4.55× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 31,395.0 | 6,880.0 | 4.56× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 350.0 | 4.57× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,300.0 | 500.0 | 4.60× faster |
| nansum | 1,024 elements, finite/NaN | 4,383.0 | 947.5 | 4.63× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,390.0 | 300.0 | 4.63× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 27,780.0 | 5,980.0 | 4.65× faster |
| Array method: all | 3 elements | 639.9 | 137.6 | 4.65× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,190.0 | 470.0 | 4.66× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,400.0 | 300.0 | 4.67× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| interp.unordered | 1,024 elements | 49,914.0 | 10,595.5 | 4.71× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,555.0 | 540.0 | 4.73× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,560.0 | 540.0 | 4.74× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 400.0 | 4.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 950.0 | 200.0 | 4.75× faster |
| ravel multi index | 1,024 elements | 3,685.5 | 774.0 | 4.76× faster |
| inner | 3 elements | 517.0 | 108.5 | 4.76× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,300.0 | 900.0 | 4.78× faster |
| std | 1,024 elements | 5,873.5 | 1,228.0 | 4.78× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,930.0 | 2,070.0 | 4.80× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,400.0 | 500.0 | 4.80× faster |
| argmin | 3 elements | 654.0 | 135.5 | 4.83× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,450.0 | 300.0 | 4.83× faster |
| fabs | 1,024 elements | 1,530.0 | 316.5 | 4.83× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,505.0 | 5,890.0 | 4.84× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,550.0 | 320.0 | 4.84× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 350.0 | 4.86× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,700.0 | 350.0 | 4.86× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,200.0 | 450.0 | 4.89× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,940.0 | 2,030.0 | 4.90× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,400.0 | 1,100.0 | 4.91× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,950.0 | 600.0 | 4.92× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,680.0 | 340.0 | 4.94× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,290.0 | 665.0 | 4.95× faster |
| Output reuse: stack | 512 × 3, float64 | 4,460.0 | 900.0 | 4.96× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,490.0 | 300.0 | 4.97× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,540.0 | 310.0 | 4.97× faster |
| Arguments: take wrap | 512 × 3, float64 | 4,720.0 | 950.0 | 4.97× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,330.0 | 670.0 | 4.97× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 600.0 | 5.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,500.0 | 300.0 | 5.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,500.0 | 300.0 | 5.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,000.0 | 200.0 | 5.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,000.0 | 200.0 | 5.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,500.0 | 1,100.0 | 5.00× faster |
| in-place floor divide | 3 elements | 500.0 | 100.0 | 5.00× faster |
| in-place mod | 3 elements | 500.0 | 100.0 | 5.00× faster |
| in-place right shift | 3 elements | 500.0 | 100.0 | 5.00× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,870.0 | 570.0 | 5.04× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,210.0 | 5,000.0 | 5.04× faster |
| sum | 1,024 elements | 1,079.1 | 214.0 | 5.04× faster |
| expand dims | 1,024 elements | 1,046.0 | 207.0 | 5.05× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,325.0 | 4,990.0 | 5.08× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,050.0 | 600.0 | 5.08× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,550.0 | 500.0 | 5.10× faster |
| Output reuse: amax | 8 × 3, float64 | 1,275.0 | 250.0 | 5.10× faster |
| argmax | 3 elements | 658.0 | 129.0 | 5.10× faster |
| zeros like: dtype=int | 512 elements | 870.0 | 170.0 | 5.12× faster |
| zeros like | 1,024 elements | 867.8 | 169.3 | 5.13× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 350.0 | 5.14× faster |
| Array method: any | 1,024 elements | 1,223.5 | 237.0 | 5.16× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| zeros like: dtype=float | 512 elements | 880.0 | 170.0 | 5.18× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,450.0 | 280.0 | 5.18× faster |
| expand dims | 3 elements | 1,060.0 | 204.5 | 5.18× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,805.0 | 4,970.0 | 5.19× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,200.0 | 1,000.0 | 5.20× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,200.0 | 1,000.0 | 5.20× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 13,800.0 | 2,650.0 | 5.21× faster |
| broadcast to | 1,024 elements | 1,510.5 | 289.5 | 5.22× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 25,920.0 | 4,965.0 | 5.22× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,485.0 | 1,050.0 | 5.22× faster |
| broadcast to | 3 elements | 1,502.0 | 287.5 | 5.22× faster |
| nonzero | 1,024 elements | 2,967.0 | 566.0 | 5.24× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,100.0 | 400.0 | 5.25× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,200.0 | 800.0 | 5.25× faster |
| meshgrid | two 3-element vectors | 6,352.0 | 1,204.5 | 5.27× faster |
| array | 1,024 elements | 20,965.5 | 3,963.6 | 5.29× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,645.0 | 5,030.0 | 5.30× faster |
| amax | 1,024 elements | 968.2 | 182.0 | 5.32× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,850.0 | 2,600.0 | 5.33× faster |
| amin | 1,024 elements | 968.0 | 181.6 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,400.0 | 2,700.0 | 5.33× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 600.0 | 5.33× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 26,740.0 | 5,005.0 | 5.34× faster |
| dot | 3 elements | 384.9 | 72.0 | 5.35× faster |
| argsort | 3 elements, non-monotonic | 780.5 | 146.0 | 5.35× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 13,900.0 | 2,600.0 | 5.35× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,900.0 | 2,600.0 | 5.35× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,900.0 | 2,600.0 | 5.35× faster |
| 3D vector dot product | pre-existing rows | 384.1 | 71.7 | 5.36× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,150.0 | 400.0 | 5.38× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,150.0 | 400.0 | 5.38× faster |
| flatnonzero | 1,024 elements | 3,350.5 | 621.5 | 5.39× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,920.0 | 4,990.0 | 5.39× faster |
| around | 3 elements | 678.5 | 125.5 | 5.41× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,950.0 | 1,100.0 | 5.41× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 14,100.0 | 2,600.0 | 5.42× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,800.0 | 700.0 | 5.43× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 700.0 | 5.43× faster |
| interp | 1,024 elements | 4,801.0 | 882.0 | 5.44× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,085.0 | 4,970.0 | 5.45× faster |
| radians | 1,024 elements | 1,195.6 | 218.7 | 5.47× faster |
| 2D vector dot product | pre-existing rows | 387.7 | 70.9 | 5.47× faster |
| zeros like: dtype=bool | 8 elements | 740.0 | 135.0 | 5.48× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,505.0 | 820.0 | 5.49× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,650.0 | 300.0 | 5.50× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,300.1 | 2,600.0 | 5.50× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,500.0 | 999.9 | 5.50× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,370.0 | 430.0 | 5.51× faster |
| array split | 1,024 elements | 3,869.5 | 700.0 | 5.53× faster |
| Output reuse: amin | 8 × 3, float64 | 1,300.0 | 235.0 | 5.53× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,000.0 | 900.0 | 5.56× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,000.0 | 900.0 | 5.56× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,500.0 | 450.0 | 5.56× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,450.0 | 2,600.0 | 5.56× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 14,450.0 | 2,600.0 | 5.56× faster |
| Array method: mean | 3 elements | 1,312.5 | 235.0 | 5.59× faster |
| deg2rad | 1,024 elements | 1,205.2 | 215.6 | 5.59× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,845.0 | 330.0 | 5.59× faster |
| argwhere | 1,024 elements | 3,939.2 | 704.2 | 5.59× faster |
| split | 1,024 elements | 4,276.0 | 764.0 | 5.60× faster |
| zeros like: dtype=int | 8 elements | 730.0 | 130.0 | 5.62× faster |
| array split | 3 elements | 3,266.0 | 580.5 | 5.63× faster |
| split | 3 elements | 3,699.5 | 655.5 | 5.64× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 14,700.0 | 2,600.0 | 5.65× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 14,700.0 | 2,600.0 | 5.65× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 900.0 | 5.67× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,400.0 | 600.0 | 5.67× faster |
| Output reuse: radians | 512 × 3, float64 | 1,650.0 | 290.0 | 5.69× faster |
| zeros like: dtype=bool | 512 elements | 800.0 | 140.0 | 5.71× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,270.0 | 570.0 | 5.74× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,870.0 | 500.0 | 5.74× faster |
| argmin | 1,024 elements | 1,213.0 | 211.0 | 5.75× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,450.0 | 600.0 | 5.75× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 450.0 | 5.78× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,200.0 | 900.0 | 5.78× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,750.0 | 300.0 | 5.83× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,500.0 | 600.0 | 5.83× faster |
| Output reuse: logical and | 8 × 3, float64 | 945.0 | 160.0 | 5.91× faster |
| bincount | 1,024 elements | 1,542.5 | 259.5 | 5.94× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,070.0 | 180.0 | 5.94× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 300.0 | 6.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 250.0 | 6.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 600.0 | 100.0 | 6.00× faster |
| in-place bitwise and | 3 elements | 600.0 | 100.0 | 6.00× faster |
| searchsorted | 1,024 elements | 9,632.5 | 1,590.5 | 6.06× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,560.0 | 420.0 | 6.10× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,260.0 | 370.0 | 6.11× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,040.0 | 170.0 | 6.12× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,205.0 | 360.0 | 6.13× faster |
| unique: return index, return counts, return inverse | 512 elements | 20,935.0 | 3,415.0 | 6.13× faster |
| zeros like: dtype=float | 8 elements | 740.0 | 120.0 | 6.17× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,850.0 | 300.0 | 6.17× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,700.0 | 600.0 | 6.17× faster |
| ones like | 3 elements | 749.0 | 121.0 | 6.19× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| Output reuse: sum | 8 × 3, float64 | 1,180.0 | 190.0 | 6.21× faster |
| round | 3 elements | 606.5 | 96.3 | 6.30× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,150.0 | 500.0 | 6.30× faster |
| Arguments: unique options | 512 elements | 20,640.0 | 3,260.0 | 6.33× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,900.0 | 300.0 | 6.33× faster |
| Output reuse: prod | 8 × 3, float64 | 1,140.0 | 180.0 | 6.33× faster |
| ones | 3 elements | 523.3 | 82.5 | 6.34× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,675.0 | 420.0 | 6.37× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| random.randint | 1,024 elements | 8,123.5 | 1,266.5 | 6.41× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,470.0 | 225.0 | 6.53× faster |
| unique: return index | 8 elements | 2,695.0 | 410.0 | 6.57× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 500.0 | 6.60× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 500.0 | 6.60× faster |
| Output reuse: take | 8 × 3, float64 | 990.0 | 150.0 | 6.60× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,650.0 | 550.0 | 6.64× faster |
| Output reuse: logical xor | 8 × 3, float64 | 930.0 | 140.0 | 6.64× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,000.0 | 300.0 | 6.67× faster |
| diagflat | 32 elements | 2,542.5 | 380.0 | 6.69× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,700.0 | 700.0 | 6.71× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,700.0 | 700.0 | 6.71× faster |
| Output reuse: logical or | 8 × 3, float64 | 940.0 | 140.0 | 6.71× faster |
| Arguments: interp period | 8 elements | 5,865.0 | 870.0 | 6.74× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| 3D vector squared length | pre-existing rows | 420.8 | 61.8 | 6.81× faster |
| prod | 3 elements | 904.0 | 132.5 | 6.82× faster |
| squared length | 3 elements | 423.9 | 62.0 | 6.84× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,780.0 | 260.0 | 6.85× faster |
| random.uniform | 3 elements | 1,107.0 | 161.5 | 6.85× faster |
| ptp | 3 elements | 1,329.0 | 193.5 | 6.87× faster |
| mean | 1,024 elements | 1,812.0 | 263.5 | 6.88× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,690.0 | 390.0 | 6.90× faster |
| cumsum | 3 elements | 876.0 | 127.0 | 6.90× faster |
| isneginf | 3 elements | 840.0 | 120.5 | 6.97× faster |
| 2D vector squared length | pre-existing rows | 422.5 | 60.5 | 6.98× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,200.0 | 600.0 | 7.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,200.0 | 600.0 | 7.00× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 300.0 | 7.00× faster |
| Output reuse: all | 8 × 3, float64 | 1,190.0 | 170.0 | 7.00× faster |
| outer | 3 elements | 1,215.0 | 173.0 | 7.02× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 13,944.0 | 1,976.0 | 7.06× faster |
| Output reuse: any | 8 × 3, float64 | 1,200.0 | 170.0 | 7.06× faster |
| tile | 1,024 elements | 2,193.0 | 310.0 | 7.07× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,450.0 | 200.0 | 7.25× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,150.0 | 700.0 | 7.36× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,200.0 | 700.0 | 7.43× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,900.0 | 1,600.0 | 7.44× faster |
| interp.periodic | 3 elements | 5,570.5 | 747.5 | 7.45× faster |
| zeros like | 3 elements | 691.5 | 92.5 | 7.48× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,200.0 | 160.0 | 7.50× faster |
| any | 3 elements | 1,163.5 | 154.5 | 7.53× faster |
| Arguments: index memoryview | 8 × 3, float64 | 980.0 | 130.0 | 7.54× faster |
| linspace: dtype=float64 | 8 samples | 2,800.0 | 370.0 | 7.57× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,290.0 | 300.0 | 7.63× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,225.0 | 160.0 | 7.66× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,725.0 | 1,660.0 | 7.67× faster |
| linspace: dtype=int64 | 8 samples | 3,200.0 | 415.0 | 7.71× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,435.0 | 1,610.0 | 7.72× faster |
| Output reuse: isneginf | 8 × 3, float64 | 850.0 | 110.0 | 7.73× faster |
| diagflat | 3 elements | 2,211.0 | 286.0 | 7.73× faster |
| hstack | 3 elements | 967.9 | 124.6 | 7.77× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,010.0 | 130.0 | 7.77× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,570.0 | 330.0 | 7.79× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,550.0 | 1,610.0 | 7.80× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,930.0 | 375.0 | 7.81× faster |
| clip | 3 elements | 1,184.5 | 150.3 | 7.88× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,540.0 | 320.0 | 7.94× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,950.0 | 1,500.0 | 7.97× faster |
| indices | 2 × 2 | 1,519.5 | 186.0 | 8.17× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 450.0 | 8.22× faster |
| linspace: dtype=bool | 8 samples | 2,995.0 | 360.0 | 8.32× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 300.0 | 8.33× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,500.0 | 300.0 | 8.33× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,500.0 | 300.0 | 8.33× faster |
| cumprod | 3 elements | 827.4 | 97.8 | 8.46× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,400.0 | 400.0 | 8.50× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,200.0 | 140.0 | 8.57× faster |
| amin | 3 elements | 846.8 | 98.6 | 8.59× faster |
| amax | 3 elements | 848.2 | 98.7 | 8.59× faster |
| Output reuse: take | 512 × 3, float64 | 3,440.0 | 400.0 | 8.60× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 300.0 | 8.67× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,310.0 | 150.0 | 8.73× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,750.0 | 200.0 | 8.75× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,100.0 | 240.0 | 8.75× faster |
| linspace: endpoint=False | 8 samples | 2,370.0 | 270.0 | 8.78× faster |
| linspace: retstep=True | 8 samples | 2,550.0 | 290.0 | 8.79× faster |
| roll | 1,024 elements | 3,823.5 | 434.0 | 8.81× faster |
| 3D vector squared distance | pre-existing rows | 665.2 | 75.4 | 8.82× faster |
| squared distance | 3 elements | 664.0 | 75.2 | 8.83× faster |
| isposinf | 3 elements | 1,061.0 | 120.0 | 8.84× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,600.0 | 400.0 | 9.00× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 300.0 | 9.00× faster |
| sum | 3 elements | 870.5 | 95.5 | 9.12× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,400.0 | 700.0 | 9.14× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,400.0 | 700.0 | 9.14× faster |
| Output reuse: any | 512 × 3, float64 | 4,300.0 | 470.0 | 9.15× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,740.0 | 190.0 | 9.16× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,850.0 | 200.0 | 9.25× faster |
| linspace | 1,024 elements | 3,151.5 | 340.1 | 9.27× faster |
| 2D vector squared distance | pre-existing rows | 664.2 | 71.6 | 9.28× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,500.0 | 700.0 | 9.29× faster |
| 3D vector distance | pre-existing rows | 1,070.6 | 113.2 | 9.46× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,190.0 | 230.0 | 9.52× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,200.0 | 230.0 | 9.57× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,700.0 | 700.0 | 9.57× faster |
| distance | 3 elements | 1,078.5 | 112.2 | 9.61× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,800.0 | 700.0 | 9.71× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,070.0 | 110.0 | 9.73× faster |
| 2D vector distance | pre-existing rows | 1,063.8 | 109.1 | 9.75× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 700.0 | 9.86× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,900.0 | 700.0 | 9.86× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,295.0 | 330.0 | 9.98× faster |
| Output reuse: all | 512 × 3, float64 | 4,600.0 | 460.0 | 10.00× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,050.0 | 700.0 | 10.07× faster |
| 3D vector length (norm) | pre-existing rows | 773.8 | 76.8 | 10.08× faster |
| linalg.norm | 3 elements | 775.9 | 76.8 | 10.10× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,750.0 | 170.0 | 10.29× faster |
| 2D vector length (norm) | pre-existing rows | 773.4 | 75.1 | 10.30× faster |
| nansum | 3 elements, finite/NaN | 2,237.0 | 216.5 | 10.33× faster |
| determinant | 3 × 3 | 1,392.1 | 133.4 | 10.44× faster |
| any | 1,024 elements | 1,616.5 | 154.0 | 10.50× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 13,385.0 | 1,270.0 | 10.54× faster |
| linalg.det | 3 × 3 | 1,413.6 | 133.4 | 10.60× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,855.0 | 740.0 | 10.61× faster |
| all | 3 elements | 1,058.0 | 97.3 | 10.87× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,860.0 | 170.0 | 10.94× faster |
| random.randint | 3 elements | 2,389.5 | 217.0 | 11.01× faster |
| mean | 3 elements | 1,599.5 | 145.0 | 11.03× faster |
| Output reuse: mean | 8 × 3, float64 | 2,210.0 | 190.0 | 11.63× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,530.0 | 130.0 | 11.77× faster |
| mean method: out | 512 × 4 × 3, float64 | 26,610.0 | 2,100.0 | 12.67× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 26,690.0 | 2,090.0 | 12.77× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,400.0 | 500.0 | 12.80× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,400.0 | 500.0 | 12.80× faster |
| tile | 3 elements | 1,665.5 | 130.0 | 12.81× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,450.0 | 500.0 | 12.90× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,500.0 | 500.0 | 13.00× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,500.0 | 500.0 | 13.00× faster |
| unique: return counts | 8 elements | 4,820.0 | 370.0 | 13.03× faster |
| Output reuse: var | 8 × 3, float64 | 5,240.0 | 400.0 | 13.10× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,005.0 | 2,060.0 | 13.11× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,020.0 | 2,050.0 | 13.18× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,300.0 | 400.0 | 13.25× faster |
| normalize | 3 elements | 1,197.8 | 89.2 | 13.43× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,890.0 | 140.0 | 13.50× faster |
| nanmax | 3 elements, finite/NaN | 1,684.5 | 124.5 | 13.53× faster |
| nanmin | 3 elements, finite/NaN | 1,677.0 | 123.0 | 13.63× faster |
| argwhere | 3 elements | 1,328.3 | 97.2 | 13.67× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,850.0 | 500.0 | 13.70× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,610.0 | 190.0 | 13.74× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,900.0 | 500.0 | 13.80× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 500.0 | 13.80× faster |
| 3D vector normalization | pre-existing rows | 1,234.1 | 88.7 | 13.91× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,600.0 | 400.0 | 14.00× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,305.0 | 590.0 | 14.08× faster |
| roll | 3 elements | 3,519.5 | 250.0 | 14.08× faster |
| Output reuse: std | 8 × 3, float64 | 5,555.0 | 390.0 | 14.24× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,700.0 | 400.0 | 14.25× faster |
| 2D vector normalization | pre-existing rows | 1,227.8 | 86.1 | 14.26× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,310.0 | 500.0 | 14.62× faster |
| Array protocol: contains | 3 int64 elements | 885.7 | 60.1 | 14.74× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,900.0 | 400.0 | 14.75× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,595.0 | 1,950.0 | 15.18× faster |
| linspace | 3 elements | 2,453.8 | 161.3 | 15.21× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,100.0 | 400.0 | 15.25× faster |
| random.seed | seed value | 1,424.5 | 92.5 | 15.40× faster |
| sum method: out | 512 × 4 × 3, float64 | 24,880.0 | 1,590.0 | 15.65× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,030.0 | 1,595.0 | 15.69× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,300.0 | 400.0 | 15.75× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,525.0 | 160.0 | 15.78× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,355.0 | 1,910.0 | 15.89× faster |
| Arguments: unique options | 8 elements | 8,270.0 | 510.0 | 16.22× faster |
| Arguments: unique equal nan | 8 elements | 4,730.0 | 290.0 | 16.31× faster |
| sum function: out | 512 × 4 × 3, float64 | 25,580.0 | 1,560.0 | 16.40× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 25,750.0 | 1,550.0 | 16.61× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,225.0 | 1,960.0 | 16.95× faster |
| Arguments: var correction | 8 × 3, float64 | 5,290.0 | 310.0 | 17.06× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,430.0 | 310.0 | 17.52× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 33,720.0 | 1,920.0 | 17.56× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,280.0 | 300.0 | 17.60× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,610.0 | 290.0 | 19.34× faster |
| Arguments: std correction | 8 × 3, float64 | 5,610.0 | 290.0 | 19.34× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,685.0 | 290.0 | 19.60× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,900.0 | 300.0 | 19.67× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,100.0 | 300.0 | 20.33× faster |
| Output reuse: ptp | 512 × 3, float64 | 18,060.0 | 825.0 | 21.89× faster |
| std | 3 elements | 4,933.5 | 190.0 | 25.97× faster |
| unique | 3 elements | 4,800.0 | 181.4 | 26.46× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 17,105.0 | 645.0 | 26.52× faster |
| unique | 1,024 elements | 12,373.0 | 426.7 | 29.00× faster |
| isclose | 3 elements | 8,086.0 | 246.0 | 32.87× faster |
| unique: axis=0, return counts | 512 × 2 | 137,325.0 | 3,750.0 | 36.62× faster |
| unique: axis=0, return index | 8 × 2 | 13,945.0 | 380.0 | 36.70× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 192,005.0 | 5,200.0 | 36.92× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 19,360.0 | 520.0 | 37.23× faster |
| unique: axis=0, return counts | 8 × 2 | 15,800.0 | 410.0 | 38.54× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 154,560.0 | 3,760.0 | 41.11× faster |
| unique: axis=0, return index | 512 × 2 | 146,905.0 | 3,440.0 | 42.70× faster |
| allclose | 3 elements | 9,090.0 | 168.5 | 53.95× faster |
| 3D vector cross product | pre-existing rows | 9,730.0 | 91.9 | 105.88× faster |
| cross | 3 elements | 9,786.5 | 92.3 | 106.03× faster |
| Array protocol: repr | 3 int64 elements | 11,218.5 | 81.9 | 136.98× faster |
| coplanar | 4 points | 12,382.0 | 63.5 | 194.99× faster |
| coplanar | 1,024 points | 747,580.5 | 986.0 | 758.20× faster |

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

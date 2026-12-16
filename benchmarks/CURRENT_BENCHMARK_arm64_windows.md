# nvarray full benchmark (arm64, windows)

**2026-12-16 04:41 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1989/1997**
Median nvarray vs NumPy: **2.86× faster** · Average nvarray vs NumPy: **4.55× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| asarray **NumPy wins** | 1,024 elements | 76.5 | 82.0 | 1.07× slower |
| asarray **NumPy wins** | 3 elements | 77.0 | 82.0 | 1.06× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 76.5 | 79.5 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 76.5 | 79.5 | 1.04× slower |
| Array protocol: len | 3 int64 elements | 51.4 | 51.4 | same speed |
| Array protocol: len | 1,024 int64 elements | 51.4 | 51.4 | same speed |
| Arguments: array copy | 512 × 3, float64 | 100.0 | 100.0 | same speed |
| Arguments: asarray copy | 512 × 3, float64 | 100.0 | 100.0 | same speed |
| Array method: tobytes | 1,024 elements | 197.1 | 192.3 | 1.02× faster |
| Array method: tobytes | 3 elements | 81.3 | 77.3 | 1.05× faster |
| Arguments: asarray copy | 8 × 3, float64 | 100.0 | 95.0 | 1.05× faster |
| Array method: tolist | 3 elements | 100.3 | 92.9 | 1.08× faster |
| Arguments: array copy | 8 × 3, float64 | 110.0 | 100.0 | 1.10× faster |
| Arguments: astype copy | 8 × 3, float64 | 110.0 | 100.0 | 1.10× faster |
| Arguments: astype copy | 512 × 3, float64 | 110.0 | 100.0 | 1.10× faster |
| Array method: transpose | 3 elements | 176.5 | 160.0 | 1.10× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,376.7 | 1,225.9 | 1.12× faster |
| Array protocol: reversed | 3 int64 elements | 207.3 | 184.3 | 1.12× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 56,270.0 | 49,811.5 | 1.13× faster |
| Array method: reshape | 1,024 elements | 138.0 | 120.3 | 1.15× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 50,524.0 | 43,706.0 | 1.16× faster |
| Array method: transpose | 1,024 elements | 175.5 | 151.5 | 1.16× faster |
| Array method: tolist | 1,024 elements | 11,891.0 | 10,068.5 | 1.18× faster |
| Array method: tolist.rows | 3 × 3 float64 | 158.0 | 126.5 | 1.25× faster |
| Array method: reshape | 3 elements | 138.1 | 108.4 | 1.27× faster |
| Array method: ravel | 1,024 elements | 97.9 | 75.8 | 1.29× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,576.0 | 1,219.3 | 1.29× faster |
| Array method: ravel | 3 elements | 97.9 | 75.7 | 1.29× faster |
| Output reuse: isnan | 512 × 3, float64 | 450.0 | 345.0 | 1.30× faster |
| Output reuse: isinf | 512 × 3, float64 | 460.0 | 350.0 | 1.31× faster |
| Output reuse: isfinite | 512 × 3, float64 | 450.0 | 340.0 | 1.32× faster |
| float64 | scalar 3 | 104.5 | 78.5 | 1.33× faster |
| float64 | scalar 1,024 | 104.5 | 78.5 | 1.33× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,600.0 | 1,200.0 | 1.33× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 400.0 | 300.0 | 1.33× faster |
| integer divmod | 1,024 elements, int64 | 1,897.7 | 1,418.2 | 1.34× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,341.5 | 1,001.9 | 1.34× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 51,457.0 | 38,405.0 | 1.34× faster |
| operator.divmod | 1,024 elements | 1,934.0 | 1,432.0 | 1.35× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 112.5 | 83.0 | 1.36× faster |
| Output reuse: sqrt | 512 × 3, float64 | 790.0 | 580.0 | 1.36× faster |
| isinf | 1,024 elements | 416.0 | 301.5 | 1.38× faster |
| divide | 1,024 elements | 492.6 | 355.0 | 1.39× faster |
| iterable | 3 elements | 108.5 | 78.0 | 1.39× faster |
| iterable | 1,024 elements | 108.5 | 78.0 | 1.39× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,600.0 | 1,150.0 | 1.39× faster |
| true divide | 1,024 elements | 494.2 | 354.6 | 1.39× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,795.0 | 4,150.0 | 1.40× faster |
| add | 3 elements | 255.0 | 182.6 | 1.40× faster |
| integer floor divide | 1,024 elements, int64 | 1,401.2 | 1,001.5 | 1.40× faster |
| isnan | 1,024 elements | 422.0 | 301.5 | 1.40× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,830.0 | 4,145.0 | 1.41× faster |
| power | 3 elements | 280.5 | 198.5 | 1.41× faster |
| zeros | 1,024 elements | 229.3 | 161.9 | 1.42× faster |
| nvarray | 1,024 elements | 229.1 | 161.7 | 1.42× faster |
| subtract | 3 elements | 254.1 | 178.3 | 1.43× faster |
| pow | 3 elements | 282.3 | 198.0 | 1.43× faster |
| Arguments: bincount weights | 512 elements | 1,070.0 | 750.0 | 1.43× faster |
| operator.floordiv | 1,024 elements | 1,410.9 | 987.9 | 1.43× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 47,024.5 | 32,915.5 | 1.43× faster |
| multiply | 3 elements | 253.3 | 176.9 | 1.43× faster |
| nvarray | 3 elements | 119.8 | 81.4 | 1.47× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 2,500.0 | 1.48× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 2,500.0 | 1.48× faster |
| integer not equal | 1,024 elements, int64 | 463.9 | 312.9 | 1.48× faster |
| fmin | 1,024 elements | 518.0 | 349.0 | 1.48× faster |
| mod | 3 elements | 273.4 | 183.5 | 1.49× faster |
| maximum | 1,024 elements | 496.2 | 332.4 | 1.49× faster |
| remainder | 3 elements | 273.9 | 183.2 | 1.50× faster |
| minimum | 1,024 elements | 498.7 | 332.6 | 1.50× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 800.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 300.0 | 200.0 | 1.50× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,725.0 | 2,480.0 | 1.50× faster |
| fmax | 1,024 elements | 524.5 | 348.0 | 1.51× faster |
| fmin.different | 1,024 elements | 491.5 | 325.0 | 1.51× faster |
| zeros | 3 elements | 119.5 | 78.9 | 1.51× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 1,500.0 | 1.53× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,600.0 | 8,200.0 | 1.54× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,000.0 | 1,300.0 | 1.54× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,318.0 | 1,501.6 | 1.54× faster |
| interp.periodic | 1,024 elements | 25,309.0 | 16,391.0 | 1.54× faster |
| trunc | 3 elements | 254.5 | 164.5 | 1.55× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,700.0 | 8,200.0 | 1.55× faster |
| Output reuse: trunc | 512 × 3, float64 | 465.0 | 300.0 | 1.55× faster |
| square | 3 elements | 247.0 | 159.0 | 1.55× faster |
| frombuffer.writable | 3 elements | 158.5 | 102.0 | 1.55× faster |
| empty | 3 elements | 120.5 | 77.5 | 1.55× faster |
| Output reuse: degrees | 8 × 3, float64 | 280.0 | 180.0 | 1.56× faster |
| integer less equal | 1,024 elements, int64 | 432.2 | 277.4 | 1.56× faster |
| Arguments: empty like shape | 8 × 3, float64 | 265.0 | 170.0 | 1.56× faster |
| Output reuse: divmod | 8 × 3, float64 | 920.0 | 590.0 | 1.56× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,190.0 | 1,400.0 | 1.56× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,100.0 | 700.0 | 1.57× faster |
| integer operator.not equal | 1,024 elements, int64 | 469.2 | 297.9 | 1.58× faster |
| 3D vector addition | pre-existing rows | 261.8 | 166.2 | 1.58× faster |
| integer greater equal | 1,024 elements, int64 | 438.5 | 277.8 | 1.58× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 980.0 | 620.0 | 1.58× faster |
| integer equal | 1,024 elements, int64 | 436.6 | 275.5 | 1.58× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 1,450.0 | 1.59× faster |
| integer less | 1,024 elements, int64 | 438.2 | 276.1 | 1.59× faster |
| 3D vector component-wise multiplication | pre-existing rows | 260.9 | 164.0 | 1.59× faster |
| power | 1,024 elements | 6,844.2 | 4,297.4 | 1.59× faster |
| 2D vector addition | pre-existing rows | 261.2 | 163.9 | 1.59× faster |
| integer greater | 1,024 elements, int64 | 439.8 | 275.9 | 1.59× faster |
| pow | 1,024 elements | 6,844.9 | 4,293.4 | 1.59× faster |
| frombuffer.writable | 1,024 elements | 163.5 | 102.5 | 1.60× faster |
| 3D vector subtraction | pre-existing rows | 261.6 | 164.0 | 1.60× faster |
| sqrt | 1,024 elements | 616.9 | 386.5 | 1.60× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,760.0 | 9,860.0 | 1.60× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| negative | 1,024 elements | 414.7 | 258.2 | 1.61× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,250.0 | 1,400.0 | 1.61× faster |
| around.decimals | 1,024 elements | 2,095.5 | 1,302.5 | 1.61× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,900.0 | 8,000.0 | 1.61× faster |
| fabs | 3 elements | 246.0 | 152.5 | 1.61× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,600.0 | 7,800.0 | 1.62× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D vector component-wise multiplication | pre-existing rows | 260.5 | 161.2 | 1.62× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,300.0 | 7,600.0 | 1.62× faster |
| Output reuse: square | 8 × 3, float64 | 260.0 | 160.0 | 1.62× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,695.0 | 9,650.0 | 1.63× faster |
| 2D vector subtraction | pre-existing rows | 262.4 | 161.3 | 1.63× faster |
| abs | 1,024 elements | 418.8 | 257.4 | 1.63× faster |
| absolute | 1,024 elements | 419.3 | 257.5 | 1.63× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 13,100.0 | 8,000.0 | 1.64× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,925.0 | 9,710.0 | 1.64× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,400.0 | 1.64× faster |
| sqrt out | 512 elements | 460.0 | 280.0 | 1.64× faster |
| Output reuse: rint | 512 × 3, float64 | 460.0 | 280.0 | 1.64× faster |
| true divide | 3 elements | 254.6 | 154.6 | 1.65× faster |
| ndim | 3 elements | 154.0 | 93.5 | 1.65× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,964.8 | 2,405.2 | 1.65× faster |
| ndim | 1,024 elements | 152.5 | 92.5 | 1.65× faster |
| round.decimals | 1,024 elements | 2,151.5 | 1,302.0 | 1.65× faster |
| floor divide | 3 elements | 273.0 | 164.1 | 1.66× faster |
| divide | 3 elements | 255.3 | 153.4 | 1.66× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| Output reuse: square | 512 × 3, float64 | 450.0 | 270.0 | 1.67× faster |
| logical not | 1,024 elements | 669.8 | 400.6 | 1.67× faster |
| integer operator.greater | 1,024 elements, int64 | 441.0 | 262.9 | 1.68× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,250.0 | 1.68× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,250.0 | 1.68× faster |
| integer operator.less equal | 1,024 elements, int64 | 441.9 | 262.9 | 1.68× faster |
| trunc | 1,024 elements | 444.0 | 264.0 | 1.68× faster |
| Output reuse: log2 | 8 × 3, float64 | 320.0 | 190.0 | 1.68× faster |
| var | 3 elements | 4,596.0 | 2,726.5 | 1.69× faster |
| Output reuse: clip | 512 × 3, float64 | 2,250.0 | 1,330.0 | 1.69× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,300.0 | 1.69× faster |
| integer operator.greater equal | 1,024 elements, int64 | 444.9 | 262.3 | 1.70× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,550.0 | 1,500.0 | 1.70× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,350.0 | 1.70× faster |
| Arguments: empty like shape | 512 × 3, float64 | 290.0 | 170.0 | 1.71× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,280.0 | 750.0 | 1.71× faster |
| integer operator.equal | 1,024 elements, int64 | 448.2 | 262.2 | 1.71× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,200.0 | 700.0 | 1.71× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 700.0 | 1.71× faster |
| Arguments: fromiter count | 8 Python integers | 480.0 | 280.0 | 1.71× faster |
| Output reuse: signbit | 512 × 3, float64 | 420.0 | 245.0 | 1.71× faster |
| empty | 1,024 elements | 141.3 | 82.4 | 1.71× faster |
| var | 1,024 elements | 5,486.5 | 3,194.0 | 1.72× faster |
| integer operator.less | 1,024 elements, int64 | 450.7 | 262.3 | 1.72× faster |
| Arguments: searchsorted right | 512 elements | 640.0 | 370.0 | 1.73× faster |
| ones | 1,024 elements | 711.2 | 410.7 | 1.73× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,000.0 | 7,500.0 | 1.73× faster |
| Output reuse: maximum | 512 × 3, float64 | 920.0 | 530.0 | 1.74× faster |
| Output reuse: minimum | 512 × 3, float64 | 920.0 | 530.0 | 1.74× faster |
| fromiter | 3 elements | 379.0 | 218.0 | 1.74× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,530.0 | 880.0 | 1.74× faster |
| integer minimum | 1,024 elements, int64 | 511.9 | 293.4 | 1.74× faster |
| integer maximum | 1,024 elements, int64 | 513.6 | 293.9 | 1.75× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| left shift | 3 elements | 249.8 | 142.4 | 1.75× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,300.0 | 5,300.0 | 1.75× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,500.0 | 5,400.0 | 1.76× faster |
| Array protocol: unpickle | 3 int64 elements | 1,986.3 | 1,127.6 | 1.76× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,340.0 | 760.0 | 1.76× faster |
| sin out | 8 elements | 300.0 | 170.0 | 1.76× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,000.0 | 1,700.0 | 1.76× faster |
| Output reuse: exp | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| integer add | 3 elements, int64 | 255.1 | 144.5 | 1.77× faster |
| empty like | 3 elements | 206.0 | 116.5 | 1.77× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,300.0 | 1.77× faster |
| array | 3 elements | 220.3 | 124.4 | 1.77× faster |
| Output reuse: amax | 512 × 3, float64 | 9,315.0 | 5,255.0 | 1.77× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 800.0 | 450.0 | 1.78× faster |
| fmin | 3 elements | 284.5 | 160.0 | 1.78× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,400.0 | 7,500.0 | 1.79× faster |
| atleast 1d | 3 elements | 229.0 | 128.0 | 1.79× faster |
| Output reuse: arctan | 8 × 3, float64 | 340.0 | 190.0 | 1.79× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 12,800.0 | 7,150.0 | 1.79× faster |
| atleast 1d | 1,024 elements | 227.5 | 127.0 | 1.79× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,050.0 | 1,700.0 | 1.79× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,300.0 | 7,400.0 | 1.80× faster |
| arcsinh | 3 elements | 270.5 | 150.5 | 1.80× faster |
| fmax | 3 elements | 287.0 | 159.5 | 1.80× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| where(condition): 1d | 8 elements | 270.0 | 150.0 | 1.80× faster |
| Arguments: transpose axes | 512 × 3, float64 | 360.0 | 200.0 | 1.80× faster |
| Output reuse: trunc | 8 × 3, float64 | 270.0 | 150.0 | 1.80× faster |
| Output reuse: radians | 8 × 3, float64 | 270.0 | 150.0 | 1.80× faster |
| Output reuse: tan | 512 × 3, float64 | 4,590.0 | 2,550.0 | 1.80× faster |
| right shift | 3 elements | 251.3 | 139.5 | 1.80× faster |
| Array method: prod | 1,024 elements | 1,679.5 | 932.0 | 1.80× faster |
| Output reuse: floor | 512 × 3, float64 | 470.0 | 260.0 | 1.81× faster |
| square | 1,024 elements | 437.5 | 242.0 | 1.81× faster |
| Array method: flatten | 3 elements | 164.6 | 90.9 | 1.81× faster |
| size | 3 elements | 184.0 | 101.5 | 1.81× faster |
| Array method: copy | 3 elements | 163.7 | 90.1 | 1.82× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,900.0 | 7,100.0 | 1.82× faster |
| size | 1,024 elements | 184.5 | 101.5 | 1.82× faster |
| Output reuse: amin | 512 × 3, float64 | 9,290.0 | 5,110.0 | 1.82× faster |
| arcsin | 3 elements | 262.0 | 144.0 | 1.82× faster |
| Output reuse: divide | 512 × 3, float64 | 710.0 | 390.0 | 1.82× faster |
| copysign | 1,024 elements | 704.5 | 386.5 | 1.82× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| Arguments: transpose axes | 8 × 3, float64 | 365.0 | 200.0 | 1.83× faster |
| Output reuse: sinh | 8 × 3, float64 | 365.0 | 200.0 | 1.83× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,535.0 | 8,510.0 | 1.83× faster |
| floor divide | 1,024 elements | 7,522.9 | 4,116.4 | 1.83× faster |
| bitwise xor | 1,024 elements | 465.6 | 254.5 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,100.0 | 600.0 | 1.83× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,200.0 | 7,200.0 | 1.83× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 550.0 | 300.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,200.0 | 1.83× faster |
| integer floor divide | 3 elements, int64 | 252.3 | 137.3 | 1.84× faster |
| Output reuse: ceil | 512 × 3, float64 | 460.0 | 250.0 | 1.84× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,250.0 | 7,200.0 | 1.84× faster |
| bitwise or | 1,024 elements | 472.1 | 256.3 | 1.84× faster |
| integer subtract | 1,024 elements, int64 | 474.9 | 257.7 | 1.84× faster |
| integer multiply | 3 elements, int64 | 252.8 | 137.1 | 1.84× faster |
| isfinite | 1,024 elements | 419.0 | 227.0 | 1.85× faster |
| bitwise and | 1,024 elements | 471.8 | 255.5 | 1.85× faster |
| arctan | 3 elements | 263.0 | 142.0 | 1.85× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 1,400.0 | 1.86× faster |
| expm1 | 3 elements | 260.5 | 140.0 | 1.86× faster |
| add | 1,024 elements | 488.1 | 261.6 | 1.87× faster |
| sinh | 3 elements | 273.0 | 146.0 | 1.87× faster |
| Array method: copy | 1,024 elements | 333.1 | 178.1 | 1.87× faster |
| full | 1,024 elements | 654.5 | 349.5 | 1.87× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 750.0 | 400.0 | 1.88× faster |
| unique: return counts | 512 elements | 7,200.0 | 3,830.0 | 1.88× faster |
| exp | 3 elements | 251.0 | 133.5 | 1.88× faster |
| Output reuse: log | 8 × 3, float64 | 320.0 | 170.0 | 1.88× faster |
| multiply | 1,024 elements | 483.5 | 256.8 | 1.88× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,900.0 | 6,850.0 | 1.88× faster |
| log | 3 elements | 251.5 | 133.5 | 1.88× faster |
| 3D vector component-wise division | pre-existing rows | 257.3 | 136.4 | 1.89× faster |
| Arguments: sort descending | 512 × 3, float64 | 8,250.0 | 4,370.0 | 1.89× faster |
| Output reuse: expm1 | 8 × 3, float64 | 340.0 | 180.0 | 1.89× faster |
| fmin.different | 3 elements | 257.0 | 136.0 | 1.89× faster |
| integer subtract | 3 elements, int64 | 257.0 | 135.8 | 1.89× faster |
| rint | 3 elements | 249.0 | 131.5 | 1.89× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,515.0 | 800.0 | 1.89× faster |
| Output reuse: arcsin | 8 × 3, float64 | 360.0 | 190.0 | 1.89× faster |
| not equal | 1,024 elements | 589.4 | 310.5 | 1.90× faster |
| bitwise and | 3 elements | 252.9 | 133.2 | 1.90× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 950.0 | 500.0 | 1.90× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 950.0 | 500.0 | 1.90× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 950.0 | 500.0 | 1.90× faster |
| Output reuse: less equal | 512 × 3, float64 | 780.0 | 410.0 | 1.90× faster |
| log1p | 3 elements | 268.5 | 141.0 | 1.90× faster |
| subtract | 1,024 elements | 487.6 | 256.0 | 1.90× faster |
| flip | 1,024 elements | 364.5 | 191.0 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| where(condition): 2d | 8 × 2 | 440.0 | 230.0 | 1.91× faster |
| bitwise xor | 3 elements | 253.6 | 132.5 | 1.91× faster |
| bitwise or | 3 elements | 256.3 | 133.9 | 1.91× faster |
| nanmax | 1,024 elements, finite/NaN | 1,776.5 | 927.5 | 1.92× faster |
| 2D vector component-wise division | pre-existing rows | 256.5 | 133.9 | 1.92× faster |
| log10 | 3 elements | 263.5 | 137.5 | 1.92× faster |
| Output reuse: abs | 512 × 3, float64 | 480.0 | 250.0 | 1.92× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,300.0 | 1.92× faster |
| frombuffer | 3 elements | 164.5 | 85.5 | 1.92× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 1,350.0 | 1.93× faster |
| Output reuse: not equal | 512 × 3, float64 | 790.0 | 410.0 | 1.93× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,700.0 | 1,400.0 | 1.93× faster |
| flip | 3 elements | 365.5 | 189.5 | 1.93× faster |
| integer less equal | 3 elements, int64 | 253.0 | 130.9 | 1.93× faster |
| integer mod | 3 elements, int64 | 254.3 | 131.3 | 1.94× faster |
| integer remainder | 3 elements, int64 | 254.5 | 131.4 | 1.94× faster |
| integer power | 3 elements, int64 | 252.4 | 130.3 | 1.94× faster |
| Output reuse: power | 512 × 3, float64 | 10,160.0 | 5,240.0 | 1.94× faster |
| Output reuse: greater equal | 512 × 3, float64 | 795.0 | 410.0 | 1.94× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 330.0 | 170.0 | 1.94× faster |
| Arguments: bincount weights | 8 elements | 370.0 | 190.0 | 1.95× faster |
| Output reuse: log1p | 8 × 3, float64 | 370.0 | 190.0 | 1.95× faster |
| integer greater | 3 elements, int64 | 253.8 | 130.1 | 1.95× faster |
| Output reuse: less | 512 × 3, float64 | 800.0 | 410.0 | 1.95× faster |
| Output reuse: greater | 512 × 3, float64 | 800.0 | 410.0 | 1.95× faster |
| integer pow | 3 elements, int64 | 254.0 | 130.1 | 1.95× faster |
| integer equal | 3 elements, int64 | 254.9 | 130.3 | 1.96× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 900.0 | 460.0 | 1.96× faster |
| integer not equal | 3 elements, int64 | 253.4 | 129.5 | 1.96× faster |
| nanmin | 1,024 elements, finite/NaN | 1,801.5 | 920.5 | 1.96× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 473.6 | 241.9 | 1.96× faster |
| unravel index | 3 elements | 513.0 | 262.0 | 1.96× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,350.0 | 1,200.0 | 1.96× faster |
| Output reuse: negative | 512 × 3, float64 | 470.0 | 240.0 | 1.96× faster |
| log2 | 3 elements | 258.5 | 132.0 | 1.96× faster |
| integer less | 3 elements, int64 | 254.2 | 129.8 | 1.96× faster |
| signbit | 1,024 elements | 406.5 | 207.5 | 1.96× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,460.0 | 1,765.0 | 1.96× faster |
| integer operator.subtract | 1,024 elements, int64 | 477.4 | 243.2 | 1.96× faster |
| Array method: flatten | 1,024 elements | 351.8 | 179.2 | 1.96× faster |
| frombuffer | 1,024 elements | 167.0 | 85.0 | 1.96× faster |
| logical xor | 3 elements | 253.6 | 129.0 | 1.97× faster |
| Array method: astype | 3 elements | 205.3 | 104.4 | 1.97× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 590.0 | 300.0 | 1.97× faster |
| Output reuse: floor divide | 8 × 3, float64 | 610.0 | 310.0 | 1.97× faster |
| less equal | 3 elements | 260.2 | 131.9 | 1.97× faster |
| signbit | 3 elements | 256.5 | 130.0 | 1.97× faster |
| logical and | 1,024 elements | 1,000.8 | 507.1 | 1.97× faster |
| Output reuse: equal | 512 × 3, float64 | 810.0 | 410.0 | 1.98× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 478.2 | 241.7 | 1.98× faster |
| isscalar | 1,024 elements | 429.0 | 216.5 | 1.98× faster |
| divmod | 1,024 elements | 7,944.5 | 4,002.5 | 1.98× faster |
| integer greater equal | 3 elements, int64 | 257.3 | 129.6 | 1.99× faster |
| rint | 1,024 elements | 428.0 | 215.5 | 1.99× faster |
| empty like | 1,024 elements | 226.5 | 114.0 | 1.99× faster |
| logical or | 3 elements | 258.9 | 130.0 | 1.99× faster |
| arctan2 | 3 elements | 276.1 | 138.6 | 1.99× faster |
| operator.xor | 1,024 elements | 479.4 | 240.6 | 1.99× faster |
| not equal | 3 elements | 260.2 | 130.5 | 1.99× faster |
| rad2deg | 3 elements | 237.5 | 119.0 | 2.00× faster |
| greater | 3 elements | 261.4 | 130.8 | 2.00× faster |
| equal | 3 elements | 260.7 | 130.4 | 2.00× faster |
| right shift | 1,024 elements | 522.1 | 261.1 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 600.0 | 300.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,400.0 | 2,700.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,250.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,250.0 | 2.00× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 8,400.0 | 4,200.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 300.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 500.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 400.0 | 200.0 | 2.00× faster |
| degrees | 3 elements | 237.2 | 118.6 | 2.00× faster |
| in-place floor divide | 1,024 elements | 1,700.0 | 850.0 | 2.00× faster |
| Output reuse: floor | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: vecdot | 8 × 3, float64 | 560.0 | 280.0 | 2.00× faster |
| Output reuse: invert | 512 × 3, int64 | 470.0 | 235.0 | 2.00× faster |
| isscalar | 3 elements | 440.0 | 220.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 600.0 | 299.9 | 2.00× faster |
| diagonal | 1 × 3 | 461.0 | 230.0 | 2.00× faster |
| less | 3 elements | 261.9 | 130.6 | 2.01× faster |
| isinf | 3 elements | 254.0 | 126.5 | 2.01× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 11,500.0 | 5,700.0 | 2.02× faster |
| expm1 | 1,024 elements | 3,015.5 | 1,494.0 | 2.02× faster |
| isnan | 3 elements | 255.5 | 126.5 | 2.02× faster |
| radians | 3 elements | 232.4 | 115.0 | 2.02× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,550.0 | 1,750.0 | 2.03× faster |
| operator.divmod | 3 elements | 559.3 | 275.0 | 2.03× faster |
| integer multiply | 1,024 elements, int64 | 764.3 | 375.4 | 2.04× faster |
| greater equal | 3 elements | 265.2 | 130.2 | 2.04× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,500.0 | 2,700.0 | 2.04× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,500.0 | 2,700.0 | 2.04× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,500.0 | 2,700.0 | 2.04× faster |
| Output reuse: concatenate | 8 × 3, float64 | 550.0 | 270.0 | 2.04× faster |
| operator.left shift | 3 elements | 260.9 | 127.8 | 2.04× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,450.0 | 1,200.0 | 2.04× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,450.0 | 1,200.0 | 2.04× faster |
| full like | 1,024 elements | 801.5 | 392.0 | 2.04× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,810.0 | 880.0 | 2.06× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,700.0 | 5,200.0 | 2.06× faster |
| integer operator.add | 3 elements, int64 | 262.2 | 127.3 | 2.06× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,300.0 | 5,000.0 | 2.06× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,300.0 | 5,000.0 | 2.06× faster |
| Array protocol: pickle | 3 int64 elements | 3,214.9 | 1,560.3 | 2.06× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 6,700.0 | 3,250.0 | 2.06× faster |
| Output reuse: copysign | 512 × 3, float64 | 970.0 | 470.0 | 2.06× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 1,500.0 | 2.07× faster |
| round.decimals | 3 elements | 1,478.0 | 714.0 | 2.07× faster |
| isfinite | 3 elements | 262.0 | 126.5 | 2.07× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 8,300.0 | 4,000.0 | 2.08× faster |
| operator.right shift | 3 elements | 260.1 | 125.3 | 2.08× faster |
| deg2rad | 3 elements | 238.1 | 114.7 | 2.08× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| sqrt out | 8 elements | 260.0 | 125.0 | 2.08× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,000.0 | 4,800.0 | 2.08× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,000.0 | 4,800.0 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| linspace: dtype=float64 | 512 samples | 3,250.0 | 1,560.0 | 2.08× faster |
| Output reuse: invert | 8 × 3, int64 | 250.0 | 120.0 | 2.08× faster |
| left shift | 1,024 elements | 508.2 | 243.9 | 2.08× faster |
| integer divmod | 3 elements, int64 | 543.6 | 260.8 | 2.08× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,200.0 | 3,930.0 | 2.09× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,600.0 | 4,600.0 | 2.09× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,750.0 | 5,150.0 | 2.09× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,550.0 | 1,700.0 | 2.09× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,550.0 | 1,700.0 | 2.09× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11,300.0 | 5,400.0 | 2.09× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,350.0 | 1,600.0 | 2.09× faster |
| bincount | 3 elements | 274.5 | 131.0 | 2.10× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,300.0 | 3,000.0 | 2.10× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,100.0 | 1,000.0 | 2.10× faster |
| Output reuse: arccos | 512 × 3, float64 | 5,505.0 | 2,620.0 | 2.10× faster |
| repeat | 1,024 elements | 1,707.5 | 812.5 | 2.10× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 8,200.0 | 3,900.0 | 2.10× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 820.0 | 390.0 | 2.10× faster |
| Output reuse: divmod | 512 × 3, float64 | 12,810.0 | 6,080.0 | 2.11× faster |
| shape | 3 elements | 164.5 | 78.0 | 2.11× faster |
| around.decimals | 3 elements | 1,481.0 | 700.5 | 2.11× faster |
| shape | 1,024 elements | 165.0 | 78.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| Output reuse: log10 | 8 × 3, float64 | 360.0 | 170.0 | 2.12× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,230.0 | 580.0 | 2.12× faster |
| operator.right shift | 1,024 elements | 536.7 | 252.8 | 2.12× faster |
| integer operator.multiply | 3 elements, int64 | 259.4 | 122.1 | 2.12× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 8,500.0 | 4,000.0 | 2.12× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 850.0 | 400.0 | 2.12× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 850.0 | 400.0 | 2.12× faster |
| Output reuse: tan | 8 × 3, float64 | 340.0 | 160.0 | 2.12× faster |
| ones like | 1,024 elements | 933.5 | 439.0 | 2.13× faster |
| Output reuse: fmax | 512 × 3, float64 | 830.0 | 390.0 | 2.13× faster |
| operator.floordiv | 3 elements | 261.4 | 122.7 | 2.13× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,800.0 | 4,600.0 | 2.13× faster |
| less equal | 1,024 elements | 589.6 | 276.5 | 2.13× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 320.0 | 150.0 | 2.13× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 320.0 | 150.0 | 2.13× faster |
| less | 1,024 elements | 587.9 | 274.6 | 2.14× faster |
| Output reuse: floor divide | 512 × 3, float64 | 12,550.0 | 5,860.0 | 2.14× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 1,400.0 | 2.14× faster |
| Output reuse: cos | 8 × 3, float64 | 300.0 | 140.0 | 2.14× faster |
| integer operator.subtract | 3 elements, int64 | 262.4 | 122.3 | 2.15× faster |
| greater | 1,024 elements | 589.4 | 274.6 | 2.15× faster |
| logical and | 3 elements | 258.5 | 120.4 | 2.15× faster |
| greater equal | 1,024 elements | 592.9 | 275.4 | 2.15× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 1,300.0 | 2.15× faster |
| equal | 1,024 elements | 591.6 | 274.5 | 2.16× faster |
| integer operator.multiply | 1,024 elements, int64 | 775.8 | 359.8 | 2.16× faster |
| copysign | 3 elements | 272.0 | 126.0 | 2.16× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,830.0 | 1,310.0 | 2.16× faster |
| tan | 1,024 elements | 3,705.1 | 1,715.0 | 2.16× faster |
| result type | 3 elements | 143.3 | 66.3 | 2.16× faster |
| result type | 1,024 elements | 143.6 | 66.4 | 2.16× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 650.0 | 300.0 | 2.17× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 650.0 | 300.0 | 2.17× faster |
| diagonal | 32 × 32 | 489.0 | 225.5 | 2.17× faster |
| Output reuse: exp | 512 × 3, float64 | 3,240.0 | 1,490.0 | 2.17× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 1,700.0 | 2.18× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 610.0 | 280.0 | 2.18× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,100.0 | 2.18× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,100.0 | 2.18× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,920.0 | 880.0 | 2.18× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,100.0 | 2.18× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 6,550.0 | 3,000.0 | 2.18× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 415.0 | 190.0 | 2.18× faster |
| Output reuse: fmin | 512 × 3, float64 | 830.0 | 380.0 | 2.18× faster |
| operator.left shift | 1,024 elements | 511.9 | 234.2 | 2.19× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,750.0 | 800.0 | 2.19× faster |
| Array method: min | 1,024 elements | 488.1 | 222.9 | 2.19× faster |
| exp | 1,024 elements | 2,298.0 | 1,049.0 | 2.19× faster |
| Output reuse: sign | 512 × 3, float64 | 1,030.0 | 470.0 | 2.19× faster |
| copy | 1,024 elements | 492.0 | 224.5 | 2.19× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,850.0 | 1,300.0 | 2.19× faster |
| integer operator.bitwise or | 3 elements, int64 | 262.3 | 119.6 | 2.19× faster |
| integer operator.bitwise and | 3 elements, int64 | 263.2 | 119.8 | 2.20× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,000.0 | 2.20× faster |
| operator.xor | 3 elements | 262.4 | 119.2 | 2.20× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 860.0 | 390.0 | 2.21× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,650.0 | 1,200.0 | 2.21× faster |
| where(condition): 1d | 512 elements | 1,150.0 | 520.0 | 2.21× faster |
| hypot | 3 elements | 256.1 | 115.7 | 2.21× faster |
| squeeze | 1 × 16 × 64 | 240.5 | 108.5 | 2.22× faster |
| Array method: max | 1,024 elements | 489.6 | 220.4 | 2.22× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 450.0 | 2.22× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,000.0 | 900.0 | 2.22× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,000.0 | 899.9 | 2.22× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 242.8 | 109.0 | 2.23× faster |
| integer operator.remainder | 3 elements, int64 | 262.0 | 117.4 | 2.23× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,380.0 | 1,960.0 | 2.23× faster |
| integer operator.power | 3 elements, int64 | 259.7 | 115.6 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 899.9 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 899.9 | 400.0 | 2.25× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 800.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 800.0 | 2.25× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 400.0 | 2.25× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 450.0 | 200.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 900.0 | 400.0 | 2.25× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 450.0 | 200.0 | 2.25× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 990.0 | 440.0 | 2.25× faster |
| Output reuse: abs | 8 × 3, float64 | 270.0 | 120.0 | 2.25× faster |
| Output reuse: negative | 8 × 3, float64 | 270.0 | 120.0 | 2.25× faster |
| Output reuse: positive | 8 × 3, float64 | 270.0 | 120.0 | 2.25× faster |
| Output reuse: sign | 8 × 3, float64 | 270.0 | 120.0 | 2.25× faster |
| Output reuse: logical not | 8 × 3, float64 | 270.0 | 120.0 | 2.25× faster |
| integer add | 1,024 elements, int64 | 477.3 | 212.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,050.0 | 1,350.0 | 2.26× faster |
| arctan | 1,024 elements | 3,580.5 | 1,584.5 | 2.26× faster |
| Output reuse: sqrt | 8 × 3, float64 | 260.0 | 115.0 | 2.26× faster |
| concatenate | 3 elements | 407.0 | 180.0 | 2.26× faster |
| integer operator.less equal | 3 elements, int64 | 263.9 | 116.3 | 2.27× faster |
| Arguments: astype dtype | 8 × 3, float64 | 250.0 | 110.0 | 2.27× faster |
| Output reuse: rint | 8 × 3, float64 | 250.0 | 110.0 | 2.27× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,205.0 | 2,290.0 | 2.27× faster |
| integer operator.equal | 3 elements, int64 | 265.0 | 116.3 | 2.28× faster |
| integer operator.greater | 3 elements, int64 | 264.4 | 116.0 | 2.28× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 700.0 | 2.29× faster |
| Output reuse: sin | 8 × 3, float64 | 320.0 | 140.0 | 2.29× faster |
| integer negative | 1,024 elements, int64 | 414.7 | 181.1 | 2.29× faster |
| integer operator.not equal | 3 elements, int64 | 265.4 | 115.9 | 2.29× faster |
| integer operator.less | 3 elements, int64 | 265.4 | 115.8 | 2.29× faster |
| integer absolute | 1,024 elements, int64 | 422.0 | 184.0 | 2.29× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,350.0 | 2.30× faster |
| bool | scalar 3 | 177.0 | 77.0 | 2.30× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,000.0 | 2.30× faster |
| bitwise invert | 1,024 elements | 417.6 | 181.5 | 2.30× faster |
| Arguments: interp period | 512 elements | 10,745.0 | 4,670.0 | 2.30× faster |
| Output reuse: cos | 512 × 3, float64 | 4,190.0 | 1,820.0 | 2.30× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,800.0 | 1,650.0 | 2.30× faster |
| ceil | 1,024 elements | 413.9 | 179.7 | 2.30× faster |
| integer operator.greater equal | 3 elements, int64 | 267.8 | 116.1 | 2.31× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,015.0 | 440.0 | 2.31× faster |
| count nonzero | 3 elements | 218.0 | 94.5 | 2.31× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,850.0 | 800.0 | 2.31× faster |
| linspace: retstep=True | 512 samples | 3,030.0 | 1,310.0 | 2.31× faster |
| integer positive | 1,024 elements, int64 | 421.6 | 182.1 | 2.32× faster |
| bitwise not | 1,024 elements | 418.5 | 180.7 | 2.32× faster |
| invert | 1,024 elements | 418.5 | 180.7 | 2.32× faster |
| integer abs | 1,024 elements, int64 | 426.7 | 184.2 | 2.32× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,020.0 | 440.0 | 2.32× faster |
| cos | 1,024 elements | 2,843.4 | 1,225.5 | 2.32× faster |
| Output reuse: add | 512 × 3, float64 | 650.0 | 280.0 | 2.32× faster |
| Output reuse: subtract | 512 × 3, float64 | 650.0 | 280.0 | 2.32× faster |
| arccos | 3 elements | 244.5 | 105.3 | 2.32× faster |
| atleast 2d | 1,024 elements | 398.5 | 171.5 | 2.32× faster |
| sin | 3 elements | 247.5 | 106.3 | 2.33× faster |
| cos | 3 elements | 238.4 | 102.2 | 2.33× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 699.9 | 300.0 | 2.33× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 700.0 | 300.0 | 2.33× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 560.0 | 240.0 | 2.33× faster |
| Output reuse: arccos | 8 × 3, float64 | 350.0 | 150.0 | 2.33× faster |
| Output reuse: power | 8 × 3, float64 | 560.0 | 240.0 | 2.33× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,100.0 | 899.9 | 2.33× faster |
| floor | 1,024 elements | 418.9 | 179.3 | 2.34× faster |
| atleast 2d | 3 elements | 401.0 | 171.5 | 2.34× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 11,500.0 | 4,900.0 | 2.35× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,150.0 | 2.35× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,300.0 | 1,400.0 | 2.36× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 990.0 | 420.0 | 2.36× faster |
| integer operator.add | 1,024 elements, int64 | 478.8 | 202.6 | 2.36× faster |
| Output reuse: ceil | 8 × 3, float64 | 260.0 | 110.0 | 2.36× faster |
| copy | 3 elements | 325.0 | 137.5 | 2.36× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,300.0 | 5,200.0 | 2.37× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 5,100.0 | 2.37× faster |
| tan | 3 elements | 247.9 | 104.4 | 2.37× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 950.0 | 400.0 | 2.38× faster |
| prod | 1,024 elements | 2,126.0 | 893.0 | 2.38× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,000.0 | 6,300.0 | 2.38× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,200.0 | 4,700.0 | 2.38× faster |
| bitwise invert | 3 elements | 237.1 | 99.4 | 2.39× faster |
| integer negative | 3 elements, int64 | 236.7 | 99.2 | 2.39× faster |
| bitwise not | 3 elements | 237.0 | 99.3 | 2.39× faster |
| Output reuse: multiply | 512 × 3, float64 | 645.0 | 270.0 | 2.39× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,300.0 | 6,400.0 | 2.39× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,565.0 | 5,250.0 | 2.39× faster |
| integer operator.negative | 1,024 elements, int64 | 417.3 | 174.3 | 2.39× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,350.0 | 6,400.0 | 2.40× faster |
| bool | scalar 1,024 | 183.5 | 76.5 | 2.40× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,000.0 | 6,250.0 | 2.40× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 250.0 | 2.40× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,000.0 | 2.40× faster |
| indices | 32 × 32 | 2,347.5 | 977.0 | 2.40× faster |
| integer operator.absolute | 1,024 elements, int64 | 425.2 | 176.8 | 2.40× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,400.0 | 6,400.0 | 2.41× faster |
| integer maximum | 3 elements, int64 | 255.5 | 106.1 | 2.41× faster |
| invert | 3 elements | 239.9 | 99.6 | 2.41× faster |
| logical not | 3 elements | 241.2 | 100.1 | 2.41× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,750.0 | 2,800.0 | 2.41× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,550.0 | 2,300.0 | 2.41× faster |
| Output reuse: sum | 512 × 3, float64 | 4,035.0 | 1,670.0 | 2.42× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| Output reuse: fabs | 8 × 3, float64 | 290.0 | 120.0 | 2.42× faster |
| Array method: all | 1,024 elements | 1,133.8 | 468.4 | 2.42× faster |
| integer operator.positive | 1,024 elements, int64 | 423.9 | 175.1 | 2.42× faster |
| integer positive | 3 elements, int64 | 236.8 | 97.6 | 2.43× faster |
| integer minimum | 3 elements, int64 | 256.7 | 105.7 | 2.43× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 700.0 | 2.43× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 700.0 | 2.43× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,550.0 | 6,400.0 | 2.43× faster |
| positive | 3 elements | 238.9 | 98.3 | 2.43× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 14,600.1 | 6,000.0 | 2.43× faster |
| linspace: dtype=bool | 512 samples | 3,700.0 | 1,520.0 | 2.43× faster |
| Output reuse: add | 8 × 3, float64 | 390.0 | 160.0 | 2.44× faster |
| Output reuse: divide | 8 × 3, float64 | 390.0 | 160.0 | 2.44× faster |
| arcsin | 1,024 elements | 4,216.0 | 1,728.0 | 2.44× faster |
| isclose | 1,024 elements | 10,552.0 | 4,319.0 | 2.44× faster |
| integer abs | 3 elements, int64 | 238.3 | 97.5 | 2.44× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,500.0 | 2,250.0 | 2.44× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 9,300.0 | 3,800.0 | 2.45× faster |
| integer absolute | 3 elements, int64 | 238.9 | 97.6 | 2.45× faster |
| Arguments: index range | 512 × 3, float64 | 17,140.0 | 6,990.0 | 2.45× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,100.0 | 2.45× faster |
| Arguments: tobytes order | 8 × 3, float64 | 270.0 | 110.0 | 2.45× faster |
| Output reuse: isnan | 8 × 3, float64 | 270.0 | 110.0 | 2.45× faster |
| Output reuse: isinf | 8 × 3, float64 | 270.0 | 110.0 | 2.45× faster |
| Output reuse: isfinite | 8 × 3, float64 | 270.0 | 110.0 | 2.45× faster |
| Output reuse: signbit | 8 × 3, float64 | 270.0 | 110.0 | 2.45× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 307.0 | 125.0 | 2.46× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,650.0 | 2,300.0 | 2.46× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,600.0 | 650.0 | 2.46× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,600.0 | 650.0 | 2.46× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,225.0 | 1,310.0 | 2.46× faster |
| sign | 3 elements | 242.8 | 98.6 | 2.46× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 370.0 | 150.0 | 2.47× faster |
| reshape | 1,024 elements | 456.5 | 185.0 | 2.47× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,180.0 | 2,500.0 | 2.47× faster |
| arange | 1,024 elements | 446.3 | 179.9 | 2.48× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,400.0 | 6,200.0 | 2.48× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,600.0 | 2,250.0 | 2.49× faster |
| arccos | 1,024 elements | 4,388.8 | 1,762.0 | 2.49× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 300.0 | 2.50× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,500.0 | 1,400.0 | 2.50× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 750.0 | 300.0 | 2.50× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 750.0 | 300.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 500.0 | 200.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 400.0 | 2.50× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 500.0 | 200.0 | 2.50× faster |
| in-place mod | 3 elements | 500.0 | 200.0 | 2.50× faster |
| in-place bitwise xor | 3 elements | 500.0 | 200.0 | 2.50× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 400.0 | 160.0 | 2.50× faster |
| Output reuse: subtract | 8 × 3, float64 | 400.0 | 160.0 | 2.50× faster |
| Output reuse: multiply | 8 × 3, float64 | 400.0 | 160.0 | 2.50× faster |
| maximum | 3 elements | 262.4 | 104.9 | 2.50× faster |
| minimum | 3 elements | 263.0 | 104.8 | 2.51× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,310.0 | 920.0 | 2.51× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,650.0 | 1,050.0 | 2.52× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,100.0 | 3,600.0 | 2.53× faster |
| mod | 1,024 elements | 7,501.5 | 2,963.5 | 2.53× faster |
| remainder | 1,024 elements | 7,500.4 | 2,962.6 | 2.53× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,300.0 | 2.54× faster |
| integer operator.invert | 1,024 elements, int64 | 427.2 | 168.2 | 2.54× faster |
| normalize | 1,024 elements | 1,885.6 | 741.2 | 2.54× faster |
| where | 1,024 elements | 1,098.3 | 431.5 | 2.55× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,020.0 | 400.0 | 2.55× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 900.0 | 2.56× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 900.0 | 2.56× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 900.0 | 2.56× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 410.0 | 160.0 | 2.56× faster |
| Output reuse: fmax | 8 × 3, float64 | 410.0 | 160.0 | 2.56× faster |
| transpose | 1 × 3 | 277.0 | 108.0 | 2.56× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,800.0 | 2,650.0 | 2.57× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 900.0 | 350.0 | 2.57× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 350.0 | 2.57× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,650.0 | 3,750.0 | 2.57× faster |
| take | 1,024 elements | 2,454.5 | 953.5 | 2.57× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,300.0 | 4,000.0 | 2.58× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,050.0 | 3,900.0 | 2.58× faster |
| linspace: dtype=int64 | 512 samples | 4,030.0 | 1,560.0 | 2.58× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 650.0 | 250.0 | 2.60× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,575.0 | 990.0 | 2.60× faster |
| logical or | 1,024 elements | 1,002.2 | 384.5 | 2.61× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,400.0 | 1,300.0 | 2.62× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 680.0 | 260.0 | 2.62× faster |
| linspace: array endpoints, axis=1 | 512 samples | 11,815.0 | 4,510.0 | 2.62× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,800.0 | 4,500.0 | 2.62× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,300.0 | 4,300.0 | 2.63× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,050.0 | 1,160.0 | 2.63× faster |
| abs | 3 elements | 241.4 | 91.5 | 2.64× faster |
| Arguments: tobytes order | 512 × 3, float64 | 950.0 | 360.0 | 2.64× faster |
| Output reuse: sin | 512 × 3, float64 | 4,540.0 | 1,720.0 | 2.64× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,100.0 | 4,200.0 | 2.64× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,700.0 | 1,400.0 | 2.64× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,700.0 | 1,400.0 | 2.64× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 14,800.0 | 5,600.0 | 2.64× faster |
| transpose | 16 × 64 | 284.5 | 107.5 | 2.65× faster |
| int64 | scalar 3 | 198.5 | 75.0 | 2.65× faster |
| intp | scalar 3 | 198.5 | 75.0 | 2.65× faster |
| logical xor | 1,024 elements | 911.7 | 344.2 | 2.65× faster |
| Output reuse: remainder | 8 × 3, float64 | 610.0 | 230.0 | 2.65× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 690.0 | 260.0 | 2.65× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 690.0 | 260.0 | 2.65× faster |
| Output reuse: left shift | 512 × 3, int64 | 690.0 | 260.0 | 2.65× faster |
| Output reuse: right shift | 512 × 3, int64 | 690.0 | 260.0 | 2.65× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,700.0 | 4,400.0 | 2.66× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 799.9 | 300.0 | 2.67× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 799.9 | 300.0 | 2.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 800.0 | 300.0 | 2.67× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 750.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 600.0 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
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
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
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
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 800.0 | 300.0 | 2.67× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 800.0 | 300.0 | 2.67× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 800.0 | 300.0 | 2.67× faster |
| in-place power | 1,024 elements | 800.0 | 300.0 | 2.67× faster |
| 3D vector absolute value | pre-existing rows | 245.3 | 91.8 | 2.67× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 15,000.0 | 5,600.0 | 2.68× faster |
| Array method: min | 3 elements | 377.1 | 140.7 | 2.68× faster |
| absolute | 3 elements | 245.3 | 91.4 | 2.68× faster |
| integer operator.negative | 3 elements, int64 | 240.9 | 89.7 | 2.69× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,150.0 | 800.0 | 2.69× faster |
| sqrt | 3 elements | 241.4 | 89.7 | 2.69× faster |
| integer pow | 1,024 elements, int64 | 1,298.4 | 482.4 | 2.69× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,330.0 | 2,720.0 | 2.69× faster |
| sinh | 1,024 elements | 4,923.0 | 1,826.5 | 2.70× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,000.0 | 2.70× faster |
| Output reuse: fmin | 8 × 3, float64 | 405.0 | 150.0 | 2.70× faster |
| Array method: max | 3 elements | 377.8 | 139.8 | 2.70× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,600.0 | 1,700.0 | 2.71× faster |
| Array method: prod | 3 elements | 441.5 | 163.0 | 2.71× faster |
| 2D vector absolute value | pre-existing rows | 245.3 | 90.5 | 2.71× faster |
| 3D vector unary plus | pre-existing rows | 238.8 | 88.1 | 2.71× faster |
| integer power | 1,024 elements, int64 | 1,297.5 | 478.4 | 2.71× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| Output reuse: sinh | 512 × 3, float64 | 7,180.0 | 2,645.0 | 2.71× faster |
| array equiv | 3 elements | 1,053.0 | 387.5 | 2.72× faster |
| negative | 3 elements | 243.3 | 89.5 | 2.72× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,400.0 | 1,250.0 | 2.72× faster |
| integer true divide | 1,024 elements, int64 | 1,680.0 | 616.9 | 2.72× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,350.0 | 3,800.0 | 2.72× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,200.0 | 4,100.0 | 2.73× faster |
| integer divide | 1,024 elements, int64 | 1,686.1 | 616.5 | 2.73× faster |
| floor | 3 elements | 240.4 | 87.8 | 2.74× faster |
| integer operator.invert | 3 elements, int64 | 244.9 | 89.4 | 2.74× faster |
| integer operator.positive | 3 elements, int64 | 242.2 | 88.2 | 2.75× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,100.0 | 400.0 | 2.75× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,200.0 | 800.0 | 2.75× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 400.0 | 2.75× faster |
| reshape | 3 elements | 484.5 | 175.5 | 2.76× faster |
| squeeze | 1 × 3 | 248.5 | 90.0 | 2.76× faster |
| column stack | 1,024 elements | 2,399.0 | 868.5 | 2.76× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,050.0 | 4,000.0 | 2.76× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,700.0 | 1,700.0 | 2.76× faster |
| intp | scalar 1,024 | 207.5 | 75.0 | 2.77× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| ceil | 3 elements | 239.0 | 86.2 | 2.77× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,150.0 | 3,300.0 | 2.77× faster |
| 2D vector unary plus | pre-existing rows | 244.6 | 88.1 | 2.78× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| linspace: endpoint=False | 512 samples | 2,810.0 | 1,010.0 | 2.78× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,400.0 | 2,300.0 | 2.78× faster |
| arange | 3 elements | 261.6 | 94.0 | 2.78× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 14,200.0 | 5,100.0 | 2.78× faster |
| int64 | scalar 1,024 | 209.0 | 75.0 | 2.79× faster |
| Array method: sum | 1,024 elements | 570.8 | 204.8 | 2.79× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,200.0 | 3,300.0 | 2.79× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,600.0 | 3,800.0 | 2.79× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,370.0 | 4,070.0 | 2.79× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 250.0 | 2.80× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 250.0 | 2.80× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 250.0 | 2.80× faster |
| in-place left shift | 1,024 elements | 700.0 | 250.0 | 2.80× faster |
| integer remainder | 1,024 elements, int64 | 1,398.0 | 498.8 | 2.80× faster |
| array equiv | 1,024 elements | 1,476.0 | 526.0 | 2.81× faster |
| concatenate | 1,024 elements | 1,028.5 | 366.5 | 2.81× faster |
| allclose | 1,024 elements | 11,805.5 | 4,202.0 | 2.81× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,900.0 | 2,100.0 | 2.81× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 14,900.0 | 5,300.0 | 2.81× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,250.0 | 800.0 | 2.81× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,750.0 | 5,600.0 | 2.81× faster |
| nonzero | 3 elements | 392.5 | 139.5 | 2.81× faster |
| frombuffer.offset | 3 elements | 333.5 | 118.5 | 2.81× faster |
| integer mod | 1,024 elements, int64 | 1,403.0 | 498.3 | 2.82× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,800.0 | 5,600.0 | 2.82× faster |
| integer operator.absolute | 3 elements, int64 | 247.3 | 87.6 | 2.82× faster |
| integer operator.power | 1,024 elements, int64 | 1,299.8 | 460.2 | 2.82× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,500.0 | 2,300.0 | 2.83× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,500.0 | 2,300.0 | 2.83× faster |
| Arguments: reshape copy | 512 × 3, float64 | 990.0 | 350.0 | 2.83× faster |
| variable-count repeat | 8 elements, int64, contiguous | 850.0 | 300.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,300.0 | 5,400.0 | 2.83× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,950.0 | 2,100.0 | 2.83× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 850.0 | 300.0 | 2.83× faster |
| diag | 32 elements | 958.5 | 338.0 | 2.84× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,600.0 | 5,500.0 | 2.84× faster |
| unravel index | 1,024 elements | 1,971.5 | 694.5 | 2.84× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,350.0 | 5,400.0 | 2.84× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,300.0 | 2.85× faster |
| 2D vector addition | indexed row, tuple as right operand | 504.5 | 177.1 | 2.85× faster |
| sign | 1,024 elements | 948.0 | 332.4 | 2.85× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,340.0 | 820.0 | 2.85× faster |
| where(condition): 2d | 512 × 2 | 4,285.0 | 1,500.0 | 2.86× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| Output reuse: copysign | 8 × 3, float64 | 400.0 | 140.0 | 2.86× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,719.9 | 600.5 | 2.86× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 16,050.0 | 5,600.0 | 2.87× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 430.0 | 150.0 | 2.87× faster |
| matmul | 1,024 elements | 892.9 | 311.2 | 2.87× faster |
| sum method: out | 8 × 4 × 3, float64 | 990.0 | 345.0 | 2.87× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,600.1 | 2,300.0 | 2.87× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 8,900.0 | 3,100.0 | 2.87× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,300.0 | 800.0 | 2.88× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 920.0 | 320.0 | 2.88× faster |
| Output reuse: var | 512 × 3, float64 | 13,230.0 | 4,600.0 | 2.88× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,100.0 | 4,900.0 | 2.88× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,401.6 | 486.7 | 2.88× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,700.0 | 5,450.0 | 2.88× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,050.0 | 2,100.0 | 2.88× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,450.0 | 850.0 | 2.88× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 507.2 | 175.7 | 2.89× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,280.0 | 4,595.0 | 2.89× faster |
| log | 1,024 elements | 3,122.0 | 1,080.0 | 2.89× faster |
| Output reuse: minimum | 8 × 3, float64 | 405.0 | 140.0 | 2.89× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 505.5 | 174.5 | 2.90× faster |
| log2 | 1,024 elements | 3,121.0 | 1,077.0 | 2.90× faster |
| frombuffer.offset | 1,024 elements | 343.5 | 118.5 | 2.90× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,800.0 | 2,000.0 | 2.90× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,000.0 | 3,100.0 | 2.90× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,750.0 | 3,700.0 | 2.91× faster |
| sort | 1,024 elements, non-monotonic, repeated | 11,367.0 | 3,908.0 | 2.91× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,200.0 | 2.92× faster |
| linalg.norm | 1,024 elements | 1,200.6 | 410.8 | 2.92× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,050.0 | 700.0 | 2.93× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,510.0 | 1,540.0 | 2.93× faster |
| Output reuse: log | 512 × 3, float64 | 4,540.0 | 1,550.0 | 2.93× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 508.8 | 173.7 | 2.93× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,950.0 | 1,000.0 | 2.95× faster |
| divmod | 3 elements | 575.9 | 195.2 | 2.95× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 507.4 | 171.9 | 2.95× faster |
| 3D vector addition | indexed row, tuple as right operand | 528.1 | 178.8 | 2.95× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,500.0 | 2,200.0 | 2.95× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,800.1 | 2,300.0 | 2.96× faster |
| log1p | 1,024 elements | 4,845.0 | 1,638.5 | 2.96× faster |
| Array method: any | 3 elements | 736.5 | 248.0 | 2.97× faster |
| array equal | 3 elements | 899.5 | 302.5 | 2.97× faster |
| 2D vector addition | indexed row, tuple as left operand | 514.5 | 173.0 | 2.97× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,100.0 | 2,050.0 | 2.98× faster |
| Output reuse: clip | 8 × 3, float64 | 1,250.0 | 420.0 | 2.98× faster |
| fliplr | 1,024 elements | 271.0 | 91.0 | 2.98× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,850.0 | 2,300.0 | 2.98× faster |
| 3D vector negation | pre-existing rows | 246.8 | 82.8 | 2.98× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,080.0 | 2,375.0 | 2.98× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,580.0 | 530.0 | 2.98× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 512.2 | 171.8 | 2.98× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 505.2 | 169.4 | 2.98× faster |
| Array method: astype | 1,024 elements | 637.0 | 213.5 | 2.98× faster |
| fliplr | 3 elements | 270.5 | 90.5 | 2.99× faster |
| array equal | 1,024 elements | 1,322.0 | 441.5 | 2.99× faster |
| variable-count repeat | 8 elements, float64, contiguous | 900.0 | 300.0 | 3.00× faster |
| variable-count repeat | 8 elements, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 600.0 | 200.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 800.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 800.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,600.0 | 2,200.0 | 3.00× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,900.0 | 2,300.0 | 3.00× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 200.0 | 3.00× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 900.0 | 3.00× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,100.0 | 700.0 | 3.00× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 800.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 800.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 600.0 | 200.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 600.0 | 200.0 | 3.00× faster |
| in-place floor divide | 3 elements | 600.0 | 200.0 | 3.00× faster |
| in-place power | 3 elements | 300.0 | 100.0 | 3.00× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 570.0 | 190.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 699.9 | 3.00× faster |
| 2D vector negation | pre-existing rows | 245.4 | 81.7 | 3.00× faster |
| outer | 1,024 elements | 7,376.0 | 2,450.5 | 3.01× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 536.2 | 178.1 | 3.01× faster |
| Arguments: var correction | 512 × 3, float64 | 13,460.0 | 4,465.0 | 3.01× faster |
| arctan2 | 1,024 elements | 8,666.4 | 2,873.2 | 3.02× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,515.0 | 4,480.0 | 3.02× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 532.7 | 176.5 | 3.02× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,500.0 | 2,150.0 | 3.02× faster |
| clip | 1,024 elements | 1,936.4 | 638.8 | 3.03× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,100.0 | 1,350.0 | 3.04× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,520.0 | 4,445.0 | 3.04× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 535.5 | 176.0 | 3.04× faster |
| 3D vector addition | indexed row, tuple as left operand | 531.1 | 174.3 | 3.05× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 529.3 | 173.7 | 3.05× faster |
| Arguments: index range | 8 × 3, float64 | 1,250.0 | 410.0 | 3.05× faster |
| random.rand | 1,024 elements | 3,829.5 | 1,254.5 | 3.05× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,050.0 | 2,300.0 | 3.07× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 535.6 | 174.2 | 3.07× faster |
| Output reuse: maximum | 8 × 3, float64 | 400.0 | 130.0 | 3.08× faster |
| Output reuse: less equal | 8 × 3, float64 | 400.0 | 130.0 | 3.08× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,850.0 | 1,900.0 | 3.08× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,220.0 | 720.0 | 3.08× faster |
| squared distance | 1,024 elements | 1,341.8 | 435.1 | 3.08× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 533.3 | 172.6 | 3.09× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,400.0 | 1,100.0 | 3.09× faster |
| Arguments: reshape copy | 8 × 3, float64 | 680.0 | 220.0 | 3.09× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,290.0 | 740.0 | 3.09× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,500.0 | 2,100.0 | 3.10× faster |
| isneginf | 1,024 elements | 1,281.0 | 413.5 | 3.10× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,000.0 | 3.10× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,100.0 | 1,000.0 | 3.10× faster |
| Output reuse: std | 512 × 3, float64 | 13,875.0 | 4,470.0 | 3.10× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,900.0 | 1,900.0 | 3.11× faster |
| Output reuse: round | 512 × 3, float64 | 870.0 | 280.0 | 3.11× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,060.0 | 340.0 | 3.12× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,000.0 | 1,600.0 | 3.12× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,000.0 | 1,600.0 | 3.12× faster |
| eye | 32 × 32 | 1,023.5 | 327.0 | 3.13× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,950.0 | 1,900.0 | 3.13× faster |
| Arguments: take clip | 8 × 3, float64 | 690.0 | 220.0 | 3.14× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 700.0 | 3.14× faster |
| Output reuse: not equal | 8 × 3, float64 | 410.0 | 130.0 | 3.15× faster |
| Output reuse: less | 8 × 3, float64 | 410.0 | 130.0 | 3.15× faster |
| Output reuse: greater | 8 × 3, float64 | 410.0 | 130.0 | 3.15× faster |
| 2D vector addition | existing row, tuple as right operand | 419.8 | 133.1 | 3.15× faster |
| sort | 3 elements, non-monotonic | 580.5 | 184.0 | 3.15× faster |
| variable-count repeat | 8 elements, int64, reversed | 950.0 | 300.0 | 3.17× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,235.0 | 390.0 | 3.17× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,490.0 | 470.0 | 3.17× faster |
| diag | 3 elements | 739.0 | 233.0 | 3.17× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,810.0 | 570.0 | 3.18× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.0 | 850.0 | 3.18× faster |
| 2D vector addition | existing row, tuple as left operand | 411.7 | 129.4 | 3.18× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 417.2 | 130.6 | 3.19× faster |
| 2D vector subtraction | existing row, tuple as left operand | 420.6 | 131.5 | 3.20× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 250.0 | 3.20× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,240.0 | 700.0 | 3.20× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 800.0 | 250.0 | 3.20× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 800.0 | 250.0 | 3.20× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 800.0 | 250.0 | 3.20× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,050.0 | 2,200.0 | 3.20× faster |
| Arguments: fromiter count | 512 Python integers | 7,020.0 | 2,190.0 | 3.21× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 422.9 | 131.9 | 3.21× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,215.0 | 690.0 | 3.21× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,805.0 | 560.0 | 3.22× faster |
| matmul | 3 elements | 459.2 | 142.4 | 3.22× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,100.0 | 650.0 | 3.23× faster |
| Output reuse: equal | 8 × 3, float64 | 420.0 | 130.0 | 3.23× faster |
| Output reuse: greater equal | 8 × 3, float64 | 420.0 | 130.0 | 3.23× faster |
| 2D vector subtraction | existing row, tuple as right operand | 425.9 | 131.8 | 3.23× faster |
| Output reuse: logical not | 512 × 3, float64 | 860.0 | 265.0 | 3.25× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,300.0 | 400.0 | 3.25× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 650.0 | 200.0 | 3.25× faster |
| Arguments: std ddof | 512 × 3, float64 | 14,105.0 | 4,330.0 | 3.26× faster |
| 3D vector subtraction | existing row, tuple as right operand | 437.9 | 134.4 | 3.26× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 20,250.0 | 6,200.0 | 3.27× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 434.1 | 132.8 | 3.27× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,395.0 | 1,340.0 | 3.28× faster |
| 3D vector addition | existing row, tuple as right operand | 442.3 | 134.8 | 3.28× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 416.1 | 126.8 | 3.28× faster |
| Arguments: std correction | 512 × 3, float64 | 14,150.0 | 4,310.0 | 3.28× faster |
| column stack | 3 elements | 1,250.0 | 380.5 | 3.29× faster |
| Arguments: std dtype | 512 × 3, float64 | 14,160.0 | 4,310.0 | 3.29× faster |
| Arguments: index tuple | 512 × 3, float64 | 920.0 | 280.0 | 3.29× faster |
| determinant | 32 × 32 | 6,365.0 | 1,936.8 | 3.29× faster |
| eye | 2 × 2 | 735.0 | 223.5 | 3.29× faster |
| trace | 32 × 32 | 713.0 | 216.5 | 3.29× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 446.3 | 135.3 | 3.30× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 1,000.0 | 3.30× faster |
| random.rand | 3 elements | 401.5 | 121.5 | 3.30× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,950.0 | 2,100.0 | 3.31× faster |
| operator.matmul | 1,024 elements | 927.0 | 280.0 | 3.31× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,650.0 | 800.0 | 3.31× faster |
| 3D vector subtraction | existing row, tuple as left operand | 444.7 | 134.2 | 3.31× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,320.0 | 700.0 | 3.31× faster |
| Arguments: searchsorted right | 8 elements | 630.0 | 190.0 | 3.32× faster |
| random.uniform | 1,024 elements | 4,618.0 | 1,391.5 | 3.32× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,560.0 | 470.0 | 3.32× faster |
| fromiter | 1,024 elements | 13,603.0 | 4,093.5 | 3.32× faster |
| linalg.det | 32 × 32 | 6,452.2 | 1,936.6 | 3.33× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,000.0 | 2,100.0 | 3.33× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,000.0 | 2,100.0 | 3.33× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,000.0 | 1,800.0 | 3.33× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,000.0 | 6,000.0 | 3.33× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,000.0 | 300.0 | 3.33× faster |
| 3D vector addition | existing row, tuple as left operand | 440.8 | 132.0 | 3.34× faster |
| count nonzero | 1,024 elements | 579.5 | 172.5 | 3.36× faster |
| vstack | 3 elements | 1,312.0 | 390.5 | 3.36× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 412.2 | 122.5 | 3.36× faster |
| cumprod | 1,024 elements | 4,266.5 | 1,266.4 | 3.37× faster |
| Arguments: unique equal nan | 512 elements | 7,650.0 | 2,270.0 | 3.37× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,050.0 | 900.0 | 3.39× faster |
| dot | 1,024 elements | 814.3 | 240.0 | 3.39× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 850.0 | 250.0 | 3.40× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,400.0 | 1,000.0 | 3.40× faster |
| in-place mod | 1,024 elements | 1,700.0 | 500.0 | 3.40× faster |
| vstack | 1,024 elements | 2,034.0 | 597.5 | 3.40× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,100.0 | 1,200.0 | 3.42× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 13,000.0 | 3,800.0 | 3.42× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 13,000.0 | 3,800.0 | 3.42× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,860.0 | 540.0 | 3.44× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 443.6 | 128.3 | 3.46× faster |
| Output reuse: positive | 512 × 3, float64 | 830.0 | 240.0 | 3.46× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 450.0 | 130.0 | 3.46× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 450.0 | 130.0 | 3.46× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,850.0 | 1,400.0 | 3.46× faster |
| inner | 1,024 elements | 956.0 | 275.0 | 3.48× faster |
| Arguments: index tuple | 8 × 3, float64 | 940.0 | 270.0 | 3.48× faster |
| positive | 1,024 elements | 635.0 | 182.1 | 3.49× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 699.9 | 200.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 200.0 | 3.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 200.0 | 3.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 200.0 | 3.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 200.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 700.0 | 200.0 | 3.50× faster |
| in-place bitwise and | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| in-place bitwise or | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| in-place bitwise xor | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| Output reuse: hypot | 8 × 3, float64 | 455.0 | 130.0 | 3.50× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,680.0 | 480.0 | 3.50× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,930.0 | 1,120.0 | 3.51× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 435.8 | 124.1 | 3.51× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,645.0 | 1,320.0 | 3.52× faster |
| Output reuse: mean | 512 × 3, float64 | 5,350.0 | 1,520.0 | 3.52× faster |
| trace | 1 × 3 | 689.0 | 195.5 | 3.52× faster |
| Array protocol: iter | 3 int64 elements | 384.9 | 109.2 | 3.52× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,230.0 | 1,200.0 | 3.52× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,270.0 | 360.0 | 3.53× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,000.0 | 1,700.0 | 3.53× faster |
| sin | 1,024 elements | 4,103.9 | 1,158.9 | 3.54× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| diff | 1,024 elements | 1,530.0 | 431.0 | 3.55× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| integer true divide | 3 elements, int64 | 529.8 | 148.6 | 3.57× faster |
| stack | 1,024 elements | 1,799.2 | 503.0 | 3.58× faster |
| Output reuse: prod | 512 × 3, float64 | 3,835.0 | 1,070.0 | 3.58× faster |
| diff | 3 elements | 1,273.5 | 355.0 | 3.59× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 3,950.0 | 1,100.0 | 3.59× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,950.0 | 1,100.0 | 3.59× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,000.0 | 3.60× faster |
| Arguments: take wrap | 8 × 3, float64 | 720.0 | 200.0 | 3.60× faster |
| Arguments: astype dtype | 512 × 3, float64 | 900.0 | 250.0 | 3.60× faster |
| Output reuse: left shift | 8 × 3, int64 | 450.0 | 125.0 | 3.60× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,020.0 | 1,945.0 | 3.61× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 470.0 | 130.0 | 3.62× faster |
| Output reuse: right shift | 8 × 3, int64 | 470.0 | 130.0 | 3.62× faster |
| vecdot | 3 elements | 447.5 | 123.5 | 3.62× faster |
| integer divide | 3 elements, int64 | 538.3 | 148.5 | 3.62× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 800.0 | 3.62× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,450.0 | 400.0 | 3.62× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,800.0 | 1,600.0 | 3.62× faster |
| all | 1,024 elements | 1,559.0 | 429.0 | 3.63× faster |
| Array protocol: repr | 1,024 int64 elements | 15,894.5 | 4,364.4 | 3.64× faster |
| ravel multi index | 3 elements | 638.0 | 175.0 | 3.65× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,100.0 | 850.0 | 3.65× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 850.0 | 3.65× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,650.0 | 1,000.0 | 3.65× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 600.0 | 3.67× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 600.0 | 3.67× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,100.0 | 300.0 | 3.67× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,100.0 | 300.0 | 3.67× faster |
| arcsinh | 1,024 elements | 6,708.0 | 1,826.5 | 3.67× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,200.0 | 2,500.0 | 3.68× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,200.0 | 2,500.0 | 3.68× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,950.0 | 800.0 | 3.69× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,900.0 | 1,600.0 | 3.69× faster |
| Array protocol: iter | 1,024 int64 elements | 19,312.0 | 5,232.3 | 3.69× faster |
| squared length | 1,024 elements | 852.4 | 230.1 | 3.70× faster |
| broadcast shapes | 3 elements | 815.0 | 220.0 | 3.70× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,673.0 | 5,306.6 | 3.71× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 9,830.0 | 2,650.0 | 3.71× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,725.0 | 465.0 | 3.71× faster |
| cross | 1,024 × 3 | 16,505.5 | 4,448.9 | 3.71× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 263.5 | 71.0 | 3.71× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,600.0 | 700.0 | 3.71× faster |
| broadcast shapes | 1,024 elements | 815.0 | 219.0 | 3.72× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,750.0 | 470.0 | 3.72× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 443.8 | 119.0 | 3.73× faster |
| broadcast arrays | 3 elements | 819.0 | 219.5 | 3.73× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,270.0 | 340.0 | 3.74× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,500.0 | 2,800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 750.0 | 200.0 | 3.75× faster |
| in-place right shift | 1,024 elements | 750.0 | 200.0 | 3.75× faster |
| take | 3 elements | 620.0 | 165.0 | 3.76× faster |
| Output reuse: stack | 8 × 3, float64 | 1,580.0 | 420.0 | 3.76× faster |
| rollaxis | 16 × 64 | 510.0 | 135.5 | 3.76× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,900.0 | 1,300.0 | 3.77× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 900.0 | 3.78× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 3,400.0 | 900.0 | 3.78× faster |
| distance | 1,024 elements | 1,799.3 | 474.9 | 3.79× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 2,550.0 | 3.80× faster |
| rollaxis | 1 × 3 | 518.0 | 135.5 | 3.82× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,385.0 | 1,670.0 | 3.82× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,550.0 | 1,450.0 | 3.83× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,300.0 | 600.0 | 3.83× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,750.0 | 2,800.0 | 3.84× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,665.0 | 1,215.0 | 3.84× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,310.0 | 340.0 | 3.85× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,700.0 | 700.0 | 3.86× faster |
| broadcast arrays | 1,024 elements | 828.0 | 214.0 | 3.87× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| integer operator.matmul | 3 elements, int64 | 474.4 | 122.3 | 3.88× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,630.0 | 420.0 | 3.88× faster |
| identity | 32 × 32 | 1,356.5 | 349.5 | 3.88× faster |
| Output reuse: argmin | 8 × 3, float64 | 660.0 | 170.0 | 3.88× faster |
| Output reuse: argmax | 8 × 3, float64 | 660.0 | 170.0 | 3.88× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,500.0 | 900.0 | 3.89× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,500.0 | 900.0 | 3.89× faster |
| degrees | 1,024 elements | 1,203.2 | 309.2 | 3.89× faster |
| argmax | 1,024 elements | 1,193.0 | 306.5 | 3.89× faster |
| Arguments: take clip | 512 × 3, float64 | 3,700.0 | 950.0 | 3.89× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,870.0 | 480.0 | 3.90× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,300.0 | 1,100.0 | 3.91× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 860.0 | 220.0 | 3.91× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 865.0 | 220.0 | 3.93× faster |
| meshgrid | two 32-element vectors | 6,936.0 | 1,764.0 | 3.93× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,150.0 | 800.0 | 3.94× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 9,900.0 | 2,500.0 | 3.96× faster |
| rad2deg | 1,024 elements | 1,202.5 | 303.6 | 3.96× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,110.0 | 280.0 | 3.96× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,670.0 | 420.0 | 3.98× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,400.0 | 600.0 | 4.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 600.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 350.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 200.0 | 4.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 200.0 | 4.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 200.0 | 4.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 200.0 | 4.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 800.0 | 200.0 | 4.00× faster |
| ix  | 1,024 elements | 1,486.9 | 370.4 | 4.01× faster |
| isposinf | 1,024 elements | 1,644.0 | 409.5 | 4.01× faster |
| unique: return index | 512 elements | 13,140.0 | 3,245.0 | 4.05× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 810.0 | 200.0 | 4.05× faster |
| Arguments: full like shape | 8 × 3, float64 | 810.0 | 200.0 | 4.05× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 770.0 | 190.0 | 4.05× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,115.0 | 275.0 | 4.05× faster |
| moveaxis | 1 × 3 | 1,693.0 | 417.0 | 4.06× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,250.0 | 800.0 | 4.06× faster |
| flatnonzero | 3 elements | 777.0 | 191.0 | 4.07× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,370.0 | 1,320.0 | 4.07× faster |
| moveaxis | 16 × 64 | 1,703.0 | 418.0 | 4.07× faster |
| interp.unordered | 3 elements | 647.0 | 158.5 | 4.08× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,560.0 | 380.0 | 4.11× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 575.0 | 140.0 | 4.11× faster |
| where | 3 elements | 479.9 | 116.8 | 4.11× faster |
| ix  | 3 elements | 1,488.4 | 362.2 | 4.11× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 900.0 | 4.11× faster |
| full like | 3 elements | 623.0 | 151.5 | 4.11× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,450.0 | 1,320.0 | 4.13× faster |
| Arguments: ones like shape | 8 × 3, float64 | 830.0 | 200.0 | 4.15× faster |
| sin out | 512 elements | 2,740.0 | 660.0 | 4.15× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,500.0 | 600.0 | 4.17× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 600.0 | 4.17× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,750.0 | 900.0 | 4.17× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 13,800.0 | 3,300.0 | 4.18× faster |
| searchsorted | 3 elements | 590.0 | 141.0 | 4.18× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,100.0 | 500.0 | 4.20× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,100.0 | 500.0 | 4.20× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 500.0 | 4.20× faster |
| integer operator.true divide | 3 elements, int64 | 561.3 | 133.6 | 4.20× faster |
| ptp | 1,024 elements | 1,556.5 | 370.0 | 4.21× faster |
| identity | 2 × 2 | 1,049.0 | 248.0 | 4.23× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 850.0 | 4.24× faster |
| vecdot | 1,024 elements | 880.0 | 207.5 | 4.24× faster |
| cumsum | 1,024 elements | 4,252.5 | 1,001.5 | 4.25× faster |
| Array method: sum | 3 elements | 366.5 | 86.3 | 4.25× faster |
| hypot | 1,024 elements | 3,033.5 | 714.2 | 4.25× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 400.0 | 4.25× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,700.0 | 400.0 | 4.25× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| stack | 3 elements | 1,333.0 | 312.8 | 4.26× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,200.0 | 750.0 | 4.27× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,800.0 | 420.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 699.9 | 4.29× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,115.0 | 260.0 | 4.29× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,155.0 | 500.0 | 4.31× faster |
| full | 3 elements | 483.0 | 112.0 | 4.31× faster |
| repeat | 3 elements | 565.5 | 131.0 | 4.32× faster |
| Array protocol: contains | 1,024 int64 elements | 1,123.2 | 260.1 | 4.32× faster |
| interp | 3 elements | 653.0 | 151.0 | 4.32× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,300.0 | 300.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,300.0 | 300.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,300.0 | 300.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,300.0 | 300.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,300.0 | 300.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,300.0 | 300.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,300.0 | 300.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,300.0 | 300.0 | 4.33× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,600.0 | 600.0 | 4.33× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 13,500.0 | 3,100.0 | 4.35× faster |
| around | 1,024 elements | 911.0 | 208.5 | 4.37× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 800.0 | 4.38× faster |
| log10 | 1,024 elements | 4,703.5 | 1,074.0 | 4.38× faster |
| Array method: mean | 1,024 elements | 1,554.5 | 354.5 | 4.39× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,110.0 | 480.0 | 4.40× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| round | 1,024 elements | 808.0 | 182.2 | 4.43× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,600.0 | 360.0 | 4.44× faster |
| operator.matmul | 3 elements | 485.0 | 109.0 | 4.45× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 31,035.0 | 6,945.0 | 4.47× faster |
| 2D vector cross product | pre-existing rows | 315.0 | 70.4 | 4.47× faster |
| Output reuse: log10 | 512 × 3, float64 | 6,850.0 | 1,530.0 | 4.48× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,750.0 | 390.0 | 4.49× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 400.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 400.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 400.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,350.0 | 300.0 | 4.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 900.0 | 200.0 | 4.50× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,700.0 | 600.0 | 4.50× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,700.0 | 600.0 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 900.0 | 200.0 | 4.50× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,350.0 | 300.0 | 4.50× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,735.0 | 380.0 | 4.57× faster |
| hstack | 1,024 elements | 1,420.9 | 311.2 | 4.57× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 31,380.0 | 6,865.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 350.0 | 4.57× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,300.0 | 500.0 | 4.60× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 650.0 | 4.62× faster |
| broadcast to | 1,024 elements | 1,479.5 | 319.5 | 4.63× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,090.0 | 450.0 | 4.64× faster |
| Array method: all | 3 elements | 640.9 | 137.9 | 4.65× faster |
| nansum | 1,024 elements, finite/NaN | 4,392.5 | 945.0 | 4.65× faster |
| interp.unordered | 1,024 elements | 50,177.5 | 10,786.0 | 4.65× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 27,810.0 | 5,965.0 | 4.66× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 600.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| broadcast to | 3 elements | 1,477.0 | 316.5 | 4.67× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,580.0 | 550.0 | 4.69× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,050.0 | 650.0 | 4.69× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,510.0 | 320.0 | 4.72× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,560.0 | 540.0 | 4.74× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 950.0 | 200.0 | 4.75× faster |
| ravel multi index | 1,024 elements | 3,675.0 | 771.5 | 4.76× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 500.0 | 4.80× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,910.0 | 2,060.0 | 4.81× faster |
| std | 1,024 elements | 5,899.5 | 1,226.0 | 4.81× faster |
| inner | 3 elements | 508.0 | 105.5 | 4.82× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,170.0 | 450.0 | 4.82× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,475.0 | 5,900.0 | 4.83× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,450.0 | 300.0 | 4.83× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,450.0 | 300.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,450.0 | 300.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,450.0 | 300.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,450.0 | 300.0 | 4.83× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,450.0 | 300.0 | 4.83× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,450.0 | 300.0 | 4.83× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,450.0 | 300.0 | 4.83× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,450.0 | 300.0 | 4.83× faster |
| fabs | 1,024 elements | 1,536.5 | 317.5 | 4.84× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,700.0 | 350.0 | 4.86× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,700.0 | 350.0 | 4.86× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,655.0 | 340.0 | 4.87× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,895.0 | 2,030.0 | 4.87× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,195.0 | 450.0 | 4.88× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,890.0 | 590.0 | 4.90× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,400.0 | 1,100.0 | 4.91× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,400.0 | 1,100.0 | 4.91× faster |
| argmin | 3 elements | 658.0 | 133.5 | 4.93× faster |
| Output reuse: stack | 512 × 3, float64 | 4,450.0 | 900.0 | 4.94× faster |
| Arguments: take wrap | 512 × 3, float64 | 4,720.0 | 950.0 | 4.97× faster |
| meshgrid | two 3-element vectors | 6,330.5 | 1,271.0 | 4.98× faster |
| Array method: any | 1,024 elements | 1,239.5 | 248.0 | 5.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,500.0 | 500.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 600.0 | 5.00× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,500.0 | 500.0 | 5.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise or | 3 elements | 500.0 | 100.0 | 5.00× faster |
| in-place right shift | 3 elements | 500.0 | 100.0 | 5.00× faster |
| expand dims | 1,024 elements | 1,039.0 | 207.0 | 5.02× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,220.0 | 5,000.0 | 5.04× faster |
| zeros like | 1,024 elements | 859.2 | 170.3 | 5.05× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,230.0 | 4,980.0 | 5.07× faster |
| expand dims | 3 elements | 1,048.5 | 206.5 | 5.08× faster |
| argmax | 3 elements | 666.0 | 131.0 | 5.08× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,480.0 | 290.0 | 5.10× faster |
| array | 1,024 elements | 20,959.0 | 4,105.6 | 5.10× faster |
| sum | 1,024 elements | 1,083.4 | 211.9 | 5.11× faster |
| nonzero | 1,024 elements | 2,965.5 | 579.5 | 5.12× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,540.0 | 300.0 | 5.13× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 350.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| zeros like: dtype=float | 512 elements | 880.0 | 170.0 | 5.18× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,460.0 | 1,050.0 | 5.20× faster |
| zeros like: dtype=bool | 8 elements | 730.0 | 140.0 | 5.21× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,820.0 | 4,950.0 | 5.22× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 25,860.0 | 4,950.0 | 5.22× faster |
| Output reuse: cumsum | 512 × 3, float64 | 7,680.0 | 1,465.0 | 5.24× faster |
| argsort | 3 elements, non-monotonic | 769.0 | 146.5 | 5.25× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,200.0 | 800.0 | 5.25× faster |
| around | 3 elements | 660.0 | 125.0 | 5.28× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,530.0 | 5,020.0 | 5.28× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| Output reuse: amax | 8 × 3, float64 | 1,270.0 | 240.0 | 5.29× faster |
| Output reuse: round | 8 × 3, float64 | 635.0 | 120.0 | 5.29× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,300.0 | 1,000.0 | 5.30× faster |
| 3D vector dot product | pre-existing rows | 381.8 | 71.9 | 5.31× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,250.0 | 800.0 | 5.31× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,490.0 | 280.0 | 5.32× faster |
| flatnonzero | 1,024 elements | 3,354.5 | 630.0 | 5.32× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 26,705.0 | 5,010.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 600.0 | 5.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,600.0 | 300.0 | 5.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,600.0 | 300.0 | 5.33× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 13,900.0 | 2,600.0 | 5.35× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 13,900.0 | 2,600.0 | 5.35× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,370.0 | 630.0 | 5.35× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,750.0 | 700.0 | 5.36× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,900.0 | 1,100.0 | 5.36× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,950.0 | 2,600.0 | 5.37× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,100.0 | 950.0 | 5.37× faster |
| amin | 1,024 elements | 973.6 | 181.3 | 5.37× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,500.0 | 2,700.0 | 5.37× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,150.0 | 400.0 | 5.38× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,365.0 | 440.0 | 5.38× faster |
| Output reuse: amin | 8 × 3, float64 | 1,290.0 | 240.0 | 5.38× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 14,000.0 | 2,600.0 | 5.38× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 14,000.0 | 2,600.0 | 5.38× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,880.0 | 4,990.0 | 5.39× faster |
| amax | 1,024 elements | 977.5 | 181.1 | 5.40× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 500.0 | 5.40× faster |
| array split | 1,024 elements | 3,828.0 | 708.0 | 5.41× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 14,600.0 | 2,700.0 | 5.41× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,250.0 | 600.0 | 5.42× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,150.0 | 950.0 | 5.42× faster |
| dot | 3 elements | 385.5 | 71.1 | 5.42× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,080.0 | 4,970.0 | 5.45× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,380.0 | 620.0 | 5.45× faster |
| 2D vector dot product | pre-existing rows | 385.2 | 70.6 | 5.46× faster |
| split | 1,024 elements | 4,272.5 | 779.0 | 5.48× faster |
| interp | 1,024 elements | 4,797.5 | 873.5 | 5.49× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 14,300.0 | 2,600.0 | 5.50× faster |
| zeros like: dtype=int | 512 elements | 880.0 | 160.0 | 5.50× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,860.0 | 520.0 | 5.50× faster |
| array split | 3 elements | 3,243.0 | 588.0 | 5.52× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,660.0 | 300.0 | 5.53× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,830.0 | 330.0 | 5.55× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,550.0 | 820.0 | 5.55× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 14,500.0 | 2,600.0 | 5.58× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,500.0 | 2,600.0 | 5.58× faster |
| split | 3 elements | 3,679.0 | 657.0 | 5.60× faster |
| Array method: mean | 3 elements | 1,324.5 | 236.5 | 5.60× faster |
| zeros like: dtype=int | 8 elements | 730.0 | 130.0 | 5.62× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,650.0 | 2,600.0 | 5.63× faster |
| argwhere | 1,024 elements | 3,953.5 | 701.1 | 5.64× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,100.0 | 900.0 | 5.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,400.0 | 600.0 | 5.67× faster |
| zeros like: dtype=float | 8 elements | 740.0 | 130.0 | 5.69× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,700.0 | 1,000.0 | 5.70× faster |
| zeros like: dtype=bool | 512 elements | 800.0 | 140.0 | 5.71× faster |
| Output reuse: radians | 512 × 3, float64 | 1,660.0 | 290.0 | 5.72× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,450.0 | 600.0 | 5.75× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,200.0 | 900.0 | 5.78× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 15,150.0 | 2,600.0 | 5.83× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,500.0 | 600.0 | 5.83× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,220.0 | 380.0 | 5.84× faster |
| Output reuse: logical and | 8 × 3, float64 | 940.0 | 160.0 | 5.88× faster |
| radians | 1,024 elements | 1,202.9 | 204.6 | 5.88× faster |
| deg2rad | 1,024 elements | 1,203.0 | 204.4 | 5.89× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,090.0 | 185.0 | 5.89× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,260.0 | 550.0 | 5.93× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,050.0 | 850.0 | 5.94× faster |
| bincount | 1,024 elements | 1,544.5 | 258.5 | 5.97× faster |
| argmin | 1,024 elements | 1,189.5 | 199.0 | 5.98× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 300.0 | 6.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 600.0 | 6.00× faster |
| in-place bitwise and | 3 elements | 600.0 | 100.0 | 6.00× faster |
| in-place left shift | 3 elements | 600.0 | 100.0 | 6.00× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,250.0 | 370.0 | 6.08× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,555.0 | 420.0 | 6.08× faster |
| searchsorted | 1,024 elements | 9,637.0 | 1,581.5 | 6.09× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,050.0 | 500.0 | 6.10× faster |
| Output reuse: logical xor | 8 × 3, float64 | 915.0 | 150.0 | 6.10× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,040.0 | 170.0 | 6.12× faster |
| unique: return index, return counts, return inverse | 512 elements | 20,940.0 | 3,405.0 | 6.15× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,700.0 | 600.0 | 6.17× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,530.0 | 410.0 | 6.17× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| ones like | 3 elements | 752.0 | 121.0 | 6.21× faster |
| Output reuse: sum | 8 × 3, float64 | 1,190.0 | 190.0 | 6.26× faster |
| round | 3 elements | 611.7 | 97.6 | 6.27× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,900.0 | 300.0 | 6.33× faster |
| random.randint | 1,024 elements | 8,133.5 | 1,284.0 | 6.33× faster |
| Output reuse: prod | 8 × 3, float64 | 1,145.0 | 180.0 | 6.36× faster |
| ones | 3 elements | 524.9 | 82.2 | 6.39× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,470.0 | 230.0 | 6.39× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| Arguments: unique options | 512 elements | 20,810.0 | 3,245.0 | 6.41× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 400.0 | 6.50× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,250.0 | 500.0 | 6.50× faster |
| unique: return index | 8 elements | 2,740.0 | 420.0 | 6.52× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 500.0 | 6.60× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 500.0 | 6.60× faster |
| Output reuse: logical or | 8 × 3, float64 | 925.0 | 140.0 | 6.61× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,650.0 | 400.0 | 6.62× faster |
| Arguments: interp period | 8 elements | 5,855.0 | 880.0 | 6.65× faster |
| diagflat | 32 elements | 2,563.0 | 383.0 | 6.69× faster |
| isneginf | 3 elements | 840.5 | 125.5 | 6.70× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,700.0 | 700.0 | 6.71× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,700.0 | 700.0 | 6.71× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,700.0 | 400.0 | 6.75× faster |
| squared length | 3 elements | 419.4 | 61.9 | 6.78× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,775.0 | 260.0 | 6.83× faster |
| 3D vector squared length | pre-existing rows | 423.0 | 61.9 | 6.83× faster |
| prod | 3 elements | 882.5 | 128.5 | 6.87× faster |
| Output reuse: take | 8 × 3, float64 | 1,000.0 | 145.0 | 6.90× faster |
| 2D vector squared length | pre-existing rows | 421.6 | 60.7 | 6.95× faster |
| outer | 3 elements | 1,202.0 | 173.0 | 6.95× faster |
| mean | 1,024 elements | 1,833.0 | 262.0 | 7.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,200.0 | 600.0 | 7.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,100.0 | 300.0 | 7.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,250.0 | 600.0 | 7.08× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 14,070.0 | 1,980.0 | 7.11× faster |
| ptp | 3 elements | 1,381.0 | 193.0 | 7.16× faster |
| tile | 1,024 elements | 2,193.0 | 306.0 | 7.17× faster |
| cumsum | 3 elements | 891.5 | 123.0 | 7.25× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,450.0 | 200.0 | 7.25× faster |
| random.uniform | 3 elements | 1,103.0 | 152.0 | 7.26× faster |
| Output reuse: all | 8 × 3, float64 | 1,200.0 | 165.0 | 7.27× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,200.0 | 300.0 | 7.33× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,200.0 | 300.0 | 7.33× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,150.0 | 700.0 | 7.36× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,700.0 | 500.0 | 7.40× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,200.0 | 700.0 | 7.43× faster |
| linspace: dtype=float64 | 8 samples | 2,770.0 | 370.0 | 7.49× faster |
| zeros like | 3 elements | 679.7 | 90.7 | 7.49× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,000.0 | 1,600.0 | 7.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 200.0 | 7.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| Output reuse: any | 8 × 3, float64 | 1,200.0 | 160.0 | 7.50× faster |
| any | 3 elements | 1,152.0 | 153.0 | 7.53× faster |
| interp.periodic | 3 elements | 5,647.0 | 749.5 | 7.53× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,570.0 | 340.0 | 7.56× faster |
| Arguments: index memoryview | 8 × 3, float64 | 985.0 | 130.0 | 7.58× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,545.0 | 335.0 | 7.60× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,220.0 | 160.0 | 7.62× faster |
| diagflat | 3 elements | 2,216.0 | 287.0 | 7.72× faster |
| Output reuse: isneginf | 8 × 3, float64 | 850.0 | 110.0 | 7.73× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,320.0 | 300.0 | 7.73× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,720.0 | 1,640.0 | 7.76× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,445.0 | 1,600.0 | 7.78× faster |
| hstack | 3 elements | 961.7 | 123.4 | 7.79× faster |
| linspace: dtype=int64 | 8 samples | 3,200.0 | 410.0 | 7.80× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,430.0 | 1,585.0 | 7.84× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,020.0 | 130.0 | 7.85× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,940.0 | 370.0 | 7.95× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,950.0 | 1,500.0 | 7.97× faster |
| clip | 3 elements | 1,196.7 | 150.0 | 7.98× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,200.0 | 150.0 | 8.00× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,215.0 | 150.0 | 8.10× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,500.0 | 300.0 | 8.33× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,500.0 | 300.0 | 8.33× faster |
| amax | 3 elements | 845.8 | 101.1 | 8.37× faster |
| Output reuse: take | 512 × 3, float64 | 3,450.0 | 410.0 | 8.41× faster |
| cumprod | 3 elements | 797.9 | 94.3 | 8.46× faster |
| linspace: dtype=bool | 8 samples | 2,970.0 | 350.0 | 8.49× faster |
| indices | 2 × 2 | 1,536.0 | 181.0 | 8.49× faster |
| amin | 3 elements | 845.0 | 99.2 | 8.52× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 300.0 | 8.67× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,300.0 | 150.0 | 8.67× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,500.0 | 400.0 | 8.75× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,115.0 | 240.0 | 8.81× faster |
| linspace: endpoint=False | 8 samples | 2,390.0 | 270.0 | 8.85× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,550.0 | 400.0 | 8.88× faster |
| squared distance | 3 elements | 663.0 | 74.7 | 8.88× faster |
| linspace: retstep=True | 8 samples | 2,575.0 | 290.0 | 8.88× faster |
| isposinf | 3 elements | 1,081.5 | 121.5 | 8.90× faster |
| 3D vector squared distance | pre-existing rows | 672.9 | 75.1 | 8.96× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,715.0 | 190.0 | 9.03× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,720.0 | 190.0 | 9.05× faster |
| roll | 1,024 elements | 3,833.5 | 423.0 | 9.06× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,400.0 | 700.0 | 9.14× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,400.0 | 699.9 | 9.14× faster |
| linspace | 1,024 elements | 3,159.9 | 343.7 | 9.19× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,850.0 | 200.0 | 9.25× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 400.0 | 9.25× faster |
| sum | 3 elements | 863.3 | 93.3 | 9.25× faster |
| Output reuse: any | 512 × 3, float64 | 4,310.0 | 465.0 | 9.27× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,550.0 | 700.0 | 9.36× faster |
| 2D vector squared distance | pre-existing rows | 673.8 | 71.7 | 9.40× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,185.0 | 230.0 | 9.50× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,205.0 | 230.0 | 9.59× faster |
| distance | 3 elements | 1,067.4 | 111.2 | 9.60× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,060.0 | 110.0 | 9.64× faster |
| 3D vector distance | pre-existing rows | 1,076.5 | 111.5 | 9.65× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,325.0 | 340.0 | 9.78× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,900.0 | 700.0 | 9.86× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,900.0 | 700.0 | 9.86× faster |
| linalg.norm | 3 elements | 769.3 | 77.9 | 9.88× faster |
| 3D vector length (norm) | pre-existing rows | 777.8 | 78.2 | 9.95× faster |
| 2D vector distance | pre-existing rows | 1,080.0 | 108.4 | 9.96× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 250.0 | 10.00× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,000.0 | 200.0 | 10.00× faster |
| Output reuse: all | 512 × 3, float64 | 4,600.0 | 460.0 | 10.00× faster |
| determinant | 3 × 3 | 1,372.5 | 136.3 | 10.07× faster |
| 2D vector length (norm) | pre-existing rows | 779.7 | 76.3 | 10.22× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,745.0 | 170.0 | 10.26× faster |
| linalg.det | 3 × 3 | 1,411.4 | 136.9 | 10.31× faster |
| nansum | 3 elements, finite/NaN | 2,229.5 | 216.0 | 10.32× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 200.0 | 10.50× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 13,360.0 | 1,270.0 | 10.52× faster |
| any | 1,024 elements | 1,610.0 | 153.0 | 10.52× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,400.0 | 600.0 | 10.67× faster |
| all | 3 elements | 1,051.7 | 98.0 | 10.73× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,950.0 | 740.0 | 10.74× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,835.0 | 170.0 | 10.79× faster |
| mean | 3 elements | 1,594.5 | 144.5 | 11.03× faster |
| Output reuse: mean | 8 × 3, float64 | 2,215.0 | 200.0 | 11.07× faster |
| random.randint | 3 elements | 2,369.5 | 212.5 | 11.15× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 600.0 | 11.50× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,900.1 | 600.0 | 11.50× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,530.0 | 130.0 | 11.77× faster |
| mean method: out | 512 × 4 × 3, float64 | 26,610.0 | 2,110.0 | 12.61× faster |
| unique: return counts | 8 elements | 4,815.0 | 380.0 | 12.67× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 26,670.0 | 2,100.0 | 12.70× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,500.0 | 500.0 | 13.00× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,500.0 | 500.0 | 13.00× faster |
| tile | 3 elements | 1,682.5 | 129.0 | 13.04× faster |
| mean function: out | 512 × 4 × 3, float64 | 26,930.0 | 2,060.0 | 13.07× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,550.0 | 500.0 | 13.10× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,550.0 | 500.0 | 13.10× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,010.0 | 2,060.0 | 13.11× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,600.0 | 500.0 | 13.20× faster |
| nanmax | 3 elements, finite/NaN | 1,614.0 | 121.0 | 13.34× faster |
| Output reuse: var | 8 × 3, float64 | 5,225.0 | 390.0 | 13.40× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,400.0 | 400.0 | 13.50× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 200.0 | 13.50× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,910.0 | 140.0 | 13.64× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,500.0 | 400.0 | 13.75× faster |
| Output reuse: std | 8 × 3, float64 | 5,510.0 | 400.0 | 13.77× faster |
| normalize | 3 elements | 1,204.3 | 87.3 | 13.79× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,630.0 | 190.0 | 13.84× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,250.0 | 450.0 | 13.89× faster |
| argwhere | 3 elements | 1,324.0 | 94.4 | 14.03× faster |
| 3D vector normalization | pre-existing rows | 1,227.5 | 87.5 | 14.03× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,395.0 | 590.0 | 14.23× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,700.0 | 400.0 | 14.25× faster |
| nanmin | 3 elements, finite/NaN | 1,690.0 | 118.5 | 14.26× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,150.0 | 500.0 | 14.30× faster |
| 2D vector normalization | pre-existing rows | 1,233.2 | 86.1 | 14.32× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,290.0 | 500.0 | 14.58× faster |
| roll | 3 elements | 3,494.5 | 239.5 | 14.59× faster |
| Array protocol: contains | 3 int64 elements | 875.9 | 59.6 | 14.70× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,000.0 | 400.0 | 15.00× faster |
| linspace | 3 elements | 2,426.3 | 161.6 | 15.01× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,100.0 | 400.0 | 15.25× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,655.0 | 1,940.0 | 15.29× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,900.0 | 450.0 | 15.33× faster |
| random.seed | seed value | 1,430.5 | 93.0 | 15.38× faster |
| sum method: out | 512 × 4 × 3, float64 | 24,845.0 | 1,590.0 | 15.63× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,010.0 | 1,575.0 | 15.88× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,255.0 | 1,905.0 | 15.88× faster |
| Arguments: unique options | 8 elements | 8,210.0 | 505.0 | 16.26× faster |
| sum function: out | 512 × 4 × 3, float64 | 25,480.0 | 1,550.0 | 16.44× faster |
| Arguments: unique equal nan | 8 elements | 4,650.0 | 280.0 | 16.61× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 25,675.0 | 1,540.0 | 16.67× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,525.0 | 150.0 | 16.83× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,900.0 | 350.0 | 16.86× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,240.0 | 1,970.0 | 16.87× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,100.0 | 350.0 | 17.43× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 33,550.0 | 1,920.0 | 17.47× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,000.0 | 400.0 | 17.50× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,445.0 | 310.0 | 17.56× faster |
| Arguments: var correction | 8 × 3, float64 | 5,270.0 | 300.0 | 17.57× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,240.0 | 280.0 | 18.71× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,680.0 | 300.0 | 18.93× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,575.0 | 280.0 | 19.91× faster |
| Arguments: std correction | 8 × 3, float64 | 5,610.0 | 280.0 | 20.04× faster |
| Output reuse: ptp | 512 × 3, float64 | 18,035.0 | 825.0 | 21.86× faster |
| std | 3 elements | 4,961.0 | 188.0 | 26.39× faster |
| unique | 3 elements | 4,800.0 | 181.1 | 26.50× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 17,170.0 | 620.0 | 27.69× faster |
| unique | 1,024 elements | 12,281.5 | 433.3 | 28.34× faster |
| isclose | 3 elements | 8,027.5 | 277.0 | 28.98× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 186,475.0 | 5,195.0 | 35.90× faster |
| unique: axis=0, return counts | 512 × 2 | 135,895.0 | 3,760.0 | 36.14× faster |
| unique: axis=0, return index | 8 × 2 | 13,990.0 | 385.0 | 36.34× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 19,330.0 | 520.0 | 37.17× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 153,055.0 | 3,790.0 | 40.38× faster |
| unique: axis=0, return counts | 8 × 2 | 15,945.0 | 385.0 | 41.42× faster |
| unique: axis=0, return index | 512 × 2 | 145,330.0 | 3,425.0 | 42.43× faster |
| allclose | 3 elements | 9,139.0 | 172.5 | 52.98× faster |
| 3D vector cross product | pre-existing rows | 9,755.0 | 92.8 | 105.12× faster |
| cross | 3 elements | 9,742.5 | 92.4 | 105.44× faster |
| Array protocol: repr | 3 int64 elements | 11,209.5 | 82.9 | 135.22× faster |
| coplanar | 4 points | 12,241.5 | 67.0 | 182.71× faster |
| coplanar | 1,024 points | 743,611.0 | 1,001.0 | 742.87× faster |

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

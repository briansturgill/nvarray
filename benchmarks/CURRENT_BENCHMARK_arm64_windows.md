# nvarray full benchmark (arm64, windows)

**2026-12-16 06:10 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1989/1997**
Median nvarray vs NumPy: **2.86× faster** · Average nvarray vs NumPy: **4.60× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| asarray **NumPy wins** | 3 elements | 77.0 | 81.5 | 1.06× slower |
| asarray **NumPy wins** | 1,024 elements | 77.0 | 81.5 | 1.06× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 76.5 | 80.5 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 77.0 | 80.5 | 1.05× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 51.3 | 51.6 | 1.01× slower |
| Array protocol: len | 3 int64 elements | 51.3 | 51.3 | same speed |
| Arguments: array copy | 8 × 3, float64 | 100.0 | 100.0 | same speed |
| Arguments: asarray copy | 512 × 3, float64 | 100.0 | 100.0 | same speed |
| Array method: tobytes | 1,024 elements | 197.7 | 191.1 | 1.03× faster |
| Array method: tobytes | 3 elements | 81.2 | 77.0 | 1.05× faster |
| Array method: tolist | 3 elements | 100.1 | 93.5 | 1.07× faster |
| Arguments: array copy | 512 × 3, float64 | 110.0 | 100.0 | 1.10× faster |
| Arguments: astype copy | 512 × 3, float64 | 110.0 | 100.0 | 1.10× faster |
| Array protocol: reversed | 3 int64 elements | 207.4 | 187.1 | 1.11× faster |
| Arguments: asarray copy | 8 × 3, float64 | 100.0 | 90.0 | 1.11× faster |
| Array method: reshape | 1,024 elements | 136.7 | 120.4 | 1.14× faster |
| Array method: ravel | 3 elements | 97.4 | 85.5 | 1.14× faster |
| Array method: ravel | 1,024 elements | 97.4 | 85.5 | 1.14× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 55,081.5 | 48,213.0 | 1.14× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,346.5 | 1,168.2 | 1.15× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 49,840.0 | 43,132.0 | 1.16× faster |
| Array method: tolist | 1,024 elements | 11,667.0 | 10,002.5 | 1.17× faster |
| Array method: transpose | 1,024 elements | 173.0 | 145.5 | 1.19× faster |
| Arguments: astype copy | 8 × 3, float64 | 110.0 | 90.0 | 1.22× faster |
| Output reuse: isfinite | 512 × 3, float64 | 430.0 | 350.0 | 1.23× faster |
| Array method: tolist.rows | 3 × 3 float64 | 155.5 | 125.0 | 1.24× faster |
| Array method: transpose | 3 elements | 186.0 | 149.5 | 1.24× faster |
| Output reuse: isnan | 512 × 3, float64 | 440.0 | 350.0 | 1.26× faster |
| Array method: reshape | 3 elements | 136.2 | 108.2 | 1.26× faster |
| Output reuse: isinf | 512 × 3, float64 | 440.0 | 345.0 | 1.28× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,800.0 | 1.29× faster |
| float64 | scalar 1,024 | 103.5 | 78.5 | 1.32× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,543.9 | 1,164.2 | 1.33× faster |
| float64 | scalar 3 | 104.0 | 78.0 | 1.33× faster |
| Output reuse: sqrt | 512 × 3, float64 | 780.0 | 580.0 | 1.34× faster |
| isnan | 1,024 elements | 415.5 | 305.0 | 1.36× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 51,044.0 | 37,270.5 | 1.37× faster |
| iterable | 1,024 elements | 108.0 | 78.5 | 1.38× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 111.5 | 81.0 | 1.38× faster |
| iterable | 3 elements | 108.0 | 78.0 | 1.38× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,810.0 | 4,150.0 | 1.40× faster |
| isinf | 1,024 elements | 427.5 | 305.0 | 1.40× faster |
| zeros | 1,024 elements | 230.3 | 162.6 | 1.42× faster |
| Arguments: bincount weights | 512 elements | 1,060.0 | 740.0 | 1.43× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,500.0 | 1.44× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 46,814.0 | 32,397.5 | 1.44× faster |
| nvarray | 1,024 elements | 230.0 | 158.6 | 1.45× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,600.0 | 1,100.0 | 1.45× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,600.0 | 1,100.0 | 1.45× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,780.0 | 3,940.0 | 1.47× faster |
| Output reuse: degrees | 8 × 3, float64 | 280.0 | 190.0 | 1.47× faster |
| fmin | 1,024 elements | 522.0 | 353.5 | 1.48× faster |
| integer not equal | 1,024 elements, int64 | 460.6 | 311.2 | 1.48× faster |
| mod | 3 elements | 273.0 | 183.7 | 1.49× faster |
| remainder | 3 elements | 273.5 | 183.4 | 1.49× faster |
| divide | 3 elements | 242.4 | 162.3 | 1.49× faster |
| zeros | 3 elements | 119.5 | 80.0 | 1.49× faster |
| true divide | 3 elements | 243.1 | 162.3 | 1.50× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 800.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 300.0 | 200.0 | 1.50× faster |
| fmin.different | 1,024 elements | 493.5 | 329.0 | 1.50× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,710.0 | 2,470.0 | 1.50× faster |
| fmax | 1,024 elements | 533.0 | 353.0 | 1.51× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,252.0 | 1,490.0 | 1.51× faster |
| Output reuse: trunc | 512 × 3, float64 | 455.0 | 300.0 | 1.52× faster |
| square | 3 elements | 246.0 | 162.0 | 1.52× faster |
| nvarray | 3 elements | 119.3 | 78.1 | 1.53× faster |
| empty | 3 elements | 120.3 | 78.5 | 1.53× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 1,500.0 | 1.53× faster |
| interp.periodic | 1,024 elements | 25,343.0 | 16,389.0 | 1.55× faster |
| Arguments: empty like shape | 8 × 3, float64 | 265.0 | 170.0 | 1.56× faster |
| integer less | 1,024 elements, int64 | 432.6 | 276.7 | 1.56× faster |
| absolute | 1,024 elements | 405.5 | 259.3 | 1.56× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 990.0 | 630.0 | 1.57× faster |
| negative | 1,024 elements | 408.3 | 259.1 | 1.58× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,050.0 | 1,300.0 | 1.58× faster |
| integer greater equal | 1,024 elements, int64 | 436.8 | 276.2 | 1.58× faster |
| sqrt | 1,024 elements | 614.6 | 388.5 | 1.58× faster |
| integer greater | 1,024 elements, int64 | 438.6 | 277.2 | 1.58× faster |
| pow | 1,024 elements | 6,824.5 | 4,310.5 | 1.58× faster |
| power | 1,024 elements | 6,826.5 | 4,309.1 | 1.58× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 1,450.0 | 1.59× faster |
| abs | 1,024 elements | 411.5 | 259.4 | 1.59× faster |
| integer equal | 1,024 elements, int64 | 438.0 | 275.7 | 1.59× faster |
| integer less equal | 1,024 elements, int64 | 437.4 | 275.1 | 1.59× faster |
| trunc | 3 elements | 259.0 | 162.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 400.0 | 250.0 | 1.60× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 800.0 | 500.0 | 1.60× faster |
| integer operator.not equal | 1,024 elements, int64 | 478.0 | 297.7 | 1.61× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,250.0 | 1,400.0 | 1.61× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,300.0 | 1.62× faster |
| Output reuse: square | 8 × 3, float64 | 260.0 | 160.0 | 1.62× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,200.0 | 1,350.0 | 1.63× faster |
| floor divide | 3 elements | 268.5 | 163.7 | 1.64× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,400.0 | 1.64× faster |
| sqrt out | 512 elements | 460.0 | 280.0 | 1.64× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,760.0 | 9,590.0 | 1.64× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,755.0 | 9,580.0 | 1.64× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,980.0 | 9,710.0 | 1.65× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,899.8 | 2,363.6 | 1.65× faster |
| ndim | 1,024 elements | 152.0 | 92.0 | 1.65× faster |
| integer add | 3 elements, int64 | 246.8 | 149.0 | 1.66× faster |
| ndim | 3 elements | 152.5 | 92.0 | 1.66× faster |
| integer maximum | 1,024 elements, int64 | 502.9 | 302.2 | 1.66× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| Output reuse: square | 512 × 3, float64 | 450.0 | 270.0 | 1.67× faster |
| integer minimum | 1,024 elements, int64 | 506.7 | 303.8 | 1.67× faster |
| logical not | 1,024 elements | 667.2 | 398.2 | 1.68× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,250.0 | 1.68× faster |
| Output reuse: rint | 512 × 3, float64 | 455.0 | 270.0 | 1.69× faster |
| Output reuse: clip | 512 × 3, float64 | 2,260.0 | 1,340.0 | 1.69× faster |
| integer operator.less equal | 1,024 elements, int64 | 442.9 | 262.5 | 1.69× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,700.0 | 1,600.0 | 1.69× faster |
| Output reuse: radians | 8 × 3, float64 | 270.0 | 160.0 | 1.69× faster |
| empty | 1,024 elements | 141.5 | 83.7 | 1.69× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,100.0 | 650.0 | 1.69× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,300.0 | 1.69× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,100.0 | 650.0 | 1.69× faster |
| Output reuse: maximum | 512 × 3, float64 | 900.0 | 530.0 | 1.70× faster |
| Output reuse: minimum | 512 × 3, float64 | 900.0 | 530.0 | 1.70× faster |
| Output reuse: trunc | 8 × 3, float64 | 255.0 | 150.0 | 1.70× faster |
| integer operator.greater | 1,024 elements, int64 | 446.1 | 262.1 | 1.70× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,900.0 | 1,700.0 | 1.71× faster |
| Arguments: empty like shape | 512 × 3, float64 | 290.0 | 170.0 | 1.71× faster |
| Output reuse: signbit | 512 × 3, float64 | 410.0 | 240.0 | 1.71× faster |
| integer operator.less | 1,024 elements, int64 | 448.6 | 261.9 | 1.71× faster |
| left shift | 3 elements | 246.0 | 143.6 | 1.71× faster |
| integer operator.equal | 1,024 elements, int64 | 449.4 | 262.2 | 1.71× faster |
| fmax | 3 elements | 279.5 | 163.0 | 1.71× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,500.0 | 5,500.0 | 1.73× faster |
| integer operator.greater equal | 1,024 elements, int64 | 451.9 | 261.6 | 1.73× faster |
| trunc | 1,024 elements | 453.0 | 262.0 | 1.73× faster |
| Arguments: searchsorted right | 512 elements | 660.0 | 380.0 | 1.74× faster |
| ones | 1,024 elements | 716.3 | 412.4 | 1.74× faster |
| fromiter | 3 elements | 367.5 | 211.5 | 1.74× faster |
| Output reuse: divide | 512 × 3, float64 | 680.0 | 390.0 | 1.74× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,000.0 | 7,450.0 | 1.74× faster |
| integer subtract | 3 elements, int64 | 250.1 | 143.3 | 1.75× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,100.0 | 7,500.0 | 1.75× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,310.0 | 750.0 | 1.75× faster |
| fmin | 3 elements | 283.0 | 162.0 | 1.75× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,520.0 | 870.0 | 1.75× faster |
| right shift | 3 elements | 246.6 | 141.0 | 1.75× faster |
| arcsin | 3 elements | 254.5 | 145.5 | 1.75× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 700.0 | 400.0 | 1.75× faster |
| where(condition): 1d | 8 elements | 280.0 | 160.0 | 1.75× faster |
| empty like | 3 elements | 205.0 | 117.0 | 1.75× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,300.0 | 5,300.0 | 1.75× faster |
| sinh | 3 elements | 260.0 | 148.0 | 1.76× faster |
| integer multiply | 3 elements, int64 | 250.8 | 142.6 | 1.76× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,250.0 | 1.76× faster |
| Array protocol: unpickle | 3 int64 elements | 1,917.8 | 1,088.8 | 1.76× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,400.0 | 7,600.0 | 1.76× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,000.0 | 1,700.0 | 1.76× faster |
| Output reuse: exp | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| fabs | 3 elements | 260.5 | 147.0 | 1.77× faster |
| var | 1,024 elements | 5,528.5 | 3,119.5 | 1.77× faster |
| Output reuse: amax | 512 × 3, float64 | 9,315.0 | 5,250.0 | 1.77× faster |
| integer subtract | 1,024 elements, int64 | 467.0 | 263.2 | 1.77× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 450.0 | 1.78× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 800.0 | 450.0 | 1.78× faster |
| Arguments: fromiter count | 8 Python integers | 480.0 | 270.0 | 1.78× faster |
| Output reuse: expm1 | 8 × 3, float64 | 320.0 | 180.0 | 1.78× faster |
| array | 3 elements | 219.9 | 123.6 | 1.78× faster |
| integer floor divide | 3 elements, int64 | 250.1 | 140.5 | 1.78× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,200.0 | 7,400.0 | 1.78× faster |
| frombuffer.writable | 1,024 elements | 161.5 | 90.5 | 1.78× faster |
| add | 1,024 elements | 481.1 | 269.0 | 1.79× faster |
| Output reuse: arctan | 8 × 3, float64 | 340.0 | 190.0 | 1.79× faster |
| arcsinh | 3 elements | 267.0 | 149.0 | 1.79× faster |
| Output reuse: tan | 512 × 3, float64 | 4,570.0 | 2,550.0 | 1.79× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,385.0 | 770.0 | 1.80× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 500.0 | 1.80× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 500.0 | 1.80× faster |
| Output reuse: sinh | 8 × 3, float64 | 360.0 | 200.0 | 1.80× faster |
| Output reuse: floor | 512 × 3, float64 | 450.0 | 250.0 | 1.80× faster |
| Output reuse: ceil | 512 × 3, float64 | 450.0 | 250.0 | 1.80× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 499.9 | 1.80× faster |
| 3D vector component-wise division | pre-existing rows | 256.1 | 142.1 | 1.80× faster |
| integer power | 3 elements, int64 | 250.7 | 138.6 | 1.81× faster |
| integer pow | 3 elements, int64 | 250.5 | 138.4 | 1.81× faster |
| Array method: flatten | 3 elements | 164.6 | 90.8 | 1.81× faster |
| bitwise xor | 1,024 elements | 460.3 | 253.9 | 1.81× faster |
| size | 1,024 elements | 180.5 | 99.5 | 1.81× faster |
| Array method: copy | 3 elements | 163.6 | 90.1 | 1.82× faster |
| Output reuse: divmod | 8 × 3, float64 | 890.0 | 490.0 | 1.82× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,900.0 | 7,100.0 | 1.82× faster |
| floor divide | 1,024 elements | 7,494.8 | 4,125.0 | 1.82× faster |
| subtract | 1,024 elements | 478.9 | 263.5 | 1.82× faster |
| sin out | 8 elements | 300.0 | 165.0 | 1.82× faster |
| size | 3 elements | 181.0 | 99.5 | 1.82× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,300.0 | 7,300.0 | 1.82× faster |
| bitwise and | 1,024 elements | 463.2 | 254.2 | 1.82× faster |
| Output reuse: log2 | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| copysign | 1,024 elements | 712.0 | 390.0 | 1.83× faster |
| var | 3 elements | 4,568.0 | 2,499.5 | 1.83× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,900.0 | 7,050.0 | 1.83× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 550.0 | 300.0 | 1.83× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 550.0 | 300.0 | 1.83× faster |
| where(condition): 2d | 8 × 2 | 440.0 | 240.0 | 1.83× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,100.0 | 600.0 | 1.83× faster |
| arctan | 3 elements | 258.5 | 141.0 | 1.83× faster |
| square | 1,024 elements | 443.0 | 240.5 | 1.84× faster |
| Array method: prod | 1,024 elements | 1,715.0 | 930.5 | 1.84× faster |
| multiply | 1,024 elements | 483.9 | 262.2 | 1.85× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,200.0 | 650.0 | 1.85× faster |
| bitwise or | 1,024 elements | 469.9 | 254.4 | 1.85× faster |
| 2D vector component-wise division | pre-existing rows | 256.8 | 139.0 | 1.85× faster |
| isfinite | 1,024 elements | 426.5 | 230.5 | 1.85× faster |
| bitwise and | 3 elements | 248.2 | 134.0 | 1.85× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,800.0 | 970.0 | 1.86× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,000.0 | 7,000.0 | 1.86× faster |
| rint | 3 elements | 250.0 | 134.5 | 1.86× faster |
| bitwise xor | 3 elements | 248.7 | 133.7 | 1.86× faster |
| frombuffer.writable | 3 elements | 168.5 | 90.5 | 1.86× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,050.0 | 1,100.0 | 1.86× faster |
| bitwise or | 3 elements | 249.2 | 133.7 | 1.86× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 560.0 | 300.0 | 1.87× faster |
| expm1 | 3 elements | 257.0 | 137.5 | 1.87× faster |
| logical xor | 3 elements | 249.8 | 133.6 | 1.87× faster |
| Output reuse: amin | 512 × 3, float64 | 9,310.0 | 4,960.0 | 1.88× faster |
| Output reuse: equal | 512 × 3, float64 | 770.0 | 410.0 | 1.88× faster |
| Output reuse: not equal | 512 × 3, float64 | 770.0 | 410.0 | 1.88× faster |
| Output reuse: less | 512 × 3, float64 | 770.0 | 410.0 | 1.88× faster |
| Output reuse: less equal | 512 × 3, float64 | 770.0 | 410.0 | 1.88× faster |
| Output reuse: greater | 512 × 3, float64 | 770.0 | 410.0 | 1.88× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 310.0 | 165.0 | 1.88× faster |
| signbit | 1,024 elements | 401.5 | 213.5 | 1.88× faster |
| Output reuse: log | 8 × 3, float64 | 320.0 | 170.0 | 1.88× faster |
| fmin.different | 3 elements | 256.0 | 136.0 | 1.88× faster |
| not equal | 1,024 elements | 586.7 | 311.3 | 1.88× faster |
| unique: return counts | 512 elements | 7,220.0 | 3,830.0 | 1.89× faster |
| full | 1,024 elements | 663.0 | 351.5 | 1.89× faster |
| Array method: copy | 1,024 elements | 335.8 | 178.0 | 1.89× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,800.0 | 1.89× faster |
| in-place floor divide | 1,024 elements | 1,700.0 | 900.0 | 1.89× faster |
| integer mod | 3 elements, int64 | 250.8 | 132.7 | 1.89× faster |
| integer less equal | 3 elements, int64 | 247.4 | 130.6 | 1.89× faster |
| Arguments: bincount weights | 8 elements | 360.0 | 190.0 | 1.89× faster |
| Arguments: sort descending | 512 × 3, float64 | 8,280.0 | 4,370.0 | 1.89× faster |
| Output reuse: arcsin | 8 × 3, float64 | 360.0 | 190.0 | 1.89× faster |
| integer remainder | 3 elements, int64 | 250.5 | 132.1 | 1.90× faster |
| Output reuse: greater equal | 512 × 3, float64 | 780.0 | 410.0 | 1.90× faster |
| radians | 3 elements | 225.3 | 118.4 | 1.90× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| deg2rad | 3 elements | 227.1 | 118.9 | 1.91× faster |
| signbit | 3 elements | 255.0 | 133.5 | 1.91× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 325.0 | 170.0 | 1.91× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 900.0 | 470.0 | 1.91× faster |
| integer not equal | 3 elements, int64 | 248.2 | 129.6 | 1.92× faster |
| log10 | 3 elements | 262.5 | 137.0 | 1.92× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| integer less | 3 elements, int64 | 248.4 | 129.6 | 1.92× faster |
| Output reuse: abs | 512 × 3, float64 | 460.0 | 240.0 | 1.92× faster |
| Output reuse: negative | 512 × 3, float64 | 460.0 | 240.0 | 1.92× faster |
| true divide | 1,024 elements | 480.8 | 250.7 | 1.92× faster |
| integer greater equal | 3 elements, int64 | 249.7 | 130.0 | 1.92× faster |
| Output reuse: log1p | 8 × 3, float64 | 365.0 | 190.0 | 1.92× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| squeeze | 1 × 16 × 64 | 239.5 | 124.5 | 1.92× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 1,350.0 | 1.93× faster |
| divide | 1,024 elements | 482.8 | 250.6 | 1.93× faster |
| integer equal | 3 elements, int64 | 249.3 | 129.4 | 1.93× faster |
| Output reuse: power | 512 × 3, float64 | 10,120.0 | 5,250.0 | 1.93× faster |
| exp | 3 elements | 255.0 | 132.0 | 1.93× faster |
| logical or | 3 elements | 253.4 | 131.1 | 1.93× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 755.0 | 390.0 | 1.94× faster |
| divmod | 1,024 elements | 7,896.9 | 4,076.7 | 1.94× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 475.0 | 245.0 | 1.94× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 472.5 | 243.6 | 1.94× faster |
| integer greater | 3 elements, int64 | 251.2 | 129.3 | 1.94× faster |
| less equal | 3 elements | 254.9 | 131.2 | 1.94× faster |
| log2 | 3 elements | 255.5 | 131.5 | 1.94× faster |
| integer operator.subtract | 1,024 elements, int64 | 483.7 | 248.5 | 1.95× faster |
| not equal | 3 elements | 255.2 | 131.1 | 1.95× faster |
| frombuffer | 1,024 elements | 165.5 | 85.0 | 1.95× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,520.0 | 780.0 | 1.95× faster |
| nanmax | 1,024 elements, finite/NaN | 1,807.5 | 926.0 | 1.95× faster |
| frombuffer | 3 elements | 166.0 | 85.0 | 1.95× faster |
| right shift | 1,024 elements | 513.6 | 262.3 | 1.96× faster |
| isscalar | 3 elements | 431.0 | 220.0 | 1.96× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,650.0 | 1,350.0 | 1.96× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,500.0 | 2,800.0 | 1.96× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,500.0 | 2,800.0 | 1.96× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,500.0 | 2,800.0 | 1.96× faster |
| Output reuse: floor divide | 8 × 3, float64 | 610.0 | 310.0 | 1.97× faster |
| integer operator.add | 3 elements, int64 | 259.9 | 131.9 | 1.97× faster |
| log1p | 3 elements | 273.0 | 138.5 | 1.97× faster |
| logical and | 1,024 elements | 997.7 | 506.1 | 1.97× faster |
| equal | 3 elements | 257.0 | 130.3 | 1.97× faster |
| operator.xor | 1,024 elements | 479.3 | 243.0 | 1.97× faster |
| greater | 3 elements | 257.7 | 130.6 | 1.97× faster |
| minimum | 1,024 elements | 487.2 | 246.7 | 1.97× faster |
| degrees | 3 elements | 227.4 | 115.0 | 1.98× faster |
| isscalar | 1,024 elements | 431.5 | 217.5 | 1.98× faster |
| Array method: astype | 3 elements | 202.2 | 101.8 | 1.99× faster |
| rad2deg | 3 elements | 229.9 | 115.7 | 1.99× faster |
| Output reuse: copysign | 512 × 3, float64 | 955.0 | 480.0 | 1.99× faster |
| less | 3 elements | 259.3 | 130.3 | 1.99× faster |
| Array method: flatten | 1,024 elements | 356.1 | 178.9 | 1.99× faster |
| greater equal | 3 elements | 258.9 | 129.6 | 2.00× faster |
| arctan2 | 3 elements | 269.6 | 134.9 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 999.9 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 600.0 | 300.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,400.0 | 2,700.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,250.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,250.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 300.0 | 2.00× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,250.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,100.0 | 550.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 300.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 400.0 | 200.0 | 2.00× faster |
| in-place power | 3 elements | 300.0 | 150.0 | 2.00× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 320.0 | 160.0 | 2.00× faster |
| Output reuse: logical not | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: vecdot | 8 × 3, float64 | 580.0 | 290.0 | 2.00× faster |
| log | 3 elements | 259.0 | 129.5 | 2.00× faster |
| maximum | 1,024 elements | 489.6 | 244.7 | 2.00× faster |
| Array protocol: pickle | 3 int64 elements | 3,169.2 | 1,583.5 | 2.00× faster |
| integer multiply | 1,024 elements, int64 | 765.6 | 382.3 | 2.00× faster |
| around.decimals | 3 elements | 1,432.5 | 712.5 | 2.01× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,820.0 | 1,400.0 | 2.01× faster |
| operator.left shift | 3 elements | 259.2 | 128.6 | 2.02× faster |
| nanmin | 1,024 elements, finite/NaN | 1,862.5 | 921.0 | 2.02× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 8,500.0 | 4,200.0 | 2.02× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 6,500.0 | 3,200.0 | 2.03× faster |
| isfinite | 3 elements | 258.0 | 127.0 | 2.03× faster |
| operator.divmod | 3 elements | 570.1 | 280.6 | 2.03× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,600.0 | 5,200.0 | 2.04× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,600.0 | 5,200.0 | 2.04× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,000.0 | 4,900.0 | 2.04× faster |
| Output reuse: invert | 512 × 3, int64 | 470.0 | 230.0 | 2.04× faster |
| round.decimals | 3 elements | 1,456.5 | 712.5 | 2.04× faster |
| isnan | 3 elements | 260.0 | 127.0 | 2.05× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,250.0 | 5,000.0 | 2.05× faster |
| isinf | 3 elements | 259.5 | 126.5 | 2.05× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 11,500.0 | 5,600.0 | 2.05× faster |
| bincount | 3 elements | 267.0 | 130.0 | 2.05× faster |
| rint | 1,024 elements | 443.5 | 215.5 | 2.06× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,300.0 | 5,000.0 | 2.06× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,200.0 | 3,000.0 | 2.07× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 310.0 | 150.0 | 2.07× faster |
| integer operator.subtract | 3 elements, int64 | 262.0 | 126.6 | 2.07× faster |
| Output reuse: concatenate | 8 × 3, float64 | 560.0 | 270.0 | 2.07× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 8,300.0 | 4,000.0 | 2.08× faster |
| operator.right shift | 3 elements | 259.7 | 125.1 | 2.08× faster |
| shape | 3 elements | 164.0 | 79.0 | 2.08× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 810.0 | 390.0 | 2.08× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 810.0 | 390.0 | 2.08× faster |
| linspace: dtype=float64 | 512 samples | 3,230.0 | 1,555.0 | 2.08× faster |
| integer operator.multiply | 3 elements, int64 | 262.5 | 126.2 | 2.08× faster |
| full like | 1,024 elements | 816.5 | 392.0 | 2.08× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,145.0 | 3,910.0 | 2.08× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| sqrt out | 8 elements | 250.0 | 120.0 | 2.08× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,800.0 | 4,700.0 | 2.09× faster |
| left shift | 1,024 elements | 504.6 | 241.9 | 2.09× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,700.0 | 4,650.0 | 2.09× faster |
| Output reuse: arccos | 512 × 3, float64 | 5,490.0 | 2,630.0 | 2.09× faster |
| operator.floordiv | 3 elements | 262.6 | 125.6 | 2.09× faster |
| Arguments: astype dtype | 8 × 3, float64 | 230.0 | 110.0 | 2.09× faster |
| logical and | 3 elements | 254.5 | 121.7 | 2.09× faster |
| operator.right shift | 1,024 elements | 532.6 | 254.0 | 2.10× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 8,500.0 | 4,050.0 | 2.10× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,050.0 | 500.0 | 2.10× faster |
| Output reuse: fmax | 512 × 3, float64 | 820.0 | 390.0 | 2.10× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,900.0 | 4,700.0 | 2.11× faster |
| integer divmod | 3 elements, int64 | 557.9 | 264.3 | 2.11× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,900.0 | 900.0 | 2.11× faster |
| integer operator.multiply | 1,024 elements, int64 | 778.4 | 368.6 | 2.11× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,360.0 | 1,590.0 | 2.11× faster |
| shape | 1,024 elements | 165.0 | 78.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,550.0 | 1,200.0 | 2.12× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 6,800.0 | 3,200.0 | 2.12× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 850.0 | 400.0 | 2.12× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 850.0 | 400.0 | 2.12× faster |
| Output reuse: rint | 8 × 3, float64 | 255.0 | 120.0 | 2.12× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,190.0 | 1,030.0 | 2.13× faster |
| less equal | 1,024 elements | 583.3 | 274.3 | 2.13× faster |
| operator.xor | 3 elements | 259.9 | 122.1 | 2.13× faster |
| less | 1,024 elements | 589.3 | 276.5 | 2.13× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11,300.0 | 5,300.0 | 2.13× faster |
| greater equal | 1,024 elements | 585.7 | 274.6 | 2.13× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,600.0 | 750.0 | 2.13× faster |
| integer minimum | 3 elements, int64 | 247.9 | 116.2 | 2.13× faster |
| integer maximum | 3 elements, int64 | 247.7 | 116.1 | 2.13× faster |
| Output reuse: divmod | 512 × 3, float64 | 12,790.0 | 5,990.0 | 2.14× faster |
| Output reuse: floor divide | 512 × 3, float64 | 12,515.0 | 5,850.0 | 2.14× faster |
| greater | 1,024 elements | 585.2 | 273.4 | 2.14× faster |
| Output reuse: cos | 8 × 3, float64 | 300.0 | 140.0 | 2.14× faster |
| Output reuse: fmin | 512 × 3, float64 | 815.0 | 380.0 | 2.14× faster |
| Output reuse: log10 | 8 × 3, float64 | 365.0 | 170.0 | 2.15× faster |
| equal | 1,024 elements | 586.1 | 272.9 | 2.15× faster |
| Output reuse: sign | 512 × 3, float64 | 1,010.0 | 470.0 | 2.15× faster |
| ones like | 1,024 elements | 944.0 | 439.0 | 2.15× faster |
| integer operator.power | 3 elements, int64 | 263.9 | 122.7 | 2.15× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 8,200.0 | 3,800.0 | 2.16× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 410.0 | 190.0 | 2.16× faster |
| tan | 1,024 elements | 3,703.2 | 1,716.1 | 2.16× faster |
| expm1 | 1,024 elements | 2,959.0 | 1,366.5 | 2.17× faster |
| hypot | 3 elements | 251.0 | 115.9 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 650.0 | 300.0 | 2.17× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 650.0 | 300.0 | 2.17× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 650.0 | 300.0 | 2.17× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 650.0 | 300.0 | 2.17× faster |
| Output reuse: positive | 8 × 3, float64 | 260.0 | 120.0 | 2.17× faster |
| Output reuse: sqrt | 8 × 3, float64 | 260.0 | 120.0 | 2.17× faster |
| Output reuse: floor | 8 × 3, float64 | 260.0 | 120.0 | 2.17× faster |
| Output reuse: ceil | 8 × 3, float64 | 260.0 | 120.0 | 2.17× faster |
| where(condition): 1d | 512 elements | 1,150.0 | 530.0 | 2.17× faster |
| integer operator.bitwise and | 3 elements, int64 | 261.2 | 120.2 | 2.17× faster |
| Output reuse: invert | 8 × 3, int64 | 250.0 | 115.0 | 2.17× faster |
| Output reuse: exp | 512 × 3, float64 | 3,240.0 | 1,490.0 | 2.17× faster |
| integer add | 1,024 elements, int64 | 466.9 | 214.3 | 2.18× faster |
| integer operator.bitwise or | 3 elements, int64 | 261.8 | 120.1 | 2.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,600.0 | 1,650.0 | 2.18× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,100.0 | 2.18× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,100.0 | 2.18× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,100.0 | 2.18× faster |
| exp | 1,024 elements | 2,296.0 | 1,051.5 | 2.18× faster |
| Arguments: transpose axes | 8 × 3, float64 | 350.0 | 160.0 | 2.19× faster |
| operator.left shift | 1,024 elements | 513.1 | 234.1 | 2.19× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,230.0 | 560.0 | 2.20× faster |
| Array method: max | 1,024 elements | 490.8 | 223.2 | 2.20× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,000.0 | 2.20× faster |
| Output reuse: power | 8 × 3, float64 | 550.0 | 250.0 | 2.20× faster |
| Array method: min | 1,024 elements | 488.1 | 221.7 | 2.20× faster |
| transpose | 1 × 3 | 277.0 | 125.5 | 2.21× faster |
| copysign | 3 elements | 276.0 | 125.0 | 2.21× faster |
| Output reuse: abs | 8 × 3, float64 | 265.0 | 120.0 | 2.21× faster |
| copy | 1,024 elements | 509.5 | 230.5 | 2.21× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,400.0 | 2.21× faster |
| sin | 3 elements | 236.5 | 106.7 | 2.22× faster |
| maximum | 3 elements | 253.7 | 114.4 | 2.22× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,370.0 | 1,970.0 | 2.22× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,930.0 | 870.0 | 2.22× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,000.0 | 900.0 | 2.22× faster |
| minimum | 3 elements | 253.1 | 113.8 | 2.22× faster |
| result type | 1,024 elements | 143.5 | 64.5 | 2.22× faster |
| result type | 3 elements | 143.6 | 64.5 | 2.23× faster |
| integer operator.remainder | 3 elements, int64 | 262.8 | 117.9 | 2.23× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 246.2 | 110.0 | 2.24× faster |
| arccos | 3 elements | 237.4 | 105.9 | 2.24× faster |
| invert | 1,024 elements | 415.0 | 185.0 | 2.24× faster |
| integer positive | 1,024 elements, int64 | 412.1 | 183.6 | 2.24× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,250.0 | 1,000.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 800.0 | 2.25× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 400.0 | 2.25× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 400.0 | 2.25× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 450.0 | 200.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 900.0 | 400.0 | 2.25× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,200.0 | 2.25× faster |
| Arguments: transpose axes | 512 × 3, float64 | 360.0 | 160.0 | 2.25× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 630.0 | 280.0 | 2.25× faster |
| Output reuse: sign | 8 × 3, float64 | 270.0 | 120.0 | 2.25× faster |
| integer negative | 1,024 elements, int64 | 410.1 | 181.9 | 2.25× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,015.0 | 450.0 | 2.26× faster |
| bitwise not | 1,024 elements | 418.1 | 185.2 | 2.26× faster |
| integer abs | 1,024 elements, int64 | 419.0 | 185.4 | 2.26× faster |
| arctan | 1,024 elements | 3,583.5 | 1,585.5 | 2.26× faster |
| bitwise invert | 1,024 elements | 414.4 | 183.3 | 2.26× faster |
| copy | 3 elements | 312.0 | 137.5 | 2.27× faster |
| integer operator.less equal | 3 elements, int64 | 262.4 | 115.6 | 2.27× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,200.0 | 2,290.0 | 2.27× faster |
| transpose | 16 × 64 | 284.5 | 125.0 | 2.28× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,300.0 | 5,400.0 | 2.28× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 980.0 | 430.0 | 2.28× faster |
| integer operator.not equal | 3 elements, int64 | 263.1 | 115.3 | 2.28× faster |
| ceil | 1,024 elements | 411.1 | 180.1 | 2.28× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,005.0 | 440.0 | 2.28× faster |
| integer operator.greater equal | 3 elements, int64 | 263.6 | 115.4 | 2.28× faster |
| integer operator.less | 3 elements, int64 | 264.1 | 115.6 | 2.28× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,600.0 | 700.0 | 2.29× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 700.0 | 2.29× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 350.0 | 2.29× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 350.0 | 2.29× faster |
| Output reuse: add | 512 × 3, float64 | 640.0 | 280.0 | 2.29× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,600.0 | 699.9 | 2.29× faster |
| integer operator.equal | 3 elements, int64 | 264.5 | 115.7 | 2.29× faster |
| logical not | 3 elements | 231.7 | 101.3 | 2.29× faster |
| tan | 3 elements | 236.0 | 103.0 | 2.29× faster |
| bitwise invert | 3 elements | 229.3 | 100.0 | 2.29× faster |
| floor | 1,024 elements | 413.1 | 180.0 | 2.30× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,010.0 | 440.0 | 2.30× faster |
| Output reuse: cos | 512 × 3, float64 | 4,180.0 | 1,820.0 | 2.30× faster |
| integer operator.greater | 3 elements, int64 | 266.5 | 115.9 | 2.30× faster |
| invert | 3 elements | 228.8 | 99.5 | 2.30× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,000.0 | 2.30× faster |
| Arguments: interp period | 512 elements | 10,745.0 | 4,670.0 | 2.30× faster |
| bool | scalar 3 | 178.5 | 77.5 | 2.30× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 1,300.0 | 2.31× faster |
| cos | 1,024 elements | 2,832.9 | 1,225.4 | 2.31× faster |
| cos | 3 elements | 233.1 | 100.8 | 2.31× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 370.0 | 160.0 | 2.31× faster |
| integer negative | 3 elements, int64 | 231.4 | 99.9 | 2.32× faster |
| bitwise not | 3 elements | 231.7 | 99.6 | 2.33× faster |
| integer operator.add | 1,024 elements, int64 | 473.2 | 203.4 | 2.33× faster |
| linspace: retstep=True | 512 samples | 3,030.0 | 1,300.0 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 699.9 | 300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 700.0 | 300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 700.0 | 300.0 | 2.33× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 700.0 | 300.0 | 2.33× faster |
| in-place bitwise xor | 1,024 elements | 700.0 | 300.0 | 2.33× faster |
| Output reuse: tan | 8 × 3, float64 | 350.0 | 150.0 | 2.33× faster |
| Output reuse: arccos | 8 × 3, float64 | 350.0 | 150.0 | 2.33× faster |
| Output reuse: subtract | 512 × 3, float64 | 630.0 | 270.0 | 2.33× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 299.9 | 2.33× faster |
| positive | 3 elements | 230.9 | 98.7 | 2.34× faster |
| integer absolute | 1,024 elements, int64 | 431.4 | 184.4 | 2.34× faster |
| count nonzero | 3 elements | 220.0 | 94.0 | 2.34× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,150.0 | 4,750.0 | 2.35× faster |
| around.decimals | 1,024 elements | 2,077.5 | 885.0 | 2.35× faster |
| Output reuse: isnan | 8 × 3, float64 | 270.0 | 115.0 | 2.35× faster |
| integer positive | 3 elements, int64 | 232.1 | 98.6 | 2.35× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,300.0 | 1,400.0 | 2.36× faster |
| Output reuse: sin | 8 × 3, float64 | 330.0 | 140.0 | 2.36× faster |
| Arguments: tobytes order | 8 × 3, float64 | 260.0 | 110.0 | 2.36× faster |
| Output reuse: isinf | 8 × 3, float64 | 260.0 | 110.0 | 2.36× faster |
| Output reuse: isfinite | 8 × 3, float64 | 260.0 | 110.0 | 2.36× faster |
| Output reuse: signbit | 8 × 3, float64 | 260.0 | 110.0 | 2.36× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,400.0 | 6,500.0 | 2.37× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,400.0 | 6,500.0 | 2.37× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,400.0 | 6,500.0 | 2.37× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,400.0 | 6,500.0 | 2.37× faster |
| bool | scalar 1,024 | 182.5 | 77.0 | 2.37× faster |
| Output reuse: multiply | 512 × 3, float64 | 640.0 | 270.0 | 2.37× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 5,100.0 | 2.37× faster |
| concatenate | 3 elements | 433.0 | 182.5 | 2.37× faster |
| integer absolute | 3 elements, int64 | 233.6 | 98.4 | 2.37× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,490.0 | 5,260.0 | 2.37× faster |
| integer abs | 3 elements, int64 | 233.7 | 98.4 | 2.38× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,200.0 | 6,400.0 | 2.38× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 950.0 | 400.0 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 950.0 | 400.0 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 950.0 | 400.0 | 2.38× faster |
| concatenate | 1,024 elements | 872.0 | 367.0 | 2.38× faster |
| indices | 32 × 32 | 2,323.5 | 977.5 | 2.38× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,300.0 | 6,400.0 | 2.39× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,300.0 | 6,400.0 | 2.39× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,500.0 | 2,300.0 | 2.39× faster |
| integer operator.negative | 1,024 elements, int64 | 418.6 | 175.0 | 2.39× faster |
| integer operator.positive | 1,024 elements, int64 | 422.7 | 176.6 | 2.39× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 11,500.0 | 4,800.0 | 2.40× faster |
| prod | 1,024 elements | 2,132.5 | 890.0 | 2.40× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 250.0 | 2.40× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,400.0 | 6,400.0 | 2.41× faster |
| sign | 3 elements | 237.6 | 98.7 | 2.41× faster |
| arccos | 1,024 elements | 4,245.8 | 1,763.6 | 2.41× faster |
| round.decimals | 1,024 elements | 2,151.0 | 893.0 | 2.41× faster |
| reshape | 1,024 elements | 436.5 | 181.0 | 2.41× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,900.0 | 1,200.0 | 2.42× faster |
| Output reuse: fabs | 8 × 3, float64 | 290.0 | 120.0 | 2.42× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 400.0 | 165.0 | 2.42× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,800.0 | 2,800.0 | 2.43× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,020.0 | 420.0 | 2.43× faster |
| linspace: dtype=bool | 512 samples | 3,670.0 | 1,510.0 | 2.43× faster |
| Output reuse: sum | 512 × 3, float64 | 4,040.0 | 1,660.0 | 2.43× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,600.0 | 2,300.0 | 2.43× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,600.0 | 2,300.0 | 2.43× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,600.0 | 2,300.0 | 2.43× faster |
| arange | 1,024 elements | 443.9 | 182.2 | 2.44× faster |
| Output reuse: add | 8 × 3, float64 | 390.0 | 160.0 | 2.44× faster |
| Output reuse: subtract | 8 × 3, float64 | 390.0 | 160.0 | 2.44× faster |
| Output reuse: divide | 8 × 3, float64 | 390.0 | 160.0 | 2.44× faster |
| arcsin | 1,024 elements | 4,218.0 | 1,730.0 | 2.44× faster |
| Array method: all | 1,024 elements | 1,140.2 | 466.8 | 2.44× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,200.0 | 900.0 | 2.44× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 450.0 | 2.44× faster |
| integer operator.absolute | 1,024 elements, int64 | 433.9 | 177.5 | 2.44× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,100.0 | 2.45× faster |
| Output reuse: negative | 8 × 3, float64 | 270.0 | 110.0 | 2.45× faster |
| operator.divmod | 1,024 elements | 1,926.4 | 783.3 | 2.46× faster |
| Arguments: index range | 512 × 3, float64 | 17,150.0 | 6,970.0 | 2.46× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 650.0 | 2.46× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,170.0 | 2,500.0 | 2.47× faster |
| fliplr | 3 elements | 268.0 | 108.5 | 2.47× faster |
| pow | 3 elements | 267.6 | 108.2 | 2.47× faster |
| power | 3 elements | 268.2 | 108.2 | 2.48× faster |
| isclose | 1,024 elements | 10,669.5 | 4,293.5 | 2.49× faster |
| fliplr | 1,024 elements | 270.0 | 108.5 | 2.49× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 300.0 | 2.50× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 300.0 | 2.50× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,500.0 | 1,400.0 | 2.50× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 750.0 | 300.0 | 2.50× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 750.0 | 300.0 | 2.50× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 750.0 | 300.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 500.0 | 200.0 | 2.50× faster |
| in-place right shift | 3 elements | 500.0 | 200.0 | 2.50× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 400.0 | 160.0 | 2.50× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,300.0 | 920.0 | 2.50× faster |
| Output reuse: multiply | 8 × 3, float64 | 400.0 | 160.0 | 2.50× faster |
| Output reuse: fmax | 8 × 3, float64 | 400.0 | 160.0 | 2.50× faster |
| Output reuse: fmin | 8 × 3, float64 | 400.0 | 160.0 | 2.50× faster |
| absolute | 3 elements | 232.8 | 92.9 | 2.51× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 9,400.0 | 3,750.0 | 2.51× faster |
| sqrt | 3 elements | 227.9 | 90.9 | 2.51× faster |
| atleast 2d | 3 elements | 391.5 | 156.0 | 2.51× faster |
| 3D vector absolute value | pre-existing rows | 232.8 | 92.6 | 2.51× faster |
| integer operator.invert | 1,024 elements, int64 | 430.7 | 170.9 | 2.52× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,650.0 | 1,050.0 | 2.52× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,100.0 | 3,600.0 | 2.53× faster |
| abs | 3 elements | 233.9 | 92.5 | 2.53× faster |
| atleast 2d | 1,024 elements | 394.5 | 156.0 | 2.53× faster |
| where | 1,024 elements | 1,103.4 | 435.6 | 2.53× faster |
| integer divmod | 1,024 elements, int64 | 1,925.8 | 759.9 | 2.53× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,900.0 | 3,900.0 | 2.54× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,300.0 | 2.54× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 660.0 | 260.0 | 2.54× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 660.0 | 260.0 | 2.54× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 660.0 | 260.0 | 2.54× faster |
| Output reuse: left shift | 512 × 3, int64 | 660.0 | 260.0 | 2.54× faster |
| Output reuse: right shift | 512 × 3, int64 | 660.0 | 260.0 | 2.54× faster |
| Output reuse: remainder | 8 × 3, float64 | 610.0 | 240.0 | 2.54× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 560.0 | 220.0 | 2.55× faster |
| column stack | 1,024 elements | 2,225.0 | 874.0 | 2.55× faster |
| take | 1,024 elements | 2,442.0 | 958.5 | 2.55× faster |
| logical or | 1,024 elements | 1,000.4 | 392.2 | 2.55× faster |
| mod | 1,024 elements | 7,530.8 | 2,947.7 | 2.55× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 900.0 | 2.56× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 900.0 | 2.56× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 900.0 | 2.56× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,250.0 | 4,400.0 | 2.56× faster |
| remainder | 1,024 elements | 7,486.2 | 2,925.6 | 2.56× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,400.0 | 2,500.0 | 2.56× faster |
| atleast 1d | 3 elements | 227.0 | 88.5 | 2.56× faster |
| atleast 1d | 1,024 elements | 227.0 | 88.5 | 2.56× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,400.0 | 4,050.0 | 2.57× faster |
| 2D vector absolute value | pre-existing rows | 235.6 | 91.7 | 2.57× faster |
| unravel index | 3 elements | 511.5 | 199.0 | 2.57× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 700.0 | 2.57× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,050.0 | 2.57× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 350.0 | 2.57× faster |
| normalize | 1,024 elements | 1,894.0 | 735.9 | 2.57× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,700.0 | 2,600.0 | 2.58× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 299.0 | 116.0 | 2.58× faster |
| negative | 3 elements | 234.0 | 90.5 | 2.59× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,560.0 | 990.0 | 2.59× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,100.0 | 3,900.0 | 2.59× faster |
| linspace: dtype=int64 | 512 samples | 4,020.0 | 1,550.0 | 2.59× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,400.0 | 4,000.0 | 2.60× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,700.0 | 4,500.0 | 2.60× faster |
| Output reuse: copysign | 8 × 3, float64 | 390.0 | 150.0 | 2.60× faster |
| logical xor | 1,024 elements | 911.3 | 349.3 | 2.61× faster |
| integer pow | 1,024 elements, int64 | 1,295.4 | 495.7 | 2.61× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,500.0 | 4,400.0 | 2.61× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,400.0 | 4,350.0 | 2.62× faster |
| allclose | 1,024 elements | 11,821.5 | 4,505.5 | 2.62× faster |
| add | 3 elements | 249.8 | 95.2 | 2.62× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 501.3 | 191.0 | 2.62× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| integer power | 1,024 elements, int64 | 1,298.8 | 494.3 | 2.63× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,450.0 | 2,450.0 | 2.63× faster |
| intp | scalar 3 | 197.5 | 75.0 | 2.63× faster |
| Output reuse: sin | 512 × 3, float64 | 4,540.0 | 1,720.0 | 2.64× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,100.0 | 4,200.0 | 2.64× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,700.0 | 1,400.0 | 2.64× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,700.0 | 1,400.0 | 2.64× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 799.9 | 300.0 | 2.67× faster |
| variable-count repeat | 8 elements, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 800.0 | 300.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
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
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 900.0 | 2.67× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 800.0 | 300.0 | 2.67× faster |
| in-place power | 1,024 elements | 800.0 | 300.0 | 2.67× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,100.0 | 4,150.0 | 2.67× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 507.8 | 189.8 | 2.68× faster |
| subtract | 3 elements | 248.1 | 92.7 | 2.68× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 15,000.0 | 5,600.0 | 2.68× faster |
| Arguments: tobytes order | 512 × 3, float64 | 965.0 | 360.0 | 2.68× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,150.0 | 800.0 | 2.69× faster |
| Array method: max | 3 elements | 373.4 | 138.8 | 2.69× faster |
| sinh | 1,024 elements | 4,922.0 | 1,828.5 | 2.69× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,260.0 | 1,210.0 | 2.69× faster |
| arange | 3 elements | 257.1 | 95.4 | 2.69× faster |
| Output reuse: sinh | 512 × 3, float64 | 7,150.0 | 2,650.0 | 2.70× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 510.9 | 189.0 | 2.70× faster |
| squeeze | 1 × 3 | 247.5 | 91.5 | 2.70× faster |
| integer floor divide | 1,024 elements, int64 | 1,399.8 | 517.4 | 2.71× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 850.0 | 2.71× faster |
| integer operator.invert | 3 elements, int64 | 241.5 | 89.2 | 2.71× faster |
| ceil | 3 elements | 232.6 | 85.9 | 2.71× faster |
| floor | 3 elements | 232.5 | 85.7 | 2.71× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 699.9 | 2.71× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,900.0 | 699.9 | 2.71× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 14,700.0 | 5,400.0 | 2.72× faster |
| multiply | 3 elements | 248.7 | 91.2 | 2.73× faster |
| integer true divide | 1,024 elements, int64 | 1,711.1 | 626.4 | 2.73× faster |
| 2D vector addition | indexed row, tuple as right operand | 517.5 | 189.4 | 2.73× faster |
| integer operator.negative | 3 elements, int64 | 244.6 | 89.5 | 2.73× faster |
| integer remainder | 1,024 elements, int64 | 1,398.2 | 511.0 | 2.74× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,600.0 | 5,700.0 | 2.74× faster |
| integer divide | 1,024 elements, int64 | 1,715.7 | 626.0 | 2.74× faster |
| Array method: min | 3 elements | 378.9 | 137.9 | 2.75× faster |
| integer operator.positive | 3 elements, int64 | 242.1 | 88.1 | 2.75× faster |
| nonzero | 3 elements | 389.0 | 141.5 | 2.75× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 503.2 | 183.0 | 2.75× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,650.0 | 600.0 | 2.75× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,600.0 | 2,400.0 | 2.75× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,100.0 | 400.0 | 2.75× faster |
| int64 | scalar 3 | 206.5 | 75.0 | 2.75× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 534.3 | 194.0 | 2.75× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,700.0 | 5,700.0 | 2.75× faster |
| 2D vector addition | indexed row, tuple as left operand | 510.4 | 185.1 | 2.76× faster |
| int64 | scalar 1,024 | 207.0 | 75.0 | 2.76× faster |
| 2D vector unary plus | pre-existing rows | 242.7 | 87.9 | 2.76× faster |
| 3D vector unary plus | pre-existing rows | 242.7 | 87.8 | 2.76× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,700.0 | 1,700.0 | 2.76× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 529.2 | 191.4 | 2.76× faster |
| integer operator.power | 1,024 elements, int64 | 1,307.5 | 472.6 | 2.77× faster |
| operator.floordiv | 1,024 elements | 1,412.6 | 510.3 | 2.77× faster |
| flip | 3 elements | 345.0 | 124.5 | 2.77× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 509.1 | 183.7 | 2.77× faster |
| Arguments: reshape copy | 512 × 3, float64 | 970.0 | 350.0 | 2.77× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 513.3 | 185.2 | 2.77× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,100.0 | 2,200.0 | 2.77× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 13,050.0 | 4,700.0 | 2.78× faster |
| integer mod | 1,024 elements, int64 | 1,398.6 | 503.7 | 2.78× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,800.0 | 4,600.0 | 2.78× faster |
| 3D vector addition | indexed row, tuple as right operand | 535.2 | 192.3 | 2.78× faster |
| intp | scalar 1,024 | 207.5 | 74.5 | 2.79× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,340.0 | 4,070.0 | 2.79× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,000.0 | 2,150.0 | 2.79× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,350.0 | 5,500.0 | 2.79× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 250.0 | 2.80× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 250.0 | 2.80× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 250.0 | 2.80× faster |
| in-place left shift | 1,024 elements | 700.0 | 250.0 | 2.80× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,700.0 | 5,600.0 | 2.80× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,450.0 | 2,300.0 | 2.80× faster |
| frombuffer.offset | 1,024 elements | 339.5 | 121.0 | 2.81× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,250.0 | 800.0 | 2.81× faster |
| frombuffer.offset | 3 elements | 340.5 | 121.0 | 2.81× faster |
| unravel index | 1,024 elements | 1,932.5 | 686.5 | 2.82× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,350.0 | 5,450.0 | 2.82× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,070.0 | 1,090.0 | 2.82× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 522.2 | 185.4 | 2.82× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,500.0 | 5,500.0 | 2.82× faster |
| sign | 1,024 elements | 943.9 | 334.9 | 2.82× faster |
| empty like | 1,024 elements | 328.5 | 116.5 | 2.82× faster |
| linspace: endpoint=False | 512 samples | 2,820.0 | 1,000.0 | 2.82× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,800.0 | 1,700.0 | 2.82× faster |
| reshape | 3 elements | 467.5 | 165.5 | 2.82× faster |
| flip | 1,024 elements | 350.5 | 124.0 | 2.83× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,200.0 | 3,250.0 | 2.83× faster |
| Array method: sum | 1,024 elements | 583.5 | 206.0 | 2.83× faster |
| variable-count repeat | 8 elements, float64, contiguous | 850.0 | 300.0 | 2.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 850.0 | 300.0 | 2.83× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 850.0 | 300.0 | 2.83× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,600.0 | 5,500.0 | 2.84× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,600.0 | 5,500.0 | 2.84× faster |
| where(condition): 2d | 512 × 2 | 4,265.0 | 1,500.0 | 2.84× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,100.0 | 3,200.0 | 2.84× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 529.3 | 185.8 | 2.85× faster |
| sum method: out | 8 × 4 × 3, float64 | 970.0 | 340.0 | 2.85× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,700.0 | 3,750.0 | 2.85× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,340.0 | 820.0 | 2.85× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 8,850.0 | 3,100.0 | 2.85× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,000.0 | 2,100.0 | 2.86× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,000.0 | 4,900.0 | 2.86× faster |
| Output reuse: maximum | 8 × 3, float64 | 400.0 | 140.0 | 2.86× faster |
| Output reuse: minimum | 8 × 3, float64 | 400.0 | 140.0 | 2.86× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 14,300.0 | 5,000.0 | 2.86× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,404.5 | 490.7 | 2.86× faster |
| divmod | 3 elements | 571.2 | 199.0 | 2.87× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 540.5 | 188.0 | 2.88× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,300.0 | 800.0 | 2.88× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,900.0 | 2,400.0 | 2.88× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,900.0 | 2,400.0 | 2.88× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,900.0 | 2,400.0 | 2.88× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 920.0 | 320.0 | 2.88× faster |
| integer operator.absolute | 3 elements, int64 | 251.0 | 87.3 | 2.88× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 541.1 | 187.9 | 2.88× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,050.0 | 2,100.0 | 2.88× faster |
| Output reuse: var | 512 × 3, float64 | 13,320.0 | 4,620.0 | 2.88× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,761.0 | 610.0 | 2.89× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 900.0 | 2.89× faster |
| log2 | 1,024 elements | 3,113.0 | 1,077.5 | 2.89× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,700.0 | 3,700.0 | 2.89× faster |
| 3D vector addition | indexed row, tuple as left operand | 540.4 | 186.8 | 2.89× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 550.0 | 190.0 | 2.89× faster |
| log | 1,024 elements | 3,130.0 | 1,079.0 | 2.90× faster |
| sort | 1,024 elements, non-monotonic, repeated | 11,317.5 | 3,900.0 | 2.90× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,000.0 | 3,100.0 | 2.90× faster |
| matmul | 1,024 elements | 902.4 | 310.4 | 2.91× faster |
| diag | 32 elements | 954.5 | 328.0 | 2.91× faster |
| outer | 1,024 elements | 7,114.0 | 2,443.0 | 2.91× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,200.0 | 2.92× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,490.0 | 1,530.0 | 2.93× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,000.0 | 1,700.0 | 2.94× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,900.0 | 2,000.0 | 2.95× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,500.0 | 2,200.0 | 2.95× faster |
| Output reuse: log | 512 × 3, float64 | 4,530.0 | 1,530.0 | 2.96× faster |
| log1p | 1,024 elements | 4,853.0 | 1,637.5 | 2.96× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,800.0 | 1,950.0 | 2.97× faster |
| Arguments: index range | 8 × 3, float64 | 1,250.0 | 420.0 | 2.98× faster |
| linalg.norm | 1,024 elements | 1,213.3 | 407.5 | 2.98× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,850.0 | 2,300.0 | 2.98× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,070.0 | 2,370.0 | 2.98× faster |
| Array method: prod | 3 elements | 473.0 | 158.5 | 2.98× faster |
| array equal | 1,024 elements | 1,300.5 | 435.5 | 2.99× faster |
| array equiv | 3 elements | 1,047.0 | 349.5 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 899.9 | 300.0 | 3.00× faster |
| variable-count repeat | 8 elements, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 600.0 | 200.0 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 600.0 | 200.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 800.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 500.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 800.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,600.0 | 2,200.0 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 300.0 | 3.00× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 200.0 | 3.00× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,100.0 | 700.0 | 3.00× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 800.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 600.0 | 200.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 600.0 | 200.0 | 3.00× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 420.0 | 140.0 | 3.00× faster |
| 3D vector negation | pre-existing rows | 246.8 | 82.2 | 3.00× faster |
| clip | 1,024 elements | 1,920.9 | 639.3 | 3.00× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,490.0 | 4,485.0 | 3.01× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,950.0 | 4,300.0 | 3.01× faster |
| Arguments: var correction | 512 × 3, float64 | 13,495.0 | 4,480.0 | 3.01× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,440.0 | 4,455.0 | 3.02× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,570.0 | 520.0 | 3.02× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,650.0 | 2,200.0 | 3.02× faster |
| arctan2 | 1,024 elements | 8,659.5 | 2,862.6 | 3.03× faster |
| 3D vector addition | pre-existing rows | 261.4 | 86.4 | 3.03× faster |
| 2D vector addition | existing row, tuple as right operand | 412.5 | 136.3 | 3.03× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,000.0 | 1,650.0 | 3.03× faster |
| array equiv | 1,024 elements | 1,492.0 | 492.0 | 3.03× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,900.0 | 4,250.0 | 3.04× faster |
| 2D vector negation | pre-existing rows | 247.1 | 81.4 | 3.04× faster |
| 2D vector subtraction | existing row, tuple as right operand | 414.2 | 136.4 | 3.04× faster |
| Array method: astype | 1,024 elements | 629.5 | 206.9 | 3.04× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,500.0 | 4,100.0 | 3.05× faster |
| squared distance | 1,024 elements | 1,337.7 | 438.2 | 3.05× faster |
| 2D vector addition | pre-existing rows | 259.9 | 85.1 | 3.05× faster |
| array equal | 3 elements | 897.0 | 293.0 | 3.06× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,600.0 | 4,100.0 | 3.07× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| Output reuse: not equal | 8 × 3, float64 | 400.0 | 130.0 | 3.08× faster |
| Output reuse: less equal | 8 × 3, float64 | 400.0 | 130.0 | 3.08× faster |
| Output reuse: greater | 8 × 3, float64 | 400.0 | 130.0 | 3.08× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 413.0 | 134.0 | 3.08× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,100.0 | 1,330.0 | 3.08× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,200.0 | 3.08× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,800.0 | 2,200.0 | 3.09× faster |
| Arguments: reshape copy | 8 × 3, float64 | 680.0 | 220.0 | 3.09× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,000.0 | 3.10× faster |
| Output reuse: clip | 8 × 3, float64 | 1,210.0 | 390.0 | 3.10× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,260.0 | 725.0 | 3.12× faster |
| Output reuse: std | 512 × 3, float64 | 13,875.0 | 4,450.0 | 3.12× faster |
| random.rand | 1,024 elements | 3,790.0 | 1,213.0 | 3.12× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,250.0 | 720.0 | 3.12× faster |
| trace | 32 × 32 | 706.5 | 226.0 | 3.13× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,900.0 | 2,200.0 | 3.14× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 700.0 | 3.14× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 414.6 | 131.8 | 3.15× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,510.0 | 480.0 | 3.15× faster |
| diagonal | 32 × 32 | 484.5 | 154.0 | 3.15× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,360.0 | 750.0 | 3.15× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,070.0 | 340.0 | 3.15× faster |
| Output reuse: equal | 8 × 3, float64 | 410.0 | 130.0 | 3.15× faster |
| Output reuse: less | 8 × 3, float64 | 410.0 | 130.0 | 3.15× faster |
| Output reuse: greater equal | 8 × 3, float64 | 410.0 | 130.0 | 3.15× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,000.0 | 1,900.0 | 3.16× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,000.0 | 1,900.0 | 3.16× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,950.0 | 2,200.0 | 3.16× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,820.0 | 575.0 | 3.17× faster |
| 3D vector subtraction | pre-existing rows | 260.6 | 82.3 | 3.17× faster |
| diag | 3 elements | 744.5 | 235.0 | 3.17× faster |
| diagonal | 1 × 3 | 485.0 | 153.0 | 3.17× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,840.0 | 580.0 | 3.17× faster |
| sort | 3 elements, non-monotonic | 585.5 | 184.5 | 3.17× faster |
| isneginf | 1,024 elements | 1,307.5 | 412.0 | 3.17× faster |
| 3D vector addition | existing row, tuple as right operand | 439.2 | 138.3 | 3.18× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,700.0 | 850.0 | 3.18× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 795.0 | 250.0 | 3.18× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,000.0 | 2,200.0 | 3.18× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,650.0 | 1,460.0 | 3.18× faster |
| Output reuse: round | 512 × 3, float64 | 860.0 | 270.0 | 3.19× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 407.5 | 127.7 | 3.19× faster |
| 3D vector component-wise multiplication | pre-existing rows | 260.1 | 81.5 | 3.19× faster |
| 2D vector subtraction | existing row, tuple as left operand | 421.7 | 131.9 | 3.20× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 250.0 | 3.20× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 250.0 | 3.20× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 800.0 | 250.0 | 3.20× faster |
| Output reuse: positive | 512 × 3, float64 | 800.0 | 250.0 | 3.20× faster |
| 2D vector addition | existing row, tuple as left operand | 420.3 | 131.3 | 3.20× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,100.0 | 1,900.0 | 3.21× faster |
| eye | 32 × 32 | 1,021.0 | 317.5 | 3.22× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,220.0 | 690.0 | 3.22× faster |
| Arguments: fromiter count | 512 Python integers | 7,015.0 | 2,180.0 | 3.22× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,100.0 | 2,200.0 | 3.23× faster |
| 2D vector subtraction | pre-existing rows | 260.9 | 80.8 | 3.23× faster |
| Output reuse: logical not | 512 × 3, float64 | 840.0 | 260.0 | 3.23× faster |
| 3D vector subtraction | existing row, tuple as right operand | 445.6 | 137.6 | 3.24× faster |
| trace | 1 × 3 | 695.0 | 214.5 | 3.24× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,000.0 | 1,850.0 | 3.24× faster |
| vstack | 1,024 elements | 1,921.5 | 591.5 | 3.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 650.0 | 200.0 | 3.25× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,300.0 | 400.0 | 3.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 650.0 | 200.0 | 3.25× faster |
| 2D vector component-wise multiplication | pre-existing rows | 259.5 | 79.8 | 3.25× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,315.0 | 710.0 | 3.26× faster |
| Arguments: std correction | 512 × 3, float64 | 14,050.0 | 4,300.0 | 3.27× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 413.4 | 126.5 | 3.27× faster |
| determinant | 32 × 32 | 6,382.9 | 1,951.9 | 3.27× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 446.9 | 136.6 | 3.27× faster |
| Arguments: std ddof | 512 × 3, float64 | 14,115.0 | 4,310.0 | 3.27× faster |
| Arguments: std dtype | 512 × 3, float64 | 14,050.0 | 4,290.0 | 3.28× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,390.0 | 1,340.0 | 3.28× faster |
| Arguments: take clip | 8 × 3, float64 | 690.0 | 210.0 | 3.29× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 20,400.0 | 6,200.0 | 3.29× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,800.0 | 850.0 | 3.29× faster |
| Arguments: unique equal nan | 512 elements | 7,680.0 | 2,330.0 | 3.30× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,550.0 | 470.0 | 3.30× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,000.0 | 3.30× faster |
| Arguments: index tuple | 8 × 3, float64 | 925.0 | 280.0 | 3.30× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 439.1 | 132.9 | 3.30× faster |
| eye | 2 × 2 | 712.5 | 215.5 | 3.31× faster |
| random.rand | 3 elements | 400.5 | 121.0 | 3.31× faster |
| 3D vector subtraction | existing row, tuple as left operand | 446.0 | 134.6 | 3.31× faster |
| linalg.det | 32 × 32 | 6,477.4 | 1,951.1 | 3.32× faster |
| repeat | 1,024 elements | 1,692.5 | 508.5 | 3.33× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,000.0 | 300.0 | 3.33× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,000.0 | 1,200.0 | 3.33× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,000.0 | 900.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 900.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,000.0 | 6,000.0 | 3.33× faster |
| in-place bitwise and | 3 elements | 500.0 | 150.0 | 3.33× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,045.0 | 2,110.0 | 3.34× faster |
| Arguments: index tuple | 512 × 3, float64 | 935.0 | 280.0 | 3.34× faster |
| Array method: any | 3 elements | 776.5 | 232.5 | 3.34× faster |
| count nonzero | 1,024 elements | 579.5 | 173.5 | 3.34× faster |
| matmul | 3 elements | 472.0 | 141.3 | 3.34× faster |
| column stack | 3 elements | 1,284.5 | 384.5 | 3.34× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,700.0 | 3,800.0 | 3.34× faster |
| operator.matmul | 1,024 elements | 928.0 | 277.5 | 3.34× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,750.0 | 3,800.0 | 3.36× faster |
| rollaxis | 1 × 3 | 505.5 | 150.5 | 3.36× faster |
| 3D vector addition | existing row, tuple as left operand | 443.9 | 132.1 | 3.36× faster |
| Arguments: searchsorted right | 8 elements | 640.0 | 190.0 | 3.37× faster |
| cumprod | 1,024 elements | 4,270.7 | 1,266.5 | 3.37× faster |
| random.uniform | 1,024 elements | 4,570.5 | 1,354.0 | 3.38× faster |
| dot | 1,024 elements | 813.5 | 240.2 | 3.39× faster |
| inner | 1,024 elements | 942.0 | 278.0 | 3.39× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,400.0 | 1,000.0 | 3.40× faster |
| in-place mod | 1,024 elements | 1,700.0 | 500.0 | 3.40× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 439.5 | 128.4 | 3.42× faster |
| vecdot | 3 elements | 438.5 | 128.0 | 3.43× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 700.0 | 3.43× faster |
| positive | 1,024 elements | 630.3 | 183.6 | 3.43× faster |
| rollaxis | 16 × 64 | 516.5 | 150.0 | 3.44× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,240.0 | 360.0 | 3.44× faster |
| diff | 1,024 elements | 1,529.5 | 444.0 | 3.44× faster |
| Output reuse: hypot | 8 × 3, float64 | 450.0 | 130.0 | 3.46× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 450.0 | 130.0 | 3.46× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 450.0 | 130.0 | 3.46× faster |
| Output reuse: left shift | 8 × 3, int64 | 450.0 | 130.0 | 3.46× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 445.6 | 128.4 | 3.47× faster |
| vstack | 3 elements | 1,350.5 | 389.0 | 3.47× faster |
| integer divide | 3 elements, int64 | 552.9 | 159.1 | 3.48× faster |
| diff | 3 elements | 1,268.0 | 364.5 | 3.48× faster |
| integer true divide | 3 elements, int64 | 552.8 | 158.8 | 3.48× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,850.0 | 530.0 | 3.49× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,950.0 | 1,700.0 | 3.50× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 200.0 | 3.50× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 200.0 | 3.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 200.0 | 3.50× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,260.0 | 360.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 3,850.0 | 1,100.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 700.0 | 200.0 | 3.50× faster |
| in-place bitwise and | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| in-place bitwise or | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| in-place right shift | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,620.0 | 1,320.0 | 3.50× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,680.0 | 480.0 | 3.50× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,240.0 | 1,210.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 850.0 | 3.53× faster |
| sin | 1,024 elements | 4,102.4 | 1,161.7 | 3.53× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,200.0 | 2,600.0 | 3.54× faster |
| Arguments: astype dtype | 512 × 3, float64 | 885.0 | 250.0 | 3.54× faster |
| Output reuse: mean | 512 × 3, float64 | 5,390.0 | 1,520.0 | 3.55× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,550.0 | 1,000.0 | 3.55× faster |
| Arguments: take wrap | 8 × 3, float64 | 710.0 | 200.0 | 3.55× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,300.0 | 2,600.0 | 3.58× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,720.0 | 480.0 | 3.58× faster |
| Output reuse: prod | 512 × 3, float64 | 3,840.0 | 1,070.0 | 3.59× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 3,950.0 | 1,100.0 | 3.59× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,700.0 | 750.0 | 3.60× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 443.2 | 123.0 | 3.60× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,460.0 | 960.0 | 3.60× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,980.0 | 1,100.0 | 3.62× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,800.0 | 1,600.0 | 3.62× faster |
| fromiter | 1,024 elements | 14,879.0 | 4,102.0 | 3.63× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,000.0 | 1,100.0 | 3.64× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,000.0 | 1,100.0 | 3.64× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 850.0 | 3.65× faster |
| all | 1,024 elements | 1,562.1 | 427.9 | 3.65× faster |
| take | 3 elements | 619.0 | 169.0 | 3.66× faster |
| meshgrid | two 32-element vectors | 6,970.5 | 1,901.5 | 3.67× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 600.0 | 3.67× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 600.0 | 3.67× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,100.0 | 300.0 | 3.67× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,100.0 | 300.0 | 3.67× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,100.0 | 300.0 | 3.67× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 600.0 | 3.67× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,760.0 | 480.0 | 3.67× faster |
| arcsinh | 1,024 elements | 6,711.0 | 1,827.5 | 3.67× faster |
| moveaxis | 16 × 64 | 1,726.5 | 470.0 | 3.67× faster |
| moveaxis | 1 × 3 | 1,700.5 | 462.0 | 3.68× faster |
| stack | 1,024 elements | 1,838.2 | 497.8 | 3.69× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,643.0 | 5,314.8 | 3.70× faster |
| Array protocol: iter | 1,024 int64 elements | 19,350.0 | 5,227.6 | 3.70× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 9,810.0 | 2,650.0 | 3.70× faster |
| squared length | 1,024 elements | 853.0 | 230.2 | 3.71× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,400.0 | 2,800.0 | 3.71× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| cross | 1,024 × 3 | 16,737.0 | 4,505.2 | 3.72× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,344.1 | 360.1 | 3.73× faster |
| integer operator.matmul | 3 elements, int64 | 463.4 | 123.7 | 3.75× faster |
| broadcast arrays | 1,024 elements | 822.5 | 219.5 | 3.75× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 450.0 | 120.0 | 3.75× faster |
| Output reuse: right shift | 8 × 3, int64 | 450.0 | 120.0 | 3.75× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,700.0 | 2,850.0 | 3.75× faster |
| distance | 1,024 elements | 1,787.8 | 475.0 | 3.76× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,900.0 | 1,300.0 | 3.77× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,900.0 | 1,300.0 | 3.77× faster |
| broadcast arrays | 3 elements | 824.5 | 218.5 | 3.77× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,400.0 | 900.0 | 3.78× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,525.0 | 1,460.0 | 3.78× faster |
| Output reuse: stack | 8 × 3, float64 | 1,600.0 | 420.0 | 3.81× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,050.0 | 800.0 | 3.81× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,380.0 | 1,670.0 | 3.82× faster |
| Output reuse: argmin | 8 × 3, float64 | 650.0 | 170.0 | 3.82× faster |
| ravel multi index | 3 elements | 653.0 | 170.5 | 3.83× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,300.0 | 600.0 | 3.83× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,300.0 | 600.0 | 3.83× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 276.0 | 72.0 | 3.83× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,310.0 | 340.0 | 3.85× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,700.0 | 700.0 | 3.86× faster |
| interp.unordered | 1,024 elements | 41,384.0 | 10,711.5 | 3.86× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 850.0 | 220.0 | 3.86× faster |
| Arguments: take clip | 512 × 3, float64 | 3,710.0 | 960.0 | 3.86× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,685.0 | 1,210.0 | 3.87× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 799.9 | 3.88× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 2,500.0 | 3.88× faster |
| Output reuse: argmax | 8 × 3, float64 | 660.0 | 170.0 | 3.88× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,500.0 | 900.0 | 3.89× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,500.0 | 900.0 | 3.89× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 900.0 | 3.89× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 900.0 | 3.89× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,900.0 | 1,000.0 | 3.90× faster |
| Arguments: full like shape | 8 × 3, float64 | 800.0 | 205.0 | 3.90× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,640.0 | 420.0 | 3.90× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,290.0 | 330.0 | 3.91× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 860.0 | 220.0 | 3.91× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,880.0 | 480.0 | 3.92× faster |
| degrees | 1,024 elements | 1,195.5 | 305.0 | 3.92× faster |
| identity | 32 × 32 | 1,348.5 | 343.5 | 3.93× faster |
| argmax | 1,024 elements | 1,195.0 | 303.5 | 3.94× faster |
| rad2deg | 1,024 elements | 1,204.2 | 305.6 | 3.94× faster |
| Array protocol: repr | 1,024 int64 elements | 15,732.0 | 3,985.3 | 3.95× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,660.0 | 420.0 | 3.95× faster |
| Array protocol: iter | 3 int64 elements | 408.3 | 103.3 | 3.95× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 9,900.0 | 2,500.0 | 3.96× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,110.0 | 280.0 | 3.96× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,110.0 | 280.0 | 3.96× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,550.0 | 390.0 | 3.97× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,600.0 | 900.0 | 4.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,600.0 | 900.0 | 4.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 600.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 350.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 350.0 | 4.00× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 900.0 | 4.00× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 900.0 | 4.00× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 200.0 | 4.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 200.0 | 4.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 800.0 | 200.0 | 4.00× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,200.0 | 1,050.0 | 4.00× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 800.0 | 200.0 | 4.00× faster |
| interp.unordered | 3 elements | 640.0 | 159.5 | 4.01× faster |
| integer operator.true divide | 3 elements, int64 | 570.5 | 141.5 | 4.03× faster |
| unique: return index | 512 elements | 13,145.0 | 3,260.0 | 4.03× faster |
| full like | 3 elements | 625.5 | 155.0 | 4.04× faster |
| ix  | 1,024 elements | 1,455.2 | 360.3 | 4.04× faster |
| flatnonzero | 3 elements | 770.0 | 190.5 | 4.04× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 810.0 | 200.0 | 4.05× faster |
| isposinf | 1,024 elements | 1,669.5 | 412.0 | 4.05× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 570.0 | 140.0 | 4.07× faster |
| where | 3 elements | 493.6 | 121.0 | 4.08× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,345.0 | 1,310.0 | 4.08× faster |
| Arguments: ones like shape | 8 × 3, float64 | 820.0 | 200.0 | 4.10× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 899.9 | 4.11× faster |
| sin out | 512 elements | 2,730.0 | 660.0 | 4.14× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,435.0 | 1,310.0 | 4.15× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 600.0 | 4.17× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,500.0 | 600.0 | 4.17× faster |
| broadcast shapes | 3 elements | 818.5 | 195.5 | 4.19× faster |
| full | 3 elements | 478.0 | 114.0 | 4.19× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,100.0 | 500.0 | 4.20× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 500.0 | 4.20× faster |
| vecdot | 1,024 elements | 884.5 | 210.0 | 4.21× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,950.0 | 700.0 | 4.21× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 13,700.0 | 3,250.0 | 4.22× faster |
| broadcast shapes | 1,024 elements | 824.5 | 195.0 | 4.23× faster |
| ix  | 3 elements | 1,466.7 | 346.6 | 4.23× faster |
| searchsorted | 3 elements | 593.0 | 140.0 | 4.24× faster |
| cumsum | 1,024 elements | 4,261.5 | 1,004.0 | 4.24× faster |
| hypot | 1,024 elements | 3,029.3 | 713.1 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 400.0 | 4.25× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,700.0 | 400.0 | 4.25× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,700.0 | 400.0 | 4.25× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 850.0 | 200.0 | 4.25× faster |
| ptp | 1,024 elements | 1,570.5 | 369.0 | 4.26× faster |
| around | 1,024 elements | 887.5 | 208.0 | 4.27× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,110.0 | 260.0 | 4.27× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 350.0 | 4.29× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,800.0 | 420.0 | 4.29× faster |
| Array protocol: contains | 1,024 int64 elements | 1,117.9 | 260.2 | 4.30× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,110.0 | 490.0 | 4.31× faster |
| identity | 2 × 2 | 1,045.0 | 242.5 | 4.31× faster |
| expand dims | 1,024 elements | 1,036.0 | 240.0 | 4.32× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,300.0 | 300.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,300.0 | 300.0 | 4.33× faster |
| Array method: mean | 1,024 elements | 1,557.0 | 358.0 | 4.35× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,050.0 | 700.0 | 4.36× faster |
| expand dims | 3 elements | 1,047.0 | 240.0 | 4.36× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,750.0 | 400.0 | 4.38× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| log10 | 1,024 elements | 4,710.0 | 1,075.5 | 4.38× faster |
| Array method: sum | 3 elements | 377.8 | 86.2 | 4.38× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,300.0 | 750.0 | 4.40× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,200.0 | 500.0 | 4.40× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 500.0 | 4.40× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,630.0 | 370.0 | 4.41× faster |
| interp | 3 elements | 664.0 | 150.5 | 4.41× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,650.0 | 600.0 | 4.42× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,210.0 | 500.0 | 4.42× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| stack | 3 elements | 1,355.6 | 305.4 | 4.44× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 800.0 | 180.0 | 4.44× faster |
| operator.matmul | 3 elements | 487.5 | 109.5 | 4.45× faster |
| Output reuse: log10 | 512 × 3, float64 | 6,830.0 | 1,530.0 | 4.46× faster |
| 2D vector cross product | pre-existing rows | 314.4 | 70.2 | 4.48× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,750.0 | 390.0 | 4.49× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,110.0 | 470.0 | 4.49× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 400.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 400.0 | 4.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 400.0 | 4.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 13,500.0 | 3,000.0 | 4.50× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,800.0 | 400.0 | 4.50× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,700.0 | 600.0 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 900.0 | 200.0 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 900.0 | 200.0 | 4.50× faster |
| round | 1,024 elements | 816.4 | 181.2 | 4.51× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 31,135.0 | 6,900.0 | 4.51× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,765.0 | 390.0 | 4.53× faster |
| repeat | 3 elements | 585.5 | 129.0 | 4.54× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,600.0 | 350.0 | 4.57× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 600.0 | 4.58× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,300.0 | 500.0 | 4.60× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,000.0 | 650.0 | 4.62× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 800.0 | 4.62× faster |
| nansum | 1,024 elements, finite/NaN | 4,411.0 | 945.5 | 4.67× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,540.0 | 330.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 27,775.0 | 5,945.0 | 4.67× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,355.0 | 290.0 | 4.67× faster |
| inner | 3 elements | 512.5 | 109.0 | 4.70× faster |
| hstack | 1,024 elements | 1,472.3 | 310.7 | 4.74× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,560.0 | 540.0 | 4.74× faster |
| Array method: all | 3 elements | 644.6 | 135.7 | 4.75× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,580.0 | 540.0 | 4.78× faster |
| ravel multi index | 1,024 elements | 3,681.5 | 770.5 | 4.78× faster |
| std | 1,024 elements | 5,918.0 | 1,238.0 | 4.78× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,200.0 | 460.0 | 4.78× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 500.0 | 4.80× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,930.0 | 2,060.0 | 4.82× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,640.0 | 340.0 | 4.82× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,450.0 | 300.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,450.0 | 300.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,450.0 | 300.0 | 4.83× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,200.0 | 455.0 | 4.84× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,525.0 | 5,875.0 | 4.86× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,920.0 | 2,030.0 | 4.89× faster |
| fabs | 1,024 elements | 1,540.5 | 315.0 | 4.89× faster |
| broadcast to | 1,024 elements | 1,463.0 | 299.0 | 4.89× faster |
| argmin | 3 elements | 668.5 | 136.5 | 4.90× faster |
| broadcast to | 3 elements | 1,467.0 | 299.5 | 4.90× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,400.0 | 1,100.0 | 4.91× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,530.0 | 310.0 | 4.94× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 600.0 | 5.00× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,500.0 | 500.0 | 5.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,000.0 | 200.0 | 5.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,000.0 | 200.0 | 5.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,000.0 | 200.0 | 5.00× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,500.0 | 1,100.0 | 5.00× faster |
| in-place floor divide | 3 elements | 500.0 | 100.0 | 5.00× faster |
| in-place mod | 3 elements | 500.0 | 100.0 | 5.00× faster |
| in-place bitwise or | 3 elements | 500.0 | 100.0 | 5.00× faster |
| in-place bitwise xor | 3 elements | 500.0 | 100.0 | 5.00× faster |
| Arguments: take wrap | 512 × 3, float64 | 4,750.0 | 950.0 | 5.00× faster |
| zeros like | 1,024 elements | 849.5 | 169.4 | 5.01× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,125.0 | 5,010.0 | 5.01× faster |
| Output reuse: stack | 512 × 3, float64 | 4,470.0 | 890.0 | 5.02× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,205.0 | 5,000.0 | 5.04× faster |
| nonzero | 1,024 elements | 2,958.5 | 586.5 | 5.04× faster |
| argmax | 3 elements | 676.5 | 134.0 | 5.05× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,300.0 | 850.0 | 5.06× faster |
| sum | 1,024 elements | 1,089.9 | 214.5 | 5.08× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,440.0 | 280.0 | 5.14× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,440.0 | 280.0 | 5.14× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 13,900.0 | 2,700.0 | 5.15× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,950.0 | 2,700.0 | 5.17× faster |
| Output reuse: round | 8 × 3, float64 | 620.0 | 120.0 | 5.17× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 14,000.0 | 2,700.0 | 5.19× faster |
| meshgrid | two 3-element vectors | 6,269.0 | 1,208.5 | 5.19× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,820.0 | 4,970.0 | 5.20× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,910.0 | 560.0 | 5.20× faster |
| flatnonzero | 1,024 elements | 3,347.5 | 644.0 | 5.20× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,600.0 | 500.0 | 5.20× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 25,855.0 | 4,950.0 | 5.22× faster |
| Output reuse: amax | 8 × 3, float64 | 1,280.0 | 245.0 | 5.22× faster |
| zeros like: dtype=int | 512 elements | 890.0 | 170.0 | 5.24× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 13,900.0 | 2,650.0 | 5.25× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,200.0 | 800.0 | 5.25× faster |
| amin | 1,024 elements | 962.6 | 183.2 | 5.25× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,320.0 | 630.0 | 5.27× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,520.0 | 5,030.0 | 5.27× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,555.0 | 1,050.0 | 5.29× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,350.0 | 630.0 | 5.32× faster |
| array split | 1,024 elements | 3,853.0 | 724.5 | 5.32× faster |
| amax | 1,024 elements | 965.4 | 181.5 | 5.32× faster |
| Array method: any | 1,024 elements | 1,244.0 | 233.5 | 5.33× faster |
| argsort | 3 elements, non-monotonic | 778.0 | 146.0 | 5.33× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 600.0 | 5.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,600.0 | 300.0 | 5.33× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 26,740.0 | 5,010.0 | 5.34× faster |
| dot | 3 elements | 384.7 | 71.9 | 5.35× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 36,765.0 | 6,865.0 | 5.36× faster |
| array | 1,024 elements | 21,002.0 | 3,914.6 | 5.37× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 14,500.0 | 2,700.0 | 5.37× faster |
| split | 1,024 elements | 4,263.0 | 793.5 | 5.37× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,150.0 | 400.0 | 5.38× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 14,000.0 | 2,600.0 | 5.38× faster |
| around | 3 elements | 683.0 | 126.5 | 5.40× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 500.0 | 5.40× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,880.0 | 4,975.0 | 5.40× faster |
| 3D vector dot product | pre-existing rows | 385.8 | 71.3 | 5.41× faster |
| array split | 3 elements | 3,256.5 | 601.0 | 5.42× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 700.0 | 5.43× faster |
| 2D vector dot product | pre-existing rows | 384.6 | 70.7 | 5.44× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,085.0 | 4,970.0 | 5.45× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,000.0 | 1,100.0 | 5.45× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,500.0 | 825.0 | 5.45× faster |
| split | 3 elements | 3,683.5 | 675.0 | 5.46× faster |
| interp | 1,024 elements | 4,795.5 | 876.5 | 5.47× faster |
| zeros like: dtype=bool | 8 elements | 740.0 | 135.0 | 5.48× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 14,300.0 | 2,600.0 | 5.50× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,650.0 | 300.0 | 5.50× faster |
| zeros like: dtype=float | 512 elements | 880.0 | 160.0 | 5.50× faster |
| in-place left shift | 3 elements | 550.0 | 100.0 | 5.50× faster |
| Output reuse: amin | 8 × 3, float64 | 1,320.0 | 240.0 | 5.50× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,380.0 | 430.0 | 5.53× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,400.0 | 2,600.0 | 5.54× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,400.0 | 2,600.0 | 5.54× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,350.0 | 600.0 | 5.58× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 250.0 | 5.60× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 14,600.0 | 2,600.0 | 5.62× faster |
| Array method: mean | 3 elements | 1,321.0 | 234.5 | 5.63× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,700.0 | 2,600.0 | 5.65× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 900.0 | 5.67× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,100.0 | 900.0 | 5.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,400.0 | 600.0 | 5.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,400.0 | 600.0 | 5.67× faster |
| argwhere | 1,024 elements | 3,990.5 | 701.8 | 5.69× faster |
| zeros like: dtype=int | 8 elements | 740.0 | 130.0 | 5.69× faster |
| zeros like: dtype=float | 8 elements | 740.0 | 130.0 | 5.69× faster |
| deg2rad | 1,024 elements | 1,195.9 | 210.0 | 5.69× faster |
| radians | 1,024 elements | 1,190.9 | 209.1 | 5.70× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,905.0 | 510.0 | 5.70× faster |
| zeros like: dtype=bool | 512 elements | 800.0 | 140.0 | 5.71× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,830.0 | 320.0 | 5.72× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,200.0 | 900.0 | 5.78× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,200.0 | 900.0 | 5.78× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 15,100.0 | 2,600.0 | 5.81× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,750.0 | 300.0 | 5.83× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,250.0 | 900.0 | 5.83× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,500.0 | 600.0 | 5.83× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,570.0 | 440.0 | 5.84× faster |
| Output reuse: logical and | 8 × 3, float64 | 940.0 | 160.0 | 5.88× faster |
| bincount | 1,024 elements | 1,544.0 | 261.5 | 5.90× faster |
| Output reuse: radians | 512 × 3, float64 | 1,655.0 | 280.0 | 5.91× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,390.0 | 570.0 | 5.95× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,800.0 | 300.0 | 6.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 300.0 | 6.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 250.0 | 6.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 250.0 | 6.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 250.0 | 6.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 600.0 | 6.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 550.0 | 6.00× faster |
| ones like | 3 elements | 744.5 | 122.5 | 6.08× faster |
| argmin | 1,024 elements | 1,191.5 | 196.0 | 6.08× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,250.0 | 370.0 | 6.08× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,035.0 | 170.0 | 6.09× faster |
| Output reuse: logical xor | 8 × 3, float64 | 920.0 | 150.0 | 6.13× faster |
| searchsorted | 1,024 elements | 9,762.0 | 1,589.0 | 6.14× faster |
| round | 3 elements | 597.1 | 97.1 | 6.15× faster |
| unique: return index, return counts, return inverse | 512 elements | 21,000.0 | 3,410.0 | 6.16× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,700.0 | 600.0 | 6.17× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 499.9 | 6.20× faster |
| Output reuse: sum | 8 × 3, float64 | 1,180.0 | 190.0 | 6.21× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,600.0 | 900.0 | 6.22× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,245.0 | 360.0 | 6.24× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,000.0 | 800.0 | 6.25× faster |
| Arguments: unique options | 512 elements | 20,510.0 | 3,270.0 | 6.27× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,150.0 | 500.0 | 6.30× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,530.0 | 400.0 | 6.33× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,900.0 | 300.0 | 6.33× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,900.0 | 300.0 | 6.33× faster |
| Output reuse: prod | 8 × 3, float64 | 1,145.0 | 180.0 | 6.36× faster |
| random.randint | 1,024 elements | 8,128.5 | 1,271.0 | 6.40× faster |
| ones | 3 elements | 529.7 | 82.8 | 6.40× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 250.0 | 6.40× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,090.0 | 170.0 | 6.41× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,760.0 | 270.0 | 6.52× faster |
| Arguments: interp period | 8 elements | 5,805.0 | 890.0 | 6.52× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,440.0 | 220.0 | 6.55× faster |
| unique: return index | 8 elements | 2,690.0 | 410.0 | 6.56× faster |
| Output reuse: logical or | 8 × 3, float64 | 920.0 | 140.0 | 6.57× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 500.0 | 6.60× faster |
| Output reuse: take | 8 × 3, float64 | 1,000.0 | 150.0 | 6.67× faster |
| diagflat | 32 elements | 2,530.5 | 378.5 | 6.69× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,700.0 | 700.0 | 6.71× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,700.0 | 700.0 | 6.71× faster |
| ptp | 3 elements | 1,328.5 | 197.5 | 6.73× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 400.0 | 6.75× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| squared length | 3 elements | 417.9 | 61.9 | 6.75× faster |
| mean | 1,024 elements | 1,825.0 | 267.5 | 6.82× faster |
| isneginf | 3 elements | 827.5 | 121.0 | 6.84× faster |
| 3D vector squared length | pre-existing rows | 424.7 | 62.0 | 6.85× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 13,741.0 | 2,000.0 | 6.87× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,645.0 | 2,270.0 | 6.89× faster |
| tile | 1,024 elements | 2,160.5 | 310.5 | 6.96× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,100.0 | 300.0 | 7.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,200.0 | 600.0 | 7.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,200.0 | 600.0 | 7.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,100.0 | 300.0 | 7.00× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,500.0 | 500.0 | 7.00× faster |
| 2D vector squared length | pre-existing rows | 423.6 | 60.5 | 7.00× faster |
| prod | 3 elements | 884.5 | 125.5 | 7.05× faster |
| cumsum | 3 elements | 892.5 | 126.5 | 7.06× faster |
| Output reuse: all | 8 × 3, float64 | 1,200.0 | 170.0 | 7.06× faster |
| random.uniform | 3 elements | 1,080.5 | 152.5 | 7.09× faster |
| Output reuse: any | 8 × 3, float64 | 1,210.0 | 170.0 | 7.12× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,110.0 | 155.0 | 7.16× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,150.0 | 300.0 | 7.17× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,730.0 | 380.0 | 7.18× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,100.0 | 700.0 | 7.29× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,200.0 | 300.0 | 7.33× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,150.0 | 700.0 | 7.36× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,800.0 | 1,600.0 | 7.38× faster |
| Output reuse: isneginf | 8 × 3, float64 | 850.0 | 115.0 | 7.39× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,700.0 | 500.0 | 7.40× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 200.0 | 7.50× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 200.0 | 7.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 200.0 | 7.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 200.0 | 7.50× faster |
| outer | 3 elements | 1,276.5 | 169.5 | 7.53× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,205.0 | 160.0 | 7.53× faster |
| zeros like | 3 elements | 682.6 | 90.6 | 7.53× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,150.0 | 1,600.0 | 7.59× faster |
| interp.periodic | 3 elements | 5,620.0 | 739.0 | 7.60× faster |
| Arguments: index memoryview | 8 × 3, float64 | 990.0 | 130.0 | 7.62× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,300.0 | 300.0 | 7.67× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,840.0 | 1,660.0 | 7.73× faster |
| diagflat | 3 elements | 2,197.0 | 284.0 | 7.74× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,555.0 | 330.0 | 7.74× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,390.0 | 1,600.0 | 7.74× faster |
| any | 3 elements | 1,147.0 | 147.5 | 7.78× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,520.0 | 1,610.0 | 7.78× faster |
| hstack | 3 elements | 962.0 | 123.6 | 7.78× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,590.0 | 330.0 | 7.85× faster |
| linspace: dtype=int64 | 8 samples | 3,220.0 | 410.0 | 7.85× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,025.0 | 130.0 | 7.88× faster |
| linspace: dtype=float64 | 8 samples | 2,760.0 | 350.0 | 7.89× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,940.0 | 370.0 | 7.95× faster |
| clip | 3 elements | 1,177.6 | 148.2 | 7.95× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,280.0 | 160.0 | 8.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,500.0 | 300.0 | 8.33× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,500.0 | 300.0 | 8.33× faster |
| indices | 2 × 2 | 1,501.5 | 178.0 | 8.44× faster |
| cumprod | 3 elements | 819.7 | 97.1 | 8.44× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,550.0 | 300.0 | 8.50× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,200.0 | 140.0 | 8.57× faster |
| amin | 3 elements | 844.3 | 98.3 | 8.59× faster |
| amax | 3 elements | 848.2 | 98.7 | 8.59× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,110.0 | 245.0 | 8.61× faster |
| Output reuse: take | 512 × 3, float64 | 3,445.0 | 400.0 | 8.61× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,740.0 | 200.0 | 8.70× faster |
| isposinf | 3 elements | 1,068.0 | 120.5 | 8.86× faster |
| 3D vector squared distance | pre-existing rows | 668.0 | 75.3 | 8.87× faster |
| squared distance | 3 elements | 668.4 | 75.1 | 8.90× faster |
| linspace: dtype=bool | 8 samples | 2,940.0 | 330.0 | 8.91× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,600.0 | 400.0 | 9.00× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,180.0 | 240.0 | 9.08× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,730.0 | 190.0 | 9.11× faster |
| linspace: endpoint=False | 8 samples | 2,370.0 | 260.0 | 9.12× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,400.0 | 700.0 | 9.14× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,210.0 | 1,440.0 | 9.17× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 400.0 | 9.25× faster |
| linspace | 1,024 elements | 3,149.1 | 339.3 | 9.28× faster |
| roll | 1,024 elements | 3,893.5 | 419.5 | 9.28× faster |
| 2D vector squared distance | pre-existing rows | 664.7 | 71.6 | 9.28× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,500.0 | 700.0 | 9.29× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,500.0 | 700.0 | 9.29× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,500.0 | 700.0 | 9.29× faster |
| Output reuse: any | 512 × 3, float64 | 4,320.0 | 460.0 | 9.39× faster |
| sum | 3 elements | 879.9 | 93.3 | 9.43× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,180.0 | 230.0 | 9.48× faster |
| linspace: retstep=True | 8 samples | 2,570.0 | 270.0 | 9.52× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,050.0 | 110.0 | 9.55× faster |
| distance | 3 elements | 1,066.5 | 111.4 | 9.57× faster |
| 3D vector distance | pre-existing rows | 1,091.3 | 111.9 | 9.75× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 700.0 | 9.86× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,900.0 | 699.9 | 9.86× faster |
| 2D vector distance | pre-existing rows | 1,080.0 | 109.1 | 9.90× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 250.0 | 10.00× faster |
| Output reuse: all | 512 × 3, float64 | 4,605.0 | 460.0 | 10.01× faster |
| linalg.norm | 3 elements | 782.5 | 77.2 | 10.14× faster |
| 3D vector length (norm) | pre-existing rows | 783.5 | 77.2 | 10.15× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,740.0 | 170.0 | 10.24× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,400.0 | 330.0 | 10.30× faster |
| nansum | 3 elements, finite/NaN | 2,212.5 | 214.5 | 10.31× faster |
| 2D vector length (norm) | pre-existing rows | 781.4 | 75.4 | 10.36× faster |
| determinant | 3 × 3 | 1,393.3 | 134.2 | 10.38× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,800.0 | 650.0 | 10.46× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 13,355.0 | 1,260.0 | 10.60× faster |
| random.randint | 3 elements | 2,381.5 | 221.5 | 10.75× faster |
| any | 1,024 elements | 1,613.0 | 150.0 | 10.75× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,885.0 | 175.0 | 10.77× faster |
| linalg.det | 3 × 3 | 1,446.4 | 134.2 | 10.78× faster |
| mean | 3 elements | 1,590.5 | 147.0 | 10.82× faster |
| all | 3 elements | 1,065.0 | 97.4 | 10.93× faster |
| Output reuse: mean | 8 × 3, float64 | 2,220.0 | 190.0 | 11.68× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,890.0 | 675.0 | 11.69× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,050.0 | 600.0 | 11.75× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,530.0 | 130.0 | 11.77× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,300.0 | 450.0 | 11.78× faster |
| unique: return counts | 8 elements | 4,780.0 | 380.0 | 12.58× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,890.0 | 150.0 | 12.60× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 26,700.0 | 2,090.0 | 12.78× faster |
| mean method: out | 512 × 4 × 3, float64 | 26,650.0 | 2,085.0 | 12.78× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,400.0 | 500.0 | 12.80× faster |
| tile | 3 elements | 1,671.0 | 130.0 | 12.85× faster |
| Output reuse: var | 8 × 3, float64 | 5,275.0 | 410.0 | 12.87× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,500.0 | 500.0 | 13.00× faster |
| linspace: array endpoints, axis=1 | 512 samples | 11,770.0 | 900.0 | 13.08× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,550.0 | 500.0 | 13.10× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,015.0 | 2,055.0 | 13.15× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,600.0 | 500.0 | 13.20× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,600.0 | 500.0 | 13.20× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,030.0 | 2,040.0 | 13.25× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,650.0 | 200.0 | 13.25× faster |
| nanmax | 3 elements, finite/NaN | 1,617.0 | 122.0 | 13.25× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 200.0 | 13.50× faster |
| normalize | 3 elements | 1,192.9 | 87.7 | 13.60× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,500.0 | 400.0 | 13.75× faster |
| nanmin | 3 elements, finite/NaN | 1,662.0 | 120.5 | 13.79× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,900.0 | 500.0 | 13.80× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 500.0 | 13.80× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,320.0 | 600.0 | 13.87× faster |
| Output reuse: std | 8 × 3, float64 | 5,565.0 | 400.0 | 13.91× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,000.0 | 500.0 | 14.00× faster |
| argwhere | 3 elements | 1,340.1 | 95.3 | 14.06× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,350.0 | 450.0 | 14.11× faster |
| 3D vector normalization | pre-existing rows | 1,236.7 | 87.2 | 14.18× faster |
| 2D vector normalization | pre-existing rows | 1,232.2 | 85.4 | 14.43× faster |
| Array protocol: contains | 3 int64 elements | 871.8 | 59.3 | 14.70× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,900.0 | 400.0 | 14.75× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,950.0 | 400.0 | 14.88× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,000.0 | 400.0 | 15.00× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,000.0 | 400.0 | 15.00× faster |
| roll | 3 elements | 3,580.0 | 238.5 | 15.01× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,260.0 | 480.0 | 15.12× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,615.0 | 1,950.0 | 15.19× faster |
| linspace | 3 elements | 2,420.6 | 157.9 | 15.33× faster |
| random.seed | seed value | 1,429.0 | 93.0 | 15.37× faster |
| sum method: out | 512 × 4 × 3, float64 | 24,870.0 | 1,580.0 | 15.74× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,265.0 | 1,910.0 | 15.85× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,055.0 | 1,570.0 | 15.96× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,275.0 | 450.0 | 16.17× faster |
| Arguments: unique equal nan | 8 elements | 4,705.0 | 290.0 | 16.22× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,520.0 | 155.0 | 16.26× faster |
| Arguments: unique options | 8 elements | 8,250.0 | 500.0 | 16.50× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,490.0 | 330.0 | 16.64× faster |
| sum function: out | 512 × 4 × 3, float64 | 25,500.0 | 1,530.0 | 16.67× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 25,685.0 | 1,530.0 | 16.79× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,900.0 | 350.0 | 16.86× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,215.0 | 1,950.0 | 17.03× faster |
| Arguments: var correction | 8 × 3, float64 | 5,310.0 | 310.0 | 17.13× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,305.0 | 290.0 | 18.29× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,695.0 | 290.0 | 19.64× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,600.0 | 280.0 | 20.00× faster |
| Arguments: std correction | 8 × 3, float64 | 5,600.0 | 280.0 | 20.00× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 38,335.0 | 1,910.0 | 20.07× faster |
| Output reuse: ptp | 512 × 3, float64 | 18,070.0 | 820.0 | 22.04× faster |
| std | 3 elements | 4,916.0 | 202.5 | 24.28× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 17,355.0 | 640.0 | 27.12× faster |
| unique | 3 elements | 5,000.0 | 181.1 | 27.61× faster |
| unique | 1,024 elements | 12,304.5 | 422.6 | 29.12× faster |
| isclose | 3 elements | 8,080.0 | 248.0 | 32.58× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 185,680.0 | 5,250.0 | 35.37× faster |
| unique: axis=0, return counts | 512 × 2 | 135,605.0 | 3,790.0 | 35.78× faster |
| unique: axis=0, return index | 8 × 2 | 13,940.0 | 380.0 | 36.68× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 19,605.0 | 520.0 | 37.70× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 153,020.0 | 3,775.0 | 40.54× faster |
| unique: axis=0, return counts | 8 × 2 | 15,900.0 | 380.0 | 41.84× faster |
| unique: axis=0, return index | 512 × 2 | 145,270.0 | 3,450.0 | 42.11× faster |
| allclose | 3 elements | 9,108.5 | 168.0 | 54.22× faster |
| 3D vector cross product | pre-existing rows | 9,739.0 | 92.3 | 105.51× faster |
| cross | 3 elements | 9,890.0 | 92.7 | 106.69× faster |
| Array protocol: repr | 3 int64 elements | 11,356.5 | 82.2 | 138.16× faster |
| coplanar | 4 points | 12,179.0 | 63.5 | 191.80× faster |
| coplanar | 1,024 points | 737,081.0 | 986.0 | 747.55× faster |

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

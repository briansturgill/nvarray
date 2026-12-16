# nvarray full benchmark (arm64, windows)

**2026-12-16 05:34 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1988/1997**
Median nvarray vs NumPy: **2.91× faster** · Average nvarray vs NumPy: **4.61× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| ascontiguousarray **NumPy wins** | 3 elements | 77.0 | 82.5 | 1.07× slower |
| asarray **NumPy wins** | 3 elements | 77.0 | 82.0 | 1.06× slower |
| asarray **NumPy wins** | 1,024 elements | 77.0 | 82.0 | 1.06× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 77.0 | 79.5 | 1.03× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 51.5 | 52.0 | 1.01× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 51.4 | 51.5 | 1.00× slower |
| Arguments: array copy | 8 × 3, float64 | 100.0 | 100.0 | same speed |
| Arguments: array copy | 512 × 3, float64 | 100.0 | 100.0 | same speed |
| Arguments: asarray copy | 512 × 3, float64 | 100.0 | 100.0 | same speed |
| Array method: tobytes | 1,024 elements | 198.4 | 194.3 | 1.02× faster |
| Array method: tobytes | 3 elements | 81.3 | 77.7 | 1.05× faster |
| Array method: tolist | 3 elements | 100.3 | 93.1 | 1.08× faster |
| Arguments: asarray copy | 8 × 3, float64 | 110.0 | 100.0 | 1.10× faster |
| Array method: reshape | 1,024 elements | 137.5 | 120.7 | 1.14× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 55,479.5 | 48,619.0 | 1.14× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 50,270.0 | 43,735.5 | 1.15× faster |
| Array method: transpose | 3 elements | 174.0 | 151.0 | 1.15× faster |
| Array method: tolist | 1,024 elements | 11,620.0 | 9,963.4 | 1.17× faster |
| Array protocol: reversed | 3 int64 elements | 207.5 | 177.8 | 1.17× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,387.2 | 1,167.8 | 1.19× faster |
| Array method: transpose | 1,024 elements | 174.5 | 146.5 | 1.19× faster |
| Arguments: astype copy | 512 × 3, float64 | 120.0 | 100.0 | 1.20× faster |
| Output reuse: isinf | 512 × 3, float64 | 430.0 | 350.0 | 1.23× faster |
| Output reuse: isfinite | 512 × 3, float64 | 430.0 | 350.0 | 1.23× faster |
| Array method: tolist.rows | 3 × 3 float64 | 154.5 | 125.0 | 1.24× faster |
| Array method: reshape | 3 elements | 137.6 | 110.8 | 1.24× faster |
| Output reuse: isnan | 512 × 3, float64 | 440.0 | 350.0 | 1.26× faster |
| Array method: ravel | 3 elements | 97.2 | 75.9 | 1.28× faster |
| Array method: ravel | 1,024 elements | 97.5 | 75.7 | 1.29× faster |
| Arguments: astype copy | 8 × 3, float64 | 120.0 | 90.0 | 1.33× faster |
| float64 | scalar 1,024 | 105.0 | 78.5 | 1.34× faster |
| Output reuse: sqrt | 512 × 3, float64 | 780.0 | 580.0 | 1.34× faster |
| float64 | scalar 3 | 106.0 | 78.5 | 1.35× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 51,178.0 | 37,612.5 | 1.36× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 111.0 | 81.5 | 1.36× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,597.2 | 1,163.3 | 1.37× faster |
| isnan | 1,024 elements | 422.0 | 302.5 | 1.40× faster |
| isinf | 1,024 elements | 422.0 | 302.5 | 1.40× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,820.0 | 4,160.0 | 1.40× faster |
| Arguments: bincount weights | 512 elements | 1,050.0 | 750.0 | 1.40× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,840.0 | 4,145.0 | 1.41× faster |
| zeros | 1,024 elements | 230.0 | 163.0 | 1.41× faster |
| Output reuse: degrees | 8 × 3, float64 | 270.0 | 190.0 | 1.42× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 46,870.0 | 32,714.5 | 1.43× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,500.0 | 1.44× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,500.0 | 1.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,600.0 | 1,100.0 | 1.45× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,600.0 | 1,100.0 | 1.45× faster |
| nvarray | 1,024 elements | 230.0 | 155.5 | 1.48× faster |
| maximum | 1,024 elements | 496.3 | 332.1 | 1.49× faster |
| minimum | 1,024 elements | 497.4 | 332.3 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 300.0 | 200.0 | 1.50× faster |
| Output reuse: trunc | 512 × 3, float64 | 450.0 | 300.0 | 1.50× faster |
| nvarray | 3 elements | 119.2 | 79.4 | 1.50× faster |
| zeros | 3 elements | 119.8 | 79.6 | 1.51× faster |
| divide | 3 elements | 251.9 | 167.3 | 1.51× faster |
| integer not equal | 1,024 elements, int64 | 470.7 | 311.6 | 1.51× faster |
| iterable | 3 elements | 118.0 | 78.0 | 1.51× faster |
| true divide | 3 elements | 253.4 | 167.1 | 1.52× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,750.0 | 2,470.0 | 1.52× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,300.0 | 8,100.0 | 1.52× faster |
| fmin | 1,024 elements | 526.5 | 346.0 | 1.52× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,257.2 | 1,477.5 | 1.53× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,700.0 | 8,300.0 | 1.53× faster |
| frombuffer.writable | 3 elements | 158.5 | 103.5 | 1.53× faster |
| remainder | 3 elements | 281.8 | 184.0 | 1.53× faster |
| empty | 3 elements | 120.3 | 78.2 | 1.54× faster |
| fmax | 1,024 elements | 535.0 | 347.5 | 1.54× faster |
| iterable | 1,024 elements | 119.5 | 77.5 | 1.54× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,190.0 | 1,420.0 | 1.54× faster |
| frombuffer.writable | 1,024 elements | 160.0 | 103.5 | 1.55× faster |
| interp.periodic | 1,024 elements | 25,370.0 | 16,407.5 | 1.55× faster |
| fmin.different | 1,024 elements | 498.0 | 321.0 | 1.55× faster |
| mod | 3 elements | 283.8 | 182.6 | 1.55× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,350.0 | 1,500.0 | 1.57× faster |
| Output reuse: divmod | 8 × 3, float64 | 910.0 | 580.0 | 1.57× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,200.0 | 1,400.0 | 1.57× faster |
| integer less | 1,024 elements, int64 | 436.6 | 277.0 | 1.58× faster |
| pow | 1,024 elements | 6,828.6 | 4,307.1 | 1.59× faster |
| power | 1,024 elements | 6,832.3 | 4,308.7 | 1.59× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,000.0 | 630.0 | 1.59× faster |
| sqrt | 1,024 elements | 621.3 | 391.3 | 1.59× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,700.0 | 1,700.0 | 1.59× faster |
| Arguments: empty like shape | 8 × 3, float64 | 270.0 | 170.0 | 1.59× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,789.0 | 2,380.6 | 1.59× faster |
| integer equal | 1,024 elements, int64 | 443.3 | 277.1 | 1.60× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,800.0 | 8,000.0 | 1.60× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| integer greater | 1,024 elements, int64 | 441.7 | 275.9 | 1.60× faster |
| trunc | 3 elements | 256.5 | 160.0 | 1.60× faster |
| integer less equal | 1,024 elements, int64 | 444.0 | 275.8 | 1.61× faster |
| round.decimals | 1,024 elements | 2,108.5 | 1,309.0 | 1.61× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,900.0 | 1,800.0 | 1.61× faster |
| square | 3 elements | 257.0 | 159.5 | 1.61× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,300.0 | 1.62× faster |
| integer operator.not equal | 1,024 elements, int64 | 480.8 | 297.6 | 1.62× faster |
| absolute | 1,024 elements | 419.2 | 258.6 | 1.62× faster |
| integer greater equal | 1,024 elements, int64 | 447.3 | 275.7 | 1.62× faster |
| abs | 1,024 elements | 419.9 | 258.8 | 1.62× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 13,000.0 | 8,000.0 | 1.62× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,300.0 | 800.0 | 1.62× faster |
| Output reuse: square | 8 × 3, float64 | 260.0 | 160.0 | 1.62× faster |
| around.decimals | 1,024 elements | 2,139.0 | 1,315.0 | 1.63× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,200.0 | 7,500.0 | 1.63× faster |
| negative | 1,024 elements | 422.8 | 258.7 | 1.63× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,600.0 | 7,700.0 | 1.64× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,050.0 | 1,250.0 | 1.64× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,400.0 | 1.64× faster |
| sqrt out | 512 elements | 460.0 | 280.0 | 1.64× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 1,400.0 | 1.64× faster |
| ndim | 1,024 elements | 152.0 | 92.0 | 1.65× faster |
| ndim | 3 elements | 152.5 | 92.0 | 1.66× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 16,050.0 | 9,640.0 | 1.66× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| Output reuse: rint | 512 × 3, float64 | 450.0 | 270.0 | 1.67× faster |
| Output reuse: signbit | 512 × 3, float64 | 400.0 | 240.0 | 1.67× faster |
| Output reuse: square | 512 × 3, float64 | 450.0 | 270.0 | 1.67× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,250.0 | 1.68× faster |
| logical not | 1,024 elements | 668.7 | 397.3 | 1.68× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 16,115.0 | 9,570.0 | 1.68× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,300.0 | 1.69× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,300.0 | 1.69× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 16,305.0 | 9,630.0 | 1.69× faster |
| var | 1,024 elements | 5,528.0 | 3,255.0 | 1.70× faster |
| fabs | 3 elements | 251.0 | 147.5 | 1.70× faster |
| trunc | 1,024 elements | 442.5 | 259.5 | 1.71× faster |
| sin out | 8 elements | 290.0 | 170.0 | 1.71× faster |
| Output reuse: clip | 512 × 3, float64 | 2,270.0 | 1,330.0 | 1.71× faster |
| integer add | 3 elements, int64 | 256.7 | 149.9 | 1.71× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 700.0 | 1.71× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 700.0 | 1.71× faster |
| empty | 1,024 elements | 142.2 | 82.9 | 1.72× faster |
| Output reuse: maximum | 512 × 3, float64 | 910.0 | 530.0 | 1.72× faster |
| floor divide | 3 elements | 283.9 | 165.1 | 1.72× faster |
| integer operator.equal | 1,024 elements, int64 | 453.7 | 261.4 | 1.74× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,200.0 | 5,300.0 | 1.74× faster |
| Output reuse: minimum | 512 × 3, float64 | 920.0 | 530.0 | 1.74× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 12,850.0 | 7,400.0 | 1.74× faster |
| Output reuse: expm1 | 8 × 3, float64 | 330.0 | 190.0 | 1.74× faster |
| integer operator.greater equal | 1,024 elements, int64 | 453.3 | 260.0 | 1.74× faster |
| integer operator.less | 1,024 elements, int64 | 457.2 | 262.2 | 1.74× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,310.0 | 750.0 | 1.75× faster |
| integer minimum | 1,024 elements, int64 | 514.8 | 294.3 | 1.75× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| Output reuse: radians | 8 × 3, float64 | 280.0 | 160.0 | 1.75× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 12,800.0 | 7,300.0 | 1.75× faster |
| integer operator.less equal | 1,024 elements, int64 | 459.1 | 261.5 | 1.76× faster |
| Arguments: searchsorted right | 512 elements | 650.0 | 370.0 | 1.76× faster |
| ones | 1,024 elements | 722.4 | 411.2 | 1.76× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,500.0 | 5,400.0 | 1.76× faster |
| sinh | 3 elements | 261.5 | 148.5 | 1.76× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,550.0 | 880.0 | 1.76× faster |
| integer operator.greater | 1,024 elements, int64 | 460.8 | 261.6 | 1.76× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,300.0 | 7,550.0 | 1.76× faster |
| fromiter | 3 elements | 374.5 | 212.5 | 1.76× faster |
| integer maximum | 1,024 elements, int64 | 516.5 | 293.0 | 1.76× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,000.0 | 1,700.0 | 1.76× faster |
| Arguments: empty like shape | 512 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| Output reuse: exp | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| arcsinh | 3 elements | 267.5 | 151.5 | 1.77× faster |
| Output reuse: floor | 512 × 3, float64 | 460.0 | 260.0 | 1.77× faster |
| Output reuse: divide | 512 × 3, float64 | 690.0 | 390.0 | 1.77× faster |
| Output reuse: amax | 512 × 3, float64 | 9,310.0 | 5,260.0 | 1.77× faster |
| empty like | 3 elements | 208.0 | 117.5 | 1.77× faster |
| Array method: copy | 3 elements | 162.9 | 91.9 | 1.77× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,365.0 | 770.0 | 1.77× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,300.0 | 7,500.0 | 1.77× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 450.0 | 1.78× faster |
| Output reuse: log | 8 × 3, float64 | 320.0 | 180.0 | 1.78× faster |
| sqrt out | 8 elements | 250.0 | 140.0 | 1.79× faster |
| rint | 3 elements | 238.5 | 133.5 | 1.79× faster |
| Output reuse: tan | 512 × 3, float64 | 4,580.0 | 2,560.0 | 1.79× faster |
| Output reuse: arctan | 8 × 3, float64 | 340.0 | 190.0 | 1.79× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 899.9 | 500.0 | 1.80× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 450.0 | 250.0 | 1.80× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 500.0 | 1.80× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| Arguments: transpose axes | 8 × 3, float64 | 360.0 | 200.0 | 1.80× faster |
| Arguments: transpose axes | 512 × 3, float64 | 360.0 | 200.0 | 1.80× faster |
| Output reuse: trunc | 8 × 3, float64 | 270.0 | 150.0 | 1.80× faster |
| Output reuse: ceil | 512 × 3, float64 | 450.0 | 250.0 | 1.80× faster |
| integer subtract | 1,024 elements, int64 | 476.7 | 264.5 | 1.80× faster |
| Array method: flatten | 3 elements | 166.6 | 92.4 | 1.80× faster |
| integer multiply | 3 elements, int64 | 260.9 | 144.7 | 1.80× faster |
| left shift | 3 elements | 256.0 | 141.9 | 1.80× faster |
| var | 3 elements | 4,630.5 | 2,566.0 | 1.80× faster |
| array | 3 elements | 221.2 | 122.5 | 1.81× faster |
| fmin | 3 elements | 289.0 | 160.0 | 1.81× faster |
| fmax | 3 elements | 290.0 | 160.5 | 1.81× faster |
| Arguments: fromiter count | 8 Python integers | 490.0 | 270.0 | 1.81× faster |
| Array method: prod | 1,024 elements | 1,679.5 | 925.0 | 1.82× faster |
| integer subtract | 3 elements, int64 | 259.4 | 142.8 | 1.82× faster |
| Array protocol: unpickle | 3 int64 elements | 1,955.0 | 1,076.1 | 1.82× faster |
| arcsin | 3 elements | 261.0 | 143.5 | 1.82× faster |
| Output reuse: log2 | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| isfinite | 1,024 elements | 419.0 | 229.5 | 1.83× faster |
| 3D vector component-wise division | pre-existing rows | 266.5 | 145.8 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,100.0 | 600.0 | 1.83× faster |
| where(condition): 1d | 8 elements | 275.0 | 150.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| flip | 3 elements | 340.5 | 185.5 | 1.84× faster |
| add | 1,024 elements | 492.7 | 268.0 | 1.84× faster |
| Output reuse: power | 512 × 3, float64 | 10,130.0 | 5,510.0 | 1.84× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,895.0 | 8,620.0 | 1.84× faster |
| flip | 1,024 elements | 343.5 | 186.0 | 1.85× faster |
| right shift | 3 elements | 257.0 | 139.1 | 1.85× faster |
| Output reuse: sinh | 8 × 3, float64 | 370.0 | 200.0 | 1.85× faster |
| floor divide | 1,024 elements | 7,543.6 | 4,076.2 | 1.85× faster |
| integer pow | 3 elements, int64 | 256.7 | 138.6 | 1.85× faster |
| multiply | 1,024 elements | 488.5 | 263.5 | 1.85× faster |
| subtract | 1,024 elements | 487.8 | 263.1 | 1.85× faster |
| copysign | 1,024 elements | 716.0 | 386.0 | 1.85× faster |
| bitwise xor | 1,024 elements | 474.0 | 255.4 | 1.86× faster |
| square | 1,024 elements | 446.5 | 240.5 | 1.86× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,400.0 | 1.86× faster |
| Output reuse: not equal | 512 × 3, float64 | 780.0 | 420.0 | 1.86× faster |
| Output reuse: less | 512 × 3, float64 | 780.0 | 420.0 | 1.86× faster |
| arctan | 3 elements | 260.0 | 140.0 | 1.86× faster |
| size | 3 elements | 182.0 | 98.0 | 1.86× faster |
| Array method: copy | 1,024 elements | 333.8 | 178.7 | 1.87× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,800.0 | 6,850.0 | 1.87× faster |
| unique: return counts | 512 elements | 7,215.0 | 3,860.0 | 1.87× faster |
| bitwise or | 1,024 elements | 479.6 | 256.4 | 1.87× faster |
| size | 1,024 elements | 182.5 | 97.5 | 1.87× faster |
| integer power | 3 elements, int64 | 259.3 | 138.5 | 1.87× faster |
| Output reuse: amin | 512 × 3, float64 | 9,290.0 | 4,960.0 | 1.87× faster |
| 2D vector component-wise division | pre-existing rows | 266.9 | 142.4 | 1.87× faster |
| Output reuse: negative | 512 × 3, float64 | 450.0 | 240.0 | 1.88× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 320.0 | 170.0 | 1.88× faster |
| Array method: flatten | 1,024 elements | 338.3 | 179.6 | 1.88× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 340.0 | 180.0 | 1.89× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,250.0 | 7,000.0 | 1.89× faster |
| signbit | 1,024 elements | 394.0 | 208.0 | 1.89× faster |
| Output reuse: arcsin | 8 × 3, float64 | 360.0 | 190.0 | 1.89× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,100.0 | 6,900.0 | 1.90× faster |
| full | 1,024 elements | 664.5 | 350.0 | 1.90× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 570.0 | 300.0 | 1.90× faster |
| bitwise and | 1,024 elements | 485.6 | 255.4 | 1.90× faster |
| Output reuse: equal | 512 × 3, float64 | 780.0 | 410.0 | 1.90× faster |
| Output reuse: less equal | 512 × 3, float64 | 780.0 | 410.0 | 1.90× faster |
| Output reuse: greater equal | 512 × 3, float64 | 780.0 | 410.0 | 1.90× faster |
| log1p | 3 elements | 265.0 | 139.0 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| exp | 3 elements | 252.0 | 132.0 | 1.91× faster |
| Arguments: sort descending | 512 × 3, float64 | 8,345.0 | 4,370.0 | 1.91× faster |
| fmin.different | 3 elements | 256.0 | 134.0 | 1.91× faster |
| not equal | 1,024 elements | 592.5 | 310.1 | 1.91× faster |
| Output reuse: abs | 512 × 3, float64 | 460.0 | 240.0 | 1.92× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 1,350.0 | 1.93× faster |
| Output reuse: greater | 512 × 3, float64 | 790.0 | 410.0 | 1.93× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,400.0 | 2,800.0 | 1.93× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,540.0 | 795.0 | 1.94× faster |
| divmod | 1,024 elements | 7,859.8 | 4,056.5 | 1.94× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,000.0 | 6,700.0 | 1.94× faster |
| integer mod | 3 elements, int64 | 257.4 | 132.6 | 1.94× faster |
| bitwise and | 3 elements | 261.4 | 134.6 | 1.94× faster |
| bitwise xor | 3 elements | 262.1 | 134.8 | 1.94× faster |
| Arguments: bincount weights | 8 elements | 370.0 | 190.0 | 1.95× faster |
| Output reuse: log1p | 8 × 3, float64 | 370.0 | 190.0 | 1.95× faster |
| integer remainder | 3 elements, int64 | 257.7 | 132.3 | 1.95× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 780.0 | 400.0 | 1.95× faster |
| logical xor | 3 elements | 258.8 | 132.7 | 1.95× faster |
| nanmax | 1,024 elements, finite/NaN | 1,800.5 | 920.0 | 1.96× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 920.0 | 470.0 | 1.96× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,350.0 | 1,200.0 | 1.96× faster |
| frombuffer | 3 elements | 165.5 | 84.5 | 1.96× faster |
| expm1 | 3 elements | 264.5 | 135.0 | 1.96× faster |
| bitwise or | 3 elements | 262.1 | 133.7 | 1.96× faster |
| isscalar | 3 elements | 447.0 | 228.0 | 1.96× faster |
| integer less | 3 elements, int64 | 258.1 | 131.5 | 1.96× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,600.0 | 5,400.0 | 1.96× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,500.0 | 2,800.0 | 1.96× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,500.0 | 2,800.0 | 1.96× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,750.0 | 1,400.0 | 1.96× faster |
| frombuffer | 1,024 elements | 166.0 | 84.5 | 1.96× faster |
| true divide | 1,024 elements | 492.3 | 250.4 | 1.97× faster |
| nanmin | 1,024 elements, finite/NaN | 1,810.0 | 920.5 | 1.97× faster |
| integer floor divide | 3 elements, int64 | 276.3 | 140.3 | 1.97× faster |
| integer less equal | 3 elements, int64 | 258.2 | 131.1 | 1.97× faster |
| divide | 1,024 elements | 498.8 | 252.8 | 1.97× faster |
| integer operator.subtract | 1,024 elements, int64 | 491.5 | 248.9 | 1.97× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 11,500.0 | 5,800.0 | 1.98× faster |
| integer equal | 3 elements, int64 | 258.0 | 129.8 | 1.99× faster |
| logical or | 3 elements | 262.4 | 131.9 | 1.99× faster |
| Array method: astype | 3 elements | 205.6 | 103.3 | 1.99× faster |
| integer not equal | 3 elements, int64 | 259.0 | 130.1 | 1.99× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 999.9 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,200.0 | 600.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 600.0 | 300.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,600.0 | 2,800.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,000.0 | 5,000.0 | 2.00× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,600.0 | 5,300.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 450.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 300.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,250.0 | 2.00× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 8,400.0 | 4,200.0 | 2.00× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 500.0 | 250.0 | 2.00× faster |
| where(condition): 2d | 8 × 2 | 460.0 | 230.0 | 2.00× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 450.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 450.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 300.0 | 2.00× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 800.0 | 400.0 | 2.00× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 700.0 | 350.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 400.0 | 200.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 300.0 | 150.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 300.0 | 150.0 | 2.00× faster |
| in-place power | 3 elements | 300.0 | 150.0 | 2.00× faster |
| Output reuse: floor | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: floor divide | 8 × 3, float64 | 620.0 | 310.0 | 2.00× faster |
| Output reuse: copysign | 512 × 3, float64 | 960.0 | 480.0 | 2.00× faster |
| Output reuse: invert | 512 × 3, int64 | 460.0 | 230.0 | 2.00× faster |
| integer greater | 3 elements, int64 | 259.7 | 129.8 | 2.00× faster |
| right shift | 1,024 elements | 522.8 | 261.2 | 2.00× faster |
| logical and | 1,024 elements | 1,010.8 | 504.1 | 2.01× faster |
| isfinite | 3 elements | 258.0 | 128.5 | 2.01× faster |
| rint | 1,024 elements | 433.0 | 215.5 | 2.01× faster |
| integer multiply | 1,024 elements, int64 | 771.7 | 383.8 | 2.01× faster |
| log2 | 3 elements | 259.5 | 129.0 | 2.01× faster |
| deg2rad | 3 elements | 233.4 | 115.8 | 2.02× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,300.0 | 5,100.0 | 2.02× faster |
| isinf | 3 elements | 255.5 | 126.5 | 2.02× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,100.0 | 5,000.0 | 2.02× faster |
| integer greater equal | 3 elements, int64 | 262.2 | 129.8 | 2.02× faster |
| isscalar | 1,024 elements | 442.5 | 219.0 | 2.02× faster |
| not equal | 3 elements | 265.1 | 131.2 | 2.02× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,700.0 | 4,800.0 | 2.02× faster |
| equal | 3 elements | 265.5 | 131.1 | 2.03× faster |
| log10 | 3 elements | 273.5 | 135.0 | 2.03× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,450.0 | 1,700.0 | 2.03× faster |
| radians | 3 elements | 234.5 | 115.5 | 2.03× faster |
| arctan2 | 3 elements | 277.8 | 136.7 | 2.03× faster |
| operator.xor | 1,024 elements | 494.0 | 242.8 | 2.03× faster |
| less | 3 elements | 267.8 | 131.6 | 2.03× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 494.2 | 242.8 | 2.04× faster |
| bincount | 3 elements | 264.0 | 129.5 | 2.04× faster |
| log | 3 elements | 262.0 | 128.5 | 2.04× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,200.0 | 5,000.0 | 2.04× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 496.6 | 243.3 | 2.04× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,500.0 | 4,650.0 | 2.04× faster |
| less equal | 3 elements | 266.4 | 130.3 | 2.04× faster |
| Array protocol: pickle | 3 int64 elements | 3,182.3 | 1,555.3 | 2.05× faster |
| integer operator.add | 3 elements, int64 | 271.3 | 132.5 | 2.05× faster |
| greater | 3 elements | 267.5 | 130.3 | 2.05× faster |
| signbit | 3 elements | 265.0 | 129.0 | 2.05× faster |
| greater equal | 3 elements | 267.9 | 130.4 | 2.05× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,700.0 | 2.06× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 330.0 | 160.0 | 2.06× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,900.0 | 1,400.0 | 2.07× faster |
| full like | 1,024 elements | 808.5 | 390.0 | 2.07× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11,300.0 | 5,450.0 | 2.07× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 8,300.0 | 4,000.0 | 2.08× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 810.0 | 390.0 | 2.08× faster |
| Output reuse: logical not | 8 × 3, float64 | 270.0 | 130.0 | 2.08× faster |
| isnan | 3 elements | 262.0 | 126.0 | 2.08× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,250.0 | 3,000.0 | 2.08× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| Output reuse: invert | 8 × 3, int64 | 250.0 | 120.0 | 2.08× faster |
| left shift | 1,024 elements | 504.6 | 241.9 | 2.09× faster |
| operator.divmod | 3 elements | 575.0 | 275.6 | 2.09× faster |
| Output reuse: fmin | 512 × 3, float64 | 815.0 | 390.0 | 2.09× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,100.0 | 2.09× faster |
| Output reuse: arccos | 512 × 3, float64 | 5,500.0 | 2,630.0 | 2.09× faster |
| Output reuse: tan | 8 × 3, float64 | 335.0 | 160.0 | 2.09× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,940.0 | 925.0 | 2.10× faster |
| rad2deg | 3 elements | 233.8 | 111.2 | 2.10× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 820.0 | 390.0 | 2.10× faster |
| Output reuse: fmax | 512 × 3, float64 | 820.0 | 390.0 | 2.10× faster |
| Output reuse: divmod | 512 × 3, float64 | 12,795.0 | 6,080.0 | 2.10× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,250.0 | 3,920.0 | 2.10× faster |
| degrees | 3 elements | 233.9 | 111.1 | 2.11× faster |
| Output reuse: sign | 512 × 3, float64 | 990.0 | 470.0 | 2.11× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,350.0 | 1,590.0 | 2.11× faster |
| repeat | 1,024 elements | 1,711.5 | 811.0 | 2.11× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,900.0 | 900.0 | 2.11× faster |
| integer divmod | 3 elements, int64 | 553.5 | 261.9 | 2.11× faster |
| shape | 1,024 elements | 165.0 | 78.0 | 2.12× faster |
| operator.left shift | 3 elements | 268.9 | 127.1 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| Output reuse: log10 | 8 × 3, float64 | 360.0 | 170.0 | 2.12× faster |
| shape | 3 elements | 165.5 | 78.0 | 2.12× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 800.0 | 2.12× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 6,800.0 | 3,200.0 | 2.12× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 850.0 | 400.0 | 2.12× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 850.0 | 400.0 | 2.12× faster |
| in-place floor divide | 1,024 elements | 1,700.0 | 800.0 | 2.12× faster |
| linspace: dtype=float64 | 512 samples | 3,305.0 | 1,555.0 | 2.13× faster |
| integer operator.subtract | 3 elements, int64 | 271.3 | 127.1 | 2.13× faster |
| Output reuse: floor divide | 512 × 3, float64 | 12,510.0 | 5,860.0 | 2.13× faster |
| Arguments: astype dtype | 8 × 3, float64 | 235.0 | 110.0 | 2.14× faster |
| round.decimals | 3 elements | 1,499.0 | 701.5 | 2.14× faster |
| operator.floordiv | 3 elements | 272.8 | 127.6 | 2.14× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 620.0 | 290.0 | 2.14× faster |
| integer operator.multiply | 3 elements, int64 | 274.1 | 128.2 | 2.14× faster |
| squeeze | 1 × 16 × 64 | 239.5 | 112.0 | 2.14× faster |
| Output reuse: cos | 8 × 3, float64 | 300.0 | 140.0 | 2.14× faster |
| integer operator.multiply | 1,024 elements, int64 | 787.1 | 366.7 | 2.15× faster |
| less | 1,024 elements | 592.0 | 275.6 | 2.15× faster |
| greater equal | 1,024 elements | 592.8 | 275.5 | 2.15× faster |
| less equal | 1,024 elements | 590.5 | 274.4 | 2.15× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| Output reuse: concatenate | 8 × 3, float64 | 560.0 | 260.0 | 2.15× faster |
| Output reuse: arccos | 8 × 3, float64 | 345.0 | 160.0 | 2.16× faster |
| ones like | 1,024 elements | 947.0 | 439.0 | 2.16× faster |
| logical and | 3 elements | 261.9 | 121.4 | 2.16× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 410.0 | 190.0 | 2.16× faster |
| operator.right shift | 1,024 elements | 544.9 | 252.4 | 2.16× faster |
| tan | 1,024 elements | 3,707.8 | 1,717.0 | 2.16× faster |
| Output reuse: exp | 512 × 3, float64 | 3,240.0 | 1,500.0 | 2.16× faster |
| operator.right shift | 3 elements | 270.5 | 125.2 | 2.16× faster |
| expm1 | 1,024 elements | 2,961.5 | 1,370.5 | 2.16× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 650.0 | 300.0 | 2.17× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 6,500.0 | 3,000.0 | 2.17× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,950.0 | 900.0 | 2.17× faster |
| Output reuse: negative | 8 × 3, float64 | 260.0 | 120.0 | 2.17× faster |
| Output reuse: sqrt | 8 × 3, float64 | 260.0 | 120.0 | 2.17× faster |
| Output reuse: rint | 8 × 3, float64 | 260.0 | 120.0 | 2.17× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,260.0 | 580.0 | 2.17× faster |
| exp | 1,024 elements | 2,297.5 | 1,056.0 | 2.18× faster |
| greater | 1,024 elements | 598.1 | 274.6 | 2.18× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 8,500.0 | 3,900.0 | 2.18× faster |
| equal | 1,024 elements | 598.5 | 273.7 | 2.19× faster |
| result type | 1,024 elements | 143.0 | 65.1 | 2.20× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| Output reuse: power | 8 × 3, float64 | 550.0 | 250.0 | 2.20× faster |
| copysign | 3 elements | 278.5 | 126.5 | 2.20× faster |
| Output reuse: abs | 8 × 3, float64 | 265.0 | 120.0 | 2.21× faster |
| hypot | 3 elements | 259.6 | 117.5 | 2.21× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,375.0 | 1,980.0 | 2.21× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 8,200.0 | 3,700.0 | 2.22× faster |
| result type | 3 elements | 143.2 | 64.6 | 2.22× faster |
| Output reuse: vecdot | 8 × 3, float64 | 610.0 | 275.0 | 2.22× faster |
| integer add | 1,024 elements, int64 | 469.6 | 211.6 | 2.22× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 450.0 | 2.22× faster |
| copy | 1,024 elements | 510.0 | 229.0 | 2.23× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 1,250.0 | 2.24× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,950.0 | 870.0 | 2.24× faster |
| Array method: max | 1,024 elements | 506.6 | 226.0 | 2.24× faster |
| around.decimals | 3 elements | 1,542.5 | 688.0 | 2.24× faster |
| where(condition): 1d | 512 elements | 1,145.0 | 510.0 | 2.25× faster |
| operator.left shift | 1,024 elements | 525.2 | 233.6 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 899.9 | 400.0 | 2.25× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 800.0 | 2.25× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| Output reuse: positive | 8 × 3, float64 | 270.0 | 120.0 | 2.25× faster |
| Output reuse: ceil | 8 × 3, float64 | 270.0 | 120.0 | 2.25× faster |
| Output reuse: sign | 8 × 3, float64 | 270.0 | 120.0 | 2.25× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,950.0 | 1,310.0 | 2.25× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 248.7 | 110.1 | 2.26× faster |
| integer operator.power | 3 elements, int64 | 272.8 | 120.6 | 2.26× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,190.0 | 2,290.0 | 2.27× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 340.0 | 150.0 | 2.27× faster |
| integer negative | 1,024 elements, int64 | 413.9 | 182.3 | 2.27× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,000.0 | 440.0 | 2.27× faster |
| arctan | 1,024 elements | 3,590.0 | 1,579.0 | 2.27× faster |
| integer operator.remainder | 3 elements, int64 | 269.6 | 118.4 | 2.28× faster |
| operator.xor | 3 elements | 272.0 | 119.4 | 2.28× faster |
| integer absolute | 1,024 elements, int64 | 421.3 | 184.6 | 2.28× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,300.0 | 6,700.1 | 2.28× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,300.0 | 6,700.1 | 2.28× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,300.0 | 6,700.0 | 2.28× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,300.0 | 6,700.0 | 2.28× faster |
| Output reuse: add | 512 × 3, float64 | 640.0 | 280.0 | 2.29× faster |
| concatenate | 1,024 elements | 848.0 | 370.5 | 2.29× faster |
| integer operator.bitwise and | 3 elements, int64 | 275.1 | 120.1 | 2.29× faster |
| Output reuse: multiply | 512 × 3, float64 | 630.0 | 275.0 | 2.29× faster |
| integer abs | 1,024 elements, int64 | 422.8 | 184.5 | 2.29× faster |
| Array method: min | 1,024 elements | 509.2 | 222.0 | 2.29× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,900.0 | 1,700.0 | 2.29× faster |
| Output reuse: divide | 8 × 3, float64 | 390.0 | 170.0 | 2.29× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,010.0 | 440.0 | 2.30× faster |
| integer operator.bitwise or | 3 elements, int64 | 277.0 | 120.5 | 2.30× faster |
| Output reuse: cos | 512 × 3, float64 | 4,185.0 | 1,820.0 | 2.30× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,000.0 | 2.30× faster |
| integer positive | 1,024 elements, int64 | 421.1 | 183.0 | 2.30× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,850.0 | 800.0 | 2.31× faster |
| tan | 3 elements | 243.4 | 105.1 | 2.32× faster |
| ceil | 1,024 elements | 416.4 | 179.8 | 2.32× faster |
| arccos | 3 elements | 244.0 | 105.3 | 2.32× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,020.0 | 440.0 | 2.32× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,300.0 | 5,300.0 | 2.32× faster |
| integer operator.less equal | 3 elements, int64 | 273.4 | 117.8 | 2.32× faster |
| invert | 1,024 elements | 421.9 | 181.7 | 2.32× faster |
| floor | 1,024 elements | 416.0 | 179.1 | 2.32× faster |
| Arguments: interp period | 512 elements | 10,875.0 | 4,680.0 | 2.32× faster |
| bitwise not | 1,024 elements | 422.1 | 181.6 | 2.32× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,000.0 | 6,450.0 | 2.33× faster |
| sin | 3 elements | 243.0 | 104.3 | 2.33× faster |
| bitwise invert | 1,024 elements | 423.5 | 181.6 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 700.0 | 300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 700.0 | 300.0 | 2.33× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,050.0 | 6,450.0 | 2.33× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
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
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,800.0 | 1,200.0 | 2.33× faster |
| Output reuse: subtract | 512 × 3, float64 | 630.0 | 270.0 | 2.33× faster |
| count nonzero | 3 elements | 220.5 | 94.5 | 2.33× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 375.0 | 160.0 | 2.34× faster |
| cos | 1,024 elements | 2,875.4 | 1,226.8 | 2.34× faster |
| integer negative | 3 elements, int64 | 237.5 | 101.2 | 2.35× faster |
| linspace: retstep=True | 512 samples | 3,075.0 | 1,310.0 | 2.35× faster |
| copy | 3 elements | 325.5 | 138.5 | 2.35× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 14,600.0 | 6,200.0 | 2.35× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,300.0 | 1,400.0 | 2.36× faster |
| Output reuse: sin | 8 × 3, float64 | 330.0 | 140.0 | 2.36× faster |
| cos | 3 elements | 240.5 | 101.8 | 2.36× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,600.0 | 1,100.0 | 2.36× faster |
| Output reuse: signbit | 8 × 3, float64 | 260.0 | 110.0 | 2.36× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 14,700.0 | 6,200.0 | 2.37× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 5,100.0 | 2.37× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 950.0 | 400.0 | 2.38× faster |
| Output reuse: fabs | 8 × 3, float64 | 285.0 | 120.0 | 2.38× faster |
| integer operator.equal | 3 elements, int64 | 275.3 | 115.9 | 2.38× faster |
| bitwise invert | 3 elements | 237.0 | 99.7 | 2.38× faster |
| bitwise not | 3 elements | 236.8 | 99.6 | 2.38× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,490.0 | 5,250.0 | 2.38× faster |
| integer operator.greater equal | 3 elements, int64 | 275.1 | 115.6 | 2.38× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,000.0 | 420.0 | 2.38× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,200.0 | 4,700.0 | 2.38× faster |
| invert | 3 elements | 237.5 | 99.6 | 2.38× faster |
| concatenate | 3 elements | 434.5 | 182.0 | 2.39× faster |
| integer operator.not equal | 3 elements, int64 | 276.8 | 115.9 | 2.39× faster |
| integer operator.less | 3 elements, int64 | 275.8 | 115.4 | 2.39× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,500.0 | 2,300.0 | 2.39× faster |
| logical not | 3 elements | 238.8 | 99.8 | 2.39× faster |
| Output reuse: right shift | 512 × 3, int64 | 670.0 | 280.0 | 2.39× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 11,500.0 | 4,800.0 | 2.40× faster |
| integer operator.greater | 3 elements, int64 | 277.3 | 115.7 | 2.40× faster |
| positive | 3 elements | 236.7 | 98.7 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 600.0 | 250.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 600.0 | 250.0 | 2.40× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,000.0 | 2.40× faster |
| prod | 1,024 elements | 2,148.5 | 895.0 | 2.40× faster |
| indices | 32 × 32 | 2,343.5 | 976.0 | 2.40× faster |
| integer operator.add | 1,024 elements, int64 | 486.7 | 202.1 | 2.41× faster |
| Arguments: tobytes order | 8 × 3, float64 | 265.0 | 110.0 | 2.41× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 410.0 | 170.0 | 2.41× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 410.0 | 170.0 | 2.41× faster |
| Output reuse: fmax | 8 × 3, float64 | 410.0 | 170.0 | 2.41× faster |
| integer positive | 3 elements, int64 | 237.9 | 98.6 | 2.41× faster |
| integer abs | 3 elements, int64 | 236.3 | 97.9 | 2.41× faster |
| integer absolute | 3 elements, int64 | 236.6 | 97.9 | 2.42× faster |
| integer minimum | 3 elements, int64 | 256.4 | 105.7 | 2.43× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,800.0 | 2,800.0 | 2.43× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 700.0 | 2.43× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,400.0 | 1,400.0 | 2.43× faster |
| bool | scalar 3 | 186.0 | 76.5 | 2.43× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,600.0 | 2,300.0 | 2.43× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,600.0 | 2,300.0 | 2.43× faster |
| bool | scalar 1,024 | 187.5 | 77.0 | 2.44× faster |
| integer maximum | 3 elements, int64 | 257.7 | 105.8 | 2.44× faster |
| arcsin | 1,024 elements | 4,212.5 | 1,724.5 | 2.44× faster |
| Output reuse: sum | 512 × 3, float64 | 4,070.0 | 1,660.0 | 2.45× faster |
| operator.divmod | 1,024 elements | 1,913.8 | 780.0 | 2.45× faster |
| integer operator.negative | 1,024 elements, int64 | 430.7 | 175.5 | 2.45× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,100.0 | 2.45× faster |
| Output reuse: isnan | 8 × 3, float64 | 270.0 | 110.0 | 2.45× faster |
| Output reuse: isinf | 8 × 3, float64 | 270.0 | 110.0 | 2.45× faster |
| Output reuse: isfinite | 8 × 3, float64 | 270.0 | 110.0 | 2.45× faster |
| integer operator.positive | 1,024 elements, int64 | 433.4 | 176.5 | 2.46× faster |
| Array method: all | 1,024 elements | 1,154.0 | 469.5 | 2.46× faster |
| integer operator.absolute | 1,024 elements, int64 | 436.3 | 177.4 | 2.46× faster |
| sign | 3 elements | 244.0 | 99.1 | 2.46× faster |
| Arguments: index range | 512 × 3, float64 | 17,185.0 | 6,970.0 | 2.47× faster |
| arccos | 1,024 elements | 4,350.3 | 1,764.4 | 2.47× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,170.0 | 2,500.0 | 2.47× faster |
| arange | 1,024 elements | 449.0 | 181.4 | 2.48× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,700.0 | 2,300.0 | 2.48× faster |
| maximum | 3 elements | 262.2 | 105.6 | 2.48× faster |
| minimum | 3 elements | 262.0 | 105.5 | 2.48× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,020.0 | 410.0 | 2.49× faster |
| linspace: dtype=bool | 512 samples | 3,760.0 | 1,510.0 | 2.49× faster |
| variable-count repeat | 8 elements, float64, reversed | 999.9 | 400.0 | 2.50× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 999.9 | 400.0 | 2.50× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 300.0 | 2.50× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 300.0 | 2.50× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 300.0 | 2.50× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,500.0 | 1,400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 500.0 | 200.0 | 2.50× faster |
| Output reuse: add | 8 × 3, float64 | 400.0 | 160.0 | 2.50× faster |
| Output reuse: subtract | 8 × 3, float64 | 400.0 | 160.0 | 2.50× faster |
| Output reuse: multiply | 8 × 3, float64 | 400.0 | 160.0 | 2.50× faster |
| where | 1,024 elements | 1,096.6 | 437.3 | 2.51× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,310.0 | 920.0 | 2.51× faster |
| reshape | 1,024 elements | 457.5 | 181.5 | 2.52× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,400.0 | 950.0 | 2.53× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,100.0 | 3,600.0 | 2.53× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 750.0 | 2.53× faster |
| mod | 1,024 elements | 7,482.1 | 2,951.7 | 2.53× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,650.0 | 650.0 | 2.54× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 9,400.0 | 3,700.0 | 2.54× faster |
| isclose | 1,024 elements | 10,933.0 | 4,297.0 | 2.54× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 290.5 | 114.0 | 2.55× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,200.0 | 4,000.0 | 2.55× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,200.0 | 4,000.0 | 2.55× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,700.0 | 3,800.0 | 2.55× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 900.0 | 2.56× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 900.0 | 2.56× faster |
| remainder | 1,024 elements | 7,545.5 | 2,951.3 | 2.56× faster |
| atleast 1d | 1,024 elements | 226.5 | 88.5 | 2.56× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,560.0 | 1,000.0 | 2.56× faster |
| Output reuse: fmin | 8 × 3, float64 | 410.0 | 160.0 | 2.56× faster |
| pow | 3 elements | 277.7 | 108.3 | 2.56× faster |
| normalize | 1,024 elements | 1,901.4 | 741.2 | 2.57× faster |
| power | 3 elements | 277.6 | 108.2 | 2.57× faster |
| integer operator.invert | 1,024 elements, int64 | 433.5 | 168.7 | 2.57× faster |
| take | 1,024 elements | 2,454.0 | 954.5 | 2.57× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,600.0 | 1,400.0 | 2.57× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 700.0 | 2.57× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,900.0 | 3,850.0 | 2.57× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,400.0 | 2.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 350.0 | 2.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 350.0 | 2.57× faster |
| column stack | 1,024 elements | 2,225.0 | 863.5 | 2.58× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,600.0 | 4,500.0 | 2.58× faster |
| unravel index | 3 elements | 516.5 | 200.0 | 2.58× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,400.0 | 4,400.0 | 2.59× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 570.0 | 220.0 | 2.59× faster |
| atleast 1d | 3 elements | 229.5 | 88.5 | 2.59× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,500.0 | 2,500.0 | 2.60× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,600.0 | 1,000.0 | 2.60× faster |
| integer divmod | 1,024 elements, int64 | 1,943.7 | 747.3 | 2.60× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,200.0 | 4,300.0 | 2.60× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,650.0 | 1,400.0 | 2.61× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,800.0 | 2,600.0 | 2.62× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 680.0 | 260.0 | 2.62× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 680.0 | 260.0 | 2.62× faster |
| Output reuse: left shift | 512 × 3, int64 | 680.0 | 260.0 | 2.62× faster |
| transpose | 16 × 64 | 282.5 | 108.0 | 2.62× faster |
| sqrt | 3 elements | 233.9 | 89.4 | 2.62× faster |
| absolute | 3 elements | 240.8 | 92.0 | 2.62× faster |
| 3D vector absolute value | pre-existing rows | 240.4 | 91.6 | 2.62× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,150.0 | 1,200.0 | 2.62× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,100.0 | 799.9 | 2.63× faster |
| logical or | 1,024 elements | 1,013.8 | 385.8 | 2.63× faster |
| integer power | 1,024 elements, int64 | 1,301.7 | 494.5 | 2.63× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,600.0 | 4,400.0 | 2.64× faster |
| Output reuse: sin | 512 × 3, float64 | 4,540.0 | 1,720.0 | 2.64× faster |
| transpose | 1 × 3 | 284.0 | 107.5 | 2.64× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,100.0 | 4,200.0 | 2.64× faster |
| negative | 3 elements | 241.4 | 91.3 | 2.64× faster |
| intp | scalar 3 | 198.5 | 75.0 | 2.65× faster |
| intp | scalar 1,024 | 198.5 | 75.0 | 2.65× faster |
| abs | 3 elements | 243.8 | 92.1 | 2.65× faster |
| 2D vector absolute value | pre-existing rows | 240.6 | 90.8 | 2.65× faster |
| linspace: dtype=int64 | 512 samples | 4,110.0 | 1,550.0 | 2.65× faster |
| linspace: array endpoints, axis=1 | 512 samples | 11,940.0 | 4,500.0 | 2.65× faster |
| integer pow | 1,024 elements, int64 | 1,301.4 | 490.1 | 2.66× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 799.9 | 300.0 | 2.67× faster |
| variable-count repeat | 8 elements, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 800.0 | 300.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 600.0 | 2.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 600.0 | 2.67× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,400.0 | 2,400.0 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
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
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| in-place power | 1,024 elements | 800.0 | 300.0 | 2.67× faster |
| int64 | scalar 3 | 200.0 | 75.0 | 2.67× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 14,700.0 | 5,500.0 | 2.67× faster |
| logical xor | 1,024 elements | 929.6 | 347.7 | 2.67× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,410.0 | 2,770.0 | 2.68× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 15,000.0 | 5,600.0 | 2.68× faster |
| integer divide | 1,024 elements, int64 | 1,683.0 | 627.7 | 2.68× faster |
| integer true divide | 1,024 elements, int64 | 1,688.3 | 628.5 | 2.69× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,450.0 | 2,400.0 | 2.69× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,260.0 | 1,210.0 | 2.69× faster |
| Arguments: tobytes order | 512 × 3, float64 | 970.0 | 360.0 | 2.69× faster |
| Output reuse: remainder | 8 × 3, float64 | 620.0 | 230.0 | 2.70× faster |
| sinh | 1,024 elements | 4,921.5 | 1,824.5 | 2.70× faster |
| int64 | scalar 1,024 | 201.0 | 74.5 | 2.70× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,000.0 | 2.70× faster |
| frombuffer.offset | 3 elements | 325.5 | 120.5 | 2.70× faster |
| Output reuse: sinh | 512 × 3, float64 | 7,160.0 | 2,650.0 | 2.70× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 850.0 | 2.71× faster |
| nonzero | 3 elements | 382.0 | 141.0 | 2.71× faster |
| integer floor divide | 1,024 elements, int64 | 1,402.8 | 517.3 | 2.71× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| ceil | 3 elements | 236.6 | 87.1 | 2.72× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 680.0 | 250.0 | 2.72× faster |
| Arguments: reshape copy | 512 × 3, float64 | 980.0 | 360.0 | 2.72× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,000.0 | 2,200.0 | 2.73× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,600.0 | 5,700.0 | 2.74× faster |
| reshape | 3 elements | 473.5 | 173.0 | 2.74× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,300.0 | 2,300.0 | 2.74× faster |
| add | 3 elements | 263.2 | 96.0 | 2.74× faster |
| integer operator.power | 1,024 elements, int64 | 1,313.8 | 477.9 | 2.75× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 800.0 | 2.75× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,200.0 | 800.0 | 2.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 550.0 | 200.0 | 2.75× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,100.0 | 3,300.0 | 2.76× faster |
| Array method: prod | 3 elements | 445.5 | 161.5 | 2.76× faster |
| integer operator.invert | 3 elements, int64 | 248.4 | 90.0 | 2.76× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,600.0 | 5,650.0 | 2.76× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,050.0 | 4,000.0 | 2.76× faster |
| frombuffer.offset | 1,024 elements | 331.5 | 120.0 | 2.76× faster |
| floor | 3 elements | 238.7 | 86.4 | 2.76× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,200.0 | 5,500.0 | 2.76× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,500.0 | 5,600.0 | 2.77× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,500.0 | 5,600.0 | 2.77× faster |
| integer operator.negative | 3 elements, int64 | 252.6 | 91.2 | 2.77× faster |
| integer operator.positive | 3 elements, int64 | 250.9 | 90.2 | 2.78× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,350.0 | 4,080.0 | 2.78× faster |
| Output reuse: copysign | 8 × 3, float64 | 390.0 | 140.0 | 2.79× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,200.0 | 3,300.0 | 2.79× faster |
| operator.floordiv | 1,024 elements | 1,419.9 | 509.2 | 2.79× faster |
| 2D vector unary plus | pre-existing rows | 249.9 | 89.6 | 2.79× faster |
| arange | 3 elements | 264.8 | 94.7 | 2.80× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,100.0 | 5,400.0 | 2.80× faster |
| subtract | 3 elements | 257.9 | 92.2 | 2.80× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 750.0 | 2.80× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,400.0 | 5,500.0 | 2.80× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,600.0 | 2,000.0 | 2.80× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 250.0 | 2.80× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 250.0 | 2.80× faster |
| in-place bitwise xor | 1,024 elements | 700.0 | 250.0 | 2.80× faster |
| integer remainder | 1,024 elements, int64 | 1,397.6 | 498.9 | 2.80× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,450.0 | 2,300.0 | 2.80× faster |
| fliplr | 1,024 elements | 262.5 | 93.5 | 2.81× faster |
| integer mod | 1,024 elements, int64 | 1,411.3 | 501.9 | 2.81× faster |
| unravel index | 1,024 elements | 1,943.5 | 690.5 | 2.81× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,700.0 | 3,800.0 | 2.82× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,700.0 | 3,800.0 | 2.82× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,200.0 | 2,200.0 | 2.82× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,200.0 | 2,200.0 | 2.82× faster |
| multiply | 3 elements | 260.1 | 92.2 | 2.82× faster |
| where(condition): 2d | 512 × 2 | 4,235.0 | 1,500.0 | 2.82× faster |
| 3D vector unary plus | pre-existing rows | 253.4 | 89.6 | 2.83× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,414.1 | 499.6 | 2.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,950.0 | 2,100.0 | 2.83× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 850.0 | 300.0 | 2.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 850.0 | 300.0 | 2.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 850.0 | 300.0 | 2.83× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 850.0 | 300.0 | 2.83× faster |
| empty like | 1,024 elements | 325.0 | 114.5 | 2.84× faster |
| allclose | 1,024 elements | 11,943.0 | 4,206.5 | 2.84× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 14,200.0 | 5,000.0 | 2.84× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,705.7 | 598.9 | 2.85× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,400.0 | 5,400.0 | 2.85× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,080.0 | 1,080.0 | 2.85× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,850.0 | 2,400.0 | 2.85× faster |
| Output reuse: var | 512 × 3, float64 | 13,155.0 | 4,605.0 | 2.86× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,000.0 | 2,100.0 | 2.86× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,000.0 | 4,900.0 | 2.86× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,000.0 | 700.0 | 2.86× faster |
| Array method: sum | 1,024 elements | 586.6 | 205.0 | 2.86× faster |
| sign | 1,024 elements | 953.6 | 333.2 | 2.86× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,300.0 | 2,200.0 | 2.86× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,350.0 | 820.0 | 2.87× faster |
| linspace: endpoint=False | 512 samples | 2,870.0 | 1,000.0 | 2.87× faster |
| Array method: max | 3 elements | 395.7 | 137.8 | 2.87× faster |
| integer operator.absolute | 3 elements, int64 | 252.0 | 87.7 | 2.87× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,300.0 | 800.0 | 2.88× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,900.0 | 2,400.0 | 2.88× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,900.0 | 2,400.0 | 2.88× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,450.0 | 1,200.0 | 2.88× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 800.0 | 2.88× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 920.0 | 320.0 | 2.88× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,900.0 | 1,700.0 | 2.88× faster |
| sum method: out | 8 × 4 × 3, float64 | 980.0 | 340.0 | 2.88× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,800.0 | 2,000.0 | 2.90× faster |
| divmod | 3 elements | 573.1 | 197.6 | 2.90× faster |
| log2 | 1,024 elements | 3,118.5 | 1,075.0 | 2.90× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,100.0 | 2,100.0 | 2.90× faster |
| Array method: min | 3 elements | 400.2 | 137.6 | 2.91× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,380.0 | 4,595.0 | 2.91× faster |
| 2D vector addition | indexed row, tuple as right operand | 524.5 | 180.1 | 2.91× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 524.4 | 179.7 | 2.92× faster |
| log | 1,024 elements | 3,135.5 | 1,073.5 | 2.92× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| outer | 1,024 elements | 7,166.0 | 2,450.5 | 2.92× faster |
| sort | 1,024 elements, non-monotonic, repeated | 11,419.5 | 3,901.5 | 2.93× faster |
| array equal | 1,024 elements | 1,301.5 | 444.5 | 2.93× faster |
| Output reuse: maximum | 8 × 3, float64 | 410.0 | 140.0 | 2.93× faster |
| Output reuse: minimum | 8 × 3, float64 | 410.0 | 140.0 | 2.93× faster |
| Output reuse: less | 8 × 3, float64 | 410.0 | 140.0 | 2.93× faster |
| diagonal | 1 × 3 | 455.5 | 155.5 | 2.93× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,490.0 | 1,530.0 | 2.93× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 523.9 | 178.4 | 2.94× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,700.0 | 1,600.0 | 2.94× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,350.0 | 800.0 | 2.94× faster |
| fliplr | 3 elements | 272.0 | 92.5 | 2.94× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,000.0 | 1,700.0 | 2.94× faster |
| matmul | 1,024 elements | 916.7 | 311.5 | 2.94× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,650.0 | 900.0 | 2.94× faster |
| squeeze | 1 × 3 | 247.5 | 84.0 | 2.95× faster |
| diag | 32 elements | 967.5 | 327.5 | 2.95× faster |
| Output reuse: log | 512 × 3, float64 | 4,520.0 | 1,530.0 | 2.95× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,800.0 | 2,300.0 | 2.96× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,550.0 | 1,200.0 | 2.96× faster |
| array equiv | 3 elements | 1,066.5 | 360.5 | 2.96× faster |
| atleast 2d | 3 elements | 396.0 | 133.5 | 2.97× faster |
| Arguments: var correction | 512 × 3, float64 | 13,260.0 | 4,470.0 | 2.97× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 8,900.0 | 3,000.0 | 2.97× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 8,900.0 | 3,000.0 | 2.97× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,240.0 | 4,460.0 | 2.97× faster |
| log1p | 1,024 elements | 4,849.5 | 1,633.5 | 2.97× faster |
| atleast 2d | 1,024 elements | 397.0 | 133.5 | 2.97× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,550.0 | 2,200.0 | 2.98× faster |
| linalg.norm | 1,024 elements | 1,220.2 | 409.7 | 2.98× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,080.0 | 2,370.0 | 2.99× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,365.0 | 4,470.0 | 2.99× faster |
| variable-count repeat | 8 elements, int64, contiguous | 900.0 | 300.0 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 600.0 | 200.0 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 600.0 | 200.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 800.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,400.0 | 800.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,600.0 | 2,200.0 | 3.00× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 800.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 600.0 | 200.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 600.0 | 200.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 300.0 | 100.0 | 3.00× faster |
| Arguments: index range | 8 × 3, float64 | 1,260.0 | 420.0 | 3.00× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 570.0 | 190.0 | 3.00× faster |
| Output reuse: not equal | 8 × 3, float64 | 420.0 | 140.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,700.0 | 899.9 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 699.9 | 3.00× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 546.2 | 182.0 | 3.00× faster |
| array equal | 3 elements | 908.5 | 302.0 | 3.01× faster |
| array equiv | 1,024 elements | 1,505.5 | 499.5 | 3.01× faster |
| Array method: astype | 1,024 elements | 633.0 | 209.8 | 3.02× faster |
| 3D vector addition | indexed row, tuple as right operand | 548.6 | 181.8 | 3.02× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 524.3 | 173.7 | 3.02× faster |
| arctan2 | 1,024 elements | 8,667.2 | 2,870.4 | 3.02× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 755.0 | 250.0 | 3.02× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,750.0 | 1,900.0 | 3.03× faster |
| clip | 1,024 elements | 1,933.2 | 638.0 | 3.03× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,000.0 | 1,650.0 | 3.03× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 524.1 | 172.9 | 3.03× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 548.9 | 180.7 | 3.04× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,050.0 | 1,330.0 | 3.05× faster |
| diagonal | 32 × 32 | 472.0 | 155.0 | 3.05× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,700.0 | 2,200.0 | 3.05× faster |
| Output reuse: clip | 8 × 3, float64 | 1,250.0 | 410.0 | 3.05× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,800.0 | 1,900.0 | 3.05× faster |
| 2D vector addition | indexed row, tuple as left operand | 525.6 | 172.1 | 3.05× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,450.0 | 800.0 | 3.06× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 522.2 | 170.5 | 3.06× faster |
| Arguments: reshape copy | 8 × 3, float64 | 705.0 | 230.0 | 3.07× faster |
| Output reuse: std | 512 × 3, float64 | 13,725.0 | 4,470.0 | 3.07× faster |
| squared distance | 1,024 elements | 1,343.4 | 437.4 | 3.07× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,150.0 | 700.0 | 3.07× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 519.2 | 168.3 | 3.08× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,800.0 | 2,200.0 | 3.09× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,400.0 | 1,100.0 | 3.09× faster |
| Array method: any | 3 elements | 733.5 | 237.0 | 3.09× faster |
| 3D vector negation | pre-existing rows | 256.3 | 82.8 | 3.10× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 1,000.0 | 3.10× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,000.0 | 3.10× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 1,000.0 | 3.10× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,645.0 | 530.0 | 3.10× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 435.0 | 140.0 | 3.11× faster |
| 2D vector negation | pre-existing rows | 254.8 | 82.0 | 3.11× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 547.6 | 176.1 | 3.11× faster |
| Output reuse: logical not | 512 × 3, float64 | 840.0 | 270.0 | 3.11× faster |
| Output reuse: greater equal | 8 × 3, float64 | 405.0 | 130.0 | 3.12× faster |
| eye | 32 × 32 | 1,007.5 | 322.5 | 3.12× faster |
| random.rand | 1,024 elements | 3,796.5 | 1,214.0 | 3.13× faster |
| Output reuse: round | 512 × 3, float64 | 860.0 | 275.0 | 3.13× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 547.8 | 175.1 | 3.13× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 544.0 | 173.4 | 3.14× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,100.0 | 350.0 | 3.14× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 1,050.0 | 3.14× faster |
| isneginf | 1,024 elements | 1,294.0 | 411.0 | 3.15× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,150.0 | 1,000.0 | 3.15× faster |
| 3D vector addition | pre-existing rows | 270.8 | 85.9 | 3.15× faster |
| 3D vector addition | indexed row, tuple as left operand | 548.3 | 173.9 | 3.15× faster |
| Output reuse: equal | 8 × 3, float64 | 410.0 | 130.0 | 3.15× faster |
| Output reuse: less equal | 8 × 3, float64 | 410.0 | 130.0 | 3.15× faster |
| Output reuse: greater | 8 × 3, float64 | 410.0 | 130.0 | 3.15× faster |
| variable-count repeat | 8 elements, int64, reversed | 950.0 | 300.0 | 3.17× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 950.0 | 300.0 | 3.17× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,345.0 | 740.0 | 3.17× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,080.0 | 340.0 | 3.18× faster |
| 2D vector addition | existing row, tuple as right operand | 430.1 | 135.3 | 3.18× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,260.0 | 710.0 | 3.18× faster |
| vstack | 1,024 elements | 1,889.0 | 593.0 | 3.19× faster |
| Arguments: std correction | 512 × 3, float64 | 13,785.0 | 4,320.0 | 3.19× faster |
| sort | 3 elements, non-monotonic | 591.0 | 185.0 | 3.19× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 544.5 | 170.4 | 3.20× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 428.0 | 133.9 | 3.20× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,780.0 | 4,310.0 | 3.20× faster |
| 2D vector addition | pre-existing rows | 270.7 | 84.6 | 3.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 800.0 | 250.0 | 3.20× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 250.0 | 3.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 800.0 | 250.0 | 3.20× faster |
| Arguments: searchsorted right | 8 elements | 640.0 | 200.0 | 3.20× faster |
| Output reuse: positive | 512 × 3, float64 | 800.0 | 250.0 | 3.20× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,245.0 | 700.0 | 3.21× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,710.0 | 1,465.0 | 3.22× faster |
| Arguments: fromiter count | 512 Python integers | 7,050.0 | 2,190.0 | 3.22× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,910.0 | 4,320.0 | 3.22× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 900.0 | 3.22× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,840.0 | 570.0 | 3.23× faster |
| linalg.det | 32 × 32 | 6,348.4 | 1,966.6 | 3.23× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,265.0 | 700.0 | 3.24× faster |
| 2D vector subtraction | existing row, tuple as right operand | 437.9 | 135.2 | 3.24× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 650.0 | 200.0 | 3.25× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 650.0 | 200.0 | 3.25× faster |
| 3D vector subtraction | pre-existing rows | 270.4 | 82.9 | 3.26× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 13,050.0 | 4,000.0 | 3.26× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,830.0 | 560.0 | 3.27× faster |
| eye | 2 × 2 | 730.5 | 223.5 | 3.27× faster |
| diag | 3 elements | 756.0 | 231.0 | 3.27× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 20,300.0 | 6,200.0 | 3.27× faster |
| determinant | 32 × 32 | 6,377.7 | 1,944.9 | 3.28× faster |
| integer true divide | 3 elements, int64 | 548.9 | 167.1 | 3.28× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 460.0 | 140.0 | 3.29× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,440.0 | 1,350.0 | 3.29× faster |
| count nonzero | 1,024 elements | 581.0 | 176.5 | 3.29× faster |
| trace | 32 × 32 | 715.0 | 217.0 | 3.29× faster |
| 3D vector addition | existing row, tuple as right operand | 453.4 | 137.0 | 3.31× faster |
| 3D vector component-wise multiplication | pre-existing rows | 271.1 | 81.9 | 3.31× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,650.0 | 800.0 | 3.31× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 13,100.0 | 3,950.0 | 3.32× faster |
| 2D vector subtraction | pre-existing rows | 270.9 | 81.5 | 3.32× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,530.0 | 460.0 | 3.33× faster |
| fromiter | 1,024 elements | 13,607.5 | 4,087.5 | 3.33× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,000.0 | 1,800.0 | 3.33× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,000.0 | 6,000.0 | 3.33× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,000.0 | 300.0 | 3.33× faster |
| in-place left shift | 3 elements | 500.0 | 150.0 | 3.33× faster |
| in-place right shift | 3 elements | 500.0 | 150.0 | 3.33× faster |
| Arguments: take clip | 8 × 3, float64 | 700.0 | 210.0 | 3.33× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,035.0 | 2,110.0 | 3.33× faster |
| 2D vector addition | existing row, tuple as left operand | 429.0 | 128.4 | 3.34× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 431.5 | 129.1 | 3.34× faster |
| 3D vector subtraction | existing row, tuple as right operand | 459.6 | 137.4 | 3.34× faster |
| integer divide | 3 elements, int64 | 535.7 | 159.7 | 3.35× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 456.3 | 136.0 | 3.36× faster |
| 2D vector component-wise multiplication | pre-existing rows | 269.5 | 80.3 | 3.36× faster |
| 2D vector subtraction | existing row, tuple as left operand | 438.0 | 130.5 | 3.36× faster |
| Arguments: index tuple | 512 × 3, float64 | 940.0 | 280.0 | 3.36× faster |
| operator.matmul | 1,024 elements | 935.0 | 278.5 | 3.36× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,050.0 | 1,800.0 | 3.36× faster |
| cumprod | 1,024 elements | 4,265.2 | 1,266.9 | 3.37× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| dot | 1,024 elements | 811.5 | 240.1 | 3.38× faster |
| Arguments: take wrap | 8 × 3, float64 | 710.0 | 210.0 | 3.38× faster |
| matmul | 3 elements | 483.8 | 142.3 | 3.40× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 850.0 | 250.0 | 3.40× faster |
| in-place mod | 1,024 elements | 1,700.0 | 500.0 | 3.40× faster |
| random.uniform | 1,024 elements | 4,617.0 | 1,353.5 | 3.41× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 850.0 | 3.41× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 850.0 | 3.41× faster |
| random.rand | 3 elements | 418.0 | 122.5 | 3.41× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,355.0 | 690.0 | 3.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,100.0 | 1,200.0 | 3.42× faster |
| inner | 1,024 elements | 941.5 | 275.0 | 3.42× faster |
| Arguments: unique equal nan | 512 elements | 7,750.0 | 2,260.0 | 3.43× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,750.0 | 800.0 | 3.44× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| Arguments: index tuple | 8 × 3, float64 | 930.0 | 270.0 | 3.44× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,100.0 | 3.45× faster |
| column stack | 3 elements | 1,295.5 | 374.5 | 3.46× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 450.0 | 130.0 | 3.46× faster |
| 3D vector subtraction | existing row, tuple as left operand | 457.8 | 132.2 | 3.46× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,950.0 | 850.0 | 3.47× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 458.1 | 131.7 | 3.48× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 438.1 | 125.9 | 3.48× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 440.0 | 126.4 | 3.48× faster |
| 3D vector addition | existing row, tuple as left operand | 455.9 | 130.7 | 3.49× faster |
| vstack | 3 elements | 1,376.5 | 394.5 | 3.49× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 200.0 | 3.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 200.0 | 3.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 200.0 | 3.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 200.0 | 3.50× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 700.0 | 200.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 3,850.0 | 1,100.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,900.0 | 1,400.0 | 3.50× faster |
| in-place bitwise and | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| in-place bitwise or | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| in-place right shift | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,680.0 | 480.0 | 3.50× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 999.9 | 3.50× faster |
| positive | 1,024 elements | 641.0 | 182.7 | 3.51× faster |
| Output reuse: mean | 512 × 3, float64 | 5,310.0 | 1,510.0 | 3.52× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,900.0 | 540.0 | 3.52× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,150.0 | 2,600.0 | 3.52× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,590.0 | 1,020.0 | 3.52× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,620.0 | 1,310.0 | 3.53× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 451.8 | 128.0 | 3.53× faster |
| vecdot | 3 elements | 436.0 | 123.5 | 3.53× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,590.0 | 450.0 | 3.53× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 455.0 | 128.7 | 3.54× faster |
| trace | 1 × 3 | 689.5 | 195.0 | 3.54× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,200.0 | 2,600.0 | 3.54× faster |
| Output reuse: hypot | 8 × 3, float64 | 460.0 | 130.0 | 3.54× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 460.0 | 130.0 | 3.54× faster |
| Output reuse: right shift | 8 × 3, int64 | 460.0 | 130.0 | 3.54× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,275.0 | 360.0 | 3.54× faster |
| sin | 1,024 elements | 4,111.7 | 1,160.6 | 3.54× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,550.0 | 1,000.0 | 3.55× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,260.0 | 1,200.0 | 3.55× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,280.0 | 360.0 | 3.56× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,700.0 | 1,600.0 | 3.56× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,700.0 | 1,600.0 | 3.56× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,000.0 | 1,400.0 | 3.57× faster |
| diff | 1,024 elements | 1,555.5 | 433.0 | 3.59× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,600.0 | 1,000.0 | 3.60× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| Output reuse: left shift | 8 × 3, int64 | 470.0 | 130.0 | 3.62× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,500.0 | 2,900.0 | 3.62× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,900.0 | 800.0 | 3.62× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,970.0 | 1,095.0 | 3.63× faster |
| meshgrid | two 32-element vectors | 7,078.0 | 1,947.0 | 3.64× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,000.0 | 1,100.0 | 3.64× faster |
| Output reuse: prod | 512 × 3, float64 | 3,855.0 | 1,060.0 | 3.64× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 256.5 | 70.5 | 3.64× faster |
| arcsinh | 1,024 elements | 6,708.5 | 1,830.5 | 3.66× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 900.0 | 3.67× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 600.0 | 3.67× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 600.0 | 3.67× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,100.0 | 300.0 | 3.67× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,100.0 | 300.0 | 3.67× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 600.0 | 3.67× faster |
| in-place bitwise and | 3 elements | 550.0 | 150.0 | 3.67× faster |
| diff | 3 elements | 1,292.5 | 352.0 | 3.67× faster |
| all | 1,024 elements | 1,578.3 | 429.3 | 3.68× faster |
| squared length | 1,024 elements | 848.1 | 230.2 | 3.68× faster |
| Array protocol: iter | 1,024 int64 elements | 19,273.0 | 5,229.4 | 3.69× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,675.0 | 5,326.9 | 3.69× faster |
| ravel multi index | 3 elements | 630.5 | 170.5 | 3.70× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 9,810.0 | 2,650.0 | 3.70× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,740.0 | 470.0 | 3.70× faster |
| stack | 1,024 elements | 1,853.3 | 500.6 | 3.70× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 444.0 | 119.2 | 3.72× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 2,600.0 | 3.73× faster |
| cross | 1,024 × 3 | 16,729.5 | 4,466.6 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 750.0 | 200.0 | 3.75× faster |
| Arguments: astype dtype | 512 × 3, float64 | 900.0 | 240.0 | 3.75× faster |
| take | 3 elements | 627.0 | 167.0 | 3.75× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,359.2 | 361.7 | 3.76× faster |
| rollaxis | 16 × 64 | 510.5 | 135.5 | 3.77× faster |
| distance | 1,024 elements | 1,795.3 | 475.7 | 3.77× faster |
| interp.unordered | 1,024 elements | 41,482.0 | 10,985.5 | 3.78× faster |
| Output reuse: argmax | 8 × 3, float64 | 645.0 | 170.0 | 3.79× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,750.0 | 460.0 | 3.80× faster |
| Array protocol: iter | 3 int64 elements | 394.2 | 103.6 | 3.81× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 9,900.0 | 2,600.0 | 3.81× faster |
| broadcast arrays | 3 elements | 826.5 | 217.0 | 3.81× faster |
| rollaxis | 1 × 3 | 518.5 | 136.0 | 3.81× faster |
| broadcast arrays | 1,024 elements | 829.5 | 217.5 | 3.81× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,700.0 | 2,800.0 | 3.82× faster |
| Output reuse: argmin | 8 × 3, float64 | 650.0 | 170.0 | 3.82× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,300.0 | 600.0 | 3.83× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,580.0 | 1,450.0 | 3.85× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,700.0 | 700.0 | 3.86× faster |
| argmax | 1,024 elements | 1,252.0 | 324.5 | 3.86× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,710.0 | 1,220.0 | 3.86× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,410.0 | 1,660.0 | 3.86× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,320.0 | 340.0 | 3.88× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,500.0 | 900.0 | 3.89× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,870.0 | 480.0 | 3.90× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,290.0 | 330.0 | 3.91× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,300.0 | 1,100.0 | 3.91× faster |
| integer operator.matmul | 3 elements, int64 | 480.8 | 122.9 | 3.91× faster |
| Arguments: take clip | 512 × 3, float64 | 3,720.0 | 950.0 | 3.92× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,150.0 | 800.0 | 3.94× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,150.0 | 800.0 | 3.94× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,655.0 | 420.0 | 3.94× faster |
| interp.unordered | 3 elements | 631.0 | 160.0 | 3.94× faster |
| Array protocol: repr | 1,024 int64 elements | 15,804.0 | 4,005.9 | 3.95× faster |
| isposinf | 1,024 elements | 1,633.0 | 413.0 | 3.95× faster |
| integer operator.true divide | 3 elements, int64 | 557.2 | 140.4 | 3.97× faster |
| Output reuse: stack | 8 × 3, float64 | 1,590.0 | 400.0 | 3.98× faster |
| identity | 32 × 32 | 1,375.5 | 345.5 | 3.98× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,400.0 | 600.0 | 4.00× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 600.0 | 4.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 600.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 350.0 | 4.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 550.0 | 4.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 350.0 | 4.00× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 900.0 | 4.00× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 200.0 | 4.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 200.0 | 4.00× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 800.0 | 200.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,600.0 | 400.0 | 4.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,000.0 | 250.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 800.0 | 200.0 | 4.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 900.0 | 4.00× faster |
| in-place mod | 3 elements | 600.0 | 150.0 | 4.00× faster |
| in-place left shift | 1,024 elements | 800.0 | 200.0 | 4.00× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,600.0 | 899.9 | 4.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 399.9 | 4.00× faster |
| degrees | 1,024 elements | 1,205.0 | 300.4 | 4.01× faster |
| rad2deg | 1,024 elements | 1,209.1 | 300.6 | 4.02× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,650.0 | 410.0 | 4.02× faster |
| flatnonzero | 3 elements | 774.0 | 191.5 | 4.04× faster |
| unique: return index | 512 elements | 13,205.0 | 3,265.0 | 4.04× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 870.0 | 215.0 | 4.05× faster |
| full like | 3 elements | 623.5 | 154.0 | 4.05× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 830.0 | 205.0 | 4.05× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,250.0 | 800.0 | 4.06× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,140.0 | 280.0 | 4.07× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,850.0 | 699.9 | 4.07× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,120.0 | 275.0 | 4.07× faster |
| where | 3 elements | 474.5 | 116.5 | 4.07× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,570.0 | 385.0 | 4.08× faster |
| ix  | 1,024 elements | 1,479.4 | 361.5 | 4.09× faster |
| Arguments: full like shape | 8 × 3, float64 | 820.0 | 200.0 | 4.10× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,380.0 | 1,310.0 | 4.11× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 900.0 | 4.11× faster |
| moveaxis | 16 × 64 | 1,706.5 | 414.5 | 4.12× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,650.0 | 400.0 | 4.12× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| moveaxis | 1 × 3 | 1,705.5 | 412.5 | 4.13× faster |
| sin out | 512 elements | 2,730.0 | 660.0 | 4.14× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 580.0 | 140.0 | 4.14× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,480.0 | 1,320.0 | 4.15× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,700.0 | 650.0 | 4.15× faster |
| ix  | 3 elements | 1,462.0 | 351.7 | 4.16× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 600.0 | 4.17× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 13,800.0 | 3,300.0 | 4.18× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 795.0 | 190.0 | 4.18× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 880.0 | 210.0 | 4.19× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,100.0 | 500.0 | 4.20× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 500.0 | 4.20× faster |
| Arguments: ones like shape | 8 × 3, float64 | 840.0 | 200.0 | 4.20× faster |
| broadcast shapes | 1,024 elements | 824.0 | 196.0 | 4.20× faster |
| cumsum | 1,024 elements | 4,261.0 | 1,013.5 | 4.20× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 850.0 | 4.24× faster |
| vecdot | 1,024 elements | 882.5 | 208.0 | 4.24× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 400.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 850.0 | 200.0 | 4.25× faster |
| around | 1,024 elements | 885.0 | 208.0 | 4.25× faster |
| broadcast shapes | 3 elements | 836.5 | 196.5 | 4.26× faster |
| hypot | 1,024 elements | 3,036.7 | 712.5 | 4.26× faster |
| searchsorted | 3 elements | 590.0 | 138.0 | 4.28× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 350.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| interp | 3 elements | 652.5 | 152.0 | 4.29× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,815.0 | 420.0 | 4.32× faster |
| full | 3 elements | 486.5 | 112.5 | 4.32× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,300.0 | 300.0 | 4.33× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,600.0 | 600.0 | 4.33× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,600.0 | 600.0 | 4.33× faster |
| ptp | 1,024 elements | 1,580.5 | 364.0 | 4.34× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 850.0 | 4.35× faster |
| identity | 2 × 2 | 1,068.0 | 244.5 | 4.37× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,500.0 | 800.0 | 4.38× faster |
| log10 | 1,024 elements | 4,707.5 | 1,073.5 | 4.39× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,630.0 | 370.0 | 4.41× faster |
| operator.matmul | 3 elements | 483.5 | 109.5 | 4.42× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,650.0 | 600.0 | 4.42× faster |
| stack | 3 elements | 1,354.3 | 306.4 | 4.42× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 13,500.0 | 3,050.0 | 4.43× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| Array method: mean | 1,024 elements | 1,565.0 | 351.5 | 4.45× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,140.0 | 480.0 | 4.46× faster |
| Output reuse: log10 | 512 × 3, float64 | 6,835.0 | 1,530.0 | 4.47× faster |
| 2D vector cross product | pre-existing rows | 312.9 | 70.0 | 4.47× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,120.0 | 250.0 | 4.48× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,220.0 | 495.0 | 4.48× faster |
| Array method: sum | 3 elements | 392.2 | 87.4 | 4.49× faster |
| Array protocol: contains | 1,024 int64 elements | 1,166.7 | 259.6 | 4.49× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,350.0 | 300.0 | 4.50× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 31,445.0 | 6,900.0 | 4.56× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 31,750.0 | 6,955.0 | 4.57× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,600.0 | 350.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 350.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 350.0 | 4.57× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 350.0 | 4.57× faster |
| round | 1,024 elements | 830.2 | 181.4 | 4.58× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,770.0 | 385.0 | 4.60× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,300.0 | 500.0 | 4.60× faster |
| repeat | 3 elements | 596.5 | 129.0 | 4.62× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 799.9 | 4.63× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,135.0 | 460.0 | 4.64× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 27,925.0 | 6,010.0 | 4.65× faster |
| hstack | 1,024 elements | 1,440.9 | 308.8 | 4.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 600.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,200.0 | 899.9 | 4.67× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,570.0 | 550.0 | 4.67× faster |
| nansum | 1,024 elements, finite/NaN | 4,438.5 | 948.5 | 4.68× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,640.0 | 350.0 | 4.69× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,410.0 | 300.0 | 4.70× faster |
| Array method: all | 3 elements | 655.3 | 139.3 | 4.70× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,570.0 | 540.0 | 4.76× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,300.0 | 900.0 | 4.78× faster |
| ravel multi index | 1,024 elements | 3,665.0 | 766.5 | 4.78× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,535.0 | 320.0 | 4.80× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,910.0 | 2,060.0 | 4.81× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,585.0 | 5,930.0 | 4.82× faster |
| inner | 3 elements | 509.5 | 105.5 | 4.83× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,450.0 | 300.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,450.0 | 300.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,450.0 | 300.0 | 4.83× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,450.0 | 300.0 | 4.83× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,790.0 | 370.0 | 4.84× faster |
| std | 1,024 elements | 5,982.5 | 1,228.0 | 4.87× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,900.0 | 2,030.0 | 4.88× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,400.0 | 1,100.0 | 4.91× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,950.0 | 600.0 | 4.92× faster |
| fabs | 1,024 elements | 1,534.5 | 312.0 | 4.92× faster |
| Output reuse: round | 8 × 3, float64 | 640.0 | 130.0 | 4.92× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,230.0 | 450.0 | 4.96× faster |
| broadcast to | 3 elements | 1,491.0 | 299.0 | 4.99× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 600.0 | 5.00× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,500.0 | 500.0 | 5.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,500.0 | 300.0 | 5.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,000.0 | 200.0 | 5.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,000.0 | 200.0 | 5.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,500.0 | 1,100.0 | 5.00× faster |
| in-place floor divide | 3 elements | 500.0 | 100.0 | 5.00× faster |
| in-place bitwise or | 3 elements | 500.0 | 100.0 | 5.00× faster |
| in-place bitwise xor | 3 elements | 500.0 | 100.0 | 5.00× faster |
| Arguments: take wrap | 512 × 3, float64 | 4,780.0 | 950.0 | 5.03× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,225.0 | 5,000.0 | 5.04× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,565.0 | 310.0 | 5.05× faster |
| zeros like | 1,024 elements | 865.5 | 171.2 | 5.06× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,255.0 | 4,990.0 | 5.06× faster |
| Output reuse: stack | 512 × 3, float64 | 4,455.0 | 880.0 | 5.06× faster |
| broadcast to | 1,024 elements | 1,504.5 | 297.0 | 5.07× faster |
| expand dims | 1,024 elements | 1,057.0 | 208.0 | 5.08× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,050.0 | 600.0 | 5.08× faster |
| expand dims | 3 elements | 1,049.0 | 206.0 | 5.09× faster |
| Output reuse: amax | 8 × 3, float64 | 1,280.0 | 250.0 | 5.12× faster |
| argmin | 3 elements | 674.0 | 131.5 | 5.13× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 13,900.0 | 2,700.0 | 5.15× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,900.0 | 2,700.0 | 5.15× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 13,900.0 | 2,700.0 | 5.15× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,940.0 | 570.0 | 5.16× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| sum | 1,024 elements | 1,096.5 | 212.0 | 5.17× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,280.0 | 440.0 | 5.18× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 14,000.0 | 2,700.0 | 5.19× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,520.0 | 1,060.0 | 5.21× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,460.0 | 280.0 | 5.21× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,870.0 | 4,960.0 | 5.22× faster |
| nonzero | 1,024 elements | 2,961.0 | 567.5 | 5.22× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 25,880.0 | 4,950.0 | 5.23× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,470.0 | 280.0 | 5.25× faster |
| array | 1,024 elements | 20,972.0 | 3,985.2 | 5.26× faster |
| argsort | 3 elements, non-monotonic | 781.5 | 148.0 | 5.28× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| zeros like: dtype=int | 512 elements | 900.0 | 170.0 | 5.29× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,300.0 | 1,000.0 | 5.30× faster |
| Array method: any | 1,024 elements | 1,223.5 | 230.5 | 5.31× faster |
| meshgrid | two 3-element vectors | 6,410.0 | 1,207.0 | 5.31× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 600.0 | 5.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 599.9 | 5.33× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,450.0 | 2,700.0 | 5.35× faster |
| 3D vector dot product | pre-existing rows | 385.8 | 72.0 | 5.36× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 14,500.0 | 2,700.0 | 5.37× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,500.0 | 2,700.0 | 5.37× faster |
| amin | 1,024 elements | 977.0 | 181.9 | 5.37× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 14,000.0 | 2,600.0 | 5.38× faster |
| argmax | 3 elements | 685.5 | 127.0 | 5.40× faster |
| dot | 3 elements | 385.5 | 71.4 | 5.40× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 500.0 | 5.40× faster |
| around | 3 elements | 675.0 | 125.0 | 5.40× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 14,600.0 | 2,700.0 | 5.41× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,175.0 | 5,020.0 | 5.41× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,950.0 | 4,975.0 | 5.42× faster |
| amax | 1,024 elements | 991.2 | 182.8 | 5.42× faster |
| 2D vector dot product | pre-existing rows | 384.2 | 70.7 | 5.43× faster |
| flatnonzero | 1,024 elements | 3,357.5 | 616.0 | 5.45× faster |
| interp | 1,024 elements | 4,788.5 | 878.5 | 5.45× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,000.0 | 1,100.0 | 5.45× faster |
| Output reuse: amin | 8 × 3, float64 | 1,310.0 | 240.0 | 5.46× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,390.0 | 620.0 | 5.47× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,130.0 | 4,955.0 | 5.48× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,395.0 | 620.0 | 5.48× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,200.0 | 400.0 | 5.50× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,200.0 | 400.0 | 5.50× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,200.0 | 400.0 | 5.50× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 14,300.0 | 2,600.0 | 5.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 600.0 | 5.50× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,510.0 | 820.0 | 5.50× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,700.0 | 2,650.0 | 5.55× faster |
| array split | 1,024 elements | 3,887.0 | 695.0 | 5.59× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,600.0 | 1,000.0 | 5.60× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 28,075.0 | 5,010.0 | 5.60× faster |
| zeros like: dtype=float | 512 elements | 900.0 | 160.0 | 5.62× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,690.0 | 300.0 | 5.63× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,425.0 | 430.0 | 5.64× faster |
| split | 1,024 elements | 4,295.0 | 760.5 | 5.65× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,400.0 | 600.0 | 5.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,400.0 | 600.0 | 5.67× faster |
| argwhere | 1,024 elements | 3,984.1 | 701.6 | 5.68× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,875.0 | 330.0 | 5.68× faster |
| split | 3 elements | 3,682.0 | 647.5 | 5.69× faster |
| array split | 3 elements | 3,308.5 | 577.5 | 5.73× faster |
| zeros like: dtype=bool | 8 elements | 750.0 | 130.0 | 5.77× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,200.0 | 900.0 | 5.78× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,200.0 | 900.0 | 5.78× faster |
| Array method: mean | 3 elements | 1,351.0 | 232.0 | 5.82× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,500.0 | 600.0 | 5.83× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,920.0 | 500.0 | 5.84× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 15,200.0 | 2,600.0 | 5.85× faster |
| zeros like: dtype=int | 8 elements | 760.0 | 130.0 | 5.85× faster |
| zeros like: dtype=float | 8 elements | 760.0 | 130.0 | 5.85× faster |
| deg2rad | 1,024 elements | 1,204.0 | 204.7 | 5.88× faster |
| radians | 1,024 elements | 1,204.8 | 204.8 | 5.88× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,300.0 | 900.0 | 5.89× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,300.0 | 900.0 | 5.89× faster |
| Output reuse: radians | 512 × 3, float64 | 1,650.0 | 280.0 | 5.89× faster |
| Output reuse: logical and | 8 × 3, float64 | 950.0 | 160.0 | 5.94× faster |
| bincount | 1,024 elements | 1,561.0 | 261.0 | 5.98× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 550.0 | 6.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 250.0 | 6.00× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 600.0 | 6.00× faster |
| searchsorted | 1,024 elements | 9,623.0 | 1,589.5 | 6.05× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,090.0 | 180.0 | 6.06× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,380.0 | 550.0 | 6.15× faster |
| zeros like: dtype=bool | 512 elements | 830.0 | 135.0 | 6.15× faster |
| unique: return index, return counts, return inverse | 512 elements | 20,975.0 | 3,400.0 | 6.17× faster |
| argmin | 1,024 elements | 1,201.5 | 194.5 | 6.18× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,635.0 | 425.0 | 6.20× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,060.0 | 170.0 | 6.24× faster |
| round | 3 elements | 610.4 | 96.9 | 6.30× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,150.0 | 500.0 | 6.30× faster |
| Output reuse: sum | 8 × 3, float64 | 1,200.0 | 190.0 | 6.32× faster |
| Arguments: interp period | 8 elements | 5,825.0 | 920.0 | 6.33× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,900.0 | 300.0 | 6.33× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,900.0 | 300.0 | 6.33× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,900.0 | 300.0 | 6.33× faster |
| Arguments: unique options | 512 elements | 20,610.0 | 3,250.0 | 6.34× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,285.0 | 360.0 | 6.35× faster |
| unique: return index | 8 elements | 2,765.0 | 435.0 | 6.36× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,325.0 | 365.0 | 6.37× faster |
| ones like | 3 elements | 771.0 | 121.0 | 6.37× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 800.0 | 6.38× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,470.0 | 230.0 | 6.39× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| Output reuse: take | 8 × 3, float64 | 1,000.0 | 155.0 | 6.45× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,585.0 | 400.0 | 6.46× faster |
| random.randint | 1,024 elements | 8,161.0 | 1,258.0 | 6.49× faster |
| ones | 3 elements | 533.5 | 82.2 | 6.49× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,650.0 | 550.0 | 6.64× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,700.0 | 700.0 | 6.71× faster |
| Output reuse: logical xor | 8 × 3, float64 | 940.0 | 140.0 | 6.71× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,700.0 | 550.0 | 6.73× faster |
| Output reuse: prod | 8 × 3, float64 | 1,145.0 | 170.0 | 6.74× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 400.0 | 6.75× faster |
| squared length | 3 elements | 418.9 | 62.0 | 6.76× faster |
| diagflat | 32 elements | 2,536.5 | 374.0 | 6.78× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,750.0 | 700.0 | 6.79× faster |
| Output reuse: logical or | 8 × 3, float64 | 950.0 | 140.0 | 6.79× faster |
| 3D vector squared length | pre-existing rows | 422.2 | 62.1 | 6.80× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,400.0 | 500.0 | 6.80× faster |
| prod | 3 elements | 896.0 | 131.0 | 6.84× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 13,686.0 | 1,995.0 | 6.86× faster |
| 2D vector squared length | pre-existing rows | 419.2 | 60.6 | 6.92× faster |
| ptp | 3 elements | 1,354.0 | 195.0 | 6.94× faster |
| outer | 3 elements | 1,212.5 | 173.5 | 6.99× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,200.0 | 600.0 | 7.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,250.0 | 600.0 | 7.08× faster |
| mean | 1,024 elements | 1,861.5 | 262.5 | 7.09× faster |
| isneginf | 3 elements | 847.5 | 119.0 | 7.12× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,760.0 | 385.0 | 7.17× faster |
| tile | 1,024 elements | 2,215.5 | 308.0 | 7.19× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,600.0 | 500.0 | 7.20× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,810.0 | 250.0 | 7.24× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,450.0 | 200.0 | 7.25× faster |
| random.uniform | 3 elements | 1,099.0 | 151.5 | 7.25× faster |
| cumsum | 3 elements | 976.0 | 133.5 | 7.31× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,800.0 | 1,600.0 | 7.38× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,800.0 | 1,600.0 | 7.38× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,700.0 | 500.0 | 7.40× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,200.0 | 700.0 | 7.43× faster |
| any | 3 elements | 1,191.5 | 160.0 | 7.45× faster |
| interp.periodic | 3 elements | 5,650.0 | 758.5 | 7.45× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 200.0 | 7.50× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 200.0 | 7.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,130.0 | 150.0 | 7.53× faster |
| Arguments: index memoryview | 8 × 3, float64 | 980.0 | 130.0 | 7.54× faster |
| Output reuse: all | 8 × 3, float64 | 1,210.0 | 160.0 | 7.56× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,300.0 | 700.0 | 7.57× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,220.0 | 160.0 | 7.62× faster |
| Output reuse: any | 8 × 3, float64 | 1,220.0 | 160.0 | 7.62× faster |
| zeros like | 3 elements | 690.6 | 90.2 | 7.66× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,320.0 | 300.0 | 7.73× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,550.0 | 200.0 | 7.75× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,560.0 | 1,610.0 | 7.80× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,585.0 | 1,605.0 | 7.84× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,060.0 | 135.0 | 7.85× faster |
| Output reuse: isneginf | 8 × 3, float64 | 870.0 | 110.0 | 7.91× faster |
| hstack | 3 elements | 983.9 | 123.4 | 7.97× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,920.0 | 1,620.0 | 7.98× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 200.0 | 8.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 200.0 | 8.00× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,650.0 | 330.0 | 8.03× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,990.0 | 370.0 | 8.08× faster |
| diagflat | 3 elements | 2,250.0 | 278.0 | 8.09× faster |
| clip | 3 elements | 1,211.0 | 148.5 | 8.15× faster |
| linspace: dtype=float64 | 8 samples | 2,855.0 | 350.0 | 8.16× faster |
| linspace: dtype=int64 | 8 samples | 3,275.0 | 400.0 | 8.19× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,625.0 | 320.0 | 8.20× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,500.0 | 300.0 | 8.33× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,500.0 | 300.0 | 8.33× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,240.0 | 145.0 | 8.55× faster |
| Output reuse: take | 512 × 3, float64 | 3,450.0 | 400.0 | 8.62× faster |
| cumprod | 3 elements | 824.1 | 95.0 | 8.67× faster |
| indices | 2 × 2 | 1,544.5 | 177.5 | 8.70× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,310.0 | 150.0 | 8.73× faster |
| amax | 3 elements | 865.8 | 98.9 | 8.75× faster |
| amin | 3 elements | 861.9 | 98.1 | 8.79× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,110.0 | 240.0 | 8.79× faster |
| linspace: dtype=bool | 8 samples | 3,030.0 | 340.0 | 8.91× faster |
| squared distance | 3 elements | 670.1 | 75.0 | 8.93× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 300.0 | 9.00× faster |
| 3D vector squared distance | pre-existing rows | 679.2 | 75.4 | 9.01× faster |
| isposinf | 3 elements | 1,102.0 | 122.0 | 9.03× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,400.0 | 700.0 | 9.14× faster |
| Output reuse: any | 512 × 3, float64 | 4,320.0 | 470.0 | 9.19× faster |
| roll | 1,024 elements | 3,894.0 | 423.0 | 9.21× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,500.0 | 700.0 | 9.29× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,500.0 | 700.0 | 9.29× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,765.0 | 190.0 | 9.29× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,770.0 | 190.0 | 9.32× faster |
| sum | 3 elements | 878.1 | 93.7 | 9.37× faster |
| 2D vector squared distance | pre-existing rows | 674.5 | 71.9 | 9.38× faster |
| linspace: retstep=True | 8 samples | 2,630.0 | 280.0 | 9.39× faster |
| linspace | 1,024 elements | 3,217.1 | 339.1 | 9.49× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,800.0 | 400.0 | 9.50× faster |
| linspace: endpoint=False | 8 samples | 2,470.0 | 260.0 | 9.50× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,060.0 | 110.0 | 9.64× faster |
| distance | 3 elements | 1,085.9 | 111.6 | 9.73× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,240.0 | 230.0 | 9.74× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,245.0 | 230.0 | 9.76× faster |
| 3D vector distance | pre-existing rows | 1,096.6 | 112.3 | 9.76× faster |
| Output reuse: all | 512 × 3, float64 | 4,625.0 | 470.0 | 9.84× faster |
| linalg.norm | 3 elements | 774.4 | 77.8 | 9.95× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,395.0 | 340.0 | 9.99× faster |
| 3D vector length (norm) | pre-existing rows | 777.2 | 77.7 | 10.00× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,105.0 | 810.0 | 10.01× faster |
| 2D vector distance | pre-existing rows | 1,090.8 | 108.8 | 10.03× faster |
| nansum | 3 elements, finite/NaN | 2,240.0 | 223.0 | 10.04× faster |
| any | 1,024 elements | 1,610.5 | 160.0 | 10.07× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,050.0 | 200.0 | 10.25× faster |
| 2D vector length (norm) | pre-existing rows | 781.2 | 75.8 | 10.31× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 250.0 | 10.40× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,780.0 | 170.0 | 10.47× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 200.0 | 10.50× faster |
| determinant | 3 × 3 | 1,427.1 | 133.3 | 10.71× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 13,420.0 | 1,250.0 | 10.74× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,500.0 | 600.0 | 10.83× faster |
| all | 3 elements | 1,075.6 | 99.2 | 10.84× faster |
| linalg.det | 3 × 3 | 1,458.9 | 133.0 | 10.97× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,890.0 | 170.0 | 11.12× faster |
| random.randint | 3 elements | 2,392.5 | 214.0 | 11.18× faster |
| mean | 3 elements | 1,629.5 | 145.0 | 11.24× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,900.0 | 600.0 | 11.50× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,900.0 | 600.0 | 11.50× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 600.0 | 11.50× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,900.0 | 600.0 | 11.50× faster |
| Output reuse: mean | 8 × 3, float64 | 2,300.0 | 190.0 | 12.11× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,575.0 | 130.0 | 12.12× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,100.0 | 500.0 | 12.20× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,100.0 | 500.0 | 12.20× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,200.0 | 500.0 | 12.40× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,250.0 | 500.0 | 12.50× faster |
| unique: return counts | 8 elements | 4,915.0 | 390.0 | 12.60× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,350.0 | 500.0 | 12.70× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,750.0 | 450.0 | 12.78× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,500.0 | 500.0 | 13.00× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,500.0 | 500.0 | 13.00× faster |
| tile | 3 elements | 1,689.5 | 128.5 | 13.15× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,600.0 | 500.0 | 13.20× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,060.0 | 2,050.0 | 13.20× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,070.0 | 2,050.0 | 13.20× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,825.0 | 2,090.0 | 13.31× faster |
| mean method: out | 512 × 4 × 3, float64 | 28,025.0 | 2,100.0 | 13.35× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 200.0 | 13.50× faster |
| normalize | 3 elements | 1,197.7 | 87.8 | 13.64× faster |
| Output reuse: var | 8 × 3, float64 | 5,335.0 | 390.0 | 13.68× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,500.0 | 400.0 | 13.75× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,940.0 | 140.0 | 13.86× faster |
| Output reuse: std | 8 × 3, float64 | 5,595.0 | 400.0 | 13.99× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,415.0 | 600.0 | 14.02× faster |
| nanmin | 3 elements, finite/NaN | 1,656.0 | 118.0 | 14.03× faster |
| nanmax | 3 elements, finite/NaN | 1,661.0 | 117.0 | 14.20× faster |
| 3D vector normalization | pre-existing rows | 1,244.7 | 87.3 | 14.26× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,710.0 | 190.0 | 14.26× faster |
| argwhere | 3 elements | 1,370.5 | 95.1 | 14.41× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,800.0 | 400.0 | 14.50× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,800.0 | 400.0 | 14.50× faster |
| 2D vector normalization | pre-existing rows | 1,243.7 | 85.1 | 14.61× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,600.0 | 450.0 | 14.67× faster |
| roll | 3 elements | 3,537.5 | 237.5 | 14.89× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,450.0 | 500.0 | 14.90× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,050.0 | 400.0 | 15.12× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,630.0 | 1,950.0 | 15.19× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,100.0 | 400.0 | 15.25× faster |
| random.seed | seed value | 1,427.0 | 93.0 | 15.34× faster |
| Array protocol: contains | 3 int64 elements | 922.1 | 59.5 | 15.50× faster |
| linspace | 3 elements | 2,478.5 | 158.4 | 15.65× faster |
| sum method: out | 512 × 4 × 3, float64 | 24,910.0 | 1,575.0 | 15.82× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,270.0 | 1,910.0 | 15.85× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,070.0 | 1,570.0 | 15.97× faster |
| Arguments: unique equal nan | 8 elements | 4,690.0 | 290.0 | 16.17× faster |
| sum function: out | 512 × 4 × 3, float64 | 25,575.0 | 1,540.0 | 16.61× faster |
| Arguments: unique options | 8 elements | 8,430.0 | 505.0 | 16.69× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,520.0 | 150.0 | 16.80× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 25,750.0 | 1,530.0 | 16.83× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,000.0 | 350.0 | 17.14× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,880.0 | 1,970.0 | 17.20× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 33,545.0 | 1,920.0 | 17.47× faster |
| Arguments: var correction | 8 × 3, float64 | 5,385.0 | 300.0 | 17.95× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,570.0 | 305.0 | 18.26× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,345.0 | 280.0 | 19.09× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,715.0 | 290.0 | 19.71× faster |
| Arguments: std correction | 8 × 3, float64 | 5,730.0 | 290.0 | 19.76× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,800.0 | 290.0 | 20.00× faster |
| Output reuse: ptp | 512 × 3, float64 | 18,090.0 | 820.0 | 22.06× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 17,295.0 | 660.0 | 26.20× faster |
| std | 3 elements | 5,072.0 | 189.0 | 26.84× faster |
| unique | 3 elements | 4,900.0 | 178.3 | 27.48× faster |
| unique | 1,024 elements | 12,386.0 | 426.6 | 29.03× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 186,130.0 | 5,230.0 | 35.59× faster |
| unique: axis=0, return counts | 512 × 2 | 135,665.0 | 3,800.0 | 35.70× faster |
| unique: axis=0, return index | 8 × 2 | 14,135.0 | 380.0 | 37.20× faster |
| isclose | 3 elements | 9,863.5 | 254.5 | 38.76× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 19,600.0 | 500.0 | 39.20× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 152,895.0 | 3,730.0 | 40.99× faster |
| unique: axis=0, return index | 512 × 2 | 144,815.0 | 3,450.0 | 41.98× faster |
| unique: axis=0, return counts | 8 × 2 | 16,275.0 | 380.0 | 42.83× faster |
| allclose | 3 elements | 9,081.0 | 168.5 | 53.89× faster |
| cross | 3 elements | 9,822.5 | 94.2 | 104.27× faster |
| 3D vector cross product | pre-existing rows | 9,851.0 | 93.5 | 105.36× faster |
| Array protocol: repr | 3 int64 elements | 11,304.5 | 82.0 | 137.86× faster |
| coplanar | 4 points | 12,305.5 | 63.0 | 195.33× faster |
| coplanar | 1,024 points | 745,779.5 | 990.5 | 752.93× faster |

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

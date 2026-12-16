# nvarray full benchmark (arm64, windows)

**2026-12-16 04:29 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1991/1997**
Median nvarray vs NumPy: **2.78× faster** · Average nvarray vs NumPy: **4.51× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| asarray **NumPy wins** | 3 elements | 77.0 | 81.5 | 1.06× slower |
| asarray **NumPy wins** | 1,024 elements | 77.5 | 81.5 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 76.5 | 80.0 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 77.0 | 79.5 | 1.03× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 51.2 | 51.3 | 1.00× slower |
| Arguments: array copy | 512 × 3, float64 | 100.0 | 100.0 | same speed |
| Array protocol: len | 1,024 int64 elements | 51.4 | 51.3 | 1.00× faster |
| Array method: tobytes | 1,024 elements | 197.2 | 191.3 | 1.03× faster |
| Arguments: array copy | 8 × 3, float64 | 100.0 | 95.0 | 1.05× faster |
| Array method: tobytes | 3 elements | 81.3 | 77.2 | 1.05× faster |
| Array method: tolist | 3 elements | 100.0 | 93.9 | 1.06× faster |
| Array protocol: reversed | 3 int64 elements | 213.9 | 200.6 | 1.07× faster |
| Arguments: asarray copy | 512 × 3, float64 | 100.0 | 90.0 | 1.11× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 55,474.5 | 49,620.5 | 1.12× faster |
| Array method: reshape | 1,024 elements | 137.1 | 120.3 | 1.14× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 50,431.5 | 43,884.5 | 1.15× faster |
| Array method: transpose | 3 elements | 169.0 | 146.0 | 1.16× faster |
| Arguments: asarray copy | 8 × 3, float64 | 110.0 | 95.0 | 1.16× faster |
| Array method: tolist | 1,024 elements | 11,699.0 | 10,060.0 | 1.16× faster |
| Array method: tolist.rows | 3 × 3 float64 | 156.5 | 132.0 | 1.19× faster |
| Array method: transpose | 1,024 elements | 170.0 | 142.5 | 1.19× faster |
| Output reuse: isfinite | 512 × 3, float64 | 420.0 | 345.0 | 1.22× faster |
| Arguments: astype copy | 8 × 3, float64 | 110.0 | 90.0 | 1.22× faster |
| Output reuse: isinf | 512 × 3, float64 | 430.0 | 350.0 | 1.23× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,435.7 | 1,163.3 | 1.23× faster |
| Array method: reshape | 3 elements | 137.0 | 109.4 | 1.25× faster |
| Output reuse: isnan | 512 × 3, float64 | 440.0 | 350.0 | 1.26× faster |
| Arguments: astype copy | 512 × 3, float64 | 115.0 | 90.0 | 1.28× faster |
| Array method: ravel | 1,024 elements | 97.5 | 75.7 | 1.29× faster |
| Array method: ravel | 3 elements | 98.3 | 75.7 | 1.30× faster |
| float64 | scalar 3 | 103.5 | 79.0 | 1.31× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 113.0 | 85.5 | 1.32× faster |
| float64 | scalar 1,024 | 104.5 | 79.0 | 1.32× faster |
| operator.divmod | 1,024 elements | 1,917.2 | 1,442.3 | 1.33× faster |
| integer divmod | 1,024 elements, int64 | 1,904.2 | 1,426.8 | 1.33× faster |
| Output reuse: sqrt | 512 × 3, float64 | 780.0 | 580.0 | 1.34× faster |
| pow | 3 elements | 268.2 | 199.2 | 1.35× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,349.1 | 1,001.6 | 1.35× faster |
| Output reuse: degrees | 8 × 3, float64 | 270.0 | 200.0 | 1.35× faster |
| power | 3 elements | 269.6 | 199.5 | 1.35× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 51,400.0 | 38,002.5 | 1.35× faster |
| add | 3 elements | 250.2 | 183.1 | 1.37× faster |
| zeros | 1,024 elements | 229.6 | 167.2 | 1.37× faster |
| divide | 1,024 elements | 488.1 | 354.1 | 1.38× faster |
| isinf | 1,024 elements | 418.5 | 303.5 | 1.38× faster |
| multiply | 3 elements | 249.1 | 179.5 | 1.39× faster |
| isnan | 1,024 elements | 422.0 | 303.5 | 1.39× faster |
| integer floor divide | 1,024 elements, int64 | 1,398.8 | 1,004.2 | 1.39× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,800.0 | 4,160.0 | 1.39× faster |
| true divide | 1,024 elements | 492.9 | 352.6 | 1.40× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,636.5 | 1,170.2 | 1.40× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,830.0 | 4,160.0 | 1.40× faster |
| subtract | 3 elements | 248.2 | 177.0 | 1.40× faster |
| iterable | 1,024 elements | 110.5 | 77.5 | 1.43× faster |
| operator.floordiv | 1,024 elements | 1,416.9 | 990.3 | 1.43× faster |
| Arguments: bincount weights | 512 elements | 1,060.0 | 740.0 | 1.43× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,500.0 | 1.44× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,500.0 | 1.44× faster |
| iterable | 3 elements | 112.0 | 77.5 | 1.45× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 47,079.5 | 32,462.0 | 1.45× faster |
| integer not equal | 1,024 elements, int64 | 453.6 | 312.3 | 1.45× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,600.0 | 1,100.0 | 1.45× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,600.0 | 1,100.0 | 1.45× faster |
| Output reuse: trunc | 512 × 3, float64 | 440.0 | 300.0 | 1.47× faster |
| minimum | 1,024 elements | 491.1 | 333.0 | 1.47× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,198.1 | 1,486.5 | 1.48× faster |
| maximum | 1,024 elements | 493.6 | 332.8 | 1.48× faster |
| remainder | 3 elements | 275.4 | 185.5 | 1.48× faster |
| nvarray | 1,024 elements | 229.4 | 154.4 | 1.49× faster |
| mod | 3 elements | 275.4 | 183.6 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 300.0 | 200.0 | 1.50× faster |
| Arguments: empty like shape | 8 × 3, float64 | 270.0 | 180.0 | 1.50× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,500.0 | 8,300.0 | 1.51× faster |
| nvarray | 3 elements | 119.8 | 79.4 | 1.51× faster |
| zeros | 3 elements | 119.3 | 78.9 | 1.51× faster |
| fmax | 1,024 elements | 529.0 | 349.5 | 1.51× faster |
| fmin | 1,024 elements | 530.5 | 349.5 | 1.52× faster |
| fmin.different | 1,024 elements | 496.5 | 326.0 | 1.52× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 1,500.0 | 1.53× faster |
| Output reuse: divmod | 8 × 3, float64 | 890.0 | 580.0 | 1.53× faster |
| trunc | 3 elements | 254.5 | 165.5 | 1.54× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,000.0 | 1,300.0 | 1.54× faster |
| integer less | 1,024 elements, int64 | 428.7 | 277.6 | 1.54× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,450.0 | 8,050.0 | 1.55× faster |
| empty | 3 elements | 120.3 | 77.7 | 1.55× faster |
| interp.periodic | 1,024 elements | 25,433.0 | 16,386.0 | 1.55× faster |
| integer greater | 1,024 elements, int64 | 430.1 | 276.5 | 1.56× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,600.0 | 8,100.0 | 1.56× faster |
| sin out | 8 elements | 280.0 | 180.0 | 1.56× faster |
| integer less equal | 1,024 elements, int64 | 428.8 | 275.4 | 1.56× faster |
| Output reuse: square | 8 × 3, float64 | 250.0 | 160.0 | 1.56× faster |
| integer greater equal | 1,024 elements, int64 | 431.8 | 276.2 | 1.56× faster |
| integer equal | 1,024 elements, int64 | 429.5 | 274.6 | 1.56× faster |
| 3D vector addition | pre-existing rows | 261.8 | 166.9 | 1.57× faster |
| square | 3 elements | 248.0 | 158.0 | 1.57× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,800.0 | 8,100.0 | 1.58× faster |
| power | 1,024 elements | 6,834.4 | 4,322.3 | 1.58× faster |
| 3D vector component-wise multiplication | pre-existing rows | 260.3 | 164.2 | 1.59× faster |
| true divide | 3 elements | 242.2 | 152.7 | 1.59× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,000.0 | 630.0 | 1.59× faster |
| 3D vector subtraction | pre-existing rows | 261.1 | 164.4 | 1.59× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,700.0 | 1,700.0 | 1.59× faster |
| integer operator.not equal | 1,024 elements, int64 | 473.1 | 297.6 | 1.59× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,400.0 | 7,800.0 | 1.59× faster |
| divide | 3 elements | 246.3 | 154.9 | 1.59× faster |
| pow | 1,024 elements | 6,841.1 | 4,300.8 | 1.59× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,230.0 | 1,400.0 | 1.59× faster |
| sqrt | 1,024 elements | 616.8 | 387.2 | 1.59× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| abs | 1,024 elements | 413.8 | 258.1 | 1.60× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,850.0 | 8,000.0 | 1.61× faster |
| around.decimals | 1,024 elements | 2,076.5 | 1,292.5 | 1.61× faster |
| frombuffer.writable | 1,024 elements | 164.0 | 102.0 | 1.61× faster |
| absolute | 1,024 elements | 415.1 | 258.0 | 1.61× faster |
| 2D vector addition | pre-existing rows | 262.0 | 162.5 | 1.61× faster |
| negative | 1,024 elements | 418.0 | 259.1 | 1.61× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,300.0 | 1.62× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,695.0 | 9,680.0 | 1.62× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,910.0 | 9,795.0 | 1.62× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,300.0 | 800.0 | 1.62× faster |
| Output reuse: signbit | 512 × 3, float64 | 390.0 | 240.0 | 1.62× faster |
| frombuffer.writable | 3 elements | 165.0 | 101.5 | 1.63× faster |
| Output reuse: square | 512 × 3, float64 | 440.0 | 270.0 | 1.63× faster |
| 2D vector component-wise multiplication | pre-existing rows | 260.2 | 159.6 | 1.63× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,808.9 | 2,334.3 | 1.63× faster |
| 2D vector subtraction | pre-existing rows | 261.3 | 159.9 | 1.63× faster |
| ndim | 1,024 elements | 152.5 | 93.0 | 1.64× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 1,400.0 | 1.64× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,780.0 | 9,565.0 | 1.65× faster |
| round.decimals | 1,024 elements | 2,122.0 | 1,284.5 | 1.65× faster |
| ndim | 3 elements | 152.0 | 92.0 | 1.65× faster |
| trunc | 1,024 elements | 443.0 | 267.0 | 1.66× faster |
| logical not | 1,024 elements | 664.5 | 399.2 | 1.66× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| sqrt out | 512 elements | 450.0 | 270.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| Arguments: empty like shape | 512 × 3, float64 | 300.0 | 180.0 | 1.67× faster |
| Output reuse: exp | 8 × 3, float64 | 300.0 | 180.0 | 1.67× faster |
| Output reuse: trunc | 8 × 3, float64 | 250.0 | 150.0 | 1.67× faster |
| Output reuse: rint | 512 × 3, float64 | 450.0 | 270.0 | 1.67× faster |
| Output reuse: round | 512 × 3, float64 | 860.0 | 515.0 | 1.67× faster |
| Output reuse: minimum | 512 × 3, float64 | 890.0 | 530.0 | 1.68× faster |
| integer operator.greater equal | 1,024 elements, int64 | 441.6 | 262.4 | 1.68× faster |
| var | 3 elements | 4,598.5 | 2,732.0 | 1.68× faster |
| Output reuse: radians | 8 × 3, float64 | 270.0 | 160.0 | 1.69× faster |
| floor divide | 3 elements | 275.5 | 163.1 | 1.69× faster |
| integer add | 3 elements, int64 | 247.1 | 146.2 | 1.69× faster |
| Output reuse: clip | 512 × 3, float64 | 2,250.0 | 1,330.0 | 1.69× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,300.0 | 1.69× faster |
| Output reuse: maximum | 512 × 3, float64 | 900.0 | 530.0 | 1.70× faster |
| integer operator.less | 1,024 elements, int64 | 446.3 | 262.8 | 1.70× faster |
| var | 1,024 elements | 5,506.5 | 3,234.0 | 1.70× faster |
| integer operator.equal | 1,024 elements, int64 | 446.3 | 260.7 | 1.71× faster |
| integer operator.less equal | 1,024 elements, int64 | 447.4 | 261.1 | 1.71× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 700.0 | 1.71× faster |
| Arguments: transpose axes | 512 × 3, float64 | 360.0 | 210.0 | 1.71× faster |
| fabs | 3 elements | 256.5 | 149.5 | 1.72× faster |
| empty | 1,024 elements | 141.5 | 82.4 | 1.72× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,290.0 | 750.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 1,800.0 | 1.72× faster |
| integer minimum | 1,024 elements, int64 | 509.2 | 295.6 | 1.72× faster |
| empty like | 3 elements | 206.0 | 119.5 | 1.72× faster |
| integer operator.greater | 1,024 elements, int64 | 449.5 | 260.6 | 1.72× faster |
| integer maximum | 1,024 elements, int64 | 511.1 | 295.5 | 1.73× faster |
| ones | 1,024 elements | 712.4 | 411.8 | 1.73× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 1,500.0 | 1.73× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,500.0 | 1.73× faster |
| where(condition): 1d | 8 elements | 260.0 | 150.0 | 1.73× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,550.0 | 5,500.0 | 1.74× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 12,800.0 | 7,350.0 | 1.74× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 12,800.0 | 7,350.0 | 1.74× faster |
| array | 3 elements | 220.7 | 126.6 | 1.74× faster |
| left shift | 3 elements | 248.6 | 142.5 | 1.74× faster |
| deg2rad | 3 elements | 229.3 | 131.4 | 1.75× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,250.0 | 5,300.0 | 1.75× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,100.0 | 7,500.0 | 1.75× faster |
| fmax | 3 elements | 286.5 | 164.0 | 1.75× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,150.0 | 1,800.0 | 1.75× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 700.0 | 400.0 | 1.75× faster |
| Arguments: fromiter count | 8 Python integers | 490.0 | 280.0 | 1.75× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 700.0 | 399.9 | 1.75× faster |
| rad2deg | 3 elements | 228.8 | 130.4 | 1.75× faster |
| fromiter | 3 elements | 379.0 | 216.0 | 1.75× faster |
| degrees | 3 elements | 228.8 | 130.3 | 1.76× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,530.0 | 870.0 | 1.76× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,200.0 | 7,500.0 | 1.76× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,250.0 | 1.76× faster |
| integer floor divide | 3 elements, int64 | 247.2 | 140.4 | 1.76× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,000.0 | 1,700.0 | 1.76× faster |
| Output reuse: log2 | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| Output reuse: amax | 512 × 3, float64 | 9,285.0 | 5,260.0 | 1.77× faster |
| fmin | 3 elements | 288.0 | 163.0 | 1.77× faster |
| integer subtract | 3 elements, int64 | 246.1 | 138.8 | 1.77× faster |
| arcsinh | 3 elements | 262.0 | 147.5 | 1.78× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,800.0 | 7,200.0 | 1.78× faster |
| Output reuse: expm1 | 8 × 3, float64 | 320.0 | 180.0 | 1.78× faster |
| Output reuse: tan | 512 × 3, float64 | 4,560.0 | 2,560.0 | 1.78× faster |
| right shift | 3 elements | 249.3 | 139.8 | 1.78× faster |
| Arguments: searchsorted right | 512 elements | 660.0 | 370.0 | 1.78× faster |
| atleast 1d | 3 elements | 227.5 | 127.5 | 1.78× faster |
| atleast 1d | 1,024 elements | 228.0 | 127.5 | 1.79× faster |
| Output reuse: divide | 512 × 3, float64 | 680.0 | 380.0 | 1.79× faster |
| radians | 3 elements | 231.3 | 129.0 | 1.79× faster |
| Array protocol: unpickle | 3 int64 elements | 1,931.8 | 1,075.0 | 1.80× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| Arguments: transpose axes | 8 × 3, float64 | 360.0 | 200.0 | 1.80× faster |
| Output reuse: log1p | 8 × 3, float64 | 360.0 | 200.0 | 1.80× faster |
| Output reuse: floor | 512 × 3, float64 | 450.0 | 250.0 | 1.80× faster |
| Output reuse: ceil | 512 × 3, float64 | 450.0 | 250.0 | 1.80× faster |
| floor divide | 1,024 elements | 7,525.6 | 4,171.7 | 1.80× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,000.0 | 7,200.0 | 1.81× faster |
| integer multiply | 3 elements, int64 | 247.1 | 136.3 | 1.81× faster |
| size | 1,024 elements | 180.5 | 99.5 | 1.81× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,800.0 | 7,050.0 | 1.82× faster |
| integer subtract | 1,024 elements, int64 | 466.5 | 256.8 | 1.82× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,000.0 | 1,650.0 | 1.82× faster |
| Array method: copy | 3 elements | 164.0 | 90.2 | 1.82× faster |
| isfinite | 1,024 elements | 415.5 | 228.5 | 1.82× faster |
| arctan | 3 elements | 261.0 | 143.5 | 1.82× faster |
| Array method: prod | 1,024 elements | 1,685.5 | 926.5 | 1.82× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,100.0 | 7,200.0 | 1.82× faster |
| Array method: flatten | 3 elements | 165.2 | 90.6 | 1.82× faster |
| bitwise and | 1,024 elements | 472.2 | 258.9 | 1.82× faster |
| copysign | 1,024 elements | 711.0 | 389.0 | 1.83× faster |
| bitwise or | 3 elements | 247.5 | 135.3 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,100.0 | 600.0 | 1.83× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 330.0 | 180.0 | 1.83× faster |
| Output reuse: arctan | 8 × 3, float64 | 330.0 | 180.0 | 1.83× faster |
| sinh | 3 elements | 268.5 | 146.0 | 1.84× faster |
| Output reuse: arcsin | 8 × 3, float64 | 350.0 | 190.0 | 1.84× faster |
| add | 1,024 elements | 488.1 | 264.9 | 1.84× faster |
| bitwise and | 3 elements | 247.8 | 134.3 | 1.85× faster |
| flip | 3 elements | 346.0 | 187.5 | 1.85× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,200.0 | 650.0 | 1.85× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 650.0 | 1.85× faster |
| size | 3 elements | 181.0 | 98.0 | 1.85× faster |
| fmin.different | 3 elements | 257.0 | 139.0 | 1.85× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,500.0 | 1,350.0 | 1.85× faster |
| bitwise xor | 1,024 elements | 474.5 | 256.0 | 1.85× faster |
| integer power | 3 elements, int64 | 246.3 | 132.7 | 1.86× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 1,400.0 | 1.86× faster |
| integer pow | 3 elements, int64 | 246.3 | 132.6 | 1.86× faster |
| rint | 3 elements | 249.5 | 134.0 | 1.86× faster |
| bitwise or | 1,024 elements | 476.6 | 255.5 | 1.87× faster |
| Output reuse: less equal | 512 × 3, float64 | 765.0 | 410.0 | 1.87× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 560.0 | 300.0 | 1.87× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,515.0 | 810.0 | 1.87× faster |
| square | 1,024 elements | 441.5 | 236.0 | 1.87× faster |
| integer remainder | 3 elements, int64 | 247.3 | 132.1 | 1.87× faster |
| flip | 1,024 elements | 347.5 | 185.5 | 1.87× faster |
| Output reuse: abs | 512 × 3, float64 | 450.0 | 240.0 | 1.88× faster |
| Output reuse: negative | 512 × 3, float64 | 450.0 | 240.0 | 1.88× faster |
| Output reuse: amin | 512 × 3, float64 | 9,310.0 | 4,965.0 | 1.88× faster |
| Output reuse: equal | 512 × 3, float64 | 770.0 | 410.0 | 1.88× faster |
| Output reuse: less | 512 × 3, float64 | 770.0 | 410.0 | 1.88× faster |
| Output reuse: greater equal | 512 × 3, float64 | 770.0 | 410.0 | 1.88× faster |
| Array method: copy | 1,024 elements | 336.5 | 179.1 | 1.88× faster |
| full | 1,024 elements | 660.5 | 351.5 | 1.88× faster |
| integer less | 3 elements, int64 | 247.8 | 131.7 | 1.88× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 320.0 | 170.0 | 1.88× faster |
| Output reuse: log | 8 × 3, float64 | 320.0 | 170.0 | 1.88× faster |
| unique: return counts | 512 elements | 7,230.0 | 3,840.0 | 1.88× faster |
| integer mod | 3 elements, int64 | 247.9 | 131.6 | 1.88× faster |
| bitwise xor | 3 elements | 250.9 | 133.1 | 1.89× faster |
| arcsin | 3 elements | 263.0 | 139.5 | 1.89× faster |
| integer less equal | 3 elements, int64 | 247.3 | 131.1 | 1.89× faster |
| in-place floor divide | 1,024 elements | 1,700.0 | 900.0 | 1.89× faster |
| subtract | 1,024 elements | 485.4 | 256.9 | 1.89× faster |
| nanmax | 1,024 elements, finite/NaN | 1,740.0 | 920.5 | 1.89× faster |
| not equal | 1,024 elements | 587.9 | 310.7 | 1.89× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,650.0 | 1,400.0 | 1.89× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,420.0 | 750.0 | 1.89× faster |
| integer equal | 3 elements, int64 | 247.8 | 130.8 | 1.89× faster |
| Output reuse: sinh | 8 × 3, float64 | 360.0 | 190.0 | 1.89× faster |
| Arguments: sort descending | 512 × 3, float64 | 8,320.0 | 4,390.0 | 1.90× faster |
| log10 | 3 elements | 265.5 | 140.0 | 1.90× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 950.0 | 500.0 | 1.90× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 950.0 | 500.0 | 1.90× faster |
| integer not equal | 3 elements, int64 | 248.4 | 130.7 | 1.90× faster |
| Output reuse: not equal | 512 × 3, float64 | 780.0 | 410.0 | 1.90× faster |
| Output reuse: greater | 512 × 3, float64 | 780.0 | 410.0 | 1.90× faster |
| 3D vector component-wise division | pre-existing rows | 256.8 | 134.9 | 1.90× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| logical xor | 3 elements | 251.4 | 131.5 | 1.91× faster |
| integer greater | 3 elements, int64 | 251.1 | 131.3 | 1.91× faster |
| where(condition): 2d | 8 × 2 | 450.0 | 235.0 | 1.91× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 900.0 | 470.0 | 1.91× faster |
| multiply | 1,024 elements | 494.1 | 257.9 | 1.92× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| Arguments: astype dtype | 8 × 3, float64 | 230.0 | 120.0 | 1.92× faster |
| integer greater equal | 3 elements, int64 | 251.0 | 130.6 | 1.92× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 750.0 | 390.0 | 1.92× faster |
| expm1 | 3 elements | 263.0 | 136.5 | 1.93× faster |
| log1p | 3 elements | 266.0 | 138.0 | 1.93× faster |
| Output reuse: power | 512 × 3, float64 | 10,120.0 | 5,250.0 | 1.93× faster |
| frombuffer | 3 elements | 165.0 | 85.5 | 1.93× faster |
| signbit | 1,024 elements | 403.5 | 208.5 | 1.94× faster |
| frombuffer | 1,024 elements | 165.5 | 85.5 | 1.94× faster |
| exp | 3 elements | 257.0 | 132.5 | 1.94× faster |
| Output reuse: log10 | 8 × 3, float64 | 350.0 | 180.0 | 1.94× faster |
| 2D vector component-wise division | pre-existing rows | 257.3 | 132.2 | 1.95× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,450.0 | 2,800.0 | 1.95× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,450.0 | 2,800.0 | 1.95× faster |
| not equal | 3 elements | 254.6 | 130.8 | 1.95× faster |
| equal | 3 elements | 255.6 | 130.7 | 1.96× faster |
| arctan2 | 3 elements | 267.6 | 136.8 | 1.96× faster |
| Output reuse: invert | 512 × 3, int64 | 460.0 | 235.0 | 1.96× faster |
| greater | 3 elements | 258.1 | 131.8 | 1.96× faster |
| divmod | 1,024 elements | 7,897.6 | 4,030.8 | 1.96× faster |
| Array method: astype | 3 elements | 202.3 | 103.2 | 1.96× faster |
| Output reuse: logical not | 8 × 3, float64 | 255.0 | 130.0 | 1.96× faster |
| less equal | 3 elements | 256.4 | 130.7 | 1.96× faster |
| nanmin | 1,024 elements, finite/NaN | 1,811.0 | 923.0 | 1.96× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,750.0 | 1,400.0 | 1.96× faster |
| Array method: flatten | 1,024 elements | 352.7 | 179.4 | 1.97× faster |
| Output reuse: floor divide | 8 × 3, float64 | 610.0 | 310.0 | 1.97× faster |
| isscalar | 3 elements | 438.0 | 222.5 | 1.97× faster |
| log2 | 3 elements | 258.0 | 131.0 | 1.97× faster |
| Output reuse: copysign | 512 × 3, float64 | 950.0 | 480.0 | 1.98× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 483.5 | 243.2 | 1.99× faster |
| log | 3 elements | 257.5 | 129.5 | 1.99× faster |
| isscalar | 1,024 elements | 441.0 | 221.5 | 1.99× faster |
| less | 3 elements | 260.8 | 130.7 | 2.00× faster |
| logical and | 1,024 elements | 1,003.7 | 503.0 | 2.00× faster |
| isinf | 3 elements | 258.5 | 129.5 | 2.00× faster |
| greater equal | 3 elements | 260.5 | 130.4 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 600.0 | 300.0 | 2.00× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,000.0 | 3,000.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,400.0 | 2,700.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,250.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,200.0 | 5,100.0 | 2.00× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 450.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 450.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 300.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 300.0 | 2.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 300.0 | 2.00× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,750.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 300.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 500.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 400.0 | 200.0 | 2.00× faster |
| Arguments: bincount weights | 8 elements | 360.0 | 180.0 | 2.00× faster |
| Output reuse: concatenate | 8 × 3, float64 | 560.0 | 280.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 299.9 | 2.00× faster |
| signbit | 3 elements | 261.5 | 130.5 | 2.00× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 486.1 | 242.0 | 2.01× faster |
| isfinite | 3 elements | 261.0 | 129.5 | 2.02× faster |
| logical or | 3 elements | 258.0 | 128.0 | 2.02× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,570.0 | 1,770.0 | 2.02× faster |
| operator.xor | 1,024 elements | 486.8 | 241.2 | 2.02× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 8,500.0 | 4,200.0 | 2.02× faster |
| right shift | 1,024 elements | 528.5 | 261.1 | 2.02× faster |
| operator.divmod | 3 elements | 557.1 | 275.1 | 2.03× faster |
| integer operator.subtract | 1,024 elements, int64 | 492.8 | 243.2 | 2.03× faster |
| diagonal | 32 × 32 | 454.0 | 223.5 | 2.03× faster |
| round.decimals | 3 elements | 1,403.0 | 690.5 | 2.03× faster |
| isnan | 3 elements | 261.5 | 128.5 | 2.04× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,500.0 | 2,700.0 | 2.04× faster |
| Array protocol: pickle | 3 int64 elements | 3,101.8 | 1,519.4 | 2.04× faster |
| sqrt out | 8 elements | 245.0 | 120.0 | 2.04× faster |
| rint | 1,024 elements | 441.0 | 216.0 | 2.04× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,600.0 | 4,700.0 | 2.04× faster |
| integer operator.add | 3 elements, int64 | 258.7 | 126.4 | 2.05× faster |
| integer multiply | 1,024 elements, int64 | 770.7 | 375.6 | 2.05× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,850.0 | 4,800.0 | 2.05× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,500.0 | 5,100.0 | 2.06× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,200.0 | 4,950.0 | 2.06× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 6,800.0 | 3,300.0 | 2.06× faster |
| Output reuse: tan | 8 × 3, float64 | 330.0 | 160.0 | 2.06× faster |
| full like | 1,024 elements | 818.0 | 396.0 | 2.07× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 1,500.0 | 2.07× faster |
| operator.left shift | 3 elements | 261.1 | 126.1 | 2.07× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,900.0 | 1,400.0 | 2.07× faster |
| Output reuse: cos | 8 × 3, float64 | 290.0 | 140.0 | 2.07× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11,300.0 | 5,450.0 | 2.07× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,170.0 | 3,940.0 | 2.07× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 8,300.0 | 4,000.0 | 2.08× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| Output reuse: fmax | 512 × 3, float64 | 810.0 | 390.0 | 2.08× faster |
| left shift | 1,024 elements | 504.3 | 242.8 | 2.08× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 800.0 | 385.0 | 2.08× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 6,450.0 | 3,100.0 | 2.08× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,350.0 | 1,610.0 | 2.08× faster |
| operator.floordiv | 3 elements | 261.0 | 125.4 | 2.08× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| Output reuse: negative | 8 × 3, float64 | 250.0 | 120.0 | 2.08× faster |
| Output reuse: positive | 8 × 3, float64 | 250.0 | 120.0 | 2.08× faster |
| Output reuse: sqrt | 8 × 3, float64 | 250.0 | 120.0 | 2.08× faster |
| Output reuse: floor | 8 × 3, float64 | 250.0 | 120.0 | 2.08× faster |
| Output reuse: rint | 8 × 3, float64 | 250.0 | 120.0 | 2.08× faster |
| Output reuse: invert | 8 × 3, int64 | 250.0 | 120.0 | 2.08× faster |
| bincount | 3 elements | 273.0 | 131.0 | 2.08× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,800.0 | 4,700.0 | 2.09× faster |
| Output reuse: arccos | 512 × 3, float64 | 5,490.0 | 2,630.0 | 2.09× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,050.0 | 2.10× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,050.0 | 2.10× faster |
| linspace: dtype=float64 | 512 samples | 3,270.0 | 1,560.0 | 2.10× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,700.0 | 5,100.0 | 2.10× faster |
| Output reuse: divmod | 512 × 3, float64 | 12,780.0 | 6,090.0 | 2.10× faster |
| shape | 3 elements | 165.0 | 78.5 | 2.10× faster |
| shape | 1,024 elements | 165.0 | 78.5 | 2.10× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 820.0 | 390.0 | 2.10× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 400.0 | 190.0 | 2.11× faster |
| Output reuse: sign | 512 × 3, float64 | 990.0 | 470.0 | 2.11× faster |
| diagonal | 1 × 3 | 472.0 | 224.0 | 2.11× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,700.0 | 4,600.0 | 2.11× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 11,600.0 | 5,500.0 | 2.11× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,900.0 | 900.0 | 2.11× faster |
| Output reuse: vecdot | 8 × 3, float64 | 570.0 | 270.0 | 2.11× faster |
| operator.right shift | 3 elements | 263.2 | 124.5 | 2.11× faster |
| repeat | 1,024 elements | 1,717.5 | 811.5 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 800.0 | 2.12× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 8,500.0 | 4,000.0 | 2.12× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 850.0 | 400.0 | 2.12× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 850.0 | 400.0 | 2.12× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 850.0 | 400.0 | 2.12× faster |
| Output reuse: abs | 8 × 3, float64 | 255.0 | 120.0 | 2.12× faster |
| greater | 1,024 elements | 585.6 | 275.2 | 2.13× faster |
| integer divmod | 3 elements, int64 | 548.7 | 257.8 | 2.13× faster |
| copysign | 3 elements | 271.5 | 127.5 | 2.13× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 8,200.0 | 3,850.0 | 2.13× faster |
| Output reuse: fmin | 512 × 3, float64 | 810.0 | 380.0 | 2.13× faster |
| less equal | 1,024 elements | 585.2 | 274.5 | 2.13× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 320.0 | 150.0 | 2.13× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 241.0 | 112.8 | 2.14× faster |
| Output reuse: floor divide | 512 × 3, float64 | 12,520.0 | 5,850.0 | 2.14× faster |
| integer operator.subtract | 3 elements, int64 | 260.3 | 121.6 | 2.14× faster |
| equal | 1,024 elements | 587.3 | 274.3 | 2.14× faster |
| logical and | 3 elements | 257.8 | 120.4 | 2.14× faster |
| ones like | 1,024 elements | 941.5 | 439.5 | 2.14× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 1,400.0 | 2.14× faster |
| greater equal | 1,024 elements | 587.1 | 273.7 | 2.15× faster |
| expm1 | 1,024 elements | 2,947.5 | 1,373.0 | 2.15× faster |
| integer operator.multiply | 3 elements, int64 | 260.0 | 121.0 | 2.15× faster |
| operator.right shift | 1,024 elements | 541.8 | 251.8 | 2.15× faster |
| Output reuse: exp | 512 × 3, float64 | 3,230.0 | 1,500.0 | 2.15× faster |
| less | 1,024 elements | 590.4 | 274.0 | 2.15× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,250.0 | 580.0 | 2.16× faster |
| copy | 1,024 elements | 506.0 | 234.5 | 2.16× faster |
| Output reuse: power | 8 × 3, float64 | 540.0 | 250.0 | 2.16× faster |
| tan | 1,024 elements | 3,704.0 | 1,714.8 | 2.16× faster |
| hypot | 3 elements | 250.7 | 115.9 | 2.16× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 650.0 | 300.0 | 2.17× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 650.0 | 300.0 | 2.17× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 650.0 | 300.0 | 2.17× faster |
| Output reuse: sign | 8 × 3, float64 | 260.0 | 120.0 | 2.17× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 650.0 | 299.9 | 2.17× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,930.0 | 890.0 | 2.17× faster |
| where(condition): 1d | 512 elements | 1,130.0 | 520.0 | 2.17× faster |
| Output reuse: ceil | 8 × 3, float64 | 250.0 | 115.0 | 2.17× faster |
| Array method: max | 1,024 elements | 491.2 | 225.9 | 2.17× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,050.0 | 1,400.0 | 2.18× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,940.0 | 890.0 | 2.18× faster |
| integer operator.multiply | 1,024 elements, int64 | 787.3 | 360.4 | 2.18× faster |
| integer operator.remainder | 3 elements, int64 | 261.5 | 119.6 | 2.19× faster |
| result type | 3 elements | 143.6 | 65.5 | 2.19× faster |
| exp | 1,024 elements | 2,299.0 | 1,048.5 | 2.19× faster |
| Output reuse: arccos | 8 × 3, float64 | 340.0 | 155.0 | 2.19× faster |
| integer operator.power | 3 elements, int64 | 259.4 | 118.2 | 2.19× faster |
| Array method: min | 1,024 elements | 491.3 | 223.8 | 2.20× faster |
| result type | 1,024 elements | 143.8 | 65.5 | 2.20× faster |
| integer operator.bitwise or | 3 elements, int64 | 261.9 | 119.2 | 2.20× faster |
| around.decimals | 3 elements | 1,438.5 | 654.0 | 2.20× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,000.0 | 2.20× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 330.0 | 150.0 | 2.20× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,400.0 | 2,900.0 | 2.21× faster |
| integer operator.bitwise and | 3 elements, int64 | 262.5 | 118.9 | 2.21× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,550.0 | 700.0 | 2.21× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 620.0 | 280.0 | 2.21× faster |
| Output reuse: add | 512 × 3, float64 | 620.0 | 280.0 | 2.21× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 450.0 | 2.22× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,000.0 | 450.0 | 2.22× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,000.0 | 900.0 | 2.22× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,000.0 | 450.0 | 2.22× faster |
| squeeze | 1 × 16 × 64 | 239.0 | 107.5 | 2.22× faster |
| operator.xor | 3 elements | 263.6 | 118.2 | 2.23× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,900.0 | 1,300.0 | 2.23× faster |
| operator.left shift | 1,024 elements | 521.7 | 233.5 | 2.23× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,410.0 | 1,970.0 | 2.24× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 560.0 | 250.0 | 2.24× faster |
| invert | 3 elements | 226.3 | 100.7 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 899.9 | 400.0 | 2.25× faster |
| variable-count repeat | 8 elements, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 800.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 800.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 800.0 | 2.25× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| Output reuse: multiply | 512 × 3, float64 | 630.0 | 280.0 | 2.25× faster |
| integer add | 1,024 elements, int64 | 476.4 | 211.7 | 2.25× faster |
| integer negative | 1,024 elements, int64 | 408.9 | 181.5 | 2.25× faster |
| arctan | 1,024 elements | 3,571.5 | 1,584.0 | 2.25× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,015.0 | 450.0 | 2.26× faster |
| copy | 3 elements | 312.5 | 138.5 | 2.26× faster |
| integer positive | 1,024 elements, int64 | 414.2 | 183.4 | 2.26× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,190.0 | 2,290.0 | 2.27× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,020.0 | 450.0 | 2.27× faster |
| integer abs | 1,024 elements, int64 | 419.3 | 184.8 | 2.27× faster |
| concatenate | 3 elements | 417.5 | 184.0 | 2.27× faster |
| bitwise not | 3 elements | 227.9 | 100.4 | 2.27× faster |
| bool | scalar 1,024 | 179.5 | 79.0 | 2.27× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,100.0 | 2.27× faster |
| Output reuse: signbit | 8 × 3, float64 | 250.0 | 110.0 | 2.27× faster |
| integer operator.equal | 3 elements, int64 | 263.4 | 115.7 | 2.28× faster |
| sin | 3 elements | 239.2 | 105.0 | 2.28× faster |
| bitwise invert | 3 elements | 228.7 | 100.3 | 2.28× faster |
| arccos | 3 elements | 237.5 | 104.1 | 2.28× faster |
| integer operator.not equal | 3 elements, int64 | 264.7 | 116.0 | 2.28× faster |
| integer operator.less equal | 3 elements, int64 | 263.7 | 115.5 | 2.28× faster |
| integer operator.less | 3 elements, int64 | 264.8 | 115.9 | 2.28× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,600.0 | 700.0 | 2.29× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 350.0 | 2.29× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 350.0 | 2.29× faster |
| Output reuse: sin | 8 × 3, float64 | 320.0 | 140.0 | 2.29× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 699.9 | 2.29× faster |
| integer absolute | 1,024 elements, int64 | 423.3 | 185.1 | 2.29× faster |
| Output reuse: cos | 512 × 3, float64 | 4,170.0 | 1,820.0 | 2.29× faster |
| integer positive | 3 elements, int64 | 227.3 | 99.2 | 2.29× faster |
| integer operator.greater equal | 3 elements, int64 | 266.0 | 116.0 | 2.29× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,900.0 | 1,700.0 | 2.29× faster |
| Output reuse: subtract | 512 × 3, float64 | 620.0 | 270.0 | 2.30× faster |
| bool | scalar 3 | 181.5 | 79.0 | 2.30× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,800.0 | 1,650.0 | 2.30× faster |
| tan | 3 elements | 238.2 | 103.4 | 2.30× faster |
| ceil | 1,024 elements | 417.5 | 181.0 | 2.31× faster |
| count nonzero | 3 elements | 218.0 | 94.5 | 2.31× faster |
| invert | 1,024 elements | 417.1 | 180.8 | 2.31× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,000.0 | 5,200.0 | 2.31× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,000.0 | 1,300.0 | 2.31× faster |
| floor | 1,024 elements | 413.4 | 179.0 | 2.31× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 970.0 | 420.0 | 2.31× faster |
| Arguments: interp period | 512 elements | 10,795.0 | 4,670.0 | 2.31× faster |
| cos | 1,024 elements | 2,833.1 | 1,225.6 | 2.31× faster |
| Output reuse: isfinite | 8 × 3, float64 | 255.0 | 110.0 | 2.32× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,300.0 | 5,300.0 | 2.32× faster |
| logical not | 3 elements | 230.5 | 99.3 | 2.32× faster |
| atleast 2d | 3 elements | 396.0 | 170.5 | 2.32× faster |
| cos | 3 elements | 233.7 | 100.6 | 2.32× faster |
| linspace: retstep=True | 512 samples | 3,020.0 | 1,300.0 | 2.32× faster |
| integer operator.greater | 3 elements, int64 | 268.1 | 115.4 | 2.32× faster |
| bitwise invert | 1,024 elements | 420.3 | 180.7 | 2.33× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 699.9 | 300.0 | 2.33× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 699.9 | 300.0 | 2.33× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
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
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 700.0 | 300.0 | 2.33× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 700.0 | 300.0 | 2.33× faster |
| Output reuse: fabs | 8 × 3, float64 | 280.0 | 120.0 | 2.33× faster |
| integer negative | 3 elements, int64 | 232.2 | 99.3 | 2.34× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,250.0 | 6,500.0 | 2.35× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 11,500.0 | 4,900.0 | 2.35× faster |
| integer minimum | 3 elements, int64 | 247.4 | 105.3 | 2.35× faster |
| bitwise not | 1,024 elements | 425.3 | 180.8 | 2.35× faster |
| integer maximum | 3 elements, int64 | 248.4 | 105.5 | 2.35× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,550.0 | 6,600.0 | 2.36× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| integer absolute | 3 elements, int64 | 229.4 | 97.3 | 2.36× faster |
| integer abs | 3 elements, int64 | 229.7 | 97.4 | 2.36× faster |
| minimum | 3 elements | 253.4 | 107.4 | 2.36× faster |
| positive | 3 elements | 234.7 | 99.4 | 2.36× faster |
| indices | 32 × 32 | 2,325.0 | 984.0 | 2.36× faster |
| integer operator.add | 1,024 elements, int64 | 483.0 | 204.4 | 2.36× faster |
| Arguments: tobytes order | 8 × 3, float64 | 260.0 | 110.0 | 2.36× faster |
| Output reuse: isnan | 8 × 3, float64 | 260.0 | 110.0 | 2.36× faster |
| Output reuse: isinf | 8 × 3, float64 | 260.0 | 110.0 | 2.36× faster |
| atleast 2d | 1,024 elements | 398.0 | 168.0 | 2.37× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,150.0 | 4,700.0 | 2.37× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,550.0 | 6,550.0 | 2.37× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,200.0 | 6,400.0 | 2.38× faster |
| Output reuse: subtract | 8 × 3, float64 | 380.0 | 160.0 | 2.38× faster |
| Output reuse: divide | 8 × 3, float64 | 380.0 | 160.0 | 2.38× faster |
| maximum | 3 elements | 254.0 | 106.9 | 2.38× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,450.0 | 6,500.0 | 2.38× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,505.0 | 5,260.0 | 2.38× faster |
| concatenate | 1,024 elements | 860.5 | 361.5 | 2.38× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,050.0 | 2.38× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,250.0 | 6,400.0 | 2.38× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 370.0 | 155.0 | 2.39× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,300.0 | 6,400.0 | 2.39× faster |
| Array method: all | 1,024 elements | 1,124.3 | 469.2 | 2.40× faster |
| integer operator.negative | 1,024 elements, int64 | 421.7 | 175.8 | 2.40× faster |
| prod | 1,024 elements | 2,158.0 | 899.5 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 600.0 | 250.0 | 2.40× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 250.0 | 2.40× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,000.0 | 2.40× faster |
| integer operator.absolute | 1,024 elements, int64 | 426.5 | 177.6 | 2.40× faster |
| integer operator.positive | 1,024 elements, int64 | 422.0 | 175.2 | 2.41× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,700.0 | 6,500.0 | 2.42× faster |
| arccos | 1,024 elements | 4,256.9 | 1,762.3 | 2.42× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| sign | 3 elements | 235.7 | 97.5 | 2.42× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 700.0 | 2.43× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 700.0 | 2.43× faster |
| Output reuse: sum | 512 × 3, float64 | 4,040.0 | 1,660.0 | 2.43× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 390.0 | 160.0 | 2.44× faster |
| Output reuse: add | 8 × 3, float64 | 390.0 | 160.0 | 2.44× faster |
| Output reuse: multiply | 8 × 3, float64 | 390.0 | 160.0 | 2.44× faster |
| Output reuse: fmax | 8 × 3, float64 | 390.0 | 160.0 | 2.44× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,250.0 | 920.0 | 2.45× faster |
| reshape | 1,024 elements | 446.5 | 182.5 | 2.45× faster |
| arcsin | 1,024 elements | 4,217.0 | 1,722.0 | 2.45× faster |
| Arguments: index range | 512 × 3, float64 | 17,150.0 | 7,000.0 | 2.45× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 20,950.0 | 8,550.0 | 2.45× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,100.0 | 2.45× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,400.0 | 2,600.0 | 2.46× faster |
| Output reuse: left shift | 512 × 3, int64 | 665.0 | 270.0 | 2.46× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,160.0 | 2,500.0 | 2.46× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 395.0 | 160.0 | 2.47× faster |
| linspace: dtype=bool | 512 samples | 3,730.0 | 1,510.0 | 2.47× faster |
| isclose | 1,024 elements | 10,665.0 | 4,296.0 | 2.48× faster |
| arange | 1,024 elements | 448.1 | 180.4 | 2.48× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 999.9 | 400.0 | 2.50× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,500.0 | 2,200.0 | 2.50× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,500.0 | 2,200.0 | 2.50× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 300.0 | 2.50× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 300.0 | 2.50× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 300.0 | 2.50× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,500.0 | 1,400.0 | 2.50× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 750.0 | 300.0 | 2.50× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 500.0 | 200.0 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 500.0 | 200.0 | 2.50× faster |
| in-place floor divide | 3 elements | 500.0 | 200.0 | 2.50× faster |
| in-place mod | 3 elements | 500.0 | 200.0 | 2.50× faster |
| in-place bitwise or | 3 elements | 500.0 | 200.0 | 2.50× faster |
| unravel index | 3 elements | 504.0 | 201.0 | 2.51× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,500.0 | 995.0 | 2.51× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 9,300.0 | 3,700.0 | 2.51× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,400.0 | 1,350.0 | 2.52× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,550.0 | 2,200.0 | 2.52× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,100.0 | 3,600.0 | 2.53× faster |
| where | 1,024 elements | 1,103.9 | 435.8 | 2.53× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,300.0 | 2.54× faster |
| Output reuse: remainder | 8 × 3, float64 | 610.0 | 240.0 | 2.54× faster |
| take | 1,024 elements | 2,434.5 | 957.5 | 2.54× faster |
| column stack | 1,024 elements | 2,239.0 | 880.5 | 2.54× faster |
| mod | 1,024 elements | 7,537.6 | 2,962.9 | 2.54× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,600.0 | 2,200.0 | 2.55× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,800.0 | 1,100.0 | 2.55× faster |
| remainder | 1,024 elements | 7,537.6 | 2,959.8 | 2.55× faster |
| transpose | 1 × 3 | 276.5 | 108.5 | 2.55× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,020.0 | 400.0 | 2.55× faster |
| 2D vector absolute value | pre-existing rows | 236.7 | 92.8 | 2.55× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 900.0 | 2.56× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 900.0 | 2.56× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 900.0 | 2.56× faster |
| sqrt | 3 elements | 226.8 | 88.7 | 2.56× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,100.0 | 3,950.0 | 2.56× faster |
| normalize | 1,024 elements | 1,888.8 | 737.2 | 2.56× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 899.9 | 350.0 | 2.57× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 670.0 | 260.0 | 2.58× faster |
| Output reuse: right shift | 512 × 3, int64 | 670.0 | 260.0 | 2.58× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,800.0 | 3,800.0 | 2.58× faster |
| 3D vector absolute value | pre-existing rows | 237.4 | 92.0 | 2.58× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,100.0 | 3,900.0 | 2.59× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 303.0 | 117.0 | 2.59× faster |
| integer operator.invert | 1,024 elements, int64 | 435.7 | 168.0 | 2.59× faster |
| outer | 1,024 elements | 7,125.0 | 2,741.5 | 2.60× faster |
| absolute | 3 elements | 237.9 | 91.5 | 2.60× faster |
| abs | 3 elements | 238.0 | 91.5 | 2.60× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,450.0 | 4,400.0 | 2.60× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,200.0 | 4,300.0 | 2.60× faster |
| linspace: dtype=int64 | 512 samples | 4,065.0 | 1,560.0 | 2.61× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,400.0 | 1,300.0 | 2.62× faster |
| logical or | 1,024 elements | 1,008.0 | 385.3 | 2.62× faster |
| Arguments: reshape copy | 512 × 3, float64 | 970.0 | 370.0 | 2.62× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,550.0 | 4,400.0 | 2.62× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,150.0 | 1,200.0 | 2.62× faster |
| Arguments: tobytes order | 512 × 3, float64 | 945.0 | 360.0 | 2.62× faster |
| Output reuse: round | 8 × 3, float64 | 630.0 | 240.0 | 2.62× faster |
| nonzero | 3 elements | 378.0 | 144.0 | 2.62× faster |
| linspace: array endpoints, axis=1 | 512 samples | 11,815.0 | 4,500.0 | 2.63× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,000.0 | 1,900.0 | 2.63× faster |
| Output reuse: sin | 512 × 3, float64 | 4,530.0 | 1,720.0 | 2.63× faster |
| negative | 3 elements | 235.6 | 89.4 | 2.64× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 660.0 | 250.0 | 2.64× faster |
| intp | scalar 1,024 | 198.0 | 75.0 | 2.64× faster |
| transpose | 16 × 64 | 286.5 | 108.5 | 2.64× faster |
| logical xor | 1,024 elements | 909.0 | 344.2 | 2.64× faster |
| reshape | 3 elements | 448.0 | 169.5 | 2.64× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,050.0 | 3,800.0 | 2.64× faster |
| intp | scalar 3 | 198.5 | 75.0 | 2.65× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,650.0 | 1,000.0 | 2.65× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 799.9 | 300.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 799.9 | 300.0 | 2.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 800.0 | 300.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 600.0 | 2.67× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,400.0 | 2,400.0 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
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
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,000.0 | 750.0 | 2.67× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 800.0 | 300.0 | 2.67× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 800.0 | 300.0 | 2.67× faster |
| in-place power | 1,024 elements | 800.0 | 300.0 | 2.67× faster |
| Output reuse: fmin | 8 × 3, float64 | 400.0 | 150.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 299.9 | 2.67× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,230.0 | 1,210.0 | 2.67× faster |
| int64 | scalar 1,024 | 200.5 | 75.0 | 2.67× faster |
| Array method: min | 3 elements | 375.6 | 140.4 | 2.68× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,250.0 | 4,200.0 | 2.68× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 15,000.0 | 5,600.0 | 2.68× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 670.0 | 250.0 | 2.68× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,900.0 | 2,200.0 | 2.68× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,150.0 | 800.0 | 2.69× faster |
| integer power | 1,024 elements, int64 | 1,303.3 | 484.1 | 2.69× faster |
| sinh | 1,024 elements | 4,925.5 | 1,825.5 | 2.70× faster |
| integer operator.negative | 3 elements, int64 | 241.8 | 89.6 | 2.70× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,290.0 | 2,700.0 | 2.70× faster |
| array equiv | 3 elements | 1,032.0 | 382.0 | 2.70× faster |
| Output reuse: sinh | 512 × 3, float64 | 7,165.0 | 2,650.0 | 2.70× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,100.0 | 4,100.0 | 2.71× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,500.0 | 2,400.0 | 2.71× faster |
| integer pow | 1,024 elements, int64 | 1,309.0 | 483.0 | 2.71× faster |
| ceil | 3 elements | 233.1 | 86.0 | 2.71× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 699.9 | 2.71× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 14,700.0 | 5,400.0 | 2.72× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,450.0 | 900.0 | 2.72× faster |
| floor | 3 elements | 233.7 | 85.8 | 2.72× faster |
| frombuffer.offset | 3 elements | 323.0 | 118.5 | 2.73× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,000.0 | 2,200.0 | 2.73× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,050.0 | 4,050.0 | 2.73× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,550.0 | 2,400.0 | 2.73× faster |
| integer operator.invert | 3 elements, int64 | 243.9 | 89.3 | 2.73× faster |
| frombuffer.offset | 1,024 elements | 325.5 | 119.0 | 2.74× faster |
| integer operator.positive | 3 elements, int64 | 241.3 | 88.1 | 2.74× faster |
| Array method: prod | 3 elements | 436.0 | 159.0 | 2.74× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,100.0 | 400.0 | 2.75× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,200.0 | 800.0 | 2.75× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 400.0 | 2.75× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 400.0 | 2.75× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 400.0 | 2.75× faster |
| Output reuse: copysign | 8 × 3, float64 | 385.0 | 140.0 | 2.75× faster |
| 3D vector unary plus | pre-existing rows | 242.1 | 88.0 | 2.75× faster |
| integer operator.power | 1,024 elements, int64 | 1,305.5 | 474.0 | 2.75× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,700.0 | 5,700.0 | 2.75× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,700.0 | 5,700.0 | 2.75× faster |
| 2D vector unary plus | pre-existing rows | 242.7 | 88.1 | 2.75× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,100.0 | 3,300.0 | 2.76× faster |
| empty like | 1,024 elements | 317.5 | 115.0 | 2.76× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,750.0 | 5,700.0 | 2.76× faster |
| integer operator.absolute | 3 elements, int64 | 241.1 | 87.2 | 2.76× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,500.0 | 5,600.0 | 2.77× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,500.0 | 5,600.0 | 2.77× faster |
| Array method: max | 3 elements | 388.7 | 140.4 | 2.77× faster |
| arange | 3 elements | 260.7 | 94.1 | 2.77× faster |
| Array method: sum | 1,024 elements | 567.5 | 204.8 | 2.77× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,100.0 | 2,200.0 | 2.77× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| int64 | scalar 3 | 208.5 | 75.0 | 2.78× faster |
| unravel index | 1,024 elements | 1,889.0 | 679.0 | 2.78× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,340.0 | 4,075.0 | 2.78× faster |
| Output reuse: minimum | 8 × 3, float64 | 390.0 | 140.0 | 2.79× faster |
| allclose | 1,024 elements | 11,757.0 | 4,214.5 | 2.79× faster |
| integer true divide | 1,024 elements, int64 | 1,722.2 | 617.3 | 2.79× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,500.0 | 5,550.0 | 2.79× faster |
| integer remainder | 1,024 elements, int64 | 1,398.9 | 500.6 | 2.79× faster |
| integer divide | 1,024 elements, int64 | 1,724.7 | 617.0 | 2.80× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,800.0 | 5,650.0 | 2.80× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 250.0 | 2.80× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,900.0 | 2,100.0 | 2.81× faster |
| linspace: endpoint=False | 512 samples | 2,810.0 | 1,000.0 | 2.81× faster |
| sum method: out | 8 × 4 × 3, float64 | 970.0 | 345.0 | 2.81× faster |
| integer mod | 1,024 elements, int64 | 1,397.5 | 497.0 | 2.81× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,700.0 | 3,800.0 | 2.82× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,700.0 | 3,800.0 | 2.82× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,200.0 | 2,200.0 | 2.82× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,800.0 | 1,700.0 | 2.82× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,500.0 | 2,300.0 | 2.83× faster |
| sign | 1,024 elements | 944.6 | 334.2 | 2.83× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,200.0 | 3,250.0 | 2.83× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 14,300.0 | 5,050.0 | 2.83× faster |
| variable-count repeat | 8 elements, float64, contiguous | 850.0 | 300.0 | 2.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 850.0 | 300.0 | 2.83× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 850.0 | 300.0 | 2.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 850.0 | 300.0 | 2.83× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,060.0 | 1,080.0 | 2.83× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 1,300.0 | 2.85× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 1,300.0 | 2.85× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,711.7 | 600.5 | 2.85× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,850.0 | 2,400.0 | 2.85× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,700.0 | 5,500.0 | 2.85× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,000.0 | 700.0 | 2.86× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,000.0 | 4,900.0 | 2.86× faster |
| Output reuse: maximum | 8 × 3, float64 | 400.0 | 140.0 | 2.86× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,411.3 | 493.9 | 2.86× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,350.0 | 820.0 | 2.87× faster |
| divmod | 3 elements | 562.3 | 195.7 | 2.87× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,900.0 | 2,400.0 | 2.88× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,265.0 | 4,610.0 | 2.88× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 503.6 | 175.0 | 2.88× faster |
| 2D vector addition | indexed row, tuple as right operand | 510.1 | 177.1 | 2.88× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,500.0 | 1,900.0 | 2.89× faster |
| array equiv | 1,024 elements | 1,504.5 | 519.5 | 2.90× faster |
| Output reuse: var | 512 × 3, float64 | 13,365.0 | 4,610.0 | 2.90× faster |
| sort | 1,024 elements, non-monotonic, repeated | 11,327.5 | 3,902.5 | 2.90× faster |
| Arguments: stack axis | 512 × 3, float64 | 7,170.0 | 2,470.0 | 2.90× faster |
| matmul | 1,024 elements | 910.3 | 313.1 | 2.91× faster |
| log2 | 1,024 elements | 3,127.0 | 1,075.5 | 2.91× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 550.0 | 2.91× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,400.0 | 2,200.0 | 2.91× faster |
| fliplr | 3 elements | 263.5 | 90.5 | 2.91× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 506.1 | 173.8 | 2.91× faster |
| log | 1,024 elements | 3,135.0 | 1,075.5 | 2.91× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,200.0 | 2.92× faster |
| diag | 32 elements | 960.0 | 329.0 | 2.92× faster |
| random.rand | 3 elements | 394.5 | 135.0 | 2.92× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| fliplr | 1,024 elements | 265.5 | 90.5 | 2.93× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,490.0 | 1,530.0 | 2.93× faster |
| linalg.norm | 1,024 elements | 1,205.4 | 410.3 | 2.94× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,000.0 | 1,700.0 | 2.94× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 506.3 | 172.0 | 2.94× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,600.0 | 1,900.0 | 2.95× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 560.0 | 190.0 | 2.95× faster |
| Output reuse: log | 512 × 3, float64 | 4,510.0 | 1,530.0 | 2.95× faster |
| array equal | 1,024 elements | 1,326.0 | 449.5 | 2.95× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 915.0 | 310.0 | 2.95× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,800.0 | 2,300.0 | 2.96× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,800.0 | 2,300.0 | 2.96× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,600.0 | 540.0 | 2.96× faster |
| log1p | 1,024 elements | 4,854.0 | 1,638.0 | 2.96× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,060.0 | 2,380.0 | 2.97× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 8,900.0 | 3,000.0 | 2.97× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 8,900.0 | 3,000.0 | 2.97× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 531.1 | 179.0 | 2.97× faster |
| array equal | 3 elements | 912.5 | 307.5 | 2.97× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 533.7 | 179.8 | 2.97× faster |
| where(condition): 2d | 512 × 2 | 4,515.0 | 1,520.0 | 2.97× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 512.0 | 172.3 | 2.97× faster |
| Arguments: index range | 8 × 3, float64 | 1,250.0 | 420.0 | 2.98× faster |
| 3D vector addition | indexed row, tuple as right operand | 541.1 | 181.7 | 2.98× faster |
| squeeze | 1 × 3 | 249.0 | 83.5 | 2.98× faster |
| Arguments: var correction | 512 × 3, float64 | 13,340.0 | 4,470.0 | 2.98× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,425.0 | 4,490.0 | 2.99× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 899.9 | 300.0 | 3.00× faster |
| 3D vector negation | pre-existing rows | 247.8 | 82.6 | 3.00× faster |
| variable-count repeat | 8 elements, int64, contiguous | 900.0 | 300.0 | 3.00× faster |
| variable-count repeat | 8 elements, int64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,800.0 | 1,600.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,400.0 | 800.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 800.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,000.0 | 2,000.0 | 3.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 200.0 | 3.00× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 800.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,100.0 | 700.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 800.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 600.0 | 200.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 600.0 | 200.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 300.0 | 100.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 300.0 | 100.0 | 3.00× faster |
| in-place power | 3 elements | 300.0 | 100.0 | 3.00× faster |
| Arguments: reshape copy | 8 × 3, float64 | 690.0 | 230.0 | 3.00× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 420.0 | 140.0 | 3.00× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 532.1 | 177.0 | 3.01× faster |
| Output reuse: cumprod | 512 × 3, float64 | 3,970.0 | 1,320.0 | 3.01× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,430.0 | 4,460.0 | 3.01× faster |
| Output reuse: clip | 8 × 3, float64 | 1,250.0 | 415.0 | 3.01× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,040.0 | 1,340.0 | 3.01× faster |
| 2D vector addition | indexed row, tuple as left operand | 520.0 | 172.4 | 3.02× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 533.5 | 176.6 | 3.02× faster |
| arctan2 | 1,024 elements | 8,663.4 | 2,864.7 | 3.02× faster |
| 3D vector addition | indexed row, tuple as left operand | 538.1 | 177.9 | 3.02× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 500.1 | 165.2 | 3.03× faster |
| Array method: astype | 1,024 elements | 631.1 | 207.8 | 3.04× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 507.7 | 166.9 | 3.04× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 1,150.0 | 3.04× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,350.0 | 1,100.0 | 3.05× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,700.0 | 2,200.0 | 3.05× faster |
| clip | 1,024 elements | 1,941.1 | 637.1 | 3.05× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,800.0 | 1,900.0 | 3.05× faster |
| isneginf | 1,024 elements | 1,265.5 | 413.5 | 3.06× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,450.0 | 2,100.0 | 3.07× faster |
| Output reuse: logical not | 512 × 3, float64 | 830.0 | 270.0 | 3.07× faster |
| Output reuse: equal | 8 × 3, float64 | 400.0 | 130.0 | 3.08× faster |
| Output reuse: not equal | 8 × 3, float64 | 400.0 | 130.0 | 3.08× faster |
| Output reuse: less | 8 × 3, float64 | 400.0 | 130.0 | 3.08× faster |
| Output reuse: less equal | 8 × 3, float64 | 400.0 | 130.0 | 3.08× faster |
| Output reuse: greater | 8 × 3, float64 | 400.0 | 130.0 | 3.08× faster |
| 2D vector negation | pre-existing rows | 251.5 | 81.7 | 3.08× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,820.0 | 590.0 | 3.08× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 522.5 | 169.2 | 3.09× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 535.5 | 173.4 | 3.09× faster |
| sort | 3 elements, non-monotonic | 568.5 | 184.0 | 3.09× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,500.0 | 2,100.0 | 3.10× faster |
| squared distance | 1,024 elements | 1,354.4 | 437.5 | 3.10× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,000.0 | 3.10× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,325.0 | 750.0 | 3.10× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,100.0 | 1,000.0 | 3.10× faster |
| Output reuse: std | 512 × 3, float64 | 13,900.0 | 4,480.0 | 3.10× faster |
| Array method: any | 3 elements | 738.5 | 238.0 | 3.10× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,235.0 | 720.0 | 3.10× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,900.0 | 1,900.0 | 3.11× faster |
| eye | 32 × 32 | 997.0 | 320.0 | 3.12× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 780.0 | 250.0 | 3.12× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,810.0 | 580.0 | 3.12× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,800.0 | 4,100.0 | 3.12× faster |
| random.rand | 1,024 elements | 3,839.5 | 1,229.0 | 3.12× faster |
| Arguments: take clip | 8 × 3, float64 | 690.0 | 220.0 | 3.14× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,200.0 | 700.0 | 3.14× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 700.0 | 3.14× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,070.0 | 340.0 | 3.15× faster |
| Output reuse: greater equal | 8 × 3, float64 | 410.0 | 130.0 | 3.15× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,240.0 | 710.0 | 3.15× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 420.7 | 132.8 | 3.17× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,660.0 | 1,470.0 | 3.17× faster |
| diag | 3 elements | 736.5 | 232.0 | 3.17× faster |
| 2D vector addition | existing row, tuple as right operand | 420.8 | 132.3 | 3.18× faster |
| 2D vector subtraction | existing row, tuple as right operand | 417.5 | 131.0 | 3.19× faster |
| vstack | 1,024 elements | 1,886.0 | 591.5 | 3.19× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 250.0 | 3.20× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 250.0 | 3.20× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 800.0 | 250.0 | 3.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 800.0 | 250.0 | 3.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 800.0 | 250.0 | 3.20× faster |
| Arguments: searchsorted right | 8 elements | 640.0 | 200.0 | 3.20× faster |
| Arguments: fromiter count | 512 Python integers | 7,020.0 | 2,190.0 | 3.21× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 415.0 | 129.3 | 3.21× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,750.0 | 2,100.0 | 3.21× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,935.0 | 4,310.0 | 3.23× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,970.0 | 4,320.0 | 3.23× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,230.0 | 380.0 | 3.24× faster |
| linalg.det | 32 × 32 | 6,318.4 | 1,949.7 | 3.24× faster |
| 2D vector subtraction | existing row, tuple as left operand | 423.1 | 130.4 | 3.24× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,300.0 | 400.0 | 3.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 650.0 | 200.0 | 3.25× faster |
| Arguments: index tuple | 8 × 3, float64 | 910.0 | 280.0 | 3.25× faster |
| 3D vector addition | existing row, tuple as right operand | 435.9 | 134.1 | 3.25× faster |
| determinant | 32 × 32 | 6,320.9 | 1,944.3 | 3.25× faster |
| 3D vector subtraction | existing row, tuple as right operand | 440.7 | 135.5 | 3.25× faster |
| 2D vector addition | existing row, tuple as left operand | 417.1 | 128.2 | 3.25× faster |
| matmul | 3 elements | 470.5 | 144.6 | 3.25× faster |
| eye | 2 × 2 | 712.5 | 218.5 | 3.26× faster |
| Arguments: std correction | 512 × 3, float64 | 14,095.0 | 4,310.0 | 3.27× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 20,300.0 | 6,200.0 | 3.27× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 436.5 | 133.3 | 3.27× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,900.0 | 1,800.0 | 3.28× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,425.0 | 1,350.0 | 3.28× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,000.0 | 6,100.0 | 3.28× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,800.0 | 3,900.0 | 3.28× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,900.0 | 2,100.0 | 3.29× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,530.0 | 465.0 | 3.29× faster |
| Output reuse: positive | 512 × 3, float64 | 790.0 | 240.0 | 3.29× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,955.0 | 1,200.0 | 3.30× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,000.0 | 3.30× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,240.0 | 375.0 | 3.31× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,350.0 | 710.0 | 3.31× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,650.0 | 800.0 | 3.31× faster |
| trace | 32 × 32 | 709.5 | 214.0 | 3.32× faster |
| Arguments: index tuple | 512 × 3, float64 | 930.0 | 280.0 | 3.32× faster |
| fromiter | 1,024 elements | 13,599.5 | 4,093.5 | 3.32× faster |
| Array protocol: iter | 3 int64 elements | 388.3 | 116.7 | 3.33× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 900.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,000.0 | 300.0 | 3.33× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 416.3 | 124.6 | 3.34× faster |
| 3D vector addition | existing row, tuple as left operand | 442.7 | 132.1 | 3.35× faster |
| 3D vector subtraction | existing row, tuple as left operand | 440.3 | 131.1 | 3.36× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 410.8 | 121.9 | 3.37× faster |
| cumprod | 1,024 elements | 4,289.4 | 1,272.7 | 3.37× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,050.0 | 1,200.0 | 3.38× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| operator.matmul | 1,024 elements | 935.5 | 277.0 | 3.38× faster |
| column stack | 3 elements | 1,288.0 | 381.0 | 3.38× faster |
| dot | 1,024 elements | 811.8 | 240.0 | 3.38× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 440.0 | 130.0 | 3.38× faster |
| count nonzero | 1,024 elements | 589.0 | 174.0 | 3.39× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,100.0 | 1,800.0 | 3.39× faster |
| vstack | 3 elements | 1,354.0 | 398.5 | 3.40× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,000.0 | 3.40× faster |
| in-place mod | 1,024 elements | 1,700.0 | 500.0 | 3.40× faster |
| Arguments: unique equal nan | 512 elements | 7,705.0 | 2,265.0 | 3.40× faster |
| random.uniform | 1,024 elements | 4,631.0 | 1,358.5 | 3.41× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 447.7 | 131.3 | 3.41× faster |
| Output reuse: hypot | 8 × 3, float64 | 445.0 | 130.0 | 3.42× faster |
| Output reuse: right shift | 8 × 3, int64 | 445.0 | 130.0 | 3.42× faster |
| Arguments: take wrap | 8 × 3, float64 | 720.0 | 210.0 | 3.43× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 441.5 | 128.6 | 3.43× faster |
| inner | 1,024 elements | 950.0 | 276.5 | 3.44× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,860.0 | 540.0 | 3.44× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 450.0 | 130.0 | 3.46× faster |
| vecdot | 3 elements | 434.5 | 125.5 | 3.46× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 448.7 | 129.6 | 3.46× faster |
| positive | 1,024 elements | 636.6 | 183.6 | 3.47× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,230.0 | 1,210.0 | 3.50× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 699.9 | 200.0 | 3.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 699.9 | 200.0 | 3.50× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 800.0 | 3.50× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,150.0 | 900.0 | 3.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 3,850.0 | 1,100.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,900.0 | 1,400.0 | 3.50× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,900.0 | 1,400.0 | 3.50× faster |
| in-place bitwise and | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| in-place bitwise or | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| in-place bitwise xor | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| in-place left shift | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| in-place right shift | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 440.3 | 125.7 | 3.50× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,150.0 | 2,600.0 | 3.52× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 850.0 | 3.53× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,650.0 | 1,600.0 | 3.53× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,600.0 | 3,000.0 | 3.53× faster |
| stack | 1,024 elements | 1,812.0 | 512.8 | 3.53× faster |
| sin | 1,024 elements | 4,100.7 | 1,160.0 | 3.54× faster |
| Output reuse: mean | 512 × 3, float64 | 5,375.0 | 1,520.0 | 3.54× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,200.0 | 2,600.0 | 3.54× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 460.0 | 130.0 | 3.54× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 450.0 | 3.56× faster |
| rollaxis | 1 × 3 | 511.5 | 143.5 | 3.56× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,060.0 | 1,980.0 | 3.57× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,680.0 | 470.0 | 3.57× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,610.0 | 450.0 | 3.58× faster |
| Arguments: astype dtype | 512 × 3, float64 | 895.0 | 250.0 | 3.58× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,950.0 | 1,100.0 | 3.59× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,600.0 | 2,950.0 | 3.59× faster |
| diff | 1,024 elements | 1,545.5 | 429.5 | 3.60× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,000.0 | 3.60× faster |
| rollaxis | 16 × 64 | 513.5 | 142.5 | 3.60× faster |
| trace | 1 × 3 | 697.5 | 193.0 | 3.61× faster |
| diff | 3 elements | 1,277.5 | 353.0 | 3.62× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,450.0 | 400.0 | 3.62× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,800.0 | 1,600.0 | 3.62× faster |
| Output reuse: prod | 512 × 3, float64 | 3,845.0 | 1,060.0 | 3.63× faster |
| all | 1,024 elements | 1,560.2 | 429.0 | 3.64× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,720.0 | 470.0 | 3.66× faster |
| arcsinh | 1,024 elements | 6,712.5 | 1,831.0 | 3.67× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 600.0 | 3.67× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 600.0 | 3.67× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,100.0 | 300.0 | 3.67× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,100.0 | 300.0 | 3.67× faster |
| Output reuse: left shift | 8 × 3, int64 | 440.0 | 120.0 | 3.67× faster |
| Array protocol: iter | 1,024 int64 elements | 19,263.0 | 5,239.6 | 3.68× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,950.0 | 800.0 | 3.69× faster |
| take | 3 elements | 619.5 | 168.0 | 3.69× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 9,810.0 | 2,660.0 | 3.69× faster |
| ravel multi index | 3 elements | 638.5 | 173.0 | 3.69× faster |
| squared length | 1,024 elements | 851.1 | 230.2 | 3.70× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,702.0 | 5,325.9 | 3.70× faster |
| integer divide | 3 elements, int64 | 552.9 | 149.2 | 3.71× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 263.5 | 71.0 | 3.71× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,745.0 | 470.0 | 3.71× faster |
| degrees | 1,024 elements | 1,197.4 | 322.5 | 3.71× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,300.0 | 350.0 | 3.71× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,900.0 | 1,050.0 | 3.71× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 2,600.0 | 3.73× faster |
| rad2deg | 1,024 elements | 1,198.4 | 320.7 | 3.74× faster |
| meshgrid | two 32-element vectors | 6,937.0 | 1,856.0 | 3.74× faster |
| integer true divide | 3 elements, int64 | 559.1 | 149.3 | 3.74× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 750.0 | 200.0 | 3.75× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,650.0 | 440.0 | 3.75× faster |
| Output reuse: argmin | 8 × 3, float64 | 640.0 | 170.0 | 3.76× faster |
| cross | 1,024 × 3 | 16,710.5 | 4,428.9 | 3.77× faster |
| distance | 1,024 elements | 1,803.2 | 477.6 | 3.78× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 900.0 | 3.78× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,650.0 | 700.0 | 3.79× faster |
| identity | 32 × 32 | 1,330.5 | 350.5 | 3.80× faster |
| broadcast arrays | 1,024 elements | 838.0 | 220.5 | 3.80× faster |
| Arguments: take clip | 512 × 3, float64 | 3,690.0 | 970.0 | 3.80× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 9,900.0 | 2,600.0 | 3.81× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 800.0 | 210.0 | 3.81× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,650.0 | 1,220.0 | 3.81× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,300.0 | 340.0 | 3.82× faster |
| integer operator.matmul | 3 elements, int64 | 467.6 | 122.1 | 3.83× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,300.0 | 600.0 | 3.83× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,300.0 | 600.0 | 3.83× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,520.0 | 1,440.0 | 3.83× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,415.0 | 1,670.0 | 3.84× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,310.0 | 340.0 | 3.85× faster |
| broadcast shapes | 1,024 elements | 798.5 | 207.0 | 3.86× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,250.0 | 1,100.0 | 3.86× faster |
| broadcast arrays | 3 elements | 826.0 | 213.5 | 3.87× faster |
| Array protocol: repr | 1,024 int64 elements | 15,724.0 | 4,059.1 | 3.87× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| full like | 3 elements | 620.5 | 160.0 | 3.88× faster |
| Output reuse: argmax | 8 × 3, float64 | 640.0 | 165.0 | 3.88× faster |
| Arguments: full like shape | 8 × 3, float64 | 815.0 | 210.0 | 3.88× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 900.0 | 3.89× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,500.0 | 900.0 | 3.89× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,870.0 | 480.0 | 3.90× faster |
| moveaxis | 1 × 3 | 1,693.5 | 433.5 | 3.91× faster |
| isposinf | 1,024 elements | 1,611.0 | 411.0 | 3.92× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,150.0 | 800.0 | 3.94× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,550.0 | 900.0 | 3.94× faster |
| argmax | 1,024 elements | 1,207.0 | 305.5 | 3.95× faster |
| moveaxis | 16 × 64 | 1,721.0 | 434.5 | 3.96× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,110.0 | 280.0 | 3.96× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,110.0 | 280.0 | 3.96× faster |
| broadcast shapes | 3 elements | 821.5 | 207.0 | 3.97× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,630.0 | 410.0 | 3.98× faster |
| interp.unordered | 3 elements | 638.5 | 160.0 | 3.99× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,400.0 | 600.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,400.0 | 350.0 | 4.00× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 600.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 350.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 200.0 | 4.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,000.0 | 250.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 800.0 | 200.0 | 4.00× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 800.0 | 200.0 | 4.00× faster |
| unique: return index | 512 elements | 13,140.0 | 3,265.0 | 4.02× faster |
| flatnonzero | 3 elements | 766.0 | 190.0 | 4.03× faster |
| ix  | 1,024 elements | 1,453.9 | 359.1 | 4.05× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,580.0 | 390.0 | 4.05× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 770.0 | 190.0 | 4.05× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,250.0 | 799.9 | 4.06× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 570.0 | 140.0 | 4.07× faster |
| Arguments: ones like shape | 8 × 3, float64 | 815.0 | 200.0 | 4.08× faster |
| integer operator.true divide | 3 elements, int64 | 546.7 | 133.7 | 4.09× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,400.0 | 1,320.0 | 4.09× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 860.0 | 210.0 | 4.10× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 860.0 | 210.0 | 4.10× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,110.0 | 270.0 | 4.11× faster |
| where | 3 elements | 491.1 | 119.0 | 4.13× faster |
| sin out | 512 elements | 2,730.0 | 660.0 | 4.14× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,470.0 | 1,320.0 | 4.14× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 13,700.0 | 3,300.0 | 4.15× faster |
| ix  | 3 elements | 1,467.1 | 352.2 | 4.17× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 600.0 | 4.17× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,500.0 | 600.0 | 4.17× faster |
| full | 3 elements | 481.5 | 115.0 | 4.19× faster |
| searchsorted | 3 elements | 591.5 | 141.0 | 4.20× faster |
| vecdot | 1,024 elements | 886.0 | 209.0 | 4.24× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 400.0 | 4.25× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,700.0 | 400.0 | 4.25× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,400.0 | 800.0 | 4.25× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 800.0 | 4.25× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,700.0 | 400.0 | 4.25× faster |
| ptp | 1,024 elements | 1,550.0 | 364.0 | 4.26× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,790.0 | 420.0 | 4.26× faster |
| cumsum | 1,024 elements | 4,276.0 | 1,002.5 | 4.27× faster |
| hypot | 1,024 elements | 3,039.4 | 712.1 | 4.27× faster |
| identity | 2 × 2 | 1,039.5 | 243.0 | 4.28× faster |
| Array protocol: contains | 1,024 int64 elements | 1,109.8 | 259.4 | 4.28× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 350.0 | 4.29× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,190.0 | 510.0 | 4.29× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,150.0 | 500.0 | 4.30× faster |
| around | 1,024 elements | 887.5 | 206.0 | 4.31× faster |
| interp.unordered | 1,024 elements | 46,255.0 | 10,690.5 | 4.33× faster |
| interp | 3 elements | 662.5 | 153.0 | 4.33× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,300.0 | 300.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,300.0 | 300.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,300.0 | 300.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,300.0 | 300.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,300.0 | 300.0 | 4.33× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,600.0 | 600.0 | 4.33× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,600.0 | 600.0 | 4.33× faster |
| Array method: sum | 3 elements | 375.7 | 86.3 | 4.35× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 13,500.0 | 3,100.0 | 4.35× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,050.0 | 700.0 | 4.36× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,135.0 | 490.0 | 4.36× faster |
| log10 | 1,024 elements | 4,705.5 | 1,078.5 | 4.36× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 800.0 | 4.38× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,750.0 | 400.0 | 4.38× faster |
| Output reuse: stack | 8 × 3, float64 | 1,750.0 | 400.0 | 4.38× faster |
| stack | 3 elements | 1,354.1 | 309.2 | 4.38× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 500.0 | 4.40× faster |
| Array method: mean | 1,024 elements | 1,555.5 | 353.0 | 4.41× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D vector cross product | pre-existing rows | 313.1 | 70.3 | 4.45× faster |
| Output reuse: log10 | 512 × 3, float64 | 6,820.0 | 1,530.0 | 4.46× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,610.0 | 360.0 | 4.47× faster |
| repeat | 3 elements | 583.0 | 130.0 | 4.48× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,750.0 | 390.0 | 4.49× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 30,990.0 | 6,890.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 400.0 | 4.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,350.0 | 300.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,350.0 | 300.0 | 4.50× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,800.0 | 400.0 | 4.50× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,700.0 | 600.0 | 4.50× faster |
| operator.matmul | 3 elements | 488.5 | 108.5 | 4.50× faster |
| hstack | 1,024 elements | 1,401.5 | 310.5 | 4.51× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,125.0 | 470.0 | 4.52× faster |
| round | 1,024 elements | 824.7 | 180.7 | 4.56× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,600.0 | 350.0 | 4.57× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 31,385.0 | 6,845.0 | 4.59× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,300.0 | 500.0 | 4.60× faster |
| Array method: all | 3 elements | 640.9 | 138.6 | 4.62× faster |
| nansum | 1,024 elements, finite/NaN | 4,416.5 | 946.5 | 4.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,400.0 | 300.0 | 4.67× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 600.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,400.0 | 300.0 | 4.67× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 27,780.0 | 5,935.0 | 4.68× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,220.0 | 470.0 | 4.72× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,550.0 | 750.0 | 4.73× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,560.0 | 540.0 | 4.74× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 950.0 | 200.0 | 4.75× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,565.0 | 540.0 | 4.75× faster |
| std | 1,024 elements | 5,873.0 | 1,232.0 | 4.77× faster |
| ravel multi index | 1,024 elements | 3,675.5 | 770.0 | 4.77× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,300.0 | 900.0 | 4.78× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,630.0 | 340.0 | 4.79× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,920.0 | 2,060.0 | 4.82× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,450.0 | 300.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,450.0 | 300.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,450.0 | 300.0 | 4.83× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,450.0 | 300.0 | 4.83× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,450.0 | 300.0 | 4.83× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,870.0 | 2,040.0 | 4.84× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,550.0 | 320.0 | 4.84× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,540.0 | 5,890.0 | 4.85× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 350.0 | 4.86× faster |
| broadcast to | 1,024 elements | 1,464.5 | 301.0 | 4.87× faster |
| inner | 3 elements | 519.0 | 106.0 | 4.90× faster |
| fabs | 1,024 elements | 1,536.0 | 313.0 | 4.91× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,400.0 | 1,100.0 | 4.91× faster |
| Arguments: take wrap | 512 × 3, float64 | 4,720.0 | 960.0 | 4.92× faster |
| argmin | 3 elements | 666.0 | 134.0 | 4.97× faster |
| expand dims | 1,024 elements | 1,031.5 | 207.0 | 4.98× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,545.0 | 310.0 | 4.98× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,750.0 | 350.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 600.0 | 5.00× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,200.0 | 440.0 | 5.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise and | 3 elements | 500.0 | 100.0 | 5.00× faster |
| in-place bitwise xor | 3 elements | 500.0 | 100.0 | 5.00× faster |
| in-place left shift | 3 elements | 500.0 | 100.0 | 5.00× faster |
| in-place right shift | 3 elements | 500.0 | 100.0 | 5.00× faster |
| broadcast to | 3 elements | 1,507.5 | 301.5 | 5.00× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,180.0 | 5,000.0 | 5.04× faster |
| expand dims | 3 elements | 1,032.5 | 205.0 | 5.04× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,200.0 | 4,990.0 | 5.05× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,890.0 | 570.0 | 5.07× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,050.0 | 600.0 | 5.08× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,550.0 | 500.0 | 5.10× faster |
| Array method: any | 1,024 elements | 1,216.5 | 238.5 | 5.10× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,480.0 | 290.0 | 5.10× faster |
| sum | 1,024 elements | 1,081.5 | 211.8 | 5.11× faster |
| Output reuse: amax | 8 × 3, float64 | 1,280.0 | 250.0 | 5.12× faster |
| meshgrid | two 3-element vectors | 6,294.5 | 1,225.0 | 5.14× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 13,900.0 | 2,700.0 | 5.15× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,900.0 | 2,700.0 | 5.15× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 13,900.0 | 2,700.0 | 5.15× faster |
| zeros like | 1,024 elements | 858.8 | 166.6 | 5.15× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,500.0 | 290.0 | 5.17× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 14,000.0 | 2,700.0 | 5.19× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,825.0 | 4,980.0 | 5.19× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,505.0 | 1,060.0 | 5.19× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,600.0 | 500.0 | 5.20× faster |
| argsort | 3 elements, non-monotonic | 768.0 | 147.5 | 5.21× faster |
| argmax | 3 elements | 666.5 | 128.0 | 5.21× faster |
| nonzero | 1,024 elements | 2,968.5 | 570.0 | 5.21× faster |
| zeros like: dtype=bool | 8 elements | 730.0 | 140.0 | 5.21× faster |
| zeros like: dtype=int | 512 elements | 890.0 | 170.0 | 5.24× faster |
| zeros like: dtype=float | 512 elements | 890.0 | 170.0 | 5.24× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 25,930.0 | 4,950.0 | 5.24× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,100.0 | 400.0 | 5.25× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,315.0 | 630.0 | 5.26× faster |
| Output reuse: radians | 512 × 3, float64 | 1,640.0 | 310.0 | 5.29× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,300.0 | 1,000.0 | 5.30× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 999.9 | 5.30× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,250.0 | 800.0 | 5.31× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,650.0 | 310.0 | 5.32× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,850.0 | 2,600.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 600.0 | 5.33× faster |
| deg2rad | 1,024 elements | 1,199.0 | 224.7 | 5.34× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,760.0 | 5,010.0 | 5.34× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,370.0 | 630.0 | 5.35× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,450.0 | 2,700.0 | 5.35× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 26,770.0 | 5,000.0 | 5.35× faster |
| array | 1,024 elements | 20,959.5 | 3,910.9 | 5.36× faster |
| 3D vector dot product | pre-existing rows | 383.3 | 71.5 | 5.36× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 14,500.0 | 2,700.0 | 5.37× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 14,500.0 | 2,700.0 | 5.37× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,500.0 | 2,700.0 | 5.37× faster |
| amax | 1,024 elements | 991.8 | 184.4 | 5.38× faster |
| around | 3 elements | 686.0 | 127.5 | 5.38× faster |
| Output reuse: amin | 8 × 3, float64 | 1,295.0 | 240.0 | 5.40× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,300.0 | 2,650.0 | 5.40× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,885.0 | 4,980.0 | 5.40× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 500.0 | 5.40× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,400.0 | 1,000.0 | 5.40× faster |
| dot | 3 elements | 387.8 | 71.8 | 5.40× faster |
| radians | 1,024 elements | 1,203.6 | 222.8 | 5.40× faster |
| amin | 1,024 elements | 980.8 | 181.4 | 5.41× faster |
| Output reuse: logical and | 8 × 3, float64 | 920.0 | 170.0 | 5.41× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 14,100.0 | 2,600.0 | 5.42× faster |
| flatnonzero | 1,024 elements | 3,344.5 | 616.5 | 5.42× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,800.0 | 700.0 | 5.43× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 700.0 | 5.43× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,050.0 | 4,970.0 | 5.44× faster |
| 2D vector dot product | pre-existing rows | 383.9 | 70.4 | 5.45× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,000.0 | 1,100.0 | 5.45× faster |
| interp | 1,024 elements | 4,780.5 | 875.0 | 5.46× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,500.0 | 820.0 | 5.49× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,910.0 | 530.0 | 5.49× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,500.0 | 1,000.0 | 5.50× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,200.0 | 400.0 | 5.50× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,650.0 | 300.0 | 5.50× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 599.9 | 5.50× faster |
| array split | 1,024 elements | 3,835.0 | 689.5 | 5.56× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,840.0 | 330.0 | 5.58× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,300.0 | 950.0 | 5.58× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,400.0 | 250.0 | 5.60× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,400.0 | 250.0 | 5.60× faster |
| split | 1,024 elements | 4,250.0 | 755.5 | 5.63× faster |
| argwhere | 1,024 elements | 3,978.1 | 706.9 | 5.63× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 550.0 | 5.64× faster |
| Array method: mean | 3 elements | 1,316.5 | 233.5 | 5.64× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,370.0 | 420.0 | 5.64× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 14,700.0 | 2,600.0 | 5.65× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,400.0 | 600.0 | 5.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,400.0 | 600.0 | 5.67× faster |
| array split | 3 elements | 3,286.0 | 579.5 | 5.67× faster |
| zeros like: dtype=int | 8 elements | 740.0 | 130.0 | 5.69× faster |
| zeros like: dtype=float | 8 elements | 740.0 | 130.0 | 5.69× faster |
| split | 3 elements | 3,698.5 | 647.5 | 5.71× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 900.0 | 5.78× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,200.0 | 900.0 | 5.78× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,280.0 | 565.0 | 5.81× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 550.0 | 5.82× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,500.0 | 600.0 | 5.83× faster |
| bincount | 1,024 elements | 1,543.0 | 261.5 | 5.90× faster |
| zeros like: dtype=bool | 512 elements | 800.0 | 135.0 | 5.93× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,350.0 | 900.0 | 5.94× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,070.0 | 180.0 | 5.94× faster |
| searchsorted | 1,024 elements | 9,496.5 | 1,583.0 | 6.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 300.0 | 6.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 250.0 | 6.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 250.0 | 6.00× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 600.0 | 6.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,800.0 | 300.0 | 6.00× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,580.0 | 430.0 | 6.00× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,235.0 | 370.0 | 6.04× faster |
| ones like | 3 elements | 749.0 | 123.5 | 6.06× faster |
| argmin | 1,024 elements | 1,200.5 | 196.5 | 6.11× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,210.0 | 360.0 | 6.14× faster |
| unique: return index, return counts, return inverse | 512 elements | 21,125.0 | 3,430.0 | 6.16× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,700.0 | 600.0 | 6.17× faster |
| Output reuse: sum | 8 × 3, float64 | 1,175.0 | 190.0 | 6.18× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| round | 3 elements | 599.0 | 95.8 | 6.25× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,150.0 | 500.0 | 6.30× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,525.0 | 400.0 | 6.31× faster |
| Arguments: unique options | 512 elements | 20,765.0 | 3,265.0 | 6.36× faster |
| Output reuse: prod | 8 × 3, float64 | 1,150.0 | 180.0 | 6.39× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,470.0 | 230.0 | 6.39× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,030.0 | 160.0 | 6.44× faster |
| ones | 3 elements | 529.1 | 82.1 | 6.44× faster |
| random.randint | 1,024 elements | 8,149.5 | 1,261.0 | 6.46× faster |
| prod | 3 elements | 879.0 | 135.0 | 6.51× faster |
| Output reuse: logical xor | 8 × 3, float64 | 915.0 | 140.0 | 6.54× faster |
| Arguments: interp period | 8 elements | 5,925.0 | 905.0 | 6.55× faster |
| Output reuse: logical or | 8 × 3, float64 | 920.0 | 140.0 | 6.57× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 500.0 | 6.60× faster |
| isneginf | 3 elements | 828.0 | 125.0 | 6.62× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,790.0 | 270.0 | 6.63× faster |
| unique: return index | 8 elements | 2,725.0 | 410.0 | 6.65× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,700.0 | 700.0 | 6.71× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 400.0 | 6.75× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| random.uniform | 3 elements | 1,066.5 | 158.0 | 6.75× faster |
| diagflat | 32 elements | 2,526.5 | 374.0 | 6.76× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,750.0 | 700.0 | 6.79× faster |
| squared length | 3 elements | 423.9 | 61.9 | 6.85× faster |
| 3D vector squared length | pre-existing rows | 423.4 | 61.8 | 6.85× faster |
| Arguments: index memoryview | 8 × 3, float64 | 960.0 | 140.0 | 6.86× faster |
| ptp | 3 elements | 1,338.0 | 195.0 | 6.86× faster |
| Output reuse: any | 8 × 3, float64 | 1,205.0 | 175.0 | 6.89× faster |
| tile | 1,024 elements | 2,147.5 | 311.5 | 6.89× faster |
| 2D vector squared length | pre-existing rows | 421.3 | 60.9 | 6.92× faster |
| outer | 3 elements | 1,179.0 | 169.0 | 6.98× faster |
| mean | 1,024 elements | 1,850.0 | 265.0 | 6.98× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,200.0 | 600.0 | 7.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,200.0 | 600.0 | 7.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,100.0 | 300.0 | 7.00× faster |
| Output reuse: all | 8 × 3, float64 | 1,190.0 | 170.0 | 7.00× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,700.0 | 385.0 | 7.01× faster |
| Output reuse: take | 8 × 3, float64 | 1,000.0 | 140.0 | 7.14× faster |
| cumsum | 3 elements | 898.5 | 125.5 | 7.16× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,900.0 | 1,650.0 | 7.21× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 14,363.0 | 1,989.5 | 7.22× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,450.0 | 200.0 | 7.25× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,090.0 | 150.0 | 7.27× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,020.0 | 140.0 | 7.29× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,650.0 | 500.0 | 7.30× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,200.0 | 300.0 | 7.33× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,210.0 | 165.0 | 7.33× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| zeros like | 3 elements | 679.6 | 89.9 | 7.56× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,300.0 | 700.0 | 7.57× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,300.0 | 700.0 | 7.57× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,580.0 | 340.0 | 7.59× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,280.0 | 300.0 | 7.60× faster |
| interp.periodic | 3 elements | 5,685.0 | 744.5 | 7.64× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,755.0 | 1,660.0 | 7.68× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,950.0 | 1,550.0 | 7.71× faster |
| hstack | 3 elements | 958.6 | 124.2 | 7.72× faster |
| Output reuse: isneginf | 8 × 3, float64 | 850.0 | 110.0 | 7.73× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,445.0 | 1,610.0 | 7.73× faster |
| linspace: dtype=int64 | 8 samples | 3,175.0 | 410.0 | 7.74× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,510.0 | 1,610.0 | 7.77× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,565.0 | 330.0 | 7.77× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,500.0 | 450.0 | 7.78× faster |
| any | 3 elements | 1,178.0 | 151.0 | 7.80× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,910.0 | 370.0 | 7.86× faster |
| clip | 3 elements | 1,194.1 | 151.5 | 7.88× faster |
| diagflat | 3 elements | 2,236.0 | 280.5 | 7.97× faster |
| linspace: dtype=float64 | 8 samples | 2,790.0 | 340.0 | 8.21× faster |
| cumprod | 3 elements | 799.6 | 94.3 | 8.48× faster |
| isposinf | 3 elements | 1,056.5 | 124.5 | 8.49× faster |
| amin | 3 elements | 846.2 | 99.3 | 8.52× faster |
| indices | 2 × 2 | 1,515.5 | 177.5 | 8.54× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,710.0 | 200.0 | 8.55× faster |
| amax | 3 elements | 854.0 | 98.6 | 8.66× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 300.0 | 8.67× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,600.0 | 300.0 | 8.67× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,600.0 | 300.0 | 8.67× faster |
| Output reuse: take | 512 × 3, float64 | 3,470.0 | 400.0 | 8.68× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,215.0 | 140.0 | 8.68× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,110.0 | 240.0 | 8.79× faster |
| squared distance | 3 elements | 663.1 | 75.1 | 8.83× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,330.0 | 150.0 | 8.87× faster |
| 3D vector squared distance | pre-existing rows | 667.5 | 74.8 | 8.92× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,800.0 | 200.0 | 9.00× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,600.0 | 400.0 | 9.00× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,600.0 | 400.0 | 9.00× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,715.0 | 190.0 | 9.03× faster |
| linspace: dtype=bool | 8 samples | 2,980.0 | 330.0 | 9.03× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,400.0 | 700.0 | 9.14× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,400.0 | 700.0 | 9.14× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,400.0 | 700.0 | 9.14× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,400.0 | 700.0 | 9.14× faster |
| linspace: retstep=True | 8 samples | 2,560.0 | 280.0 | 9.14× faster |
| linspace: endpoint=False | 8 samples | 2,380.0 | 260.0 | 9.15× faster |
| roll | 1,024 elements | 3,845.5 | 418.5 | 9.19× faster |
| 2D vector squared distance | pre-existing rows | 666.8 | 71.8 | 9.29× faster |
| Output reuse: any | 512 × 3, float64 | 4,320.0 | 460.0 | 9.39× faster |
| sum | 3 elements | 882.4 | 93.4 | 9.45× faster |
| linspace | 1,024 elements | 3,187.6 | 337.4 | 9.45× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,900.0 | 200.0 | 9.50× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,195.0 | 230.0 | 9.54× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,200.0 | 230.0 | 9.57× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,060.0 | 110.0 | 9.64× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,285.0 | 340.0 | 9.66× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,800.0 | 700.0 | 9.71× faster |
| 3D vector distance | pre-existing rows | 1,076.2 | 110.7 | 9.72× faster |
| distance | 3 elements | 1,078.1 | 110.0 | 9.80× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,900.0 | 700.0 | 9.86× faster |
| linalg.norm | 3 elements | 770.8 | 77.1 | 10.00× faster |
| Output reuse: all | 512 × 3, float64 | 4,600.0 | 460.0 | 10.00× faster |
| 3D vector length (norm) | pre-existing rows | 773.9 | 76.9 | 10.06× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,720.0 | 170.0 | 10.12× faster |
| 2D vector distance | pre-existing rows | 1,083.4 | 106.6 | 10.16× faster |
| nansum | 3 elements, finite/NaN | 2,232.5 | 215.0 | 10.38× faster |
| 2D vector length (norm) | pre-existing rows | 782.9 | 75.0 | 10.44× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 13,325.0 | 1,270.0 | 10.49× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 200.0 | 10.50× faster |
| determinant | 3 × 3 | 1,406.9 | 133.4 | 10.55× faster |
| any | 1,024 elements | 1,609.0 | 152.0 | 10.59× faster |
| linalg.det | 3 × 3 | 1,431.6 | 133.1 | 10.76× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,830.0 | 170.0 | 10.76× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 250.0 | 10.80× faster |
| all | 3 elements | 1,068.8 | 97.8 | 10.93× faster |
| mean | 3 elements | 1,590.5 | 145.0 | 10.97× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,920.0 | 720.0 | 11.00× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,200.0 | 650.0 | 11.08× faster |
| random.randint | 3 elements | 2,372.0 | 213.5 | 11.11× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,530.0 | 135.0 | 11.33× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,850.0 | 600.0 | 11.42× faster |
| Output reuse: mean | 8 × 3, float64 | 2,190.0 | 190.0 | 11.53× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,100.0 | 500.0 | 12.20× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,200.0 | 500.0 | 12.40× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 200.0 | 12.50× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 26,630.0 | 2,110.0 | 12.62× faster |
| mean method: out | 512 × 4 × 3, float64 | 26,590.0 | 2,100.0 | 12.66× faster |
| Output reuse: var | 8 × 3, float64 | 5,205.0 | 410.0 | 12.70× faster |
| tile | 3 elements | 1,658.0 | 130.0 | 12.75× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,400.0 | 500.0 | 12.80× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,400.0 | 500.0 | 12.80× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,500.0 | 500.0 | 13.00× faster |
| mean function: out | 512 × 4 × 3, float64 | 26,970.0 | 2,070.0 | 13.03× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,020.0 | 2,070.0 | 13.05× faster |
| argwhere | 3 elements | 1,325.3 | 101.5 | 13.06× faster |
| unique: return counts | 8 elements | 4,845.0 | 370.0 | 13.09× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,600.0 | 500.0 | 13.20× faster |
| Output reuse: std | 8 × 3, float64 | 5,515.0 | 410.0 | 13.45× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,900.0 | 140.0 | 13.57× faster |
| normalize | 3 elements | 1,194.2 | 87.6 | 13.63× faster |
| nanmin | 3 elements, finite/NaN | 1,649.5 | 120.5 | 13.69× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,850.0 | 500.0 | 13.70× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,500.0 | 400.0 | 13.75× faster |
| nanmax | 3 elements, finite/NaN | 1,612.5 | 117.0 | 13.78× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,900.0 | 500.0 | 13.80× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,600.0 | 400.0 | 14.00× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,600.0 | 400.0 | 14.00× faster |
| 3D vector normalization | pre-existing rows | 1,225.1 | 87.4 | 14.02× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,675.0 | 190.0 | 14.08× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,375.0 | 590.0 | 14.19× faster |
| 2D vector normalization | pre-existing rows | 1,227.9 | 85.6 | 14.34× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,265.0 | 500.0 | 14.53× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,900.0 | 400.0 | 14.75× faster |
| Array protocol: contains | 3 int64 elements | 873.6 | 58.9 | 14.83× faster |
| roll | 3 elements | 3,500.5 | 234.5 | 14.93× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,000.0 | 400.0 | 15.00× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,595.0 | 1,950.0 | 15.18× faster |
| random.seed | seed value | 1,429.0 | 93.5 | 15.28× faster |
| linspace | 3 elements | 2,444.8 | 158.5 | 15.42× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,200.0 | 400.0 | 15.50× faster |
| sum method: out | 512 × 4 × 3, float64 | 24,845.0 | 1,590.0 | 15.63× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,270.0 | 1,930.0 | 15.68× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,025.0 | 1,595.0 | 15.69× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,300.0 | 400.0 | 15.75× faster |
| sum function: out | 512 × 4 × 3, float64 | 25,535.0 | 1,565.0 | 16.32× faster |
| Output reuse: stack | 512 × 3, float64 | 14,420.0 | 880.0 | 16.39× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 25,725.0 | 1,550.0 | 16.60× faster |
| Arguments: unique options | 8 elements | 8,305.0 | 500.0 | 16.61× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,510.0 | 150.0 | 16.73× faster |
| Arguments: unique equal nan | 8 elements | 4,725.0 | 280.0 | 16.88× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,430.0 | 320.0 | 16.97× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,215.0 | 1,950.0 | 17.03× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 33,510.0 | 1,930.0 | 17.36× faster |
| Arguments: var correction | 8 × 3, float64 | 5,255.0 | 300.0 | 17.52× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,250.0 | 290.0 | 18.10× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,690.0 | 300.0 | 18.97× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,700.0 | 300.0 | 19.00× faster |
| Arguments: std correction | 8 × 3, float64 | 5,565.0 | 290.0 | 19.19× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,610.0 | 290.0 | 19.34× faster |
| Output reuse: ptp | 512 × 3, float64 | 18,040.0 | 820.0 | 22.00× faster |
| std | 3 elements | 4,947.5 | 196.0 | 25.24× faster |
| unique | 3 elements | 4,700.0 | 178.9 | 26.27× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 17,305.0 | 650.0 | 26.62× faster |
| unique | 1,024 elements | 12,325.0 | 420.4 | 29.32× faster |
| isclose | 3 elements | 7,976.5 | 260.0 | 30.68× faster |
| unique: axis=0, return counts | 512 × 2 | 137,100.0 | 3,815.0 | 35.94× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 191,735.0 | 5,230.0 | 36.66× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 19,700.0 | 530.0 | 37.17× faster |
| unique: axis=0, return index | 8 × 2 | 14,310.0 | 380.0 | 37.66× faster |
| unique: axis=0, return counts | 8 × 2 | 16,245.0 | 420.0 | 38.68× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 153,430.0 | 3,750.0 | 40.91× faster |
| unique: axis=0, return index | 512 × 2 | 145,960.0 | 3,490.0 | 41.82× faster |
| allclose | 3 elements | 9,038.0 | 178.0 | 50.78× faster |
| 3D vector cross product | pre-existing rows | 9,773.0 | 92.4 | 105.77× faster |
| cross | 3 elements | 9,815.5 | 92.4 | 106.23× faster |
| Array protocol: repr | 3 int64 elements | 11,175.5 | 81.9 | 136.45× faster |
| coplanar | 4 points | 12,157.5 | 63.5 | 191.46× faster |
| coplanar | 1,024 points | 739,931.0 | 986.5 | 750.06× faster |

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

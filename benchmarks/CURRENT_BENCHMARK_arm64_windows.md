# nvarray full benchmark (arm64, windows)

**2026-12-16 06:46 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1988/1997**
Median nvarray vs NumPy: **2.90× faster** · Average nvarray vs NumPy: **4.64× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| ascontiguousarray **NumPy wins** | 3 elements | 77.0 | 81.0 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 77.0 | 81.0 | 1.05× slower |
| asarray **NumPy wins** | 1,024 elements | 78.0 | 81.0 | 1.04× slower |
| asarray **NumPy wins** | 3 elements | 79.5 | 81.5 | 1.03× slower |
| Array protocol: len | 3 int64 elements | 51.2 | 51.2 | same speed |
| Array protocol: len | 1,024 int64 elements | 51.1 | 51.1 | same speed |
| Arguments: array copy | 8 × 3, float64 | 100.0 | 100.0 | same speed |
| Arguments: array copy | 512 × 3, float64 | 100.0 | 100.0 | same speed |
| Arguments: asarray copy | 512 × 3, float64 | 100.0 | 100.0 | same speed |
| Array method: tobytes | 1,024 elements | 197.2 | 192.4 | 1.02× faster |
| Array method: tobytes | 3 elements | 81.3 | 77.7 | 1.05× faster |
| Array method: tolist | 3 elements | 101.2 | 92.5 | 1.09× faster |
| Arguments: astype copy | 512 × 3, float64 | 110.0 | 100.0 | 1.10× faster |
| Arguments: asarray copy | 8 × 3, float64 | 100.0 | 90.0 | 1.11× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 55,357.0 | 49,456.5 | 1.12× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 49,738.0 | 43,906.0 | 1.13× faster |
| Array method: reshape | 1,024 elements | 137.0 | 119.5 | 1.15× faster |
| Array method: tolist | 1,024 elements | 11,546.5 | 9,905.0 | 1.17× faster |
| Output reuse: isinf | 512 × 3, float64 | 420.0 | 350.0 | 1.20× faster |
| Output reuse: isfinite | 512 × 3, float64 | 420.0 | 350.0 | 1.20× faster |
| Array protocol: reversed | 3 int64 elements | 216.1 | 177.7 | 1.22× faster |
| Array method: transpose | 1,024 elements | 176.5 | 144.5 | 1.22× faster |
| Arguments: astype copy | 8 × 3, float64 | 110.0 | 90.0 | 1.22× faster |
| Array method: tolist.rows | 3 × 3 float64 | 155.5 | 127.0 | 1.22× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,438.6 | 1,157.9 | 1.24× faster |
| Array method: reshape | 3 elements | 136.8 | 110.0 | 1.24× faster |
| Array method: transpose | 3 elements | 180.5 | 144.5 | 1.25× faster |
| Output reuse: isnan | 512 × 3, float64 | 430.0 | 340.0 | 1.26× faster |
| Array method: ravel | 1,024 elements | 98.0 | 76.1 | 1.29× faster |
| Array method: ravel | 3 elements | 98.1 | 76.0 | 1.29× faster |
| float64 | scalar 3 | 104.0 | 78.5 | 1.32× faster |
| Output reuse: sqrt | 512 × 3, float64 | 770.0 | 580.0 | 1.33× faster |
| float64 | scalar 1,024 | 104.5 | 78.5 | 1.33× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 51,177.5 | 38,202.0 | 1.34× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 111.5 | 82.0 | 1.36× faster |
| isinf | 1,024 elements | 416.5 | 303.0 | 1.37× faster |
| iterable | 3 elements | 108.0 | 78.5 | 1.38× faster |
| iterable | 1,024 elements | 108.0 | 78.0 | 1.38× faster |
| isnan | 1,024 elements | 420.5 | 303.0 | 1.39× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,790.0 | 4,160.0 | 1.39× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,637.0 | 1,156.4 | 1.42× faster |
| zeros | 1,024 elements | 229.2 | 161.9 | 1.42× faster |
| Output reuse: degrees | 8 × 3, float64 | 270.0 | 190.0 | 1.42× faster |
| Arguments: bincount weights | 512 elements | 1,060.0 | 740.0 | 1.43× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 47,261.0 | 32,880.5 | 1.44× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,800.0 | 3,940.0 | 1.47× faster |
| nvarray | 1,024 elements | 229.3 | 154.6 | 1.48× faster |
| Output reuse: trunc | 512 × 3, float64 | 445.0 | 300.0 | 1.48× faster |
| integer not equal | 1,024 elements, int64 | 467.4 | 313.9 | 1.49× faster |
| nvarray | 3 elements | 119.6 | 80.3 | 1.49× faster |
| zeros | 3 elements | 119.6 | 80.0 | 1.50× faster |
| fmax | 1,024 elements | 521.5 | 348.5 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 300.0 | 200.0 | 1.50× faster |
| in-place power | 3 elements | 300.0 | 200.0 | 1.50× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,221.2 | 1,479.0 | 1.50× faster |
| remainder | 3 elements | 277.6 | 184.6 | 1.50× faster |
| fmin | 1,024 elements | 529.5 | 351.0 | 1.51× faster |
| fmin.different | 1,024 elements | 496.5 | 327.0 | 1.52× faster |
| true divide | 3 elements | 250.5 | 164.9 | 1.52× faster |
| mod | 3 elements | 278.3 | 183.0 | 1.52× faster |
| empty | 3 elements | 119.7 | 78.6 | 1.52× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 1,500.0 | 1.53× faster |
| divide | 3 elements | 251.0 | 163.4 | 1.54× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,000.0 | 1,300.0 | 1.54× faster |
| square | 3 elements | 248.0 | 160.5 | 1.55× faster |
| interp.periodic | 1,024 elements | 25,357.5 | 16,377.0 | 1.55× faster |
| integer less | 1,024 elements, int64 | 433.9 | 277.4 | 1.56× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,200.0 | 1,400.0 | 1.57× faster |
| integer greater | 1,024 elements, int64 | 435.6 | 277.2 | 1.57× faster |
| integer greater equal | 1,024 elements, int64 | 436.4 | 277.5 | 1.57× faster |
| integer less equal | 1,024 elements, int64 | 437.2 | 276.3 | 1.58× faster |
| sqrt | 1,024 elements | 616.1 | 389.2 | 1.58× faster |
| integer equal | 1,024 elements, int64 | 439.4 | 276.6 | 1.59× faster |
| trunc | 3 elements | 264.0 | 166.0 | 1.59× faster |
| negative | 1,024 elements | 416.4 | 261.4 | 1.59× faster |
| integer operator.not equal | 1,024 elements, int64 | 475.7 | 297.9 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 400.0 | 250.0 | 1.60× faster |
| abs | 1,024 elements | 416.4 | 259.4 | 1.61× faster |
| sqrt out | 512 elements | 450.0 | 280.0 | 1.61× faster |
| absolute | 1,024 elements | 416.8 | 259.3 | 1.61× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,862.3 | 2,398.8 | 1.61× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| Arguments: empty like shape | 8 × 3, float64 | 275.0 | 170.0 | 1.62× faster |
| ndim | 1,024 elements | 151.5 | 93.5 | 1.62× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,300.0 | 800.0 | 1.62× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,770.0 | 9,660.0 | 1.63× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,700.0 | 1,650.0 | 1.64× faster |
| ndim | 3 elements | 152.5 | 93.0 | 1.64× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 1,400.0 | 1.64× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,780.0 | 9,580.0 | 1.65× faster |
| Output reuse: rint | 512 × 3, float64 | 445.0 | 270.0 | 1.65× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,915.0 | 9,610.0 | 1.66× faster |
| integer minimum | 1,024 elements, int64 | 507.2 | 304.7 | 1.66× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,000.0 | 1,200.0 | 1.67× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| Output reuse: exp | 8 × 3, float64 | 300.0 | 180.0 | 1.67× faster |
| Output reuse: signbit | 512 × 3, float64 | 400.0 | 240.0 | 1.67× faster |
| Output reuse: square | 512 × 3, float64 | 450.0 | 270.0 | 1.67× faster |
| logical not | 1,024 elements | 666.8 | 399.2 | 1.67× faster |
| integer maximum | 1,024 elements, int64 | 507.1 | 302.3 | 1.68× faster |
| fabs | 3 elements | 252.5 | 150.0 | 1.68× faster |
| Output reuse: clip | 512 × 3, float64 | 2,240.0 | 1,330.0 | 1.68× faster |
| Output reuse: radians | 8 × 3, float64 | 270.0 | 160.0 | 1.69× faster |
| empty | 1,024 elements | 141.1 | 83.5 | 1.69× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,300.0 | 1.69× faster |
| trunc | 1,024 elements | 451.5 | 266.5 | 1.69× faster |
| Output reuse: maximum | 512 × 3, float64 | 900.0 | 530.0 | 1.70× faster |
| Output reuse: minimum | 512 × 3, float64 | 900.0 | 530.0 | 1.70× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 850.0 | 500.0 | 1.70× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 850.0 | 500.0 | 1.70× faster |
| integer add | 3 elements, int64 | 254.3 | 149.5 | 1.70× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,280.0 | 750.0 | 1.71× faster |
| integer operator.less equal | 1,024 elements, int64 | 448.0 | 262.2 | 1.71× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,200.0 | 700.0 | 1.71× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 700.0 | 1.71× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 700.0 | 1.71× faster |
| floor divide | 3 elements | 279.9 | 163.2 | 1.72× faster |
| integer operator.equal | 1,024 elements, int64 | 450.2 | 262.1 | 1.72× faster |
| integer operator.less | 1,024 elements, int64 | 449.7 | 261.3 | 1.72× faster |
| Output reuse: trunc | 8 × 3, float64 | 260.0 | 150.0 | 1.73× faster |
| Output reuse: square | 8 × 3, float64 | 260.0 | 150.0 | 1.73× faster |
| Array protocol: unpickle | 3 int64 elements | 1,948.6 | 1,123.9 | 1.73× faster |
| Output reuse: divide | 512 × 3, float64 | 680.0 | 390.0 | 1.74× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 12,850.0 | 7,350.0 | 1.75× faster |
| empty like | 3 elements | 205.5 | 117.5 | 1.75× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| integer operator.greater | 1,024 elements, int64 | 460.8 | 263.0 | 1.75× faster |
| var | 1,024 elements | 5,497.5 | 3,136.0 | 1.75× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,500.0 | 5,400.0 | 1.76× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,200.0 | 7,500.0 | 1.76× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,200.0 | 7,500.0 | 1.76× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,250.0 | 1.76× faster |
| fmax | 3 elements | 284.0 | 161.0 | 1.76× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,000.0 | 1,700.0 | 1.76× faster |
| Arguments: empty like shape | 512 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| Output reuse: amax | 512 × 3, float64 | 9,320.0 | 5,255.0 | 1.77× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,400.0 | 5,300.0 | 1.77× faster |
| fmin | 3 elements | 287.0 | 161.5 | 1.78× faster |
| array | 3 elements | 220.3 | 123.9 | 1.78× faster |
| Output reuse: tan | 512 × 3, float64 | 4,570.0 | 2,570.0 | 1.78× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,530.0 | 860.0 | 1.78× faster |
| left shift | 3 elements | 255.8 | 143.7 | 1.78× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 12,850.0 | 7,200.0 | 1.78× faster |
| integer operator.greater equal | 1,024 elements, int64 | 467.3 | 261.8 | 1.78× faster |
| Output reuse: arctan | 8 × 3, float64 | 340.0 | 190.0 | 1.79× faster |
| integer floor divide | 3 elements, int64 | 254.9 | 142.4 | 1.79× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,800.0 | 7,150.0 | 1.79× faster |
| integer subtract | 1,024 elements, int64 | 473.4 | 264.3 | 1.79× faster |
| right shift | 3 elements | 253.8 | 141.3 | 1.80× faster |
| arcsinh | 3 elements | 268.0 | 149.0 | 1.80× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 500.0 | 1.80× faster |
| Output reuse: sinh | 8 × 3, float64 | 360.0 | 200.0 | 1.80× faster |
| Output reuse: ceil | 512 × 3, float64 | 450.0 | 250.0 | 1.80× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,700.0 | 7,050.0 | 1.80× faster |
| size | 3 elements | 182.0 | 101.0 | 1.80× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,370.0 | 760.0 | 1.80× faster |
| ones | 1,024 elements | 742.8 | 411.6 | 1.80× faster |
| isfinite | 1,024 elements | 415.5 | 230.0 | 1.81× faster |
| Array method: flatten | 3 elements | 164.7 | 91.1 | 1.81× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,200.0 | 7,300.0 | 1.81× faster |
| Array method: prod | 1,024 elements | 1,680.5 | 929.0 | 1.81× faster |
| Arguments: searchsorted right | 512 elements | 670.0 | 370.0 | 1.81× faster |
| size | 1,024 elements | 182.0 | 100.5 | 1.81× faster |
| Array method: copy | 3 elements | 163.2 | 90.1 | 1.81× faster |
| sin out | 8 elements | 290.0 | 160.0 | 1.81× faster |
| copysign | 1,024 elements | 707.0 | 389.5 | 1.82× faster |
| rint | 3 elements | 247.0 | 136.0 | 1.82× faster |
| integer multiply | 3 elements, int64 | 259.0 | 142.6 | 1.82× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,100.0 | 7,200.0 | 1.82× faster |
| sinh | 3 elements | 260.5 | 143.0 | 1.82× faster |
| Output reuse: log | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| Output reuse: log2 | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| integer subtract | 3 elements, int64 | 259.6 | 142.2 | 1.83× faster |
| add | 1,024 elements | 488.9 | 267.4 | 1.83× faster |
| bitwise and | 1,024 elements | 468.2 | 255.9 | 1.83× faster |
| arctan | 3 elements | 260.0 | 142.0 | 1.83× faster |
| floor divide | 1,024 elements | 7,535.1 | 4,114.1 | 1.83× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 550.0 | 300.0 | 1.83× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 550.0 | 300.0 | 1.83× faster |
| Output reuse: tan | 8 × 3, float64 | 330.0 | 180.0 | 1.83× faster |
| Output reuse: expm1 | 8 × 3, float64 | 330.0 | 180.0 | 1.83× faster |
| Output reuse: divmod | 8 × 3, float64 | 900.0 | 490.0 | 1.84× faster |
| integer power | 3 elements, int64 | 253.3 | 137.8 | 1.84× faster |
| bitwise xor | 1,024 elements | 471.2 | 256.3 | 1.84× faster |
| Output reuse: floor | 512 × 3, float64 | 460.0 | 250.0 | 1.84× faster |
| bitwise or | 1,024 elements | 469.7 | 255.0 | 1.84× faster |
| Output reuse: arcsin | 8 × 3, float64 | 350.0 | 190.0 | 1.84× faster |
| 3D vector component-wise division | pre-existing rows | 264.4 | 143.4 | 1.84× faster |
| var | 3 elements | 4,599.5 | 2,488.5 | 1.85× faster |
| integer pow | 3 elements, int64 | 254.5 | 137.6 | 1.85× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 760.0 | 410.0 | 1.85× faster |
| Output reuse: equal | 512 × 3, float64 | 760.0 | 410.0 | 1.85× faster |
| Output reuse: less equal | 512 × 3, float64 | 760.0 | 410.0 | 1.85× faster |
| square | 1,024 elements | 444.0 | 239.5 | 1.85× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 1,400.0 | 1.86× faster |
| arcsin | 3 elements | 261.0 | 140.5 | 1.86× faster |
| multiply | 1,024 elements | 489.0 | 262.1 | 1.87× faster |
| Output reuse: greater | 512 × 3, float64 | 765.0 | 410.0 | 1.87× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 560.0 | 300.0 | 1.87× faster |
| Output reuse: amin | 512 × 3, float64 | 9,300.0 | 4,970.0 | 1.87× faster |
| frombuffer.writable | 3 elements | 170.5 | 91.0 | 1.87× faster |
| full | 1,024 elements | 655.0 | 349.5 | 1.87× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 750.0 | 400.0 | 1.88× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,000.0 | 1,600.0 | 1.88× faster |
| Output reuse: negative | 512 × 3, float64 | 450.0 | 240.0 | 1.88× faster |
| bitwise and | 3 elements | 254.0 | 135.3 | 1.88× faster |
| Output reuse: not equal | 512 × 3, float64 | 770.0 | 410.0 | 1.88× faster |
| Output reuse: less | 512 × 3, float64 | 770.0 | 410.0 | 1.88× faster |
| Output reuse: greater equal | 512 × 3, float64 | 770.0 | 410.0 | 1.88× faster |
| frombuffer.writable | 1,024 elements | 170.0 | 90.5 | 1.88× faster |
| radians | 3 elements | 232.4 | 123.7 | 1.88× faster |
| deg2rad | 3 elements | 234.8 | 124.9 | 1.88× faster |
| Output reuse: power | 512 × 3, float64 | 10,120.0 | 5,380.0 | 1.88× faster |
| unique: return counts | 512 elements | 7,245.0 | 3,850.0 | 1.88× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 320.0 | 170.0 | 1.88× faster |
| not equal | 1,024 elements | 586.8 | 311.6 | 1.88× faster |
| 2D vector component-wise division | pre-existing rows | 265.1 | 140.4 | 1.89× faster |
| logical xor | 3 elements | 256.1 | 135.6 | 1.89× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 340.0 | 180.0 | 1.89× faster |
| fmin.different | 3 elements | 257.5 | 136.0 | 1.89× faster |
| signbit | 3 elements | 250.0 | 132.0 | 1.89× faster |
| bitwise or | 3 elements | 255.7 | 135.0 | 1.89× faster |
| expm1 | 3 elements | 259.5 | 137.0 | 1.89× faster |
| Output reuse: log1p | 8 × 3, float64 | 360.0 | 190.0 | 1.89× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 910.0 | 480.0 | 1.90× faster |
| Output reuse: abs | 512 × 3, float64 | 455.0 | 240.0 | 1.90× faster |
| bitwise xor | 3 elements | 254.4 | 134.1 | 1.90× faster |
| nanmax | 1,024 elements, finite/NaN | 1,754.5 | 924.0 | 1.90× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 950.0 | 500.0 | 1.90× faster |
| log1p | 3 elements | 261.5 | 137.5 | 1.90× faster |
| exp | 3 elements | 256.0 | 134.5 | 1.90× faster |
| Arguments: sort descending | 512 × 3, float64 | 8,360.0 | 4,380.0 | 1.91× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| nanmin | 1,024 elements, finite/NaN | 1,763.0 | 922.5 | 1.91× faster |
| subtract | 1,024 elements | 505.1 | 263.9 | 1.91× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,150.0 | 600.0 | 1.92× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| degrees | 3 elements | 232.4 | 121.2 | 1.92× faster |
| integer mod | 3 elements, int64 | 254.5 | 132.7 | 1.92× faster |
| Output reuse: floor divide | 8 × 3, float64 | 605.0 | 315.0 | 1.92× faster |
| signbit | 1,024 elements | 395.0 | 205.5 | 1.92× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| Arguments: fromiter count | 8 Python integers | 520.0 | 270.0 | 1.93× faster |
| integer remainder | 3 elements, int64 | 255.4 | 132.6 | 1.93× faster |
| log2 | 3 elements | 255.5 | 132.5 | 1.93× faster |
| fromiter | 3 elements | 412.0 | 213.5 | 1.93× faster |
| rad2deg | 3 elements | 234.2 | 121.3 | 1.93× faster |
| integer not equal | 3 elements, int64 | 254.9 | 132.0 | 1.93× faster |
| true divide | 1,024 elements | 491.6 | 254.5 | 1.93× faster |
| integer less | 3 elements, int64 | 255.8 | 132.2 | 1.93× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,510.0 | 780.0 | 1.94× faster |
| divide | 1,024 elements | 484.8 | 250.2 | 1.94× faster |
| integer less equal | 3 elements, int64 | 255.4 | 131.7 | 1.94× faster |
| divmod | 1,024 elements | 7,847.3 | 4,043.0 | 1.94× faster |
| isscalar | 3 elements | 433.5 | 223.0 | 1.94× faster |
| integer greater equal | 3 elements, int64 | 256.0 | 131.6 | 1.95× faster |
| integer greater | 3 elements, int64 | 257.3 | 131.9 | 1.95× faster |
| Array method: flatten | 1,024 elements | 350.7 | 179.7 | 1.95× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,350.0 | 1,200.0 | 1.96× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,350.0 | 1,200.0 | 1.96× faster |
| integer operator.subtract | 1,024 elements, int64 | 486.8 | 247.8 | 1.96× faster |
| Array method: astype | 3 elements | 201.1 | 102.3 | 1.97× faster |
| log10 | 3 elements | 270.5 | 137.5 | 1.97× faster |
| right shift | 1,024 elements | 517.4 | 262.0 | 1.97× faster |
| integer equal | 3 elements, int64 | 258.7 | 131.0 | 1.97× faster |
| Array method: copy | 1,024 elements | 353.4 | 178.7 | 1.98× faster |
| rint | 1,024 elements | 433.0 | 218.5 | 1.98× faster |
| logical and | 1,024 elements | 999.6 | 504.0 | 1.98× faster |
| log | 3 elements | 256.0 | 129.0 | 1.98× faster |
| isscalar | 1,024 elements | 431.0 | 216.5 | 1.99× faster |
| not equal | 3 elements | 263.8 | 132.4 | 1.99× faster |
| logical or | 3 elements | 262.7 | 131.7 | 1.99× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 481.7 | 241.2 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 999.9 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 600.0 | 300.0 | 2.00× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,000.0 | 3,000.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,400.0 | 2,700.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,400.0 | 2,700.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,600.0 | 5,300.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 300.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 450.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 300.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 300.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,250.0 | 2.00× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 8,400.0 | 4,200.0 | 2.00× faster |
| sqrt out | 8 elements | 240.0 | 120.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 500.0 | 250.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,800.0 | 900.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 300.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 500.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 400.0 | 200.0 | 2.00× faster |
| equal | 3 elements | 264.2 | 132.1 | 2.00× faster |
| Arguments: bincount weights | 8 elements | 360.0 | 180.0 | 2.00× faster |
| Output reuse: cos | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: power | 8 × 3, float64 | 540.0 | 270.0 | 2.00× faster |
| Output reuse: copysign | 512 × 3, float64 | 960.0 | 480.0 | 2.00× faster |
| integer multiply | 1,024 elements, int64 | 764.2 | 381.9 | 2.00× faster |
| minimum | 1,024 elements | 496.1 | 247.4 | 2.01× faster |
| less | 3 elements | 264.9 | 132.1 | 2.01× faster |
| greater | 3 elements | 263.9 | 131.6 | 2.01× faster |
| less equal | 3 elements | 266.6 | 132.6 | 2.01× faster |
| greater equal | 3 elements | 265.9 | 132.1 | 2.01× faster |
| arctan2 | 3 elements | 277.3 | 137.5 | 2.02× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 487.2 | 241.5 | 2.02× faster |
| operator.divmod | 3 elements | 567.7 | 281.4 | 2.02× faster |
| maximum | 1,024 elements | 494.5 | 245.0 | 2.02× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,450.0 | 2,700.0 | 2.02× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,700.0 | 5,300.0 | 2.02× faster |
| integer operator.add | 3 elements, int64 | 266.5 | 132.0 | 2.02× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,300.0 | 5,100.0 | 2.02× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,300.0 | 5,100.0 | 2.02× faster |
| Output reuse: invert | 512 × 3, int64 | 465.0 | 230.0 | 2.02× faster |
| operator.xor | 1,024 elements | 488.5 | 241.6 | 2.02× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 8,300.0 | 4,100.0 | 2.02× faster |
| isfinite | 3 elements | 258.5 | 127.5 | 2.03× faster |
| isinf | 3 elements | 257.5 | 127.0 | 2.03× faster |
| isnan | 3 elements | 259.0 | 127.5 | 2.03× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,850.0 | 1,400.0 | 2.04× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,500.0 | 2,700.0 | 2.04× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,650.0 | 1,300.0 | 2.04× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,000.0 | 4,900.0 | 2.04× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,000.0 | 4,900.0 | 2.04× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,600.0 | 4,700.0 | 2.04× faster |
| frombuffer | 1,024 elements | 175.0 | 85.5 | 2.05× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 800.0 | 390.0 | 2.05× faster |
| frombuffer | 3 elements | 174.5 | 85.0 | 2.05× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,700.0 | 2.06× faster |
| Output reuse: log10 | 8 × 3, float64 | 350.0 | 170.0 | 2.06× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 330.0 | 160.0 | 2.06× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 6,400.0 | 3,100.0 | 2.06× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,900.0 | 1,400.0 | 2.07× faster |
| Array protocol: pickle | 3 int64 elements | 3,200.6 | 1,544.5 | 2.07× faster |
| Output reuse: fabs | 8 × 3, float64 | 280.0 | 135.0 | 2.07× faster |
| Output reuse: concatenate | 8 × 3, float64 | 560.0 | 270.0 | 2.07× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,750.0 | 4,700.0 | 2.07× faster |
| integer divmod | 3 elements, int64 | 553.2 | 266.6 | 2.08× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 810.0 | 390.0 | 2.08× faster |
| Output reuse: fmax | 512 × 3, float64 | 810.0 | 390.0 | 2.08× faster |
| full like | 1,024 elements | 808.5 | 389.0 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,250.0 | 2.08× faster |
| Output reuse: logical not | 8 × 3, float64 | 260.0 | 125.0 | 2.08× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,000.0 | 480.0 | 2.08× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,230.0 | 590.0 | 2.08× faster |
| Output reuse: arccos | 512 × 3, float64 | 5,490.0 | 2,630.0 | 2.09× faster |
| operator.left shift | 3 elements | 265.4 | 127.1 | 2.09× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 11,500.0 | 5,500.0 | 2.09× faster |
| Arguments: astype dtype | 8 × 3, float64 | 230.0 | 110.0 | 2.09× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 6,700.0 | 3,200.0 | 2.09× faster |
| shape | 3 elements | 164.5 | 78.5 | 2.10× faster |
| shape | 1,024 elements | 164.5 | 78.5 | 2.10× faster |
| linspace: dtype=float64 | 512 samples | 3,270.0 | 1,560.0 | 2.10× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,220.0 | 3,920.0 | 2.10× faster |
| round.decimals | 3 elements | 1,543.0 | 735.0 | 2.10× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,360.0 | 1,600.0 | 2.10× faster |
| left shift | 1,024 elements | 508.7 | 242.1 | 2.10× faster |
| operator.floordiv | 3 elements | 267.3 | 127.1 | 2.10× faster |
| Output reuse: sign | 512 × 3, float64 | 990.0 | 470.0 | 2.11× faster |
| Output reuse: vecdot | 8 × 3, float64 | 580.0 | 275.0 | 2.11× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,900.0 | 900.0 | 2.11× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11,300.0 | 5,350.0 | 2.11× faster |
| Output reuse: fmin | 512 × 3, float64 | 825.0 | 390.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| bincount | 3 elements | 274.5 | 129.5 | 2.12× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,550.0 | 1,200.0 | 2.12× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 850.0 | 400.0 | 2.12× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 850.0 | 400.0 | 2.12× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 850.0 | 400.0 | 2.12× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 850.0 | 400.0 | 2.12× faster |
| in-place floor divide | 1,024 elements | 1,700.0 | 800.0 | 2.12× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,870.0 | 880.0 | 2.12× faster |
| Output reuse: abs | 8 × 3, float64 | 255.0 | 120.0 | 2.12× faster |
| operator.right shift | 1,024 elements | 536.9 | 252.4 | 2.13× faster |
| operator.right shift | 3 elements | 265.9 | 125.0 | 2.13× faster |
| equal | 1,024 elements | 586.3 | 275.6 | 2.13× faster |
| less equal | 1,024 elements | 587.5 | 275.8 | 2.13× faster |
| integer operator.multiply | 1,024 elements, int64 | 777.9 | 365.1 | 2.13× faster |
| Output reuse: floor divide | 512 × 3, float64 | 12,490.0 | 5,860.0 | 2.13× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 405.0 | 190.0 | 2.13× faster |
| less | 1,024 elements | 586.0 | 274.7 | 2.13× faster |
| hypot | 3 elements | 258.2 | 121.0 | 2.13× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,350.0 | 1,100.0 | 2.14× faster |
| Output reuse: divmod | 512 × 3, float64 | 12,810.0 | 5,990.0 | 2.14× faster |
| integer operator.subtract | 3 elements, int64 | 271.2 | 126.8 | 2.14× faster |
| copy | 1,024 elements | 496.0 | 231.5 | 2.14× faster |
| greater | 1,024 elements | 590.2 | 274.9 | 2.15× faster |
| greater equal | 1,024 elements | 591.1 | 274.8 | 2.15× faster |
| copysign | 3 elements | 276.5 | 128.5 | 2.15× faster |
| expm1 | 1,024 elements | 2,954.0 | 1,372.5 | 2.15× faster |
| integer operator.multiply | 3 elements, int64 | 272.7 | 126.6 | 2.15× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,220.0 | 1,030.0 | 2.16× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 8,200.0 | 3,800.0 | 2.16× faster |
| tan | 1,024 elements | 3,711.7 | 1,714.8 | 2.16× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 650.0 | 300.0 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 650.0 | 300.0 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 650.0 | 300.0 | 2.17× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 650.0 | 300.0 | 2.17× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 650.0 | 300.0 | 2.17× faster |
| Output reuse: sign | 8 × 3, float64 | 260.0 | 120.0 | 2.17× faster |
| exp | 1,024 elements | 2,285.0 | 1,053.0 | 2.17× faster |
| Output reuse: rint | 8 × 3, float64 | 250.0 | 115.0 | 2.17× faster |
| Output reuse: exp | 512 × 3, float64 | 3,240.0 | 1,490.0 | 2.17× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 8,500.0 | 3,900.0 | 2.18× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,100.0 | 2.18× faster |
| result type | 3 elements | 143.4 | 65.7 | 2.18× faster |
| logical and | 3 elements | 264.2 | 120.9 | 2.19× faster |
| result type | 1,024 elements | 143.8 | 65.8 | 2.19× faster |
| around.decimals | 3 elements | 1,567.5 | 716.5 | 2.19× faster |
| integer operator.power | 3 elements, int64 | 266.4 | 121.7 | 2.19× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,000.0 | 2.20× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 330.0 | 150.0 | 2.20× faster |
| ones like | 1,024 elements | 973.5 | 442.5 | 2.20× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,940.0 | 880.0 | 2.20× faster |
| integer minimum | 3 elements, int64 | 254.2 | 115.2 | 2.21× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,650.0 | 1,200.0 | 2.21× faster |
| integer add | 1,024 elements, int64 | 467.4 | 211.6 | 2.21× faster |
| where(condition): 1d | 512 elements | 1,150.0 | 520.0 | 2.21× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,400.0 | 2.21× faster |
| integer maximum | 3 elements, int64 | 255.3 | 115.2 | 2.22× faster |
| integer operator.bitwise and | 3 elements, int64 | 268.1 | 120.9 | 2.22× faster |
| operator.xor | 3 elements | 266.8 | 120.1 | 2.22× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 450.0 | 2.22× faster |
| integer operator.bitwise or | 3 elements, int64 | 268.3 | 120.3 | 2.23× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,900.0 | 1,300.0 | 2.23× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,395.0 | 1,970.0 | 2.23× faster |
| operator.left shift | 1,024 elements | 522.4 | 233.8 | 2.23× faster |
| integer operator.remainder | 3 elements, int64 | 266.8 | 119.3 | 2.24× faster |
| arccos | 3 elements | 241.2 | 107.7 | 2.24× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,250.0 | 2.24× faster |
| Array method: max | 1,024 elements | 502.5 | 224.2 | 2.24× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,920.0 | 1,300.0 | 2.25× faster |
| squeeze | 1 × 16 × 64 | 241.5 | 107.5 | 2.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 899.9 | 400.0 | 2.25× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 800.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 800.0 | 2.25× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 400.0 | 2.25× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 450.0 | 200.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 900.0 | 400.0 | 2.25× faster |
| Output reuse: positive | 8 × 3, float64 | 270.0 | 120.0 | 2.25× faster |
| Output reuse: isfinite | 8 × 3, float64 | 270.0 | 120.0 | 2.25× faster |
| maximum | 3 elements | 260.2 | 115.6 | 2.25× faster |
| integer negative | 1,024 elements, int64 | 410.2 | 182.0 | 2.25× faster |
| Output reuse: add | 512 × 3, float64 | 620.0 | 275.0 | 2.25× faster |
| integer abs | 1,024 elements, int64 | 418.2 | 185.0 | 2.26× faster |
| Output reuse: negative | 8 × 3, float64 | 260.0 | 115.0 | 2.26× faster |
| integer absolute | 1,024 elements, int64 | 418.3 | 185.0 | 2.26× faster |
| arctan | 1,024 elements | 3,583.0 | 1,583.5 | 2.26× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,190.0 | 2,290.0 | 2.27× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 750.0 | 2.27× faster |
| Output reuse: arccos | 8 × 3, float64 | 340.0 | 150.0 | 2.27× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,100.0 | 2.27× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,000.0 | 440.0 | 2.27× faster |
| Output reuse: sqrt | 8 × 3, float64 | 250.0 | 110.0 | 2.27× faster |
| Output reuse: floor | 8 × 3, float64 | 250.0 | 110.0 | 2.27× faster |
| Output reuse: ceil | 8 × 3, float64 | 250.0 | 110.0 | 2.27× faster |
| Output reuse: signbit | 8 × 3, float64 | 250.0 | 110.0 | 2.27× faster |
| Output reuse: invert | 8 × 3, int64 | 250.0 | 110.0 | 2.27× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 245.7 | 107.7 | 2.28× faster |
| Arguments: interp period | 512 elements | 10,735.0 | 4,700.0 | 2.28× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,600.0 | 700.0 | 2.29× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,600.0 | 700.0 | 2.29× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,600.0 | 700.0 | 2.29× faster |
| minimum | 3 elements | 262.2 | 114.6 | 2.29× faster |
| Output reuse: cos | 512 × 3, float64 | 4,170.0 | 1,820.0 | 2.29× faster |
| integer positive | 1,024 elements, int64 | 419.6 | 183.1 | 2.29× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,900.0 | 1,700.0 | 2.29× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,900.0 | 1,700.0 | 2.29× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,010.0 | 440.0 | 2.30× faster |
| Output reuse: multiply | 512 × 3, float64 | 620.0 | 270.0 | 2.30× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,000.0 | 2.30× faster |
| Array method: min | 1,024 elements | 517.9 | 224.7 | 2.30× faster |
| integer operator.less equal | 3 elements, int64 | 270.0 | 117.1 | 2.31× faster |
| bitwise invert | 1,024 elements | 417.9 | 181.2 | 2.31× faster |
| floor | 1,024 elements | 414.7 | 179.8 | 2.31× faster |
| integer operator.less | 3 elements, int64 | 270.3 | 117.1 | 2.31× faster |
| bitwise not | 1,024 elements | 417.6 | 180.9 | 2.31× faster |
| invert | 1,024 elements | 417.7 | 180.8 | 2.31× faster |
| cos | 1,024 elements | 2,835.5 | 1,226.7 | 2.31× faster |
| ceil | 1,024 elements | 416.3 | 180.1 | 2.31× faster |
| logical not | 3 elements | 235.6 | 101.9 | 2.31× faster |
| Output reuse: subtract | 512 × 3, float64 | 625.0 | 270.0 | 2.31× faster |
| bitwise invert | 3 elements | 235.0 | 101.3 | 2.32× faster |
| sin | 3 elements | 242.5 | 104.5 | 2.32× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,500.0 | 2,800.0 | 2.32× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 650.0 | 280.0 | 2.32× faster |
| integer operator.equal | 3 elements, int64 | 272.1 | 117.2 | 2.32× faster |
| bitwise not | 3 elements | 235.5 | 101.4 | 2.32× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,800.0 | 6,800.0 | 2.32× faster |
| cos | 3 elements | 237.8 | 102.3 | 2.32× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,000.0 | 430.0 | 2.33× faster |
| tan | 3 elements | 241.1 | 103.6 | 2.33× faster |
| concatenate | 3 elements | 428.5 | 184.0 | 2.33× faster |
| concatenate | 1,024 elements | 857.5 | 368.0 | 2.33× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,400.0 | 6,600.0 | 2.33× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 700.0 | 300.0 | 2.33× faster |
| where(condition): 1d | 8 elements | 280.0 | 120.0 | 2.33× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 900.0 | 2.33× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 900.0 | 2.33× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 700.0 | 300.0 | 2.33× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,005.0 | 430.0 | 2.34× faster |
| integer operator.not equal | 3 elements, int64 | 271.5 | 116.1 | 2.34× faster |
| integer operator.greater equal | 3 elements, int64 | 274.1 | 117.1 | 2.34× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,700.0 | 6,700.0 | 2.34× faster |
| invert | 3 elements | 236.1 | 100.7 | 2.34× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 11,500.0 | 4,900.0 | 2.35× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,150.0 | 4,750.0 | 2.35× faster |
| integer operator.greater | 3 elements, int64 | 275.2 | 117.0 | 2.35× faster |
| indices | 32 × 32 | 2,407.0 | 1,023.0 | 2.35× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 16,000.0 | 6,800.0 | 2.35× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,000.0 | 5,100.0 | 2.35× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 400.0 | 170.0 | 2.35× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,300.0 | 6,500.0 | 2.35× faster |
| count nonzero | 3 elements | 219.0 | 93.0 | 2.35× faster |
| bool | scalar 1,024 | 182.5 | 77.5 | 2.35× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| Output reuse: sin | 8 × 3, float64 | 330.0 | 140.0 | 2.36× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,800.0 | 6,700.0 | 2.36× faster |
| linspace: retstep=True | 512 samples | 3,080.0 | 1,305.0 | 2.36× faster |
| Arguments: tobytes order | 8 × 3, float64 | 260.0 | 110.0 | 2.36× faster |
| Output reuse: isnan | 8 × 3, float64 | 260.0 | 110.0 | 2.36× faster |
| Output reuse: isinf | 8 × 3, float64 | 260.0 | 110.0 | 2.36× faster |
| bool | scalar 3 | 182.5 | 77.0 | 2.37× faster |
| integer absolute | 3 elements, int64 | 234.1 | 98.6 | 2.37× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,490.0 | 5,260.0 | 2.37× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,850.0 | 1,200.0 | 2.38× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,850.0 | 1,200.0 | 2.38× faster |
| Output reuse: divide | 8 × 3, float64 | 380.0 | 160.0 | 2.38× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 799.9 | 2.38× faster |
| integer negative | 3 elements, int64 | 237.8 | 100.0 | 2.38× faster |
| copy | 3 elements | 327.0 | 137.5 | 2.38× faster |
| integer abs | 3 elements, int64 | 234.5 | 98.6 | 2.38× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,500.0 | 6,500.0 | 2.38× faster |
| reshape | 1,024 elements | 443.0 | 185.5 | 2.39× faster |
| positive | 3 elements | 237.4 | 99.3 | 2.39× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,500.0 | 2,300.0 | 2.39× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,550.0 | 6,500.0 | 2.39× faster |
| prod | 1,024 elements | 2,129.5 | 890.0 | 2.39× faster |
| integer operator.add | 1,024 elements, int64 | 482.7 | 201.7 | 2.39× faster |
| integer positive | 3 elements, int64 | 236.6 | 98.7 | 2.40× faster |
| where(condition): 2d | 8 × 2 | 480.0 | 200.0 | 2.40× faster |
| Arguments: transpose axes | 8 × 3, float64 | 360.0 | 150.0 | 2.40× faster |
| Arguments: transpose axes | 512 × 3, float64 | 360.0 | 150.0 | 2.40× faster |
| integer operator.negative | 1,024 elements, int64 | 426.1 | 176.5 | 2.41× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,300.0 | 2,600.0 | 2.42× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,600.0 | 5,200.0 | 2.42× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 400.0 | 165.0 | 2.42× faster |
| integer operator.absolute | 1,024 elements, int64 | 435.8 | 179.5 | 2.43× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 700.0 | 2.43× faster |
| sign | 3 elements | 239.9 | 98.6 | 2.43× faster |
| around.decimals | 1,024 elements | 2,193.0 | 901.0 | 2.43× faster |
| Output reuse: add | 8 × 3, float64 | 390.0 | 160.0 | 2.44× faster |
| Output reuse: subtract | 8 × 3, float64 | 390.0 | 160.0 | 2.44× faster |
| Output reuse: fmin | 8 × 3, float64 | 390.0 | 160.0 | 2.44× faster |
| Output reuse: copysign | 8 × 3, float64 | 390.0 | 160.0 | 2.44× faster |
| Output reuse: sum | 512 × 3, float64 | 4,050.0 | 1,660.0 | 2.44× faster |
| Arguments: index range | 512 × 3, float64 | 17,180.0 | 7,030.0 | 2.44× faster |
| arcsin | 1,024 elements | 4,216.0 | 1,725.0 | 2.44× faster |
| where | 1,024 elements | 1,088.2 | 445.0 | 2.45× faster |
| pow | 1,024 elements | 6,824.8 | 2,784.9 | 2.45× faster |
| Array method: all | 1,024 elements | 1,148.3 | 467.9 | 2.45× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,100.0 | 2.45× faster |
| power | 1,024 elements | 6,823.1 | 2,777.1 | 2.46× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,160.0 | 2,500.0 | 2.46× faster |
| round.decimals | 1,024 elements | 2,234.5 | 906.0 | 2.47× faster |
| Output reuse: fmax | 8 × 3, float64 | 395.0 | 160.0 | 2.47× faster |
| operator.divmod | 1,024 elements | 1,927.8 | 780.5 | 2.47× faster |
| linspace: dtype=bool | 512 samples | 3,740.0 | 1,510.0 | 2.48× faster |
| isclose | 1,024 elements | 10,644.0 | 4,286.5 | 2.48× faster |
| integer operator.positive | 1,024 elements, int64 | 438.1 | 176.2 | 2.49× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,240.0 | 1,300.0 | 2.49× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,500.0 | 2,200.0 | 2.50× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,500.0 | 2,200.0 | 2.50× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,500.0 | 1,400.0 | 2.50× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 300.0 | 2.50× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 300.0 | 2.50× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,500.0 | 1,400.0 | 2.50× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 750.0 | 300.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 500.0 | 200.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 750.0 | 300.0 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 200.0 | 2.50× faster |
| in-place floor divide | 3 elements | 500.0 | 200.0 | 2.50× faster |
| in-place bitwise xor | 3 elements | 500.0 | 200.0 | 2.50× faster |
| in-place right shift | 3 elements | 500.0 | 200.0 | 2.50× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 550.0 | 220.0 | 2.50× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 375.0 | 150.0 | 2.50× faster |
| Output reuse: multiply | 8 × 3, float64 | 400.0 | 160.0 | 2.50× faster |
| integer divmod | 1,024 elements, int64 | 1,894.2 | 756.7 | 2.50× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 9,300.0 | 3,700.0 | 2.51× faster |
| arccos | 1,024 elements | 4,446.0 | 1,765.4 | 2.52× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,330.0 | 920.0 | 2.53× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,300.0 | 2.54× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 660.0 | 260.0 | 2.54× faster |
| Output reuse: remainder | 8 × 3, float64 | 610.0 | 240.0 | 2.54× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,600.0 | 2,200.0 | 2.55× faster |
| integer operator.invert | 1,024 elements, int64 | 433.6 | 170.2 | 2.55× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,200.0 | 4,000.0 | 2.55× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,020.0 | 400.0 | 2.55× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 900.0 | 2.56× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 900.0 | 2.56× faster |
| arange | 1,024 elements | 459.5 | 179.7 | 2.56× faster |
| mod | 1,024 elements | 7,494.0 | 2,927.8 | 2.56× faster |
| take | 1,024 elements | 2,450.5 | 956.5 | 2.56× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,100.0 | 3,550.0 | 2.56× faster |
| remainder | 1,024 elements | 7,501.5 | 2,922.9 | 2.57× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 700.0 | 2.57× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 350.0 | 2.57× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 350.0 | 2.57× faster |
| power | 3 elements | 275.9 | 107.2 | 2.57× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,300.0 | 4,000.0 | 2.58× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 670.0 | 260.0 | 2.58× faster |
| Output reuse: left shift | 512 × 3, int64 | 670.0 | 260.0 | 2.58× faster |
| Output reuse: right shift | 512 × 3, int64 | 670.0 | 260.0 | 2.58× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,600.0 | 4,500.0 | 2.58× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,600.0 | 4,500.0 | 2.58× faster |
| pow | 3 elements | 276.7 | 107.3 | 2.58× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,800.0 | 3,800.0 | 2.58× faster |
| abs | 3 elements | 239.8 | 92.9 | 2.58× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,200.0 | 2.58× faster |
| normalize | 1,024 elements | 1,904.4 | 737.1 | 2.58× faster |
| 3D vector absolute value | pre-existing rows | 238.4 | 92.2 | 2.59× faster |
| unravel index | 3 elements | 513.5 | 198.5 | 2.59× faster |
| logical or | 1,024 elements | 1,000.3 | 386.6 | 2.59× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,570.0 | 990.0 | 2.60× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,600.0 | 1,000.0 | 2.60× faster |
| absolute | 3 elements | 240.4 | 92.4 | 2.60× faster |
| sqrt | 3 elements | 233.6 | 89.7 | 2.60× faster |
| atleast 1d | 3 elements | 230.5 | 88.5 | 2.60× faster |
| logical xor | 1,024 elements | 910.4 | 349.5 | 2.60× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,900.0 | 3,800.0 | 2.61× faster |
| linspace: dtype=int64 | 512 samples | 4,075.0 | 1,560.0 | 2.61× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,500.0 | 4,400.0 | 2.61× faster |
| atleast 1d | 1,024 elements | 231.5 | 88.5 | 2.62× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,050.0 | 1,165.0 | 2.62× faster |
| integer power | 1,024 elements, int64 | 1,289.2 | 492.4 | 2.62× faster |
| transpose | 1 × 3 | 282.0 | 107.5 | 2.62× faster |
| column stack | 1,024 elements | 2,290.0 | 872.5 | 2.62× faster |
| 2D vector absolute value | pre-existing rows | 240.0 | 91.4 | 2.63× faster |
| Output reuse: sin | 512 × 3, float64 | 4,540.0 | 1,720.0 | 2.64× faster |
| integer pow | 1,024 elements, int64 | 1,291.1 | 488.7 | 2.64× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 305.5 | 115.5 | 2.65× faster |
| intp | scalar 1,024 | 198.5 | 75.0 | 2.65× faster |
| Arguments: reshape copy | 512 × 3, float64 | 980.0 | 370.0 | 2.65× faster |
| intp | scalar 3 | 199.0 | 75.0 | 2.65× faster |
| integer true divide | 1,024 elements, int64 | 1,665.3 | 626.7 | 2.66× faster |
| nonzero | 3 elements | 380.0 | 143.0 | 2.66× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 14,900.0 | 5,600.0 | 2.66× faster |
| negative | 3 elements | 240.1 | 90.2 | 2.66× faster |
| integer divide | 1,024 elements, int64 | 1,668.2 | 626.4 | 2.66× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 799.9 | 300.0 | 2.67× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 799.9 | 300.0 | 2.67× faster |
| variable-count repeat | 8 elements, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 800.0 | 300.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 600.0 | 2.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,200.0 | 4,200.0 | 2.67× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,400.0 | 2,400.0 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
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
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,400.0 | 900.0 | 2.67× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 400.0 | 150.0 | 2.67× faster |
| in-place power | 1,024 elements | 800.0 | 300.0 | 2.67× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 680.0 | 255.0 | 2.67× faster |
| add | 3 elements | 257.5 | 96.2 | 2.68× faster |
| transpose | 16 × 64 | 288.0 | 107.5 | 2.68× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 14,700.0 | 5,450.0 | 2.70× faster |
| int64 | scalar 3 | 201.0 | 74.5 | 2.70× faster |
| sinh | 1,024 elements | 4,922.5 | 1,822.0 | 2.70× faster |
| Output reuse: sinh | 512 × 3, float64 | 7,160.0 | 2,650.0 | 2.70× faster |
| integer operator.negative | 3 elements, int64 | 251.6 | 93.1 | 2.70× faster |
| integer floor divide | 1,024 elements, int64 | 1,394.7 | 515.7 | 2.70× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,100.0 | 4,100.0 | 2.71× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,500.0 | 2,400.0 | 2.71× faster |
| integer operator.invert | 3 elements, int64 | 251.2 | 92.6 | 2.71× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 950.0 | 350.0 | 2.71× faster |
| ceil | 3 elements | 236.6 | 87.0 | 2.72× faster |
| Arguments: tobytes order | 512 × 3, float64 | 980.0 | 360.0 | 2.72× faster |
| int64 | scalar 1,024 | 205.0 | 75.0 | 2.73× faster |
| floor | 3 elements | 237.2 | 86.6 | 2.74× faster |
| integer operator.absolute | 3 elements, int64 | 249.1 | 90.8 | 2.74× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,000.0 | 4,000.0 | 2.75× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 800.0 | 2.75× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,100.0 | 400.0 | 2.75× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,200.0 | 800.0 | 2.75× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 400.0 | 2.75× faster |
| integer remainder | 1,024 elements, int64 | 1,394.4 | 506.5 | 2.75× faster |
| Array method: prod | 3 elements | 441.0 | 160.0 | 2.76× faster |
| integer operator.power | 1,024 elements, int64 | 1,303.8 | 473.0 | 2.76× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,100.0 | 3,300.0 | 2.76× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 16,000.0 | 5,800.0 | 2.76× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 16,000.0 | 5,800.0 | 2.76× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 16,000.0 | 5,800.0 | 2.76× faster |
| integer mod | 1,024 elements, int64 | 1,391.6 | 504.3 | 2.76× faster |
| integer operator.positive | 3 elements, int64 | 249.2 | 90.1 | 2.77× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 16,050.0 | 5,800.0 | 2.77× faster |
| 2D vector unary plus | pre-existing rows | 248.0 | 89.6 | 2.77× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,500.0 | 5,600.0 | 2.77× faster |
| 3D vector unary plus | pre-existing rows | 248.9 | 89.6 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,600.0 | 5,600.0 | 2.79× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,600.0 | 5,600.0 | 2.79× faster |
| Output reuse: minimum | 8 × 3, float64 | 390.0 | 140.0 | 2.79× faster |
| multiply | 3 elements | 256.7 | 92.0 | 2.79× faster |
| arange | 3 elements | 266.2 | 95.4 | 2.79× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,340.0 | 4,060.0 | 2.79× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,750.0 | 1,700.0 | 2.79× faster |
| subtract | 3 elements | 255.7 | 91.5 | 2.79× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,698.9 | 607.7 | 2.80× faster |
| allclose | 1,024 elements | 11,757.0 | 4,205.0 | 2.80× faster |
| operator.floordiv | 1,024 elements | 1,405.0 | 502.5 | 2.80× faster |
| reshape | 3 elements | 466.5 | 166.5 | 2.80× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,700.0 | 5,600.0 | 2.80× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,450.0 | 2,300.0 | 2.80× faster |
| 2D vector addition | indexed row, tuple as right operand | 515.8 | 183.5 | 2.81× faster |
| frombuffer.offset | 1,024 elements | 337.5 | 120.0 | 2.81× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,700.0 | 3,800.0 | 2.82× faster |
| sign | 1,024 elements | 947.6 | 335.8 | 2.82× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,800.0 | 1,700.0 | 2.82× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 850.0 | 2.82× faster |
| where(condition): 2d | 512 × 2 | 4,240.0 | 1,500.0 | 2.83× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,000.0 | 4,950.0 | 2.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,100.0 | 1,800.0 | 2.83× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 850.0 | 300.0 | 2.83× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,100.0 | 3,200.0 | 2.84× faster |
| Output reuse: var | 512 × 3, float64 | 13,115.0 | 4,610.0 | 2.84× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,550.0 | 2,300.0 | 2.85× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,407.7 | 493.7 | 2.85× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,340.0 | 820.0 | 2.85× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 520.3 | 182.3 | 2.85× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,000.0 | 2,100.0 | 2.86× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,000.0 | 700.0 | 2.86× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,000.0 | 350.0 | 2.86× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,000.0 | 700.0 | 2.86× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,000.0 | 1,750.0 | 2.86× faster |
| Output reuse: not equal | 8 × 3, float64 | 400.0 | 140.0 | 2.86× faster |
| linspace: endpoint=False | 512 samples | 2,860.0 | 1,000.0 | 2.86× faster |
| divmod | 3 elements | 574.6 | 200.2 | 2.87× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 532.2 | 185.4 | 2.87× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 8,900.0 | 3,100.0 | 2.87× faster |
| unravel index | 1,024 elements | 1,969.5 | 686.0 | 2.87× faster |
| Array method: sum | 1,024 elements | 590.0 | 205.3 | 2.87× faster |
| frombuffer.offset | 3 elements | 343.5 | 119.5 | 2.87× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,300.0 | 800.0 | 2.88× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 800.0 | 2.88× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 800.0 | 2.88× faster |
| Arguments: reshape copy | 8 × 3, float64 | 690.0 | 240.0 | 2.88× faster |
| Array method: min | 3 elements | 400.6 | 139.1 | 2.88× faster |
| log2 | 1,024 elements | 3,105.0 | 1,076.5 | 2.88× faster |
| sort | 1,024 elements, non-monotonic, repeated | 11,270.0 | 3,903.0 | 2.89× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 900.0 | 2.89× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 14,300.0 | 4,950.0 | 2.89× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,700.0 | 3,700.0 | 2.89× faster |
| array equiv | 1,024 elements | 1,465.0 | 506.5 | 2.89× faster |
| array equiv | 3 elements | 1,046.5 | 360.5 | 2.90× faster |
| Array method: max | 3 elements | 405.7 | 139.7 | 2.90× faster |
| log | 1,024 elements | 3,135.5 | 1,079.5 | 2.90× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,100.0 | 2,100.0 | 2.90× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 930.0 | 320.0 | 2.91× faster |
| matmul | 1,024 elements | 903.1 | 310.6 | 2.91× faster |
| outer | 1,024 elements | 7,182.0 | 2,469.5 | 2.91× faster |
| array equal | 1,024 elements | 1,301.5 | 447.0 | 2.91× faster |
| sum method: out | 8 × 4 × 3, float64 | 990.0 | 340.0 | 2.91× faster |
| atleast 2d | 1,024 elements | 402.0 | 138.0 | 2.91× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,200.0 | 2.92× faster |
| diag | 32 elements | 951.5 | 326.0 | 2.92× faster |
| empty like | 1,024 elements | 336.0 | 115.0 | 2.92× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| atleast 2d | 3 elements | 402.0 | 137.5 | 2.92× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,480.0 | 1,530.0 | 2.93× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,050.0 | 700.0 | 2.93× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,500.0 | 850.0 | 2.94× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 560.0 | 190.0 | 2.95× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 544.2 | 184.6 | 2.95× faster |
| fliplr | 1,024 elements | 265.5 | 90.0 | 2.95× faster |
| fliplr | 3 elements | 267.0 | 90.5 | 2.95× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 525.7 | 178.0 | 2.95× faster |
| Output reuse: log | 512 × 3, float64 | 4,520.0 | 1,530.0 | 2.95× faster |
| log1p | 1,024 elements | 4,846.0 | 1,636.5 | 2.96× faster |
| Output reuse: equal | 8 × 3, float64 | 400.0 | 135.0 | 2.96× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 8,900.0 | 3,000.0 | 2.97× faster |
| Arguments: var correction | 512 × 3, float64 | 13,250.0 | 4,465.0 | 2.97× faster |
| linalg.norm | 1,024 elements | 1,218.5 | 409.1 | 2.98× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,060.0 | 2,370.0 | 2.98× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,250.0 | 4,440.0 | 2.98× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,355.0 | 4,475.0 | 2.98× faster |
| array equal | 3 elements | 904.5 | 303.0 | 2.99× faster |
| 2D vector addition | indexed row, tuple as left operand | 530.0 | 177.5 | 2.99× faster |
| squeeze | 1 × 3 | 249.5 | 83.5 | 2.99× faster |
| variable-count repeat | 8 elements, float64, contiguous | 900.0 | 300.0 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 600.0 | 200.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,650.0 | 550.0 | 3.00× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,600.0 | 2,200.0 | 3.00× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,000.0 | 2,000.0 | 3.00× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,900.0 | 2,300.0 | 3.00× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,900.0 | 2,300.0 | 3.00× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,900.0 | 2,300.0 | 3.00× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 200.0 | 3.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 200.0 | 3.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 800.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 600.0 | 200.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 600.0 | 200.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 300.0 | 100.0 | 3.00× faster |
| in-place bitwise and | 3 elements | 600.0 | 200.0 | 3.00× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 420.0 | 140.0 | 3.00× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 531.5 | 177.0 | 3.00× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 555.6 | 184.9 | 3.00× faster |
| 3D vector addition | indexed row, tuple as right operand | 552.4 | 183.7 | 3.01× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 520.8 | 172.8 | 3.01× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,950.0 | 2,300.0 | 3.02× faster |
| arctan2 | 1,024 elements | 8,660.9 | 2,863.5 | 3.02× faster |
| isneginf | 1,024 elements | 1,244.0 | 411.0 | 3.03× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 544.3 | 179.5 | 3.03× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 520.7 | 171.7 | 3.03× faster |
| Arguments: index range | 8 × 3, float64 | 1,260.0 | 415.0 | 3.04× faster |
| Array method: astype | 1,024 elements | 630.4 | 207.1 | 3.04× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,500.0 | 4,100.0 | 3.05× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,500.0 | 4,100.0 | 3.05× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,050.0 | 1,000.0 | 3.05× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,100.0 | 2,000.0 | 3.05× faster |
| clip | 1,024 elements | 1,944.6 | 637.1 | 3.05× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,800.0 | 1,900.0 | 3.05× faster |
| 3D vector negation | pre-existing rows | 253.4 | 83.0 | 3.05× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,450.0 | 800.0 | 3.06× faster |
| Output reuse: std | 512 × 3, float64 | 13,680.0 | 4,460.0 | 3.07× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,900.0 | 4,200.0 | 3.07× faster |
| Output reuse: clip | 8 × 3, float64 | 1,230.0 | 400.0 | 3.08× faster |
| Output reuse: maximum | 8 × 3, float64 | 400.0 | 130.0 | 3.08× faster |
| Output reuse: less equal | 8 × 3, float64 | 400.0 | 130.0 | 3.08× faster |
| Output reuse: greater equal | 8 × 3, float64 | 400.0 | 130.0 | 3.08× faster |
| 3D vector addition | indexed row, tuple as left operand | 550.5 | 178.8 | 3.08× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,850.0 | 1,900.0 | 3.08× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 553.6 | 179.8 | 3.08× faster |
| 2D vector negation | pre-existing rows | 253.2 | 82.2 | 3.08× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,400.0 | 1,100.0 | 3.09× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,115.0 | 1,330.0 | 3.09× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,500.0 | 2,100.0 | 3.10× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,500.0 | 2,100.0 | 3.10× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 1,000.0 | 3.10× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,000.0 | 3.10× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,100.0 | 1,000.0 | 3.10× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 540.2 | 174.0 | 3.10× faster |
| random.rand | 1,024 elements | 3,772.0 | 1,214.0 | 3.11× faster |
| Array method: any | 3 elements | 734.0 | 236.0 | 3.11× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| Output reuse: less | 8 × 3, float64 | 405.0 | 130.0 | 3.12× faster |
| Output reuse: greater | 8 × 3, float64 | 405.0 | 130.0 | 3.12× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 545.1 | 174.8 | 3.12× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,550.0 | 2,100.0 | 3.12× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,500.0 | 800.0 | 3.12× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,250.0 | 720.0 | 3.12× faster |
| squared distance | 1,024 elements | 1,369.3 | 437.6 | 3.13× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,950.0 | 1,900.0 | 3.13× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,850.0 | 4,100.0 | 3.13× faster |
| 3D vector addition | pre-existing rows | 269.8 | 85.9 | 3.14× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 700.0 | 3.14× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 699.9 | 3.14× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,665.0 | 1,480.0 | 3.15× faster |
| flip | 1,024 elements | 348.5 | 110.5 | 3.15× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,830.0 | 580.0 | 3.16× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,830.0 | 580.0 | 3.16× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,000.0 | 1,900.0 | 3.16× faster |
| diagonal | 1 × 3 | 489.5 | 155.0 | 3.16× faster |
| 2D vector subtraction | existing row, tuple as right operand | 422.0 | 133.6 | 3.16× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,310.0 | 730.0 | 3.16× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| diagonal | 32 × 32 | 491.0 | 155.0 | 3.17× faster |
| 2D vector addition | existing row, tuple as right operand | 425.6 | 134.3 | 3.17× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,255.0 | 710.0 | 3.18× faster |
| 2D vector addition | pre-existing rows | 269.1 | 84.6 | 3.18× faster |
| vstack | 1,024 elements | 1,924.5 | 605.0 | 3.18× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| Arguments: take clip | 8 × 3, float64 | 700.0 | 220.0 | 3.18× faster |
| Output reuse: round | 512 × 3, float64 | 860.0 | 270.0 | 3.19× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,230.0 | 700.0 | 3.19× faster |
| flip | 3 elements | 355.0 | 111.0 | 3.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 800.0 | 250.0 | 3.20× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 250.0 | 3.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 800.0 | 250.0 | 3.20× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,770.0 | 4,300.0 | 3.20× faster |
| eye | 32 × 32 | 1,020.5 | 318.5 | 3.20× faster |
| Output reuse: hypot | 8 × 3, float64 | 450.0 | 140.0 | 3.21× faster |
| 3D vector subtraction | pre-existing rows | 267.0 | 83.0 | 3.22× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,870.0 | 4,310.0 | 3.22× faster |
| Arguments: std correction | 512 × 3, float64 | 13,840.0 | 4,300.0 | 3.22× faster |
| Output reuse: logical not | 512 × 3, float64 | 840.0 | 260.0 | 3.23× faster |
| diag | 3 elements | 741.5 | 229.0 | 3.24× faster |
| Arguments: fromiter count | 512 Python integers | 7,060.0 | 2,180.0 | 3.24× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,510.0 | 465.0 | 3.25× faster |
| determinant | 32 × 32 | 6,311.9 | 1,943.1 | 3.25× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 650.0 | 200.0 | 3.25× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 650.0 | 200.0 | 3.25× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 650.0 | 200.0 | 3.25× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,560.0 | 480.0 | 3.25× faster |
| Arguments: searchsorted right | 8 elements | 650.0 | 200.0 | 3.25× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,690.0 | 520.0 | 3.25× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 433.9 | 133.3 | 3.26× faster |
| 2D vector subtraction | existing row, tuple as left operand | 425.5 | 130.6 | 3.26× faster |
| 2D vector subtraction | pre-existing rows | 267.3 | 81.8 | 3.27× faster |
| sort | 3 elements, non-monotonic | 595.0 | 182.0 | 3.27× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,080.0 | 330.0 | 3.27× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,410.0 | 1,340.0 | 3.29× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 20,300.0 | 6,150.0 | 3.30× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,100.0 | 2,150.0 | 3.30× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,550.0 | 3,800.0 | 3.30× faster |
| 3D vector addition | existing row, tuple as right operand | 451.1 | 136.4 | 3.31× faster |
| linalg.det | 32 × 32 | 6,452.3 | 1,950.5 | 3.31× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,340.0 | 705.0 | 3.32× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 830.0 | 250.0 | 3.32× faster |
| 3D vector subtraction | existing row, tuple as right operand | 450.7 | 135.7 | 3.32× faster |
| integer divide | 3 elements, int64 | 528.0 | 158.9 | 3.32× faster |
| 2D vector addition | existing row, tuple as left operand | 431.3 | 129.6 | 3.33× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,650.0 | 3,800.0 | 3.33× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,000.0 | 300.0 | 3.33× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,000.0 | 300.0 | 3.33× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,000.0 | 2,100.0 | 3.33× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,000.0 | 1,800.0 | 3.33× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 13,000.0 | 3,900.0 | 3.33× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,000.0 | 300.0 | 3.33× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,000.0 | 6,000.0 | 3.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 300.0 | 3.33× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,000.0 | 300.0 | 3.33× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 500.0 | 150.0 | 3.33× faster |
| in-place bitwise or | 3 elements | 500.0 | 150.0 | 3.33× faster |
| Output reuse: positive | 512 × 3, float64 | 800.0 | 240.0 | 3.33× faster |
| operator.matmul | 1,024 elements | 938.5 | 281.5 | 3.33× faster |
| fromiter | 1,024 elements | 13,640.5 | 4,087.5 | 3.34× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 434.6 | 130.1 | 3.34× faster |
| trace | 32 × 32 | 715.5 | 214.0 | 3.34× faster |
| count nonzero | 1,024 elements | 577.0 | 172.5 | 3.34× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,875.0 | 560.0 | 3.35× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,900.0 | 3,850.0 | 3.35× faster |
| cumprod | 1,024 elements | 4,248.1 | 1,267.7 | 3.35× faster |
| 2D vector component-wise multiplication | pre-existing rows | 271.1 | 80.8 | 3.36× faster |
| matmul | 3 elements | 476.7 | 142.0 | 3.36× faster |
| Arguments: index tuple | 8 × 3, float64 | 940.0 | 280.0 | 3.36× faster |
| 3D vector component-wise multiplication | pre-existing rows | 275.0 | 81.9 | 3.36× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,060.0 | 2,100.0 | 3.36× faster |
| repeat | 1,024 elements | 1,729.0 | 513.0 | 3.37× faster |
| integer true divide | 3 elements, int64 | 534.9 | 158.7 | 3.37× faster |
| random.uniform | 1,024 elements | 4,569.0 | 1,353.0 | 3.38× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 457.4 | 135.3 | 3.38× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,100.0 | 2,100.0 | 3.38× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,100.0 | 2,100.0 | 3.38× faster |
| random.rand | 3 elements | 409.5 | 121.0 | 3.38× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 440.0 | 130.0 | 3.38× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,100.0 | 1,800.0 | 3.39× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,400.0 | 1,000.0 | 3.40× faster |
| in-place mod | 1,024 elements | 1,700.0 | 500.0 | 3.40× faster |
| dot | 1,024 elements | 817.3 | 240.3 | 3.40× faster |
| vecdot | 3 elements | 439.0 | 129.0 | 3.40× faster |
| column stack | 3 elements | 1,308.5 | 384.5 | 3.40× faster |
| eye | 2 × 2 | 737.0 | 216.5 | 3.40× faster |
| Arguments: index tuple | 512 × 3, float64 | 920.0 | 270.0 | 3.41× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 429.4 | 125.9 | 3.41× faster |
| 3D vector addition | existing row, tuple as left operand | 446.8 | 131.0 | 3.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,100.0 | 1,200.0 | 3.42× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 423.8 | 124.0 | 3.42× faster |
| 3D vector subtraction | existing row, tuple as left operand | 453.4 | 132.5 | 3.42× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 260.5 | 76.0 | 3.43× faster |
| Arguments: take wrap | 8 × 3, float64 | 720.0 | 210.0 | 3.43× faster |
| Arguments: unique equal nan | 512 elements | 7,720.0 | 2,250.0 | 3.43× faster |
| Output reuse: mean | 512 × 3, float64 | 5,230.0 | 1,520.0 | 3.44× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| positive | 1,024 elements | 632.7 | 183.1 | 3.46× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 450.0 | 130.0 | 3.46× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 450.0 | 130.0 | 3.46× faster |
| Output reuse: left shift | 8 × 3, int64 | 450.0 | 130.0 | 3.46× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,250.0 | 360.0 | 3.47× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 459.1 | 131.8 | 3.48× faster |
| inner | 1,024 elements | 963.0 | 275.5 | 3.50× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 200.0 | 3.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 200.0 | 3.50× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 700.0 | 200.0 | 3.50× faster |
| in-place bitwise and | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| in-place bitwise or | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| in-place left shift | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| in-place right shift | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,620.0 | 1,320.0 | 3.50× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,680.0 | 480.0 | 3.50× faster |
| vstack | 3 elements | 1,406.5 | 398.5 | 3.53× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,240.0 | 1,200.0 | 3.53× faster |
| sin | 1,024 elements | 4,099.4 | 1,158.7 | 3.54× faster |
| Output reuse: right shift | 8 × 3, int64 | 460.0 | 130.0 | 3.54× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 451.7 | 127.6 | 3.54× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 2,700.0 | 3.59× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 452.0 | 125.8 | 3.59× faster |
| trace | 1 × 3 | 698.0 | 194.0 | 3.60× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,600.0 | 1,000.0 | 3.60× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,600.0 | 1,000.0 | 3.60× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,265.0 | 350.0 | 3.61× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,900.0 | 800.0 | 3.62× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,900.0 | 800.0 | 3.62× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,000.0 | 1,100.0 | 3.64× faster |
| meshgrid | two 32-element vectors | 6,982.0 | 1,919.5 | 3.64× faster |
| diff | 1,024 elements | 1,583.5 | 435.0 | 3.64× faster |
| Output reuse: prod | 512 × 3, float64 | 3,860.0 | 1,060.0 | 3.64× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,970.0 | 1,090.0 | 3.64× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,600.0 | 2,900.0 | 3.66× faster |
| Output reuse: argmin | 8 × 3, float64 | 640.0 | 175.0 | 3.66× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 431.1 | 117.8 | 3.66× faster |
| Array protocol: iter | 1,024 int64 elements | 19,193.0 | 5,241.4 | 3.66× faster |
| all | 1,024 elements | 1,577.4 | 430.6 | 3.66× faster |
| stack | 1,024 elements | 1,868.0 | 509.5 | 3.67× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 9,900.0 | 2,700.0 | 3.67× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 900.0 | 3.67× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 600.0 | 3.67× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 600.0 | 3.67× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,100.0 | 300.0 | 3.67× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,100.0 | 300.0 | 3.67× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,200.0 | 2,500.0 | 3.68× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,200.0 | 2,500.0 | 3.68× faster |
| arcsinh | 1,024 elements | 6,713.0 | 1,823.5 | 3.68× faster |
| ravel multi index | 3 elements | 624.0 | 169.5 | 3.68× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 950.0 | 3.68× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,950.0 | 800.0 | 3.69× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,900.0 | 1,600.0 | 3.69× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,900.0 | 1,600.0 | 3.69× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 9,810.0 | 2,655.0 | 3.69× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,627.0 | 5,304.8 | 3.70× faster |
| take | 3 elements | 622.0 | 168.0 | 3.70× faster |
| cross | 1,024 × 3 | 16,715.5 | 4,510.2 | 3.71× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,600.0 | 700.0 | 3.71× faster |
| diff | 3 elements | 1,319.0 | 354.0 | 3.73× faster |
| Arguments: astype dtype | 512 × 3, float64 | 895.0 | 240.0 | 3.73× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,350.2 | 361.9 | 3.73× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,760.0 | 470.0 | 3.74× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 399.9 | 3.75× faster |
| Array protocol: iter | 3 int64 elements | 387.7 | 103.1 | 3.76× faster |
| Output reuse: argmax | 8 × 3, float64 | 640.0 | 170.0 | 3.76× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,900.0 | 1,300.0 | 3.77× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,900.0 | 1,300.0 | 3.77× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 900.0 | 3.78× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 3,400.0 | 900.0 | 3.78× faster |
| squared length | 1,024 elements | 872.2 | 230.5 | 3.78× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,600.0 | 2,800.0 | 3.79× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,780.0 | 470.0 | 3.79× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 950.0 | 3.79× faster |
| distance | 1,024 elements | 1,801.9 | 473.9 | 3.80× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,660.0 | 1,220.0 | 3.82× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,380.0 | 1,670.0 | 3.82× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 31,140.0 | 8,150.0 | 3.82× faster |
| rollaxis | 16 × 64 | 510.5 | 133.5 | 3.82× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,575.0 | 1,455.0 | 3.83× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,300.0 | 600.0 | 3.83× faster |
| rollaxis | 1 × 3 | 510.5 | 133.0 | 3.84× faster |
| integer operator.matmul | 3 elements, int64 | 474.1 | 123.4 | 3.84× faster |
| rad2deg | 1,024 elements | 1,198.6 | 311.8 | 3.84× faster |
| broadcast arrays | 1,024 elements | 817.5 | 212.5 | 3.85× faster |
| degrees | 1,024 elements | 1,199.9 | 311.8 | 3.85× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,270.0 | 330.0 | 3.85× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,310.0 | 340.0 | 3.85× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 27,825.0 | 7,220.0 | 3.85× faster |
| Arguments: take clip | 512 × 3, float64 | 3,700.0 | 960.0 | 3.85× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 580.0 | 150.0 | 3.87× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,550.0 | 400.0 | 3.88× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 799.9 | 3.88× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 31,440.0 | 8,100.0 | 3.88× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 900.0 | 3.89× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 900.0 | 3.89× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 899.9 | 3.89× faster |
| identity | 32 × 32 | 1,370.5 | 352.0 | 3.89× faster |
| broadcast arrays | 3 elements | 823.5 | 211.5 | 3.89× faster |
| integer operator.true divide | 3 elements, int64 | 548.3 | 140.8 | 3.89× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,900.0 | 1,000.0 | 3.90× faster |
| Arguments: full like shape | 8 × 3, float64 | 820.0 | 210.0 | 3.90× faster |
| argmax | 1,024 elements | 1,192.5 | 304.0 | 3.92× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,650.0 | 420.0 | 3.93× faster |
| isposinf | 1,024 elements | 1,617.0 | 411.0 | 3.93× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,890.0 | 480.0 | 3.94× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,625.0 | 410.0 | 3.96× faster |
| Array protocol: repr | 1,024 int64 elements | 15,891.0 | 4,001.9 | 3.97× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,115.0 | 280.0 | 3.98× faster |
| in-place bitwise xor | 1,024 elements | 799.9 | 200.0 | 4.00× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 600.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 350.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 200.0 | 4.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 200.0 | 4.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 200.0 | 4.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,000.0 | 250.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 800.0 | 200.0 | 4.00× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 800.0 | 200.0 | 4.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 400.0 | 100.0 | 4.00× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,200.0 | 799.9 | 4.00× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,495.0 | 7,120.0 | 4.00× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,110.0 | 275.0 | 4.04× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 850.0 | 210.0 | 4.05× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 810.0 | 200.0 | 4.05× faster |
| full like | 3 elements | 622.5 | 153.5 | 4.06× faster |
| flatnonzero | 3 elements | 771.5 | 190.0 | 4.06× faster |
| unique: return index | 512 elements | 13,160.0 | 3,240.0 | 4.06× faster |
| sin out | 512 elements | 2,725.0 | 670.0 | 4.07× faster |
| ix  | 1,024 elements | 1,464.8 | 359.7 | 4.07× faster |
| interp.unordered | 3 elements | 639.5 | 157.0 | 4.07× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,380.0 | 1,320.0 | 4.08× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,590.0 | 390.0 | 4.08× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,510.0 | 860.0 | 4.08× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 860.0 | 210.0 | 4.10× faster |
| vecdot | 1,024 elements | 882.0 | 215.0 | 4.10× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 900.0 | 4.11× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,650.0 | 400.0 | 4.12× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,470.0 | 1,320.0 | 4.14× faster |
| moveaxis | 1 × 3 | 1,734.5 | 418.0 | 4.15× faster |
| Arguments: ones like shape | 8 × 3, float64 | 830.0 | 200.0 | 4.15× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 13,700.0 | 3,300.0 | 4.15× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,700.0 | 650.0 | 4.15× faster |
| where | 3 elements | 488.9 | 117.4 | 4.16× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 600.0 | 4.17× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,500.0 | 600.0 | 4.17× faster |
| moveaxis | 16 × 64 | 1,731.5 | 415.5 | 4.17× faster |
| ptp | 1,024 elements | 1,528.0 | 366.0 | 4.17× faster |
| Output reuse: stack | 8 × 3, float64 | 1,630.0 | 390.0 | 4.18× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 500.0 | 4.20× faster |
| around | 1,024 elements | 903.5 | 214.5 | 4.21× faster |
| broadcast shapes | 1,024 elements | 817.5 | 194.0 | 4.21× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,950.0 | 700.0 | 4.21× faster |
| cumsum | 1,024 elements | 4,236.0 | 1,002.5 | 4.23× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,600.0 | 850.0 | 4.24× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 850.0 | 4.24× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 400.0 | 4.25× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,550.0 | 600.0 | 4.25× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 800.0 | 4.25× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 850.0 | 200.0 | 4.25× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 850.0 | 200.0 | 4.25× faster |
| hypot | 1,024 elements | 3,034.8 | 713.9 | 4.25× faster |
| repeat | 3 elements | 560.0 | 131.5 | 4.26× faster |
| ix  | 3 elements | 1,475.9 | 346.5 | 4.26× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,090.0 | 490.0 | 4.27× faster |
| full | 3 elements | 480.5 | 112.5 | 4.27× faster |
| identity | 2 × 2 | 1,053.5 | 246.0 | 4.28× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,185.0 | 510.0 | 4.28× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| broadcast shapes | 3 elements | 840.5 | 195.5 | 4.30× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,300.0 | 1,000.0 | 4.30× faster |
| Array method: mean | 1,024 elements | 1,546.5 | 359.0 | 4.31× faster |
| Array protocol: contains | 1,024 int64 elements | 1,124.2 | 259.6 | 4.33× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,300.0 | 300.0 | 4.33× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 780.0 | 180.0 | 4.33× faster |
| interp.unordered | 1,024 elements | 48,522.0 | 11,187.5 | 4.34× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,130.0 | 260.0 | 4.35× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,400.0 | 550.0 | 4.36× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| log10 | 1,024 elements | 4,703.5 | 1,075.0 | 4.38× faster |
| interp | 3 elements | 660.5 | 150.5 | 4.39× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,200.0 | 500.0 | 4.40× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 500.0 | 4.40× faster |
| stack | 3 elements | 1,369.6 | 310.6 | 4.41× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,640.0 | 370.0 | 4.43× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,820.0 | 410.0 | 4.44× faster |
| 2D vector cross product | pre-existing rows | 314.0 | 70.4 | 4.46× faster |
| Output reuse: log10 | 512 × 3, float64 | 6,830.0 | 1,525.0 | 4.48× faster |
| searchsorted | 3 elements | 618.5 | 137.5 | 4.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 400.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 400.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 400.0 | 4.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 13,500.0 | 3,000.0 | 4.50× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,800.0 | 400.0 | 4.50× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,700.0 | 600.0 | 4.50× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,700.0 | 600.0 | 4.50× faster |
| round | 1,024 elements | 816.7 | 181.4 | 4.50× faster |
| operator.matmul | 3 elements | 493.0 | 109.5 | 4.50× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,120.0 | 470.0 | 4.51× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,760.0 | 390.0 | 4.51× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,600.0 | 350.0 | 4.57× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 350.0 | 4.57× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 350.0 | 4.57× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,300.0 | 500.0 | 4.60× faster |
| hstack | 1,024 elements | 1,420.1 | 308.7 | 4.60× faster |
| Array method: sum | 3 elements | 403.1 | 87.5 | 4.61× faster |
| nansum | 1,024 elements, finite/NaN | 4,399.5 | 953.5 | 4.61× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 800.0 | 4.62× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,770.0 | 380.0 | 4.66× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 600.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,640.0 | 350.0 | 4.69× faster |
| std | 1,024 elements | 5,822.0 | 1,230.5 | 4.73× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,520.0 | 320.0 | 4.75× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,570.0 | 540.0 | 4.76× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 650.0 | 4.77× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,580.0 | 540.0 | 4.78× faster |
| Array method: all | 3 elements | 657.4 | 137.2 | 4.79× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 500.0 | 4.80× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,890.0 | 2,060.0 | 4.80× faster |
| ravel multi index | 1,024 elements | 3,688.0 | 768.0 | 4.80× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,210.0 | 460.0 | 4.80× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,400.0 | 290.0 | 4.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,450.0 | 300.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,450.0 | 300.0 | 4.83× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,700.0 | 350.0 | 4.86× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,700.0 | 350.0 | 4.86× faster |
| fabs | 1,024 elements | 1,535.5 | 316.0 | 4.86× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,900.0 | 2,030.0 | 4.88× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,400.0 | 1,100.0 | 4.91× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,400.0 | 1,100.0 | 4.91× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,215.0 | 450.0 | 4.92× faster |
| Output reuse: round | 8 × 3, float64 | 620.0 | 125.0 | 4.96× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,750.0 | 350.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 600.0 | 5.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,000.0 | 200.0 | 5.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,000.0 | 200.0 | 5.00× faster |
| in-place mod | 3 elements | 500.0 | 100.0 | 5.00× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,965.0 | 590.0 | 5.03× faster |
| Output reuse: stack | 512 × 3, float64 | 4,480.0 | 890.0 | 5.03× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,190.0 | 5,000.0 | 5.04× faster |
| broadcast to | 1,024 elements | 1,460.0 | 289.0 | 5.05× faster |
| Arguments: take wrap | 512 × 3, float64 | 4,750.0 | 940.0 | 5.05× faster |
| inner | 3 elements | 536.0 | 106.0 | 5.06× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,225.0 | 4,985.0 | 5.06× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,470.0 | 290.0 | 5.07× faster |
| expand dims | 1,024 elements | 1,050.0 | 207.0 | 5.07× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,050.0 | 600.0 | 5.08× faster |
| broadcast to | 3 elements | 1,465.5 | 287.5 | 5.10× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,550.0 | 500.0 | 5.10× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,550.0 | 500.0 | 5.10× faster |
| expand dims | 3 elements | 1,054.5 | 205.5 | 5.13× faster |
| argmax | 3 elements | 668.0 | 130.0 | 5.14× faster |
| sum | 1,024 elements | 1,091.9 | 212.3 | 5.14× faster |
| zeros like | 1,024 elements | 852.5 | 165.7 | 5.14× faster |
| argmin | 3 elements | 666.0 | 129.0 | 5.16× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,550.0 | 300.0 | 5.17× faster |
| zeros like: dtype=float | 512 elements | 880.0 | 170.0 | 5.18× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,450.0 | 280.0 | 5.18× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 14,000.0 | 2,700.0 | 5.19× faster |
| Array method: any | 1,024 elements | 1,225.0 | 236.0 | 5.19× faster |
| amin | 1,024 elements | 971.2 | 187.1 | 5.19× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,830.0 | 4,960.0 | 5.21× faster |
| nonzero | 1,024 elements | 2,966.5 | 568.5 | 5.22× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,500.0 | 1,050.0 | 5.24× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 25,880.0 | 4,940.0 | 5.24× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,150.0 | 600.0 | 5.25× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,200.0 | 800.0 | 5.25× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,050.0 | 200.0 | 5.25× faster |
| around | 3 elements | 694.0 | 131.5 | 5.28× faster |
| array | 1,024 elements | 21,022.5 | 3,981.6 | 5.28× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,540.0 | 5,020.0 | 5.29× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 1,000.0 | 5.30× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,800.0 | 2,600.0 | 5.31× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 13,800.0 | 2,600.0 | 5.31× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 13,800.0 | 2,600.0 | 5.31× faster |
| amax | 1,024 elements | 969.2 | 182.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,600.0 | 300.0 | 5.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,600.0 | 300.0 | 5.33× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 26,740.0 | 5,010.0 | 5.34× faster |
| zeros like: dtype=bool | 8 elements | 750.0 | 140.0 | 5.36× faster |
| argsort | 3 elements, non-monotonic | 781.0 | 145.5 | 5.37× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,300.0 | 800.0 | 5.38× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,440.0 | 640.0 | 5.38× faster |
| meshgrid | two 3-element vectors | 6,402.0 | 1,191.0 | 5.38× faster |
| 3D vector dot product | pre-existing rows | 384.5 | 71.4 | 5.39× faster |
| dot | 3 elements | 386.5 | 71.7 | 5.39× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,910.0 | 4,990.0 | 5.39× faster |
| flatnonzero | 1,024 elements | 3,352.0 | 621.0 | 5.40× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,400.0 | 1,000.0 | 5.40× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 500.0 | 5.40× faster |
| 2D vector dot product | pre-existing rows | 381.8 | 70.5 | 5.42× faster |
| Output reuse: amax | 8 × 3, float64 | 1,300.0 | 240.0 | 5.42× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 14,100.0 | 2,600.0 | 5.42× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,800.0 | 700.0 | 5.43× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 700.0 | 5.43× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 14,150.0 | 2,600.0 | 5.44× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,375.0 | 620.0 | 5.44× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,000.0 | 1,100.0 | 5.45× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,100.0 | 4,960.0 | 5.46× faster |
| Output reuse: amin | 8 × 3, float64 | 1,315.0 | 240.0 | 5.48× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,500.0 | 820.0 | 5.49× faster |
| interp | 1,024 elements | 4,804.5 | 874.0 | 5.50× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,500.0 | 1,000.0 | 5.50× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,200.0 | 400.0 | 5.50× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 600.0 | 5.50× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,350.0 | 2,600.0 | 5.52× faster |
| zeros like: dtype=int | 512 elements | 885.0 | 160.0 | 5.53× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,380.0 | 430.0 | 5.53× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 14,400.0 | 2,600.0 | 5.54× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,400.0 | 2,600.0 | 5.54× faster |
| deg2rad | 1,024 elements | 1,195.0 | 214.8 | 5.56× faster |
| radians | 1,024 elements | 1,198.7 | 215.4 | 5.56× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,670.0 | 300.0 | 5.57× faster |
| Array method: mean | 3 elements | 1,332.0 | 239.0 | 5.57× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 14,500.0 | 2,600.0 | 5.58× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,500.0 | 2,600.0 | 5.58× faster |
| array split | 1,024 elements | 3,862.0 | 692.0 | 5.58× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,800.0 | 680.0 | 5.59× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 14,700.0 | 2,600.0 | 5.65× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,400.0 | 600.0 | 5.67× faster |
| split | 1,024 elements | 4,285.0 | 754.0 | 5.68× faster |
| Output reuse: radians | 512 × 3, float64 | 1,650.0 | 290.0 | 5.69× faster |
| argwhere | 1,024 elements | 4,015.5 | 702.2 | 5.72× faster |
| array split | 3 elements | 3,266.0 | 570.5 | 5.72× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,890.0 | 330.0 | 5.73× faster |
| split | 3 elements | 3,728.5 | 649.0 | 5.74× faster |
| zeros like: dtype=int | 8 elements | 750.0 | 130.0 | 5.77× faster |
| zeros like: dtype=float | 8 elements | 750.0 | 130.0 | 5.77× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,315.0 | 570.0 | 5.82× faster |
| bincount | 1,024 elements | 1,541.5 | 265.0 | 5.82× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,750.0 | 300.0 | 5.83× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,500.0 | 600.0 | 5.83× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,500.0 | 600.0 | 5.83× faster |
| zeros like: dtype=bool | 512 elements | 820.0 | 140.0 | 5.86× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,350.0 | 900.0 | 5.94× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,260.0 | 380.0 | 5.95× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 450.0 | 6.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 250.0 | 6.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 300.0 | 6.00× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,400.0 | 900.0 | 6.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 250.0 | 6.00× faster |
| in-place left shift | 3 elements | 600.0 | 100.0 | 6.00× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,080.0 | 180.0 | 6.00× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,955.0 | 490.0 | 6.03× faster |
| searchsorted | 1,024 elements | 9,535.5 | 1,575.5 | 6.05× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,750.0 | 450.0 | 6.11× faster |
| unique: return index, return counts, return inverse | 512 elements | 20,940.0 | 3,420.0 | 6.12× faster |
| ones like | 3 elements | 755.5 | 123.0 | 6.14× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,645.0 | 430.0 | 6.15× faster |
| argmin | 1,024 elements | 1,182.5 | 192.0 | 6.16× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,700.0 | 600.0 | 6.17× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,050.0 | 170.0 | 6.18× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| round | 3 elements | 609.0 | 98.1 | 6.21× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,260.0 | 360.0 | 6.28× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,150.0 | 500.0 | 6.30× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,900.0 | 300.0 | 6.33× faster |
| Output reuse: logical and | 8 × 3, float64 | 950.0 | 150.0 | 6.33× faster |
| Arguments: interp period | 8 elements | 5,860.0 | 920.0 | 6.37× faster |
| Arguments: unique options | 512 elements | 20,765.0 | 3,260.0 | 6.37× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,550.0 | 400.0 | 6.38× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,550.0 | 400.0 | 6.38× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 250.0 | 6.40× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 250.0 | 6.40× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,480.0 | 230.0 | 6.43× faster |
| random.randint | 1,024 elements | 8,108.0 | 1,254.0 | 6.47× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 800.0 | 6.50× faster |
| unique: return index | 8 elements | 2,730.0 | 420.0 | 6.50× faster |
| Output reuse: prod | 8 × 3, float64 | 1,170.0 | 180.0 | 6.50× faster |
| Output reuse: sum | 8 × 3, float64 | 1,175.0 | 180.0 | 6.53× faster |
| ones | 3 elements | 549.5 | 83.6 | 6.57× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 500.0 | 6.60× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,300.0 | 800.0 | 6.62× faster |
| Output reuse: logical xor | 8 × 3, float64 | 930.0 | 140.0 | 6.64× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,700.0 | 700.0 | 6.71× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,700.0 | 700.0 | 6.71× faster |
| Output reuse: logical or | 8 × 3, float64 | 940.0 | 140.0 | 6.71× faster |
| diagflat | 32 elements | 2,509.0 | 373.5 | 6.72× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,700.0 | 550.0 | 6.73× faster |
| Output reuse: take | 8 × 3, float64 | 1,010.0 | 150.0 | 6.73× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,800.0 | 265.0 | 6.79× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,930.0 | 2,340.0 | 6.81× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 13,534.0 | 1,988.0 | 6.81× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,740.0 | 400.0 | 6.85× faster |
| 3D vector squared length | pre-existing rows | 426.3 | 61.8 | 6.90× faster |
| prod | 3 elements | 885.0 | 128.0 | 6.91× faster |
| mean | 1,024 elements | 1,823.5 | 262.5 | 6.95× faster |
| isneginf | 3 elements | 834.0 | 120.0 | 6.95× faster |
| ptp | 3 elements | 1,355.0 | 194.5 | 6.97× faster |
| outer | 3 elements | 1,198.5 | 171.5 | 6.99× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,200.0 | 600.0 | 7.00× faster |
| squared length | 3 elements | 435.5 | 61.8 | 7.05× faster |
| cumsum | 3 elements | 878.0 | 124.5 | 7.05× faster |
| random.uniform | 3 elements | 1,076.5 | 152.5 | 7.06× faster |
| 2D vector squared length | pre-existing rows | 430.1 | 60.5 | 7.11× faster |
| tile | 1,024 elements | 2,229.0 | 312.0 | 7.14× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,600.0 | 500.0 | 7.20× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 500.0 | 7.20× faster |
| Output reuse: any | 8 × 3, float64 | 1,230.0 | 170.0 | 7.24× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,450.0 | 200.0 | 7.25× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,450.0 | 200.0 | 7.25× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,200.0 | 300.0 | 7.33× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,200.0 | 300.0 | 7.33× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 200.0 | 7.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| zeros like | 3 elements | 681.5 | 90.7 | 7.51× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,050.0 | 1,600.0 | 7.53× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,300.0 | 700.0 | 7.57× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,300.0 | 700.0 | 7.57× faster |
| Arguments: index memoryview | 8 × 3, float64 | 990.0 | 130.0 | 7.62× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,200.0 | 550.0 | 7.64× faster |
| interp.periodic | 3 elements | 5,652.5 | 735.5 | 7.69× faster |
| Output reuse: all | 8 × 3, float64 | 1,230.0 | 160.0 | 7.69× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,310.0 | 300.0 | 7.70× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,520.0 | 1,620.0 | 7.73× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,240.0 | 160.0 | 7.75× faster |
| Output reuse: isneginf | 8 × 3, float64 | 855.0 | 110.0 | 7.77× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,515.0 | 1,610.0 | 7.77× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,170.0 | 150.0 | 7.80× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,110.0 | 270.0 | 7.81× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,580.0 | 330.0 | 7.82× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,800.0 | 1,630.0 | 7.85× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,025.0 | 130.0 | 7.88× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,610.0 | 330.0 | 7.91× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,950.0 | 1,500.0 | 7.97× faster |
| diagflat | 3 elements | 2,191.0 | 274.0 | 8.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 200.0 | 8.00× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,920.0 | 365.0 | 8.00× faster |
| any | 3 elements | 1,191.0 | 148.5 | 8.02× faster |
| hstack | 3 elements | 992.4 | 123.7 | 8.02× faster |
| linspace: dtype=int64 | 8 samples | 3,240.0 | 400.0 | 8.10× faster |
| clip | 3 elements | 1,201.0 | 148.1 | 8.11× faster |
| linspace: dtype=float64 | 8 samples | 2,800.0 | 340.0 | 8.24× faster |
| cumprod | 3 elements | 795.1 | 95.2 | 8.35× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,400.0 | 400.0 | 8.50× faster |
| amin | 3 elements | 851.7 | 99.6 | 8.55× faster |
| amax | 3 elements | 856.0 | 99.2 | 8.63× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,300.0 | 150.0 | 8.67× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,600.0 | 300.0 | 8.67× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,600.0 | 300.0 | 8.67× faster |
| Output reuse: take | 512 × 3, float64 | 3,480.0 | 400.0 | 8.70× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,750.0 | 200.0 | 8.75× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,230.0 | 140.0 | 8.79× faster |
| isposinf | 3 elements | 1,058.5 | 119.5 | 8.86× faster |
| indices | 2 × 2 | 1,599.0 | 177.5 | 9.01× faster |
| 3D vector squared distance | pre-existing rows | 682.2 | 74.9 | 9.11× faster |
| linspace: dtype=bool | 8 samples | 3,010.0 | 330.0 | 9.12× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,650.0 | 400.0 | 9.12× faster |
| squared distance | 3 elements | 685.9 | 75.1 | 9.13× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,740.0 | 190.0 | 9.16× faster |
| linspace: retstep=True | 8 samples | 2,580.0 | 280.0 | 9.21× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,500.0 | 700.0 | 9.29× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,500.0 | 700.0 | 9.29× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,500.0 | 700.0 | 9.29× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,500.0 | 700.0 | 9.29× faster |
| linspace: endpoint=False | 8 samples | 2,415.0 | 260.0 | 9.29× faster |
| linspace | 1,024 elements | 3,155.3 | 336.9 | 9.37× faster |
| Output reuse: any | 512 × 3, float64 | 4,360.0 | 465.0 | 9.38× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,380.0 | 1,420.0 | 9.42× faster |
| sum | 3 elements | 883.5 | 93.3 | 9.47× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,180.0 | 230.0 | 9.48× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,900.0 | 200.0 | 9.50× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,900.0 | 200.0 | 9.50× faster |
| 2D vector squared distance | pre-existing rows | 684.7 | 72.0 | 9.51× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,190.0 | 230.0 | 9.52× faster |
| roll | 1,024 elements | 3,913.5 | 406.0 | 9.64× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,075.0 | 110.0 | 9.77× faster |
| distance | 3 elements | 1,092.9 | 111.5 | 9.80× faster |
| 3D vector distance | pre-existing rows | 1,093.0 | 111.5 | 9.80× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 700.0 | 9.86× faster |
| nansum | 3 elements, finite/NaN | 2,242.0 | 225.5 | 9.94× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,000.0 | 700.0 | 10.00× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,000.0 | 200.0 | 10.00× faster |
| Output reuse: all | 512 × 3, float64 | 4,630.0 | 460.0 | 10.07× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,335.0 | 330.0 | 10.11× faster |
| 2D vector distance | pre-existing rows | 1,096.6 | 108.1 | 10.14× faster |
| linalg.norm | 3 elements | 790.1 | 76.2 | 10.37× faster |
| 3D vector length (norm) | pre-existing rows | 792.5 | 76.2 | 10.40× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 200.0 | 10.50× faster |
| determinant | 3 × 3 | 1,401.0 | 133.2 | 10.52× faster |
| 2D vector length (norm) | pre-existing rows | 789.3 | 74.3 | 10.62× faster |
| linalg.det | 3 × 3 | 1,423.9 | 133.9 | 10.63× faster |
| mean | 3 elements | 1,569.0 | 144.5 | 10.86× faster |
| any | 1,024 elements | 1,631.0 | 150.0 | 10.87× faster |
| all | 3 elements | 1,074.3 | 98.5 | 10.91× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,750.0 | 160.0 | 10.94× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,860.0 | 170.0 | 10.94× faster |
| random.randint | 3 elements | 2,377.0 | 211.5 | 11.24× faster |
| unique: return counts | 8 elements | 4,785.0 | 420.0 | 11.39× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,000.0 | 600.0 | 11.67× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,000.0 | 600.0 | 11.67× faster |
| Output reuse: mean | 8 × 3, float64 | 2,220.0 | 190.0 | 11.68× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,025.0 | 680.0 | 11.80× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,550.0 | 130.0 | 11.92× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 13,360.0 | 1,090.0 | 12.26× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 200.0 | 12.50× faster |
| mean method: out | 512 × 4 × 3, float64 | 26,665.0 | 2,090.0 | 12.76× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 26,680.0 | 2,090.0 | 12.77× faster |
| Output reuse: var | 8 × 3, float64 | 5,280.0 | 410.0 | 12.88× faster |
| tile | 3 elements | 1,682.5 | 130.5 | 12.89× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,450.0 | 500.0 | 12.90× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 200.0 | 13.00× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,500.0 | 500.0 | 13.00× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,500.0 | 500.0 | 13.00× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,035.0 | 2,050.0 | 13.19× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,600.0 | 500.0 | 13.20× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,130.0 | 2,050.0 | 13.23× faster |
| linspace: array endpoints, axis=1 | 512 samples | 11,935.0 | 900.0 | 13.26× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,700.0 | 500.0 | 13.40× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 200.0 | 13.50× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,900.0 | 140.0 | 13.57× faster |
| Output reuse: std | 8 × 3, float64 | 5,550.0 | 405.0 | 13.70× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,500.0 | 400.0 | 13.75× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,500.0 | 400.0 | 13.75× faster |
| normalize | 3 elements | 1,210.0 | 87.9 | 13.77× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,380.0 | 600.0 | 13.97× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,000.0 | 500.0 | 14.00× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,000.0 | 500.0 | 14.00× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,690.0 | 190.0 | 14.16× faster |
| 3D vector normalization | pre-existing rows | 1,244.0 | 87.7 | 14.18× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,100.0 | 500.0 | 14.20× faster |
| argwhere | 3 elements | 1,355.5 | 95.3 | 14.22× faster |
| nanmin | 3 elements, finite/NaN | 1,688.0 | 118.0 | 14.31× faster |
| 2D vector normalization | pre-existing rows | 1,232.3 | 85.1 | 14.48× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,800.0 | 400.0 | 14.50× faster |
| Array protocol: contains | 3 int64 elements | 884.1 | 59.2 | 14.93× faster |
| nanmax | 3 elements, finite/NaN | 1,814.5 | 120.5 | 15.06× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,050.0 | 400.0 | 15.12× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,050.0 | 400.0 | 15.12× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,610.0 | 1,950.0 | 15.18× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,100.0 | 400.0 | 15.25× faster |
| random.seed | seed value | 1,429.5 | 93.0 | 15.37× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,150.0 | 400.0 | 15.37× faster |
| linspace | 3 elements | 2,429.9 | 157.9 | 15.39× faster |
| roll | 3 elements | 3,602.5 | 233.5 | 15.43× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,455.0 | 480.0 | 15.53× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,250.0 | 400.0 | 15.62× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,070.0 | 1,590.0 | 15.77× faster |
| sum method: out | 512 × 4 × 3, float64 | 24,920.0 | 1,580.0 | 15.77× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,280.0 | 1,910.0 | 15.85× faster |
| sum function: out | 512 × 4 × 3, float64 | 25,515.0 | 1,535.0 | 16.62× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 25,720.0 | 1,540.0 | 16.70× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,510.0 | 150.0 | 16.73× faster |
| Arguments: unique equal nan | 8 elements | 4,705.0 | 280.0 | 16.80× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,410.0 | 440.0 | 16.84× faster |
| Arguments: unique options | 8 elements | 8,475.0 | 500.0 | 16.95× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,220.0 | 1,950.0 | 17.04× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,510.0 | 320.0 | 17.22× faster |
| Arguments: var correction | 8 × 3, float64 | 5,395.0 | 310.0 | 17.40× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 33,570.0 | 1,920.0 | 17.48× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,360.0 | 280.0 | 19.14× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,775.0 | 300.0 | 19.25× faster |
| Arguments: std correction | 8 × 3, float64 | 5,690.0 | 290.0 | 19.62× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,670.0 | 285.0 | 19.89× faster |
| Output reuse: ptp | 512 × 3, float64 | 18,050.0 | 830.0 | 21.75× faster |
| std | 3 elements | 4,929.0 | 191.5 | 25.74× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 17,415.0 | 650.0 | 26.79× faster |
| unique | 3 elements | 5,000.0 | 181.2 | 27.59× faster |
| unique | 1,024 elements | 12,386.0 | 423.3 | 29.26× faster |
| isclose | 3 elements | 8,020.0 | 247.0 | 32.47× faster |
| unique: axis=0, return counts | 512 × 2 | 135,715.0 | 3,805.0 | 35.67× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 186,240.0 | 5,215.0 | 35.71× faster |
| unique: axis=0, return index | 8 × 2 | 14,320.0 | 380.0 | 37.68× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 19,830.0 | 520.0 | 38.13× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 152,600.0 | 3,760.0 | 40.59× faster |
| unique: axis=0, return counts | 8 × 2 | 16,070.0 | 390.0 | 41.21× faster |
| unique: axis=0, return index | 512 × 2 | 145,010.0 | 3,440.0 | 42.15× faster |
| allclose | 3 elements | 9,088.0 | 168.0 | 54.10× faster |
| cross | 3 elements | 9,851.0 | 94.2 | 104.58× faster |
| 3D vector cross product | pre-existing rows | 9,871.0 | 93.9 | 105.12× faster |
| Array protocol: repr | 3 int64 elements | 11,294.0 | 81.6 | 138.41× faster |
| coplanar | 4 points | 12,299.0 | 63.5 | 193.69× faster |
| coplanar | 1,024 points | 737,016.0 | 987.0 | 746.72× faster |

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

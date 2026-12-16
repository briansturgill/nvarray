# nvarray full benchmark (arm64, windows)

**2026-12-16 03:02 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1988/1997**
Median nvarray vs NumPy: **2.67× faster** · Average nvarray vs NumPy: **4.32× faster**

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
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 51.2 | 51.4 | 1.00× slower |
| Array protocol: len | 3 int64 elements | 51.3 | 51.3 | same speed |
| Arguments: array copy | 8 × 3, float64 | 100.0 | 100.0 | same speed |
| Arguments: asarray copy | 8 × 3, float64 | 100.0 | 100.0 | same speed |
| Arguments: array copy | 512 × 3, float64 | 100.0 | 100.0 | same speed |
| Array method: tolist | 3 elements | 100.0 | 98.3 | 1.02× faster |
| Array method: tobytes | 1,024 elements | 197.1 | 193.2 | 1.02× faster |
| Array method: tobytes | 3 elements | 81.4 | 78.3 | 1.04× faster |
| Array method: reshape | 1,024 elements | 137.4 | 128.7 | 1.07× faster |
| Arguments: astype copy | 512 × 3, float64 | 110.0 | 100.0 | 1.10× faster |
| Arguments: asarray copy | 512 × 3, float64 | 100.0 | 90.0 | 1.11× faster |
| Array protocol: reversed | 3 int64 elements | 207.7 | 186.6 | 1.11× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 50,322.5 | 45,208.0 | 1.11× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 111.0 | 99.5 | 1.12× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 55,951.0 | 50,103.5 | 1.12× faster |
| Array method: tolist.rows | 3 × 3 float64 | 156.0 | 137.5 | 1.13× faster |
| Array method: tolist | 1,024 elements | 11,535.5 | 9,895.6 | 1.17× faster |
| Output reuse: degrees | 8 × 3, float64 | 260.0 | 220.0 | 1.18× faster |
| Array method: reshape | 3 elements | 137.2 | 113.4 | 1.21× faster |
| Array method: transpose | 1,024 elements | 176.0 | 145.0 | 1.21× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,434.0 | 1,174.1 | 1.22× faster |
| Arguments: astype copy | 8 × 3, float64 | 110.0 | 90.0 | 1.22× faster |
| Array method: ravel | 3 elements | 97.5 | 78.5 | 1.24× faster |
| Array method: ravel | 1,024 elements | 97.5 | 78.4 | 1.24× faster |
| right shift | 1,024 elements | 516.5 | 407.3 | 1.27× faster |
| add | 3 elements | 248.0 | 193.9 | 1.28× faster |
| Output reuse: sqrt | 512 × 3, float64 | 770.0 | 600.0 | 1.28× faster |
| Array method: transpose | 3 elements | 181.0 | 141.0 | 1.28× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 51,494.5 | 39,960.5 | 1.29× faster |
| integer negative | 1,024 elements, int64 | 423.8 | 327.2 | 1.30× faster |
| left shift | 1,024 elements | 502.4 | 386.3 | 1.30× faster |
| subtract | 3 elements | 246.8 | 188.8 | 1.31× faster |
| Output reuse: logical not | 8 × 3, float64 | 250.0 | 190.0 | 1.32× faster |
| pow | 3 elements | 276.6 | 210.2 | 1.32× faster |
| power | 3 elements | 275.9 | 209.5 | 1.32× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,338.5 | 1,012.9 | 1.32× faster |
| integer absolute | 1,024 elements, int64 | 430.3 | 324.6 | 1.33× faster |
| multiply | 3 elements | 247.9 | 186.9 | 1.33× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 47,448.5 | 35,705.0 | 1.33× faster |
| integer abs | 1,024 elements, int64 | 432.0 | 324.8 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 400.0 | 300.0 | 1.33× faster |
| integer operator.negative | 1,024 elements, int64 | 425.5 | 319.0 | 1.33× faster |
| operator.divmod | 1,024 elements | 1,926.9 | 1,442.2 | 1.34× faster |
| Output reuse: logical not | 512 × 3, float64 | 830.0 | 620.0 | 1.34× faster |
| integer divmod | 1,024 elements, int64 | 1,925.1 | 1,427.6 | 1.35× faster |
| integer operator.absolute | 1,024 elements, int64 | 429.8 | 317.7 | 1.35× faster |
| zeros | 1,024 elements | 229.5 | 169.6 | 1.35× faster |
| frombuffer.writable | 1,024 elements | 164.0 | 120.5 | 1.36× faster |
| isnan | 1,024 elements | 422.0 | 309.0 | 1.37× faster |
| operator.right shift | 1,024 elements | 533.4 | 390.0 | 1.37× faster |
| nvarray | 3 elements | 119.7 | 87.5 | 1.37× faster |
| iterable | 1,024 elements | 109.5 | 80.0 | 1.37× faster |
| integer minimum | 1,024 elements, int64 | 505.4 | 369.2 | 1.37× faster |
| true divide | 1,024 elements | 502.7 | 366.8 | 1.37× faster |
| divide | 1,024 elements | 504.7 | 367.4 | 1.37× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,600.0 | 1.38× faster |
| frombuffer.writable | 3 elements | 166.0 | 120.5 | 1.38× faster |
| operator.left shift | 1,024 elements | 512.6 | 372.0 | 1.38× faster |
| integer maximum | 1,024 elements, int64 | 507.7 | 368.1 | 1.38× faster |
| iterable | 3 elements | 110.0 | 79.5 | 1.38× faster |
| integer floor divide | 1,024 elements, int64 | 1,397.0 | 1,005.7 | 1.39× faster |
| zeros | 3 elements | 119.3 | 85.8 | 1.39× faster |
| frombuffer | 1,024 elements | 167.0 | 120.0 | 1.39× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,780.0 | 4,150.0 | 1.39× faster |
| isinf | 1,024 elements | 431.5 | 309.5 | 1.39× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,800.0 | 4,150.0 | 1.40× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,639.3 | 1,172.6 | 1.40× faster |
| float64 | scalar 3 | 110.0 | 78.5 | 1.40× faster |
| Output reuse: divmod | 8 × 3, float64 | 900.0 | 640.0 | 1.41× faster |
| mod | 3 elements | 283.0 | 201.1 | 1.41× faster |
| remainder | 3 elements | 282.6 | 200.7 | 1.41× faster |
| float64 | scalar 1,024 | 111.0 | 78.5 | 1.41× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,620.0 | 11,030.0 | 1.42× faster |
| in-place floor divide | 1,024 elements | 1,700.0 | 1,200.0 | 1.42× faster |
| operator.floordiv | 1,024 elements | 1,409.7 | 989.0 | 1.43× faster |
| Arguments: bincount weights | 512 elements | 1,070.0 | 750.0 | 1.43× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,700.0 | 10,985.0 | 1.43× faster |
| maximum | 1,024 elements | 488.5 | 341.5 | 1.43× faster |
| frombuffer | 3 elements | 167.5 | 117.0 | 1.43× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,870.0 | 11,080.0 | 1.43× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,500.0 | 1.44× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,500.0 | 1.44× faster |
| minimum | 1,024 elements | 495.8 | 343.4 | 1.44× faster |
| empty | 3 elements | 120.4 | 83.2 | 1.45× faster |
| nvarray | 1,024 elements | 229.7 | 158.6 | 1.45× faster |
| Output reuse: trunc | 512 × 3, float64 | 450.0 | 310.0 | 1.45× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,600.0 | 1,100.0 | 1.45× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,600.0 | 1,100.0 | 1.45× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 1,650.0 | 1.45× faster |
| fmin | 1,024 elements | 527.0 | 359.5 | 1.47× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,500.0 | 1,700.0 | 1.47× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,500.0 | 1,700.0 | 1.47× faster |
| Output reuse: square | 8 × 3, float64 | 250.0 | 170.0 | 1.47× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,900.0 | 2,650.0 | 1.47× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 2,100.0 | 1.48× faster |
| fmax | 1,024 elements | 527.0 | 357.0 | 1.48× faster |
| square | 3 elements | 244.0 | 165.0 | 1.48× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 445.0 | 300.0 | 1.48× faster |
| integer not equal | 1,024 elements, int64 | 471.6 | 317.6 | 1.48× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,000.0 | 670.0 | 1.49× faster |
| true divide | 3 elements | 243.3 | 162.8 | 1.49× faster |
| divide | 3 elements | 244.2 | 163.3 | 1.50× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,150.0 | 2,100.0 | 1.50× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 1,600.0 | 1.50× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,600.0 | 2,400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 300.0 | 200.0 | 1.50× faster |
| in-place power | 3 elements | 300.0 | 200.0 | 1.50× faster |
| Arguments: empty like shape | 8 × 3, float64 | 270.0 | 180.0 | 1.50× faster |
| trunc | 3 elements | 255.5 | 169.0 | 1.51× faster |
| 3D vector addition | pre-existing rows | 262.5 | 173.6 | 1.51× faster |
| 3D vector subtraction | pre-existing rows | 260.8 | 172.1 | 1.52× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,170.0 | 1,430.0 | 1.52× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,600.0 | 8,300.0 | 1.52× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,242.0 | 1,473.9 | 1.52× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 2,100.0 | 1.52× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 2,100.0 | 1.52× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,650.0 | 8,300.0 | 1.52× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,600.0 | 1,700.0 | 1.53× faster |
| integer less equal | 1,024 elements, int64 | 439.7 | 287.1 | 1.53× faster |
| interp.periodic | 1,024 elements | 25,311.0 | 16,523.0 | 1.53× faster |
| 2D vector addition | pre-existing rows | 263.1 | 171.6 | 1.53× faster |
| fmin.different | 1,024 elements | 506.0 | 329.5 | 1.54× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,705.0 | 2,405.0 | 1.54× faster |
| 3D vector component-wise multiplication | pre-existing rows | 262.3 | 170.2 | 1.54× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,500.0 | 8,100.0 | 1.54× faster |
| Output reuse: rint | 512 × 3, float64 | 440.0 | 285.0 | 1.54× faster |
| 2D vector subtraction | pre-existing rows | 260.8 | 168.9 | 1.54× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 450.0 | 290.0 | 1.55× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 450.0 | 290.0 | 1.55× faster |
| Output reuse: square | 512 × 3, float64 | 450.0 | 290.0 | 1.55× faster |
| Output reuse: exp | 8 × 3, float64 | 295.0 | 190.0 | 1.55× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,900.0 | 8,300.0 | 1.55× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,900.0 | 8,300.0 | 1.55× faster |
| empty | 1,024 elements | 140.9 | 90.6 | 1.56× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,300.0 | 7,900.0 | 1.56× faster |
| integer operator.not equal | 1,024 elements, int64 | 473.8 | 304.3 | 1.56× faster |
| 2D vector component-wise multiplication | pre-existing rows | 261.0 | 167.6 | 1.56× faster |
| Output reuse: radians | 8 × 3, float64 | 265.0 | 170.0 | 1.56× faster |
| Output reuse: signbit | 512 × 3, float64 | 390.0 | 250.0 | 1.56× faster |
| Arguments: transpose axes | 512 × 3, float64 | 360.0 | 230.0 | 1.57× faster |
| integer equal | 1,024 elements, int64 | 439.5 | 280.4 | 1.57× faster |
| copysign | 3 elements | 267.0 | 170.0 | 1.57× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,100.0 | 700.0 | 1.57× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,400.0 | 1.57× faster |
| floor divide | 3 elements | 283.4 | 180.1 | 1.57× faster |
| around.decimals | 1,024 elements | 2,088.5 | 1,325.0 | 1.58× faster |
| integer less | 1,024 elements, int64 | 442.7 | 280.8 | 1.58× faster |
| ndim | 3 elements | 153.0 | 97.0 | 1.58× faster |
| ndim | 1,024 elements | 152.5 | 96.5 | 1.58× faster |
| integer greater | 1,024 elements, int64 | 445.1 | 281.4 | 1.58× faster |
| pow | 1,024 elements | 6,836.7 | 4,313.0 | 1.59× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.0 | 1,700.0 | 1.59× faster |
| where(condition): 1d | 8 elements | 270.0 | 170.0 | 1.59× faster |
| power | 1,024 elements | 6,837.1 | 4,302.4 | 1.59× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 2,200.0 | 1.59× faster |
| var | 1,024 elements | 5,466.5 | 3,432.0 | 1.59× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 670.0 | 420.0 | 1.60× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 670.0 | 420.0 | 1.60× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,810.7 | 2,387.0 | 1.60× faster |
| array | 3 elements | 219.3 | 137.1 | 1.60× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| integer greater equal | 1,024 elements, int64 | 448.3 | 279.9 | 1.60× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,300.0 | 8,299.9 | 1.60× faster |
| integer add | 3 elements, int64 | 247.2 | 154.2 | 1.60× faster |
| squeeze | 1 × 3 | 248.0 | 154.5 | 1.61× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,700.0 | 2,300.0 | 1.61× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 660.0 | 410.0 | 1.61× faster |
| Arguments: empty like shape | 512 × 3, float64 | 290.0 | 180.0 | 1.61× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 12,750.0 | 7,900.0 | 1.61× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,100.0 | 8,100.0 | 1.62× faster |
| absolute | 1,024 elements | 425.3 | 262.8 | 1.62× faster |
| sqrt | 1,024 elements | 638.8 | 394.5 | 1.62× faster |
| negative | 1,024 elements | 425.9 | 262.7 | 1.62× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,300.0 | 800.0 | 1.62× faster |
| integer operator.less equal | 1,024 elements, int64 | 443.3 | 272.8 | 1.62× faster |
| Output reuse: trunc | 8 × 3, float64 | 260.0 | 160.0 | 1.62× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,250.0 | 8,150.0 | 1.63× faster |
| round.decimals | 1,024 elements | 2,174.0 | 1,333.0 | 1.63× faster |
| Output reuse: log2 | 8 × 3, float64 | 310.0 | 190.0 | 1.63× faster |
| abs | 1,024 elements | 428.9 | 262.7 | 1.63× faster |
| var | 3 elements | 4,609.5 | 2,819.0 | 1.64× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,700.0 | 1,650.0 | 1.64× faster |
| Arguments: transpose axes | 8 × 3, float64 | 360.0 | 220.0 | 1.64× faster |
| fabs | 3 elements | 257.0 | 157.0 | 1.64× faster |
| fmin | 3 elements | 283.0 | 172.5 | 1.64× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,800.0 | 7,800.0 | 1.64× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,100.0 | 3,100.0 | 1.65× faster |
| sin out | 8 elements | 280.0 | 170.0 | 1.65× faster |
| Output reuse: ceil | 512 × 3, float64 | 445.0 | 270.0 | 1.65× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,200.0 | 8,000.0 | 1.65× faster |
| Output reuse: arctan | 8 × 3, float64 | 330.0 | 200.0 | 1.65× faster |
| Output reuse: divide | 512 × 3, float64 | 660.0 | 400.0 | 1.65× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,900.0 | 7,800.0 | 1.65× faster |
| Arguments: fromiter count | 8 Python integers | 480.0 | 290.0 | 1.66× faster |
| Output reuse: floor | 512 × 3, float64 | 440.0 | 265.0 | 1.66× faster |
| integer operator.equal | 1,024 elements, int64 | 440.9 | 265.4 | 1.66× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,300.0 | 8,000.0 | 1.66× faster |
| integer operator.greater equal | 1,024 elements, int64 | 446.3 | 268.1 | 1.66× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| sqrt out | 512 elements | 450.0 | 270.0 | 1.67× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,300.0 | 780.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 500.0 | 300.0 | 1.67× faster |
| in-place floor divide | 3 elements | 500.0 | 300.0 | 1.67× faster |
| Output reuse: arcsin | 8 × 3, float64 | 350.0 | 210.0 | 1.67× faster |
| Output reuse: maximum | 512 × 3, float64 | 900.0 | 540.0 | 1.67× faster |
| Output reuse: minimum | 512 × 3, float64 | 900.0 | 540.0 | 1.67× faster |
| integer operator.greater | 1,024 elements, int64 | 447.0 | 267.3 | 1.67× faster |
| Output reuse: round | 512 × 3, float64 | 870.0 | 520.0 | 1.67× faster |
| arange | 1,024 elements | 446.0 | 265.7 | 1.68× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,250.0 | 1.68× faster |
| empty like | 3 elements | 206.0 | 122.5 | 1.68× faster |
| Array method: copy | 3 elements | 163.5 | 97.2 | 1.68× faster |
| trunc | 1,024 elements | 450.0 | 267.5 | 1.68× faster |
| Output reuse: log | 8 × 3, float64 | 320.0 | 190.0 | 1.68× faster |
| fromiter | 3 elements | 385.5 | 228.5 | 1.69× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,600.0 | 1.69× faster |
| arcsinh | 3 elements | 261.0 | 154.5 | 1.69× faster |
| Output reuse: sinh | 8 × 3, float64 | 355.0 | 210.0 | 1.69× faster |
| integer operator.less | 1,024 elements, int64 | 450.7 | 266.4 | 1.69× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,895.0 | 1,120.0 | 1.69× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,300.0 | 1.69× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,300.0 | 1.69× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,550.0 | 1,500.0 | 1.70× faster |
| Array method: flatten | 3 elements | 163.9 | 96.4 | 1.70× faster |
| integer floor divide | 3 elements, int64 | 247.5 | 145.4 | 1.70× faster |
| integer multiply | 3 elements, int64 | 247.9 | 145.4 | 1.70× faster |
| sinh | 3 elements | 255.0 | 149.5 | 1.71× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,900.0 | 1,700.0 | 1.71× faster |
| arctan | 3 elements | 252.5 | 148.0 | 1.71× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,050.0 | 1,200.0 | 1.71× faster |
| Arguments: searchsorted right | 512 elements | 650.0 | 380.0 | 1.71× faster |
| left shift | 3 elements | 246.5 | 143.8 | 1.71× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 350.0 | 1.71× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 600.0 | 350.0 | 1.71× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 700.0 | 1.71× faster |
| Output reuse: clip | 512 × 3, float64 | 2,280.0 | 1,330.0 | 1.71× faster |
| fmax | 3 elements | 290.0 | 169.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 1,800.0 | 1.72× faster |
| vecdot | 1,024 elements | 898.5 | 521.5 | 1.72× faster |
| atleast 1d | 3 elements | 227.5 | 132.0 | 1.72× faster |
| rint | 3 elements | 250.0 | 145.0 | 1.72× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,525.0 | 880.0 | 1.73× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,500.0 | 1.73× faster |
| degrees | 3 elements | 227.9 | 131.4 | 1.73× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,200.0 | 5,300.0 | 1.74× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 330.0 | 190.0 | 1.74× faster |
| Output reuse: expm1 | 8 × 3, float64 | 330.0 | 190.0 | 1.74× faster |
| logical not | 1,024 elements | 687.3 | 395.3 | 1.74× faster |
| rad2deg | 3 elements | 230.9 | 132.8 | 1.74× faster |
| ones | 1,024 elements | 727.4 | 417.1 | 1.74× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 750.0 | 430.0 | 1.74× faster |
| atleast 1d | 1,024 elements | 230.0 | 131.5 | 1.75× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,150.0 | 1,800.0 | 1.75× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 700.0 | 400.0 | 1.75× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,365.0 | 780.0 | 1.75× faster |
| integer subtract | 3 elements, int64 | 255.2 | 145.6 | 1.75× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,000.0 | 2,850.0 | 1.75× faster |
| arcsin | 3 elements | 255.5 | 145.5 | 1.76× faster |
| Array protocol: unpickle | 3 int64 elements | 1,933.9 | 1,100.6 | 1.76× faster |
| integer mod | 3 elements, int64 | 247.5 | 140.8 | 1.76× faster |
| right shift | 3 elements | 245.5 | 139.6 | 1.76× faster |
| Output reuse: amax | 512 × 3, float64 | 9,270.0 | 5,270.0 | 1.76× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,500.0 | 5,400.0 | 1.76× faster |
| integer remainder | 3 elements, int64 | 247.8 | 140.3 | 1.77× faster |
| Output reuse: equal | 512 × 3, float64 | 760.0 | 430.0 | 1.77× faster |
| Output reuse: less | 512 × 3, float64 | 760.0 | 430.0 | 1.77× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 1,750.0 | 1.77× faster |
| integer power | 3 elements, int64 | 246.2 | 138.5 | 1.78× faster |
| integer pow | 3 elements, int64 | 246.2 | 138.5 | 1.78× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 1,800.0 | 1.78× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 450.0 | 1.78× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 450.0 | 1.78× faster |
| Output reuse: tan | 512 × 3, float64 | 4,570.0 | 2,570.0 | 1.78× faster |
| fmin.different | 3 elements | 257.0 | 144.0 | 1.78× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,400.0 | 1.79× faster |
| integer equal | 3 elements, int64 | 246.3 | 137.7 | 1.79× faster |
| integer less | 3 elements, int64 | 246.6 | 137.8 | 1.79× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,610.0 | 8,720.0 | 1.79× faster |
| Output reuse: less equal | 512 × 3, float64 | 770.0 | 430.0 | 1.79× faster |
| Output reuse: greater | 512 × 3, float64 | 770.0 | 430.0 | 1.79× faster |
| Output reuse: greater equal | 512 × 3, float64 | 770.0 | 430.0 | 1.79× faster |
| radians | 3 elements | 229.6 | 128.2 | 1.79× faster |
| integer less equal | 3 elements, int64 | 246.9 | 137.8 | 1.79× faster |
| size | 1,024 elements | 183.0 | 102.0 | 1.79× faster |
| isfinite | 1,024 elements | 421.0 | 234.0 | 1.80× faster |
| 3D vector component-wise division | pre-existing rows | 257.1 | 142.9 | 1.80× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| Arguments: bincount weights | 8 elements | 360.0 | 200.0 | 1.80× faster |
| Output reuse: log1p | 8 × 3, float64 | 360.0 | 200.0 | 1.80× faster |
| Output reuse: abs | 512 × 3, float64 | 450.0 | 250.0 | 1.80× faster |
| Output reuse: negative | 512 × 3, float64 | 450.0 | 250.0 | 1.80× faster |
| deg2rad | 3 elements | 228.8 | 127.0 | 1.80× faster |
| expm1 | 3 elements | 259.5 | 144.0 | 1.80× faster |
| Array method: prod | 1,024 elements | 1,676.5 | 928.0 | 1.81× faster |
| integer not equal | 3 elements, int64 | 249.2 | 137.9 | 1.81× faster |
| floor divide | 1,024 elements | 7,535.4 | 4,168.5 | 1.81× faster |
| logical xor | 3 elements | 256.8 | 141.8 | 1.81× faster |
| add | 1,024 elements | 498.9 | 275.4 | 1.81× faster |
| bitwise and | 1,024 elements | 463.7 | 255.9 | 1.81× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,900.0 | 1,600.0 | 1.81× faster |
| integer subtract | 1,024 elements, int64 | 480.3 | 264.5 | 1.82× faster |
| square | 1,024 elements | 450.5 | 248.0 | 1.82× faster |
| integer greater equal | 3 elements, int64 | 250.1 | 137.5 | 1.82× faster |
| bitwise and | 3 elements | 247.5 | 136.0 | 1.82× faster |
| bitwise xor | 1,024 elements | 464.4 | 255.1 | 1.82× faster |
| bincount | 3 elements | 264.0 | 145.0 | 1.82× faster |
| bitwise or | 1,024 elements | 464.2 | 254.8 | 1.82× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| size | 3 elements | 183.5 | 100.5 | 1.83× faster |
| bitwise xor | 3 elements | 248.2 | 135.9 | 1.83× faster |
| integer greater | 3 elements, int64 | 253.0 | 138.5 | 1.83× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 320.0 | 175.0 | 1.83× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| Output reuse: not equal | 512 × 3, float64 | 770.0 | 420.0 | 1.83× faster |
| bitwise or | 3 elements | 249.4 | 136.0 | 1.83× faster |
| 2D vector component-wise division | pre-existing rows | 257.2 | 140.1 | 1.84× faster |
| copysign | 1,024 elements | 718.0 | 391.0 | 1.84× faster |
| where(condition): 2d | 8 × 2 | 450.0 | 245.0 | 1.84× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 570.0 | 310.0 | 1.84× faster |
| Array method: copy | 1,024 elements | 333.8 | 181.5 | 1.84× faster |
| Output reuse: invert | 512 × 3, int64 | 460.0 | 250.0 | 1.84× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 650.0 | 1.85× faster |
| Output reuse: rint | 8 × 3, float64 | 240.0 | 130.0 | 1.85× faster |
| exp | 3 elements | 254.0 | 137.5 | 1.85× faster |
| Output reuse: floor divide | 8 × 3, float64 | 610.0 | 330.0 | 1.85× faster |
| full | 1,024 elements | 668.0 | 361.0 | 1.85× faster |
| flip | 3 elements | 365.5 | 197.5 | 1.85× faster |
| unique: return counts | 512 elements | 7,200.0 | 3,890.0 | 1.85× faster |
| subtract | 1,024 elements | 499.6 | 269.9 | 1.85× faster |
| flip | 1,024 elements | 366.5 | 197.5 | 1.86× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 1,400.0 | 1.86× faster |
| Output reuse: negative | 8 × 3, float64 | 260.0 | 140.0 | 1.86× faster |
| not equal | 3 elements | 257.3 | 138.4 | 1.86× faster |
| log10 | 3 elements | 267.0 | 143.5 | 1.86× faster |
| log1p | 3 elements | 272.0 | 146.0 | 1.86× faster |
| arctan2 | 3 elements | 268.1 | 143.8 | 1.86× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,520.0 | 815.0 | 1.87× faster |
| diagonal | 1 × 3 | 466.5 | 250.0 | 1.87× faster |
| less equal | 3 elements | 258.1 | 138.3 | 1.87× faster |
| equal | 3 elements | 257.3 | 137.8 | 1.87× faster |
| Output reuse: amin | 512 × 3, float64 | 9,280.0 | 4,970.0 | 1.87× faster |
| multiply | 1,024 elements | 501.2 | 268.2 | 1.87× faster |
| Array method: astype | 3 elements | 202.6 | 108.4 | 1.87× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,300.0 | 2,300.0 | 1.87× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 320.0 | 170.0 | 1.88× faster |
| log2 | 3 elements | 257.0 | 136.5 | 1.88× faster |
| isinf | 3 elements | 252.5 | 134.0 | 1.88× faster |
| signbit | 1,024 elements | 397.0 | 210.5 | 1.89× faster |
| Output reuse: isfinite | 512 × 3, float64 | 415.0 | 220.0 | 1.89× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,800.0 | 1.89× faster |
| logical or | 3 elements | 265.2 | 140.0 | 1.89× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 900.0 | 475.0 | 1.89× faster |
| integer divmod | 3 elements, int64 | 545.0 | 286.4 | 1.90× faster |
| Arguments: sort descending | 512 × 3, float64 | 8,365.0 | 4,390.0 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| Output reuse: isnan | 512 × 3, float64 | 420.0 | 220.0 | 1.91× faster |
| atleast 2d | 3 elements | 393.5 | 206.0 | 1.91× faster |
| not equal | 1,024 elements | 604.9 | 316.0 | 1.91× faster |
| exp | 1,024 elements | 2,294.0 | 1,197.0 | 1.92× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| Output reuse: power | 512 × 3, float64 | 10,130.0 | 5,280.0 | 1.92× faster |
| arange | 3 elements | 258.2 | 134.3 | 1.92× faster |
| divmod | 1,024 elements | 7,947.6 | 4,133.4 | 1.92× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 1,300.0 | 1.92× faster |
| Output reuse: sqrt | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| Output reuse: ceil | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| Output reuse: invert | 8 × 3, int64 | 250.0 | 130.0 | 1.92× faster |
| atleast 2d | 1,024 elements | 393.5 | 204.5 | 1.92× faster |
| Output reuse: sign | 8 × 3, float64 | 260.0 | 135.0 | 1.93× faster |
| diagonal | 32 × 32 | 484.5 | 251.5 | 1.93× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| integer operator.add | 3 elements, int64 | 260.2 | 134.9 | 1.93× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 8,400.0 | 4,350.0 | 1.93× faster |
| log | 3 elements | 259.0 | 134.0 | 1.93× faster |
| operator.xor | 1,024 elements | 475.4 | 245.9 | 1.93× faster |
| isfinite | 3 elements | 258.0 | 133.0 | 1.94× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 475.9 | 245.3 | 1.94× faster |
| Output reuse: tan | 8 × 3, float64 | 330.0 | 170.0 | 1.94× faster |
| signbit | 3 elements | 256.5 | 132.0 | 1.94× faster |
| Output reuse: log10 | 8 × 3, float64 | 350.0 | 180.0 | 1.94× faster |
| operator.divmod | 3 elements | 586.7 | 301.5 | 1.95× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 478.1 | 245.6 | 1.95× faster |
| greater | 3 elements | 270.9 | 139.1 | 1.95× faster |
| less | 3 elements | 269.9 | 138.3 | 1.95× faster |
| nanmax | 1,024 elements, finite/NaN | 1,810.0 | 927.0 | 1.95× faster |
| Output reuse: isinf | 512 × 3, float64 | 430.0 | 220.0 | 1.95× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,350.0 | 1,200.0 | 1.96× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,350.0 | 1,200.0 | 1.96× faster |
| Array method: flatten | 1,024 elements | 356.1 | 181.6 | 1.96× faster |
| greater equal | 3 elements | 270.4 | 137.8 | 1.96× faster |
| integer operator.subtract | 1,024 elements, int64 | 490.2 | 249.4 | 1.97× faster |
| isnan | 3 elements | 262.5 | 133.5 | 1.97× faster |
| unique | 1,024 elements | 12,319.0 | 6,247.5 | 1.97× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 8,300.0 | 4,200.0 | 1.98× faster |
| hypot | 3 elements | 250.5 | 126.6 | 1.98× faster |
| Output reuse: copysign | 512 × 3, float64 | 950.0 | 480.0 | 1.98× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,900.0 | 5,000.0 | 1.98× faster |
| integer power | 1,024 elements, int64 | 1,291.4 | 650.2 | 1.99× faster |
| integer pow | 1,024 elements, int64 | 1,291.8 | 650.0 | 1.99× faster |
| rint | 1,024 elements | 444.5 | 223.5 | 1.99× faster |
| logical and | 1,024 elements | 1,018.2 | 511.1 | 1.99× faster |
| Array protocol: pickle | 3 int64 elements | 3,149.4 | 1,579.1 | 1.99× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 699.9 | 350.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,200.0 | 600.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 600.0 | 300.0 | 2.00× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,000.0 | 3,000.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,400.0 | 2,700.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,400.0 | 2,700.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,400.0 | 2,700.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,400.0 | 2,700.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,250.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,600.0 | 4,800.0 | 2.00× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,600.0 | 5,300.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 300.0 | 2.00× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 450.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 300.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 300.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 300.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,250.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,250.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 300.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,250.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 350.0 | 2.00× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| sqrt out | 8 elements | 240.0 | 120.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 300.0 | 2.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 250.0 | 2.00× faster |
| Output reuse: abs | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: positive | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: cos | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 400.0 | 200.0 | 2.00× faster |
| Output reuse: isnan | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: power | 8 × 3, float64 | 540.0 | 270.0 | 2.00× faster |
| Output reuse: vecdot | 8 × 3, float64 | 580.0 | 290.0 | 2.00× faster |
| around.decimals | 3 elements | 1,430.5 | 715.0 | 2.00× faster |
| integer multiply | 1,024 elements, int64 | 763.4 | 381.2 | 2.00× faster |
| squeeze | 1 × 16 × 64 | 239.5 | 119.5 | 2.00× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,250.0 | 5,100.0 | 2.01× faster |
| nanmin | 1,024 elements, finite/NaN | 1,868.5 | 928.0 | 2.01× faster |
| integer operator.multiply | 3 elements, int64 | 260.4 | 129.3 | 2.01× faster |
| Output reuse: add | 512 × 3, float64 | 625.0 | 310.0 | 2.02× faster |
| operator.floordiv | 3 elements | 261.3 | 129.5 | 2.02× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,700.0 | 5,300.0 | 2.02× faster |
| Output reuse: fmin | 512 × 3, float64 | 810.0 | 400.0 | 2.02× faster |
| isscalar | 3 elements | 441.0 | 217.5 | 2.03× faster |
| full like | 1,024 elements | 816.5 | 402.0 | 2.03× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,240.0 | 610.0 | 2.03× faster |
| isscalar | 1,024 elements | 454.0 | 223.0 | 2.04× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 550.0 | 270.0 | 2.04× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,540.0 | 1,735.0 | 2.04× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,000.0 | 4,900.0 | 2.04× faster |
| Arguments: astype dtype | 8 × 3, float64 | 235.0 | 115.0 | 2.04× faster |
| integer operator.subtract | 3 elements, int64 | 266.4 | 129.9 | 2.05× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 800.0 | 390.0 | 2.05× faster |
| logical and | 3 elements | 267.9 | 130.6 | 2.05× faster |
| Output reuse: add | 8 × 3, float64 | 390.0 | 190.0 | 2.05× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 11,500.0 | 5,600.0 | 2.05× faster |
| Output reuse: concatenate | 8 × 3, float64 | 575.0 | 280.0 | 2.05× faster |
| operator.left shift | 3 elements | 259.4 | 126.2 | 2.06× faster |
| integer operator.power | 1,024 elements, int64 | 1,306.6 | 635.0 | 2.06× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 239.7 | 116.4 | 2.06× faster |
| Output reuse: sign | 512 × 3, float64 | 990.0 | 480.0 | 2.06× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,700.0 | 4,700.0 | 2.06× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,940.0 | 940.0 | 2.06× faster |
| Output reuse: fmax | 512 × 3, float64 | 805.0 | 390.0 | 2.06× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| Output reuse: subtract | 512 × 3, float64 | 620.0 | 300.0 | 2.07× faster |
| Output reuse: multiply | 512 × 3, float64 | 620.0 | 300.0 | 2.07× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,350.0 | 5,000.0 | 2.07× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,355.0 | 1,620.0 | 2.07× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,900.0 | 1,400.0 | 2.07× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,180.0 | 3,940.0 | 2.08× faster |
| linspace: dtype=float64 | 512 samples | 3,260.0 | 1,570.0 | 2.08× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,300.0 | 2.08× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 810.0 | 390.0 | 2.08× faster |
| Output reuse: fabs | 8 × 3, float64 | 270.0 | 130.0 | 2.08× faster |
| operator.right shift | 3 elements | 260.1 | 125.2 | 2.08× faster |
| integer operator.remainder | 3 elements, int64 | 259.9 | 125.1 | 2.08× faster |
| result type | 1,024 elements | 143.4 | 69.0 | 2.08× faster |
| Array method: min | 1,024 elements | 499.5 | 240.3 | 2.08× faster |
| Output reuse: arccos | 512 × 3, float64 | 5,490.0 | 2,640.0 | 2.08× faster |
| operator.xor | 3 elements | 260.7 | 125.3 | 2.08× faster |
| concatenate | 3 elements | 422.5 | 203.0 | 2.08× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| Output reuse: floor | 8 × 3, float64 | 250.0 | 120.0 | 2.08× faster |
| Output reuse: signbit | 8 × 3, float64 | 250.0 | 120.0 | 2.08× faster |
| Output reuse: divmod | 512 × 3, float64 | 12,795.0 | 6,140.0 | 2.08× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11,300.0 | 5,400.0 | 2.09× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 6,700.1 | 3,200.0 | 2.09× faster |
| normalize | 1,024 elements | 1,899.1 | 906.4 | 2.10× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 6,500.0 | 3,100.0 | 2.10× faster |
| integer operator.bitwise and | 3 elements, int64 | 260.8 | 124.3 | 2.10× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,150.0 | 1,500.0 | 2.10× faster |
| repeat | 1,024 elements | 1,727.5 | 822.5 | 2.10× faster |
| copy | 1,024 elements | 504.0 | 239.5 | 2.10× faster |
| integer operator.bitwise or | 3 elements, int64 | 261.6 | 124.3 | 2.10× faster |
| integer operator.power | 3 elements, int64 | 261.3 | 123.8 | 2.11× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,900.0 | 900.0 | 2.11× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 950.0 | 450.0 | 2.11× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,900.0 | 900.0 | 2.11× faster |
| integer operator.multiply | 1,024 elements, int64 | 774.4 | 366.1 | 2.12× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,500.0 | 2,600.0 | 2.12× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,500.0 | 2,600.0 | 2.12× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,500.0 | 2,600.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| result type | 3 elements | 143.5 | 67.7 | 2.12× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 800.0 | 2.12× faster |
| Output reuse: arccos | 8 × 3, float64 | 340.0 | 160.0 | 2.12× faster |
| Output reuse: floor divide | 512 × 3, float64 | 12,525.0 | 5,880.0 | 2.13× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 980.0 | 460.0 | 2.13× faster |
| round.decimals | 3 elements | 1,549.0 | 727.0 | 2.13× faster |
| less equal | 1,024 elements | 596.7 | 279.9 | 2.13× faster |
| Array method: max | 1,024 elements | 504.4 | 236.6 | 2.13× faster |
| sin | 3 elements | 239.0 | 112.1 | 2.13× faster |
| Output reuse: exp | 512 × 3, float64 | 3,220.0 | 1,510.0 | 2.13× faster |
| Output reuse: sin | 8 × 3, float64 | 320.0 | 150.0 | 2.13× faster |
| arccos | 3 elements | 242.9 | 113.8 | 2.13× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,350.0 | 1,100.0 | 2.14× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 620.0 | 290.0 | 2.14× faster |
| integer operator.less equal | 3 elements, int64 | 262.0 | 122.4 | 2.14× faster |
| shape | 3 elements | 167.0 | 78.0 | 2.14× faster |
| integer operator.equal | 3 elements, int64 | 262.6 | 122.6 | 2.14× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,500.0 | 699.9 | 2.14× faster |
| equal | 1,024 elements | 599.5 | 279.5 | 2.14× faster |
| copy | 3 elements | 325.0 | 151.5 | 2.15× faster |
| shape | 1,024 elements | 167.5 | 78.0 | 2.15× faster |
| minimum | 3 elements | 253.5 | 117.7 | 2.15× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,600.0 | 2,600.0 | 2.15× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 1,300.0 | 2.15× faster |
| maximum | 3 elements | 253.3 | 117.6 | 2.15× faster |
| expm1 | 1,024 elements | 2,959.5 | 1,374.0 | 2.15× faster |
| integer operator.greater | 3 elements, int64 | 265.8 | 123.3 | 2.16× faster |
| integer operator.not equal | 3 elements, int64 | 264.0 | 122.3 | 2.16× faster |
| integer operator.less | 3 elements, int64 | 264.5 | 122.5 | 2.16× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,150.0 | 4,700.0 | 2.16× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 8,100.0 | 3,750.0 | 2.16× faster |
| tan | 1,024 elements | 3,718.1 | 1,719.3 | 2.16× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,750.0 | 4,500.0 | 2.17× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 650.0 | 300.0 | 2.17× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 650.0 | 300.0 | 2.17× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 650.0 | 300.0 | 2.17× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 650.0 | 300.0 | 2.17× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,200.0 | 2.17× faster |
| Output reuse: isinf | 8 × 3, float64 | 260.0 | 120.0 | 2.17× faster |
| Output reuse: isfinite | 8 × 3, float64 | 260.0 | 120.0 | 2.17× faster |
| Output reuse: subtract | 8 × 3, float64 | 390.0 | 180.0 | 2.17× faster |
| Output reuse: multiply | 8 × 3, float64 | 390.0 | 180.0 | 2.17× faster |
| tan | 3 elements | 240.6 | 110.9 | 2.17× faster |
| integer operator.greater equal | 3 elements, int64 | 265.5 | 122.3 | 2.17× faster |
| less | 1,024 elements | 609.4 | 280.5 | 2.17× faster |
| cos | 3 elements | 237.2 | 108.9 | 2.18× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 8,499.9 | 3,900.0 | 2.18× faster |
| linalg.norm | 1,024 elements | 1,204.3 | 552.4 | 2.18× faster |
| greater | 1,024 elements | 610.4 | 279.8 | 2.18× faster |
| greater equal | 1,024 elements | 611.6 | 279.4 | 2.19× faster |
| logical not | 3 elements | 229.7 | 104.9 | 2.19× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,360.0 | 1,990.0 | 2.19× faster |
| integer add | 1,024 elements, int64 | 469.6 | 214.2 | 2.19× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,940.0 | 1,340.0 | 2.19× faster |
| ones like | 1,024 elements | 973.5 | 443.5 | 2.20× faster |
| invert | 3 elements | 227.4 | 103.5 | 2.20× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,900.0 | 4,500.0 | 2.20× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| positive | 3 elements | 230.0 | 104.4 | 2.20× faster |
| integer positive | 3 elements, int64 | 230.6 | 104.3 | 2.21× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,200.0 | 4,600.0 | 2.22× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,100.0 | 5,000.0 | 2.22× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,550.0 | 5,200.0 | 2.22× faster |
| allclose | 1,024 elements | 12,086.0 | 5,439.5 | 2.22× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,000.0 | 900.0 | 2.22× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 450.0 | 2.22× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,000.0 | 450.0 | 2.22× faster |
| integer negative | 3 elements, int64 | 229.2 | 102.9 | 2.23× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,600.0 | 5,200.0 | 2.23× faster |
| bitwise not | 3 elements | 230.8 | 103.4 | 2.23× faster |
| Output reuse: divide | 8 × 3, float64 | 380.0 | 170.0 | 2.24× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,010.0 | 450.0 | 2.24× faster |
| where(condition): 1d | 512 elements | 1,190.0 | 530.0 | 2.25× faster |
| variable-count repeat | 8 elements, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 800.0 | 2.25× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 400.0 | 2.25× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 900.0 | 400.0 | 2.25× faster |
| bitwise invert | 3 elements | 232.3 | 103.2 | 2.25× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,190.0 | 2,300.0 | 2.26× faster |
| arctan | 1,024 elements | 3,579.5 | 1,584.0 | 2.26× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,300.0 | 5,000.0 | 2.26× faster |
| integer absolute | 3 elements, int64 | 230.8 | 102.0 | 2.26× faster |
| Arguments: interp period | 512 elements | 10,690.0 | 4,720.0 | 2.26× faster |
| Output reuse: cos | 512 × 3, float64 | 4,170.0 | 1,840.0 | 2.27× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,020.0 | 450.0 | 2.27× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,100.0 | 2.27× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,100.0 | 2.27× faster |
| integer maximum | 3 elements, int64 | 246.3 | 107.9 | 2.28× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 5,300.0 | 2.28× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,400.0 | 2,800.0 | 2.29× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 700.0 | 2.29× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 350.0 | 2.29× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 350.0 | 2.29× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 350.0 | 2.29× faster |
| integer minimum | 3 elements, int64 | 246.9 | 108.0 | 2.29× faster |
| integer abs | 3 elements, int64 | 233.1 | 101.9 | 2.29× faster |
| reshape | 1,024 elements | 445.0 | 194.5 | 2.29× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,020.0 | 445.0 | 2.29× faster |
| integer positive | 1,024 elements, int64 | 427.7 | 186.5 | 2.29× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,900.0 | 1,700.0 | 2.29× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,900.0 | 1,700.0 | 2.29× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 390.0 | 170.0 | 2.29× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 390.0 | 170.0 | 2.29× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,350.0 | 2.30× faster |
| ceil | 1,024 elements | 421.3 | 183.2 | 2.30× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,000.0 | 2.30× faster |
| linspace: retstep=True | 512 samples | 3,045.0 | 1,320.0 | 2.31× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,700.0 | 6,800.0 | 2.31× faster |
| cos | 1,024 elements | 2,846.4 | 1,232.1 | 2.31× faster |
| sign | 3 elements | 239.7 | 103.7 | 2.31× faster |
| count nonzero | 3 elements | 217.5 | 94.0 | 2.31× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,300.0 | 5,300.0 | 2.32× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,250.0 | 1,400.0 | 2.32× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 395.0 | 170.0 | 2.32× faster |
| transpose | 1 × 3 | 280.0 | 120.5 | 2.32× faster |
| integer operator.add | 1,024 elements, int64 | 478.6 | 205.2 | 2.33× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 699.9 | 300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 700.0 | 300.0 | 2.33× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,400.0 | 6,600.0 | 2.33× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 700.0 | 300.0 | 2.33× faster |
| in-place bitwise xor | 1,024 elements | 700.0 | 300.0 | 2.33× faster |
| bitwise not | 1,024 elements | 430.5 | 184.0 | 2.34× faster |
| indices | 32 × 32 | 2,335.5 | 998.0 | 2.34× faster |
| concatenate | 1,024 elements | 880.5 | 376.0 | 2.34× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,700.0 | 6,700.1 | 2.34× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,700.0 | 6,700.0 | 2.34× faster |
| bitwise invert | 1,024 elements | 432.1 | 183.9 | 2.35× faster |
| Array method: all | 1,024 elements | 1,130.0 | 480.7 | 2.35× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,750.0 | 6,700.0 | 2.35× faster |
| Output reuse: fmax | 8 × 3, float64 | 400.0 | 170.0 | 2.35× faster |
| floor | 1,024 elements | 429.7 | 182.5 | 2.35× faster |
| bool | scalar 1,024 | 179.0 | 76.0 | 2.36× faster |
| invert | 1,024 elements | 433.1 | 183.8 | 2.36× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 4,700.0 | 2.36× faster |
| Arguments: tobytes order | 8 × 3, float64 | 260.0 | 110.0 | 2.36× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,500.0 | 6,550.0 | 2.37× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 307.5 | 129.5 | 2.37× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,515.0 | 5,270.0 | 2.37× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 950.0 | 400.0 | 2.38× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 799.9 | 2.38× faster |
| unravel index | 3 elements | 512.0 | 215.0 | 2.38× faster |
| bool | scalar 3 | 183.5 | 77.0 | 2.38× faster |
| prod | 1,024 elements | 2,140.5 | 898.0 | 2.38× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,500.0 | 6,500.0 | 2.38× faster |
| Output reuse: round | 8 × 3, float64 | 620.0 | 260.0 | 2.38× faster |
| transpose | 16 × 64 | 287.5 | 120.5 | 2.39× faster |
| sqrt | 3 elements | 225.0 | 94.2 | 2.39× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,300.0 | 6,400.0 | 2.39× faster |
| Output reuse: right shift | 512 × 3, int64 | 670.0 | 280.0 | 2.39× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 11,500.0 | 4,800.0 | 2.40× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,000.0 | 2.40× faster |
| Output reuse: remainder | 8 × 3, float64 | 600.0 | 250.0 | 2.40× faster |
| arccos | 1,024 elements | 4,261.4 | 1,767.3 | 2.41× faster |
| integer operator.positive | 1,024 elements, int64 | 430.8 | 178.6 | 2.41× faster |
| nonzero | 3 elements | 382.5 | 158.5 | 2.41× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| abs | 3 elements | 237.5 | 98.2 | 2.42× faster |
| absolute | 3 elements | 237.6 | 98.0 | 2.42× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 700.0 | 2.43× faster |
| linspace: dtype=bool | 512 samples | 3,720.0 | 1,530.0 | 2.43× faster |
| column stack | 1,024 elements | 2,220.5 | 912.5 | 2.43× faster |
| arcsin | 1,024 elements | 4,215.5 | 1,727.5 | 2.44× faster |
| remainder | 1,024 elements | 7,514.7 | 3,076.6 | 2.44× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,650.0 | 6,400.0 | 2.45× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,170.0 | 2,520.0 | 2.45× faster |
| Arguments: index range | 512 × 3, float64 | 17,120.0 | 6,990.0 | 2.45× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,700.0 | 6,400.0 | 2.45× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,100.0 | 2.45× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,400.0 | 2,600.0 | 2.46× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,600.0 | 650.0 | 2.46× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 16,000.0 | 6,500.0 | 2.46× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 16,000.0 | 6,500.0 | 2.46× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,450.0 | 1,400.0 | 2.46× faster |
| 3D vector absolute value | pre-existing rows | 241.0 | 97.7 | 2.47× faster |
| reshape | 3 elements | 449.0 | 182.0 | 2.47× faster |
| isclose | 1,024 elements | 10,652.5 | 4,312.0 | 2.47× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,280.0 | 2,940.0 | 2.48× faster |
| frombuffer.offset | 3 elements | 332.0 | 134.0 | 2.48× faster |
| where | 1,024 elements | 1,093.2 | 440.9 | 2.48× faster |
| Output reuse: left shift | 512 × 3, int64 | 670.0 | 270.0 | 2.48× faster |
| frombuffer.offset | 1,024 elements | 334.0 | 134.5 | 2.48× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,900.0 | 6,400.0 | 2.48× faster |
| mod | 1,024 elements | 7,506.0 | 3,018.5 | 2.49× faster |
| 2D vector absolute value | pre-existing rows | 241.0 | 96.9 | 2.49× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,700.0 | 6,300.0 | 2.49× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,320.0 | 930.0 | 2.49× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,750.0 | 1,500.0 | 2.50× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 600.0 | 2.50× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 16,000.0 | 6,400.0 | 2.50× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 300.0 | 2.50× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 300.0 | 2.50× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 300.0 | 2.50× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 300.0 | 2.50× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 300.0 | 2.50× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 15,000.0 | 6,000.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| in-place mod | 3 elements | 500.0 | 200.0 | 2.50× faster |
| in-place bitwise and | 3 elements | 500.0 | 200.0 | 2.50× faster |
| Output reuse: fmin | 8 × 3, float64 | 400.0 | 160.0 | 2.50× faster |
| take | 1,024 elements | 2,447.5 | 974.0 | 2.51× faster |
| integer operator.invert | 1,024 elements, int64 | 429.5 | 170.9 | 2.51× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 9,300.0 | 3,700.0 | 2.51× faster |
| negative | 3 elements | 239.6 | 95.3 | 2.51× faster |
| floor | 3 elements | 231.4 | 92.0 | 2.52× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,600.0 | 6,200.0 | 2.52× faster |
| Array method: min | 3 elements | 381.3 | 151.5 | 2.52× faster |
| ceil | 3 elements | 230.8 | 91.7 | 2.52× faster |
| fliplr | 3 elements | 262.5 | 104.0 | 2.52× faster |
| Output reuse: sum | 512 × 3, float64 | 4,220.0 | 1,670.0 | 2.53× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,100.0 | 3,600.0 | 2.53× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 1,500.0 | 2.53× faster |
| integer operator.negative | 3 elements, int64 | 241.8 | 94.8 | 2.55× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 900.0 | 2.56× faster |
| integer operator.invert | 3 elements, int64 | 241.7 | 94.3 | 2.56× faster |
| linspace: array endpoints, axis=1 | 512 samples | 11,805.0 | 4,600.0 | 2.57× faster |
| Array method: max | 3 elements | 384.2 | 149.5 | 2.57× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 700.0 | 2.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 350.0 | 2.57× faster |
| 2D vector unary plus | pre-existing rows | 241.6 | 93.9 | 2.57× faster |
| integer operator.positive | 3 elements, int64 | 243.3 | 94.2 | 2.58× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,200.0 | 2.58× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,560.0 | 990.0 | 2.59× faster |
| fliplr | 1,024 elements | 270.5 | 104.5 | 2.59× faster |
| logical xor | 1,024 elements | 919.8 | 354.7 | 2.59× faster |
| linspace: dtype=int64 | 512 samples | 4,050.0 | 1,560.0 | 2.60× faster |
| 3D vector unary plus | pre-existing rows | 244.0 | 93.9 | 2.60× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,500.0 | 2,500.0 | 2.60× faster |
| logical or | 1,024 elements | 1,018.3 | 391.2 | 2.60× faster |
| Output reuse: sin | 512 × 3, float64 | 4,530.0 | 1,740.0 | 2.60× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,240.0 | 1,240.0 | 2.61× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,400.0 | 1,300.0 | 2.62× faster |
| sum method: out | 8 × 4 × 3, float64 | 970.0 | 370.0 | 2.62× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,150.0 | 1,200.0 | 2.62× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,150.0 | 1,200.0 | 2.62× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 14,700.0 | 5,600.0 | 2.62× faster |
| integer operator.absolute | 3 elements, int64 | 247.7 | 94.0 | 2.64× faster |
| divmod | 3 elements | 566.6 | 214.5 | 2.64× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 1,400.0 | 2.64× faster |
| 2D vector addition | indexed row, tuple as right operand | 503.1 | 190.3 | 2.64× faster |
| int64 | scalar 1,024 | 198.5 | 75.0 | 2.65× faster |
| Array method: prod | 3 elements | 436.0 | 164.5 | 2.65× faster |
| int64 | scalar 3 | 197.5 | 74.5 | 2.65× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 799.9 | 300.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 799.9 | 300.0 | 2.67× faster |
| variable-count repeat | 8 elements, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 800.0 | 300.0 | 2.67× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 600.0 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 900.0 | 2.67× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 800.0 | 300.0 | 2.67× faster |
| in-place power | 1,024 elements | 800.0 | 300.0 | 2.67× faster |
| Arguments: reshape copy | 512 × 3, float64 | 960.0 | 360.0 | 2.67× faster |
| Output reuse: maximum | 8 × 3, float64 | 400.0 | 150.0 | 2.67× faster |
| Output reuse: minimum | 8 × 3, float64 | 400.0 | 150.0 | 2.67× faster |
| Output reuse: less | 8 × 3, float64 | 400.0 | 150.0 | 2.67× faster |
| Arguments: tobytes order | 512 × 3, float64 | 965.0 | 360.0 | 2.68× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,150.0 | 4,150.0 | 2.69× faster |
| Output reuse: sinh | 512 × 3, float64 | 7,150.0 | 2,660.0 | 2.69× faster |
| sinh | 1,024 elements | 4,920.0 | 1,827.5 | 2.69× faster |
| empty like | 1,024 elements | 325.5 | 120.5 | 2.70× faster |
| integer true divide | 1,024 elements, int64 | 1,700.7 | 628.8 | 2.70× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,100.0 | 4,100.0 | 2.71× faster |
| integer divide | 1,024 elements, int64 | 1,703.0 | 628.6 | 2.71× faster |
| intp | scalar 1,024 | 202.0 | 74.5 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 510.2 | 187.5 | 2.72× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,000.0 | 2,200.0 | 2.73× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,000.0 | 2,200.0 | 2.73× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,550.0 | 2,400.0 | 2.73× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 14,200.0 | 5,200.0 | 2.73× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 13,950.0 | 5,100.0 | 2.74× faster |
| integer remainder | 1,024 elements, int64 | 1,395.6 | 510.1 | 2.74× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 514.9 | 188.1 | 2.74× faster |
| integer mod | 1,024 elements, int64 | 1,392.2 | 506.9 | 2.75× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,600.0 | 2,400.0 | 2.75× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,100.0 | 400.0 | 2.75× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,200.0 | 800.0 | 2.75× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 400.0 | 2.75× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 400.0 | 2.75× faster |
| array equiv | 3 elements | 1,060.5 | 385.5 | 2.75× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,100.0 | 3,300.0 | 2.76× faster |
| Output reuse: not equal | 8 × 3, float64 | 400.0 | 145.0 | 2.76× faster |
| Output reuse: less equal | 8 × 3, float64 | 400.0 | 145.0 | 2.76× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 514.6 | 186.3 | 2.76× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,689.8 | 611.6 | 2.76× faster |
| Arguments: index range | 8 × 3, float64 | 1,245.0 | 450.0 | 2.77× faster |
| matmul | 1,024 elements | 903.7 | 326.2 | 2.77× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 519.3 | 187.4 | 2.77× faster |
| diag | 32 elements | 978.0 | 352.0 | 2.78× faster |
| linspace: endpoint=False | 512 samples | 2,810.0 | 1,010.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,950.0 | 700.0 | 2.79× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,950.0 | 700.0 | 2.79× faster |
| Output reuse: copysign | 8 × 3, float64 | 390.0 | 140.0 | 2.79× faster |
| 2D vector addition | indexed row, tuple as left operand | 517.4 | 185.7 | 2.79× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,200.0 | 3,300.0 | 2.79× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,350.0 | 4,070.0 | 2.79× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,070.0 | 1,100.0 | 2.79× faster |
| 3D vector addition | indexed row, tuple as right operand | 537.6 | 192.4 | 2.79× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,200.0 | 1,500.0 | 2.80× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 250.0 | 2.80× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 250.0 | 2.80× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 529.5 | 188.8 | 2.80× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 535.8 | 191.0 | 2.81× faster |
| intp | scalar 3 | 210.5 | 75.0 | 2.81× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,600.0 | 2,350.0 | 2.81× faster |
| where(condition): 2d | 512 × 2 | 4,270.0 | 1,520.0 | 2.81× faster |
| unravel index | 1,024 elements | 1,947.5 | 693.0 | 2.81× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 533.6 | 189.8 | 2.81× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,700.0 | 3,800.0 | 2.82× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,405.3 | 498.7 | 2.82× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,100.0 | 2.82× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 930.0 | 330.0 | 2.82× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,250.0 | 4,700.0 | 2.82× faster |
| sign | 1,024 elements | 954.4 | 338.1 | 2.82× faster |
| Array method: any | 3 elements | 741.0 | 262.5 | 2.82× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,800.0 | 1,700.0 | 2.82× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,800.0 | 1,700.0 | 2.82× faster |
| array equal | 1,024 elements | 1,291.5 | 457.0 | 2.83× faster |
| array equal | 3 elements | 899.5 | 318.0 | 2.83× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 535.9 | 189.3 | 2.83× faster |
| variable-count repeat | 8 elements, float64, contiguous | 850.0 | 300.0 | 2.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 850.0 | 300.0 | 2.83× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 850.0 | 300.0 | 2.83× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 850.0 | 300.0 | 2.83× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 850.0 | 300.0 | 2.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 850.0 | 300.0 | 2.83× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,650.0 | 3,750.0 | 2.84× faster |
| array equiv | 1,024 elements | 1,497.0 | 526.5 | 2.84× faster |
| Output reuse: var | 512 × 3, float64 | 13,145.0 | 4,620.0 | 2.85× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 1,300.0 | 2.85× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 517.7 | 181.8 | 2.85× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 570.0 | 200.0 | 2.85× faster |
| Array method: sum | 1,024 elements | 598.8 | 209.8 | 2.85× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,000.0 | 2,100.0 | 2.86× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,000.0 | 2,100.0 | 2.86× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,000.0 | 2,450.0 | 2.86× faster |
| Output reuse: equal | 8 × 3, float64 | 400.0 | 140.0 | 2.86× faster |
| Output reuse: greater | 8 × 3, float64 | 400.0 | 140.0 | 2.86× faster |
| Output reuse: greater equal | 8 × 3, float64 | 400.0 | 140.0 | 2.86× faster |
| 2D vector negation | pre-existing rows | 245.8 | 86.0 | 2.86× faster |
| 3D vector negation | pre-existing rows | 248.2 | 86.8 | 2.86× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,345.0 | 820.0 | 2.86× faster |
| Output reuse: clip | 8 × 3, float64 | 1,230.0 | 430.0 | 2.86× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,300.0 | 1,500.0 | 2.87× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 260.0 | 90.5 | 2.87× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,300.0 | 800.0 | 2.88× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,900.0 | 2,400.0 | 2.88× faster |
| Arguments: reshape copy | 8 × 3, float64 | 690.0 | 240.0 | 2.88× faster |
| 3D vector addition | indexed row, tuple as left operand | 539.4 | 187.6 | 2.88× faster |
| outer | 1,024 elements | 7,124.0 | 2,471.5 | 2.88× faster |
| log2 | 1,024 elements | 3,115.5 | 1,080.0 | 2.88× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,070.0 | 370.0 | 2.89× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,285.0 | 790.0 | 2.89× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 516.9 | 178.5 | 2.90× faster |
| log | 1,024 elements | 3,135.5 | 1,081.0 | 2.90× faster |
| Arguments: index tuple | 512 × 3, float64 | 930.0 | 320.0 | 2.91× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,240.0 | 770.0 | 2.91× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,480.0 | 1,540.0 | 2.91× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,000.0 | 2,400.0 | 2.92× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,200.0 | 2.92× faster |
| Arguments: take clip | 8 × 3, float64 | 700.0 | 240.0 | 2.92× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 8,950.0 | 3,050.0 | 2.93× faster |
| Output reuse: log | 512 × 3, float64 | 4,520.0 | 1,540.0 | 2.94× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,050.0 | 2,400.0 | 2.94× faster |
| diag | 3 elements | 762.5 | 259.0 | 2.94× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,900.0 | 2,000.0 | 2.95× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 542.3 | 183.6 | 2.95× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,060.0 | 2,390.0 | 2.95× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,500.0 | 2,200.0 | 2.95× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,210.0 | 4,470.0 | 2.96× faster |
| Arguments: var correction | 512 × 3, float64 | 13,250.0 | 4,480.0 | 2.96× faster |
| clip | 1,024 elements | 1,926.5 | 651.1 | 2.96× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,325.0 | 4,500.0 | 2.96× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 8,900.0 | 3,000.0 | 2.97× faster |
| log1p | 1,024 elements | 4,864.0 | 1,639.5 | 2.97× faster |
| Array method: astype | 1,024 elements | 628.6 | 211.8 | 2.97× faster |
| matmul | 3 elements | 468.8 | 157.8 | 2.97× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,230.0 | 750.0 | 2.97× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,800.0 | 1,950.0 | 2.97× faster |
| sort | 1,024 elements, non-monotonic, repeated | 11,717.5 | 3,939.0 | 2.97× faster |
| squared distance | 1,024 elements | 1,345.5 | 452.3 | 2.97× faster |
| eye | 32 × 32 | 1,030.0 | 345.5 | 2.98× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 541.1 | 181.0 | 2.99× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,810.0 | 605.0 | 2.99× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 899.9 | 300.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,600.0 | 2,200.0 | 3.00× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,600.0 | 2,200.0 | 3.00× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,600.0 | 2,200.0 | 3.00× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,830.0 | 610.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 800.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 800.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 600.0 | 200.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 600.0 | 200.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 600.0 | 200.0 | 3.00× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,500.0 | 500.0 | 3.00× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,620.0 | 540.0 | 3.00× faster |
| column stack | 3 elements | 1,275.5 | 424.5 | 3.00× faster |
| 2D vector subtraction | existing row, tuple as left operand | 416.2 | 138.3 | 3.01× faster |
| 2D vector addition | existing row, tuple as right operand | 419.8 | 139.2 | 3.02× faster |
| arctan2 | 1,024 elements | 8,656.5 | 2,868.8 | 3.02× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 800.0 | 265.0 | 3.02× faster |
| eye | 2 × 2 | 735.0 | 243.0 | 3.02× faster |
| isneginf | 1,024 elements | 1,261.5 | 417.0 | 3.03× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,900.0 | 1,950.0 | 3.03× faster |
| Arguments: index tuple | 8 × 3, float64 | 940.0 | 310.0 | 3.03× faster |
| Output reuse: hypot | 8 × 3, float64 | 440.0 | 145.0 | 3.03× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 425.0 | 140.0 | 3.04× faster |
| vstack | 1,024 elements | 1,904.5 | 626.5 | 3.04× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 417.0 | 137.1 | 3.04× faster |
| sort | 3 elements, non-monotonic | 601.5 | 197.5 | 3.05× faster |
| 2D vector addition | existing row, tuple as left operand | 415.1 | 136.2 | 3.05× faster |
| 2D vector subtraction | existing row, tuple as right operand | 418.6 | 137.1 | 3.05× faster |
| random.rand | 3 elements | 399.5 | 130.0 | 3.07× faster |
| Output reuse: std | 512 × 3, float64 | 13,810.0 | 4,480.0 | 3.08× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,235.0 | 400.0 | 3.09× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 419.3 | 135.3 | 3.10× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,000.0 | 3.10× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 1,000.0 | 3.10× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,100.0 | 1,000.0 | 3.10× faster |
| 3D vector subtraction | existing row, tuple as left operand | 434.4 | 140.1 | 3.10× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,175.0 | 1,340.0 | 3.12× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 424.3 | 135.7 | 3.13× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,950.0 | 1,900.0 | 3.13× faster |
| random.rand | 1,024 elements | 3,838.0 | 1,225.0 | 3.13× faster |
| trace | 32 × 32 | 725.0 | 230.5 | 3.15× faster |
| Arguments: searchsorted right | 8 elements | 630.0 | 200.0 | 3.15× faster |
| 3D vector subtraction | existing row, tuple as right operand | 440.2 | 139.5 | 3.16× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,000.0 | 1,900.0 | 3.16× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 432.6 | 136.8 | 3.16× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,535.0 | 485.0 | 3.16× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,750.0 | 1,500.0 | 3.17× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 3D vector addition | existing row, tuple as right operand | 445.9 | 140.8 | 3.17× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,700.0 | 1,480.0 | 3.18× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,325.0 | 730.0 | 3.18× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,770.0 | 4,310.0 | 3.19× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 444.9 | 139.2 | 3.20× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,800.0 | 1,500.0 | 3.20× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 500.0 | 3.20× faster |
| Output reuse: positive | 512 × 3, float64 | 800.0 | 250.0 | 3.20× faster |
| Arguments: std correction | 512 × 3, float64 | 13,860.0 | 4,325.0 | 3.20× faster |
| Arguments: fromiter count | 512 Python integers | 7,020.0 | 2,190.0 | 3.21× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,890.0 | 4,330.0 | 3.21× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 410.7 | 127.9 | 3.21× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,240.0 | 695.0 | 3.22× faster |
| 3D vector addition | existing row, tuple as left operand | 444.5 | 137.9 | 3.22× faster |
| trace | 1 × 3 | 695.0 | 215.5 | 3.23× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,100.0 | 2,200.0 | 3.23× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,100.0 | 2,200.0 | 3.23× faster |
| linalg.det | 32 × 32 | 6,332.9 | 1,961.1 | 3.23× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 446.5 | 138.2 | 3.23× faster |
| determinant | 32 × 32 | 6,332.4 | 1,959.7 | 3.23× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,845.0 | 570.0 | 3.24× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,385.0 | 1,350.0 | 3.25× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 650.0 | 200.0 | 3.25× faster |
| Output reuse: right shift | 8 × 3, int64 | 455.0 | 140.0 | 3.25× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,275.0 | 390.0 | 3.27× faster |
| Arguments: take wrap | 8 × 3, float64 | 720.0 | 220.0 | 3.27× faster |
| vstack | 3 elements | 1,383.5 | 422.0 | 3.28× faster |
| operator.matmul | 1,024 elements | 939.5 | 285.5 | 3.29× faster |
| integer divide | 3 elements, int64 | 526.8 | 159.9 | 3.29× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,100.0 | 1,850.0 | 3.30× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,100.0 | 2,150.0 | 3.30× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 20,200.0 | 6,100.0 | 3.31× faster |
| fromiter | 1,024 elements | 13,616.5 | 4,106.5 | 3.32× faster |
| diff | 1,024 elements | 1,559.0 | 470.0 | 3.32× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 432.9 | 130.4 | 3.32× faster |
| integer true divide | 3 elements, int64 | 535.0 | 161.0 | 3.32× faster |
| diff | 3 elements | 1,283.0 | 386.0 | 3.32× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,000.0 | 300.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,000.0 | 6,000.0 | 3.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,000.0 | 300.0 | 3.33× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,000.0 | 300.0 | 3.33× faster |
| Output reuse: left shift | 8 × 3, int64 | 450.0 | 135.0 | 3.33× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,740.0 | 520.0 | 3.35× faster |
| count nonzero | 1,024 elements | 576.0 | 172.0 | 3.35× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 438.9 | 131.0 | 3.35× faster |
| Arguments: unique equal nan | 512 elements | 7,640.0 | 2,270.0 | 3.37× faster |
| random.uniform | 1,024 elements | 4,633.5 | 1,374.5 | 3.37× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,720.0 | 510.0 | 3.37× faster |
| cumprod | 1,024 elements | 4,286.4 | 1,270.8 | 3.37× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 13,000.0 | 3,850.0 | 3.38× faster |
| take | 3 elements | 623.0 | 184.5 | 3.38× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,100.0 | 2,100.0 | 3.38× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,050.0 | 900.0 | 3.39× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,900.0 | 3,800.0 | 3.39× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,400.0 | 1,000.0 | 3.40× faster |
| in-place mod | 1,024 elements | 1,700.0 | 500.0 | 3.40× faster |
| dot | 1,024 elements | 817.4 | 240.2 | 3.40× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,800.0 | 1,700.0 | 3.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,100.0 | 1,200.0 | 3.42× faster |
| Output reuse: mean | 512 × 3, float64 | 5,240.0 | 1,530.0 | 3.42× faster |
| stack | 1,024 elements | 1,812.7 | 527.5 | 3.44× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,750.0 | 800.0 | 3.44× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| Array protocol: iter | 3 int64 elements | 391.5 | 113.6 | 3.45× faster |
| rollaxis | 16 × 64 | 513.0 | 148.5 | 3.45× faster |
| inner | 1,024 elements | 951.5 | 274.5 | 3.47× faster |
| vecdot | 3 elements | 440.5 | 127.0 | 3.47× faster |
| rollaxis | 1 × 3 | 514.0 | 148.0 | 3.47× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,620.0 | 1,330.0 | 3.47× faster |
| integer operator.matmul | 3 elements, int64 | 472.2 | 135.8 | 3.48× faster |
| meshgrid | two 32-element vectors | 6,963.5 | 2,001.0 | 3.48× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,965.0 | 1,135.0 | 3.49× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,200.0 | 1,200.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 200.0 | 3.50× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 200.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,900.0 | 1,400.0 | 3.50× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,900.0 | 1,400.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 700.0 | 200.0 | 3.50× faster |
| in-place bitwise and | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| in-place bitwise or | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| in-place left shift | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| in-place right shift | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,235.0 | 1,210.0 | 3.50× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,680.0 | 480.0 | 3.50× faster |
| broadcast arrays | 3 elements | 830.0 | 236.0 | 3.52× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,010.0 | 1,990.0 | 3.52× faster |
| identity | 32 × 32 | 1,333.5 | 378.0 | 3.53× faster |
| sin | 1,024 elements | 4,107.6 | 1,163.1 | 3.53× faster |
| broadcast arrays | 1,024 elements | 839.0 | 237.5 | 3.53× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,650.0 | 750.0 | 3.53× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,200.0 | 2,600.0 | 3.54× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,200.0 | 2,600.0 | 3.54× faster |
| ravel multi index | 3 elements | 644.5 | 182.0 | 3.54× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| Arguments: astype dtype | 512 × 3, float64 | 890.0 | 250.0 | 3.56× faster |
| Output reuse: prod | 512 × 3, float64 | 3,825.0 | 1,070.0 | 3.57× faster |
| all | 1,024 elements | 1,562.9 | 436.6 | 3.58× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,632.0 | 5,483.8 | 3.58× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,300.0 | 1,200.0 | 3.58× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 860.0 | 240.0 | 3.58× faster |
| Array protocol: iter | 1,024 int64 elements | 19,296.0 | 5,380.3 | 3.59× faster |
| positive | 1,024 elements | 669.2 | 186.2 | 3.59× faster |
| moveaxis | 16 × 64 | 1,713.5 | 476.0 | 3.60× faster |
| Output reuse: argmax | 8 × 3, float64 | 650.0 | 180.0 | 3.61× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,500.0 | 2,900.0 | 3.62× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,800.0 | 1,600.0 | 3.62× faster |
| moveaxis | 1 × 3 | 1,709.5 | 471.0 | 3.63× faster |
| distance | 1,024 elements | 1,788.3 | 492.0 | 3.63× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 4,000.0 | 1,100.0 | 3.64× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 800.0 | 220.0 | 3.64× faster |
| arcsinh | 1,024 elements | 6,711.5 | 1,834.5 | 3.66× faster |
| flatnonzero | 3 elements | 772.5 | 211.0 | 3.66× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,100.0 | 300.0 | 3.67× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,100.0 | 300.0 | 3.67× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 9,810.0 | 2,670.0 | 3.67× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,580.0 | 430.0 | 3.67× faster |
| cross | 1,024 × 3 | 16,647.5 | 4,514.7 | 3.69× faster |
| identity | 2 × 2 | 1,014.0 | 274.5 | 3.69× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,110.0 | 300.0 | 3.70× faster |
| Arguments: full like shape | 8 × 3, float64 | 815.0 | 220.0 | 3.70× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,630.0 | 440.0 | 3.70× faster |
| squared length | 1,024 elements | 853.3 | 230.2 | 3.71× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 2,600.0 | 3.73× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,120.0 | 300.0 | 3.73× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,650.0 | 440.0 | 3.75× faster |
| ix  | 1,024 elements | 1,469.4 | 391.6 | 3.75× faster |
| Output reuse: argmin | 8 × 3, float64 | 640.0 | 170.0 | 3.76× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,300.0 | 610.0 | 3.77× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 900.0 | 3.78× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 870.0 | 230.0 | 3.78× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,600.0 | 2,800.0 | 3.79× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 9,850.0 | 2,600.0 | 3.79× faster |
| argmax | 1,024 elements | 1,194.0 | 315.0 | 3.79× faster |
| where | 3 elements | 481.9 | 127.1 | 3.79× faster |
| full like | 3 elements | 628.5 | 165.5 | 3.80× faster |
| Output reuse: stack | 8 × 3, float64 | 1,600.0 | 420.0 | 3.81× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,525.0 | 1,450.0 | 3.81× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,050.0 | 800.0 | 3.81× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,385.0 | 1,670.0 | 3.82× faster |
| Arguments: take clip | 512 × 3, float64 | 3,710.0 | 970.0 | 3.82× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,675.0 | 1,220.0 | 3.83× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,450.0 | 900.0 | 3.83× faster |
| full | 3 elements | 482.0 | 125.5 | 3.84× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 770.0 | 200.0 | 3.85× faster |
| rad2deg | 1,024 elements | 1,213.9 | 315.2 | 3.85× faster |
| integer operator.true divide | 3 elements, int64 | 543.6 | 140.9 | 3.86× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| degrees | 1,024 elements | 1,221.5 | 315.1 | 3.88× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,280.0 | 330.0 | 3.88× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 900.0 | 3.89× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,790.0 | 460.0 | 3.89× faster |
| interp.unordered | 3 elements | 644.5 | 165.5 | 3.89× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,870.0 | 480.0 | 3.90× faster |
| Arguments: ones like shape | 8 × 3, float64 | 820.0 | 210.0 | 3.90× faster |
| ix  | 3 elements | 1,483.6 | 378.0 | 3.92× faster |
| stack | 3 elements | 1,339.3 | 339.5 | 3.94× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,170.0 | 550.0 | 3.95× faster |
| unique: return index | 512 elements | 13,065.0 | 3,305.0 | 3.95× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,100.0 | 530.0 | 3.96× faster |
| ptp | 1,024 elements | 1,560.5 | 393.0 | 3.97× faster |
| Array protocol: repr | 1,024 int64 elements | 15,845.0 | 3,988.4 | 3.97× faster |
| broadcast shapes | 1,024 elements | 824.0 | 206.5 | 3.99× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 900.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,600.0 | 400.0 | 4.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 800.0 | 200.0 | 4.00× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 800.0 | 200.0 | 4.00× faster |
| broadcast shapes | 3 elements | 826.0 | 206.0 | 4.01× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,125.0 | 280.0 | 4.02× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,610.0 | 400.0 | 4.03× faster |
| searchsorted | 3 elements | 590.0 | 146.5 | 4.03× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,370.0 | 1,330.0 | 4.04× faster |
| around | 1,024 elements | 870.5 | 214.5 | 4.06× faster |
| sin out | 512 elements | 2,720.0 | 670.0 | 4.06× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,410.0 | 1,330.0 | 4.07× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,755.0 | 430.0 | 4.08× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,050.0 | 500.0 | 4.10× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 850.0 | 4.12× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,300.0 | 800.0 | 4.12× faster |
| repeat | 3 elements | 580.0 | 140.5 | 4.13× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,110.0 | 510.0 | 4.14× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 580.0 | 140.0 | 4.14× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,750.0 | 420.0 | 4.17× faster |
| Array method: all | 3 elements | 636.0 | 152.2 | 4.18× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,100.0 | 500.0 | 4.20× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 500.0 | 4.20× faster |
| operator.matmul | 3 elements | 496.5 | 118.0 | 4.21× faster |
| hypot | 1,024 elements | 3,027.8 | 718.5 | 4.21× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 13,700.0 | 3,250.0 | 4.22× faster |
| cumsum | 1,024 elements | 4,270.0 | 1,010.0 | 4.23× faster |
| interp | 3 elements | 661.5 | 156.0 | 4.24× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,400.0 | 800.0 | 4.25× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,700.0 | 400.0 | 4.25× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 850.0 | 200.0 | 4.25× faster |
| Array method: sum | 3 elements | 382.1 | 89.8 | 4.26× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,200.0 | 750.0 | 4.27× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 350.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| isposinf | 1,024 elements | 1,787.0 | 415.5 | 4.30× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,340.0 | 310.0 | 4.32× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,300.0 | 300.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,300.0 | 300.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,300.0 | 300.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,300.0 | 300.0 | 4.33× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,600.0 | 600.0 | 4.33× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,600.0 | 600.0 | 4.33× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,600.0 | 600.0 | 4.33× faster |
| log10 | 1,024 elements | 4,712.0 | 1,081.5 | 4.36× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,050.0 | 700.0 | 4.36× faster |
| Array protocol: contains | 1,024 int64 elements | 1,133.5 | 259.5 | 4.37× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,750.0 | 400.0 | 4.38× faster |
| broadcast to | 3 elements | 1,475.0 | 336.5 | 4.38× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,195.0 | 500.0 | 4.39× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 500.0 | 4.40× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,350.0 | 760.0 | 4.41× faster |
| Array method: mean | 1,024 elements | 1,591.5 | 361.0 | 4.41× faster |
| hstack | 1,024 elements | 1,434.1 | 325.2 | 4.41× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 31,010.0 | 7,020.0 | 4.42× faster |
| broadcast to | 1,024 elements | 1,488.5 | 336.5 | 4.42× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| Output reuse: log10 | 512 × 3, float64 | 6,830.0 | 1,540.0 | 4.44× faster |
| round | 1,024 elements | 819.2 | 184.6 | 4.44× faster |
| expand dims | 3 elements | 1,030.0 | 231.5 | 4.45× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,360.0 | 755.0 | 4.45× faster |
| expand dims | 1,024 elements | 1,035.0 | 232.0 | 4.46× faster |
| 2D vector cross product | pre-existing rows | 312.9 | 70.1 | 4.46× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 400.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 400.0 | 4.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 400.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 600.0 | 4.50× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 13,500.0 | 3,000.0 | 4.50× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,530.0 | 340.0 | 4.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 900.0 | 200.0 | 4.50× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,800.0 | 400.0 | 4.50× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,700.0 | 600.0 | 4.50× faster |
| interp.unordered | 1,024 elements | 47,900.0 | 10,551.0 | 4.54× faster |
| nansum | 1,024 elements, finite/NaN | 4,392.5 | 963.5 | 4.56× faster |
| argmin | 3 elements | 669.0 | 146.5 | 4.57× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 31,420.0 | 6,880.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 350.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 350.0 | 4.57× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,200.0 | 480.0 | 4.58× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,300.0 | 500.0 | 4.60× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 27,735.0 | 5,995.0 | 4.63× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,530.0 | 330.0 | 4.64× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,560.0 | 550.0 | 4.65× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| argmax | 3 elements | 667.5 | 142.5 | 4.68× faster |
| Array method: any | 1,024 elements | 1,228.0 | 262.0 | 4.69× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,580.0 | 550.0 | 4.69× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,875.0 | 610.0 | 4.71× faster |
| std | 1,024 elements | 5,849.0 | 1,240.0 | 4.72× faster |
| ravel multi index | 1,024 elements | 3,671.5 | 777.0 | 4.73× faster |
| fabs | 1,024 elements | 1,543.5 | 325.0 | 4.75× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,880.0 | 2,080.0 | 4.75× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,870.0 | 2,050.0 | 4.81× faster |
| array split | 1,024 elements | 3,823.5 | 792.0 | 4.83× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,485.0 | 5,900.0 | 4.83× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,450.0 | 300.0 | 4.83× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,450.0 | 300.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,450.0 | 300.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,450.0 | 300.0 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,450.0 | 300.0 | 4.83× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,450.0 | 300.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,700.0 | 350.0 | 4.86× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,205.0 | 5,180.0 | 4.87× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,460.0 | 300.0 | 4.87× faster |
| inner | 3 elements | 513.5 | 105.5 | 4.87× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,240.0 | 5,170.0 | 4.88× faster |
| split | 1,024 elements | 4,241.0 | 868.0 | 4.89× faster |
| around | 3 elements | 673.0 | 137.5 | 4.89× faster |
| meshgrid | two 3-element vectors | 6,473.5 | 1,322.0 | 4.90× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,470.0 | 300.0 | 4.90× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,400.0 | 1,100.0 | 4.91× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,400.0 | 1,100.0 | 4.91× faster |
| array split | 3 elements | 3,243.5 | 660.5 | 4.91× faster |
| Output reuse: stack | 512 × 3, float64 | 4,480.0 | 910.0 | 4.92× faster |
| Arguments: take wrap | 512 × 3, float64 | 4,740.0 | 960.0 | 4.94× faster |
| amin | 1,024 elements | 973.2 | 197.0 | 4.94× faster |
| Output reuse: amax | 8 × 3, float64 | 1,260.0 | 255.0 | 4.94× faster |
| split | 3 elements | 3,706.0 | 745.0 | 4.97× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,500.0 | 500.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 600.0 | 5.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,000.0 | 200.0 | 5.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,000.0 | 200.0 | 5.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise or | 3 elements | 500.0 | 100.0 | 5.00× faster |
| in-place bitwise xor | 3 elements | 500.0 | 100.0 | 5.00× faster |
| in-place right shift | 3 elements | 500.0 | 100.0 | 5.00× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,810.0 | 5,150.0 | 5.01× faster |
| zeros like | 1,024 elements | 859.3 | 171.3 | 5.02× faster |
| sum | 1,024 elements | 1,100.5 | 219.3 | 5.02× faster |
| amax | 1,024 elements | 975.2 | 193.9 | 5.03× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,370.0 | 470.0 | 5.04× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,640.0 | 325.0 | 5.05× faster |
| argsort | 3 elements, non-monotonic | 764.5 | 151.5 | 5.05× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 25,940.0 | 5,130.0 | 5.06× faster |
| nonzero | 1,024 elements | 2,955.5 | 583.5 | 5.07× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,555.0 | 5,200.0 | 5.11× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 13,800.0 | 2,700.0 | 5.11× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 26,715.0 | 5,195.0 | 5.14× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 13,900.0 | 2,700.0 | 5.15× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 600.0 | 5.17× faster |
| zeros like: dtype=int | 512 elements | 880.0 | 170.0 | 5.18× faster |
| zeros like: dtype=float | 512 elements | 880.0 | 170.0 | 5.18× faster |
| Output reuse: amin | 8 × 3, float64 | 1,270.0 | 245.0 | 5.18× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 14,000.0 | 2,700.0 | 5.19× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 14,000.0 | 2,700.0 | 5.19× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,850.0 | 5,165.0 | 5.20× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,600.0 | 500.0 | 5.20× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,520.0 | 1,060.0 | 5.21× faster |
| zeros like: dtype=bool | 8 elements | 730.0 | 140.0 | 5.21× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,870.0 | 550.0 | 5.22× faster |
| flatnonzero | 1,024 elements | 3,340.5 | 639.5 | 5.22× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,040.0 | 5,150.0 | 5.25× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,150.0 | 599.9 | 5.25× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,840.0 | 350.0 | 5.26× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 999.9 | 5.30× faster |
| Output reuse: radians | 512 × 3, float64 | 1,650.0 | 310.0 | 5.32× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,850.0 | 2,600.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,400.0 | 2,700.0 | 5.33× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 599.9 | 5.33× faster |
| array | 1,024 elements | 21,016.5 | 3,938.0 | 5.34× faster |
| 3D vector dot product | pre-existing rows | 384.9 | 71.7 | 5.37× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,510.0 | 840.0 | 5.37× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 14,500.0 | 2,700.0 | 5.37× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 14,500.0 | 2,700.0 | 5.37× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,500.0 | 2,700.0 | 5.37× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,400.0 | 1,000.0 | 5.40× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,950.0 | 1,100.0 | 5.41× faster |
| dot | 3 elements | 386.5 | 71.3 | 5.42× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 14,100.0 | 2,600.0 | 5.42× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 14,700.0 | 2,700.0 | 5.44× faster |
| 2D vector dot product | pre-existing rows | 385.1 | 70.4 | 5.47× faster |
| Output reuse: logical or | 8 × 3, float64 | 930.0 | 170.0 | 5.47× faster |
| interp | 1,024 elements | 4,792.0 | 874.0 | 5.48× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,200.0 | 400.0 | 5.50× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,200.0 | 400.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,650.0 | 300.0 | 5.50× faster |
| Output reuse: logical and | 8 × 3, float64 | 940.0 | 170.0 | 5.53× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,400.0 | 2,600.0 | 5.54× faster |
| Array method: mean | 3 elements | 1,347.0 | 241.5 | 5.58× faster |
| argwhere | 1,024 elements | 4,020.4 | 718.2 | 5.60× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,250.0 | 400.0 | 5.62× faster |
| bincount | 1,024 elements | 1,538.5 | 273.0 | 5.64× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 550.0 | 5.64× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,400.0 | 600.0 | 5.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,400.0 | 600.0 | 5.67× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,400.0 | 950.0 | 5.68× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,400.0 | 950.0 | 5.68× faster |
| round | 3 elements | 604.5 | 106.3 | 5.69× faster |
| Output reuse: logical xor | 8 × 3, float64 | 910.0 | 160.0 | 5.69× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,220.0 | 390.0 | 5.69× faster |
| zeros like: dtype=int | 8 elements | 740.0 | 130.0 | 5.69× faster |
| zeros like: dtype=float | 8 elements | 740.0 | 130.0 | 5.69× faster |
| argmin | 1,024 elements | 1,191.0 | 209.0 | 5.70× faster |
| deg2rad | 1,024 elements | 1,214.0 | 212.8 | 5.70× faster |
| radians | 1,024 elements | 1,219.0 | 212.5 | 5.74× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,535.0 | 440.0 | 5.76× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,040.0 | 180.0 | 5.78× faster |
| zeros like: dtype=bool | 512 elements | 810.0 | 140.0 | 5.79× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,300.0 | 570.0 | 5.79× faster |
| ones like | 3 elements | 745.0 | 128.5 | 5.80× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 550.0 | 5.82× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 550.0 | 5.82× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,750.0 | 300.0 | 5.83× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,500.0 | 600.0 | 5.83× faster |
| Output reuse: sum | 8 × 3, float64 | 1,170.0 | 200.0 | 5.85× faster |
| unique: return index | 8 elements | 2,695.0 | 460.0 | 5.86× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,580.0 | 440.0 | 5.86× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,300.0 | 900.0 | 5.89× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,070.0 | 180.0 | 5.94× faster |
| searchsorted | 1,024 elements | 9,605.5 | 1,610.5 | 5.96× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,400.0 | 900.0 | 6.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 300.0 | 6.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 550.0 | 6.00× faster |
| in-place left shift | 3 elements | 600.0 | 100.0 | 6.00× faster |
| Arguments: interp period | 8 elements | 5,815.0 | 965.0 | 6.03× faster |
| unique: return index, return counts, return inverse | 512 elements | 20,920.0 | 3,470.0 | 6.03× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,305.0 | 215.0 | 6.07× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,050.0 | 500.0 | 6.10× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,050.0 | 500.0 | 6.10× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,690.0 | 440.0 | 6.11× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,300.0 | 850.0 | 6.24× faster |
| ones | 3 elements | 545.1 | 87.3 | 6.24× faster |
| Arguments: unique options | 512 elements | 20,685.0 | 3,310.0 | 6.25× faster |
| Output reuse: prod | 8 × 3, float64 | 1,130.0 | 180.0 | 6.28× faster |
| ptp | 3 elements | 1,350.5 | 214.5 | 6.30× faster |
| diagflat | 32 elements | 2,598.0 | 411.0 | 6.32× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,900.0 | 300.0 | 6.33× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,900.0 | 300.0 | 6.33× faster |
| random.randint | 1,024 elements | 8,158.5 | 1,281.0 | 6.37× faster |
| cumsum | 3 elements | 871.0 | 136.5 | 6.38× faster |
| random.uniform | 3 elements | 1,103.5 | 172.5 | 6.40× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 250.0 | 6.40× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,480.0 | 230.0 | 6.43× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,830.0 | 280.0 | 6.54× faster |
| Output reuse: all | 8 × 3, float64 | 1,190.0 | 180.0 | 6.61× faster |
| Output reuse: any | 8 × 3, float64 | 1,190.0 | 180.0 | 6.61× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,000.0 | 300.0 | 6.67× faster |
| mean | 1,024 elements | 1,817.5 | 272.5 | 6.67× faster |
| tile | 1,024 elements | 2,149.0 | 320.0 | 6.72× faster |
| Output reuse: take | 8 × 3, float64 | 1,010.0 | 150.0 | 6.73× faster |
| isneginf | 3 elements | 855.0 | 126.5 | 6.76× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 13,453.0 | 1,985.5 | 6.78× faster |
| hstack | 3 elements | 963.9 | 141.9 | 6.79× faster |
| 3D vector squared length | pre-existing rows | 421.2 | 62.0 | 6.79× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,400.0 | 500.0 | 6.80× faster |
| prod | 3 elements | 905.5 | 133.0 | 6.81× faster |
| squared length | 3 elements | 423.8 | 62.0 | 6.84× faster |
| clip | 3 elements | 1,170.4 | 170.0 | 6.88× faster |
| Arguments: index memoryview | 8 × 3, float64 | 970.0 | 140.0 | 6.93× faster |
| outer | 3 elements | 1,266.0 | 182.5 | 6.94× faster |
| zeros like | 3 elements | 682.0 | 97.6 | 6.99× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,100.0 | 300.0 | 7.00× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 300.0 | 7.00× faster |
| Output reuse: isneginf | 8 × 3, float64 | 845.0 | 120.0 | 7.04× faster |
| 2D vector squared length | pre-existing rows | 425.3 | 60.2 | 7.06× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,590.0 | 365.0 | 7.10× faster |
| interp.periodic | 3 elements | 5,638.5 | 793.0 | 7.11× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,565.0 | 360.0 | 7.12× faster |
| any | 3 elements | 1,166.5 | 163.5 | 7.13× faster |
| diagflat | 3 elements | 2,246.0 | 314.5 | 7.14× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,800.0 | 250.0 | 7.20× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,230.0 | 170.0 | 7.24× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,020.0 | 140.0 | 7.29× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,920.0 | 400.0 | 7.30× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,170.0 | 160.0 | 7.31× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,800.0 | 1,600.0 | 7.38× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,630.0 | 220.0 | 7.41× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,700.0 | 1,710.0 | 7.43× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,900.0 | 1,600.0 | 7.44× faster |
| linspace: dtype=float64 | 8 samples | 2,790.0 | 375.0 | 7.44× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 200.0 | 7.50× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 200.0 | 7.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 200.0 | 7.50× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,395.0 | 1,650.0 | 7.51× faster |
| indices | 2 × 2 | 1,504.0 | 200.0 | 7.52× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,470.0 | 1,650.0 | 7.56× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,300.0 | 700.0 | 7.57× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,350.0 | 700.0 | 7.64× faster |
| linspace: dtype=int64 | 8 samples | 3,230.0 | 420.0 | 7.69× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,500.0 | 450.0 | 7.78× faster |
| amin | 3 elements | 851.4 | 107.9 | 7.89× faster |
| amax | 3 elements | 845.7 | 106.4 | 7.95× faster |
| cumprod | 3 elements | 838.4 | 105.3 | 7.96× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,600.0 | 450.0 | 8.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,600.0 | 200.0 | 8.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 200.0 | 8.00× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,205.0 | 150.0 | 8.03× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,710.0 | 210.0 | 8.14× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,110.0 | 255.0 | 8.27× faster |
| linspace: dtype=bool | 8 samples | 2,990.0 | 360.0 | 8.31× faster |
| Output reuse: take | 512 × 3, float64 | 3,450.0 | 410.0 | 8.41× faster |
| roll | 1,024 elements | 3,899.5 | 457.5 | 8.52× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,710.0 | 200.0 | 8.55× faster |
| linspace: retstep=True | 8 samples | 2,580.0 | 300.0 | 8.60× faster |
| isposinf | 3 elements | 1,097.5 | 127.5 | 8.61× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,300.0 | 150.0 | 8.67× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,600.0 | 300.0 | 8.67× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,600.0 | 300.0 | 8.67× faster |
| sum | 3 elements | 881.2 | 101.2 | 8.71× faster |
| squared distance | 3 elements | 658.4 | 75.3 | 8.74× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,325.0 | 380.0 | 8.75× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,050.0 | 120.0 | 8.75× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,190.0 | 250.0 | 8.76× faster |
| linspace: endpoint=False | 8 samples | 2,375.0 | 270.0 | 8.80× faster |
| 3D vector squared distance | pre-existing rows | 667.9 | 75.1 | 8.89× faster |
| linspace | 1,024 elements | 3,152.6 | 353.2 | 8.93× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 300.0 | 9.00× faster |
| Output reuse: any | 512 × 3, float64 | 4,320.0 | 470.0 | 9.19× faster |
| 2D vector squared distance | pre-existing rows | 660.1 | 71.7 | 9.21× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,700.0 | 400.0 | 9.25× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,500.0 | 700.0 | 9.29× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,550.0 | 700.0 | 9.36× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,870.0 | 840.0 | 9.37× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,600.0 | 700.0 | 9.43× faster |
| distance | 3 elements | 1,073.9 | 112.9 | 9.51× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,190.0 | 230.0 | 9.52× faster |
| 3D vector distance | pre-existing rows | 1,076.0 | 112.6 | 9.56× faster |
| nansum | 3 elements, finite/NaN | 2,243.0 | 234.0 | 9.59× faster |
| 2D vector distance | pre-existing rows | 1,084.1 | 111.9 | 9.69× faster |
| Output reuse: all | 512 × 3, float64 | 4,610.0 | 475.0 | 9.71× faster |
| linalg.norm | 3 elements | 773.7 | 78.4 | 9.87× faster |
| 3D vector length (norm) | pre-existing rows | 776.5 | 78.6 | 9.88× faster |
| all | 3 elements | 1,060.3 | 106.5 | 9.96× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,050.0 | 700.0 | 10.07× faster |
| 2D vector length (norm) | pre-existing rows | 778.1 | 77.0 | 10.11× faster |
| any | 1,024 elements | 1,659.0 | 164.0 | 10.12× faster |
| determinant | 3 × 3 | 1,383.1 | 136.5 | 10.13× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,600.0 | 650.0 | 10.15× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,730.0 | 170.0 | 10.18× faster |
| linalg.det | 3 × 3 | 1,404.0 | 136.6 | 10.28× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 13,370.0 | 1,300.0 | 10.28× faster |
| random.randint | 3 elements | 2,376.5 | 230.0 | 10.33× faster |
| mean | 3 elements | 1,587.0 | 153.5 | 10.34× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,950.0 | 650.0 | 10.69× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,000.0 | 650.0 | 10.77× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,000.0 | 650.0 | 10.77× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,840.0 | 170.0 | 10.82× faster |
| Output reuse: mean | 8 × 3, float64 | 2,210.0 | 200.0 | 11.05× faster |
| tile | 3 elements | 1,656.0 | 142.5 | 11.62× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,230.0 | 610.0 | 11.85× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,550.0 | 130.0 | 11.92× faster |
| unique: return counts | 8 elements | 4,755.0 | 390.0 | 12.19× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,550.0 | 450.0 | 12.33× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,210.0 | 660.0 | 12.44× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 200.0 | 12.50× faster |
| Output reuse: var | 8 × 3, float64 | 5,250.0 | 420.0 | 12.50× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 26,645.0 | 2,130.0 | 12.51× faster |
| mean method: out | 512 × 4 × 3, float64 | 26,555.0 | 2,120.0 | 12.53× faster |
| argwhere | 3 elements | 1,323.3 | 104.0 | 12.72× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,010.0 | 2,090.0 | 12.92× faster |
| mean function: out | 512 × 4 × 3, float64 | 26,955.0 | 2,080.0 | 12.96× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 200.0 | 13.00× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,500.0 | 500.0 | 13.00× faster |
| Output reuse: std | 8 × 3, float64 | 5,530.0 | 425.0 | 13.01× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,550.0 | 500.0 | 13.10× faster |
| normalize | 3 elements | 1,213.6 | 92.0 | 13.19× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,600.0 | 500.0 | 13.20× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,640.0 | 200.0 | 13.20× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,600.1 | 500.0 | 13.20× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,510.0 | 190.0 | 13.21× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,300.0 | 400.0 | 13.25× faster |
| roll | 3 elements | 3,496.0 | 263.0 | 13.29× faster |
| nanmax | 3 elements, finite/NaN | 1,658.5 | 124.5 | 13.32× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,700.0 | 500.0 | 13.40× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,890.0 | 140.0 | 13.50× faster |
| nanmin | 3 elements, finite/NaN | 1,705.0 | 126.0 | 13.53× faster |
| 3D vector normalization | pre-existing rows | 1,241.9 | 91.4 | 13.59× faster |
| 2D vector normalization | pre-existing rows | 1,250.7 | 88.9 | 14.07× faster |
| linspace | 3 elements | 2,462.5 | 174.9 | 14.08× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,050.0 | 500.0 | 14.10× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,100.0 | 500.0 | 14.20× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,800.0 | 400.0 | 14.50× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,615.0 | 1,990.0 | 14.88× faster |
| Arguments: unique options | 8 elements | 8,205.0 | 550.0 | 14.92× faster |
| Array protocol: contains | 3 int64 elements | 890.8 | 59.5 | 14.97× faster |
| random.seed | seed value | 1,422.0 | 94.5 | 15.05× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,050.0 | 400.0 | 15.12× faster |
| Arguments: unique equal nan | 8 elements | 4,590.0 | 300.0 | 15.30× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,150.0 | 400.0 | 15.37× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 24,995.0 | 1,620.0 | 15.43× faster |
| sum method: out | 512 × 4 × 3, float64 | 24,835.0 | 1,600.0 | 15.52× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,270.0 | 1,940.0 | 15.60× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,350.0 | 400.0 | 15.88× faster |
| sum function: out | 512 × 4 × 3, float64 | 25,475.0 | 1,565.0 | 16.28× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 25,670.0 | 1,570.0 | 16.35× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,185.0 | 2,000.0 | 16.59× faster |
| Arguments: var correction | 8 × 3, float64 | 5,280.0 | 310.0 | 17.03× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 33,540.0 | 1,960.0 | 17.11× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,500.0 | 320.0 | 17.19× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,000.0 | 400.0 | 17.50× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,310.0 | 295.0 | 18.00× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,700.0 | 310.0 | 18.39× faster |
| Arguments: std correction | 8 × 3, float64 | 5,610.0 | 300.0 | 18.70× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,615.0 | 290.0 | 19.36× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,900.0 | 300.0 | 19.67× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,000.0 | 300.0 | 20.00× faster |
| Output reuse: ptp | 512 × 3, float64 | 18,075.0 | 830.0 | 21.78× faster |
| std | 3 elements | 5,001.0 | 206.5 | 24.22× faster |
| unique | 3 elements | 4,800.0 | 192.8 | 24.90× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 17,070.0 | 680.0 | 25.10× faster |
| isclose | 3 elements | 8,076.5 | 271.5 | 29.75× faster |
| unique: axis=0, return index | 8 × 2 | 13,930.0 | 400.0 | 34.83× faster |
| allclose | 3 elements | 9,180.5 | 261.0 | 35.17× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 19,410.0 | 550.0 | 35.29× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 186,405.0 | 5,240.0 | 35.57× faster |
| unique: axis=0, return counts | 512 × 2 | 135,840.0 | 3,815.0 | 35.61× faster |
| unique: axis=0, return counts | 8 × 2 | 15,830.0 | 410.0 | 38.61× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 153,535.0 | 3,780.0 | 40.62× faster |
| unique: axis=0, return index | 512 × 2 | 145,740.0 | 3,460.0 | 42.12× faster |
| 3D vector cross product | pre-existing rows | 9,767.0 | 96.6 | 101.11× faster |
| cross | 3 elements | 9,817.5 | 96.6 | 101.63× faster |
| Array protocol: repr | 3 int64 elements | 11,252.5 | 87.1 | 129.19× faster |
| coplanar | 4 points | 12,226.5 | 68.0 | 179.80× faster |
| coplanar | 1,024 points | 748,345.0 | 989.0 | 756.67× faster |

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

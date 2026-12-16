# nvarray full benchmark (arm64, windows)

**2026-12-16 04:20 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1991/1997**
Median nvarray vs NumPy: **2.69× faster** · Average nvarray vs NumPy: **4.16× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| asarray **NumPy wins** | 3 elements | 77.0 | 82.0 | 1.06× slower |
| asarray **NumPy wins** | 1,024 elements | 77.0 | 81.5 | 1.06× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 76.5 | 80.0 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 76.5 | 79.5 | 1.04× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 51.2 | 51.7 | 1.01× slower |
| Arguments: asarray copy | 8 × 3, float64 | 100.0 | 100.0 | same speed |
| Array protocol: len | 3 int64 elements | 52.0 | 51.5 | 1.01× faster |
| Array method: tolist | 3 elements | 99.9 | 98.2 | 1.02× faster |
| Array method: tobytes | 1,024 elements | 197.7 | 193.8 | 1.02× faster |
| Array method: reshape | 1,024 elements | 137.2 | 132.4 | 1.04× faster |
| Array method: tobytes | 3 elements | 81.2 | 76.7 | 1.06× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 55,638.0 | 51,744.0 | 1.08× faster |
| Arguments: array copy | 8 × 3, float64 | 110.0 | 100.0 | 1.10× faster |
| Arguments: array copy | 512 × 3, float64 | 110.0 | 100.0 | 1.10× faster |
| Arguments: asarray copy | 512 × 3, float64 | 100.0 | 90.0 | 1.11× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 111.5 | 99.5 | 1.12× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 50,602.0 | 45,033.0 | 1.12× faster |
| Array method: tolist.rows | 3 × 3 float64 | 155.5 | 136.0 | 1.14× faster |
| Array protocol: reversed | 3 int64 elements | 213.3 | 185.7 | 1.15× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,433.1 | 1,229.8 | 1.17× faster |
| Array method: tolist | 1,024 elements | 11,508.0 | 9,837.7 | 1.17× faster |
| Array method: reshape | 3 elements | 137.1 | 115.4 | 1.19× faster |
| Array method: transpose | 1,024 elements | 178.0 | 149.0 | 1.19× faster |
| Array method: transpose | 3 elements | 180.5 | 150.5 | 1.20× faster |
| Output reuse: isfinite | 512 × 3, float64 | 420.0 | 350.0 | 1.20× faster |
| Arguments: astype copy | 8 × 3, float64 | 110.0 | 90.0 | 1.22× faster |
| Arguments: astype copy | 512 × 3, float64 | 110.0 | 90.0 | 1.22× faster |
| Array method: ravel | 3 elements | 98.0 | 78.7 | 1.25× faster |
| Output reuse: isnan | 512 × 3, float64 | 430.0 | 345.0 | 1.25× faster |
| Array method: ravel | 1,024 elements | 98.0 | 78.5 | 1.25× faster |
| power | 3 elements | 269.3 | 213.3 | 1.26× faster |
| Output reuse: isinf | 512 × 3, float64 | 430.0 | 340.0 | 1.26× faster |
| pow | 3 elements | 269.4 | 212.6 | 1.27× faster |
| add | 3 elements | 249.3 | 196.3 | 1.27× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 51,502.5 | 39,982.5 | 1.29× faster |
| operator.divmod | 1,024 elements | 1,905.6 | 1,471.4 | 1.30× faster |
| true divide | 1,024 elements | 478.4 | 368.4 | 1.30× faster |
| integer divmod | 1,024 elements, int64 | 1,894.2 | 1,456.2 | 1.30× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 47,259.5 | 36,151.0 | 1.31× faster |
| multiply | 3 elements | 249.1 | 189.4 | 1.32× faster |
| subtract | 3 elements | 249.6 | 189.6 | 1.32× faster |
| Output reuse: sqrt | 512 × 3, float64 | 770.0 | 580.0 | 1.33× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,629.4 | 1,227.0 | 1.33× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,343.3 | 1,009.2 | 1.33× faster |
| float64 | scalar 1,024 | 104.5 | 78.5 | 1.33× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,600.0 | 1,200.0 | 1.33× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,600.0 | 1,200.0 | 1.33× faster |
| float64 | scalar 3 | 105.0 | 78.5 | 1.34× faster |
| nvarray | 3 elements | 119.4 | 88.8 | 1.34× faster |
| Output reuse: degrees | 8 × 3, float64 | 270.0 | 200.0 | 1.35× faster |
| remainder | 3 elements | 270.2 | 199.4 | 1.36× faster |
| mod | 3 elements | 269.7 | 199.0 | 1.36× faster |
| zeros | 1,024 elements | 229.6 | 169.1 | 1.36× faster |
| frombuffer.writable | 3 elements | 164.0 | 120.0 | 1.37× faster |
| zeros | 3 elements | 119.3 | 87.0 | 1.37× faster |
| isnan | 1,024 elements | 427.0 | 310.5 | 1.38× faster |
| integer floor divide | 1,024 elements, int64 | 1,392.0 | 1,012.1 | 1.38× faster |
| isinf | 1,024 elements | 425.0 | 309.0 | 1.38× faster |
| frombuffer.writable | 1,024 elements | 166.0 | 120.0 | 1.38× faster |
| frombuffer | 3 elements | 164.0 | 117.5 | 1.40× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,800.0 | 4,150.0 | 1.40× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,820.0 | 4,160.0 | 1.40× faster |
| iterable | 3 elements | 111.0 | 78.5 | 1.41× faster |
| frombuffer | 1,024 elements | 166.5 | 117.5 | 1.42× faster |
| Arguments: bincount weights | 512 elements | 1,070.0 | 755.0 | 1.42× faster |
| operator.floordiv | 1,024 elements | 1,412.9 | 993.5 | 1.42× faster |
| empty | 3 elements | 120.4 | 84.4 | 1.43× faster |
| nvarray | 1,024 elements | 229.4 | 160.8 | 1.43× faster |
| integer not equal | 1,024 elements, int64 | 454.7 | 317.9 | 1.43× faster |
| divide | 1,024 elements | 529.2 | 369.7 | 1.43× faster |
| minimum | 1,024 elements | 486.8 | 338.4 | 1.44× faster |
| iterable | 1,024 elements | 111.5 | 77.5 | 1.44× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,500.0 | 1.44× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,500.0 | 1.44× faster |
| Arguments: empty like shape | 8 × 3, float64 | 260.0 | 180.0 | 1.44× faster |
| divide | 3 elements | 274.3 | 189.4 | 1.45× faster |
| maximum | 1,024 elements | 491.0 | 338.9 | 1.45× faster |
| Output reuse: divmod | 8 × 3, float64 | 900.0 | 620.0 | 1.45× faster |
| Output reuse: trunc | 512 × 3, float64 | 440.0 | 300.0 | 1.47× faster |
| fmax | 1,024 elements | 533.5 | 361.5 | 1.48× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,198.3 | 1,488.5 | 1.48× faster |
| true divide | 3 elements | 243.7 | 165.0 | 1.48× faster |
| fmin | 1,024 elements | 526.5 | 356.0 | 1.48× faster |
| fmin.different | 1,024 elements | 493.0 | 331.0 | 1.49× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,000.0 | 670.0 | 1.49× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 800.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 300.0 | 200.0 | 1.50× faster |
| in-place power | 3 elements | 300.0 | 200.0 | 1.50× faster |
| 3D vector subtraction | pre-existing rows | 261.2 | 173.7 | 1.50× faster |
| 3D vector addition | pre-existing rows | 262.5 | 174.5 | 1.50× faster |
| trunc | 3 elements | 259.0 | 172.0 | 1.51× faster |
| floor divide | 3 elements | 270.6 | 179.1 | 1.51× faster |
| sqrt | 1,024 elements | 611.2 | 404.0 | 1.51× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 440.0 | 290.0 | 1.52× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 440.0 | 290.0 | 1.52× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 440.0 | 290.0 | 1.52× faster |
| integer equal | 1,024 elements, int64 | 427.2 | 281.2 | 1.52× faster |
| 2D vector addition | pre-existing rows | 261.9 | 172.3 | 1.52× faster |
| 2D vector subtraction | pre-existing rows | 261.4 | 171.9 | 1.52× faster |
| integer less equal | 1,024 elements, int64 | 428.8 | 281.7 | 1.52× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,180.0 | 1,430.0 | 1.52× faster |
| 3D vector component-wise multiplication | pre-existing rows | 261.2 | 171.1 | 1.53× faster |
| integer less | 1,024 elements, int64 | 427.9 | 280.1 | 1.53× faster |
| array | 3 elements | 219.8 | 143.8 | 1.53× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 1,500.0 | 1.53× faster |
| integer greater | 1,024 elements, int64 | 434.0 | 282.7 | 1.54× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,600.0 | 8,200.0 | 1.54× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,600.0 | 8,200.0 | 1.54× faster |
| interp.periodic | 1,024 elements | 25,337.0 | 16,483.5 | 1.54× faster |
| 2D vector component-wise multiplication | pre-existing rows | 260.0 | 169.0 | 1.54× faster |
| empty | 1,024 elements | 141.5 | 91.8 | 1.54× faster |
| square | 3 elements | 248.5 | 161.0 | 1.54× faster |
| integer greater equal | 1,024 elements, int64 | 435.1 | 281.3 | 1.55× faster |
| negative | 1,024 elements | 409.2 | 263.5 | 1.55× faster |
| integer operator.not equal | 1,024 elements, int64 | 478.3 | 307.1 | 1.56× faster |
| fabs | 3 elements | 251.5 | 161.0 | 1.56× faster |
| Output reuse: square | 8 × 3, float64 | 250.0 | 160.0 | 1.56× faster |
| absolute | 1,024 elements | 413.1 | 264.3 | 1.56× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,760.0 | 2,400.0 | 1.57× faster |
| abs | 1,024 elements | 414.6 | 264.6 | 1.57× faster |
| integer add | 3 elements, int64 | 246.4 | 157.1 | 1.57× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,720.0 | 10,010.0 | 1.57× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,100.0 | 700.0 | 1.57× faster |
| Output reuse: square | 512 × 3, float64 | 440.0 | 280.0 | 1.57× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 660.0 | 420.0 | 1.57× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 660.0 | 420.0 | 1.57× faster |
| ndim | 3 elements | 152.5 | 97.0 | 1.57× faster |
| ndim | 1,024 elements | 152.5 | 97.0 | 1.57× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 1,450.0 | 1.59× faster |
| where(condition): 1d | 8 elements | 270.0 | 170.0 | 1.59× faster |
| Output reuse: rint | 512 × 3, float64 | 445.0 | 280.0 | 1.59× faster |
| power | 1,024 elements | 6,868.8 | 4,311.8 | 1.59× faster |
| around.decimals | 1,024 elements | 2,096.0 | 1,315.0 | 1.59× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 670.0 | 420.0 | 1.60× faster |
| round.decimals | 1,024 elements | 2,121.5 | 1,329.5 | 1.60× faster |
| var | 3 elements | 4,546.0 | 2,845.0 | 1.60× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 400.0 | 250.0 | 1.60× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| pow | 1,024 elements | 6,905.1 | 4,312.8 | 1.60× faster |
| sqrt out | 512 elements | 450.0 | 280.0 | 1.61× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,740.0 | 9,790.0 | 1.61× faster |
| Arguments: transpose axes | 8 × 3, float64 | 370.0 | 230.0 | 1.61× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,857.0 | 2,391.1 | 1.61× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| var | 1,024 elements | 5,511.5 | 3,405.5 | 1.62× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,865.0 | 9,800.0 | 1.62× faster |
| Output reuse: signbit | 512 × 3, float64 | 390.0 | 240.0 | 1.62× faster |
| left shift | 3 elements | 247.3 | 151.8 | 1.63× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,350.0 | 1.63× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 1,900.0 | 1.63× faster |
| Arguments: transpose axes | 512 × 3, float64 | 360.0 | 220.0 | 1.64× faster |
| trunc | 1,024 elements | 438.0 | 267.5 | 1.64× faster |
| Arguments: empty like shape | 512 × 3, float64 | 295.0 | 180.0 | 1.64× faster |
| Output reuse: exp | 8 × 3, float64 | 295.0 | 180.0 | 1.64× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,800.0 | 7,800.0 | 1.64× faster |
| Output reuse: round | 512 × 3, float64 | 870.0 | 530.0 | 1.64× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,500.0 | 7,600.0 | 1.64× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,500.0 | 7,600.0 | 1.64× faster |
| sin out | 8 elements | 280.0 | 170.0 | 1.65× faster |
| Output reuse: clip | 512 × 3, float64 | 2,240.0 | 1,360.0 | 1.65× faster |
| right shift | 3 elements | 247.4 | 150.2 | 1.65× faster |
| empty like | 3 elements | 207.0 | 125.5 | 1.65× faster |
| fmax | 3 elements | 286.5 | 173.5 | 1.65× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,150.0 | 1,300.0 | 1.65× faster |
| integer floor divide | 3 elements, int64 | 247.2 | 149.4 | 1.65× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,950.0 | 7,800.0 | 1.66× faster |
| Array method: copy | 3 elements | 163.1 | 97.9 | 1.67× faster |
| integer subtract | 3 elements, int64 | 246.3 | 147.8 | 1.67× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,750.0 | 1,650.0 | 1.67× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| Output reuse: trunc | 8 × 3, float64 | 250.0 | 150.0 | 1.67× faster |
| deg2rad | 3 elements | 228.5 | 137.0 | 1.67× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,250.0 | 1.68× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,330.0 | 790.0 | 1.68× faster |
| atleast 1d | 1,024 elements | 226.5 | 134.5 | 1.68× faster |
| Arguments: fromiter count | 8 Python integers | 480.0 | 285.0 | 1.68× faster |
| Arguments: searchsorted right | 512 elements | 640.0 | 380.0 | 1.68× faster |
| integer operator.less equal | 1,024 elements, int64 | 452.9 | 268.7 | 1.69× faster |
| Output reuse: radians | 8 × 3, float64 | 270.0 | 160.0 | 1.69× faster |
| integer multiply | 3 elements, int64 | 248.0 | 146.9 | 1.69× faster |
| integer operator.less | 1,024 elements, int64 | 452.0 | 267.3 | 1.69× faster |
| integer maximum | 1,024 elements, int64 | 503.1 | 297.5 | 1.69× faster |
| fmin | 3 elements | 287.5 | 170.0 | 1.69× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,300.0 | 1.69× faster |
| Array method: flatten | 3 elements | 164.7 | 97.2 | 1.69× faster |
| flip | 3 elements | 340.0 | 200.5 | 1.70× faster |
| flip | 1,024 elements | 338.5 | 199.5 | 1.70× faster |
| integer operator.greater | 1,024 elements, int64 | 451.4 | 265.9 | 1.70× faster |
| Output reuse: maximum | 512 × 3, float64 | 900.0 | 530.0 | 1.70× faster |
| Output reuse: minimum | 512 × 3, float64 | 900.0 | 530.0 | 1.70× faster |
| atleast 1d | 3 elements | 226.0 | 133.0 | 1.70× faster |
| ones | 1,024 elements | 711.3 | 418.4 | 1.70× faster |
| integer operator.equal | 1,024 elements, int64 | 450.2 | 264.7 | 1.70× faster |
| integer operator.greater equal | 1,024 elements, int64 | 450.5 | 264.7 | 1.70× faster |
| rad2deg | 3 elements | 226.8 | 133.0 | 1.71× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,900.0 | 1,700.0 | 1.71× faster |
| fromiter | 3 elements | 391.0 | 229.0 | 1.71× faster |
| degrees | 3 elements | 227.1 | 132.8 | 1.71× faster |
| logical not | 1,024 elements | 695.4 | 405.4 | 1.72× faster |
| rint | 3 elements | 246.5 | 143.5 | 1.72× faster |
| Output reuse: divide | 512 × 3, float64 | 670.0 | 390.0 | 1.72× faster |
| where(condition): 2d | 8 × 2 | 430.0 | 250.0 | 1.72× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,290.0 | 750.0 | 1.72× faster |
| integer minimum | 1,024 elements, int64 | 512.1 | 297.4 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 1,800.0 | 1.72× faster |
| integer subtract | 1,024 elements, int64 | 462.0 | 266.9 | 1.73× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,500.0 | 1.73× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,000.0 | 7,500.0 | 1.73× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 330.0 | 190.0 | 1.74× faster |
| Output reuse: arctan | 8 × 3, float64 | 330.0 | 190.0 | 1.74× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 12,550.0 | 7,200.0 | 1.74× faster |
| arcsinh | 3 elements | 270.0 | 154.5 | 1.75× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 699.9 | 400.0 | 1.75× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 699.9 | 400.0 | 1.75× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,300.0 | 7,600.0 | 1.75× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 700.0 | 400.0 | 1.75× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 700.0 | 400.0 | 1.75× faster |
| Output reuse: sinh | 8 × 3, float64 | 350.0 | 200.0 | 1.75× faster |
| add | 1,024 elements | 479.4 | 273.6 | 1.75× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,580.0 | 8,880.0 | 1.75× faster |
| integer pow | 3 elements, int64 | 246.3 | 140.3 | 1.76× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,350.0 | 7,600.0 | 1.76× faster |
| integer power | 3 elements, int64 | 246.9 | 140.5 | 1.76× faster |
| integer mod | 3 elements, int64 | 246.6 | 140.3 | 1.76× faster |
| bitwise or | 3 elements | 250.9 | 142.7 | 1.76× faster |
| Output reuse: amax | 512 × 3, float64 | 9,275.0 | 5,270.0 | 1.76× faster |
| Output reuse: floor | 512 × 3, float64 | 440.0 | 250.0 | 1.76× faster |
| expm1 | 3 elements | 258.0 | 146.5 | 1.76× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,550.0 | 880.0 | 1.76× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,600.0 | 5,450.0 | 1.76× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,000.0 | 1,700.0 | 1.76× faster |
| integer remainder | 3 elements, int64 | 247.1 | 140.0 | 1.76× faster |
| copysign | 1,024 elements | 702.0 | 397.0 | 1.77× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,150.0 | 650.0 | 1.77× faster |
| Output reuse: log | 8 × 3, float64 | 310.0 | 175.0 | 1.77× faster |
| size | 3 elements | 180.0 | 101.5 | 1.77× faster |
| size | 1,024 elements | 180.0 | 101.5 | 1.77× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,400.0 | 5,300.0 | 1.77× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 745.0 | 420.0 | 1.77× faster |
| sinh | 3 elements | 266.5 | 150.0 | 1.78× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 1,800.0 | 1.78× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 320.0 | 180.0 | 1.78× faster |
| bitwise or | 1,024 elements | 482.4 | 271.0 | 1.78× faster |
| radians | 3 elements | 229.2 | 128.7 | 1.78× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 570.0 | 320.0 | 1.78× faster |
| arctan | 3 elements | 261.0 | 146.5 | 1.78× faster |
| logical xor | 3 elements | 249.2 | 139.8 | 1.78× faster |
| Array protocol: unpickle | 3 int64 elements | 1,961.4 | 1,099.8 | 1.78× faster |
| bitwise and | 3 elements | 250.8 | 140.5 | 1.79× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,400.0 | 1.79× faster |
| integer less | 3 elements, int64 | 246.9 | 138.2 | 1.79× faster |
| Output reuse: tan | 512 × 3, float64 | 4,570.0 | 2,550.0 | 1.79× faster |
| fmin.different | 3 elements | 259.0 | 144.5 | 1.79× faster |
| integer not equal | 3 elements, int64 | 246.4 | 137.2 | 1.80× faster |
| bitwise and | 1,024 elements | 478.8 | 266.5 | 1.80× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 500.0 | 1.80× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| Arguments: bincount weights | 8 elements | 360.0 | 200.0 | 1.80× faster |
| Output reuse: ceil | 512 × 3, float64 | 450.0 | 250.0 | 1.80× faster |
| integer less equal | 3 elements, int64 | 248.0 | 137.6 | 1.80× faster |
| integer greater equal | 3 elements, int64 | 249.4 | 138.3 | 1.80× faster |
| bitwise xor | 1,024 elements | 517.3 | 286.8 | 1.80× faster |
| isfinite | 1,024 elements | 423.0 | 234.5 | 1.80× faster |
| integer equal | 3 elements, int64 | 247.2 | 137.0 | 1.80× faster |
| logical or | 3 elements | 253.9 | 140.7 | 1.80× faster |
| subtract | 1,024 elements | 479.3 | 265.5 | 1.81× faster |
| square | 1,024 elements | 445.5 | 246.5 | 1.81× faster |
| arcsin | 3 elements | 265.0 | 146.5 | 1.81× faster |
| floor divide | 1,024 elements | 7,524.3 | 4,152.7 | 1.81× faster |
| 3D vector component-wise division | pre-existing rows | 257.5 | 142.0 | 1.81× faster |
| multiply | 1,024 elements | 481.0 | 265.1 | 1.81× faster |
| diagonal | 1 × 3 | 459.5 | 253.0 | 1.82× faster |
| signbit | 1,024 elements | 396.0 | 218.0 | 1.82× faster |
| Array method: prod | 1,024 elements | 1,692.0 | 928.5 | 1.82× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| Output reuse: log2 | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| integer greater | 3 elements, int64 | 250.8 | 137.5 | 1.82× faster |
| log1p | 3 elements | 269.0 | 147.0 | 1.83× faster |
| bincount | 3 elements | 269.0 | 147.0 | 1.83× faster |
| full | 1,024 elements | 668.0 | 365.0 | 1.83× faster |
| Array method: astype | 3 elements | 202.3 | 110.5 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,100.0 | 600.0 | 1.83× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| Output reuse: expm1 | 8 × 3, float64 | 330.0 | 180.0 | 1.83× faster |
| 2D vector component-wise division | pre-existing rows | 256.7 | 139.5 | 1.84× faster |
| exp | 3 elements | 255.0 | 138.5 | 1.84× faster |
| Output reuse: arcsin | 8 × 3, float64 | 350.0 | 190.0 | 1.84× faster |
| log10 | 3 elements | 265.5 | 144.0 | 1.84× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,400.0 | 1,300.0 | 1.85× faster |
| signbit | 3 elements | 252.0 | 136.5 | 1.85× faster |
| not equal | 1,024 elements | 585.9 | 316.6 | 1.85× faster |
| arctan2 | 3 elements | 268.9 | 145.3 | 1.85× faster |
| Array method: copy | 1,024 elements | 336.0 | 181.4 | 1.85× faster |
| Output reuse: less equal | 512 × 3, float64 | 760.0 | 410.0 | 1.85× faster |
| not equal | 3 elements | 256.1 | 138.1 | 1.85× faster |
| operator.divmod | 3 elements | 563.0 | 303.4 | 1.86× faster |
| less | 3 elements | 256.7 | 138.3 | 1.86× faster |
| less equal | 3 elements | 258.2 | 139.1 | 1.86× faster |
| isscalar | 1,024 elements | 433.5 | 233.5 | 1.86× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,700.0 | 5,200.0 | 1.87× faster |
| log2 | 3 elements | 259.5 | 139.0 | 1.87× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,800.0 | 6,850.0 | 1.87× faster |
| Output reuse: amin | 512 × 3, float64 | 9,290.0 | 4,965.0 | 1.87× faster |
| unique: return counts | 512 elements | 7,270.0 | 3,885.0 | 1.87× faster |
| greater | 3 elements | 259.2 | 138.4 | 1.87× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,300.0 | 7,100.0 | 1.87× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 1,200.0 | 1.88× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 900.0 | 480.0 | 1.88× faster |
| Output reuse: abs | 512 × 3, float64 | 450.0 | 240.0 | 1.88× faster |
| Output reuse: negative | 512 × 3, float64 | 450.0 | 240.0 | 1.88× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,520.0 | 810.0 | 1.88× faster |
| Output reuse: equal | 512 × 3, float64 | 770.0 | 410.0 | 1.88× faster |
| Output reuse: not equal | 512 × 3, float64 | 770.0 | 410.0 | 1.88× faster |
| Output reuse: greater | 512 × 3, float64 | 770.0 | 410.0 | 1.88× faster |
| Output reuse: greater equal | 512 × 3, float64 | 770.0 | 410.0 | 1.88× faster |
| nanmax | 1,024 elements, finite/NaN | 1,744.5 | 928.0 | 1.88× faster |
| greater equal | 3 elements | 260.2 | 138.3 | 1.88× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,800.0 | 6,800.0 | 1.88× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 320.0 | 170.0 | 1.88× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,200.0 | 7,000.0 | 1.89× faster |
| diagonal | 32 × 32 | 479.5 | 254.0 | 1.89× faster |
| bitwise xor | 3 elements | 270.8 | 143.4 | 1.89× faster |
| in-place floor divide | 1,024 elements | 1,700.0 | 900.0 | 1.89× faster |
| isfinite | 3 elements | 255.0 | 135.0 | 1.89× faster |
| equal | 3 elements | 259.2 | 137.2 | 1.89× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,650.0 | 1,400.0 | 1.89× faster |
| Output reuse: log1p | 8 × 3, float64 | 360.0 | 190.0 | 1.89× faster |
| integer operator.subtract | 1,024 elements, int64 | 480.5 | 253.5 | 1.90× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,300.0 | 4,900.0 | 1.90× faster |
| integer operator.add | 3 elements, int64 | 259.1 | 136.4 | 1.90× faster |
| Output reuse: less | 512 × 3, float64 | 780.0 | 410.0 | 1.90× faster |
| Output reuse: floor divide | 8 × 3, float64 | 610.0 | 320.0 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| Arguments: sort descending | 512 × 3, float64 | 8,400.0 | 4,390.0 | 1.91× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,950.0 | 5,200.0 | 1.91× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| isscalar | 3 elements | 444.0 | 231.5 | 1.92× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,250.0 | 1.92× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,800.0 | 5,100.0 | 1.92× faster |
| Output reuse: power | 512 × 3, float64 | 10,120.0 | 5,265.0 | 1.92× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,000.0 | 5,200.0 | 1.92× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| operator.left shift | 3 elements | 258.7 | 134.5 | 1.92× faster |
| Array method: flatten | 1,024 elements | 350.2 | 182.0 | 1.92× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,350.0 | 1.93× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,350.0 | 1.93× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,400.0 | 5,400.0 | 1.93× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,400.0 | 2,800.0 | 1.93× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| Output reuse: concatenate | 8 × 3, float64 | 560.0 | 290.0 | 1.93× faster |
| divmod | 1,024 elements | 7,909.1 | 4,083.0 | 1.94× faster |
| logical and | 3 elements | 253.9 | 130.8 | 1.94× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 480.0 | 246.6 | 1.95× faster |
| log | 3 elements | 263.0 | 135.0 | 1.95× faster |
| nanmin | 1,024 elements, finite/NaN | 1,807.0 | 927.5 | 1.95× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 480.2 | 246.2 | 1.95× faster |
| integer operator.subtract | 3 elements, int64 | 259.1 | 132.8 | 1.95× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 8,300.0 | 4,250.0 | 1.95× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,150.0 | 1,100.0 | 1.95× faster |
| copysign | 3 elements | 267.0 | 136.5 | 1.96× faster |
| operator.right shift | 3 elements | 259.9 | 132.8 | 1.96× faster |
| right shift | 1,024 elements | 516.3 | 263.8 | 1.96× faster |
| hypot | 3 elements | 252.5 | 129.0 | 1.96× faster |
| logical and | 1,024 elements | 1,002.8 | 512.2 | 1.96× faster |
| operator.xor | 1,024 elements | 481.1 | 245.7 | 1.96× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,400.0 | 4,800.0 | 1.96× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,350.0 | 1,200.0 | 1.96× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,350.0 | 1,200.0 | 1.96× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,700.0 | 5,450.0 | 1.96× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,500.0 | 2,800.0 | 1.96× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,500.0 | 2,800.0 | 1.96× faster |
| isnan | 3 elements | 261.5 | 133.0 | 1.97× faster |
| Output reuse: copysign | 512 × 3, float64 | 955.0 | 485.0 | 1.97× faster |
| isinf | 3 elements | 261.0 | 132.5 | 1.97× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,550.0 | 1,800.0 | 1.97× faster |
| integer multiply | 1,024 elements, int64 | 757.6 | 383.9 | 1.97× faster |
| operator.floordiv | 3 elements | 262.6 | 132.6 | 1.98× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,450.0 | 2,750.0 | 1.98× faster |
| rint | 1,024 elements | 435.5 | 219.5 | 1.98× faster |
| integer operator.multiply | 3 elements, int64 | 262.2 | 131.7 | 1.99× faster |
| full like | 1,024 elements | 810.0 | 406.5 | 1.99× faster |
| concatenate | 3 elements | 409.5 | 205.5 | 1.99× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,200.0 | 600.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 600.0 | 300.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,250.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 300.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 300.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 8,400.0 | 4,200.0 | 2.00× faster |
| sqrt out | 8 elements | 240.0 | 120.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 300.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 500.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 400.0 | 200.0 | 2.00× faster |
| Output reuse: negative | 8 × 3, float64 | 250.0 | 125.0 | 2.00× faster |
| Output reuse: rint | 8 × 3, float64 | 240.0 | 120.0 | 2.00× faster |
| Output reuse: logical not | 8 × 3, float64 | 250.0 | 125.0 | 2.00× faster |
| Output reuse: invert | 512 × 3, int64 | 460.0 | 230.0 | 2.00× faster |
| integer divmod | 3 elements, int64 | 573.9 | 286.8 | 2.00× faster |
| squeeze | 1 × 16 × 64 | 240.5 | 119.5 | 2.01× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,800.0 | 890.0 | 2.02× faster |
| atleast 2d | 1,024 elements | 389.5 | 192.5 | 2.02× faster |
| Output reuse: fmin | 512 × 3, float64 | 810.0 | 400.0 | 2.02× faster |
| left shift | 1,024 elements | 495.6 | 244.7 | 2.03× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,510.0 | 1,730.0 | 2.03× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 6,700.0 | 3,300.0 | 2.03× faster |
| Array method: max | 1,024 elements | 499.6 | 245.9 | 2.03× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,240.0 | 610.0 | 2.03× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,100.0 | 3,000.0 | 2.03× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 550.0 | 270.0 | 2.04× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 239.7 | 117.6 | 2.04× faster |
| around.decimals | 3 elements | 1,444.5 | 707.5 | 2.04× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 800.0 | 390.0 | 2.05× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 390.0 | 190.0 | 2.05× faster |
| Array protocol: pickle | 3 int64 elements | 3,186.2 | 1,548.5 | 2.06× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,700.0 | 2.06× faster |
| integer operator.bitwise and | 3 elements, int64 | 260.9 | 126.6 | 2.06× faster |
| integer operator.bitwise or | 3 elements, int64 | 261.6 | 126.8 | 2.06× faster |
| linspace: dtype=float64 | 512 samples | 3,260.0 | 1,580.0 | 2.06× faster |
| Array method: min | 1,024 elements | 492.9 | 238.6 | 2.07× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 1,500.0 | 2.07× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,350.0 | 1,620.0 | 2.07× faster |
| operator.xor | 3 elements | 261.9 | 126.6 | 2.07× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 11,600.0 | 5,600.0 | 2.07× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 810.0 | 390.0 | 2.08× faster |
| Output reuse: fmax | 512 × 3, float64 | 810.0 | 390.0 | 2.08× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,170.0 | 3,930.0 | 2.08× faster |
| logical not | 3 elements | 235.6 | 113.2 | 2.08× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| Output reuse: abs | 8 × 3, float64 | 250.0 | 120.0 | 2.08× faster |
| Output reuse: sqrt | 8 × 3, float64 | 250.0 | 120.0 | 2.08× faster |
| Output reuse: floor | 8 × 3, float64 | 250.0 | 120.0 | 2.08× faster |
| Output reuse: arccos | 512 × 3, float64 | 5,480.0 | 2,630.0 | 2.08× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 980.0 | 470.0 | 2.09× faster |
| less | 1,024 elements | 582.2 | 279.1 | 2.09× faster |
| round.decimals | 3 elements | 1,493.0 | 715.5 | 2.09× faster |
| less equal | 1,024 elements | 583.1 | 279.1 | 2.09× faster |
| repeat | 1,024 elements | 1,718.5 | 822.5 | 2.09× faster |
| Output reuse: divmod | 512 × 3, float64 | 12,790.0 | 6,120.0 | 2.09× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| Arguments: astype dtype | 8 × 3, float64 | 230.0 | 110.0 | 2.09× faster |
| integer operator.power | 3 elements, int64 | 260.0 | 124.3 | 2.09× faster |
| greater equal | 1,024 elements | 588.4 | 281.3 | 2.09× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11,300.0 | 5,400.0 | 2.09× faster |
| cos | 3 elements | 232.5 | 111.1 | 2.09× faster |
| greater | 1,024 elements | 586.8 | 280.1 | 2.09× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,200.0 | 1,050.0 | 2.10× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,970.0 | 940.0 | 2.10× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,100.0 | 1,000.0 | 2.10× faster |
| integer operator.multiply | 1,024 elements, int64 | 772.7 | 367.9 | 2.10× faster |
| integer operator.remainder | 3 elements, int64 | 261.7 | 124.6 | 2.10× faster |
| equal | 1,024 elements | 589.9 | 280.7 | 2.10× faster |
| arccos | 3 elements | 238.0 | 113.1 | 2.10× faster |
| Output reuse: sign | 512 × 3, float64 | 990.0 | 470.0 | 2.11× faster |
| Output reuse: vecdot | 8 × 3, float64 | 590.0 | 280.0 | 2.11× faster |
| operator.right shift | 1,024 elements | 534.6 | 253.7 | 2.11× faster |
| copy | 3 elements | 323.5 | 153.5 | 2.11× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,900.0 | 899.9 | 2.11× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| Output reuse: log10 | 8 × 3, float64 | 360.0 | 170.0 | 2.12× faster |
| atleast 2d | 3 elements | 404.0 | 190.5 | 2.12× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 800.0 | 2.12× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 800.0 | 2.12× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 850.0 | 400.0 | 2.12× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 850.0 | 400.0 | 2.12× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 850.0 | 400.0 | 2.12× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 850.0 | 400.0 | 2.12× faster |
| copy | 1,024 elements | 512.5 | 240.5 | 2.13× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 6,500.0 | 3,050.0 | 2.13× faster |
| result type | 1,024 elements | 143.7 | 67.4 | 2.13× faster |
| ones like | 1,024 elements | 949.0 | 445.0 | 2.13× faster |
| shape | 3 elements | 167.5 | 78.5 | 2.13× faster |
| Output reuse: floor divide | 512 × 3, float64 | 12,510.0 | 5,860.0 | 2.13× faster |
| result type | 3 elements | 144.0 | 67.4 | 2.14× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 350.0 | 2.14× faster |
| Output reuse: cos | 8 × 3, float64 | 300.0 | 140.0 | 2.14× faster |
| shape | 1,024 elements | 167.5 | 78.0 | 2.15× faster |
| integer add | 1,024 elements, int64 | 461.0 | 214.3 | 2.15× faster |
| integer abs | 1,024 elements, int64 | 410.0 | 190.5 | 2.15× faster |
| invert | 3 elements | 228.7 | 106.2 | 2.15× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 1,300.0 | 2.15× faster |
| tan | 1,024 elements | 3,703.1 | 1,719.2 | 2.15× faster |
| expm1 | 1,024 elements | 2,954.5 | 1,370.0 | 2.16× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 8,200.0 | 3,800.0 | 2.16× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,850.0 | 1,320.0 | 2.16× faster |
| integer negative | 1,024 elements, int64 | 404.2 | 187.2 | 2.16× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,250.0 | 2.16× faster |
| Output reuse: exp | 512 × 3, float64 | 3,220.0 | 1,490.0 | 2.16× faster |
| integer absolute | 1,024 elements, int64 | 412.4 | 190.6 | 2.16× faster |
| integer operator.not equal | 3 elements, int64 | 264.2 | 122.1 | 2.16× faster |
| integer operator.equal | 3 elements, int64 | 264.9 | 122.4 | 2.16× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 650.0 | 300.0 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 650.0 | 300.0 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 650.0 | 300.0 | 2.17× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 650.0 | 300.0 | 2.17× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 650.0 | 300.0 | 2.17× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,200.0 | 2.17× faster |
| Output reuse: sign | 8 × 3, float64 | 260.0 | 120.0 | 2.17× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 630.0 | 290.0 | 2.17× faster |
| integer operator.less equal | 3 elements, int64 | 263.7 | 121.2 | 2.18× faster |
| sin | 3 elements | 244.9 | 112.5 | 2.18× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 8,500.0 | 3,900.0 | 2.18× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,100.0 | 2.18× faster |
| integer abs | 3 elements, int64 | 227.0 | 104.0 | 2.18× faster |
| integer operator.greater | 3 elements, int64 | 267.2 | 122.4 | 2.18× faster |
| exp | 1,024 elements | 2,296.5 | 1,051.5 | 2.18× faster |
| integer operator.greater equal | 3 elements, int64 | 266.4 | 121.9 | 2.19× faster |
| integer positive | 1,024 elements, int64 | 409.1 | 187.1 | 2.19× faster |
| operator.left shift | 1,024 elements | 513.8 | 234.9 | 2.19× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,500.0 | 1,600.0 | 2.19× faster |
| integer operator.less | 3 elements, int64 | 265.6 | 121.4 | 2.19× faster |
| bitwise invert | 3 elements | 229.2 | 104.6 | 2.19× faster |
| integer positive | 3 elements, int64 | 227.9 | 103.9 | 2.19× faster |
| bitwise not | 3 elements | 229.5 | 104.6 | 2.19× faster |
| positive | 3 elements | 230.6 | 104.9 | 2.20× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| Output reuse: tan | 8 × 3, float64 | 330.0 | 150.0 | 2.20× faster |
| Output reuse: power | 8 × 3, float64 | 550.0 | 250.0 | 2.20× faster |
| tan | 3 elements | 242.5 | 110.0 | 2.20× faster |
| integer absolute | 3 elements, int64 | 229.6 | 104.0 | 2.21× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,400.0 | 2.21× faster |
| Output reuse: subtract | 512 × 3, float64 | 620.0 | 280.0 | 2.21× faster |
| Output reuse: positive | 8 × 3, float64 | 255.0 | 115.0 | 2.22× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,350.0 | 1,960.0 | 2.22× faster |
| bitwise not | 1,024 elements | 412.2 | 185.6 | 2.22× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,000.0 | 900.0 | 2.22× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 450.0 | 2.22× faster |
| ceil | 1,024 elements | 409.0 | 184.0 | 2.22× faster |
| invert | 1,024 elements | 412.7 | 185.5 | 2.22× faster |
| integer negative | 3 elements, int64 | 232.5 | 104.5 | 2.22× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| floor | 1,024 elements | 411.0 | 184.2 | 2.23× faster |
| Output reuse: multiply | 512 × 3, float64 | 625.0 | 280.0 | 2.23× faster |
| integer minimum | 3 elements, int64 | 246.4 | 110.3 | 2.23× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,800.0 | 1,700.0 | 2.24× faster |
| sign | 3 elements | 237.8 | 106.3 | 2.24× faster |
| minimum | 3 elements | 254.1 | 113.5 | 2.24× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,250.0 | 2.24× faster |
| bitwise invert | 1,024 elements | 415.6 | 185.5 | 2.24× faster |
| integer maximum | 3 elements, int64 | 246.3 | 109.8 | 2.24× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,010.0 | 450.0 | 2.24× faster |
| where(condition): 1d | 512 elements | 1,190.0 | 530.0 | 2.25× faster |
| arctan | 1,024 elements | 3,576.5 | 1,591.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 899.9 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 899.9 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 899.9 | 400.0 | 2.25× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,250.0 | 1,000.0 | 2.25× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 800.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 800.0 | 2.25× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| Output reuse: add | 512 × 3, float64 | 630.0 | 280.0 | 2.25× faster |
| maximum | 3 elements | 254.5 | 113.0 | 2.25× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,400.0 | 5,050.0 | 2.26× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,180.0 | 2,290.0 | 2.26× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,850.0 | 1,700.0 | 2.26× faster |
| Output reuse: arccos | 8 × 3, float64 | 340.0 | 150.0 | 2.27× faster |
| integer operator.negative | 1,024 elements, int64 | 412.1 | 181.5 | 2.27× faster |
| transpose | 1 × 3 | 280.5 | 123.5 | 2.27× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,100.0 | 2.27× faster |
| Output reuse: ceil | 8 × 3, float64 | 250.0 | 110.0 | 2.27× faster |
| Output reuse: isnan | 8 × 3, float64 | 250.0 | 110.0 | 2.27× faster |
| Output reuse: signbit | 8 × 3, float64 | 250.0 | 110.0 | 2.27× faster |
| Output reuse: invert | 8 × 3, int64 | 250.0 | 110.0 | 2.27× faster |
| Arguments: interp period | 512 elements | 10,750.0 | 4,720.0 | 2.28× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,025.0 | 450.0 | 2.28× faster |
| concatenate | 1,024 elements | 867.0 | 380.5 | 2.28× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 301.0 | 132.0 | 2.28× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,400.0 | 2,800.0 | 2.29× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,600.0 | 700.0 | 2.29× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 700.0 | 2.29× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 350.0 | 2.29× faster |
| linspace: retstep=True | 512 samples | 3,040.0 | 1,330.0 | 2.29× faster |
| Output reuse: sin | 8 × 3, float64 | 320.0 | 140.0 | 2.29× faster |
| Output reuse: cos | 512 × 3, float64 | 4,160.0 | 1,820.0 | 2.29× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,600.0 | 699.9 | 2.29× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,030.0 | 450.0 | 2.29× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,030.0 | 450.0 | 2.29× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,500.0 | 2,400.0 | 2.29× faster |
| Output reuse: fabs | 8 × 3, float64 | 275.0 | 120.0 | 2.29× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 390.0 | 170.0 | 2.29× faster |
| cos | 1,024 elements | 2,834.7 | 1,234.8 | 2.30× faster |
| reshape | 1,024 elements | 445.0 | 193.5 | 2.30× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,350.0 | 1,450.0 | 2.31× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 370.0 | 160.0 | 2.31× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,250.0 | 2.32× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,300.0 | 5,300.0 | 2.32× faster |
| abs | 3 elements | 232.9 | 100.3 | 2.32× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,000.0 | 4,300.0 | 2.33× faster |
| indices | 32 × 32 | 2,329.0 | 1,000.5 | 2.33× faster |
| integer operator.add | 1,024 elements, int64 | 473.8 | 203.2 | 2.33× faster |
| sqrt | 3 elements | 225.3 | 96.6 | 2.33× faster |
| 3D vector absolute value | pre-existing rows | 234.9 | 100.7 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 699.9 | 300.0 | 2.33× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,600.0 | 2,400.0 | 2.33× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 700.0 | 300.0 | 2.33× faster |
| in-place power | 1,024 elements | 700.0 | 300.0 | 2.33× faster |
| integer operator.positive | 1,024 elements, int64 | 424.0 | 181.4 | 2.34× faster |
| integer operator.absolute | 1,024 elements, int64 | 427.1 | 182.7 | 2.34× faster |
| arange | 1,024 elements | 443.7 | 189.7 | 2.34× faster |
| absolute | 3 elements | 234.2 | 100.1 | 2.34× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,600.0 | 4,100.0 | 2.34× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,250.0 | 4,800.0 | 2.34× faster |
| bool | scalar 1,024 | 183.0 | 78.0 | 2.35× faster |
| 2D vector absolute value | pre-existing rows | 235.1 | 100.0 | 2.35× faster |
| count nonzero | 3 elements | 218.0 | 92.5 | 2.36× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,650.0 | 700.0 | 2.36× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,900.0 | 4,200.0 | 2.36× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,600.0 | 1,100.0 | 2.36× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 390.0 | 165.0 | 2.36× faster |
| Output reuse: isinf | 8 × 3, float64 | 260.0 | 110.0 | 2.36× faster |
| Output reuse: isfinite | 8 × 3, float64 | 260.0 | 110.0 | 2.36× faster |
| Array method: all | 1,024 elements | 1,143.0 | 482.8 | 2.37× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 11,500.0 | 4,850.0 | 2.37× faster |
| unravel index | 3 elements | 513.5 | 216.5 | 2.37× faster |
| nonzero | 3 elements | 376.0 | 158.5 | 2.37× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 5,100.0 | 2.37× faster |
| bool | scalar 3 | 181.5 | 76.5 | 2.37× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 950.0 | 400.0 | 2.38× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,520.0 | 5,260.0 | 2.38× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,200.0 | 4,700.0 | 2.38× faster |
| Output reuse: round | 8 × 3, float64 | 620.0 | 260.0 | 2.38× faster |
| transpose | 16 × 64 | 294.5 | 123.5 | 2.38× faster |
| negative | 3 elements | 232.1 | 97.3 | 2.39× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,500.0 | 2,300.0 | 2.39× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,500.0 | 2,300.0 | 2.39× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,000.0 | 4,600.0 | 2.39× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,100.0 | 6,300.0 | 2.40× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,250.0 | 2.40× faster |
| Array method: max | 3 elements | 374.0 | 155.7 | 2.40× faster |
| linspace: dtype=bool | 512 samples | 3,715.0 | 1,545.0 | 2.40× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,500.0 | 3,950.0 | 2.41× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 14,700.0 | 6,100.0 | 2.41× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 14,700.0 | 6,100.0 | 2.41× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 9,400.0 | 3,900.0 | 2.41× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,200.0 | 6,300.0 | 2.41× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,350.0 | 6,350.0 | 2.42× faster |
| integer operator.positive | 3 elements, int64 | 241.8 | 100.0 | 2.42× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 14,750.0 | 6,100.0 | 2.42× faster |
| 2D vector unary plus | pre-existing rows | 244.3 | 100.9 | 2.42× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,150.0 | 1,300.0 | 2.42× faster |
| Output reuse: fmax | 8 × 3, float64 | 400.0 | 165.0 | 2.42× faster |
| Output reuse: sum | 512 × 3, float64 | 4,050.0 | 1,670.0 | 2.43× faster |
| where | 1,024 elements | 1,093.9 | 450.4 | 2.43× faster |
| Arguments: index range | 512 × 3, float64 | 17,145.0 | 7,045.0 | 2.43× faster |
| Output reuse: add | 8 × 3, float64 | 390.0 | 160.0 | 2.44× faster |
| Output reuse: subtract | 8 × 3, float64 | 390.0 | 160.0 | 2.44× faster |
| Output reuse: divide | 8 × 3, float64 | 390.0 | 160.0 | 2.44× faster |
| column stack | 1,024 elements | 2,226.5 | 912.5 | 2.44× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,270.0 | 930.0 | 2.44× faster |
| arcsin | 1,024 elements | 4,213.0 | 1,725.5 | 2.44× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 14,900.0 | 6,100.0 | 2.44× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,000.0 | 4,500.0 | 2.44× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,200.0 | 900.0 | 2.44× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 899.9 | 2.44× faster |
| integer operator.negative | 3 elements, int64 | 239.6 | 97.9 | 2.45× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,450.0 | 1,000.0 | 2.45× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,100.0 | 2.45× faster |
| Arguments: tobytes order | 8 × 3, float64 | 270.0 | 110.0 | 2.45× faster |
| frombuffer.offset | 3 elements | 326.5 | 133.0 | 2.45× faster |
| 3D vector unary plus | pre-existing rows | 247.7 | 100.9 | 2.45× faster |
| integer operator.invert | 1,024 elements, int64 | 428.8 | 174.6 | 2.46× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,500.0 | 6,300.0 | 2.46× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,400.0 | 2,600.0 | 2.46× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,160.0 | 2,500.0 | 2.46× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,100.0 | 850.0 | 2.47× faster |
| ceil | 3 elements | 230.4 | 93.1 | 2.47× faster |
| floor | 3 elements | 229.9 | 92.8 | 2.48× faster |
| arange | 3 elements | 262.4 | 105.9 | 2.48× faster |
| isclose | 1,024 elements | 10,676.5 | 4,308.0 | 2.48× faster |
| Array method: min | 3 elements | 377.7 | 152.2 | 2.48× faster |
| fliplr | 1,024 elements | 262.0 | 105.5 | 2.48× faster |
| reshape | 3 elements | 442.5 | 178.0 | 2.49× faster |
| integer operator.invert | 3 elements, int64 | 243.3 | 97.5 | 2.50× faster |
| frombuffer.offset | 1,024 elements | 332.0 | 133.0 | 2.50× faster |
| mod | 1,024 elements | 7,485.8 | 2,998.0 | 2.50× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 300.0 | 2.50× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 300.0 | 2.50× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 750.0 | 300.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 500.0 | 200.0 | 2.50× faster |
| in-place bitwise or | 3 elements | 500.0 | 200.0 | 2.50× faster |
| in-place left shift | 3 elements | 500.0 | 200.0 | 2.50× faster |
| in-place right shift | 3 elements | 500.0 | 200.0 | 2.50× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,375.0 | 2,950.0 | 2.50× faster |
| Output reuse: fmin | 8 × 3, float64 | 400.0 | 160.0 | 2.50× faster |
| fliplr | 3 elements | 264.0 | 105.5 | 2.50× faster |
| remainder | 1,024 elements | 7,501.5 | 2,991.9 | 2.51× faster |
| take | 1,024 elements | 2,457.0 | 975.5 | 2.52× faster |
| normalize | 1,024 elements | 1,908.3 | 755.7 | 2.53× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,500.0 | 990.0 | 2.53× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,100.0 | 3,600.0 | 2.53× faster |
| logical or | 1,024 elements | 1,002.1 | 395.4 | 2.53× faster |
| integer operator.absolute | 3 elements, int64 | 241.9 | 95.4 | 2.54× faster |
| Output reuse: left shift | 512 × 3, int64 | 660.0 | 260.0 | 2.54× faster |
| Output reuse: right shift | 512 × 3, int64 | 660.0 | 260.0 | 2.54× faster |
| Output reuse: remainder | 8 × 3, float64 | 600.0 | 235.0 | 2.55× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 900.0 | 2.56× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 900.0 | 2.56× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,400.0 | 2,500.0 | 2.56× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,400.0 | 2,500.0 | 2.56× faster |
| Output reuse: copysign | 8 × 3, float64 | 385.0 | 150.0 | 2.57× faster |
| logical xor | 1,024 elements | 909.6 | 354.3 | 2.57× faster |
| linspace: dtype=int64 | 512 samples | 4,060.0 | 1,580.0 | 2.57× faster |
| variable-count repeat | 8 elements, int64, reversed | 900.0 | 350.0 | 2.57× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 700.0 | 2.57× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 900.0 | 350.0 | 2.57× faster |
| arccos | 1,024 elements | 4,554.2 | 1,768.3 | 2.58× faster |
| integer power | 1,024 elements, int64 | 1,289.5 | 500.1 | 2.58× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,450.0 | 2,500.0 | 2.58× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 850.0 | 2.59× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,200.0 | 850.0 | 2.59× faster |
| sum method: out | 8 × 4 × 3, float64 | 960.0 | 370.0 | 2.59× faster |
| Output reuse: multiply | 8 × 3, float64 | 390.0 | 150.0 | 2.60× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,400.0 | 2,450.0 | 2.61× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,150.0 | 1,200.0 | 2.62× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,050.0 | 400.0 | 2.62× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,230.0 | 1,230.0 | 2.63× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 506.7 | 192.4 | 2.63× faster |
| integer pow | 1,024 elements, int64 | 1,290.0 | 489.4 | 2.64× faster |
| Output reuse: sin | 512 × 3, float64 | 4,530.0 | 1,715.0 | 2.64× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,250.0 | 850.0 | 2.65× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,100.0 | 2,300.0 | 2.65× faster |
| empty like | 1,024 elements | 321.0 | 121.0 | 2.65× faster |
| integer true divide | 1,024 elements, int64 | 1,672.4 | 628.3 | 2.66× faster |
| intp | scalar 3 | 198.5 | 74.5 | 2.66× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 799.9 | 300.0 | 2.67× faster |
| variable-count repeat | 8 elements, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 800.0 | 300.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 600.0 | 2.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 600.0 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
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
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| intp | scalar 1,024 | 199.0 | 74.5 | 2.67× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 14,700.0 | 5,500.0 | 2.67× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 15,000.0 | 5,600.0 | 2.68× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,700.0 | 2,500.0 | 2.68× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,900.0 | 2,200.0 | 2.68× faster |
| squeeze | 1 × 3 | 249.5 | 93.0 | 2.68× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 512.0 | 190.7 | 2.68× faster |
| Arguments: reshape copy | 512 × 3, float64 | 980.0 | 365.0 | 2.68× faster |
| integer divide | 1,024 elements, int64 | 1,688.8 | 628.5 | 2.69× faster |
| 2D vector addition | indexed row, tuple as right operand | 513.4 | 190.8 | 2.69× faster |
| int64 | scalar 1,024 | 200.5 | 74.5 | 2.69× faster |
| sign | 1,024 elements | 943.7 | 350.4 | 2.69× faster |
| Arguments: tobytes order | 512 × 3, float64 | 970.0 | 360.0 | 2.69× faster |
| sinh | 1,024 elements | 4,927.5 | 1,827.0 | 2.70× faster |
| Output reuse: sinh | 512 × 3, float64 | 7,150.0 | 2,650.0 | 2.70× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,230.0 | 4,530.0 | 2.70× faster |
| array equiv | 3 elements | 1,049.0 | 388.5 | 2.70× faster |
| Array method: prod | 3 elements | 441.5 | 163.5 | 2.70× faster |
| divmod | 3 elements | 577.1 | 213.4 | 2.70× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,950.0 | 2,200.0 | 2.70× faster |
| integer operator.power | 1,024 elements, int64 | 1,300.5 | 480.6 | 2.71× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,100.0 | 4,100.0 | 2.71× faster |
| unravel index | 1,024 elements | 1,888.5 | 696.0 | 2.71× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,800.0 | 2,500.0 | 2.72× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,800.0 | 2,500.0 | 2.72× faster |
| 3D vector negation | pre-existing rows | 249.7 | 91.7 | 2.72× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,000.0 | 2,200.0 | 2.73× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 514.1 | 188.3 | 2.73× faster |
| integer mod | 1,024 elements, int64 | 1,391.4 | 507.8 | 2.74× faster |
| 3D vector addition | indexed row, tuple as right operand | 532.7 | 194.2 | 2.74× faster |
| diag | 32 elements | 963.0 | 351.0 | 2.74× faster |
| integer remainder | 1,024 elements, int64 | 1,391.7 | 507.1 | 2.74× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,000.0 | 5,100.0 | 2.75× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 531.5 | 193.6 | 2.75× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 527.4 | 192.1 | 2.75× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,000.0 | 4,000.0 | 2.75× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,650.0 | 600.0 | 2.75× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,100.0 | 400.0 | 2.75× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 400.0 | 2.75× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,100.0 | 3,300.0 | 2.76× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,900.0 | 2,500.0 | 2.76× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 502.8 | 182.0 | 2.76× faster |
| 2D vector negation | pre-existing rows | 251.0 | 90.8 | 2.76× faster |
| linspace: endpoint=False | 512 samples | 2,820.0 | 1,020.0 | 2.76× faster |
| Array method: sum | 1,024 elements | 576.2 | 208.3 | 2.77× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 510.1 | 184.4 | 2.77× faster |
| matmul | 1,024 elements | 896.6 | 323.7 | 2.77× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,100.0 | 2,200.0 | 2.77× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 14,700.0 | 5,300.0 | 2.77× faster |
| prod | 1,024 elements | 2,899.5 | 1,044.5 | 2.78× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 535.2 | 192.6 | 2.78× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,340.0 | 4,080.0 | 2.78× faster |
| int64 | scalar 3 | 208.5 | 75.0 | 2.78× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,693.1 | 607.7 | 2.79× faster |
| allclose | 1,024 elements | 11,759.5 | 4,219.5 | 2.79× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,200.0 | 3,300.0 | 2.79× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 920.0 | 330.0 | 2.79× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,600.0 | 3,800.0 | 2.79× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,350.0 | 5,500.0 | 2.79× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,500.0 | 5,550.0 | 2.79× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,150.0 | 2,200.0 | 2.80× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,100.0 | 5,400.0 | 2.80× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,600.0 | 2,000.0 | 2.80× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,600.0 | 2,000.0 | 2.80× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 420.0 | 150.0 | 2.80× faster |
| array equiv | 1,024 elements | 1,478.0 | 527.0 | 2.80× faster |
| array equal | 3 elements | 898.5 | 320.0 | 2.81× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,450.0 | 5,500.0 | 2.81× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,900.0 | 2,100.0 | 2.81× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 530.2 | 188.7 | 2.81× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 535.5 | 190.5 | 2.81× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,404.7 | 499.7 | 2.81× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,200.0 | 2,200.0 | 2.82× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,500.0 | 5,500.0 | 2.82× faster |
| 2D vector addition | indexed row, tuple as left operand | 529.7 | 187.8 | 2.82× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,075.0 | 1,090.0 | 2.82× faster |
| Output reuse: minimum | 8 × 3, float64 | 395.0 | 140.0 | 2.82× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,800.0 | 1,700.0 | 2.82× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,800.0 | 1,700.0 | 2.82× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 850.0 | 2.82× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,500.0 | 2,300.0 | 2.83× faster |
| Output reuse: clip | 8 × 3, float64 | 1,230.0 | 435.0 | 2.83× faster |
| Arguments: index range | 8 × 3, float64 | 1,260.0 | 445.0 | 2.83× faster |
| variable-count repeat | 8 elements, float64, contiguous | 850.0 | 300.0 | 2.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 850.0 | 300.0 | 2.83× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,050.0 | 370.0 | 2.84× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,050.0 | 5,300.0 | 2.84× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 1,300.0 | 2.85× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,100.0 | 5,300.0 | 2.85× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,700.0 | 2,000.0 | 2.85× faster |
| array equal | 1,024 elements | 1,320.5 | 463.0 | 2.85× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 530.7 | 186.0 | 2.85× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,000.0 | 350.0 | 2.86× faster |
| Output reuse: maximum | 8 × 3, float64 | 400.0 | 140.0 | 2.86× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,345.0 | 820.0 | 2.86× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 14,300.0 | 5,000.0 | 2.86× faster |
| log2 | 1,024 elements | 3,108.0 | 1,084.5 | 2.87× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,300.0 | 800.0 | 2.88× faster |
| Arguments: reshape copy | 8 × 3, float64 | 690.0 | 240.0 | 2.88× faster |
| Output reuse: var | 512 × 3, float64 | 13,325.0 | 4,630.0 | 2.88× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,245.0 | 780.0 | 2.88× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 531.4 | 184.4 | 2.88× faster |
| Array method: any | 3 elements | 739.5 | 256.5 | 2.88× faster |
| linalg.norm | 1,024 elements | 1,206.7 | 418.2 | 2.89× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 8,950.0 | 3,100.0 | 2.89× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,700.0 | 3,700.0 | 2.89× faster |
| sort | 1,024 elements, non-monotonic, repeated | 11,466.0 | 3,961.5 | 2.89× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,300.0 | 790.0 | 2.91× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 263.5 | 90.5 | 2.91× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,500.0 | 1,200.0 | 2.92× faster |
| diag | 3 elements | 739.5 | 253.5 | 2.92× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 8,900.0 | 3,050.0 | 2.92× faster |
| log | 1,024 elements | 3,141.5 | 1,076.5 | 2.92× faster |
| 3D vector addition | indexed row, tuple as left operand | 557.2 | 190.3 | 2.93× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,480.0 | 1,530.0 | 2.93× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,050.0 | 700.0 | 2.93× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,450.0 | 2,200.0 | 2.93× faster |
| eye | 2 × 2 | 709.0 | 241.5 | 2.94× faster |
| Array method: astype | 1,024 elements | 628.9 | 214.2 | 2.94× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,000.0 | 1,700.0 | 2.94× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,000.0 | 1,700.0 | 2.94× faster |
| clip | 1,024 elements | 1,923.3 | 653.4 | 2.94× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,650.0 | 900.0 | 2.94× faster |
| squared distance | 1,024 elements | 1,337.4 | 453.8 | 2.95× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 560.0 | 190.0 | 2.95× faster |
| Output reuse: log | 512 × 3, float64 | 4,510.0 | 1,530.0 | 2.95× faster |
| outer | 1,024 elements | 7,248.5 | 2,457.5 | 2.95× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,500.0 | 2,200.0 | 2.95× faster |
| sort | 3 elements, non-monotonic | 592.0 | 200.0 | 2.96× faster |
| log1p | 1,024 elements | 4,860.5 | 1,639.0 | 2.97× faster |
| eye | 32 × 32 | 1,025.5 | 345.5 | 2.97× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,550.0 | 2,200.0 | 2.98× faster |
| vstack | 1,024 elements | 1,914.5 | 643.0 | 2.98× faster |
| random.rand | 3 elements | 397.5 | 133.5 | 2.98× faster |
| 2D vector subtraction | existing row, tuple as right operand | 421.1 | 141.4 | 2.98× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,060.0 | 2,370.0 | 2.98× faster |
| Output reuse: cumprod | 512 × 3, float64 | 3,995.0 | 1,340.0 | 2.98× faster |
| arctan2 | 1,024 elements | 8,668.5 | 2,902.8 | 2.99× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,355.0 | 4,470.0 | 2.99× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 899.9 | 300.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 500.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 800.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 500.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,700.0 | 1,900.0 | 3.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,250.0 | 750.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,100.0 | 700.0 | 3.00× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 600.0 | 200.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 600.0 | 200.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 300.0 | 100.0 | 3.00× faster |
| Arguments: take clip | 8 × 3, float64 | 690.0 | 230.0 | 3.00× faster |
| Output reuse: less | 8 × 3, float64 | 390.0 | 130.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 900.0 | 299.9 | 3.00× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,910.0 | 4,630.0 | 3.00× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,525.0 | 4,500.0 | 3.01× faster |
| Arguments: var correction | 512 × 3, float64 | 13,465.0 | 4,480.0 | 3.01× faster |
| where(condition): 2d | 512 × 2 | 4,545.0 | 1,510.0 | 3.01× faster |
| isneginf | 1,024 elements | 1,255.5 | 417.0 | 3.01× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,510.0 | 500.0 | 3.02× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,060.0 | 1,340.0 | 3.03× faster |
| Arguments: index tuple | 512 × 3, float64 | 940.0 | 310.0 | 3.03× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,855.0 | 610.0 | 3.04× faster |
| column stack | 3 elements | 1,298.5 | 426.5 | 3.04× faster |
| Arguments: searchsorted right | 8 elements | 640.0 | 210.0 | 3.05× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,860.0 | 610.0 | 3.05× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 415.7 | 136.3 | 3.05× faster |
| 2D vector addition | existing row, tuple as right operand | 420.9 | 138.0 | 3.05× faster |
| 2D vector subtraction | existing row, tuple as left operand | 417.9 | 137.0 | 3.05× faster |
| matmul | 3 elements | 468.7 | 153.6 | 3.05× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,310.0 | 755.0 | 3.06× faster |
| Arguments: index tuple | 8 × 3, float64 | 950.0 | 310.0 | 3.06× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| Output reuse: equal | 8 × 3, float64 | 400.0 | 130.0 | 3.08× faster |
| Output reuse: less equal | 8 × 3, float64 | 400.0 | 130.0 | 3.08× faster |
| Output reuse: greater | 8 × 3, float64 | 400.0 | 130.0 | 3.08× faster |
| Output reuse: greater equal | 8 × 3, float64 | 400.0 | 130.0 | 3.08× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 1,200.0 | 3.08× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 422.5 | 136.6 | 3.09× faster |
| random.rand | 1,024 elements | 3,796.0 | 1,226.0 | 3.10× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,000.0 | 3.10× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,100.0 | 1,000.0 | 3.10× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,550.0 | 500.0 | 3.10× faster |
| Output reuse: std | 512 × 3, float64 | 13,890.0 | 4,480.0 | 3.10× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| trace | 32 × 32 | 713.5 | 229.0 | 3.12× faster |
| vstack | 3 elements | 1,371.5 | 439.5 | 3.12× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,660.0 | 1,490.0 | 3.13× faster |
| 2D vector addition | existing row, tuple as left operand | 424.5 | 135.7 | 3.13× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,660.0 | 530.0 | 3.13× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,255.0 | 400.0 | 3.14× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,200.0 | 700.0 | 3.14× faster |
| 3D vector subtraction | existing row, tuple as right operand | 443.5 | 141.0 | 3.15× faster |
| Output reuse: not equal | 8 × 3, float64 | 410.0 | 130.0 | 3.15× faster |
| 3D vector addition | existing row, tuple as right operand | 447.6 | 141.9 | 3.15× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 790.0 | 250.0 | 3.16× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,850.0 | 900.0 | 3.17× faster |
| Arguments: fromiter count | 512 Python integers | 7,020.0 | 2,210.0 | 3.18× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 419.8 | 132.0 | 3.18× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,500.0 | 1,100.0 | 3.18× faster |
| Arguments: take wrap | 8 × 3, float64 | 700.0 | 220.0 | 3.18× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,900.0 | 1,850.0 | 3.19× faster |
| Output reuse: logical not | 512 × 3, float64 | 830.0 | 260.0 | 3.19× faster |
| trace | 1 × 3 | 688.5 | 215.5 | 3.19× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 750.0 | 3.20× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,250.0 | 390.0 | 3.21× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,100.0 | 1,900.0 | 3.21× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 443.3 | 138.0 | 3.21× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 444.4 | 138.1 | 3.22× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,905.0 | 4,320.0 | 3.22× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 900.0 | 3.22× faster |
| 3D vector subtraction | existing row, tuple as left operand | 447.5 | 138.8 | 3.22× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,550.0 | 1,100.0 | 3.23× faster |
| linalg.det | 32 × 32 | 6,318.6 | 1,955.9 | 3.23× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,400.0 | 1,050.0 | 3.24× faster |
| Arguments: std correction | 512 × 3, float64 | 14,030.0 | 4,325.0 | 3.24× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,300.0 | 400.0 | 3.25× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,600.0 | 800.0 | 3.25× faster |
| diff | 3 elements | 1,268.5 | 390.0 | 3.25× faster |
| 3D vector addition | existing row, tuple as left operand | 447.7 | 137.6 | 3.25× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 20,200.0 | 6,200.0 | 3.26× faster |
| determinant | 32 × 32 | 6,350.6 | 1,948.2 | 3.26× faster |
| operator.matmul | 1,024 elements | 936.0 | 286.5 | 3.27× faster |
| Output reuse: positive | 512 × 3, float64 | 785.0 | 240.0 | 3.27× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 13,100.0 | 4,000.0 | 3.27× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,460.0 | 1,360.0 | 3.28× faster |
| Arguments: std ddof | 512 × 3, float64 | 14,205.0 | 4,330.0 | 3.28× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 419.5 | 127.8 | 3.28× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,600.0 | 1,700.0 | 3.29× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,600.0 | 1,700.0 | 3.29× faster |
| integer true divide | 3 elements, int64 | 524.3 | 158.9 | 3.30× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,000.0 | 3.30× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 443.5 | 133.9 | 3.31× faster |
| fromiter | 1,024 elements | 13,609.5 | 4,102.0 | 3.32× faster |
| diff | 1,024 elements | 1,562.5 | 470.0 | 3.32× faster |
| random.uniform | 1,024 elements | 4,564.5 | 1,372.5 | 3.33× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,000.0 | 1,200.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 450.0 | 3.33× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 13,000.0 | 3,900.0 | 3.33× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,000.0 | 6,000.0 | 3.33× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,000.0 | 300.0 | 3.33× faster |
| in-place floor divide | 3 elements | 500.0 | 150.0 | 3.33× faster |
| stack | 1,024 elements | 1,797.5 | 537.7 | 3.34× faster |
| cumprod | 1,024 elements | 4,259.7 | 1,272.2 | 3.35× faster |
| take | 3 elements | 620.5 | 185.0 | 3.35× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,100.0 | 2,700.0 | 3.37× faster |
| integer divide | 3 elements, int64 | 533.5 | 158.2 | 3.37× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,350.0 | 400.0 | 3.38× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 438.9 | 129.8 | 3.38× faster |
| Output reuse: left shift | 8 × 3, int64 | 440.0 | 130.0 | 3.38× faster |
| Output reuse: right shift | 8 × 3, int64 | 440.0 | 130.0 | 3.38× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,730.0 | 510.0 | 3.39× faster |
| dot | 1,024 elements | 815.0 | 240.0 | 3.40× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 850.0 | 250.0 | 3.40× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,400.0 | 1,000.0 | 3.40× faster |
| in-place mod | 1,024 elements | 1,700.0 | 500.0 | 3.40× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,200.0 | 2,700.0 | 3.41× faster |
| count nonzero | 1,024 elements | 590.0 | 173.0 | 3.41× faster |
| Arguments: unique equal nan | 512 elements | 7,710.0 | 2,260.0 | 3.41× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,740.0 | 510.0 | 3.41× faster |
| rollaxis | 1 × 3 | 512.5 | 150.0 | 3.42× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,915.0 | 560.0 | 3.42× faster |
| inner | 1,024 elements | 945.5 | 275.5 | 3.43× faster |
| Output reuse: mean | 512 × 3, float64 | 5,260.0 | 1,530.0 | 3.44× faster |
| rollaxis | 16 × 64 | 514.0 | 149.5 | 3.44× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| Array protocol: iter | 3 int64 elements | 388.4 | 112.7 | 3.45× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 450.8 | 130.6 | 3.45× faster |
| broadcast arrays | 1,024 elements | 826.5 | 239.0 | 3.46× faster |
| Output reuse: hypot | 8 × 3, float64 | 450.0 | 130.0 | 3.46× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 800.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,900.0 | 1,400.0 | 3.50× faster |
| in-place bitwise and | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| in-place bitwise or | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| in-place bitwise xor | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| in-place left shift | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| in-place right shift | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| broadcast arrays | 3 elements | 837.5 | 239.0 | 3.50× faster |
| moveaxis | 1 × 3 | 1,667.5 | 475.5 | 3.51× faster |
| positive | 1,024 elements | 679.7 | 193.7 | 3.51× faster |
| sin | 1,024 elements | 4,093.9 | 1,164.6 | 3.52× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,690.0 | 480.0 | 3.52× faster |
| vecdot | 3 elements | 437.0 | 124.0 | 3.52× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,280.0 | 1,210.0 | 3.54× faster |
| ravel multi index | 3 elements | 638.5 | 180.5 | 3.54× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,075.0 | 2,000.0 | 3.54× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,930.0 | 1,110.0 | 3.54× faster |
| integer operator.matmul | 3 elements, int64 | 470.3 | 132.8 | 3.54× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,450.0 | 2,950.0 | 3.54× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| identity | 32 × 32 | 1,351.0 | 381.0 | 3.55× faster |
| meshgrid | two 32-element vectors | 6,966.5 | 1,961.0 | 3.55× faster |
| all | 1,024 elements | 1,552.0 | 436.8 | 3.55× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| moveaxis | 16 × 64 | 1,690.5 | 475.0 | 3.56× faster |
| Arguments: astype dtype | 512 × 3, float64 | 890.0 | 250.0 | 3.56× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,350.0 | 2,900.0 | 3.57× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,150.0 | 600.0 | 3.58× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,654.0 | 5,477.7 | 3.59× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,950.0 | 1,100.0 | 3.59× faster |
| Output reuse: prod | 512 × 3, float64 | 3,845.0 | 1,070.0 | 3.59× faster |
| Array protocol: iter | 1,024 int64 elements | 19,364.0 | 5,380.2 | 3.60× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,700.0 | 750.0 | 3.60× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 900.0 | 250.0 | 3.60× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 900.0 | 250.0 | 3.60× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,250.0 | 900.0 | 3.61× faster |
| cross | 1,024 × 3 | 16,159.5 | 4,469.6 | 3.62× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,450.0 | 400.0 | 3.62× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,450.0 | 400.0 | 3.62× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,450.0 | 400.0 | 3.62× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,450.0 | 400.0 | 3.62× faster |
| flatnonzero | 3 elements | 777.5 | 213.0 | 3.65× faster |
| arcsinh | 1,024 elements | 6,711.0 | 1,832.0 | 3.66× faster |
| distance | 1,024 elements | 1,801.2 | 491.5 | 3.66× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,100.0 | 300.0 | 3.67× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,100.0 | 300.0 | 3.67× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,580.0 | 430.0 | 3.67× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,570.0 | 1,510.0 | 3.69× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,600.0 | 2,600.0 | 3.69× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,110.0 | 300.0 | 3.70× faster |
| ix  | 1,024 elements | 1,458.0 | 393.9 | 3.70× faster |
| squared length | 1,024 elements | 853.7 | 230.3 | 3.71× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 9,830.0 | 2,650.0 | 3.71× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,300.0 | 350.0 | 3.71× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 820.0 | 220.0 | 3.73× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,120.0 | 300.0 | 3.73× faster |
| full like | 3 elements | 625.5 | 167.5 | 3.73× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 860.0 | 230.0 | 3.74× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 860.0 | 230.0 | 3.74× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,500.0 | 400.0 | 3.75× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 750.0 | 200.0 | 3.75× faster |
| Arguments: full like shape | 8 × 3, float64 | 825.0 | 220.0 | 3.75× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 399.9 | 3.75× faster |
| where | 3 elements | 487.3 | 129.6 | 3.76× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,280.0 | 340.0 | 3.76× faster |
| Output reuse: argmin | 8 × 3, float64 | 640.0 | 170.0 | 3.76× faster |
| Output reuse: argmax | 8 × 3, float64 | 640.0 | 170.0 | 3.76× faster |
| rad2deg | 1,024 elements | 1,193.4 | 316.7 | 3.77× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,900.0 | 1,300.0 | 3.77× faster |
| full | 3 elements | 483.0 | 128.0 | 3.77× faster |
| degrees | 1,024 elements | 1,195.4 | 316.5 | 3.78× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 900.0 | 3.78× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 900.0 | 3.78× faster |
| Output reuse: stack | 8 × 3, float64 | 1,595.0 | 420.0 | 3.80× faster |
| ix  | 3 elements | 1,465.6 | 384.5 | 3.81× faster |
| argmax | 1,024 elements | 1,197.0 | 314.0 | 3.81× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 550.0 | 3.82× faster |
| Arguments: take clip | 512 × 3, float64 | 3,710.0 | 970.0 | 3.82× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,675.0 | 1,220.0 | 3.83× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,300.0 | 600.0 | 3.83× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,300.0 | 600.0 | 3.83× faster |
| isposinf | 1,024 elements | 1,609.5 | 417.0 | 3.86× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,450.0 | 1,670.0 | 3.86× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 580.0 | 150.0 | 3.87× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,650.0 | 425.0 | 3.88× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,320.0 | 340.0 | 3.88× faster |
| interp.unordered | 3 elements | 637.5 | 164.0 | 3.89× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 900.0 | 3.89× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 900.0 | 3.89× faster |
| integer operator.true divide | 3 elements, int64 | 539.4 | 138.5 | 3.89× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,870.0 | 480.0 | 3.90× faster |
| broadcast shapes | 3 elements | 815.0 | 209.0 | 3.90× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,640.0 | 420.0 | 3.90× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,150.0 | 550.0 | 3.91× faster |
| identity | 2 × 2 | 1,050.0 | 268.5 | 3.91× faster |
| broadcast shapes | 1,024 elements | 807.0 | 206.0 | 3.92× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,750.0 | 700.0 | 3.93× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,750.0 | 700.0 | 3.93× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,810.0 | 460.0 | 3.93× faster |
| interp.unordered | 1,024 elements | 42,281.5 | 10,742.0 | 3.94× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,150.0 | 800.0 | 3.94× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,150.0 | 800.0 | 3.94× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,095.0 | 530.0 | 3.95× faster |
| stack | 3 elements | 1,341.4 | 338.9 | 3.96× faster |
| Array protocol: repr | 1,024 int64 elements | 15,802.0 | 3,991.0 | 3.96× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 9,900.0 | 2,500.0 | 3.96× faster |
| searchsorted | 3 elements | 591.0 | 148.0 | 3.99× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,400.0 | 600.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 600.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 350.0 | 4.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,400.0 | 350.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,600.0 | 400.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 800.0 | 200.0 | 4.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 900.0 | 4.00× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,200.0 | 1,050.0 | 4.00× faster |
| Arguments: ones like shape | 8 × 3, float64 | 840.0 | 210.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,800.0 | 699.9 | 4.00× faster |
| around | 1,024 elements | 867.5 | 216.0 | 4.02× faster |
| unique: return index | 512 elements | 13,250.0 | 3,295.0 | 4.02× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,360.0 | 1,330.0 | 4.03× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,060.0 | 510.0 | 4.04× faster |
| repeat | 3 elements | 570.5 | 141.0 | 4.05× faster |
| sin out | 512 elements | 2,720.0 | 670.0 | 4.06× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,250.0 | 800.0 | 4.06× faster |
| ptp | 1,024 elements | 1,571.0 | 386.5 | 4.06× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,790.0 | 440.0 | 4.07× faster |
| Array method: sum | 3 elements | 367.2 | 90.2 | 4.07× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,630.0 | 400.0 | 4.08× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,470.0 | 1,335.0 | 4.10× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,110.0 | 270.0 | 4.11× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,450.0 | 350.0 | 4.14× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 790.0 | 190.0 | 4.16× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,500.0 | 600.0 | 4.17× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,500.0 | 600.0 | 4.17× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,500.0 | 600.0 | 4.17× faster |
| vecdot | 1,024 elements | 879.5 | 210.5 | 4.18× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 13,800.0 | 3,300.0 | 4.18× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,760.0 | 420.0 | 4.19× faster |
| hypot | 1,024 elements | 3,030.0 | 719.1 | 4.21× faster |
| cumsum | 1,024 elements | 4,255.0 | 1,009.5 | 4.21× faster |
| Array method: all | 3 elements | 641.5 | 152.0 | 4.22× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| operator.matmul | 3 elements | 497.0 | 116.5 | 4.27× faster |
| Array method: mean | 1,024 elements | 1,576.0 | 368.5 | 4.28× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 350.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 350.0 | 4.29× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 350.0 | 4.29× faster |
| interp | 3 elements | 662.5 | 154.5 | 4.29× faster |
| Array protocol: contains | 1,024 int64 elements | 1,121.4 | 260.8 | 4.30× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,150.0 | 500.0 | 4.30× faster |
| hstack | 1,024 elements | 1,397.2 | 323.9 | 4.31× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 31,360.0 | 7,255.0 | 4.32× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,300.0 | 300.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,300.0 | 300.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,300.0 | 300.0 | 4.33× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,600.0 | 600.0 | 4.33× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 13,500.0 | 3,100.0 | 4.35× faster |
| log10 | 1,024 elements | 4,720.0 | 1,079.0 | 4.37× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,500.0 | 800.0 | 4.38× faster |
| round | 1,024 elements | 810.5 | 184.9 | 4.38× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,195.0 | 500.0 | 4.39× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,370.0 | 310.0 | 4.42× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| expand dims | 1,024 elements | 1,022.0 | 230.5 | 4.43× faster |
| 2D vector cross product | pre-existing rows | 313.3 | 70.3 | 4.46× faster |
| Output reuse: log10 | 512 × 3, float64 | 6,820.0 | 1,530.0 | 4.46× faster |
| expand dims | 3 elements | 1,028.0 | 229.0 | 4.49× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 27,975.0 | 6,230.0 | 4.49× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 899.9 | 200.0 | 4.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,350.0 | 300.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,350.0 | 300.0 | 4.50× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 600.0 | 4.50× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 800.0 | 4.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 900.0 | 200.0 | 4.50× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,700.0 | 600.0 | 4.50× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,700.0 | 600.0 | 4.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 900.0 | 200.0 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 900.0 | 200.0 | 4.50× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 32,570.0 | 7,175.0 | 4.54× faster |
| nansum | 1,024 elements, finite/NaN | 4,382.0 | 956.0 | 4.58× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,300.0 | 500.0 | 4.60× faster |
| broadcast to | 3 elements | 1,531.0 | 332.5 | 4.60× faster |
| broadcast to | 1,024 elements | 1,532.0 | 332.0 | 4.61× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,850.0 | 400.0 | 4.62× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,345.0 | 720.0 | 4.65× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,200.0 | 900.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,540.0 | 330.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,570.0 | 550.0 | 4.67× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,320.0 | 710.0 | 4.68× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,520.0 | 325.0 | 4.68× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,580.0 | 550.0 | 4.69× faster |
| argmin | 3 elements | 673.5 | 143.5 | 4.69× faster |
| fabs | 1,024 elements | 1,535.0 | 327.0 | 4.69× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,800.0 | 6,115.0 | 4.71× faster |
| Array method: any | 1,024 elements | 1,215.0 | 257.5 | 4.72× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,955.0 | 625.0 | 4.73× faster |
| array split | 1,024 elements | 3,834.0 | 810.0 | 4.73× faster |
| ravel multi index | 1,024 elements | 3,685.0 | 778.0 | 4.74× faster |
| argmax | 3 elements | 680.5 | 143.5 | 4.74× faster |
| std | 1,024 elements | 5,870.0 | 1,237.5 | 4.74× faster |
| meshgrid | two 3-element vectors | 6,254.0 | 1,318.0 | 4.75× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 800.0 | 4.75× faster |
| Output reuse: stack | 512 × 3, float64 | 4,480.0 | 940.0 | 4.77× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,300.0 | 900.0 | 4.78× faster |
| inner | 3 elements | 511.5 | 106.5 | 4.80× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,915.0 | 2,060.0 | 4.81× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,470.0 | 305.0 | 4.82× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,640.0 | 340.0 | 4.82× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,450.0 | 300.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,450.0 | 300.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,450.0 | 300.0 | 4.83× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,450.0 | 300.0 | 4.83× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,910.0 | 2,050.0 | 4.83× faster |
| argsort | 3 elements, non-monotonic | 758.0 | 155.5 | 4.87× faster |
| sum | 1,024 elements | 1,081.2 | 221.8 | 4.87× faster |
| split | 1,024 elements | 4,299.5 | 880.5 | 4.88× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,450.0 | 500.0 | 4.90× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,400.0 | 1,100.0 | 4.91× faster |
| around | 3 elements | 677.5 | 138.0 | 4.91× faster |
| split | 3 elements | 3,676.0 | 748.5 | 4.91× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,480.0 | 300.0 | 4.93× faster |
| Arguments: take wrap | 512 × 3, float64 | 4,740.0 | 960.0 | 4.94× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,380.0 | 480.0 | 4.96× faster |
| amax | 1,024 elements | 979.0 | 197.4 | 4.96× faster |
| array split | 3 elements | 3,322.0 | 669.0 | 4.97× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,500.0 | 500.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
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
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,000.0 | 400.0 | 5.00× faster |
| zeros like: dtype=bool | 8 elements | 750.0 | 150.0 | 5.00× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,500.0 | 500.0 | 5.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,000.0 | 200.0 | 5.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,500.0 | 1,100.0 | 5.00× faster |
| in-place mod | 3 elements | 500.0 | 100.0 | 5.00× faster |
| in-place bitwise and | 3 elements | 500.0 | 100.0 | 5.00× faster |
| in-place bitwise xor | 3 elements | 500.0 | 100.0 | 5.00× faster |
| amin | 1,024 elements | 982.3 | 196.2 | 5.01× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,250.0 | 5,040.0 | 5.01× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,860.0 | 370.0 | 5.03× faster |
| zeros like | 1,024 elements | 855.5 | 170.0 | 5.03× faster |
| Output reuse: amax | 8 × 3, float64 | 1,260.0 | 250.0 | 5.04× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,665.0 | 330.0 | 5.05× faster |
| nonzero | 1,024 elements | 2,962.0 | 583.0 | 5.08× faster |
| Output reuse: amin | 8 × 3, float64 | 1,280.0 | 250.0 | 5.12× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,900.0 | 2,700.0 | 5.15× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 600.0 | 5.17× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,510.0 | 1,060.0 | 5.20× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,055.0 | 5,010.0 | 5.20× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 26,035.0 | 4,995.0 | 5.21× faster |
| zeros like: dtype=int | 512 elements | 890.0 | 170.0 | 5.24× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 400.0 | 5.25× faster |
| flatnonzero | 1,024 elements | 3,373.5 | 641.0 | 5.26× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 26,555.0 | 5,040.0 | 5.27× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 14,000.0 | 2,650.0 | 5.28× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| zeros like: dtype=float | 512 elements | 900.0 | 170.0 | 5.29× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,940.0 | 555.0 | 5.30× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,300.0 | 1,000.0 | 5.30× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 13,800.0 | 2,600.0 | 5.31× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 26,860.0 | 5,060.0 | 5.31× faster |
| array | 1,024 elements | 21,047.5 | 3,955.2 | 5.32× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,400.0 | 2,700.0 | 5.33× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 14,400.0 | 2,700.0 | 5.33× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,900.0 | 2,600.0 | 5.35× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 13,900.0 | 2,600.0 | 5.35× faster |
| zeros like: dtype=int | 8 elements | 750.0 | 140.0 | 5.36× faster |
| 3D vector dot product | pre-existing rows | 385.7 | 71.9 | 5.36× faster |
| dot | 3 elements | 386.0 | 71.9 | 5.37× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,500.0 | 2,700.0 | 5.37× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,500.0 | 2,700.0 | 5.37× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,970.0 | 5,020.0 | 5.37× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,150.0 | 400.0 | 5.38× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,440.0 | 5,075.0 | 5.41× faster |
| 2D vector dot product | pre-existing rows | 383.2 | 70.7 | 5.42× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,500.0 | 830.0 | 5.42× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 14,100.0 | 2,600.0 | 5.42× faster |
| interp | 1,024 elements | 4,791.5 | 883.0 | 5.43× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,230.0 | 410.0 | 5.44× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,295.0 | 605.0 | 5.45× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,000.0 | 1,100.0 | 5.45× faster |
| deg2rad | 1,024 elements | 1,232.8 | 225.7 | 5.46× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,240.0 | 410.0 | 5.46× faster |
| zeros like: dtype=bool | 512 elements | 820.0 | 150.0 | 5.47× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,200.0 | 950.0 | 5.47× faster |
| Array method: mean | 3 elements | 1,327.5 | 242.5 | 5.47× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,425.0 | 5,000.0 | 5.49× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,200.0 | 400.0 | 5.50× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,200.0 | 400.0 | 5.50× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| round | 3 elements | 600.8 | 108.5 | 5.54× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,000.0 | 900.0 | 5.56× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 14,500.0 | 2,600.0 | 5.58× faster |
| argwhere | 1,024 elements | 3,969.6 | 711.6 | 5.58× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,600.0 | 1,000.0 | 5.60× faster |
| argmin | 1,024 elements | 1,199.0 | 214.0 | 5.60× faster |
| bincount | 1,024 elements | 1,548.0 | 273.5 | 5.66× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 900.0 | 5.67× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,100.0 | 900.0 | 5.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,400.0 | 600.0 | 5.67× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,080.0 | 190.0 | 5.68× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 14,800.0 | 2,600.0 | 5.69× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,530.0 | 440.0 | 5.75× faster |
| ones like | 3 elements | 752.5 | 130.5 | 5.77× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,200.0 | 900.0 | 5.78× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,445.0 | 250.0 | 5.78× faster |
| zeros like: dtype=float | 8 elements | 755.0 | 130.0 | 5.81× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,500.0 | 600.0 | 5.83× faster |
| unique: return index | 8 elements | 2,750.0 | 470.0 | 5.85× faster |
| Output reuse: radians | 512 × 3, float64 | 1,650.0 | 280.0 | 5.89× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,605.0 | 440.0 | 5.92× faster |
| Arguments: interp period | 8 elements | 5,785.0 | 970.0 | 5.96× faster |
| searchsorted | 1,024 elements | 9,535.0 | 1,597.5 | 5.97× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 550.0 | 6.00× faster |
| ones | 3 elements | 531.7 | 88.5 | 6.01× faster |
| radians | 1,024 elements | 1,359.6 | 226.2 | 6.01× faster |
| Output reuse: logical and | 8 × 3, float64 | 970.0 | 160.0 | 6.06× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,650.0 | 600.0 | 6.08× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,050.0 | 500.0 | 6.10× faster |
| Output reuse: logical xor | 8 × 3, float64 | 920.0 | 150.0 | 6.13× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,700.0 | 600.0 | 6.17× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| Arguments: unique options | 512 elements | 20,520.0 | 3,290.0 | 6.24× faster |
| Output reuse: take | 8 × 3, float64 | 1,000.0 | 160.0 | 6.25× faster |
| unique: return index, return counts, return inverse | 512 elements | 21,585.0 | 3,450.0 | 6.26× faster |
| Output reuse: sum | 8 × 3, float64 | 1,190.0 | 190.0 | 6.26× faster |
| diagflat | 32 elements | 2,545.5 | 405.5 | 6.28× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,150.0 | 500.0 | 6.30× faster |
| random.uniform | 3 elements | 1,095.5 | 173.5 | 6.31× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,900.0 | 300.0 | 6.33× faster |
| random.randint | 1,024 elements | 8,151.0 | 1,286.5 | 6.34× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,730.0 | 430.0 | 6.35× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,780.0 | 280.0 | 6.36× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| Output reuse: prod | 8 × 3, float64 | 1,160.0 | 180.0 | 6.44× faster |
| cumsum | 3 elements | 888.0 | 137.0 | 6.48× faster |
| isneginf | 3 elements | 834.0 | 128.0 | 6.52× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,045.0 | 160.0 | 6.53× faster |
| 3D vector squared length | pre-existing rows | 428.0 | 65.3 | 6.55× faster |
| Output reuse: logical or | 8 × 3, float64 | 985.0 | 150.0 | 6.57× faster |
| ptp | 3 elements | 1,393.0 | 209.5 | 6.65× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,350.0 | 500.0 | 6.70× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,700.0 | 700.0 | 6.71× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,700.0 | 550.0 | 6.73× faster |
| outer | 3 elements | 1,198.5 | 178.0 | 6.73× faster |
| hstack | 3 elements | 966.5 | 143.4 | 6.74× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 400.0 | 6.75× faster |
| tile | 1,024 elements | 2,170.0 | 321.0 | 6.76× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,400.0 | 500.0 | 6.80× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,090.0 | 160.0 | 6.81× faster |
| squared length | 3 elements | 421.8 | 61.9 | 6.81× faster |
| clip | 3 elements | 1,177.0 | 171.7 | 6.85× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,800.0 | 700.0 | 6.86× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,925.0 | 425.0 | 6.88× faster |
| zeros like | 3 elements | 676.4 | 97.7 | 6.92× faster |
| any | 3 elements | 1,173.0 | 168.5 | 6.96× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,200.0 | 600.0 | 7.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,200.0 | 600.0 | 7.00× faster |
| Output reuse: all | 8 × 3, float64 | 1,190.0 | 170.0 | 7.00× faster |
| 2D vector squared length | pre-existing rows | 426.3 | 60.5 | 7.05× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 14,042.0 | 1,989.5 | 7.06× faster |
| Output reuse: any | 8 × 3, float64 | 1,200.0 | 170.0 | 7.06× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,555.0 | 360.0 | 7.10× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,210.0 | 170.0 | 7.12× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,000.0 | 140.0 | 7.14× faster |
| interp.periodic | 3 elements | 5,622.0 | 784.5 | 7.17× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,580.0 | 360.0 | 7.17× faster |
| diagflat | 3 elements | 2,229.5 | 311.0 | 7.17× faster |
| prod | 3 elements | 970.0 | 135.0 | 7.19× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,100.0 | 700.0 | 7.29× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,650.0 | 500.0 | 7.30× faster |
| linspace: dtype=float64 | 8 samples | 2,790.0 | 380.0 | 7.34× faster |
| mean | 1,024 elements | 2,268.0 | 308.0 | 7.36× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,800.0 | 1,600.0 | 7.38× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,850.0 | 1,600.0 | 7.41× faster |
| linspace: dtype=int64 | 8 samples | 3,190.0 | 430.0 | 7.42× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,200.0 | 700.0 | 7.43× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,705.0 | 1,705.0 | 7.45× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,320.0 | 310.0 | 7.48× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 200.0 | 7.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 200.0 | 7.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 200.0 | 7.50× faster |
| indices | 2 × 2 | 1,514.0 | 200.5 | 7.55× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,485.0 | 1,650.0 | 7.57× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,500.0 | 1,650.0 | 7.58× faster |
| cumprod | 3 elements | 814.9 | 105.7 | 7.71× faster |
| amax | 3 elements | 851.6 | 110.4 | 7.71× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 350.0 | 7.71× faster |
| Output reuse: isneginf | 8 × 3, float64 | 850.0 | 110.0 | 7.73× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,010.0 | 130.0 | 7.77× faster |
| amin | 3 elements | 856.0 | 107.9 | 7.93× faster |
| linspace: dtype=bool | 8 samples | 2,985.0 | 370.0 | 8.07× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,215.0 | 150.0 | 8.10× faster |
| isposinf | 3 elements | 1,059.0 | 127.5 | 8.31× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 300.0 | 8.33× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,500.0 | 300.0 | 8.33× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,500.0 | 300.0 | 8.33× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,720.0 | 205.0 | 8.39× faster |
| Output reuse: take | 512 × 3, float64 | 3,450.0 | 410.0 | 8.41× faster |
| linspace: endpoint=False | 8 samples | 2,390.0 | 280.0 | 8.54× faster |
| sum | 3 elements | 871.4 | 101.7 | 8.57× faster |
| roll | 1,024 elements | 3,827.0 | 444.0 | 8.62× faster |
| linspace: retstep=True | 8 samples | 2,590.0 | 300.0 | 8.63× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,295.0 | 150.0 | 8.63× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,730.0 | 200.0 | 8.65× faster |
| squared distance | 3 elements | 656.9 | 75.3 | 8.72× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,100.0 | 240.0 | 8.75× faster |
| linspace | 1,024 elements | 3,153.3 | 356.2 | 8.85× faster |
| 3D vector squared distance | pre-existing rows | 669.1 | 75.5 | 8.86× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,600.0 | 400.0 | 9.00× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,940.0 | 870.0 | 9.13× faster |
| Output reuse: any | 512 × 3, float64 | 4,330.0 | 470.0 | 9.21× faster |
| 2D vector squared distance | pre-existing rows | 665.4 | 72.1 | 9.23× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,325.0 | 360.0 | 9.24× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,500.0 | 700.0 | 9.29× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,500.0 | 700.0 | 9.29× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,600.0 | 700.0 | 9.43× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,900.0 | 200.0 | 9.50× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,185.0 | 230.0 | 9.50× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,900.0 | 200.0 | 9.50× faster |
| nansum | 3 elements, finite/NaN | 2,228.0 | 234.5 | 9.50× faster |
| 3D vector distance | pre-existing rows | 1,089.1 | 114.3 | 9.53× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,200.0 | 230.0 | 9.57× faster |
| 2D vector distance | pre-existing rows | 1,085.8 | 113.1 | 9.60× faster |
| distance | 3 elements | 1,094.6 | 114.0 | 9.60× faster |
| any | 1,024 elements | 1,603.5 | 167.0 | 9.60× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,060.0 | 110.0 | 9.64× faster |
| Output reuse: all | 512 × 3, float64 | 4,610.0 | 470.0 | 9.81× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,900.0 | 700.0 | 9.86× faster |
| linalg.norm | 3 elements | 774.4 | 78.5 | 9.86× faster |
| 3D vector length (norm) | pre-existing rows | 782.0 | 78.5 | 9.96× faster |
| all | 3 elements | 1,057.4 | 105.4 | 10.03× faster |
| 2D vector length (norm) | pre-existing rows | 772.4 | 76.7 | 10.07× faster |
| random.randint | 3 elements | 2,368.5 | 235.0 | 10.08× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 13,350.0 | 1,295.0 | 10.31× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,770.0 | 170.0 | 10.41× faster |
| determinant | 3 × 3 | 1,428.2 | 136.2 | 10.49× faster |
| mean | 3 elements | 1,647.5 | 155.5 | 10.59× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,400.0 | 600.0 | 10.67× faster |
| linalg.det | 3 × 3 | 1,460.5 | 136.0 | 10.74× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,830.0 | 170.0 | 10.76× faster |
| Output reuse: mean | 8 × 3, float64 | 2,190.0 | 200.0 | 10.95× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,800.0 | 600.0 | 11.33× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,850.0 | 600.0 | 11.42× faster |
| tile | 3 elements | 1,663.0 | 143.0 | 11.63× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,000.0 | 600.0 | 11.67× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,545.0 | 130.0 | 11.88× faster |
| unique: return counts | 8 elements | 4,835.0 | 405.0 | 11.94× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,100.0 | 500.0 | 12.20× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,100.0 | 500.0 | 12.20× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,100.0 | 500.0 | 12.20× faster |
| Output reuse: var | 8 × 3, float64 | 5,190.0 | 420.0 | 12.36× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,200.0 | 500.0 | 12.40× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 200.0 | 12.50× faster |
| mean method: out | 512 × 4 × 3, float64 | 26,960.0 | 2,150.0 | 12.54× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,125.0 | 2,140.0 | 12.68× faster |
| Output reuse: std | 8 × 3, float64 | 5,500.0 | 430.0 | 12.79× faster |
| normalize | 3 elements | 1,198.0 | 93.1 | 12.87× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,365.0 | 650.0 | 12.87× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,450.0 | 500.0 | 12.90× faster |
| argwhere | 3 elements | 1,356.5 | 104.6 | 12.97× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,500.0 | 500.0 | 13.00× faster |
| roll | 3 elements | 3,533.0 | 268.5 | 13.16× faster |
| nanmax | 3 elements, finite/NaN | 1,648.0 | 124.5 | 13.24× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,555.0 | 2,080.0 | 13.25× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,300.0 | 400.0 | 13.25× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,480.0 | 2,070.0 | 13.28× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,650.0 | 500.0 | 13.30× faster |
| 3D vector normalization | pre-existing rows | 1,250.3 | 93.9 | 13.32× faster |
| nanmin | 3 elements, finite/NaN | 1,647.0 | 122.5 | 13.44× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,700.0 | 200.0 | 13.50× faster |
| 2D vector normalization | pre-existing rows | 1,246.2 | 91.9 | 13.56× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,910.0 | 140.0 | 13.64× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,500.0 | 400.0 | 13.75× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,500.0 | 400.0 | 13.75× faster |
| linspace | 3 elements | 2,427.5 | 175.9 | 13.80× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,460.0 | 540.0 | 13.81× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,700.0 | 400.0 | 14.25× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,500.0 | 450.0 | 14.44× faster |
| Array protocol: contains | 3 int64 elements | 881.4 | 60.2 | 14.64× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,900.0 | 400.0 | 14.75× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,735.0 | 1,990.0 | 14.94× faster |
| Arguments: unique options | 8 elements | 8,275.0 | 550.0 | 15.05× faster |
| Arguments: unique equal nan | 8 elements | 4,670.0 | 310.0 | 15.06× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,100.0 | 400.0 | 15.25× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,100.0 | 400.0 | 15.25× faster |
| random.seed | seed value | 1,429.0 | 93.0 | 15.37× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,090.0 | 1,630.0 | 15.39× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,375.0 | 1,955.0 | 15.54× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,250.0 | 400.0 | 15.62× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,280.0 | 1,610.0 | 15.70× faster |
| sum function: out | 512 × 4 × 3, float64 | 25,755.0 | 1,580.0 | 16.30× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,070.0 | 1,580.0 | 16.50× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,405.0 | 2,015.0 | 16.58× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,520.0 | 150.0 | 16.80× faster |
| Arguments: var correction | 8 × 3, float64 | 5,250.0 | 310.0 | 16.94× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,425.0 | 320.0 | 16.95× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 33,690.0 | 1,950.0 | 17.28× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,300.0 | 300.0 | 17.67× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,680.0 | 310.0 | 18.32× faster |
| Arguments: std correction | 8 × 3, float64 | 5,610.0 | 300.0 | 18.70× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,590.0 | 295.0 | 18.95× faster |
| Output reuse: ptp | 512 × 3, float64 | 18,030.0 | 830.0 | 21.72× faster |
| std | 3 elements | 4,984.5 | 209.0 | 23.85× faster |
| unique | 3 elements | 4,800.0 | 193.2 | 24.84× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 17,195.0 | 670.0 | 25.66× faster |
| unique | 1,024 elements | 12,328.0 | 448.5 | 27.49× faster |
| isclose | 3 elements | 8,103.0 | 270.5 | 29.96× faster |
| unique: axis=0, return index | 8 × 2 | 14,080.0 | 410.0 | 34.34× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 19,525.0 | 565.0 | 34.56× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 186,680.0 | 5,250.0 | 35.56× faster |
| unique: axis=0, return counts | 512 × 2 | 142,245.0 | 3,810.0 | 37.33× faster |
| unique: axis=0, return counts | 8 × 2 | 16,945.0 | 420.0 | 40.35× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 163,215.0 | 3,835.0 | 42.56× faster |
| unique: axis=0, return index | 512 × 2 | 155,535.0 | 3,480.0 | 44.69× faster |
| allclose | 3 elements | 9,065.5 | 179.0 | 50.65× faster |
| 3D vector cross product | pre-existing rows | 9,779.5 | 99.2 | 98.58× faster |
| cross | 3 elements | 9,805.5 | 98.1 | 99.95× faster |
| Array protocol: repr | 3 int64 elements | 11,479.0 | 87.8 | 130.74× faster |
| coplanar | 4 points | 12,255.5 | 68.0 | 180.23× faster |
| coplanar | 1,024 points | 747,064.0 | 2,162.5 | 345.46× faster |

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

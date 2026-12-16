# nvarray full benchmark (arm64, windows)

**2026-12-16 01:20 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1988/1997**
Median nvarray vs NumPy: **2.44× faster** · Average nvarray vs NumPy: **4.14× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| asarray **NumPy wins** | 1,024 elements | 76.5 | 82.0 | 1.07× slower |
| asarray **NumPy wins** | 3 elements | 78.0 | 81.5 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 77.0 | 80.0 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 77.0 | 79.5 | 1.03× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 51.1 | 51.7 | 1.01× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 51.1 | 51.4 | 1.01× slower |
| Arguments: array copy | 8 × 3, float64 | 100.0 | 100.0 | same speed |
| Arguments: asarray copy | 8 × 3, float64 | 100.0 | 100.0 | same speed |
| Arguments: asarray copy | 512 × 3, float64 | 100.0 | 100.0 | same speed |
| Array method: tobytes | 1,024 elements | 197.9 | 194.4 | 1.02× faster |
| Array method: tolist | 3 elements | 101.2 | 98.3 | 1.03× faster |
| Array method: tobytes | 3 elements | 81.1 | 78.5 | 1.03× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,500.0 | 4,190.0 | 1.07× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 56,054.5 | 51,943.0 | 1.08× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 1,100.0 | 1.09× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,348.2 | 1,229.6 | 1.10× faster |
| Arguments: array copy | 512 × 3, float64 | 110.0 | 100.0 | 1.10× faster |
| Arguments: astype copy | 512 × 3, float64 | 110.0 | 100.0 | 1.10× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 111.5 | 100.5 | 1.11× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 50,634.5 | 45,331.0 | 1.12× faster |
| Output reuse: left shift | 512 × 3, int64 | 660.0 | 585.0 | 1.13× faster |
| Array method: tolist.rows | 3 × 3 float64 | 157.0 | 138.0 | 1.14× faster |
| Array protocol: reversed | 3 int64 elements | 212.8 | 186.5 | 1.14× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 2,100.0 | 1.14× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 2,000.0 | 1.15× faster |
| Array method: transpose | 3 elements | 170.0 | 147.5 | 1.15× faster |
| Output reuse: right shift | 512 × 3, int64 | 670.0 | 580.0 | 1.16× faster |
| Array method: tolist | 1,024 elements | 11,641.0 | 10,045.0 | 1.16× faster |
| Array method: transpose | 1,024 elements | 170.0 | 146.5 | 1.16× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,000.0 | 1,700.0 | 1.18× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,070.0 | 2,600.0 | 1.18× faster |
| ceil | 1,024 elements | 412.2 | 347.9 | 1.18× faster |
| integer mod | 1,024 elements, int64 | 1,393.2 | 1,170.9 | 1.19× faster |
| integer remainder | 1,024 elements, int64 | 1,395.4 | 1,171.6 | 1.19× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,275.0 | 2,725.0 | 1.20× faster |
| hypot | 1,024 elements | 3,030.5 | 2,517.5 | 1.20× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,900.0 | 1.21× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,150.0 | 950.0 | 1.21× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 4,000.0 | 3,300.0 | 1.21× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,404.1 | 1,154.7 | 1.22× faster |
| Arguments: astype copy | 8 × 3, float64 | 110.0 | 90.0 | 1.22× faster |
| Output reuse: floor | 512 × 3, float64 | 440.0 | 360.0 | 1.22× faster |
| integer negative | 1,024 elements, int64 | 407.5 | 328.2 | 1.24× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 4,000.0 | 3,200.0 | 1.25× faster |
| Array method: prod | 1,024 elements | 1,677.5 | 1,337.5 | 1.25× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 2,150.0 | 1.26× faster |
| pow | 3 elements | 267.8 | 212.3 | 1.26× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,400.0 | 1,900.0 | 1.26× faster |
| Array method: reshape | 1,024 elements | 141.8 | 112.1 | 1.26× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,563.5 | 1,232.1 | 1.27× faster |
| power | 3 elements | 269.3 | 211.3 | 1.27× faster |
| integer absolute | 1,024 elements, int64 | 416.0 | 325.4 | 1.28× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 51,592.0 | 40,340.0 | 1.28× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,830.0 | 4,550.0 | 1.28× faster |
| integer abs | 1,024 elements, int64 | 417.8 | 325.1 | 1.29× faster |
| true divide | 1,024 elements | 482.2 | 373.8 | 1.29× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,700.0 | 1.29× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,850.0 | 4,520.0 | 1.29× faster |
| zeros | 1,024 elements | 229.0 | 176.8 | 1.30× faster |
| Arguments: fromiter count | 512 Python integers | 7,020.0 | 5,400.0 | 1.30× faster |
| Output reuse: degrees | 8 × 3, float64 | 260.0 | 200.0 | 1.30× faster |
| fromiter | 1,024 elements | 13,600.5 | 10,445.5 | 1.30× faster |
| right shift | 1,024 elements | 519.0 | 397.9 | 1.30× faster |
| Output reuse: sqrt | 512 × 3, float64 | 770.0 | 590.0 | 1.31× faster |
| divide | 1,024 elements | 480.9 | 368.3 | 1.31× faster |
| frombuffer.writable | 1,024 elements | 158.0 | 121.0 | 1.31× faster |
| integer operator.negative | 1,024 elements, int64 | 418.4 | 320.2 | 1.31× faster |
| frombuffer.writable | 3 elements | 157.5 | 120.5 | 1.31× faster |
| left shift | 1,024 elements | 497.5 | 380.6 | 1.31× faster |
| Array method: ravel | 1,024 elements | 102.7 | 78.4 | 1.31× faster |
| Array method: ravel | 3 elements | 102.6 | 78.3 | 1.31× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 47,067.5 | 35,803.0 | 1.31× faster |
| integer add | 1,024 elements, int64 | 471.0 | 358.1 | 1.32× faster |
| operator.divmod | 1,024 elements | 1,915.9 | 1,455.4 | 1.32× faster |
| Output reuse: sign | 512 × 3, float64 | 990.0 | 750.0 | 1.32× faster |
| fmin | 1,024 elements | 523.0 | 396.0 | 1.32× faster |
| Output reuse: logical not | 512 × 3, float64 | 820.0 | 620.0 | 1.32× faster |
| add | 3 elements | 250.2 | 188.8 | 1.33× faster |
| bincount | 1,024 elements | 1,545.0 | 1,165.5 | 1.33× faster |
| fmax | 1,024 elements | 526.0 | 396.5 | 1.33× faster |
| subtract | 3 elements | 248.6 | 187.0 | 1.33× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,343.1 | 1,010.2 | 1.33× faster |
| integer divmod | 1,024 elements, int64 | 1,916.5 | 1,439.0 | 1.33× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 600.0 | 1.33× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 400.0 | 300.0 | 1.33× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 1,800.0 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 400.0 | 300.0 | 1.33× faster |
| mod | 3 elements | 270.4 | 202.3 | 1.34× faster |
| fmin.different | 1,024 elements | 495.5 | 370.5 | 1.34× faster |
| float64 | scalar 3 | 105.0 | 78.5 | 1.34× faster |
| multiply | 3 elements | 249.5 | 186.5 | 1.34× faster |
| remainder | 3 elements | 271.3 | 202.7 | 1.34× faster |
| float64 | scalar 1,024 | 105.5 | 78.5 | 1.34× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 310.0 | 230.0 | 1.35× faster |
| integer operator.absolute | 1,024 elements, int64 | 429.0 | 316.4 | 1.36× faster |
| integer minimum | 1,024 elements, int64 | 505.8 | 370.0 | 1.37× faster |
| frombuffer | 3 elements | 165.5 | 121.0 | 1.37× faster |
| operator.right shift | 1,024 elements | 531.1 | 387.0 | 1.37× faster |
| nvarray | 3 elements | 120.0 | 87.4 | 1.37× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,200.0 | 1,600.0 | 1.38× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,200.0 | 1,600.0 | 1.38× faster |
| Output reuse: trunc | 512 × 3, float64 | 440.0 | 320.0 | 1.38× faster |
| operator.left shift | 1,024 elements | 508.7 | 369.7 | 1.38× faster |
| zeros | 3 elements | 119.6 | 86.9 | 1.38× faster |
| integer maximum | 1,024 elements, int64 | 506.8 | 368.1 | 1.38× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,670.0 | 11,370.0 | 1.38× faster |
| iterable | 3 elements | 110.5 | 80.0 | 1.38× faster |
| iterable | 1,024 elements | 110.5 | 80.0 | 1.38× faster |
| integer floor divide | 1,024 elements, int64 | 1,395.0 | 1,009.4 | 1.38× faster |
| Arguments: bincount weights | 512 elements | 1,055.0 | 760.0 | 1.39× faster |
| isnan | 1,024 elements | 428.5 | 307.5 | 1.39× faster |
| frombuffer | 1,024 elements | 166.0 | 119.0 | 1.39× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,900.0 | 11,390.0 | 1.40× faster |
| isinf | 1,024 elements | 433.5 | 310.0 | 1.40× faster |
| integer operator.add | 1,024 elements, int64 | 477.6 | 340.0 | 1.40× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,695.0 | 11,170.0 | 1.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,550.0 | 1,100.0 | 1.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,550.0 | 1,100.0 | 1.41× faster |
| Arguments: fromiter count | 8 Python integers | 480.0 | 340.0 | 1.41× faster |
| maximum | 1,024 elements | 486.0 | 344.0 | 1.41× faster |
| operator.floordiv | 1,024 elements | 1,409.7 | 997.2 | 1.41× faster |
| minimum | 1,024 elements | 487.5 | 344.4 | 1.42× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,550.0 | 1.42× faster |
| Output reuse: divmod | 8 × 3, float64 | 895.0 | 630.0 | 1.42× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,700.0 | 2,600.0 | 1.42× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,700.0 | 2,600.0 | 1.42× faster |
| empty | 3 elements | 119.9 | 84.1 | 1.43× faster |
| Output reuse: stack | 512 × 3, float64 | 4,475.0 | 3,120.0 | 1.43× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 2,300.0 | 1.43× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,300.0 | 1,600.0 | 1.44× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,500.0 | 1.44× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,450.0 | 1,700.0 | 1.44× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,900.0 | 2,700.0 | 1.44× faster |
| Arguments: empty like shape | 8 × 3, float64 | 260.0 | 180.0 | 1.44× faster |
| nvarray | 1,024 elements | 229.7 | 159.0 | 1.44× faster |
| integer not equal | 1,024 elements, int64 | 464.7 | 320.0 | 1.45× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 1,650.0 | 1.45× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,650.0 | 2,500.0 | 1.46× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 2,050.0 | 1.46× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,216.1 | 1,509.1 | 1.47× faster |
| Output reuse: square | 8 × 3, float64 | 250.0 | 170.0 | 1.47× faster |
| Output reuse: logical not | 8 × 3, float64 | 265.0 | 180.0 | 1.47× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 2,100.0 | 1.48× faster |
| Array method: reshape | 3 elements | 142.0 | 95.5 | 1.49× faster |
| concatenate | 3 elements | 407.0 | 273.0 | 1.49× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,400.0 | 1,600.0 | 1.50× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,400.0 | 1,600.0 | 1.50× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 500.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 400.0 | 1.50× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 450.0 | 300.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 2,200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 300.0 | 200.0 | 1.50× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 450.0 | 300.0 | 1.50× faster |
| Output reuse: ceil | 512 × 3, float64 | 450.0 | 300.0 | 1.50× faster |
| Output reuse: square | 512 × 3, float64 | 450.0 | 300.0 | 1.50× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,280.0 | 1,515.0 | 1.50× faster |
| floor divide | 3 elements | 270.4 | 179.2 | 1.51× faster |
| divide | 3 elements | 243.1 | 161.1 | 1.51× faster |
| true divide | 3 elements | 243.3 | 161.0 | 1.51× faster |
| square | 3 elements | 252.5 | 167.0 | 1.51× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 440.0 | 290.0 | 1.52× faster |
| Output reuse: rint | 512 × 3, float64 | 440.0 | 290.0 | 1.52× faster |
| trunc | 3 elements | 256.0 | 168.5 | 1.52× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 2,100.0 | 1.52× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 2,100.0 | 1.52× faster |
| Output reuse: log2 | 8 × 3, float64 | 305.0 | 200.0 | 1.53× faster |
| Output reuse: exp | 8 × 3, float64 | 290.0 | 190.0 | 1.53× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,600.0 | 1,700.0 | 1.53× faster |
| Output reuse: radians | 8 × 3, float64 | 260.0 | 170.0 | 1.53× faster |
| 3D vector component-wise multiplication | pre-existing rows | 261.6 | 171.0 | 1.53× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,050.0 | 1,340.0 | 1.53× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,010.0 | 660.0 | 1.53× faster |
| copysign | 3 elements | 272.0 | 177.5 | 1.53× faster |
| integer less | 1,024 elements, int64 | 433.3 | 282.6 | 1.53× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 1,500.0 | 1.53× faster |
| 3D vector subtraction | pre-existing rows | 262.4 | 171.1 | 1.53× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 445.0 | 290.0 | 1.53× faster |
| integer less equal | 1,024 elements, int64 | 433.1 | 282.0 | 1.54× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,210.0 | 1,435.0 | 1.54× faster |
| interp.periodic | 1,024 elements | 25,311.0 | 16,433.5 | 1.54× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,990.0 | 2,590.0 | 1.54× faster |
| floor | 1,024 elements | 413.7 | 268.4 | 1.54× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,800.0 | 8,300.0 | 1.54× faster |
| 2D vector component-wise multiplication | pre-existing rows | 260.7 | 168.9 | 1.54× faster |
| in-place floor divide | 1,024 elements | 1,700.0 | 1,100.0 | 1.55× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,250.0 | 2,100.0 | 1.55× faster |
| empty | 1,024 elements | 141.2 | 91.2 | 1.55× faster |
| 3D vector addition | pre-existing rows | 262.3 | 169.3 | 1.55× faster |
| integer greater | 1,024 elements, int64 | 437.8 | 281.9 | 1.55× faster |
| var | 1,024 elements | 5,456.5 | 3,513.0 | 1.55× faster |
| ndim | 1,024 elements | 153.0 | 98.5 | 1.55× faster |
| sin out | 8 elements | 280.0 | 180.0 | 1.56× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,350.0 | 1.56× faster |
| ndim | 3 elements | 154.0 | 99.0 | 1.56× faster |
| fromiter | 3 elements | 389.0 | 250.0 | 1.56× faster |
| integer greater equal | 1,024 elements, int64 | 438.7 | 281.4 | 1.56× faster |
| absolute | 1,024 elements | 411.3 | 263.8 | 1.56× faster |
| Output reuse: signbit | 512 × 3, float64 | 390.0 | 250.0 | 1.56× faster |
| negative | 1,024 elements | 413.4 | 264.7 | 1.56× faster |
| Output reuse: trunc | 8 × 3, float64 | 250.0 | 160.0 | 1.56× faster |
| integer equal | 1,024 elements, int64 | 441.4 | 282.3 | 1.56× faster |
| 2D vector addition | pre-existing rows | 261.1 | 166.7 | 1.57× faster |
| Arguments: empty like shape | 512 × 3, float64 | 290.0 | 185.0 | 1.57× faster |
| array | 3 elements | 220.9 | 140.8 | 1.57× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,350.0 | 8,500.0 | 1.57× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D vector subtraction | pre-existing rows | 265.9 | 168.9 | 1.57× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,600.0 | 8,000.0 | 1.58× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,600.0 | 8,000.0 | 1.58× faster |
| abs | 1,024 elements | 415.0 | 263.2 | 1.58× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,785.8 | 2,400.0 | 1.58× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,100.0 | 8,300.0 | 1.58× faster |
| pow | 1,024 elements | 6,829.3 | 4,320.0 | 1.58× faster |
| sqrt | 1,024 elements | 611.2 | 386.2 | 1.58× faster |
| integer operator.not equal | 1,024 elements, int64 | 480.7 | 303.7 | 1.58× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 950.0 | 600.0 | 1.58× faster |
| power | 1,024 elements | 6,828.2 | 4,311.5 | 1.58× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 13,150.0 | 8,300.0 | 1.58× faster |
| around.decimals | 1,024 elements | 2,096.0 | 1,321.5 | 1.59× faster |
| var | 3 elements | 4,579.5 | 2,884.5 | 1.59× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 13,100.0 | 8,250.0 | 1.59× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,700.0 | 1.59× faster |
| where(condition): 1d | 8 elements | 270.0 | 170.0 | 1.59× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 13,200.0 | 8,300.0 | 1.59× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 660.0 | 415.0 | 1.59× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,500.0 | 8,450.0 | 1.60× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,200.0 | 2,000.0 | 1.60× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| Output reuse: expm1 | 8 × 3, float64 | 320.0 | 200.0 | 1.60× faster |
| vecdot | 1,024 elements | 885.0 | 551.5 | 1.60× faster |
| squeeze | 1 × 3 | 246.5 | 153.5 | 1.61× faster |
| sqrt out | 512 elements | 450.0 | 280.0 | 1.61× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 660.0 | 410.0 | 1.61× faster |
| fabs | 3 elements | 257.0 | 159.5 | 1.61× faster |
| round.decimals | 1,024 elements | 2,134.5 | 1,323.5 | 1.61× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,300.0 | 1.62× faster |
| add | 1,024 elements | 476.6 | 293.8 | 1.62× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,600.0 | 1,600.0 | 1.62× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,200.0 | 1,350.0 | 1.63× faster |
| Output reuse: log | 8 × 3, float64 | 310.0 | 190.0 | 1.63× faster |
| subtract | 1,024 elements | 478.3 | 293.1 | 1.63× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 670.0 | 410.0 | 1.63× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,750.0 | 7,800.0 | 1.63× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,000.0 | 7,950.0 | 1.64× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 2,200.0 | 1.64× faster |
| Arguments: transpose axes | 8 × 3, float64 | 360.0 | 220.0 | 1.64× faster |
| Arguments: transpose axes | 512 × 3, float64 | 360.0 | 220.0 | 1.64× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,300.0 | 8,100.0 | 1.64× faster |
| fmax | 3 elements | 282.5 | 172.0 | 1.64× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,900.0 | 7,850.0 | 1.64× faster |
| prod | 1,024 elements | 2,163.0 | 1,316.0 | 1.64× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,800.0 | 1,700.0 | 1.65× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 330.0 | 200.0 | 1.65× faster |
| Output reuse: arctan | 8 × 3, float64 | 330.0 | 200.0 | 1.65× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,300.0 | 8,050.0 | 1.65× faster |
| Output reuse: round | 512 × 3, float64 | 860.0 | 520.0 | 1.65× faster |
| fmin | 3 elements | 284.0 | 171.5 | 1.66× faster |
| integer operator.less equal | 1,024 elements, int64 | 443.0 | 267.4 | 1.66× faster |
| Output reuse: minimum | 512 × 3, float64 | 895.0 | 540.0 | 1.66× faster |
| multiply | 1,024 elements | 484.5 | 292.1 | 1.66× faster |
| Output reuse: clip | 512 × 3, float64 | 2,230.0 | 1,340.0 | 1.66× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,800.0 | 1.67× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 1,800.0 | 1.67× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 450.0 | 1.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 600.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 500.0 | 300.0 | 1.67× faster |
| in-place floor divide | 3 elements | 500.0 | 300.0 | 1.67× faster |
| Arguments: take clip | 8 × 3, float64 | 700.0 | 420.0 | 1.67× faster |
| Output reuse: maximum | 512 × 3, float64 | 900.0 | 540.0 | 1.67× faster |
| empty like | 3 elements | 205.5 | 123.0 | 1.67× faster |
| integer operator.greater equal | 1,024 elements, int64 | 447.2 | 267.0 | 1.67× faster |
| integer operator.greater | 1,024 elements, int64 | 447.4 | 266.8 | 1.68× faster |
| arange | 1,024 elements | 446.1 | 266.0 | 1.68× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,350.0 | 1,400.0 | 1.68× faster |
| atleast 1d | 1,024 elements | 227.0 | 135.0 | 1.68× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,050.0 | 3,000.0 | 1.68× faster |
| trunc | 1,024 elements | 449.0 | 266.5 | 1.68× faster |
| integer operator.equal | 1,024 elements, int64 | 450.1 | 267.1 | 1.69× faster |
| sinh | 3 elements | 254.5 | 151.0 | 1.69× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.0 | 1,600.0 | 1.69× faster |
| atleast 1d | 3 elements | 229.0 | 135.5 | 1.69× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,550.0 | 2,100.0 | 1.69× faster |
| logical not | 1,024 elements | 667.6 | 394.7 | 1.69× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,300.0 | 1.69× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,300.0 | 1.69× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,100.0 | 650.0 | 1.69× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,330.0 | 785.0 | 1.69× faster |
| integer operator.less | 1,024 elements, int64 | 457.5 | 269.8 | 1.70× faster |
| flip | 3 elements | 340.5 | 200.5 | 1.70× faster |
| Array method: flatten | 3 elements | 164.5 | 96.8 | 1.70× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,550.0 | 1,500.0 | 1.70× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 850.0 | 500.0 | 1.70× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,360.0 | 800.0 | 1.70× faster |
| Output reuse: divide | 512 × 3, float64 | 680.0 | 400.0 | 1.70× faster |
| rint | 3 elements | 250.0 | 147.0 | 1.70× faster |
| Array method: copy | 3 elements | 163.9 | 96.3 | 1.70× faster |
| ones | 1,024 elements | 711.0 | 417.4 | 1.70× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,350.0 | 1.70× faster |
| integer floor divide | 3 elements, int64 | 247.2 | 144.8 | 1.71× faster |
| Arguments: searchsorted right | 512 elements | 650.0 | 380.0 | 1.71× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,250.0 | 730.0 | 1.71× faster |
| Output reuse: sinh | 8 × 3, float64 | 360.0 | 210.0 | 1.71× faster |
| where(condition): 2d | 8 × 2 | 430.0 | 250.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 1,800.0 | 1.72× faster |
| Output reuse: take | 8 × 3, float64 | 1,000.0 | 580.0 | 1.72× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,500.0 | 1.73× faster |
| square | 1,024 elements | 438.0 | 252.5 | 1.73× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,635.0 | 17,080.0 | 1.74× faster |
| logical xor | 3 elements | 249.7 | 143.2 | 1.74× faster |
| isfinite | 1,024 elements | 420.0 | 240.5 | 1.75× faster |
| diagonal | 1 × 3 | 456.5 | 261.0 | 1.75× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,600.0 | 1.75× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,540.0 | 880.0 | 1.75× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 700.0 | 400.0 | 1.75× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 700.0 | 400.0 | 1.75× faster |
| in-place left shift | 1,024 elements | 700.0 | 400.0 | 1.75× faster |
| in-place right shift | 1,024 elements | 700.0 | 400.0 | 1.75× faster |
| Output reuse: arcsin | 8 × 3, float64 | 350.0 | 200.0 | 1.75× faster |
| fmin.different | 3 elements | 257.5 | 147.0 | 1.75× faster |
| arcsinh | 3 elements | 271.0 | 154.5 | 1.75× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,300.0 | 5,300.0 | 1.75× faster |
| flip | 1,024 elements | 350.5 | 199.5 | 1.76× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,200.0 | 5,800.0 | 1.76× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,100.0 | 2,900.0 | 1.76× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,500.0 | 5,400.0 | 1.76× faster |
| expm1 | 3 elements | 256.0 | 145.5 | 1.76× faster |
| Output reuse: left shift | 8 × 3, int64 | 440.0 | 250.0 | 1.76× faster |
| Output reuse: right shift | 8 × 3, int64 | 440.0 | 250.0 | 1.76× faster |
| Output reuse: amax | 512 × 3, float64 | 9,290.0 | 5,270.0 | 1.76× faster |
| size | 3 elements | 182.5 | 103.5 | 1.76× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,000.0 | 1,700.0 | 1.76× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,000.0 | 1,700.0 | 1.76× faster |
| Output reuse: floor divide | 8 × 3, float64 | 600.0 | 340.0 | 1.76× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,700.0 | 6,050.0 | 1.77× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| isfinite | 3 elements | 250.5 | 141.5 | 1.77× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,290.0 | 17,070.0 | 1.77× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,300.0 | 5,800.0 | 1.78× faster |
| Output reuse: tan | 512 × 3, float64 | 4,565.0 | 2,570.0 | 1.78× faster |
| integer remainder | 3 elements, int64 | 248.0 | 139.6 | 1.78× faster |
| integer power | 3 elements, int64 | 247.5 | 139.3 | 1.78× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 450.0 | 1.78× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 450.0 | 1.78× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 450.0 | 1.78× faster |
| integer pow | 3 elements, int64 | 247.6 | 139.2 | 1.78× faster |
| Array protocol: unpickle | 3 int64 elements | 1,946.3 | 1,094.1 | 1.78× faster |
| diagonal | 32 × 32 | 462.0 | 259.5 | 1.78× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 900.0 | 505.0 | 1.78× faster |
| integer mod | 3 elements, int64 | 248.7 | 139.4 | 1.78× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,400.0 | 1.79× faster |
| size | 1,024 elements | 184.0 | 103.0 | 1.79× faster |
| arctan | 3 elements | 265.0 | 148.0 | 1.79× faster |
| Output reuse: less equal | 512 × 3, float64 | 770.0 | 430.0 | 1.79× faster |
| integer less equal | 3 elements, int64 | 248.5 | 138.4 | 1.80× faster |
| integer greater equal | 3 elements, int64 | 250.1 | 139.0 | 1.80× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,800.0 | 6,000.0 | 1.80× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 500.0 | 1.80× faster |
| Arguments: take wrap | 8 × 3, float64 | 720.0 | 400.0 | 1.80× faster |
| Output reuse: log1p | 8 × 3, float64 | 360.0 | 200.0 | 1.80× faster |
| Output reuse: abs | 512 × 3, float64 | 450.0 | 250.0 | 1.80× faster |
| Output reuse: negative | 512 × 3, float64 | 450.0 | 250.0 | 1.80× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,860.0 | 8,800.0 | 1.80× faster |
| log1p | 3 elements | 263.5 | 146.0 | 1.80× faster |
| logical or | 3 elements | 254.1 | 140.6 | 1.81× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,350.0 | 1,300.0 | 1.81× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,350.0 | 1,300.0 | 1.81× faster |
| integer less | 3 elements, int64 | 252.8 | 139.7 | 1.81× faster |
| integer equal | 3 elements, int64 | 251.2 | 138.8 | 1.81× faster |
| integer greater | 3 elements, int64 | 251.0 | 138.6 | 1.81× faster |
| arcsin | 3 elements | 265.5 | 146.5 | 1.81× faster |
| log10 | 3 elements | 266.5 | 147.0 | 1.81× faster |
| 3D vector component-wise division | pre-existing rows | 258.0 | 141.8 | 1.82× faster |
| integer not equal | 3 elements, int64 | 252.2 | 138.6 | 1.82× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,550.0 | 1,400.0 | 1.82× faster |
| not equal | 3 elements | 254.3 | 139.3 | 1.83× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,200.0 | 2,300.0 | 1.83× faster |
| less | 3 elements | 255.7 | 139.8 | 1.83× faster |
| full | 1,024 elements | 661.5 | 361.5 | 1.83× faster |
| concatenate | 1,024 elements | 843.0 | 460.0 | 1.83× faster |
| less equal | 3 elements | 255.9 | 139.6 | 1.83× faster |
| not equal | 1,024 elements | 583.9 | 318.5 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,100.0 | 600.0 | 1.83× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| Output reuse: equal | 512 × 3, float64 | 770.0 | 420.0 | 1.83× faster |
| left shift | 3 elements | 249.9 | 136.3 | 1.83× faster |
| copysign | 1,024 elements | 712.5 | 388.5 | 1.83× faster |
| bitwise and | 1,024 elements | 467.8 | 255.0 | 1.83× faster |
| bitwise xor | 1,024 elements | 466.3 | 254.0 | 1.84× faster |
| Output reuse: invert | 512 × 3, int64 | 460.0 | 250.0 | 1.84× faster |
| rad2deg | 3 elements | 232.1 | 126.1 | 1.84× faster |
| integer add | 3 elements, int64 | 246.1 | 133.7 | 1.84× faster |
| bitwise or | 1,024 elements | 469.8 | 255.1 | 1.84× faster |
| Output reuse: log10 | 8 × 3, float64 | 350.0 | 190.0 | 1.84× faster |
| equal | 3 elements | 256.1 | 139.0 | 1.84× faster |
| right shift | 3 elements | 247.3 | 134.2 | 1.84× faster |
| Array method: astype | 3 elements | 202.9 | 110.1 | 1.84× faster |
| Output reuse: less | 512 × 3, float64 | 775.0 | 420.0 | 1.85× faster |
| sign | 1,024 elements | 946.8 | 513.1 | 1.85× faster |
| bincount | 3 elements | 269.5 | 146.0 | 1.85× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| sqrt out | 8 elements | 240.0 | 130.0 | 1.85× faster |
| Output reuse: sqrt | 8 × 3, float64 | 240.0 | 130.0 | 1.85× faster |
| Array method: copy | 1,024 elements | 334.6 | 181.2 | 1.85× faster |
| integer subtract | 1,024 elements, int64 | 463.2 | 250.4 | 1.85× faster |
| degrees | 3 elements | 233.1 | 126.0 | 1.85× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,350.0 | 1.85× faster |
| bitwise xor | 3 elements | 248.9 | 134.4 | 1.85× faster |
| deg2rad | 3 elements | 230.9 | 124.6 | 1.85× faster |
| bitwise and | 3 elements | 251.1 | 135.5 | 1.85× faster |
| log | 3 elements | 259.5 | 140.0 | 1.85× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 760.0 | 410.0 | 1.85× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,520.0 | 820.0 | 1.85× faster |
| 2D vector component-wise division | pre-existing rows | 258.0 | 139.1 | 1.85× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 650.0 | 350.0 | 1.86× faster |
| Output reuse: abs | 8 × 3, float64 | 260.0 | 140.0 | 1.86× faster |
| Output reuse: sign | 8 × 3, float64 | 260.0 | 140.0 | 1.86× faster |
| Output reuse: not equal | 512 × 3, float64 | 780.0 | 420.0 | 1.86× faster |
| Output reuse: greater equal | 512 × 3, float64 | 780.0 | 420.0 | 1.86× faster |
| greater equal | 3 elements | 258.9 | 139.4 | 1.86× faster |
| Output reuse: greater | 512 × 3, float64 | 790.0 | 425.0 | 1.86× faster |
| exp | 3 elements | 257.5 | 138.5 | 1.86× faster |
| unique: return counts | 512 elements | 7,175.0 | 3,850.0 | 1.86× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,450.0 | 1,850.0 | 1.86× faster |
| bitwise or | 3 elements | 252.8 | 135.5 | 1.87× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 560.0 | 300.0 | 1.87× faster |
| log2 | 3 elements | 255.0 | 136.5 | 1.87× faster |
| arctan2 | 3 elements | 268.0 | 143.3 | 1.87× faster |
| integer multiply | 3 elements, int64 | 247.1 | 132.1 | 1.87× faster |
| Output reuse: amin | 512 × 3, float64 | 9,315.0 | 4,970.0 | 1.87× faster |
| nanmax | 1,024 elements, finite/NaN | 1,730.5 | 923.0 | 1.87× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,600.0 | 1.88× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 750.0 | 400.0 | 1.88× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 400.0 | 1.88× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 400.0 | 1.88× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 400.0 | 1.88× faster |
| nanmin | 1,024 elements, finite/NaN | 1,734.5 | 924.5 | 1.88× faster |
| integer subtract | 3 elements, int64 | 247.1 | 131.5 | 1.88× faster |
| radians | 3 elements | 230.6 | 122.7 | 1.88× faster |
| Output reuse: invert | 8 × 3, int64 | 245.0 | 130.0 | 1.88× faster |
| signbit | 3 elements | 253.5 | 134.5 | 1.88× faster |
| Output reuse: isfinite | 512 × 3, float64 | 415.0 | 220.0 | 1.89× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,400.0 | 1,800.0 | 1.89× faster |
| greater | 3 elements | 263.6 | 139.3 | 1.89× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,650.0 | 1,400.0 | 1.89× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,900.0 | 1.89× faster |
| Arguments: bincount weights | 8 elements | 360.0 | 190.0 | 1.89× faster |
| Arguments: sort descending | 512 × 3, float64 | 8,345.0 | 4,390.0 | 1.90× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| Output reuse: isinf | 512 × 3, float64 | 420.0 | 220.0 | 1.91× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,150.0 | 600.0 | 1.92× faster |
| Arguments: astype dtype | 8 × 3, float64 | 230.0 | 120.0 | 1.92× faster |
| isnan | 3 elements | 256.0 | 133.5 | 1.92× faster |
| isscalar | 3 elements | 438.5 | 228.5 | 1.92× faster |
| integer divmod | 3 elements, int64 | 552.7 | 288.0 | 1.92× faster |
| Output reuse: power | 512 × 3, float64 | 10,125.0 | 5,270.0 | 1.92× faster |
| signbit | 1,024 elements | 403.5 | 210.0 | 1.92× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| Output reuse: negative | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| Output reuse: positive | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| Output reuse: floor | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| Output reuse: ceil | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| Output reuse: rint | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| Output reuse: isfinite | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| Output reuse: signbit | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| arange | 3 elements | 257.8 | 133.8 | 1.93× faster |
| divmod | 1,024 elements | 7,898.0 | 4,098.5 | 1.93× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,400.0 | 2,800.0 | 1.93× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| operator.divmod | 3 elements | 589.0 | 305.2 | 1.93× faster |
| Output reuse: concatenate | 8 × 3, float64 | 560.0 | 290.0 | 1.93× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,900.0 | 1,500.0 | 1.93× faster |
| isinf | 3 elements | 262.5 | 135.5 | 1.94× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,600.0 | 1.94× faster |
| Array method: flatten | 1,024 elements | 353.2 | 182.1 | 1.94× faster |
| Output reuse: tan | 8 × 3, float64 | 330.0 | 170.0 | 1.94× faster |
| operator.xor | 1,024 elements | 474.7 | 243.9 | 1.95× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,215.0 | 17,065.0 | 1.95× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 479.2 | 246.1 | 1.95× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,400.0 | 5,850.0 | 1.95× faster |
| logical and | 1,024 elements | 995.9 | 510.6 | 1.95× faster |
| Output reuse: isnan | 512 × 3, float64 | 430.0 | 220.0 | 1.95× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,720.0 | 1,900.0 | 1.96× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,550.0 | 1,300.0 | 1.96× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,500.0 | 2,800.0 | 1.96× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,500.0 | 2,800.0 | 1.96× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,500.0 | 2,800.0 | 1.96× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 480.1 | 244.4 | 1.96× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,200.0 | 5,700.0 | 1.96× faster |
| rint | 1,024 elements | 436.5 | 222.0 | 1.97× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,700.0 | 5,950.0 | 1.97× faster |
| logical and | 3 elements | 253.0 | 128.4 | 1.97× faster |
| ceil | 3 elements | 231.9 | 117.3 | 1.98× faster |
| unique | 1,024 elements | 12,359.0 | 6,248.1 | 1.98× faster |
| floor | 3 elements | 230.8 | 116.6 | 1.98× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 33,720.0 | 17,030.0 | 1.98× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,110.0 | 1,570.0 | 1.98× faster |
| operator.floordiv | 3 elements | 259.3 | 130.9 | 1.98× faster |
| integer pow | 1,024 elements, int64 | 1,289.0 | 650.4 | 1.98× faster |
| integer power | 1,024 elements, int64 | 1,289.9 | 650.5 | 1.98× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,360.0 | 1,190.0 | 1.98× faster |
| isscalar | 1,024 elements | 442.5 | 222.5 | 1.99× faster |
| hypot | 3 elements | 251.3 | 126.2 | 1.99× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 799.9 | 400.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 600.0 | 300.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,600.0 | 800.0 | 2.00× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,800.0 | 5,900.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 350.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 450.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 350.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 350.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 350.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 6,500.0 | 3,250.0 | 2.00× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,240.0 | 620.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 450.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,800.0 | 1,900.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,800.0 | 1,900.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 300.0 | 2.00× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 320.0 | 160.0 | 2.00× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 320.0 | 160.0 | 2.00× faster |
| Output reuse: cos | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: arccos | 8 × 3, float64 | 340.0 | 170.0 | 2.00× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 400.0 | 200.0 | 2.00× faster |
| Output reuse: copysign | 512 × 3, float64 | 960.0 | 480.0 | 2.00× faster |
| squeeze | 1 × 16 × 64 | 240.0 | 120.0 | 2.00× faster |
| Array protocol: pickle | 3 int64 elements | 3,123.4 | 1,560.3 | 2.00× faster |
| atleast 2d | 3 elements | 392.5 | 195.0 | 2.01× faster |
| integer operator.subtract | 1,024 elements, int64 | 475.7 | 235.4 | 2.02× faster |
| full like | 1,024 elements | 815.5 | 403.5 | 2.02× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,450.0 | 1,700.0 | 2.03× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,100.0 | 3,000.0 | 2.03× faster |
| floor divide | 1,024 elements | 7,501.9 | 3,686.2 | 2.04× faster |
| less equal | 1,024 elements | 579.7 | 284.7 | 2.04× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,650.0 | 1,300.0 | 2.04× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,650.0 | 1,300.0 | 2.04× faster |
| around.decimals | 3 elements | 1,456.5 | 714.0 | 2.04× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,200.0 | 5,000.0 | 2.04× faster |
| where | 1,024 elements | 1,101.1 | 539.0 | 2.04× faster |
| Output reuse: divmod | 512 × 3, float64 | 12,780.0 | 6,250.0 | 2.04× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,250.0 | 1,100.0 | 2.05× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,210.0 | 1,080.0 | 2.05× faster |
| Array method: min | 1,024 elements | 495.9 | 242.2 | 2.05× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 8,400.0 | 4,100.0 | 2.05× faster |
| integer operator.power | 1,024 elements, int64 | 1,302.0 | 635.1 | 2.05× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,550.0 | 2,700.0 | 2.06× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,550.0 | 2,700.0 | 2.06× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 6,800.0 | 3,300.0 | 2.06× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,100.0 | 4,900.0 | 2.06× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,600.0 | 2.06× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,600.0 | 2.06× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,700.0 | 4,700.0 | 2.06× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,700.0 | 4,700.0 | 2.06× faster |
| atleast 2d | 1,024 elements | 401.5 | 194.5 | 2.06× faster |
| less | 1,024 elements | 580.5 | 281.2 | 2.06× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 1,500.0 | 2.07× faster |
| Output reuse: add | 512 × 3, float64 | 620.0 | 300.0 | 2.07× faster |
| copy | 3 elements | 315.5 | 152.5 | 2.07× faster |
| Output reuse: vecdot | 8 × 3, float64 | 600.0 | 290.0 | 2.07× faster |
| linspace: dtype=float64 | 512 samples | 3,270.0 | 1,580.0 | 2.07× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 11,600.0 | 5,600.0 | 2.07× faster |
| operator.left shift | 3 elements | 259.5 | 125.2 | 2.07× faster |
| integer multiply | 1,024 elements, int64 | 765.3 | 369.0 | 2.07× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,600.0 | 2,700.0 | 2.07× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 8,300.0 | 4,000.0 | 2.08× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 810.0 | 390.0 | 2.08× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 810.0 | 390.0 | 2.08× faster |
| Output reuse: fabs | 8 × 3, float64 | 270.0 | 130.0 | 2.08× faster |
| Output reuse: power | 8 × 3, float64 | 540.0 | 260.0 | 2.08× faster |
| Output reuse: fmax | 512 × 3, float64 | 810.0 | 390.0 | 2.08× faster |
| greater | 1,024 elements | 582.7 | 280.5 | 2.08× faster |
| Array method: max | 1,024 elements | 497.0 | 239.2 | 2.08× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,180.0 | 3,935.0 | 2.08× faster |
| Output reuse: arccos | 512 × 3, float64 | 5,490.0 | 2,640.0 | 2.08× faster |
| Output reuse: isnan | 8 × 3, float64 | 260.0 | 125.0 | 2.08× faster |
| equal | 1,024 elements | 584.9 | 280.8 | 2.08× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,360.0 | 1,610.0 | 2.09× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,550.0 | 1,700.0 | 2.09× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,100.0 | 2.09× faster |
| greater equal | 1,024 elements | 587.6 | 281.0 | 2.09× faster |
| normalize | 1,024 elements | 1,892.9 | 904.9 | 2.09× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,650.0 | 2,700.0 | 2.09× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11,300.0 | 5,400.0 | 2.09× faster |
| arccos | 3 elements | 237.1 | 113.3 | 2.09× faster |
| operator.xor | 3 elements | 262.7 | 125.5 | 2.09× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,970.0 | 940.0 | 2.10× faster |
| round.decimals | 3 elements | 1,460.0 | 695.0 | 2.10× faster |
| integer operator.power | 3 elements, int64 | 259.3 | 123.4 | 2.10× faster |
| Output reuse: multiply | 512 × 3, float64 | 620.0 | 295.0 | 2.10× faster |
| shape | 3 elements | 165.0 | 78.5 | 2.10× faster |
| Output reuse: fmin | 512 × 3, float64 | 820.0 | 390.0 | 2.10× faster |
| repeat | 1,024 elements | 1,729.5 | 821.0 | 2.11× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 242.3 | 115.0 | 2.11× faster |
| where(condition): 1d | 512 elements | 1,140.0 | 540.0 | 2.11× faster |
| integer operator.remainder | 3 elements, int64 | 260.4 | 123.3 | 2.11× faster |
| shape | 1,024 elements | 166.0 | 78.5 | 2.11× faster |
| operator.right shift | 3 elements | 260.4 | 123.1 | 2.12× faster |
| ones like | 1,024 elements | 944.0 | 446.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,700.0 | 2.12× faster |
| result type | 3 elements | 143.3 | 67.6 | 2.12× faster |
| integer operator.bitwise or | 3 elements, int64 | 264.8 | 124.7 | 2.12× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 850.0 | 400.0 | 2.12× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 850.0 | 400.0 | 2.12× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 8,500.0 | 4,000.0 | 2.12× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 850.0 | 400.0 | 2.12× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 850.0 | 400.0 | 2.12× faster |
| integer operator.bitwise and | 3 elements, int64 | 264.6 | 124.5 | 2.13× faster |
| result type | 1,024 elements | 143.7 | 67.5 | 2.13× faster |
| cos | 3 elements | 233.8 | 109.8 | 2.13× faster |
| minimum | 3 elements | 253.5 | 119.0 | 2.13× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 1,500.0 | 2.13× faster |
| Output reuse: sin | 8 × 3, float64 | 320.0 | 150.0 | 2.13× faster |
| integer operator.less | 3 elements, int64 | 264.7 | 124.0 | 2.13× faster |
| copy | 1,024 elements | 512.0 | 239.5 | 2.14× faster |
| Output reuse: subtract | 512 × 3, float64 | 620.0 | 290.0 | 2.14× faster |
| Output reuse: exp | 512 × 3, float64 | 3,230.0 | 1,510.0 | 2.14× faster |
| integer operator.less equal | 3 elements, int64 | 263.1 | 122.9 | 2.14× faster |
| maximum | 3 elements | 253.7 | 118.5 | 2.14× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,400.0 | 2.14× faster |
| Output reuse: hypot | 8 × 3, float64 | 450.0 | 210.0 | 2.14× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,400.0 | 4,850.0 | 2.14× faster |
| integer operator.greater | 3 elements, int64 | 265.3 | 123.5 | 2.15× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 990.0 | 460.0 | 2.15× faster |
| tan | 1,024 elements | 3,701.1 | 1,718.9 | 2.15× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,800.0 | 1,300.0 | 2.15× faster |
| expm1 | 1,024 elements | 2,962.0 | 1,373.0 | 2.16× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 8,200.0 | 3,800.0 | 2.16× faster |
| integer operator.equal | 3 elements, int64 | 265.9 | 122.8 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 650.0 | 300.0 | 2.17× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,400.0 | 4,800.0 | 2.17× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 650.0 | 300.0 | 2.17× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 650.0 | 300.0 | 2.17× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 650.0 | 300.0 | 2.17× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 650.0 | 300.0 | 2.17× faster |
| Output reuse: isinf | 8 × 3, float64 | 260.0 | 120.0 | 2.17× faster |
| Output reuse: add | 8 × 3, float64 | 390.0 | 180.0 | 2.17× faster |
| integer operator.greater equal | 3 elements, int64 | 266.6 | 123.0 | 2.17× faster |
| linalg.norm | 1,024 elements | 1,202.5 | 553.2 | 2.17× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,000.0 | 4,600.0 | 2.17× faster |
| sin | 3 elements | 243.1 | 111.8 | 2.17× faster |
| integer operator.not equal | 3 elements, int64 | 267.4 | 122.9 | 2.18× faster |
| exp | 1,024 elements | 2,290.5 | 1,050.5 | 2.18× faster |
| tan | 3 elements | 237.9 | 109.1 | 2.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,600.0 | 1,650.0 | 2.18× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,100.0 | 2.18× faster |
| Output reuse: floor divide | 512 × 3, float64 | 12,500.0 | 5,720.0 | 2.19× faster |
| integer positive | 1,024 elements, int64 | 415.2 | 189.9 | 2.19× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,500.0 | 1,600.0 | 2.19× faster |
| invert | 3 elements | 230.8 | 105.5 | 2.19× faster |
| integer positive | 3 elements, int64 | 231.2 | 105.6 | 2.19× faster |
| integer operator.multiply | 1,024 elements, int64 | 772.8 | 352.5 | 2.19× faster |
| integer negative | 3 elements, int64 | 228.9 | 104.4 | 2.19× faster |
| Output reuse: subtract | 8 × 3, float64 | 395.0 | 180.0 | 2.19× faster |
| bitwise invert | 3 elements | 231.0 | 105.1 | 2.20× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 990.0 | 450.0 | 2.20× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,360.0 | 1,980.0 | 2.20× faster |
| bitwise not | 3 elements | 233.6 | 105.7 | 2.21× faster |
| integer absolute | 3 elements, int64 | 232.1 | 104.9 | 2.21× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,550.0 | 700.0 | 2.21× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 298.0 | 134.5 | 2.22× faster |
| positive | 3 elements | 233.6 | 105.4 | 2.22× faster |
| integer operator.multiply | 3 elements, int64 | 259.9 | 117.0 | 2.22× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 1,350.0 | 2.22× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,000.0 | 4,500.0 | 2.22× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,000.0 | 900.0 | 2.22× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,000.0 | 900.0 | 2.22× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,000.0 | 450.0 | 2.22× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,000.0 | 450.0 | 2.22× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,800.0 | 1,700.0 | 2.24× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 1,700.0 | 2.24× faster |
| Output reuse: divide | 8 × 3, float64 | 380.0 | 170.0 | 2.24× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,250.0 | 1,900.0 | 2.24× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,350.0 | 1,050.0 | 2.24× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,030.0 | 460.0 | 2.24× faster |
| integer operator.subtract | 3 elements, int64 | 260.7 | 116.4 | 2.24× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 1,250.0 | 2.24× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 560.0 | 250.0 | 2.24× faster |
| integer abs | 3 elements, int64 | 232.8 | 103.9 | 2.24× faster |
| integer operator.add | 3 elements, int64 | 260.4 | 116.1 | 2.24× faster |
| bitwise invert | 1,024 elements | 415.0 | 184.7 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 899.9 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 899.9 | 400.0 | 2.25× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 400.0 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,200.0 | 2.25× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,190.0 | 2,305.0 | 2.25× faster |
| arctan | 1,024 elements | 3,572.0 | 1,584.0 | 2.26× faster |
| bitwise not | 1,024 elements | 416.3 | 184.6 | 2.26× faster |
| invert | 1,024 elements | 416.9 | 184.7 | 2.26× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,050.0 | 1,350.0 | 2.26× faster |
| logical not | 3 elements | 236.8 | 104.6 | 2.26× faster |
| unravel index | 3 elements | 501.5 | 221.5 | 2.26× faster |
| Output reuse: cos | 512 × 3, float64 | 4,170.0 | 1,840.0 | 2.27× faster |
| Arguments: interp period | 512 elements | 10,690.0 | 4,710.0 | 2.27× faster |
| integer minimum | 3 elements, int64 | 247.6 | 109.0 | 2.27× faster |
| Output reuse: round | 8 × 3, float64 | 615.0 | 270.0 | 2.28× faster |
| sign | 3 elements | 237.8 | 104.3 | 2.28× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,400.0 | 2,800.0 | 2.29× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 700.0 | 2.29× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,600.0 | 700.0 | 2.29× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 700.0 | 2.29× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,600.0 | 700.0 | 2.29× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 700.0 | 2.29× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 350.0 | 2.29× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 350.0 | 2.29× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 350.0 | 2.29× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 350.0 | 2.29× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 350.0 | 2.29× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 350.0 | 2.29× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 390.0 | 170.0 | 2.29× faster |
| Output reuse: multiply | 8 × 3, float64 | 390.0 | 170.0 | 2.29× faster |
| cos | 1,024 elements | 2,830.5 | 1,233.3 | 2.30× faster |
| transpose | 1 × 3 | 280.0 | 122.0 | 2.30× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,500.0 | 6,750.0 | 2.30× faster |
| bool | scalar 1,024 | 178.0 | 77.5 | 2.30× faster |
| indices | 32 × 32 | 2,293.0 | 998.0 | 2.30× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,000.0 | 2.30× faster |
| linspace: retstep=True | 512 samples | 3,060.0 | 1,330.0 | 2.30× faster |
| integer maximum | 3 elements, int64 | 247.4 | 107.5 | 2.30× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,500.0 | 6,700.0 | 2.31× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,300.0 | 5,300.0 | 2.32× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,550.0 | 6,700.0 | 2.32× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,250.0 | 1,400.0 | 2.32× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 699.9 | 300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 700.0 | 300.0 | 2.33× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,200.0 | 1,800.0 | 2.33× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,100.0 | 900.0 | 2.33× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 700.0 | 300.0 | 2.33× faster |
| in-place power | 1,024 elements | 700.0 | 300.0 | 2.33× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 630.0 | 270.0 | 2.33× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,000.0 | 6,400.0 | 2.34× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,000.0 | 6,400.0 | 2.34× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 11,500.0 | 4,900.0 | 2.35× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,500.0 | 6,600.0 | 2.35× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,350.0 | 999.9 | 2.35× faster |
| count nonzero | 3 elements | 217.5 | 92.5 | 2.35× faster |
| Output reuse: fmax | 8 × 3, float64 | 400.0 | 170.0 | 2.35× faster |
| transpose | 16 × 64 | 285.0 | 121.0 | 2.36× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,100.0 | 6,400.0 | 2.36× faster |
| bool | scalar 3 | 183.0 | 77.5 | 2.36× faster |
| Array method: all | 1,024 elements | 1,130.9 | 477.5 | 2.37× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,350.0 | 2.37× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,150.0 | 4,700.0 | 2.37× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 5,100.0 | 2.37× faster |
| variable-count repeat | 8 elements, int64, reversed | 950.0 | 400.0 | 2.38× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,200.0 | 6,400.0 | 2.38× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 950.0 | 400.0 | 2.38× faster |
| integer operator.positive | 1,024 elements, int64 | 430.1 | 180.9 | 2.38× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,535.0 | 5,270.0 | 2.38× faster |
| arccos | 1,024 elements | 4,210.4 | 1,768.6 | 2.38× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 360.0 | 150.0 | 2.40× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,330.0 | 3,050.0 | 2.40× faster |
| 3D vector absolute value | pre-existing rows | 235.6 | 97.9 | 2.41× faster |
| Output reuse: sum | 512 × 3, float64 | 4,035.0 | 1,670.0 | 2.42× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,750.0 | 6,500.0 | 2.42× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,150.0 | 1,300.0 | 2.42× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,400.0 | 1,400.0 | 2.43× faster |
| linspace: dtype=bool | 512 samples | 3,740.0 | 1,540.0 | 2.43× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 850.0 | 350.0 | 2.43× faster |
| negative | 3 elements | 236.1 | 97.2 | 2.43× faster |
| 3D vector unary plus | pre-existing rows | 240.5 | 99.0 | 2.43× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,800.0 | 6,500.0 | 2.43× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,800.0 | 6,500.0 | 2.43× faster |
| sqrt | 3 elements | 229.1 | 94.0 | 2.44× faster |
| Output reuse: fmin | 8 × 3, float64 | 390.0 | 160.0 | 2.44× faster |
| 2D vector absolute value | pre-existing rows | 236.8 | 97.1 | 2.44× faster |
| arcsin | 1,024 elements | 4,207.0 | 1,725.0 | 2.44× faster |
| abs | 3 elements | 236.1 | 96.8 | 2.44× faster |
| Output reuse: remainder | 8 × 3, float64 | 610.0 | 250.0 | 2.44× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,270.0 | 930.0 | 2.44× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,500.0 | 6,350.0 | 2.44× faster |
| isclose | 1,024 elements | 10,523.5 | 4,306.0 | 2.44× faster |
| absolute | 3 elements | 236.6 | 96.8 | 2.44× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,100.0 | 450.0 | 2.44× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,160.0 | 2,520.0 | 2.44× faster |
| Arguments: index range | 512 × 3, float64 | 17,170.0 | 7,000.0 | 2.45× faster |
| 2D vector unary plus | pre-existing rows | 242.2 | 98.7 | 2.45× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,100.0 | 2.45× faster |
| Arguments: tobytes order | 8 × 3, float64 | 270.0 | 110.0 | 2.45× faster |
| frombuffer.offset | 1,024 elements | 325.5 | 132.5 | 2.46× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,400.0 | 2,600.0 | 2.46× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 1,500.0 | 2.47× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,800.0 | 6,400.0 | 2.47× faster |
| column stack | 1,024 elements | 2,263.5 | 916.5 | 2.47× faster |
| integer operator.positive | 3 elements, int64 | 242.9 | 98.1 | 2.48× faster |
| nonzero | 3 elements | 389.0 | 157.0 | 2.48× faster |
| remainder | 1,024 elements | 7,494.4 | 3,022.0 | 2.48× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,400.0 | 6,200.0 | 2.48× faster |
| Array method: max | 3 elements | 372.4 | 149.8 | 2.49× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,700.0 | 6,300.0 | 2.49× faster |
| mod | 1,024 elements | 7,528.9 | 3,020.2 | 2.49× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 999.9 | 400.0 | 2.50× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 750.0 | 300.0 | 2.50× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,000.0 | 800.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 500.0 | 200.0 | 2.50× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| in-place bitwise xor | 3 elements | 500.0 | 200.0 | 2.50× faster |
| in-place left shift | 3 elements | 500.0 | 200.0 | 2.50× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 400.0 | 160.0 | 2.50× faster |
| integer operator.invert | 1,024 elements, int64 | 433.0 | 172.9 | 2.50× faster |
| Array method: min | 3 elements | 373.2 | 148.9 | 2.51× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,300.0 | 6,100.0 | 2.51× faster |
| fliplr | 1,024 elements | 261.5 | 104.0 | 2.51× faster |
| linspace: dtype=int64 | 512 samples | 4,075.0 | 1,620.0 | 2.52× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,400.0 | 1,350.0 | 2.52× faster |
| integer operator.invert | 3 elements, int64 | 243.6 | 96.6 | 2.52× faster |
| frombuffer.offset | 3 elements | 336.0 | 133.0 | 2.53× faster |
| logical xor | 1,024 elements | 907.0 | 358.9 | 2.53× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,100.0 | 3,600.0 | 2.53× faster |
| take | 1,024 elements | 2,447.0 | 966.5 | 2.53× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 1,500.0 | 2.53× faster |
| logical or | 1,024 elements | 996.4 | 392.4 | 2.54× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 9,400.0 | 3,700.0 | 2.54× faster |
| integer operator.negative | 3 elements, int64 | 247.3 | 96.9 | 2.55× faster |
| integer operator.absolute | 3 elements, int64 | 243.9 | 95.5 | 2.55× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 899.9 | 2.56× faster |
| fliplr | 3 elements | 266.0 | 104.0 | 2.56× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 700.0 | 2.57× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 700.0 | 2.57× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,450.0 | 2,500.0 | 2.58× faster |
| Output reuse: maximum | 8 × 3, float64 | 400.0 | 155.0 | 2.58× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,560.0 | 990.0 | 2.59× faster |
| linspace: array endpoints, axis=1 | 512 samples | 11,720.0 | 4,530.0 | 2.59× faster |
| reshape | 1,024 elements | 447.0 | 172.0 | 2.60× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,500.0 | 2,500.0 | 2.60× faster |
| Output reuse: minimum | 8 × 3, float64 | 390.0 | 150.0 | 2.60× faster |
| Output reuse: copysign | 8 × 3, float64 | 390.0 | 150.0 | 2.60× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,000.0 | 2,300.0 | 2.61× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,830.0 | 700.0 | 2.61× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,300.0 | 2.62× faster |
| Output reuse: sin | 512 × 3, float64 | 4,530.0 | 1,730.0 | 2.62× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| unravel index | 1,024 elements | 1,831.0 | 697.5 | 2.63× faster |
| sum method: out | 8 × 4 × 3, float64 | 975.0 | 370.0 | 2.64× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,600.0 | 2,500.0 | 2.64× faster |
| int64 | scalar 1,024 | 198.0 | 75.0 | 2.64× faster |
| int64 | scalar 3 | 197.5 | 74.5 | 2.65× faster |
| integer true divide | 1,024 elements, int64 | 1,673.2 | 629.7 | 2.66× faster |
| integer divide | 1,024 elements, int64 | 1,674.9 | 630.3 | 2.66× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 800.0 | 300.0 | 2.67× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 750.0 | 2.67× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,400.0 | 900.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 800.0 | 300.0 | 2.67× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 800.0 | 300.0 | 2.67× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 800.0 | 300.0 | 2.67× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 560.0 | 210.0 | 2.67× faster |
| Output reuse: less | 8 × 3, float64 | 400.0 | 150.0 | 2.67× faster |
| divmod | 3 elements | 576.4 | 215.7 | 2.67× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 14,700.0 | 5,500.0 | 2.67× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,100.0 | 4,150.0 | 2.67× faster |
| diag | 32 elements | 964.0 | 360.0 | 2.68× faster |
| Output reuse: sinh | 512 × 3, float64 | 7,150.0 | 2,670.0 | 2.68× faster |
| array equiv | 3 elements | 1,043.0 | 387.5 | 2.69× faster |
| Arguments: tobytes order | 512 × 3, float64 | 970.0 | 360.0 | 2.69× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 15,100.0 | 5,600.0 | 2.70× faster |
| sinh | 1,024 elements | 4,921.0 | 1,825.0 | 2.70× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,600.0 | 1,700.0 | 2.71× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,100.0 | 4,100.0 | 2.71× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,500.0 | 2,400.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 950.0 | 350.0 | 2.71× faster |
| Array method: prod | 3 elements | 440.0 | 161.5 | 2.72× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,000.0 | 2,200.0 | 2.73× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,000.0 | 2,200.0 | 2.73× faster |
| Array method: sum | 1,024 elements | 574.2 | 210.5 | 2.73× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,550.0 | 1,300.0 | 2.73× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 14,200.0 | 5,200.0 | 2.73× faster |
| Output reuse: less equal | 8 × 3, float64 | 410.0 | 150.0 | 2.73× faster |
| 2D vector addition | indexed row, tuple as right operand | 510.1 | 186.2 | 2.74× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 512.5 | 186.9 | 2.74× faster |
| 2D vector addition | indexed row, tuple as left operand | 508.3 | 185.0 | 2.75× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,650.0 | 600.0 | 2.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 550.0 | 200.0 | 2.75× faster |
| 3D vector negation | pre-existing rows | 251.7 | 91.5 | 2.75× faster |
| intp | scalar 1,024 | 206.5 | 75.0 | 2.75× faster |
| 2D vector negation | pre-existing rows | 250.5 | 90.8 | 2.76× faster |
| allclose | 1,024 elements | 11,651.0 | 4,221.5 | 2.76× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,900.0 | 2,500.0 | 2.76× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 512.9 | 185.8 | 2.76× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,700.0 | 1,700.0 | 2.76× faster |
| linspace: endpoint=False | 512 samples | 2,820.0 | 1,020.0 | 2.76× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,600.0 | 1,300.0 | 2.77× faster |
| matmul | 1,024 elements | 901.2 | 325.3 | 2.77× faster |
| Arguments: reshape copy | 512 × 3, float64 | 970.0 | 350.0 | 2.77× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,340.0 | 4,090.0 | 2.77× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,100.0 | 2,200.0 | 2.77× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,150.0 | 3,300.0 | 2.77× faster |
| intp | scalar 3 | 207.0 | 74.5 | 2.78× faster |
| array equal | 3 elements | 892.5 | 320.5 | 2.78× faster |
| Output reuse: equal | 8 × 3, float64 | 390.0 | 140.0 | 2.79× faster |
| Array method: any | 3 elements | 730.0 | 262.0 | 2.79× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,200.0 | 3,300.0 | 2.79× faster |
| diag | 3 elements | 729.5 | 261.0 | 2.80× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,200.0 | 1,500.0 | 2.80× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,200.0 | 1,500.0 | 2.80× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,000.0 | 2,500.0 | 2.80× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,000.0 | 5,000.0 | 2.80× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,709.7 | 609.8 | 2.80× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,240.0 | 4,720.0 | 2.81× faster |
| where(condition): 2d | 512 × 2 | 4,240.0 | 1,510.0 | 2.81× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,700.0 | 3,800.0 | 2.82× faster |
| Arguments: index range | 8 × 3, float64 | 1,240.0 | 440.0 | 2.82× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 509.1 | 180.4 | 2.82× faster |
| 3D vector addition | indexed row, tuple as right operand | 534.8 | 189.2 | 2.83× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 531.3 | 187.9 | 2.83× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,750.0 | 3,800.0 | 2.83× faster |
| array equiv | 1,024 elements | 1,493.0 | 527.5 | 2.83× faster |
| eye | 32 × 32 | 1,024.0 | 361.5 | 2.83× faster |
| variable-count repeat | 8 elements, int64, contiguous | 850.0 | 300.0 | 2.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 850.0 | 300.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 850.0 | 300.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 850.0 | 300.0 | 2.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 850.0 | 300.0 | 2.83× faster |
| Output reuse: clip | 8 × 3, float64 | 1,220.0 | 430.0 | 2.84× faster |
| Output reuse: var | 512 × 3, float64 | 13,175.0 | 4,640.0 | 2.84× faster |
| 3D vector addition | indexed row, tuple as left operand | 532.7 | 187.3 | 2.84× faster |
| squared distance | 1,024 elements | 1,361.7 | 478.2 | 2.85× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 536.3 | 188.3 | 2.85× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,000.0 | 2,100.0 | 2.86× faster |
| Output reuse: not equal | 8 × 3, float64 | 400.0 | 140.0 | 2.86× faster |
| Output reuse: greater equal | 8 × 3, float64 | 400.0 | 140.0 | 2.86× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 507.9 | 177.6 | 2.86× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 430.0 | 150.0 | 2.87× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 539.7 | 188.2 | 2.87× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,600.0 | 2,300.0 | 2.87× faster |
| eye | 2 × 2 | 728.0 | 253.0 | 2.88× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 536.0 | 186.2 | 2.88× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,480.0 | 1,550.0 | 2.89× faster |
| array equal | 1,024 elements | 1,333.5 | 461.0 | 2.89× faster |
| column stack | 3 elements | 1,241.5 | 429.0 | 2.89× faster |
| log2 | 1,024 elements | 3,114.0 | 1,076.0 | 2.89× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,950.0 | 2,400.0 | 2.90× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,800.0 | 2,000.0 | 2.90× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 530.3 | 182.8 | 2.90× faster |
| log | 1,024 elements | 3,134.0 | 1,080.0 | 2.90× faster |
| sort | 1,024 elements, non-monotonic, repeated | 11,483.0 | 3,949.5 | 2.91× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 525.2 | 180.3 | 2.91× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,700.0 | 2,300.0 | 2.91× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,700.0 | 2,300.0 | 2.91× faster |
| Output reuse: log | 512 × 3, float64 | 4,520.0 | 1,550.0 | 2.92× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,750.0 | 600.0 | 2.92× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,000.0 | 2,400.0 | 2.92× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 8,900.0 | 3,050.0 | 2.92× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,080.0 | 370.0 | 2.92× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,350.0 | 805.0 | 2.92× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 730.0 | 250.0 | 2.92× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 264.5 | 90.5 | 2.92× faster |
| sort | 3 elements, non-monotonic | 590.0 | 201.5 | 2.93× faster |
| Output reuse: greater | 8 × 3, float64 | 410.0 | 140.0 | 2.93× faster |
| reshape | 3 elements | 451.0 | 154.0 | 2.93× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,450.0 | 2,200.0 | 2.93× faster |
| Arguments: index tuple | 8 × 3, float64 | 910.0 | 310.0 | 2.94× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 558.7 | 190.1 | 2.94× faster |
| Array method: astype | 1,024 elements | 626.3 | 213.1 | 2.94× faster |
| random.rand | 1,024 elements | 3,767.5 | 1,281.5 | 2.94× faster |
| clip | 1,024 elements | 1,910.9 | 649.8 | 2.94× faster |
| vstack | 1,024 elements | 1,886.0 | 640.5 | 2.94× faster |
| Output reuse: cumprod | 512 × 3, float64 | 3,980.0 | 1,350.0 | 2.95× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,285.0 | 775.0 | 2.95× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,900.0 | 2,000.0 | 2.95× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 915.0 | 310.0 | 2.95× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,060.0 | 2,390.0 | 2.95× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 556.8 | 188.4 | 2.96× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,835.0 | 620.0 | 2.96× faster |
| Arguments: var correction | 512 × 3, float64 | 13,330.0 | 4,500.0 | 2.96× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,600.0 | 540.0 | 2.96× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 8,900.0 | 3,000.0 | 2.97× faster |
| log1p | 1,024 elements | 4,857.5 | 1,637.0 | 2.97× faster |
| Arguments: index tuple | 512 × 3, float64 | 920.0 | 310.0 | 2.97× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,370.0 | 4,490.0 | 2.98× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,325.0 | 780.0 | 2.98× faster |
| outer | 1,024 elements | 7,241.5 | 2,416.0 | 3.00× faster |
| variable-count repeat | 8 elements, float64, contiguous | 900.0 | 300.0 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 600.0 | 200.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 500.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,200.0 | 400.0 | 3.00× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 750.0 | 250.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 800.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 600.0 | 200.0 | 3.00× faster |
| in-place power | 3 elements | 300.0 | 100.0 | 3.00× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,500.0 | 500.0 | 3.00× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,410.0 | 4,470.0 | 3.00× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,040.0 | 1,340.0 | 3.01× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,840.0 | 610.0 | 3.02× faster |
| arctan2 | 1,024 elements | 8,655.2 | 2,868.0 | 3.02× faster |
| 2D vector subtraction | existing row, tuple as left operand | 413.0 | 136.0 | 3.04× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 414.3 | 136.4 | 3.04× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 414.0 | 136.2 | 3.04× faster |
| trace | 32 × 32 | 722.0 | 237.5 | 3.04× faster |
| 2D vector subtraction | existing row, tuple as right operand | 415.4 | 136.5 | 3.04× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,100.0 | 2,000.0 | 3.05× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,290.0 | 750.0 | 3.05× faster |
| vstack | 3 elements | 1,330.0 | 435.0 | 3.06× faster |
| random.rand | 3 elements | 398.0 | 130.0 | 3.06× faster |
| isneginf | 1,024 elements | 1,273.0 | 415.5 | 3.06× faster |
| Output reuse: std | 512 × 3, float64 | 13,760.0 | 4,490.0 | 3.06× faster |
| trace | 1 × 3 | 691.5 | 225.5 | 3.07× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,600.0 | 1,500.0 | 3.07× faster |
| matmul | 3 elements | 475.1 | 154.9 | 3.07× faster |
| 2D vector addition | existing row, tuple as left operand | 415.8 | 134.8 | 3.08× faster |
| diff | 1,024 elements | 1,544.5 | 500.5 | 3.09× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D vector addition | existing row, tuple as right operand | 415.9 | 134.4 | 3.09× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,200.0 | 2,000.0 | 3.10× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,670.0 | 1,500.0 | 3.11× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,200.0 | 2,300.0 | 3.13× faster |
| Arguments: reshape copy | 8 × 3, float64 | 690.0 | 220.0 | 3.14× faster |
| Arguments: take clip | 512 × 3, float64 | 3,670.0 | 1,170.0 | 3.14× faster |
| Arguments: searchsorted right | 8 elements | 630.0 | 200.0 | 3.15× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,100.0 | 2,250.0 | 3.16× faster |
| 3D vector subtraction | existing row, tuple as right operand | 437.6 | 138.6 | 3.16× faster |
| Output reuse: positive | 512 × 3, float64 | 790.0 | 250.0 | 3.16× faster |
| 3D vector subtraction | existing row, tuple as left operand | 435.7 | 137.7 | 3.16× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,235.0 | 390.0 | 3.17× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,000.0 | 2,200.0 | 3.18× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,000.0 | 2,200.0 | 3.18× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,560.0 | 490.0 | 3.18× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 416.7 | 130.8 | 3.19× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 441.7 | 138.2 | 3.20× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,800.0 | 1,500.0 | 3.20× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 500.0 | 3.20× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 800.0 | 250.0 | 3.20× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 800.0 | 250.0 | 3.20× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 442.5 | 138.0 | 3.21× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,100.0 | 1,900.0 | 3.21× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,885.0 | 4,320.0 | 3.21× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,900.0 | 4,320.0 | 3.22× faster |
| random.uniform | 1,024 elements | 4,572.5 | 1,420.5 | 3.22× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 900.0 | 3.22× faster |
| Arguments: std correction | 512 × 3, float64 | 13,980.0 | 4,330.0 | 3.23× faster |
| operator.matmul | 1,024 elements | 935.0 | 288.5 | 3.24× faster |
| 3D vector addition | existing row, tuple as left operand | 443.7 | 136.9 | 3.24× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,410.0 | 1,360.0 | 3.24× faster |
| integer true divide | 3 elements, int64 | 522.0 | 160.9 | 3.24× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,300.0 | 400.0 | 3.25× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,850.0 | 1,800.0 | 3.25× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,885.0 | 580.0 | 3.25× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 434.9 | 133.1 | 3.27× faster |
| 3D vector addition | existing row, tuple as right operand | 445.7 | 136.4 | 3.27× faster |
| diff | 3 elements | 1,286.0 | 393.5 | 3.27× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 13,100.0 | 4,000.0 | 3.27× faster |
| determinant | 32 × 32 | 6,376.9 | 1,944.2 | 3.28× faster |
| linalg.det | 32 × 32 | 6,360.1 | 1,936.8 | 3.28× faster |
| integer divide | 3 elements, int64 | 530.2 | 161.2 | 3.29× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 13,200.0 | 4,000.0 | 3.30× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 20,300.0 | 6,150.0 | 3.30× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 419.4 | 126.4 | 3.32× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 441.5 | 132.7 | 3.33× faster |
| positive | 1,024 elements | 631.7 | 189.8 | 3.33× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 999.9 | 300.0 | 3.33× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 450.0 | 3.33× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,000.0 | 6,000.0 | 3.33× faster |
| in-place bitwise or | 3 elements | 500.0 | 150.0 | 3.33× faster |
| cumprod | 1,024 elements | 4,243.4 | 1,272.6 | 3.33× faster |
| Arguments: unique equal nan | 512 elements | 7,680.0 | 2,290.0 | 3.35× faster |
| count nonzero | 1,024 elements | 580.5 | 172.5 | 3.37× faster |
| stack | 1,024 elements | 1,775.2 | 527.1 | 3.37× faster |
| rollaxis | 16 × 64 | 505.5 | 150.0 | 3.37× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,350.0 | 400.0 | 3.38× faster |
| rollaxis | 1 × 3 | 510.5 | 151.0 | 3.38× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,760.0 | 520.0 | 3.38× faster |
| dot | 1,024 elements | 814.0 | 239.9 | 3.39× faster |
| Array protocol: iter | 3 int64 elements | 386.3 | 113.8 | 3.39× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 435.7 | 128.3 | 3.40× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,000.0 | 3.40× faster |
| in-place mod | 1,024 elements | 1,700.0 | 500.0 | 3.40× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 999.9 | 3.40× faster |
| broadcast arrays | 3 elements | 830.5 | 244.0 | 3.40× faster |
| ravel multi index | 3 elements | 616.5 | 181.0 | 3.41× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,200.0 | 2,700.0 | 3.41× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,200.0 | 2,700.0 | 3.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,100.0 | 1,200.0 | 3.42× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,760.0 | 515.0 | 3.42× faster |
| empty like | 1,024 elements | 405.0 | 118.5 | 3.42× faster |
| broadcast arrays | 1,024 elements | 832.0 | 243.0 | 3.42× faster |
| Output reuse: mean | 512 × 3, float64 | 5,250.0 | 1,530.0 | 3.43× faster |
| Output reuse: stack | 8 × 3, float64 | 1,600.0 | 465.0 | 3.44× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| identity | 32 × 32 | 1,349.0 | 391.5 | 3.45× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,690.0 | 490.0 | 3.45× faster |
| take | 3 elements | 617.5 | 179.0 | 3.45× faster |
| inner | 1,024 elements | 957.0 | 276.5 | 3.46× faster |
| meshgrid | two 32-element vectors | 6,955.5 | 2,007.0 | 3.47× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,110.0 | 320.0 | 3.47× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,900.0 | 1,700.0 | 3.47× faster |
| integer operator.matmul | 3 elements, int64 | 465.7 | 133.6 | 3.49× faster |
| flatnonzero | 3 elements | 754.0 | 216.0 | 3.49× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,230.0 | 1,210.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 699.9 | 200.0 | 3.50× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,500.0 | 3,000.0 | 3.50× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 800.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 700.0 | 200.0 | 3.50× faster |
| in-place bitwise and | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| in-place bitwise or | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| in-place bitwise xor | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,020.0 | 2,000.0 | 3.51× faster |
| vecdot | 3 elements | 444.5 | 126.5 | 3.51× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,550.0 | 3,000.0 | 3.52× faster |
| Arguments: astype dtype | 512 × 3, float64 | 880.0 | 250.0 | 3.52× faster |
| distance | 1,024 elements | 1,817.3 | 513.1 | 3.54× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,970.0 | 1,120.0 | 3.54× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,550.0 | 1,000.0 | 3.55× faster |
| all | 1,024 elements | 1,543.0 | 434.1 | 3.55× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| Output reuse: argmax | 8 × 3, float64 | 640.0 | 180.0 | 3.56× faster |
| sin | 1,024 elements | 4,153.7 | 1,163.5 | 3.57× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 3,950.0 | 1,100.0 | 3.59× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 2,700.0 | 3.59× faster |
| moveaxis | 1 × 3 | 1,706.0 | 474.0 | 3.60× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,700.0 | 750.0 | 3.60× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 900.0 | 250.0 | 3.60× faster |
| Output reuse: prod | 512 × 3, float64 | 3,870.0 | 1,075.0 | 3.60× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,450.0 | 399.9 | 3.63× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,900.0 | 1,350.0 | 3.63× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,900.0 | 1,350.0 | 3.63× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,130.0 | 310.0 | 3.65× faster |
| moveaxis | 16 × 64 | 1,720.5 | 471.5 | 3.65× faster |
| cross | 1,024 × 3 | 16,326.0 | 4,461.5 | 3.66× faster |
| Output reuse: take | 512 × 3, float64 | 3,445.0 | 940.0 | 3.66× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 9,900.0 | 2,700.0 | 3.67× faster |
| arcsinh | 1,024 elements | 6,710.5 | 1,826.5 | 3.67× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 9,810.0 | 2,670.0 | 3.67× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,614.0 | 5,324.7 | 3.68× faster |
| Array protocol: iter | 1,024 int64 elements | 19,352.0 | 5,253.1 | 3.68× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,290.0 | 350.0 | 3.69× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,950.0 | 800.0 | 3.69× faster |
| squared length | 1,024 elements | 849.8 | 230.2 | 3.69× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 850.0 | 230.0 | 3.70× faster |
| where | 3 elements | 489.2 | 131.9 | 3.71× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,600.0 | 700.0 | 3.71× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,300.0 | 350.0 | 3.71× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,560.0 | 420.0 | 3.71× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 800.0 | 215.0 | 3.72× faster |
| identity | 2 × 2 | 1,050.0 | 282.0 | 3.72× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 860.0 | 230.0 | 3.74× faster |
| argmax | 1,024 elements | 1,186.5 | 316.5 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 750.0 | 200.0 | 3.75× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,650.0 | 440.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 399.9 | 3.75× faster |
| Output reuse: argmin | 8 × 3, float64 | 640.0 | 170.0 | 3.76× faster |
| full like | 3 elements | 622.5 | 165.0 | 3.77× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,535.0 | 1,465.0 | 3.78× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,665.0 | 1,230.0 | 3.79× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,385.0 | 1,680.0 | 3.80× faster |
| integer operator.true divide | 3 elements, int64 | 536.7 | 141.0 | 3.81× faster |
| Arguments: full like shape | 8 × 3, float64 | 800.0 | 210.0 | 3.81× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,640.0 | 430.0 | 3.81× faster |
| isposinf | 1,024 elements | 1,589.0 | 414.0 | 3.84× faster |
| full | 3 elements | 480.0 | 125.0 | 3.84× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 770.0 | 200.0 | 3.85× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,700.0 | 699.9 | 3.86× faster |
| Arguments: ones like shape | 8 × 3, float64 | 830.0 | 215.0 | 3.86× faster |
| rad2deg | 1,024 elements | 1,196.2 | 309.8 | 3.86× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 580.0 | 150.0 | 3.87× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| degrees | 1,024 elements | 1,199.7 | 309.6 | 3.88× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,910.0 | 750.0 | 3.88× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,870.0 | 480.0 | 3.90× faster |
| interp.unordered | 3 elements | 640.0 | 163.0 | 3.93× faster |
| searchsorted | 3 elements | 589.5 | 150.0 | 3.93× faster |
| stack | 3 elements | 1,343.1 | 341.3 | 3.94× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,150.0 | 800.0 | 3.94× faster |
| broadcast shapes | 3 elements | 820.0 | 207.5 | 3.95× faster |
| ptp | 1,024 elements | 1,560.0 | 393.5 | 3.96× faster |
| broadcast shapes | 1,024 elements | 823.5 | 207.5 | 3.97× faster |
| unique: return index | 512 elements | 13,165.0 | 3,310.0 | 3.98× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,830.0 | 460.0 | 3.98× faster |
| Array protocol: repr | 1,024 int64 elements | 15,904.0 | 3,990.5 | 3.99× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 350.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,200.0 | 550.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,600.0 | 400.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 800.0 | 200.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,600.0 | 399.9 | 4.00× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,340.0 | 1,330.0 | 4.02× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,630.0 | 405.0 | 4.02× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,370.0 | 340.0 | 4.03× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,090.0 | 270.0 | 4.04× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,415.0 | 1,340.0 | 4.04× faster |
| sin out | 512 elements | 2,720.0 | 670.0 | 4.06× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,160.0 | 530.0 | 4.08× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,760.0 | 430.0 | 4.09× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,765.0 | 430.0 | 4.10× faster |
| around | 1,024 elements | 872.5 | 212.5 | 4.11× faster |
| repeat | 3 elements | 579.5 | 141.0 | 4.11× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,140.0 | 520.0 | 4.12× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,100.0 | 750.0 | 4.13× faster |
| operator.matmul | 3 elements | 495.0 | 119.5 | 4.14× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| Arguments: take wrap | 512 × 3, float64 | 4,725.0 | 1,140.0 | 4.14× faster |
| Array method: sum | 3 elements | 380.5 | 91.5 | 4.16× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| cumsum | 1,024 elements | 4,225.0 | 1,010.5 | 4.18× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 13,800.0 | 3,300.0 | 4.18× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,350.0 | 800.0 | 4.19× faster |
| Array method: mean | 1,024 elements | 1,535.0 | 365.5 | 4.20× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,100.0 | 500.0 | 4.20× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 500.0 | 4.20× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,950.0 | 700.0 | 4.21× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,550.0 | 600.0 | 4.25× faster |
| interp | 3 elements | 654.5 | 153.5 | 4.26× faster |
| ix  | 1,024 elements | 1,459.9 | 342.0 | 4.27× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 350.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,000.0 | 699.9 | 4.29× faster |
| Array method: all | 3 elements | 639.0 | 147.9 | 4.32× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,300.0 | 300.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,300.0 | 300.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,300.0 | 300.0 | 4.33× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,600.0 | 600.0 | 4.33× faster |
| hstack | 1,024 elements | 1,400.0 | 323.0 | 4.33× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 13,500.0 | 3,100.0 | 4.35× faster |
| Array protocol: contains | 1,024 int64 elements | 1,133.4 | 259.6 | 4.37× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 31,175.0 | 7,140.0 | 4.37× faster |
| log10 | 1,024 elements | 4,722.5 | 1,080.0 | 4.37× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,500.0 | 800.0 | 4.38× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,315.0 | 755.0 | 4.39× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,200.0 | 500.0 | 4.40× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 500.0 | 4.40× faster |
| Output reuse: log10 | 512 × 3, float64 | 6,825.0 | 1,550.0 | 4.40× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,210.0 | 500.0 | 4.42× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,550.0 | 350.0 | 4.43× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 700.0 | 4.43× faster |
| broadcast to | 1,024 elements | 1,482.5 | 334.5 | 4.43× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,350.0 | 755.0 | 4.44× faster |
| expand dims | 3 elements | 1,026.0 | 231.0 | 4.44× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 31,450.0 | 7,080.0 | 4.44× faster |
| round | 1,024 elements | 814.9 | 183.0 | 4.45× faster |
| broadcast to | 3 elements | 1,484.0 | 332.0 | 4.47× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,520.0 | 340.0 | 4.47× faster |
| ix  | 3 elements | 1,465.8 | 327.5 | 4.48× faster |
| 2D vector cross product | pre-existing rows | 314.2 | 70.1 | 4.48× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 400.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 400.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 400.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 400.0 | 4.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 400.0 | 4.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 400.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,350.0 | 300.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,350.0 | 300.0 | 4.50× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,800.0 | 400.0 | 4.50× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,800.0 | 400.0 | 4.50× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,700.0 | 600.0 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 900.0 | 200.0 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 900.0 | 200.0 | 4.50× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 27,790.0 | 6,170.0 | 4.50× faster |
| expand dims | 1,024 elements | 1,048.0 | 231.5 | 4.53× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,540.0 | 340.0 | 4.53× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,500.0 | 550.0 | 4.55× faster |
| fabs | 1,024 elements | 1,533.5 | 337.0 | 4.55× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,190.0 | 480.0 | 4.56× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 350.0 | 4.57× faster |
| nansum | 1,024 elements, finite/NaN | 4,375.0 | 956.5 | 4.57× faster |
| interp.unordered | 1,024 elements | 48,390.5 | 10,572.0 | 4.58× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,300.0 | 500.0 | 4.60× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,850.0 | 400.0 | 4.62× faster |
| argmax | 3 elements | 663.5 | 143.0 | 4.64× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,615.0 | 6,150.0 | 4.65× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,560.0 | 550.0 | 4.65× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,565.0 | 550.0 | 4.66× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,400.0 | 300.0 | 4.67× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,500.0 | 750.0 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| std | 1,024 elements | 5,801.5 | 1,239.5 | 4.68× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,455.0 | 310.0 | 4.69× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,455.0 | 310.0 | 4.69× faster |
| ravel multi index | 1,024 elements | 3,665.0 | 779.0 | 4.70× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| argmin | 3 elements | 667.5 | 141.0 | 4.73× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,315.0 | 700.0 | 4.74× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,900.0 | 2,070.0 | 4.78× faster |
| Array method: any | 1,024 elements | 1,216.5 | 252.5 | 4.82× faster |
| inner | 3 elements | 518.5 | 107.5 | 4.82× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,945.0 | 610.0 | 4.83× faster |
| array split | 1,024 elements | 3,868.5 | 800.5 | 4.83× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,450.0 | 300.0 | 4.83× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,880.0 | 2,040.0 | 4.84× faster |
| Output reuse: amax | 8 × 3, float64 | 1,260.0 | 260.0 | 4.85× faster |
| split | 1,024 elements | 4,309.5 | 889.0 | 4.85× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 350.0 | 4.86× faster |
| split | 3 elements | 3,647.5 | 748.0 | 4.88× faster |
| array split | 3 elements | 3,235.5 | 662.5 | 4.88× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,400.0 | 1,100.0 | 4.91× faster |
| meshgrid | two 3-element vectors | 6,268.0 | 1,273.0 | 4.92× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,800.0 | 2,800.0 | 4.93× faster |
| sum | 1,024 elements | 1,084.4 | 219.8 | 4.93× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,450.0 | 1,100.0 | 4.95× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 13,900.0 | 2,800.0 | 4.96× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 13,900.0 | 2,800.0 | 4.96× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,900.0 | 2,800.0 | 4.96× faster |
| around | 3 elements | 683.0 | 137.5 | 4.97× faster |
| amax | 1,024 elements | 967.6 | 194.0 | 4.99× faster |
| amin | 1,024 elements | 973.3 | 194.9 | 4.99× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,170.0 | 5,040.0 | 4.99× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| in-place mod | 3 elements | 500.0 | 100.0 | 5.00× faster |
| in-place bitwise and | 3 elements | 500.0 | 100.0 | 5.00× faster |
| in-place right shift | 3 elements | 500.0 | 100.0 | 5.00× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,850.0 | 570.0 | 5.00× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,265.0 | 5,020.0 | 5.03× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 14,100.0 | 2,800.0 | 5.04× faster |
| zeros like | 1,024 elements | 853.6 | 169.0 | 5.05× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,670.0 | 330.0 | 5.06× faster |
| Output reuse: amin | 8 × 3, float64 | 1,270.0 | 250.0 | 5.08× faster |
| nonzero | 1,024 elements | 2,958.5 | 578.0 | 5.12× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,360.0 | 460.0 | 5.13× faster |
| argsort | 3 elements, non-monotonic | 780.5 | 152.0 | 5.13× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,400.0 | 2,800.0 | 5.14× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,400.0 | 2,800.0 | 5.14× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,475.0 | 1,060.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| zeros like: dtype=float | 512 elements | 880.0 | 170.0 | 5.18× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 14,500.0 | 2,800.0 | 5.18× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,500.0 | 2,800.0 | 5.18× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 14,500.1 | 2,800.0 | 5.18× faster |
| flatnonzero | 1,024 elements | 3,328.5 | 641.5 | 5.19× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,600.0 | 500.0 | 5.20× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,025.0 | 5,000.0 | 5.21× faster |
| zeros like: dtype=int | 512 elements | 885.0 | 170.0 | 5.21× faster |
| zeros like: dtype=bool | 8 elements | 730.0 | 140.0 | 5.21× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 14,100.0 | 2,700.0 | 5.22× faster |
| Output reuse: logical and | 8 × 3, float64 | 940.0 | 180.0 | 5.22× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,505.0 | 5,060.0 | 5.24× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 26,160.0 | 4,990.0 | 5.24× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,100.0 | 400.0 | 5.25× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,150.0 | 600.0 | 5.25× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 14,700.0 | 2,800.0 | 5.25× faster |
| Array method: mean | 3 elements | 1,306.5 | 247.5 | 5.28× faster |
| array | 1,024 elements | 20,984.0 | 3,961.1 | 5.30× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,300.0 | 1,000.0 | 5.30× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 26,750.0 | 5,040.0 | 5.31× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,600.0 | 300.0 | 5.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,600.0 | 300.0 | 5.33× faster |
| 3D vector dot product | pre-existing rows | 382.8 | 71.4 | 5.36× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,935.0 | 5,020.0 | 5.37× faster |
| dot | 3 elements | 387.0 | 72.0 | 5.38× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,500.0 | 650.0 | 5.38× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,085.0 | 5,000.0 | 5.42× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,900.0 | 350.0 | 5.43× faster |
| interp | 1,024 elements | 4,786.5 | 881.5 | 5.43× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,320.0 | 610.0 | 5.44× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,000.0 | 1,100.0 | 5.45× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,250.0 | 410.0 | 5.49× faster |
| 2D vector dot product | pre-existing rows | 388.2 | 70.7 | 5.49× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,500.0 | 1,000.0 | 5.50× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,200.0 | 400.0 | 5.50× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,200.0 | 400.0 | 5.50× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,500.0 | 450.0 | 5.56× faster |
| argwhere | 1,024 elements | 3,958.3 | 711.5 | 5.56× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,400.0 | 250.0 | 5.60× faster |
| zeros like: dtype=int | 8 elements | 730.0 | 130.0 | 5.62× faster |
| zeros like: dtype=float | 8 elements | 730.0 | 130.0 | 5.62× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,225.0 | 395.0 | 5.63× faster |
| Output reuse: radians | 512 × 3, float64 | 1,640.0 | 290.0 | 5.66× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 900.0 | 5.67× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,100.0 | 900.0 | 5.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,400.0 | 600.0 | 5.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,400.0 | 600.0 | 5.67× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,400.0 | 950.0 | 5.68× faster |
| round | 3 elements | 606.8 | 106.4 | 5.70× faster |
| zeros like: dtype=bool | 512 elements | 800.0 | 140.0 | 5.71× faster |
| radians | 1,024 elements | 1,199.0 | 209.2 | 5.73× faster |
| deg2rad | 1,024 elements | 1,203.2 | 209.3 | 5.75× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,530.0 | 440.0 | 5.75× faster |
| Output reuse: logical xor | 8 × 3, float64 | 920.0 | 160.0 | 5.75× faster |
| ones like | 3 elements | 741.0 | 128.5 | 5.77× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 450.0 | 5.78× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,040.0 | 180.0 | 5.78× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,610.0 | 450.0 | 5.80× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 550.0 | 5.82× faster |
| Output reuse: sum | 8 × 3, float64 | 1,170.0 | 200.0 | 5.85× faster |
| argmin | 1,024 elements | 1,191.0 | 203.0 | 5.87× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,300.0 | 900.0 | 5.89× faster |
| Output reuse: logical or | 8 × 3, float64 | 945.0 | 160.0 | 5.91× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,310.0 | 220.0 | 5.95× faster |
| searchsorted | 1,024 elements | 9,457.0 | 1,587.5 | 5.96× faster |
| Arguments: interp period | 8 elements | 5,755.0 | 960.0 | 5.99× faster |
| ones | 3 elements | 526.4 | 87.8 | 6.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 300.0 | 6.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 250.0 | 6.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,080.0 | 180.0 | 6.00× faster |
| ptp | 3 elements | 1,308.5 | 216.5 | 6.04× faster |
| unique: return index | 8 elements | 2,725.0 | 450.0 | 6.06× faster |
| diagflat | 32 elements | 2,551.0 | 418.5 | 6.10× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,050.0 | 500.0 | 6.10× faster |
| unique: return index, return counts, return inverse | 512 elements | 21,050.0 | 3,440.0 | 6.12× faster |
| random.randint | 1,024 elements | 8,079.0 | 1,308.5 | 6.17× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,000.0 | 800.0 | 6.25× faster |
| random.uniform | 3 elements | 1,062.5 | 169.5 | 6.27× faster |
| prod | 3 elements | 887.5 | 140.5 | 6.32× faster |
| Arguments: unique options | 512 elements | 20,725.0 | 3,280.0 | 6.32× faster |
| Output reuse: prod | 8 × 3, float64 | 1,140.0 | 180.0 | 6.33× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,465.0 | 230.0 | 6.37× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,790.0 | 280.0 | 6.39× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,710.0 | 420.0 | 6.45× faster |
| cumsum | 3 elements | 883.0 | 136.5 | 6.47× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,600.0 | 400.0 | 6.50× faster |
| mean | 1,024 elements | 1,815.0 | 275.0 | 6.60× faster |
| isneginf | 3 elements | 845.5 | 127.5 | 6.63× faster |
| outer | 3 elements | 1,194.5 | 179.0 | 6.67× faster |
| linspace: dtype=int64 | 8 samples | 3,220.0 | 480.0 | 6.71× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 13,480.5 | 2,002.0 | 6.73× faster |
| any | 3 elements | 1,147.0 | 170.0 | 6.75× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| diagflat | 3 elements | 2,210.0 | 325.0 | 6.80× faster |
| tile | 1,024 elements | 2,179.0 | 319.0 | 6.83× faster |
| hstack | 3 elements | 961.8 | 140.7 | 6.84× faster |
| 3D vector squared length | pre-existing rows | 426.9 | 61.9 | 6.90× faster |
| interp.periodic | 3 elements | 5,545.5 | 803.5 | 6.90× faster |
| squared length | 3 elements | 428.0 | 61.9 | 6.91× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,200.0 | 750.0 | 6.93× faster |
| clip | 3 elements | 1,170.4 | 168.0 | 6.97× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,580.0 | 370.0 | 6.97× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,050.0 | 150.0 | 7.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 700.0 | 100.0 | 7.00× faster |
| zeros like | 3 elements | 672.4 | 96.0 | 7.00× faster |
| 2D vector squared length | pre-existing rows | 425.8 | 60.5 | 7.04× faster |
| Output reuse: all | 8 × 3, float64 | 1,200.0 | 170.0 | 7.06× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,550.0 | 360.0 | 7.08× faster |
| Output reuse: isneginf | 8 × 3, float64 | 860.0 | 120.0 | 7.17× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,220.0 | 170.0 | 7.18× faster |
| Output reuse: any | 8 × 3, float64 | 1,220.0 | 170.0 | 7.18× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,600.0 | 500.0 | 7.20× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,100.0 | 700.0 | 7.29× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,100.0 | 150.0 | 7.33× faster |
| linspace: dtype=float64 | 8 samples | 2,800.0 | 380.0 | 7.37× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,635.0 | 220.0 | 7.43× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,900.0 | 1,600.0 | 7.44× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,750.0 | 1,710.0 | 7.46× faster |
| cumprod | 3 elements | 795.8 | 106.5 | 7.47× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,375.0 | 1,650.0 | 7.50× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 750.0 | 100.0 | 7.50× faster |
| Arguments: index memoryview | 8 × 3, float64 | 980.0 | 130.0 | 7.54× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,210.0 | 160.0 | 7.56× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,445.0 | 1,640.0 | 7.59× faster |
| indices | 2 × 2 | 1,522.0 | 197.0 | 7.73× faster |
| amax | 3 elements | 847.8 | 107.3 | 7.90× faster |
| amin | 3 elements | 842.9 | 106.2 | 7.94× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,950.0 | 1,500.0 | 7.97× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 200.0 | 8.00× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,600.0 | 450.0 | 8.00× faster |
| linspace: dtype=bool | 8 samples | 3,000.0 | 370.0 | 8.11× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,300.0 | 160.0 | 8.12× faster |
| linspace: retstep=True | 8 samples | 2,570.0 | 310.0 | 8.29× faster |
| isposinf | 3 elements | 1,050.0 | 126.5 | 8.30× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 300.0 | 8.33× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,730.0 | 205.0 | 8.44× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,110.0 | 250.0 | 8.44× faster |
| roll | 1,024 elements | 3,907.5 | 459.0 | 8.51× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,720.0 | 200.0 | 8.60× faster |
| sum | 3 elements | 881.3 | 102.3 | 8.61× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,060.0 | 120.0 | 8.83× faster |
| linspace: endpoint=False | 8 samples | 2,390.0 | 270.0 | 8.85× faster |
| linspace | 1,024 elements | 3,163.7 | 356.4 | 8.88× faster |
| squared distance | 3 elements | 681.3 | 75.2 | 9.06× faster |
| 3D vector squared distance | pre-existing rows | 683.4 | 75.1 | 9.10× faster |
| Output reuse: any | 512 × 3, float64 | 4,340.0 | 470.0 | 9.23× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 400.0 | 9.25× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,500.0 | 700.0 | 9.29× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,500.0 | 700.0 | 9.29× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,500.0 | 700.0 | 9.29× faster |
| any | 1,024 elements | 1,607.5 | 170.0 | 9.46× faster |
| 2D vector squared distance | pre-existing rows | 684.4 | 72.1 | 9.49× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,900.0 | 200.0 | 9.50× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,200.0 | 230.0 | 9.57× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,700.0 | 700.0 | 9.57× faster |
| nansum | 3 elements, finite/NaN | 2,238.5 | 233.5 | 9.59× faster |
| 3D vector distance | pre-existing rows | 1,096.9 | 114.3 | 9.60× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,210.0 | 230.0 | 9.61× faster |
| distance | 3 elements | 1,094.6 | 113.8 | 9.62× faster |
| 2D vector distance | pre-existing rows | 1,097.2 | 113.2 | 9.69× faster |
| random.randint | 3 elements | 2,328.5 | 237.5 | 9.80× faster |
| Output reuse: all | 512 × 3, float64 | 4,620.0 | 470.0 | 9.83× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,870.0 | 800.0 | 9.84× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 700.0 | 9.86× faster |
| 3D vector length (norm) | pre-existing rows | 773.6 | 78.4 | 9.87× faster |
| linalg.norm | 3 elements | 782.7 | 78.4 | 9.98× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,000.0 | 700.0 | 10.00× faster |
| mean | 3 elements | 1,583.5 | 157.0 | 10.09× faster |
| 2D vector length (norm) | pre-existing rows | 775.7 | 76.9 | 10.09× faster |
| all | 3 elements | 1,054.5 | 104.2 | 10.12× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,745.0 | 170.0 | 10.26× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 13,365.0 | 1,290.0 | 10.36× faster |
| determinant | 3 × 3 | 1,415.9 | 136.6 | 10.37× faster |
| Output reuse: mean | 8 × 3, float64 | 2,220.0 | 210.0 | 10.57× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,850.0 | 175.0 | 10.57× faster |
| linalg.det | 3 × 3 | 1,481.6 | 136.7 | 10.84× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,530.0 | 140.0 | 10.93× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,950.0 | 600.0 | 11.58× faster |
| tile | 3 elements | 1,665.0 | 143.5 | 11.60× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,000.0 | 600.0 | 11.67× faster |
| unique: return counts | 8 elements | 4,690.0 | 400.0 | 11.72× faster |
| Output reuse: var | 8 × 3, float64 | 5,235.0 | 420.0 | 12.46× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 200.0 | 12.50× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 26,790.0 | 2,130.0 | 12.58× faster |
| mean method: out | 512 × 4 × 3, float64 | 26,750.0 | 2,120.0 | 12.62× faster |
| argwhere | 3 elements | 1,322.6 | 104.5 | 12.66× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,900.0 | 150.0 | 12.67× faster |
| roll | 3 elements | 3,504.0 | 276.0 | 12.70× faster |
| Output reuse: std | 8 × 3, float64 | 5,535.0 | 430.0 | 12.87× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,325.0 | 640.0 | 13.01× faster |
| normalize | 3 elements | 1,203.5 | 92.5 | 13.01× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,070.0 | 2,080.0 | 13.01× faster |
| nanmax | 3 elements, finite/NaN | 1,576.0 | 121.0 | 13.02× faster |
| 3D vector normalization | pre-existing rows | 1,220.5 | 93.4 | 13.07× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,065.0 | 2,070.0 | 13.07× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,600.0 | 500.0 | 13.20× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,600.0 | 500.0 | 13.20× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,600.0 | 500.0 | 13.20× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,600.0 | 500.0 | 13.20× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,640.0 | 200.0 | 13.20× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,700.0 | 500.0 | 13.40× faster |
| 2D vector normalization | pre-existing rows | 1,229.5 | 91.0 | 13.51× faster |
| nanmin | 3 elements, finite/NaN | 1,600.0 | 118.0 | 13.56× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,280.0 | 530.0 | 13.74× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,500.0 | 400.0 | 13.75× faster |
| linspace | 3 elements | 2,448.5 | 177.0 | 13.83× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,550.0 | 400.0 | 13.88× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,510.0 | 180.0 | 13.94× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,000.0 | 500.0 | 14.00× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,000.0 | 500.0 | 14.00× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,100.0 | 500.0 | 14.20× faster |
| Array protocol: contains | 3 int64 elements | 881.6 | 60.0 | 14.69× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,900.0 | 400.0 | 14.75× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,900.0 | 400.0 | 14.75× faster |
| random.seed | seed value | 1,429.0 | 94.5 | 15.12× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,100.0 | 400.0 | 15.25× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,100.0 | 400.0 | 15.25× faster |
| Arguments: unique equal nan | 8 elements | 4,740.0 | 310.0 | 15.29× faster |
| Arguments: unique options | 8 elements | 8,310.0 | 540.0 | 15.39× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,030.0 | 1,615.0 | 15.50× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,080.0 | 1,610.0 | 15.58× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,300.0 | 400.0 | 15.75× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,350.0 | 400.0 | 15.88× faster |
| sum function: out | 512 × 4 × 3, float64 | 25,565.0 | 1,580.0 | 16.18× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 25,780.0 | 1,560.0 | 16.53× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,470.0 | 320.0 | 17.09× faster |
| Arguments: var correction | 8 × 3, float64 | 5,320.0 | 310.0 | 17.16× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,300.0 | 290.0 | 18.28× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,730.0 | 310.0 | 18.48× faster |
| Arguments: std correction | 8 × 3, float64 | 5,600.0 | 300.0 | 18.67× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,595.0 | 290.0 | 19.29× faster |
| Output reuse: ptp | 512 × 3, float64 | 18,050.0 | 830.0 | 21.75× faster |
| unique | 3 elements | 4,200.0 | 192.2 | 21.85× faster |
| std | 3 elements | 4,875.0 | 210.0 | 23.21× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 17,160.0 | 680.0 | 25.24× faster |
| isclose | 3 elements | 7,975.0 | 267.0 | 29.87× faster |
| unique: axis=0, return index | 8 × 2 | 14,030.0 | 410.0 | 34.22× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 19,445.0 | 560.0 | 34.72× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 186,495.0 | 5,280.0 | 35.32× faster |
| unique: axis=0, return counts | 512 × 2 | 135,750.0 | 3,830.0 | 35.44× faster |
| unique: axis=0, return counts | 8 × 2 | 16,015.0 | 420.0 | 38.13× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 152,765.0 | 3,780.0 | 40.41× faster |
| unique: axis=0, return index | 512 × 2 | 145,110.0 | 3,490.0 | 41.58× faster |
| allclose | 3 elements | 9,007.0 | 179.5 | 50.18× faster |
| 3D vector cross product | pre-existing rows | 9,797.0 | 98.2 | 99.77× faster |
| cross | 3 elements | 9,788.0 | 96.5 | 101.43× faster |
| Array protocol: repr | 3 int64 elements | 11,188.0 | 86.3 | 129.64× faster |
| coplanar | 4 points | 12,328.0 | 66.5 | 185.38× faster |
| coplanar | 1,024 points | 739,321.5 | 1,020.5 | 724.47× faster |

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

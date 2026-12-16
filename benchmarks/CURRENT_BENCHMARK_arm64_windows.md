# nvarray full benchmark (arm64, windows)

**2026-12-16 01:35 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1993/1997**
Median nvarray vs NumPy: **2.50× faster** · Average nvarray vs NumPy: **4.18× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| asarray **NumPy wins** | 1,024 elements | 76.5 | 82.0 | 1.07× slower |
| asarray **NumPy wins** | 3 elements | 77.5 | 82.0 | 1.06× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 76.5 | 79.0 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 77.0 | 79.5 | 1.03× slower |
| Array protocol: len | 3 int64 elements | 51.5 | 51.2 | 1.01× faster |
| Array protocol: len | 1,024 int64 elements | 51.5 | 51.2 | 1.01× faster |
| Array method: tolist | 3 elements | 100.0 | 99.3 | 1.01× faster |
| Array method: tobytes | 1,024 elements | 197.3 | 193.6 | 1.02× faster |
| Array method: tobytes | 3 elements | 81.1 | 77.9 | 1.04× faster |
| Arguments: asarray copy | 512 × 3, float64 | 100.0 | 95.0 | 1.05× faster |
| Arguments: array copy | 8 × 3, float64 | 110.0 | 100.0 | 1.10× faster |
| Arguments: array copy | 512 × 3, float64 | 110.0 | 100.0 | 1.10× faster |
| Arguments: astype copy | 512 × 3, float64 | 110.0 | 100.0 | 1.10× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 50,287.5 | 45,633.0 | 1.10× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,369.2 | 1,233.8 | 1.11× faster |
| Arguments: asarray copy | 8 × 3, float64 | 100.0 | 90.0 | 1.11× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 55,515.5 | 49,931.5 | 1.11× faster |
| Array protocol: reversed | 3 int64 elements | 206.2 | 185.2 | 1.11× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 112.5 | 100.5 | 1.12× faster |
| Array method: tolist.rows | 3 × 3 float64 | 155.5 | 137.5 | 1.13× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 2,100.0 | 1.14× faster |
| Output reuse: left shift | 512 × 3, int64 | 670.0 | 585.0 | 1.15× faster |
| Output reuse: right shift | 512 × 3, int64 | 665.0 | 580.0 | 1.15× faster |
| Array method: transpose | 1,024 elements | 172.0 | 150.0 | 1.15× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 2,000.0 | 1.15× faster |
| Array method: transpose | 3 elements | 170.5 | 147.0 | 1.16× faster |
| Array method: tolist | 1,024 elements | 11,480.5 | 9,848.5 | 1.17× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,220.0 | 2,755.0 | 1.17× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,080.0 | 2,620.0 | 1.18× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,000.0 | 1,700.0 | 1.18× faster |
| ceil | 1,024 elements | 406.0 | 343.1 | 1.18× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,250.0 | 1,900.0 | 1.18× faster |
| integer mod | 1,024 elements, int64 | 1,395.4 | 1,170.2 | 1.19× faster |
| integer remainder | 1,024 elements, int64 | 1,395.9 | 1,169.7 | 1.19× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,750.0 | 1.20× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 1,000.0 | 1.20× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,900.0 | 1.21× faster |
| Array method: ravel | 3 elements | 97.3 | 79.7 | 1.22× faster |
| Arguments: astype copy | 8 × 3, float64 | 110.0 | 90.0 | 1.22× faster |
| Array method: ravel | 1,024 elements | 97.6 | 79.8 | 1.22× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,418.6 | 1,155.7 | 1.23× faster |
| integer negative | 1,024 elements, int64 | 402.5 | 327.7 | 1.23× faster |
| Output reuse: floor | 512 × 3, float64 | 445.0 | 360.0 | 1.24× faster |
| Array method: reshape | 1,024 elements | 136.5 | 110.2 | 1.24× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,850.0 | 1.24× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,250.0 | 1,000.0 | 1.25× faster |
| Array method: prod | 1,024 elements | 1,690.0 | 1,335.0 | 1.27× faster |
| pow | 3 elements | 268.7 | 211.9 | 1.27× faster |
| integer absolute | 1,024 elements, int64 | 412.4 | 324.1 | 1.27× faster |
| power | 3 elements | 268.9 | 211.3 | 1.27× faster |
| integer abs | 1,024 elements, int64 | 414.9 | 324.2 | 1.28× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,584.3 | 1,233.2 | 1.28× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,810.0 | 4,520.0 | 1.29× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 2,100.0 | 1.29× faster |
| integer add | 1,024 elements, int64 | 459.7 | 357.4 | 1.29× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,830.0 | 4,520.0 | 1.29× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 51,306.0 | 39,580.5 | 1.30× faster |
| right shift | 1,024 elements | 519.4 | 398.6 | 1.30× faster |
| Output reuse: sqrt | 512 × 3, float64 | 770.0 | 590.0 | 1.31× faster |
| fromiter | 1,024 elements | 13,614.0 | 10,423.5 | 1.31× faster |
| divide | 1,024 elements | 479.6 | 366.8 | 1.31× faster |
| true divide | 1,024 elements | 480.4 | 366.6 | 1.31× faster |
| left shift | 1,024 elements | 502.8 | 382.0 | 1.32× faster |
| Output reuse: sign | 512 × 3, float64 | 990.0 | 750.0 | 1.32× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,700.0 | 2,800.0 | 1.32× faster |
| integer divmod | 1,024 elements, int64 | 1,905.1 | 1,438.7 | 1.32× faster |
| Arguments: fromiter count | 512 Python integers | 7,020.0 | 5,300.0 | 1.32× faster |
| integer operator.negative | 1,024 elements, int64 | 422.8 | 319.2 | 1.32× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 47,122.5 | 35,564.5 | 1.32× faster |
| Output reuse: degrees | 8 × 3, float64 | 265.0 | 200.0 | 1.32× faster |
| subtract | 3 elements | 248.3 | 186.8 | 1.33× faster |
| bincount | 1,024 elements | 1,545.0 | 1,160.5 | 1.33× faster |
| operator.divmod | 1,024 elements | 1,936.6 | 1,453.3 | 1.33× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,600.0 | 1,200.0 | 1.33× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 600.0 | 1.33× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 400.0 | 300.0 | 1.33× faster |
| float64 | scalar 3 | 105.0 | 78.5 | 1.34× faster |
| float64 | scalar 1,024 | 105.0 | 78.5 | 1.34× faster |
| Output reuse: logical not | 512 × 3, float64 | 830.0 | 620.0 | 1.34× faster |
| add | 3 elements | 248.6 | 185.7 | 1.34× faster |
| mod | 3 elements | 269.7 | 201.2 | 1.34× faster |
| multiply | 3 elements | 249.8 | 186.3 | 1.34× faster |
| remainder | 3 elements | 269.9 | 201.1 | 1.34× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 310.0 | 230.0 | 1.35× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,365.2 | 1,010.3 | 1.35× faster |
| trunc | 3 elements | 253.0 | 186.5 | 1.36× faster |
| integer operator.absolute | 1,024 elements, int64 | 428.9 | 315.8 | 1.36× faster |
| isinf | 1,024 elements | 425.0 | 310.5 | 1.37× faster |
| zeros | 1,024 elements | 229.7 | 167.8 | 1.37× faster |
| integer minimum | 1,024 elements, int64 | 503.8 | 367.8 | 1.37× faster |
| nvarray | 3 elements | 119.6 | 87.3 | 1.37× faster |
| integer maximum | 1,024 elements, int64 | 505.4 | 367.9 | 1.37× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,600.0 | 1.38× faster |
| operator.right shift | 1,024 elements | 533.0 | 386.2 | 1.38× faster |
| Arguments: bincount weights | 512 elements | 1,050.0 | 760.0 | 1.38× faster |
| integer floor divide | 1,024 elements, int64 | 1,395.5 | 1,008.9 | 1.38× faster |
| iterable | 1,024 elements | 108.0 | 78.0 | 1.38× faster |
| isnan | 1,024 elements | 427.0 | 307.5 | 1.39× faster |
| frombuffer.writable | 1,024 elements | 164.0 | 118.0 | 1.39× faster |
| iterable | 3 elements | 108.5 | 78.0 | 1.39× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,600.0 | 1,150.0 | 1.39× faster |
| zeros | 3 elements | 119.3 | 85.6 | 1.39× faster |
| operator.left shift | 1,024 elements | 515.9 | 370.1 | 1.39× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 500.0 | 1.40× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 2,500.0 | 1.40× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 1,700.0 | 1.41× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,400.0 | 1,700.0 | 1.41× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,400.0 | 1,700.0 | 1.41× faster |
| minimum | 1,024 elements | 485.1 | 343.3 | 1.41× faster |
| maximum | 1,024 elements | 485.6 | 343.3 | 1.41× faster |
| operator.floordiv | 1,024 elements | 1,409.8 | 996.2 | 1.42× faster |
| integer operator.add | 1,024 elements, int64 | 480.4 | 339.4 | 1.42× faster |
| Array method: reshape | 3 elements | 137.1 | 96.7 | 1.42× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,700.0 | 2,600.0 | 1.42× faster |
| frombuffer.writable | 3 elements | 167.5 | 117.5 | 1.43× faster |
| frombuffer | 1,024 elements | 165.5 | 116.0 | 1.43× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,000.0 | 1,400.0 | 1.43× faster |
| Output reuse: divmod | 8 × 3, float64 | 900.0 | 630.0 | 1.43× faster |
| Output reuse: stack | 512 × 3, float64 | 4,475.0 | 3,130.0 | 1.43× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,655.0 | 10,930.0 | 1.43× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 2,300.0 | 1.43× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,132.3 | 1,484.9 | 1.44× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,500.0 | 1.44× faster |
| Arguments: fromiter count | 8 Python integers | 490.0 | 340.0 | 1.44× faster |
| Output reuse: rint | 512 × 3, float64 | 440.0 | 305.0 | 1.44× faster |
| frombuffer | 3 elements | 166.0 | 115.0 | 1.44× faster |
| empty | 3 elements | 120.3 | 83.1 | 1.45× faster |
| fmin | 1,024 elements | 521.5 | 359.5 | 1.45× faster |
| nvarray | 1,024 elements | 229.9 | 158.4 | 1.45× faster |
| Output reuse: trunc | 512 × 3, float64 | 450.0 | 310.0 | 1.45× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 550.0 | 1.45× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,860.0 | 10,890.0 | 1.46× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,710.0 | 10,750.0 | 1.46× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 980.0 | 670.0 | 1.46× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 2,050.0 | 1.46× faster |
| Output reuse: ceil | 512 × 3, float64 | 440.0 | 300.0 | 1.47× faster |
| integer not equal | 1,024 elements, int64 | 465.2 | 317.0 | 1.47× faster |
| fmax | 1,024 elements | 524.0 | 356.5 | 1.47× faster |
| Output reuse: square | 8 × 3, float64 | 250.0 | 170.0 | 1.47× faster |
| Output reuse: logical not | 8 × 3, float64 | 265.0 | 180.0 | 1.47× faster |
| sin out | 8 elements | 280.0 | 190.0 | 1.47× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 2,100.0 | 1.48× faster |
| fmin.different | 1,024 elements | 493.0 | 332.5 | 1.48× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 2,000.0 | 1.50× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 1,600.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 400.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 400.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 400.0 | 1.50× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 400.0 | 1.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 400.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 450.0 | 300.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 2,200.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 450.0 | 300.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 300.0 | 200.0 | 1.50× faster |
| Arguments: empty like shape | 8 × 3, float64 | 270.0 | 180.0 | 1.50× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 450.0 | 300.0 | 1.50× faster |
| divide | 3 elements | 241.7 | 159.9 | 1.51× faster |
| floor divide | 3 elements | 270.3 | 178.7 | 1.51× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,300.0 | 1,520.0 | 1.51× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 440.0 | 290.0 | 1.52× faster |
| interp.periodic | 1,024 elements | 25,440.5 | 16,732.0 | 1.52× faster |
| true divide | 3 elements | 243.2 | 159.8 | 1.52× faster |
| 3D vector subtraction | pre-existing rows | 260.9 | 171.4 | 1.52× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 2,100.0 | 1.52× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 2,100.0 | 1.52× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 2,100.0 | 1.52× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,180.0 | 1,430.0 | 1.52× faster |
| floor | 1,024 elements | 407.3 | 267.0 | 1.53× faster |
| Arguments: empty like shape | 512 × 3, float64 | 290.0 | 190.0 | 1.53× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,600.0 | 1,700.0 | 1.53× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,600.0 | 1,700.0 | 1.53× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 1,500.0 | 1.53× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 660.0 | 430.0 | 1.53× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,000.0 | 1,300.0 | 1.54× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,000.0 | 2,600.0 | 1.54× faster |
| Output reuse: signbit | 512 × 3, float64 | 400.0 | 260.0 | 1.54× faster |
| 2D vector subtraction | pre-existing rows | 260.5 | 168.8 | 1.54× faster |
| integer equal | 1,024 elements, int64 | 433.8 | 280.7 | 1.55× faster |
| in-place floor divide | 1,024 elements | 1,700.0 | 1,100.0 | 1.55× faster |
| integer less | 1,024 elements, int64 | 436.7 | 281.6 | 1.55× faster |
| 3D vector component-wise multiplication | pre-existing rows | 260.8 | 168.1 | 1.55× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 450.0 | 290.0 | 1.55× faster |
| Output reuse: square | 512 × 3, float64 | 450.0 | 290.0 | 1.55× faster |
| negative | 1,024 elements | 407.5 | 262.5 | 1.55× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,600.0 | 8,100.0 | 1.56× faster |
| sqrt | 1,024 elements | 607.6 | 390.3 | 1.56× faster |
| square | 3 elements | 255.5 | 164.0 | 1.56× faster |
| where(condition): 1d | 8 elements | 265.0 | 170.0 | 1.56× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,800.0 | 8,200.0 | 1.56× faster |
| fromiter | 3 elements | 384.0 | 246.0 | 1.56× faster |
| empty | 1,024 elements | 141.0 | 90.3 | 1.56× faster |
| Output reuse: trunc | 8 × 3, float64 | 250.0 | 160.0 | 1.56× faster |
| copysign | 3 elements | 266.5 | 170.5 | 1.56× faster |
| abs | 1,024 elements | 411.2 | 262.8 | 1.56× faster |
| 3D vector addition | pre-existing rows | 262.1 | 167.5 | 1.56× faster |
| 2D vector component-wise multiplication | pre-existing rows | 260.0 | 165.8 | 1.57× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,400.0 | 1.57× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 660.0 | 420.0 | 1.57× faster |
| integer greater | 1,024 elements, int64 | 438.8 | 279.2 | 1.57× faster |
| integer less equal | 1,024 elements, int64 | 440.6 | 279.9 | 1.57× faster |
| absolute | 1,024 elements | 414.3 | 262.8 | 1.58× faster |
| Output reuse: exp | 8 × 3, float64 | 300.0 | 190.0 | 1.58× faster |
| 2D vector addition | pre-existing rows | 260.9 | 165.2 | 1.58× faster |
| around.decimals | 1,024 elements | 2,064.5 | 1,306.0 | 1.58× faster |
| concatenate | 3 elements | 431.0 | 272.5 | 1.58× faster |
| power | 1,024 elements | 6,819.0 | 4,309.1 | 1.58× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 950.0 | 600.0 | 1.58× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 665.0 | 420.0 | 1.58× faster |
| pow | 1,024 elements | 6,818.7 | 4,304.0 | 1.58× faster |
| integer operator.not equal | 1,024 elements, int64 | 480.9 | 302.8 | 1.59× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,700.0 | 1,700.0 | 1.59× faster |
| Output reuse: radians | 8 × 3, float64 | 270.0 | 170.0 | 1.59× faster |
| Arguments: transpose axes | 8 × 3, float64 | 350.0 | 220.0 | 1.59× faster |
| ndim | 3 elements | 152.0 | 95.5 | 1.59× faster |
| integer greater equal | 1,024 elements, int64 | 445.4 | 279.6 | 1.59× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,600.0 | 7,900.0 | 1.59× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,810.3 | 2,385.8 | 1.60× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 500.0 | 1.60× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 800.0 | 500.0 | 1.60× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,840.0 | 2,400.0 | 1.60× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 499.9 | 1.60× faster |
| round.decimals | 1,024 elements | 2,118.5 | 1,323.5 | 1.60× faster |
| var | 1,024 elements | 5,515.0 | 3,442.0 | 1.60× faster |
| Arguments: take clip | 8 × 3, float64 | 690.0 | 430.0 | 1.60× faster |
| var | 3 elements | 4,605.0 | 2,869.5 | 1.60× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,650.0 | 1,650.0 | 1.61× faster |
| sqrt out | 512 elements | 450.0 | 280.0 | 1.61× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 13,200.0 | 8,200.0 | 1.61× faster |
| array | 3 elements | 219.5 | 136.3 | 1.61× faster |
| ndim | 1,024 elements | 153.0 | 95.0 | 1.61× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,100.0 | 8,100.0 | 1.62× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,600.0 | 8,400.0 | 1.62× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,800.0 | 7,900.0 | 1.62× faster |
| Output reuse: round | 512 × 3, float64 | 860.0 | 530.0 | 1.62× faster |
| squeeze | 1 × 3 | 247.5 | 152.5 | 1.62× faster |
| add | 1,024 elements | 476.8 | 293.5 | 1.62× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 650.0 | 400.0 | 1.62× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 650.0 | 400.0 | 1.62× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 650.0 | 400.0 | 1.62× faster |
| vecdot | 1,024 elements | 885.0 | 544.5 | 1.63× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 650.0 | 399.9 | 1.63× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 13,200.0 | 8,100.0 | 1.63× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,200.0 | 1,350.0 | 1.63× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,200.0 | 1,350.0 | 1.63× faster |
| fmin | 3 elements | 284.5 | 174.5 | 1.63× faster |
| Output reuse: log | 8 × 3, float64 | 310.0 | 190.0 | 1.63× faster |
| Output reuse: log2 | 8 × 3, float64 | 310.0 | 190.0 | 1.63× faster |
| multiply | 1,024 elements | 479.2 | 293.3 | 1.63× faster |
| prod | 1,024 elements | 2,140.0 | 1,308.0 | 1.64× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 550.0 | 1.64× faster |
| Arguments: transpose axes | 512 × 3, float64 | 360.0 | 220.0 | 1.64× faster |
| Output reuse: minimum | 512 × 3, float64 | 900.0 | 550.0 | 1.64× faster |
| subtract | 1,024 elements | 478.4 | 292.2 | 1.64× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,600.0 | 8,300.0 | 1.64× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,100.0 | 3,100.0 | 1.65× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,000.0 | 7,900.0 | 1.65× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 330.0 | 200.0 | 1.65× faster |
| Output reuse: expm1 | 8 × 3, float64 | 330.0 | 200.0 | 1.65× faster |
| Output reuse: arctan | 8 × 3, float64 | 330.0 | 200.0 | 1.65× faster |
| empty like | 3 elements | 205.0 | 124.0 | 1.65× faster |
| Output reuse: divide | 512 × 3, float64 | 670.0 | 405.0 | 1.65× faster |
| trunc | 1,024 elements | 445.0 | 268.0 | 1.66× faster |
| Array method: copy | 3 elements | 162.9 | 98.1 | 1.66× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 999.9 | 600.0 | 1.67× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 1,800.0 | 1.67× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 500.0 | 300.0 | 1.67× faster |
| in-place floor divide | 3 elements | 500.0 | 300.0 | 1.67× faster |
| Output reuse: maximum | 512 × 3, float64 | 900.0 | 540.0 | 1.67× faster |
| Array method: flatten | 3 elements | 164.6 | 98.7 | 1.67× faster |
| fabs | 3 elements | 262.0 | 156.5 | 1.67× faster |
| fmax | 3 elements | 285.5 | 170.0 | 1.68× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,310.0 | 780.0 | 1.68× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,345.0 | 800.0 | 1.68× faster |
| integer operator.less | 1,024 elements, int64 | 450.8 | 268.1 | 1.68× faster |
| logical not | 1,024 elements | 664.7 | 395.0 | 1.68× faster |
| integer operator.equal | 1,024 elements, int64 | 448.5 | 266.4 | 1.68× faster |
| Output reuse: clip | 512 × 3, float64 | 2,250.0 | 1,335.0 | 1.69× faster |
| sinh | 3 elements | 258.0 | 153.0 | 1.69× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,500.0 | 8,000.0 | 1.69× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,000.0 | 7,700.0 | 1.69× faster |
| integer floor divide | 3 elements, int64 | 246.7 | 146.1 | 1.69× faster |
| integer operator.greater | 1,024 elements, int64 | 451.0 | 267.0 | 1.69× faster |
| integer operator.less equal | 1,024 elements, int64 | 449.8 | 266.2 | 1.69× faster |
| Array protocol: unpickle | 3 int64 elements | 1,894.4 | 1,120.4 | 1.69× faster |
| integer operator.greater equal | 1,024 elements, int64 | 447.8 | 264.8 | 1.69× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,300.0 | 1.69× faster |
| arange | 1,024 elements | 446.1 | 263.3 | 1.69× faster |
| ones | 1,024 elements | 707.3 | 417.1 | 1.70× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,400.0 | 7,900.0 | 1.70× faster |
| arcsinh | 3 elements | 263.5 | 155.0 | 1.70× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,900.0 | 1,700.0 | 1.71× faster |
| Output reuse: arcsin | 8 × 3, float64 | 350.0 | 205.0 | 1.71× faster |
| Output reuse: take | 8 × 3, float64 | 1,010.0 | 590.0 | 1.71× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,750.0 | 1.71× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 350.0 | 1.71× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 350.0 | 1.71× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 350.0 | 1.71× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 700.0 | 1.71× faster |
| Output reuse: sinh | 8 × 3, float64 | 360.0 | 210.0 | 1.71× faster |
| flip | 1,024 elements | 346.0 | 201.5 | 1.72× faster |
| where(condition): 2d | 8 × 2 | 430.0 | 250.0 | 1.72× faster |
| atleast 1d | 3 elements | 228.0 | 132.5 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,000.0 | 2,900.0 | 1.72× faster |
| degrees | 3 elements | 225.6 | 130.6 | 1.73× faster |
| atleast 1d | 1,024 elements | 227.5 | 131.5 | 1.73× faster |
| arctan | 3 elements | 255.5 | 147.5 | 1.73× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,000.0 | 7,500.0 | 1.73× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,925.0 | 1,110.0 | 1.73× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,200.0 | 5,300.0 | 1.74× faster |
| rad2deg | 3 elements | 226.8 | 130.6 | 1.74× faster |
| rint | 3 elements | 251.0 | 144.5 | 1.74× faster |
| Arguments: take wrap | 8 × 3, float64 | 705.0 | 405.0 | 1.74× faster |
| fmin.different | 3 elements | 256.0 | 147.0 | 1.74× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,550.0 | 1.74× faster |
| log1p | 3 elements | 258.5 | 148.0 | 1.75× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| in-place left shift | 1,024 elements | 700.0 | 400.0 | 1.75× faster |
| flip | 3 elements | 351.5 | 200.5 | 1.75× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,530.0 | 870.0 | 1.76× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,500.0 | 5,400.0 | 1.76× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,250.0 | 1.76× faster |
| Output reuse: right shift | 8 × 3, int64 | 440.0 | 250.0 | 1.76× faster |
| Output reuse: abs | 512 × 3, float64 | 440.0 | 250.0 | 1.76× faster |
| Output reuse: negative | 512 × 3, float64 | 440.0 | 250.0 | 1.76× faster |
| Output reuse: amax | 512 × 3, float64 | 9,280.0 | 5,270.0 | 1.76× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 1,700.0 | 1.76× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,000.0 | 1,700.0 | 1.76× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,000.0 | 1,700.0 | 1.76× faster |
| Output reuse: floor divide | 8 × 3, float64 | 600.0 | 340.0 | 1.76× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| Arguments: searchsorted right | 512 elements | 655.0 | 370.0 | 1.77× faster |
| integer pow | 3 elements, int64 | 245.8 | 138.8 | 1.77× faster |
| integer power | 3 elements, int64 | 246.3 | 139.0 | 1.77× faster |
| deg2rad | 3 elements | 225.8 | 127.1 | 1.78× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,200.0 | 1,800.0 | 1.78× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 1,800.0 | 1.78× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 450.0 | 1.78× faster |
| Output reuse: tan | 512 × 3, float64 | 4,570.0 | 2,570.0 | 1.78× faster |
| radians | 3 elements | 224.3 | 126.1 | 1.78× faster |
| expm1 | 3 elements | 255.5 | 143.5 | 1.78× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 910.0 | 510.0 | 1.78× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,400.0 | 1.79× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 750.0 | 420.0 | 1.79× faster |
| arcsin | 3 elements | 262.5 | 147.0 | 1.79× faster |
| logical xor | 3 elements | 250.3 | 140.1 | 1.79× faster |
| square | 1,024 elements | 440.0 | 246.0 | 1.79× faster |
| isfinite | 1,024 elements | 417.0 | 233.0 | 1.79× faster |
| Output reuse: less equal | 512 × 3, float64 | 770.0 | 430.0 | 1.79× faster |
| integer less equal | 3 elements, int64 | 247.3 | 137.4 | 1.80× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 500.0 | 1.80× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| Output reuse: log1p | 8 × 3, float64 | 360.0 | 200.0 | 1.80× faster |
| Output reuse: left shift | 8 × 3, int64 | 450.0 | 250.0 | 1.80× faster |
| copysign | 1,024 elements | 703.0 | 390.5 | 1.80× faster |
| integer equal | 3 elements, int64 | 247.4 | 137.4 | 1.80× faster |
| integer mod | 3 elements, int64 | 247.6 | 137.4 | 1.80× faster |
| integer remainder | 3 elements, int64 | 247.9 | 137.4 | 1.80× faster |
| integer less | 3 elements, int64 | 248.2 | 137.3 | 1.81× faster |
| diagonal | 32 × 32 | 460.0 | 254.0 | 1.81× faster |
| integer not equal | 3 elements, int64 | 248.8 | 137.3 | 1.81× faster |
| logical or | 3 elements | 253.0 | 139.3 | 1.82× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,865.0 | 8,735.0 | 1.82× faster |
| size | 3 elements | 182.0 | 100.0 | 1.82× faster |
| Output reuse: abs | 8 × 3, float64 | 255.0 | 140.0 | 1.82× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,700.0 | 1.82× faster |
| diagonal | 1 × 3 | 460.5 | 252.5 | 1.82× faster |
| left shift | 3 elements | 250.6 | 137.4 | 1.82× faster |
| exp | 3 elements | 250.0 | 137.0 | 1.82× faster |
| size | 1,024 elements | 182.5 | 100.0 | 1.83× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,200.0 | 2,300.0 | 1.83× faster |
| integer greater | 3 elements, int64 | 251.1 | 137.3 | 1.83× faster |
| integer greater equal | 3 elements, int64 | 249.5 | 136.4 | 1.83× faster |
| Array method: astype | 3 elements | 202.0 | 110.4 | 1.83× faster |
| 3D vector component-wise division | pre-existing rows | 256.6 | 140.2 | 1.83× faster |
| isinf | 3 elements | 250.0 | 136.5 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,100.0 | 600.0 | 1.83× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| Output reuse: equal | 512 × 3, float64 | 770.0 | 420.0 | 1.83× faster |
| Output reuse: less | 512 × 3, float64 | 770.0 | 420.0 | 1.83× faster |
| log10 | 3 elements | 261.5 | 142.5 | 1.84× faster |
| Output reuse: not equal | 512 × 3, float64 | 780.0 | 425.0 | 1.84× faster |
| bitwise xor | 1,024 elements | 466.4 | 254.0 | 1.84× faster |
| bitwise or | 1,024 elements | 470.5 | 256.2 | 1.84× faster |
| Output reuse: invert | 512 × 3, int64 | 450.0 | 245.0 | 1.84× faster |
| sign | 1,024 elements | 941.6 | 512.3 | 1.84× faster |
| Array method: copy | 1,024 elements | 333.2 | 181.1 | 1.84× faster |
| log2 | 3 elements | 259.5 | 141.0 | 1.84× faster |
| less | 3 elements | 254.7 | 138.3 | 1.84× faster |
| operator.divmod | 3 elements | 557.7 | 302.8 | 1.84× faster |
| not equal | 1,024 elements | 585.0 | 317.4 | 1.84× faster |
| full | 1,024 elements | 665.0 | 360.5 | 1.84× faster |
| Output reuse: greater equal | 512 × 3, float64 | 775.0 | 420.0 | 1.85× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,200.0 | 650.0 | 1.85× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| sqrt out | 8 elements | 240.0 | 130.0 | 1.85× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,500.0 | 1,350.0 | 1.85× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,350.0 | 1.85× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 650.0 | 350.0 | 1.86× faster |
| Output reuse: sign | 8 × 3, float64 | 260.0 | 140.0 | 1.86× faster |
| Output reuse: greater | 512 × 3, float64 | 780.0 | 420.0 | 1.86× faster |
| bitwise xor | 3 elements | 251.5 | 135.2 | 1.86× faster |
| less equal | 3 elements | 256.0 | 137.6 | 1.86× faster |
| not equal | 3 elements | 256.4 | 137.8 | 1.86× faster |
| right shift | 3 elements | 250.5 | 134.6 | 1.86× faster |
| arctan2 | 3 elements | 267.8 | 143.7 | 1.86× faster |
| integer add | 3 elements, int64 | 246.2 | 132.1 | 1.86× faster |
| equal | 3 elements | 257.7 | 138.2 | 1.86× faster |
| integer subtract | 1,024 elements, int64 | 465.3 | 249.5 | 1.86× faster |
| bitwise and | 1,024 elements | 476.4 | 255.4 | 1.87× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 560.0 | 300.0 | 1.87× faster |
| bitwise or | 3 elements | 255.4 | 136.7 | 1.87× faster |
| greater | 3 elements | 258.0 | 138.0 | 1.87× faster |
| integer divmod | 3 elements, int64 | 540.0 | 288.7 | 1.87× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,600.0 | 6,200.0 | 1.87× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,900.0 | 1,550.0 | 1.87× faster |
| greater equal | 3 elements | 257.1 | 137.3 | 1.87× faster |
| bitwise and | 3 elements | 254.4 | 135.8 | 1.87× faster |
| 2D vector component-wise division | pre-existing rows | 257.0 | 137.1 | 1.87× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 1,600.0 | 1.88× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 400.0 | 1.88× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 400.0 | 1.88× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 400.0 | 1.88× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 750.0 | 400.0 | 1.88× faster |
| Output reuse: cos | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| concatenate | 1,024 elements | 890.0 | 474.5 | 1.88× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,520.0 | 810.0 | 1.88× faster |
| signbit | 1,024 elements | 397.0 | 211.5 | 1.88× faster |
| integer multiply | 3 elements, int64 | 247.6 | 131.9 | 1.88× faster |
| unique: return counts | 512 elements | 7,210.0 | 3,840.0 | 1.88× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,180.0 | 17,660.0 | 1.88× faster |
| Output reuse: amin | 512 × 3, float64 | 9,340.0 | 4,970.0 | 1.88× faster |
| nanmax | 1,024 elements, finite/NaN | 1,741.0 | 924.0 | 1.88× faster |
| bincount | 3 elements | 269.0 | 142.5 | 1.89× faster |
| Arguments: sort descending | 512 × 3, float64 | 8,320.0 | 4,400.0 | 1.89× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 1,900.0 | 1.89× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,900.0 | 1.89× faster |
| Arguments: bincount weights | 8 elements | 360.0 | 190.0 | 1.89× faster |
| Output reuse: log10 | 8 × 3, float64 | 360.0 | 190.0 | 1.89× faster |
| log | 3 elements | 255.0 | 134.5 | 1.90× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 33,555.0 | 17,670.0 | 1.90× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 400.0 | 210.0 | 1.90× faster |
| integer subtract | 3 elements, int64 | 250.3 | 131.4 | 1.90× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| Output reuse: isnan | 512 × 3, float64 | 420.0 | 220.0 | 1.91× faster |
| Output reuse: isfinite | 512 × 3, float64 | 420.0 | 220.0 | 1.91× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| Output reuse: negative | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| Output reuse: positive | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| Output reuse: sqrt | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| Output reuse: rint | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| Output reuse: signbit | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| Output reuse: invert | 8 × 3, int64 | 250.0 | 130.0 | 1.92× faster |
| divmod | 1,024 elements | 7,892.1 | 4,103.7 | 1.92× faster |
| isfinite | 3 elements | 258.0 | 134.0 | 1.93× faster |
| signbit | 3 elements | 260.0 | 135.0 | 1.93× faster |
| Output reuse: power | 512 × 3, float64 | 10,150.0 | 5,270.0 | 1.93× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,400.0 | 2,800.0 | 1.93× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,400.0 | 2,800.0 | 1.93× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,400.0 | 2,800.0 | 1.93× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| nanmin | 1,024 elements, finite/NaN | 1,790.0 | 928.0 | 1.93× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,200.0 | 5,800.0 | 1.93× faster |
| Array method: flatten | 1,024 elements | 352.4 | 182.4 | 1.93× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,600.0 | 6,000.0 | 1.93× faster |
| isnan | 3 elements | 258.5 | 133.5 | 1.94× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 330.0 | 170.0 | 1.94× faster |
| Output reuse: tan | 8 × 3, float64 | 330.0 | 170.0 | 1.94× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,800.0 | 1.94× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,450.0 | 2,800.0 | 1.95× faster |
| logical and | 3 elements | 252.3 | 129.6 | 1.95× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 1,900.0 | 1.95× faster |
| logical and | 1,024 elements | 995.4 | 510.7 | 1.95× faster |
| arange | 3 elements | 257.5 | 132.0 | 1.95× faster |
| isscalar | 3 elements | 441.0 | 226.0 | 1.95× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,050.0 | 5,150.0 | 1.95× faster |
| Output reuse: isinf | 512 × 3, float64 | 430.0 | 220.0 | 1.95× faster |
| Arguments: astype dtype | 8 × 3, float64 | 235.0 | 120.0 | 1.96× faster |
| Output reuse: copysign | 512 × 3, float64 | 960.0 | 490.0 | 1.96× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,000.0 | 5,100.0 | 1.96× faster |
| Output reuse: floor | 8 × 3, float64 | 255.0 | 130.0 | 1.96× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,600.0 | 5,400.0 | 1.96× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,800.0 | 5,500.0 | 1.96× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,750.0 | 1,400.0 | 1.96× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,750.0 | 1,400.0 | 1.96× faster |
| floor | 3 elements | 229.1 | 116.6 | 1.96× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,200.0 | 5,700.0 | 1.96× faster |
| ceil | 3 elements | 229.9 | 116.7 | 1.97× faster |
| isscalar | 1,024 elements | 432.0 | 219.0 | 1.97× faster |
| unique | 1,024 elements | 12,344.0 | 6,246.9 | 1.98× faster |
| Array protocol: pickle | 3 int64 elements | 3,092.2 | 1,561.9 | 1.98× faster |
| hypot | 3 elements | 251.7 | 127.1 | 1.98× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,300.0 | 5,200.0 | 1.98× faster |
| integer power | 1,024 elements, int64 | 1,287.8 | 649.9 | 1.98× faster |
| rint | 1,024 elements | 438.5 | 221.0 | 1.98× faster |
| integer pow | 1,024 elements, int64 | 1,288.9 | 649.3 | 1.99× faster |
| operator.xor | 1,024 elements | 481.3 | 242.4 | 1.99× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 485.3 | 243.5 | 1.99× faster |
| full like | 1,024 elements | 800.0 | 400.5 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 600.0 | 300.0 | 2.00× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 1,250.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,600.0 | 4,800.0 | 2.00× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,350.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 300.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 350.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 300.0 | 2.00× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 500.0 | 250.0 | 2.00× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 8,300.0 | 4,150.0 | 2.00× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 500.0 | 250.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 300.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 500.0 | 2.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 250.0 | 2.00× faster |
| Output reuse: sin | 8 × 3, float64 | 320.0 | 160.0 | 2.00× faster |
| Output reuse: arccos | 8 × 3, float64 | 340.0 | 170.0 | 2.00× faster |
| Output reuse: ceil | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: isnan | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: isinf | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: concatenate | 8 × 3, float64 | 560.0 | 280.0 | 2.00× faster |
| round.decimals | 3 elements | 1,478.0 | 736.0 | 2.01× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,225.0 | 610.0 | 2.01× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 489.5 | 243.6 | 2.01× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,050.0 | 3,000.0 | 2.02× faster |
| squeeze | 1 × 16 × 64 | 240.0 | 119.0 | 2.02× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,600.0 | 1,780.0 | 2.02× faster |
| operator.floordiv | 3 elements | 260.6 | 128.7 | 2.02× faster |
| floor divide | 1,024 elements | 7,492.2 | 3,699.2 | 2.03× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,375.0 | 1,170.0 | 2.03× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 6,700.0 | 3,300.0 | 2.03× faster |
| Output reuse: vecdot | 8 × 3, float64 | 570.0 | 280.0 | 2.04× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,500.0 | 2,700.0 | 2.04× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,500.0 | 2,700.0 | 2.04× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,650.0 | 1,300.0 | 2.04× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,200.0 | 5,000.0 | 2.04× faster |
| integer operator.subtract | 1,024 elements, int64 | 480.6 | 235.1 | 2.04× faster |
| Output reuse: divmod | 512 × 3, float64 | 12,790.0 | 6,250.0 | 2.05× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 8,400.0 | 4,100.0 | 2.05× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,650.0 | 4,700.0 | 2.05× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 11,500.0 | 5,600.0 | 2.05× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,700.0 | 2.06× faster |
| integer operator.power | 1,024 elements, int64 | 1,306.4 | 634.2 | 2.06× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,300.0 | 5,000.0 | 2.06× faster |
| less | 1,024 elements | 580.1 | 281.3 | 2.06× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 330.0 | 160.0 | 2.06× faster |
| integer multiply | 1,024 elements, int64 | 758.6 | 367.8 | 2.06× faster |
| repeat | 1,024 elements | 1,693.5 | 820.5 | 2.06× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 1,500.0 | 2.07× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,170.0 | 3,950.0 | 2.07× faster |
| atleast 2d | 3 elements | 396.5 | 191.5 | 2.07× faster |
| operator.left shift | 3 elements | 262.4 | 126.7 | 2.07× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,600.0 | 2,700.0 | 2.07× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,200.0 | 1,060.0 | 2.08× faster |
| Output reuse: arccos | 512 × 3, float64 | 5,490.0 | 2,645.0 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,300.0 | 2.08× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 810.0 | 390.0 | 2.08× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 810.0 | 390.0 | 2.08× faster |
| Output reuse: fmax | 512 × 3, float64 | 810.0 | 390.0 | 2.08× faster |
| normalize | 1,024 elements | 1,882.8 | 905.4 | 2.08× faster |
| less equal | 1,024 elements | 582.3 | 280.0 | 2.08× faster |
| greater | 1,024 elements | 583.0 | 280.3 | 2.08× faster |
| Output reuse: isfinite | 8 × 3, float64 | 260.0 | 125.0 | 2.08× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,350.0 | 1,610.0 | 2.08× faster |
| Array method: min | 1,024 elements | 492.5 | 236.5 | 2.08× faster |
| linspace: dtype=float64 | 512 samples | 3,270.0 | 1,570.0 | 2.08× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| Array method: max | 1,024 elements | 491.5 | 235.9 | 2.08× faster |
| greater equal | 1,024 elements | 582.7 | 279.5 | 2.08× faster |
| equal | 1,024 elements | 585.8 | 280.9 | 2.09× faster |
| copy | 1,024 elements | 492.5 | 236.0 | 2.09× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,100.0 | 2.09× faster |
| arccos | 3 elements | 235.5 | 112.6 | 2.09× faster |
| atleast 2d | 1,024 elements | 400.0 | 191.0 | 2.09× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,200.0 | 1,050.0 | 2.10× faster |
| Output reuse: add | 512 × 3, float64 | 630.0 | 300.0 | 2.10× faster |
| shape | 1,024 elements | 165.0 | 78.5 | 2.10× faster |
| Output reuse: fmin | 512 × 3, float64 | 820.0 | 390.0 | 2.10× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,900.0 | 4,700.0 | 2.11× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,960.0 | 930.0 | 2.11× faster |
| where(condition): 1d | 512 elements | 1,140.0 | 540.0 | 2.11× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,900.0 | 900.0 | 2.11× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 241.7 | 114.4 | 2.11× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,500.0 | 2,600.0 | 2.12× faster |
| Output reuse: power | 8 × 3, float64 | 550.0 | 260.0 | 2.12× faster |
| shape | 3 elements | 165.0 | 78.0 | 2.12× faster |
| result type | 3 elements | 143.1 | 67.6 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,700.0 | 2.12× faster |
| result type | 1,024 elements | 143.2 | 67.6 | 2.12× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,400.0 | 4,900.0 | 2.12× faster |
| operator.right shift | 3 elements | 262.9 | 123.8 | 2.12× faster |
| ones like | 1,024 elements | 944.0 | 444.5 | 2.12× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 850.0 | 400.0 | 2.12× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 850.0 | 400.0 | 2.12× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 850.0 | 400.0 | 2.12× faster |
| cos | 3 elements | 228.6 | 107.4 | 2.13× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,550.0 | 2.13× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 980.0 | 460.0 | 2.13× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11,300.0 | 5,300.0 | 2.13× faster |
| operator.xor | 3 elements | 263.4 | 123.5 | 2.13× faster |
| sin | 3 elements | 237.2 | 110.9 | 2.14× faster |
| Output reuse: exp | 512 × 3, float64 | 3,230.0 | 1,510.0 | 2.14× faster |
| copy | 3 elements | 319.0 | 149.0 | 2.14× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 1,400.0 | 2.14× faster |
| integer operator.power | 3 elements, int64 | 259.5 | 121.1 | 2.14× faster |
| tan | 3 elements | 234.3 | 109.2 | 2.15× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,350.0 | 2.15× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,150.0 | 1,000.0 | 2.15× faster |
| integer operator.equal | 3 elements, int64 | 262.5 | 122.0 | 2.15× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 1,300.0 | 2.15× faster |
| Output reuse: fabs | 8 × 3, float64 | 280.0 | 130.0 | 2.15× faster |
| tan | 1,024 elements | 3,702.7 | 1,718.9 | 2.15× faster |
| Output reuse: subtract | 512 × 3, float64 | 625.0 | 290.0 | 2.16× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,450.0 | 1,600.0 | 2.16× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 550.0 | 255.0 | 2.16× faster |
| minimum | 3 elements | 253.9 | 117.6 | 2.16× faster |
| integer operator.bitwise and | 3 elements, int64 | 268.0 | 124.1 | 2.16× faster |
| expm1 | 1,024 elements | 2,948.5 | 1,365.0 | 2.16× faster |
| integer operator.less equal | 3 elements, int64 | 262.9 | 121.7 | 2.16× faster |
| integer negative | 3 elements, int64 | 225.0 | 104.1 | 2.16× faster |
| bitwise not | 3 elements | 226.7 | 104.8 | 2.16× faster |
| maximum | 3 elements | 254.0 | 117.3 | 2.17× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,010.0 | 1,390.0 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 650.0 | 300.0 | 2.17× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 8,450.0 | 3,900.0 | 2.17× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 6,500.0 | 3,000.0 | 2.17× faster |
| Output reuse: add | 8 × 3, float64 | 390.0 | 180.0 | 2.17× faster |
| bitwise invert | 3 elements | 227.1 | 104.8 | 2.17× faster |
| integer operator.bitwise or | 3 elements, int64 | 267.5 | 123.4 | 2.17× faster |
| integer operator.less | 3 elements, int64 | 263.0 | 121.2 | 2.17× faster |
| Output reuse: divide | 8 × 3, float64 | 380.0 | 175.0 | 2.17× faster |
| Output reuse: multiply | 512 × 3, float64 | 630.0 | 290.0 | 2.17× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,000.0 | 460.0 | 2.17× faster |
| integer operator.not equal | 3 elements, int64 | 263.4 | 121.1 | 2.18× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 980.0 | 450.0 | 2.18× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 1,100.0 | 2.18× faster |
| exp | 1,024 elements | 2,295.5 | 1,051.0 | 2.18× faster |
| integer positive | 3 elements, int64 | 228.8 | 104.5 | 2.19× faster |
| Output reuse: floor divide | 512 × 3, float64 | 12,525.0 | 5,720.0 | 2.19× faster |
| integer operator.greater | 3 elements, int64 | 267.3 | 121.9 | 2.19× faster |
| linalg.norm | 1,024 elements | 1,210.1 | 551.8 | 2.19× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,000.0 | 2.20× faster |
| integer positive | 1,024 elements, int64 | 408.9 | 185.6 | 2.20× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,365.0 | 1,980.0 | 2.20× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,150.0 | 4,600.0 | 2.21× faster |
| integer operator.greater equal | 3 elements, int64 | 267.5 | 121.2 | 2.21× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,200.0 | 1,900.0 | 2.21× faster |
| integer operator.multiply | 1,024 elements, int64 | 779.7 | 352.2 | 2.21× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,550.0 | 700.0 | 2.21× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,550.0 | 699.9 | 2.21× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 8,200.0 | 3,700.0 | 2.22× faster |
| invert | 3 elements | 232.4 | 104.8 | 2.22× faster |
| around.decimals | 3 elements | 1,475.0 | 665.0 | 2.22× faster |
| positive | 3 elements | 229.0 | 103.1 | 2.22× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 1,350.0 | 2.22× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,350.0 | 2.22× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,000.0 | 900.0 | 2.22× faster |
| integer abs | 3 elements, int64 | 227.9 | 102.5 | 2.22× faster |
| logical not | 3 elements | 231.5 | 104.1 | 2.22× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| sign | 3 elements | 234.4 | 104.9 | 2.23× faster |
| integer operator.subtract | 3 elements, int64 | 262.5 | 117.4 | 2.24× faster |
| integer absolute | 3 elements, int64 | 228.9 | 102.1 | 2.24× faster |
| invert | 1,024 elements | 410.9 | 183.0 | 2.25× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,190.0 | 2,310.0 | 2.25× faster |
| variable-count repeat | 8 elements, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 800.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 800.0 | 2.25× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 799.9 | 2.25× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 620.0 | 275.0 | 2.25× faster |
| bitwise not | 1,024 elements | 412.4 | 182.9 | 2.25× faster |
| bitwise invert | 1,024 elements | 413.1 | 183.1 | 2.26× faster |
| integer operator.multiply | 3 elements, int64 | 258.4 | 114.2 | 2.26× faster |
| arctan | 1,024 elements | 3,584.5 | 1,582.5 | 2.27× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,020.0 | 450.0 | 2.27× faster |
| Output reuse: cos | 512 × 3, float64 | 4,160.0 | 1,830.0 | 2.27× faster |
| Arguments: interp period | 512 elements | 10,725.0 | 4,710.0 | 2.28× faster |
| integer operator.add | 3 elements, int64 | 261.7 | 114.9 | 2.28× faster |
| integer minimum | 3 elements, int64 | 246.8 | 108.2 | 2.28× faster |
| integer operator.remainder | 3 elements, int64 | 274.9 | 120.4 | 2.28× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,400.0 | 2,800.0 | 2.29× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 700.0 | 2.29× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,600.0 | 700.0 | 2.29× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 350.0 | 2.29× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 350.0 | 2.29× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 350.0 | 2.29× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 800.0 | 350.0 | 2.29× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,900.0 | 1,700.0 | 2.29× faster |
| Output reuse: subtract | 8 × 3, float64 | 390.0 | 170.0 | 2.29× faster |
| Output reuse: multiply | 8 × 3, float64 | 390.0 | 170.0 | 2.29× faster |
| integer maximum | 3 elements, int64 | 246.3 | 107.3 | 2.30× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,350.0 | 2.30× faster |
| indices | 32 × 32 | 2,299.5 | 1,001.0 | 2.30× faster |
| cos | 1,024 elements | 2,831.6 | 1,230.2 | 2.30× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,020.0 | 440.0 | 2.32× faster |
| Output reuse: fmax | 8 × 3, float64 | 395.0 | 170.0 | 2.32× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 300.0 | 129.0 | 2.33× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 5,200.0 | 2.33× faster |
| transpose | 16 × 64 | 282.0 | 121.0 | 2.33× faster |
| count nonzero | 3 elements | 218.0 | 93.5 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 700.0 | 300.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 700.0 | 300.0 | 2.33× faster |
| in-place bitwise xor | 1,024 elements | 700.0 | 300.0 | 2.33× faster |
| in-place right shift | 1,024 elements | 700.0 | 300.0 | 2.33× faster |
| linspace: retstep=True | 512 samples | 3,070.0 | 1,310.0 | 2.34× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 11,500.0 | 4,900.0 | 2.35× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,500.0 | 6,600.0 | 2.35× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 400.0 | 170.0 | 2.35× faster |
| Array method: all | 1,024 elements | 1,127.3 | 478.7 | 2.35× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| transpose | 1 × 3 | 285.5 | 121.0 | 2.36× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,250.0 | 1,800.0 | 2.36× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,600.0 | 6,600.0 | 2.36× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,600.0 | 6,600.0 | 2.36× faster |
| Arguments: tobytes order | 8 × 3, float64 | 260.0 | 110.0 | 2.36× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,300.0 | 5,200.0 | 2.37× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,510.0 | 5,270.0 | 2.37× faster |
| bool | scalar 3 | 184.0 | 77.5 | 2.37× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,850.0 | 1,200.0 | 2.38× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,200.0 | 6,400.0 | 2.38× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,200.0 | 6,400.0 | 2.38× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 950.0 | 400.0 | 2.38× faster |
| unravel index | 3 elements | 512.5 | 215.5 | 2.38× faster |
| sqrt | 3 elements | 224.3 | 94.2 | 2.38× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,200.0 | 4,700.0 | 2.38× faster |
| bool | scalar 1,024 | 183.5 | 77.0 | 2.38× faster |
| integer operator.positive | 1,024 elements, int64 | 427.8 | 179.5 | 2.38× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,300.0 | 6,400.0 | 2.39× faster |
| where | 1,024 elements | 1,088.6 | 455.3 | 2.39× faster |
| abs | 3 elements | 234.1 | 97.8 | 2.39× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,100.0 | 6,300.0 | 2.40× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,600.0 | 6,500.0 | 2.40× faster |
| Output reuse: remainder | 8 × 3, float64 | 600.0 | 250.0 | 2.40× faster |
| absolute | 3 elements | 234.9 | 97.8 | 2.40× faster |
| Output reuse: round | 8 × 3, float64 | 625.0 | 260.0 | 2.40× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,850.0 | 1,600.0 | 2.41× faster |
| 3D vector absolute value | pre-existing rows | 234.9 | 97.5 | 2.41× faster |
| linspace: dtype=bool | 512 samples | 3,715.0 | 1,540.0 | 2.41× faster |
| 2D vector absolute value | pre-existing rows | 233.7 | 96.7 | 2.42× faster |
| Output reuse: sum | 512 × 3, float64 | 4,050.0 | 1,670.0 | 2.43× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 700.0 | 2.43× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 700.0 | 2.43× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,950.0 | 800.0 | 2.44× faster |
| Output reuse: fmin | 8 × 3, float64 | 390.0 | 160.0 | 2.44× faster |
| negative | 3 elements | 233.4 | 95.6 | 2.44× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 450.0 | 2.44× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,160.0 | 2,520.0 | 2.44× faster |
| arcsin | 1,024 elements | 4,216.5 | 1,724.0 | 2.45× faster |
| Arguments: index range | 512 × 3, float64 | 17,145.0 | 7,000.0 | 2.45× faster |
| isclose | 1,024 elements | 10,596.0 | 4,307.0 | 2.46× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,400.0 | 2,600.0 | 2.46× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 1,500.0 | 2.47× faster |
| arccos | 1,024 elements | 4,380.5 | 1,769.2 | 2.48× faster |
| frombuffer.offset | 3 elements | 325.0 | 131.0 | 2.48× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,400.0 | 6,200.0 | 2.48× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 410.0 | 165.0 | 2.48× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,290.0 | 920.0 | 2.49× faster |
| nonzero | 3 elements | 391.5 | 157.0 | 2.49× faster |
| column stack | 1,024 elements | 2,282.0 | 914.5 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 999.9 | 400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 999.9 | 400.0 | 2.50× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 16,000.0 | 6,400.0 | 2.50× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,000.0 | 800.0 | 2.50× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 750.0 | 300.0 | 2.50× faster |
| in-place bitwise and | 3 elements | 500.0 | 200.0 | 2.50× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,800.0 | 6,300.0 | 2.51× faster |
| 2D vector unary plus | pre-existing rows | 243.1 | 96.8 | 2.51× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 9,300.0 | 3,700.0 | 2.51× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 16,100.0 | 6,400.0 | 2.52× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,600.0 | 6,200.0 | 2.52× faster |
| Output reuse: minimum | 8 × 3, float64 | 390.0 | 155.0 | 2.52× faster |
| integer operator.invert | 1,024 elements, int64 | 434.8 | 172.7 | 2.52× faster |
| integer operator.invert | 3 elements, int64 | 246.4 | 97.7 | 2.52× faster |
| remainder | 1,024 elements | 7,475.4 | 2,962.1 | 2.52× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,900.0 | 6,300.0 | 2.52× faster |
| integer operator.negative | 3 elements, int64 | 246.3 | 97.5 | 2.53× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,100.0 | 3,600.0 | 2.53× faster |
| take | 1,024 elements | 2,442.5 | 965.0 | 2.53× faster |
| logical or | 1,024 elements | 996.3 | 393.5 | 2.53× faster |
| frombuffer.offset | 1,024 elements | 333.0 | 131.5 | 2.53× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 1,500.0 | 2.53× faster |
| 3D vector unary plus | pre-existing rows | 245.3 | 96.8 | 2.53× faster |
| linspace: dtype=int64 | 512 samples | 4,080.0 | 1,610.0 | 2.53× faster |
| mod | 1,024 elements | 7,511.6 | 2,961.3 | 2.54× faster |
| Array method: min | 3 elements | 379.1 | 149.3 | 2.54× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,500.0 | 6,100.0 | 2.54× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,520.0 | 990.0 | 2.55× faster |
| integer operator.positive | 3 elements, int64 | 248.1 | 97.3 | 2.55× faster |
| Array method: max | 3 elements | 382.9 | 149.2 | 2.57× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,400.0 | 6,000.0 | 2.57× faster |
| logical xor | 1,024 elements | 911.7 | 354.7 | 2.57× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 700.0 | 2.57× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 900.0 | 350.0 | 2.57× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 360.0 | 140.0 | 2.57× faster |
| Output reuse: maximum | 8 × 3, float64 | 400.0 | 155.0 | 2.58× faster |
| fliplr | 1,024 elements | 268.5 | 104.0 | 2.58× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,290.0 | 2,815.0 | 2.59× faster |
| fliplr | 3 elements | 268.5 | 103.5 | 2.59× faster |
| allclose | 1,024 elements | 11,759.0 | 4,518.5 | 2.60× faster |
| linspace: array endpoints, axis=1 | 512 samples | 11,800.0 | 4,530.0 | 2.60× faster |
| reshape | 1,024 elements | 440.5 | 168.5 | 2.61× faster |
| integer operator.absolute | 3 elements, int64 | 246.1 | 94.1 | 2.62× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,300.0 | 2.62× faster |
| Output reuse: sin | 512 × 3, float64 | 4,530.0 | 1,730.0 | 2.62× faster |
| array equal | 1,024 elements | 1,304.0 | 497.5 | 2.62× faster |
| sum method: out | 8 × 4 × 3, float64 | 970.0 | 370.0 | 2.62× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,100.0 | 800.0 | 2.62× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,050.0 | 400.0 | 2.62× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,600.0 | 2,500.0 | 2.64× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 14,700.0 | 5,550.0 | 2.65× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,100.0 | 2,300.0 | 2.65× faster |
| integer true divide | 1,024 elements, int64 | 1,673.4 | 628.2 | 2.66× faster |
| integer divide | 1,024 elements, int64 | 1,673.2 | 628.0 | 2.66× faster |
| variable-count repeat | 8 elements, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 800.0 | 300.0 | 2.67× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 600.0 | 2.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,400.0 | 900.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 900.0 | 2.67× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 800.0 | 300.0 | 2.67× faster |
| in-place power | 1,024 elements | 800.0 | 300.0 | 2.67× faster |
| Output reuse: less | 8 × 3, float64 | 400.0 | 150.0 | 2.67× faster |
| divmod | 3 elements | 565.7 | 211.8 | 2.67× faster |
| intp | scalar 1,024 | 199.5 | 74.5 | 2.68× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 15,000.0 | 5,600.0 | 2.68× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 509.2 | 190.0 | 2.68× faster |
| sinh | 1,024 elements | 4,915.0 | 1,827.5 | 2.69× faster |
| diag | 32 elements | 951.5 | 353.5 | 2.69× faster |
| Output reuse: sinh | 512 × 3, float64 | 7,160.0 | 2,660.0 | 2.69× faster |
| Arguments: tobytes order | 512 × 3, float64 | 970.0 | 360.0 | 2.69× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 504.8 | 187.2 | 2.70× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,300.0 | 850.0 | 2.71× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,500.0 | 2,400.0 | 2.71× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,500.0 | 2,400.0 | 2.71× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,100.0 | 2,250.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 509.4 | 186.8 | 2.73× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,000.0 | 2,200.0 | 2.73× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 513.3 | 188.2 | 2.73× faster |
| 2D vector addition | indexed row, tuple as right operand | 508.4 | 186.2 | 2.73× faster |
| Array method: prod | 3 elements | 442.5 | 161.5 | 2.74× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,100.0 | 4,050.0 | 2.74× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,000.0 | 4,000.0 | 2.75× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 800.0 | 2.75× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,600.0 | 2,400.0 | 2.75× faster |
| matmul | 1,024 elements | 896.5 | 326.0 | 2.75× faster |
| int64 | scalar 3 | 206.5 | 75.0 | 2.75× faster |
| Arguments: index range | 8 × 3, float64 | 1,240.0 | 450.0 | 2.76× faster |
| 2D vector addition | indexed row, tuple as left operand | 513.1 | 186.1 | 2.76× faster |
| intp | scalar 3 | 207.5 | 75.0 | 2.77× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,300.0 | 2.77× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,340.0 | 4,090.0 | 2.77× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,150.0 | 3,300.0 | 2.77× faster |
| int64 | scalar 1,024 | 208.0 | 75.0 | 2.77× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,220.0 | 800.0 | 2.77× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,305.0 | 830.0 | 2.78× faster |
| Array method: sum | 1,024 elements | 576.2 | 207.4 | 2.78× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,693.2 | 608.5 | 2.78× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,310.0 | 830.0 | 2.78× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 509.8 | 183.1 | 2.78× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 534.6 | 192.0 | 2.78× faster |
| Output reuse: copysign | 8 × 3, float64 | 390.0 | 140.0 | 2.79× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 920.0 | 330.0 | 2.79× faster |
| where(condition): 2d | 512 × 2 | 4,240.0 | 1,520.0 | 2.79× faster |
| unravel index | 1,024 elements | 1,933.5 | 693.0 | 2.79× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,200.0 | 1,500.0 | 2.80× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,200.0 | 1,500.0 | 2.80× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 700.0 | 250.0 | 2.80× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 560.0 | 200.0 | 2.80× faster |
| array equiv | 1,024 elements | 1,463.5 | 522.5 | 2.80× faster |
| linspace: endpoint=False | 512 samples | 2,830.0 | 1,010.0 | 2.80× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 534.5 | 190.3 | 2.81× faster |
| squared distance | 1,024 elements | 1,341.9 | 477.4 | 2.81× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,270.0 | 4,715.0 | 2.81× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,700.0 | 3,800.0 | 2.82× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 537.0 | 190.6 | 2.82× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,100.0 | 1,100.0 | 2.82× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 501.2 | 177.6 | 2.82× faster |
| empty like | 1,024 elements | 341.5 | 121.0 | 2.82× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,800.0 | 1,700.0 | 2.82× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,800.0 | 1,700.0 | 2.82× faster |
| Array method: any | 3 elements | 747.0 | 264.5 | 2.82× faster |
| Arguments: reshape copy | 512 × 3, float64 | 990.0 | 350.0 | 2.83× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 534.6 | 188.9 | 2.83× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,200.0 | 3,250.0 | 2.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 850.0 | 300.0 | 2.83× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 850.0 | 300.0 | 2.83× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 14,200.0 | 5,000.0 | 2.84× faster |
| array equal | 3 elements | 901.0 | 316.5 | 2.85× faster |
| 3D vector addition | indexed row, tuple as right operand | 536.8 | 188.5 | 2.85× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 526.8 | 184.7 | 2.85× faster |
| 3D vector addition | indexed row, tuple as left operand | 535.1 | 187.5 | 2.85× faster |
| Output reuse: equal | 8 × 3, float64 | 400.0 | 140.0 | 2.86× faster |
| Output reuse: not equal | 8 × 3, float64 | 400.0 | 140.0 | 2.86× faster |
| Output reuse: greater equal | 8 × 3, float64 | 400.0 | 140.0 | 2.86× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 430.0 | 150.0 | 2.87× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 8,900.0 | 3,100.0 | 2.87× faster |
| reshape | 3 elements | 444.0 | 154.5 | 2.87× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,900.0 | 2,400.0 | 2.88× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,900.0 | 2,400.0 | 2.88× faster |
| outer | 1,024 elements | 7,091.5 | 2,466.5 | 2.88× faster |
| 2D vector negation | pre-existing rows | 251.7 | 87.4 | 2.88× faster |
| Output reuse: clip | 8 × 3, float64 | 1,240.0 | 430.0 | 2.88× faster |
| log2 | 1,024 elements | 3,112.5 | 1,079.0 | 2.88× faster |
| diag | 3 elements | 743.0 | 257.5 | 2.89× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 8,950.0 | 3,100.0 | 2.89× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,500.0 | 2,250.0 | 2.89× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,480.0 | 1,550.0 | 2.89× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,070.0 | 370.0 | 2.89× faster |
| 3D vector negation | pre-existing rows | 255.4 | 88.3 | 2.89× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 260.5 | 90.0 | 2.89× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,950.0 | 2,400.0 | 2.90× faster |
| Output reuse: var | 512 × 3, float64 | 13,415.0 | 4,630.0 | 2.90× faster |
| log | 1,024 elements | 3,126.0 | 1,078.5 | 2.90× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,800.0 | 2,000.0 | 2.90× faster |
| sort | 1,024 elements, non-monotonic, repeated | 11,462.5 | 3,947.5 | 2.90× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,750.0 | 3,700.0 | 2.91× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,400.0 | 2,200.0 | 2.91× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,000.0 | 2,400.0 | 2.92× faster |
| Output reuse: log | 512 × 3, float64 | 4,525.0 | 1,550.0 | 2.92× faster |
| eye | 32 × 32 | 1,014.5 | 347.5 | 2.92× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 730.0 | 250.0 | 2.92× faster |
| vstack | 1,024 elements | 1,909.5 | 652.5 | 2.93× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,050.0 | 4,800.0 | 2.93× faster |
| Output reuse: less equal | 8 × 3, float64 | 410.0 | 140.0 | 2.93× faster |
| Output reuse: greater | 8 × 3, float64 | 410.0 | 140.0 | 2.93× faster |
| sort | 3 elements, non-monotonic | 589.0 | 201.0 | 2.93× faster |
| Arguments: index tuple | 8 × 3, float64 | 910.0 | 310.0 | 2.94× faster |
| column stack | 3 elements | 1,261.0 | 429.0 | 2.94× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 528.8 | 179.8 | 2.94× faster |
| log1p | 1,024 elements | 4,851.0 | 1,641.0 | 2.96× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,060.0 | 2,385.0 | 2.96× faster |
| Array method: astype | 1,024 elements | 628.0 | 212.1 | 2.96× faster |
| clip | 1,024 elements | 1,927.4 | 648.5 | 2.97× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,950.0 | 2,000.0 | 2.97× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,550.0 | 2,200.0 | 2.98× faster |
| eye | 2 × 2 | 727.0 | 243.5 | 2.99× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,240.0 | 750.0 | 2.99× faster |
| Arguments: var correction | 512 × 3, float64 | 13,395.0 | 4,480.0 | 2.99× faster |
| matmul | 3 elements | 464.6 | 155.1 | 3.00× faster |
| variable-count repeat | 8 elements, float64, contiguous | 900.0 | 300.0 | 3.00× faster |
| variable-count repeat | 8 elements, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 500.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,600.0 | 2,200.0 | 3.00× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,600.0 | 2,200.0 | 3.00× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,830.0 | 610.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 800.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 600.0 | 200.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 600.0 | 200.0 | 3.00× faster |
| in-place power | 3 elements | 300.0 | 100.0 | 3.00× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,500.0 | 500.0 | 3.00× faster |
| Arguments: index tuple | 512 × 3, float64 | 930.0 | 310.0 | 3.00× faster |
| Output reuse: hypot | 8 × 3, float64 | 450.0 | 150.0 | 3.00× faster |
| array equiv | 3 elements | 1,149.5 | 383.0 | 3.00× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,525.0 | 4,490.0 | 3.01× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,070.0 | 1,350.0 | 3.01× faster |
| Output reuse: positive | 512 × 3, float64 | 785.0 | 260.0 | 3.02× faster |
| arctan2 | 1,024 elements | 8,655.2 | 2,859.2 | 3.03× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,850.0 | 610.0 | 3.03× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,670.0 | 550.0 | 3.04× faster |
| random.rand | 3 elements | 392.5 | 129.0 | 3.04× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,575.0 | 4,460.0 | 3.04× faster |
| random.rand | 1,024 elements | 3,772.5 | 1,231.0 | 3.06× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,600.0 | 1,500.0 | 3.07× faster |
| 2D vector addition | existing row, tuple as left operand | 419.2 | 135.8 | 3.09× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 414.9 | 134.3 | 3.09× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,400.0 | 1,100.0 | 3.09× faster |
| isneginf | 1,024 elements | 1,280.5 | 414.0 | 3.09× faster |
| 2D vector subtraction | existing row, tuple as left operand | 420.6 | 135.6 | 3.10× faster |
| Output reuse: std | 512 × 3, float64 | 13,905.0 | 4,480.0 | 3.10× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 421.6 | 135.7 | 3.11× faster |
| 2D vector addition | existing row, tuple as right operand | 417.9 | 134.5 | 3.11× faster |
| diff | 1,024 elements | 1,558.0 | 501.0 | 3.11× faster |
| vstack | 3 elements | 1,343.5 | 432.0 | 3.11× faster |
| 2D vector subtraction | existing row, tuple as right operand | 424.9 | 136.4 | 3.12× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,250.0 | 400.0 | 3.12× faster |
| Arguments: take clip | 512 × 3, float64 | 3,690.0 | 1,180.0 | 3.13× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,950.0 | 1,900.0 | 3.13× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,700.0 | 1,500.0 | 3.13× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,900.1 | 2,200.0 | 3.14× faster |
| trace | 32 × 32 | 727.5 | 231.5 | 3.14× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,100.0 | 350.0 | 3.14× faster |
| Arguments: searchsorted right | 8 elements | 645.0 | 205.0 | 3.15× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,670.0 | 1,480.0 | 3.16× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,950.0 | 2,200.0 | 3.16× faster |
| Arguments: reshape copy | 8 × 3, float64 | 695.0 | 220.0 | 3.16× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 419.5 | 132.5 | 3.17× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,000.0 | 2,200.0 | 3.18× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,050.0 | 1,900.0 | 3.18× faster |
| 3D vector addition | existing row, tuple as left operand | 437.6 | 137.3 | 3.19× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,530.0 | 480.0 | 3.19× faster |
| 3D vector subtraction | existing row, tuple as right operand | 444.1 | 138.8 | 3.20× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 500.0 | 3.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 800.0 | 250.0 | 3.20× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 800.0 | 250.0 | 3.20× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,100.0 | 1,900.0 | 3.21× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,100.0 | 1,900.0 | 3.21× faster |
| 3D vector addition | existing row, tuple as right operand | 437.6 | 136.3 | 3.21× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 441.8 | 137.4 | 3.22× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,255.0 | 390.0 | 3.22× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 438.7 | 136.0 | 3.23× faster |
| operator.matmul | 1,024 elements | 927.5 | 287.5 | 3.23× faster |
| Arguments: std correction | 512 × 3, float64 | 13,995.0 | 4,320.0 | 3.24× faster |
| 3D vector subtraction | existing row, tuple as left operand | 446.0 | 137.4 | 3.25× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,415.0 | 1,360.0 | 3.25× faster |
| linalg.det | 32 × 32 | 6,342.7 | 1,951.7 | 3.25× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,300.0 | 400.0 | 3.25× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,300.0 | 400.0 | 3.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 650.0 | 200.0 | 3.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 650.0 | 200.0 | 3.25× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 409.8 | 125.9 | 3.25× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 436.8 | 134.1 | 3.26× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 20,200.0 | 6,200.0 | 3.26× faster |
| diff | 3 elements | 1,274.0 | 390.5 | 3.26× faster |
| Arguments: std dtype | 512 × 3, float64 | 14,145.0 | 4,310.0 | 3.28× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 13,300.0 | 4,050.0 | 3.28× faster |
| Arguments: std ddof | 512 × 3, float64 | 14,220.0 | 4,330.0 | 3.28× faster |
| random.uniform | 1,024 elements | 4,540.5 | 1,381.5 | 3.29× faster |
| trace | 1 × 3 | 716.5 | 218.0 | 3.29× faster |
| integer divide | 3 elements, int64 | 519.8 | 158.0 | 3.29× faster |
| determinant | 32 × 32 | 6,368.8 | 1,932.1 | 3.30× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,880.0 | 570.0 | 3.30× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 13,200.0 | 4,000.0 | 3.30× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 424.8 | 127.5 | 3.33× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 900.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,000.0 | 2,100.0 | 3.33× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,000.0 | 6,000.0 | 3.33× faster |
| in-place bitwise xor | 3 elements | 500.0 | 150.0 | 3.33× faster |
| Output reuse: stack | 8 × 3, float64 | 1,600.0 | 480.0 | 3.33× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,720.0 | 515.0 | 3.34× faster |
| count nonzero | 1,024 elements | 583.0 | 174.5 | 3.34× faster |
| cumprod | 1,024 elements | 4,254.6 | 1,270.5 | 3.35× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,745.0 | 520.0 | 3.36× faster |
| integer true divide | 3 elements, int64 | 532.5 | 158.2 | 3.37× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,100.0 | 2,700.0 | 3.37× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,050.0 | 1,200.0 | 3.38× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,700.0 | 799.9 | 3.38× faster |
| dot | 1,024 elements | 812.6 | 240.0 | 3.39× faster |
| Arguments: unique equal nan | 512 elements | 7,690.0 | 2,270.0 | 3.39× faster |
| positive | 1,024 elements | 631.3 | 185.8 | 3.40× faster |
| in-place mod | 1,024 elements | 1,700.0 | 500.0 | 3.40× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,200.0 | 2,700.0 | 3.41× faster |
| Output reuse: mean | 512 × 3, float64 | 5,225.0 | 1,530.0 | 3.42× faster |
| rollaxis | 1 × 3 | 509.0 | 147.5 | 3.45× faster |
| Array protocol: iter | 3 int64 elements | 391.2 | 113.2 | 3.46× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,680.0 | 485.0 | 3.46× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,900.0 | 1,700.0 | 3.47× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,900.0 | 1,700.0 | 3.47× faster |
| Array protocol: iter | 1,024 int64 elements | 19,296.0 | 5,542.8 | 3.48× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,634.0 | 5,634.8 | 3.48× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,940.0 | 1,130.0 | 3.49× faster |
| inner | 1,024 elements | 954.5 | 273.5 | 3.49× faster |
| stack | 1,024 elements | 1,831.5 | 524.1 | 3.49× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 447.1 | 127.8 | 3.50× faster |
| take | 3 elements | 621.0 | 177.5 | 3.50× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 700.0 | 200.0 | 3.50× faster |
| in-place bitwise and | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| in-place bitwise or | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| Output reuse: argmin | 8 × 3, float64 | 630.0 | 180.0 | 3.50× faster |
| identity | 32 × 32 | 1,314.0 | 375.0 | 3.50× faster |
| rollaxis | 16 × 64 | 518.0 | 147.5 | 3.51× faster |
| distance | 1,024 elements | 1,807.6 | 514.5 | 3.51× faster |
| sin | 1,024 elements | 4,096.6 | 1,163.5 | 3.52× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,230.0 | 1,200.0 | 3.52× faster |
| cross | 1,024 × 3 | 16,741.5 | 4,748.7 | 3.53× faster |
| Output reuse: argmax | 8 × 3, float64 | 635.0 | 180.0 | 3.53× faster |
| meshgrid | two 32-element vectors | 6,970.5 | 1,972.0 | 3.53× faster |
| where | 3 elements | 489.7 | 138.3 | 3.54× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,070.0 | 1,995.0 | 3.54× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| integer operator.matmul | 3 elements, int64 | 483.1 | 136.0 | 3.55× faster |
| moveaxis | 1 × 3 | 1,675.0 | 471.5 | 3.55× faster |
| all | 1,024 elements | 1,554.9 | 435.8 | 3.57× faster |
| broadcast arrays | 3 elements | 842.5 | 236.0 | 3.57× faster |
| Output reuse: prod | 512 × 3, float64 | 3,820.0 | 1,070.0 | 3.57× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 950.0 | 3.58× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 950.0 | 3.58× faster |
| broadcast arrays | 1,024 elements | 843.5 | 235.5 | 3.58× faster |
| moveaxis | 16 × 64 | 1,695.5 | 472.0 | 3.59× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 2,700.0 | 3.59× faster |
| Arguments: astype dtype | 512 × 3, float64 | 900.0 | 250.0 | 3.60× faster |
| vecdot | 3 elements | 443.0 | 122.5 | 3.62× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,450.0 | 400.0 | 3.62× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,450.0 | 400.0 | 3.62× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,900.0 | 800.0 | 3.62× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 9,800.0 | 2,700.0 | 3.63× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 800.0 | 220.0 | 3.64× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 840.0 | 230.0 | 3.65× faster |
| ravel multi index | 3 elements | 650.5 | 178.0 | 3.65× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 860.0 | 235.0 | 3.66× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,250.0 | 2,800.0 | 3.66× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,120.0 | 305.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,950.0 | 800.0 | 3.69× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 9,810.0 | 2,660.0 | 3.69× faster |
| Output reuse: take | 512 × 3, float64 | 3,430.0 | 930.0 | 3.69× faster |
| squared length | 1,024 elements | 849.5 | 230.1 | 3.69× faster |
| flatnonzero | 3 elements | 773.5 | 209.0 | 3.70× faster |
| Arguments: full like shape | 8 × 3, float64 | 815.0 | 220.0 | 3.70× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,600.0 | 700.0 | 3.71× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,300.0 | 350.0 | 3.71× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,600.0 | 700.0 | 3.71× faster |
| identity | 2 × 2 | 1,015.5 | 272.5 | 3.73× faster |
| arcsinh | 1,024 elements | 6,814.0 | 1,828.0 | 3.73× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,850.0 | 1,300.0 | 3.73× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,120.0 | 300.0 | 3.73× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,650.0 | 440.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 399.9 | 3.75× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 850.0 | 3.76× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,900.0 | 1,300.0 | 3.77× faster |
| argmax | 1,024 elements | 1,183.0 | 313.0 | 3.78× faster |
| unique: return index | 512 elements | 13,060.0 | 3,455.0 | 3.78× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,550.0 | 410.0 | 3.78× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,655.0 | 1,230.0 | 3.78× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,650.0 | 700.0 | 3.79× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,630.0 | 430.0 | 3.79× faster |
| degrees | 1,024 elements | 1,194.5 | 314.8 | 3.79× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 570.0 | 150.0 | 3.80× faster |
| rad2deg | 1,024 elements | 1,193.4 | 313.9 | 3.80× faster |
| integer operator.true divide | 3 elements, int64 | 531.1 | 139.5 | 3.81× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,905.0 | 760.0 | 3.82× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,405.0 | 1,670.0 | 3.84× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,575.0 | 1,450.0 | 3.84× faster |
| full like | 3 elements | 623.5 | 162.0 | 3.85× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,800.0 | 2,800.0 | 3.86× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,700.0 | 700.0 | 3.86× faster |
| full | 3 elements | 482.0 | 124.5 | 3.87× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,170.0 | 560.0 | 3.88× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,870.0 | 480.0 | 3.90× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 780.0 | 200.0 | 3.90× faster |
| ptp | 1,024 elements | 1,557.0 | 398.5 | 3.91× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,330.0 | 340.0 | 3.91× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,800.0 | 460.0 | 3.91× faster |
| Array protocol: repr | 1,024 int64 elements | 15,723.0 | 4,016.6 | 3.91× faster |
| broadcast shapes | 3 elements | 804.5 | 205.5 | 3.91× faster |
| interp.unordered | 3 elements | 641.5 | 163.0 | 3.94× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,150.0 | 800.0 | 3.94× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,150.0 | 799.9 | 3.94× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,300.0 | 330.0 | 3.94× faster |
| Arguments: ones like shape | 8 × 3, float64 | 830.0 | 210.0 | 3.95× faster |
| around | 1,024 elements | 846.0 | 214.0 | 3.95× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,100.0 | 530.0 | 3.96× faster |
| isposinf | 1,024 elements | 1,651.5 | 414.0 | 3.99× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 799.9 | 200.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,400.0 | 350.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 350.0 | 4.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 550.0 | 4.00× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,800.0 | 450.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 800.0 | 200.0 | 4.00× faster |
| broadcast shapes | 1,024 elements | 820.0 | 204.5 | 4.01× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,610.0 | 400.0 | 4.03× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,370.0 | 1,330.0 | 4.04× faster |
| stack | 3 elements | 1,364.9 | 337.7 | 4.04× faster |
| searchsorted | 3 elements | 588.5 | 145.0 | 4.06× faster |
| sin out | 512 elements | 2,720.0 | 670.0 | 4.06× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,100.0 | 270.0 | 4.07× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,080.0 | 510.0 | 4.08× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,755.0 | 430.0 | 4.08× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,450.0 | 1,330.0 | 4.10× faster |
| repeat | 3 elements | 572.5 | 139.5 | 4.10× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,300.0 | 799.9 | 4.13× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| Arguments: take wrap | 512 × 3, float64 | 4,730.0 | 1,140.0 | 4.15× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,500.0 | 600.0 | 4.17× faster |
| Array method: sum | 3 elements | 376.4 | 89.9 | 4.19× faster |
| operator.matmul | 3 elements | 489.0 | 116.5 | 4.20× faster |
| cumsum | 1,024 elements | 4,244.0 | 1,010.5 | 4.20× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,100.0 | 500.0 | 4.20× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 500.0 | 4.20× faster |
| hypot | 1,024 elements | 3,027.7 | 720.4 | 4.20× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,770.0 | 420.0 | 4.21× faster |
| Array method: mean | 1,024 elements | 1,553.0 | 368.5 | 4.21× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 13,700.0 | 3,250.0 | 4.22× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 400.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,700.0 | 400.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| Array method: all | 3 elements | 636.5 | 149.1 | 4.27× faster |
| interp | 3 elements | 653.5 | 153.0 | 4.27× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 350.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 350.0 | 4.29× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 350.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 350.0 | 4.29× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 350.0 | 4.29× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 700.0 | 4.29× faster |
| ix  | 1,024 elements | 1,468.8 | 340.5 | 4.31× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,300.0 | 300.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,300.0 | 300.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,300.0 | 300.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,300.0 | 300.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,300.0 | 300.0 | 4.33× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,600.0 | 600.0 | 4.33× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,170.0 | 500.0 | 4.34× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 13,500.0 | 3,100.0 | 4.35× faster |
| Array protocol: contains | 1,024 int64 elements | 1,131.7 | 259.6 | 4.36× faster |
| log10 | 1,024 elements | 4,699.5 | 1,076.5 | 4.37× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,500.0 | 800.0 | 4.38× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,500.0 | 799.9 | 4.38× faster |
| round | 1,024 elements | 810.4 | 185.1 | 4.38× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,200.0 | 500.0 | 4.40× faster |
| Output reuse: log10 | 512 × 3, float64 | 6,830.0 | 1,550.0 | 4.41× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,360.0 | 760.0 | 4.42× faster |
| hstack | 1,024 elements | 1,440.2 | 325.7 | 4.42× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 700.0 | 4.43× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,335.0 | 750.0 | 4.45× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 30,995.0 | 6,965.0 | 4.45× faster |
| broadcast to | 1,024 elements | 1,472.0 | 330.5 | 4.45× faster |
| expand dims | 3 elements | 1,024.5 | 230.0 | 4.45× faster |
| 2D vector cross product | pre-existing rows | 312.7 | 70.2 | 4.45× faster |
| expand dims | 1,024 elements | 1,029.5 | 230.5 | 4.47× faster |
| ix  | 3 elements | 1,467.1 | 326.6 | 4.49× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,700.0 | 600.0 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 900.0 | 200.0 | 4.50× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,220.0 | 490.0 | 4.53× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,500.0 | 550.0 | 4.55× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 31,375.0 | 6,900.0 | 4.55× faster |
| Array method: any | 1,024 elements | 1,223.0 | 268.0 | 4.56× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| broadcast to | 3 elements | 1,518.5 | 332.0 | 4.57× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,315.0 | 720.0 | 4.60× faster |
| argmin | 3 elements | 665.0 | 144.0 | 4.62× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,850.0 | 400.0 | 4.62× faster |
| nansum | 1,024 elements, finite/NaN | 4,442.0 | 959.0 | 4.63× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,530.0 | 330.0 | 4.64× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 27,815.0 | 5,990.0 | 4.64× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,560.0 | 550.0 | 4.65× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,445.0 | 310.0 | 4.66× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,400.0 | 300.0 | 4.67× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,570.0 | 550.0 | 4.67× faster |
| interp.unordered | 1,024 elements | 49,807.0 | 10,597.0 | 4.70× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,890.0 | 610.0 | 4.74× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,470.0 | 310.0 | 4.74× faster |
| ravel multi index | 1,024 elements | 3,683.5 | 776.5 | 4.74× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,900.0 | 400.0 | 4.75× faster |
| std | 1,024 elements | 5,869.0 | 1,228.0 | 4.78× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,530.0 | 320.0 | 4.78× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,900.0 | 2,070.0 | 4.78× faster |
| fabs | 1,024 elements | 1,532.5 | 320.0 | 4.79× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,510.0 | 5,950.0 | 4.79× faster |
| array split | 1,024 elements | 3,836.5 | 797.0 | 4.81× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,450.0 | 300.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,450.0 | 300.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,450.0 | 300.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,450.0 | 300.0 | 4.83× faster |
| argmax | 3 elements | 675.0 | 139.5 | 4.84× faster |
| Output reuse: amax | 8 × 3, float64 | 1,260.0 | 260.0 | 4.85× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,915.0 | 2,040.0 | 4.86× faster |
| split | 1,024 elements | 4,257.5 | 874.0 | 4.87× faster |
| around | 3 elements | 667.5 | 136.5 | 4.89× faster |
| array split | 3 elements | 3,236.5 | 661.0 | 4.90× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,400.0 | 1,100.0 | 4.91× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,400.0 | 1,100.0 | 4.91× faster |
| amax | 1,024 elements | 962.6 | 195.6 | 4.92× faster |
| amin | 1,024 elements | 962.0 | 195.2 | 4.93× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 13,800.0 | 2,800.0 | 4.93× faster |
| sum | 1,024 elements | 1,069.5 | 216.9 | 4.93× faster |
| inner | 3 elements | 525.5 | 106.5 | 4.93× faster |
| split | 3 elements | 3,659.0 | 741.5 | 4.93× faster |
| argsort | 3 elements, non-monotonic | 771.5 | 155.5 | 4.96× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,900.0 | 2,800.0 | 4.96× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,140.0 | 5,040.0 | 4.99× faster |
| nonzero | 1,024 elements | 2,946.5 | 589.5 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,650.0 | 330.0 | 5.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,500.0 | 300.0 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,500.0 | 500.0 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,500.0 | 500.0 | 5.00× faster |
| in-place mod | 3 elements | 500.0 | 100.0 | 5.00× faster |
| in-place bitwise or | 3 elements | 500.0 | 100.0 | 5.00× faster |
| in-place right shift | 3 elements | 500.0 | 100.0 | 5.00× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,170.0 | 5,030.0 | 5.00× faster |
| meshgrid | two 3-element vectors | 6,292.0 | 1,254.5 | 5.02× faster |
| zeros like | 1,024 elements | 854.8 | 168.7 | 5.07× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,550.0 | 500.0 | 5.10× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,350.0 | 460.0 | 5.11× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,800.0 | 2,700.0 | 5.11× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 13,800.0 | 2,700.0 | 5.11× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,845.0 | 360.0 | 5.12× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,900.0 | 2,700.0 | 5.15× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,860.0 | 555.0 | 5.15× faster |
| Output reuse: amin | 8 × 3, float64 | 1,290.0 | 250.0 | 5.16× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| zeros like: dtype=int | 512 elements | 880.0 | 170.0 | 5.18× faster |
| zeros like: dtype=float | 512 elements | 880.0 | 170.0 | 5.18× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 14,500.0 | 2,800.0 | 5.18× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,890.0 | 4,990.0 | 5.19× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,500.0 | 1,060.0 | 5.19× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 25,855.0 | 4,980.0 | 5.19× faster |
| Output reuse: logical and | 8 × 3, float64 | 935.0 | 180.0 | 5.19× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,200.0 | 1,000.0 | 5.20× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,600.0 | 500.0 | 5.20× faster |
| zeros like: dtype=bool | 8 elements | 730.0 | 140.0 | 5.21× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 14,100.0 | 2,700.0 | 5.22× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,515.0 | 5,050.0 | 5.25× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,500.0 | 2,750.0 | 5.27× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,500.0 | 2,750.0 | 5.27× faster |
| flatnonzero | 1,024 elements | 3,416.0 | 646.0 | 5.29× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 26,675.0 | 5,040.0 | 5.29× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,300.0 | 2,700.0 | 5.30× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,300.0 | 1,000.0 | 5.30× faster |
| array | 1,024 elements | 20,975.0 | 3,951.5 | 5.31× faster |
| 3D vector dot product | pre-existing rows | 383.4 | 71.9 | 5.33× faster |
| dot | 3 elements | 383.4 | 71.9 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,600.0 | 300.0 | 5.33× faster |
| Array method: mean | 3 elements | 1,325.0 | 247.0 | 5.36× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,510.0 | 840.0 | 5.37× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 14,500.0 | 2,700.0 | 5.37× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,500.0 | 650.0 | 5.38× faster |
| 2D vector dot product | pre-existing rows | 381.7 | 70.7 | 5.40× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,400.0 | 1,000.0 | 5.40× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 499.9 | 5.40× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,175.0 | 5,020.0 | 5.41× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 14,700.0 | 2,700.0 | 5.44× faster |
| interp | 1,024 elements | 4,786.0 | 879.0 | 5.44× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,000.0 | 1,100.0 | 5.45× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,365.0 | 5,000.0 | 5.47× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,200.0 | 950.0 | 5.47× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,200.0 | 400.0 | 5.50× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,200.0 | 400.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,650.0 | 300.0 | 5.50× faster |
| Output reuse: radians | 512 × 3, float64 | 1,650.0 | 300.0 | 5.50× faster |
| round | 3 elements | 598.2 | 108.7 | 5.50× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,400.0 | 250.0 | 5.60× faster |
| argwhere | 1,024 elements | 3,987.9 | 711.8 | 5.60× faster |
| zeros like: dtype=float | 8 elements | 730.0 | 130.0 | 5.62× faster |
| radians | 1,024 elements | 1,190.9 | 211.9 | 5.62× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,250.0 | 400.0 | 5.62× faster |
| zeros like: dtype=bool | 512 elements | 790.0 | 140.0 | 5.64× faster |
| deg2rad | 1,024 elements | 1,194.7 | 211.7 | 5.64× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,205.0 | 390.0 | 5.65× faster |
| zeros like: dtype=int | 8 elements | 735.0 | 130.0 | 5.65× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,100.0 | 900.0 | 5.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,400.0 | 600.0 | 5.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,400.0 | 600.0 | 5.67× faster |
| Output reuse: logical xor | 8 × 3, float64 | 910.0 | 160.0 | 5.69× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,300.0 | 400.0 | 5.75× faster |
| argmin | 1,024 elements | 1,186.0 | 205.5 | 5.77× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,540.0 | 440.0 | 5.77× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,200.0 | 900.0 | 5.78× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,450.0 | 250.0 | 5.80× faster |
| Output reuse: logical or | 8 × 3, float64 | 930.0 | 160.0 | 5.81× faster |
| Output reuse: cumprod | 512 × 3, float64 | 7,750.0 | 1,330.0 | 5.83× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,295.0 | 565.0 | 5.83× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,580.0 | 440.0 | 5.86× faster |
| unique: return index, return counts, return inverse | 512 elements | 21,015.0 | 3,570.0 | 5.89× faster |
| ones like | 3 elements | 753.5 | 127.5 | 5.91× faster |
| Arguments: unique options | 512 elements | 20,525.0 | 3,460.0 | 5.93× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| in-place left shift | 3 elements | 600.0 | 100.0 | 6.00× faster |
| ones | 3 elements | 527.2 | 87.4 | 6.03× faster |
| searchsorted | 1,024 elements | 9,575.0 | 1,586.0 | 6.04× faster |
| Arguments: interp period | 8 elements | 5,750.0 | 950.0 | 6.05× faster |
| random.uniform | 3 elements | 1,056.0 | 174.0 | 6.07× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,095.0 | 180.0 | 6.08× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,050.0 | 500.0 | 6.10× faster |
| ptp | 3 elements | 1,316.5 | 214.0 | 6.15× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,050.0 | 170.0 | 6.18× faster |
| Output reuse: sum | 8 × 3, float64 | 1,175.0 | 190.0 | 6.18× faster |
| diagflat | 32 elements | 2,552.5 | 412.5 | 6.19× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,500.0 | 400.0 | 6.25× faster |
| random.randint | 1,024 elements | 8,051.5 | 1,283.5 | 6.27× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,705.0 | 430.0 | 6.29× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,450.0 | 230.0 | 6.30× faster |
| Output reuse: prod | 8 × 3, float64 | 1,140.0 | 180.0 | 6.33× faster |
| cumsum | 3 elements | 873.5 | 137.5 | 6.35× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 800.0 | 6.38× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 250.0 | 6.40× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,350.0 | 210.0 | 6.43× faster |
| unique: return index | 8 elements | 2,765.0 | 430.0 | 6.43× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,810.0 | 280.0 | 6.46× faster |
| mean | 1,024 elements | 1,792.0 | 273.5 | 6.55× faster |
| prod | 3 elements | 881.0 | 133.0 | 6.62× faster |
| outer | 3 elements | 1,195.0 | 180.0 | 6.64× faster |
| isneginf | 3 elements | 858.0 | 127.5 | 6.73× faster |
| 3D vector squared length | pre-existing rows | 420.8 | 62.0 | 6.79× faster |
| squared length | 3 elements | 421.6 | 61.8 | 6.82× faster |
| Output reuse: isneginf | 8 × 3, float64 | 890.0 | 130.0 | 6.85× faster |
| Output reuse: any | 8 × 3, float64 | 1,200.0 | 175.0 | 6.86× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 13,595.5 | 1,979.0 | 6.87× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,580.0 | 375.0 | 6.88× faster |
| tile | 1,024 elements | 2,188.0 | 317.0 | 6.90× faster |
| linspace: dtype=int64 | 8 samples | 3,260.0 | 470.0 | 6.94× faster |
| hstack | 3 elements | 975.8 | 140.4 | 6.95× faster |
| 2D vector squared length | pre-existing rows | 421.3 | 60.6 | 6.95× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,400.0 | 200.0 | 7.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,500.0 | 500.0 | 7.00× faster |
| clip | 3 elements | 1,190.0 | 169.6 | 7.02× faster |
| Output reuse: all | 8 × 3, float64 | 1,200.0 | 170.0 | 7.06× faster |
| zeros like | 3 elements | 680.3 | 96.3 | 7.06× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,240.0 | 175.0 | 7.09× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,570.0 | 360.0 | 7.14× faster |
| interp.periodic | 3 elements | 5,695.5 | 797.5 | 7.14× faster |
| diagflat | 3 elements | 2,225.5 | 310.5 | 7.17× faster |
| any | 3 elements | 1,187.5 | 165.0 | 7.20× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,150.0 | 700.0 | 7.36× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,030.0 | 140.0 | 7.36× faster |
| indices | 2 × 2 | 1,493.0 | 201.5 | 7.41× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,200.0 | 700.0 | 7.43× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,715.0 | 1,710.0 | 7.44× faster |
| Arguments: index memoryview | 8 × 3, float64 | 970.0 | 130.0 | 7.46× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,440.0 | 1,660.0 | 7.49× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 200.0 | 7.50× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,050.0 | 1,600.0 | 7.53× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,130.0 | 150.0 | 7.53× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,435.0 | 1,650.0 | 7.54× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,670.0 | 220.0 | 7.59× faster |
| linspace: dtype=float64 | 8 samples | 2,810.0 | 370.0 | 7.59× faster |
| cumprod | 3 elements | 812.4 | 106.1 | 7.66× faster |
| amax | 3 elements | 838.2 | 108.8 | 7.70× faster |
| amin | 3 elements | 844.8 | 106.2 | 7.95× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,200.0 | 150.0 | 8.00× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,150.0 | 1,500.0 | 8.10× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,310.0 | 160.0 | 8.19× faster |
| linspace: dtype=bool | 8 samples | 3,000.0 | 360.0 | 8.33× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,110.0 | 250.0 | 8.44× faster |
| roll | 1,024 elements | 3,846.0 | 455.0 | 8.45× faster |
| isposinf | 3 elements | 1,083.5 | 126.5 | 8.57× faster |
| 3D vector squared distance | pre-existing rows | 660.9 | 76.1 | 8.68× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,740.0 | 200.0 | 8.70× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,740.0 | 200.0 | 8.70× faster |
| squared distance | 3 elements | 666.3 | 76.3 | 8.73× faster |
| sum | 3 elements | 871.2 | 99.6 | 8.75× faster |
| linspace: endpoint=False | 8 samples | 2,420.0 | 270.0 | 8.96× faster |
| linspace: retstep=True | 8 samples | 2,600.0 | 290.0 | 8.97× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,600.0 | 400.0 | 9.00× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,940.0 | 880.0 | 9.02× faster |
| linspace | 1,024 elements | 3,193.2 | 352.3 | 9.06× faster |
| 2D vector squared distance | pre-existing rows | 667.6 | 73.0 | 9.15× faster |
| Output reuse: any | 512 × 3, float64 | 4,310.0 | 470.0 | 9.17× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 400.0 | 9.25× faster |
| 3D vector distance | pre-existing rows | 1,069.1 | 115.5 | 9.26× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,500.0 | 700.0 | 9.29× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,500.0 | 700.0 | 9.29× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,500.0 | 700.0 | 9.29× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,115.0 | 120.0 | 9.29× faster |
| distance | 3 elements | 1,064.2 | 113.8 | 9.35× faster |
| nansum | 3 elements, finite/NaN | 2,229.5 | 237.5 | 9.39× faster |
| 2D vector distance | pre-existing rows | 1,069.3 | 113.5 | 9.42× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,600.0 | 700.0 | 9.43× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,900.0 | 200.0 | 9.50× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,210.0 | 230.0 | 9.61× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,220.0 | 230.0 | 9.65× faster |
| any | 1,024 elements | 1,616.5 | 166.0 | 9.74× faster |
| Output reuse: all | 512 × 3, float64 | 4,600.0 | 470.0 | 9.79× faster |
| 3D vector length (norm) | pre-existing rows | 773.6 | 78.5 | 9.85× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,900.0 | 700.0 | 9.86× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,900.1 | 700.0 | 9.86× faster |
| linalg.norm | 3 elements | 776.6 | 78.4 | 9.91× faster |
| random.randint | 3 elements | 2,353.5 | 234.5 | 10.04× faster |
| all | 3 elements | 1,060.2 | 105.6 | 10.04× faster |
| 2D vector length (norm) | pre-existing rows | 776.3 | 76.9 | 10.09× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,720.0 | 170.0 | 10.12× faster |
| mean | 3 elements | 1,559.5 | 154.0 | 10.13× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,150.0 | 700.0 | 10.21× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 13,350.0 | 1,295.0 | 10.31× faster |
| determinant | 3 × 3 | 1,405.6 | 136.0 | 10.34× faster |
| linalg.det | 3 × 3 | 1,432.0 | 136.3 | 10.51× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,825.0 | 170.0 | 10.74× faster |
| Output reuse: mean | 8 × 3, float64 | 2,210.0 | 200.0 | 11.05× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,900.1 | 600.0 | 11.50× faster |
| tile | 3 elements | 1,664.5 | 143.0 | 11.64× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,520.0 | 130.0 | 11.69× faster |
| unique: return counts | 8 elements | 4,820.0 | 390.0 | 12.36× faster |
| Output reuse: var | 8 × 3, float64 | 5,230.0 | 420.0 | 12.45× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,250.0 | 500.0 | 12.50× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 200.0 | 12.50× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 200.0 | 12.50× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 26,675.0 | 2,130.0 | 12.52× faster |
| mean method: out | 512 × 4 × 3, float64 | 26,555.0 | 2,120.0 | 12.53× faster |
| argwhere | 3 elements | 1,340.5 | 105.9 | 12.66× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,400.0 | 500.0 | 12.80× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,010.0 | 2,100.0 | 12.86× faster |
| mean function: out | 512 × 4 × 3, float64 | 26,965.0 | 2,090.0 | 12.90× faster |
| Output reuse: std | 8 × 3, float64 | 5,560.0 | 430.0 | 12.93× faster |
| normalize | 3 elements | 1,190.4 | 91.9 | 12.95× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,500.0 | 500.0 | 13.00× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,550.0 | 500.0 | 13.10× faster |
| nanmin | 3 elements, finite/NaN | 1,646.0 | 124.5 | 13.22× faster |
| nanmax | 3 elements, finite/NaN | 1,633.0 | 123.0 | 13.28× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,650.0 | 500.0 | 13.30× faster |
| roll | 3 elements | 3,573.5 | 268.5 | 13.31× faster |
| 3D vector normalization | pre-existing rows | 1,231.4 | 91.4 | 13.47× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,400.0 | 400.0 | 13.50× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,750.0 | 500.0 | 13.50× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,360.0 | 610.0 | 13.70× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,920.0 | 140.0 | 13.71× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,610.0 | 190.0 | 13.74× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,500.0 | 400.0 | 13.75× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,900.0 | 500.0 | 13.80× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,900.1 | 500.0 | 13.80× faster |
| 2D vector normalization | pre-existing rows | 1,234.5 | 89.1 | 13.86× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,950.0 | 500.0 | 13.90× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,510.0 | 180.0 | 13.94× faster |
| linspace | 3 elements | 2,460.6 | 174.9 | 14.07× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,380.0 | 515.0 | 14.33× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,800.0 | 400.0 | 14.50× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,800.0 | 400.0 | 14.50× faster |
| Array protocol: contains | 3 int64 elements | 889.6 | 59.8 | 14.88× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,610.0 | 1,990.0 | 14.88× faster |
| Arguments: unique options | 8 elements | 8,225.0 | 550.0 | 14.95× faster |
| random.seed | seed value | 1,427.5 | 94.5 | 15.11× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,050.0 | 400.0 | 15.12× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,050.0 | 400.0 | 15.12× faster |
| Arguments: unique equal nan | 8 elements | 4,720.0 | 310.0 | 15.23× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 24,995.0 | 1,630.0 | 15.33× faster |
| sum method: out | 512 × 4 × 3, float64 | 24,830.0 | 1,610.0 | 15.42× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,265.0 | 1,950.0 | 15.52× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,250.0 | 400.0 | 15.62× faster |
| sum function: out | 512 × 4 × 3, float64 | 25,500.0 | 1,570.0 | 16.24× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 25,700.0 | 1,570.0 | 16.37× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,495.0 | 330.0 | 16.65× faster |
| Arguments: var correction | 8 × 3, float64 | 5,305.0 | 310.0 | 17.11× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,310.0 | 300.0 | 17.70× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,725.0 | 310.0 | 18.47× faster |
| Arguments: std correction | 8 × 3, float64 | 5,640.0 | 290.0 | 19.45× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,645.0 | 290.0 | 19.47× faster |
| Output reuse: ptp | 512 × 3, float64 | 18,045.0 | 830.0 | 21.74× faster |
| std | 3 elements | 4,937.5 | 208.5 | 23.68× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 17,220.0 | 675.0 | 25.51× faster |
| unique | 3 elements | 5,000.0 | 191.2 | 26.15× faster |
| isclose | 3 elements | 7,996.5 | 271.5 | 29.45× faster |
| unique: axis=0, return index | 8 × 2 | 13,865.0 | 410.0 | 33.82× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 19,375.0 | 550.0 | 35.23× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 187,010.0 | 5,265.0 | 35.52× faster |
| unique: axis=0, return counts | 512 × 2 | 135,410.0 | 3,800.0 | 35.63× faster |
| unique: axis=0, return counts | 8 × 2 | 15,810.0 | 410.0 | 38.56× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 153,155.0 | 3,775.0 | 40.57× faster |
| unique: axis=0, return index | 512 × 2 | 145,570.0 | 3,450.0 | 42.19× faster |
| allclose | 3 elements | 9,014.0 | 179.0 | 50.36× faster |
| 3D vector cross product | pre-existing rows | 9,786.0 | 96.5 | 101.41× faster |
| cross | 3 elements | 9,800.5 | 96.6 | 101.45× faster |
| Array protocol: repr | 3 int64 elements | 11,162.0 | 87.4 | 127.71× faster |
| coplanar | 4 points | 12,209.5 | 65.5 | 186.40× faster |
| coplanar | 1,024 points | 749,337.0 | 990.5 | 756.52× faster |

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

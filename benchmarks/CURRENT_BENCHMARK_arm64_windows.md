# nvarray full benchmark (arm64, windows)

**2026-12-15 17:34 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1988/1997**
Median nvarray vs NumPy: **2.46× faster** · Average nvarray vs NumPy: **4.17× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| asarray **NumPy wins** | 3 elements | 77.0 | 81.5 | 1.06× slower |
| asarray **NumPy wins** | 1,024 elements | 77.0 | 81.5 | 1.06× slower |
| 2D logical xor with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 2,100.0 | 2,200.0 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 76.5 | 79.5 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 77.0 | 79.0 | 1.03× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 51.2 | 51.4 | 1.00× slower |
| Array protocol: len | 1,024 int64 elements | 51.3 | 51.3 | same speed |
| Arguments: array copy | 8 × 3, float64 | 100.0 | 100.0 | same speed |
| Output reuse: invert | 512 × 3, int64 | 470.0 | 470.0 | same speed |
| Array method: tolist | 3 elements | 100.2 | 99.1 | 1.01× faster |
| Array method: tobytes | 1,024 elements | 197.4 | 193.7 | 1.02× faster |
| Arguments: asarray copy | 8 × 3, float64 | 100.0 | 95.0 | 1.05× faster |
| Output reuse: isinf | 512 × 3, float64 | 430.0 | 400.0 | 1.07× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 1,100.0 | 1.09× faster |
| Output reuse: isnan | 512 × 3, float64 | 440.0 | 400.0 | 1.10× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 112.0 | 101.0 | 1.11× faster |
| Arguments: array copy | 512 × 3, float64 | 100.0 | 90.0 | 1.11× faster |
| Arguments: asarray copy | 512 × 3, float64 | 100.0 | 90.0 | 1.11× faster |
| Array protocol: reversed | 3 int64 elements | 212.9 | 190.9 | 1.12× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 56,087.0 | 50,101.5 | 1.12× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 50,582.5 | 45,179.5 | 1.12× faster |
| Output reuse: left shift | 512 × 3, int64 | 665.0 | 590.0 | 1.13× faster |
| Array method: transpose | 3 elements | 165.5 | 146.5 | 1.13× faster |
| Output reuse: right shift | 512 × 3, int64 | 670.0 | 590.0 | 1.14× faster |
| Array method: tolist.rows | 3 × 3 float64 | 157.0 | 138.0 | 1.14× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 2,000.0 | 1.15× faster |
| Array method: tolist | 1,024 elements | 11,662.0 | 10,042.5 | 1.16× faster |
| Array method: transpose | 1,024 elements | 170.0 | 146.0 | 1.16× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,000.0 | 1,700.0 | 1.18× faster |
| integer add | 1,024 elements, int64 | 476.1 | 403.2 | 1.18× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,461.7 | 1,233.2 | 1.19× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,105.0 | 2,590.0 | 1.20× faster |
| integer remainder | 1,024 elements, int64 | 1,400.4 | 1,167.1 | 1.20× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 1,000.0 | 1.20× faster |
| Array method: tobytes | 3 elements | 101.2 | 84.2 | 1.20× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,510.0 | 3,750.0 | 1.20× faster |
| integer mod | 1,024 elements, int64 | 1,404.3 | 1,165.7 | 1.20× faster |
| hypot | 1,024 elements | 3,040.1 | 2,516.5 | 1.21× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,900.0 | 1.21× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 4,000.0 | 3,300.0 | 1.21× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 4,000.0 | 3,300.0 | 1.21× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,315.0 | 2,730.0 | 1.21× faster |
| Arguments: astype copy | 8 × 3, float64 | 110.0 | 90.0 | 1.22× faster |
| Arguments: astype copy | 512 × 3, float64 | 110.0 | 90.0 | 1.22× faster |
| invert | 1,024 elements | 425.3 | 347.8 | 1.22× faster |
| Array method: ravel | 3 elements | 97.7 | 79.6 | 1.23× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,416.5 | 1,150.7 | 1.23× faster |
| ceil | 1,024 elements | 423.5 | 342.5 | 1.24× faster |
| Array method: ravel | 1,024 elements | 97.5 | 78.2 | 1.25× faster |
| Array method: reshape | 1,024 elements | 137.0 | 109.8 | 1.25× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,400.0 | 1,900.0 | 1.26× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 1,900.0 | 1.26× faster |
| Array method: prod | 1,024 elements | 1,688.5 | 1,336.0 | 1.26× faster |
| integer negative | 1,024 elements, int64 | 413.2 | 325.1 | 1.27× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,900.0 | 9,350.0 | 1.27× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,800.0 | 1.28× faster |
| Output reuse: floor | 512 × 3, float64 | 460.0 | 360.0 | 1.28× faster |
| integer operator.negative | 1,024 elements, int64 | 428.7 | 334.9 | 1.28× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,850.0 | 9,250.0 | 1.28× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 2,100.0 | 1.29× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 51,413.5 | 39,873.0 | 1.29× faster |
| integer operator.add | 1,024 elements, int64 | 487.4 | 377.8 | 1.29× faster |
| bitwise not | 1,024 elements | 426.5 | 330.0 | 1.29× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,860.0 | 4,530.0 | 1.29× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,700.0 | 1.29× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,870.0 | 4,510.0 | 1.30× faster |
| operator.divmod | 1,024 elements | 1,902.7 | 1,454.7 | 1.31× faster |
| fromiter | 1,024 elements | 13,641.5 | 10,418.5 | 1.31× faster |
| integer divmod | 1,024 elements, int64 | 1,884.3 | 1,439.1 | 1.31× faster |
| Output reuse: sqrt | 512 × 3, float64 | 780.0 | 595.0 | 1.31× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,100.0 | 1,600.0 | 1.31× faster |
| Arguments: fromiter count | 512 Python integers | 7,030.0 | 5,355.0 | 1.31× faster |
| integer abs | 1,024 elements, int64 | 425.2 | 323.4 | 1.31× faster |
| integer absolute | 1,024 elements, int64 | 427.6 | 325.0 | 1.32× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 47,134.0 | 35,811.0 | 1.32× faster |
| float64 | scalar 1,024 | 103.5 | 78.5 | 1.32× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,339.1 | 1,013.8 | 1.32× faster |
| float64 | scalar 3 | 104.5 | 79.0 | 1.32× faster |
| remainder | 3 elements | 274.0 | 206.7 | 1.33× faster |
| add | 3 elements | 249.7 | 188.0 | 1.33× faster |
| subtract | 3 elements | 249.5 | 187.7 | 1.33× faster |
| bitwise invert | 1,024 elements | 433.4 | 325.9 | 1.33× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 400.0 | 300.0 | 1.33× faster |
| Output reuse: sign | 512 × 3, float64 | 1,000.0 | 750.0 | 1.33× faster |
| multiply | 3 elements | 249.7 | 186.8 | 1.34× faster |
| pow | 3 elements | 284.4 | 212.2 | 1.34× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,658.5 | 1,237.2 | 1.34× faster |
| divide | 1,024 elements | 489.8 | 365.0 | 1.34× faster |
| zeros | 1,024 elements | 229.0 | 170.6 | 1.34× faster |
| bincount | 1,024 elements | 1,575.0 | 1,169.0 | 1.35× faster |
| left shift | 1,024 elements | 513.0 | 380.4 | 1.35× faster |
| Output reuse: degrees | 8 × 3, float64 | 270.0 | 200.0 | 1.35× faster |
| power | 3 elements | 286.0 | 211.2 | 1.35× faster |
| Output reuse: logical not | 512 × 3, float64 | 840.0 | 620.0 | 1.35× faster |
| nvarray | 3 elements | 119.7 | 88.3 | 1.36× faster |
| true divide | 1,024 elements | 492.4 | 362.8 | 1.36× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,500.0 | 1,100.0 | 1.36× faster |
| Output reuse: logical not | 8 × 3, float64 | 260.0 | 190.0 | 1.37× faster |
| mod | 3 elements | 275.2 | 200.6 | 1.37× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,600.0 | 1.38× faster |
| integer operator.invert | 1,024 elements, int64 | 437.8 | 317.8 | 1.38× faster |
| Output reuse: trunc | 512 × 3, float64 | 455.0 | 330.0 | 1.38× faster |
| integer minimum | 1,024 elements, int64 | 511.9 | 369.7 | 1.38× faster |
| maximum | 1,024 elements | 497.0 | 358.2 | 1.39× faster |
| integer floor divide | 1,024 elements, int64 | 1,402.8 | 1,009.5 | 1.39× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,600.0 | 1,150.0 | 1.39× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 320.0 | 230.0 | 1.39× faster |
| integer maximum | 1,024 elements, int64 | 514.5 | 368.9 | 1.39× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,750.0 | 11,270.0 | 1.40× faster |
| zeros | 3 elements | 119.1 | 85.2 | 1.40× faster |
| integer operator.absolute | 1,024 elements, int64 | 443.4 | 317.1 | 1.40× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 500.0 | 1.40× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 500.0 | 1.40× faster |
| Output reuse: divmod | 8 × 3, float64 | 910.0 | 650.0 | 1.40× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,174.4 | 1,550.4 | 1.40× faster |
| frombuffer | 3 elements | 164.5 | 117.0 | 1.41× faster |
| isinf | 1,024 elements | 435.5 | 309.5 | 1.41× faster |
| isnan | 1,024 elements | 436.0 | 309.0 | 1.41× faster |
| operator.right shift | 1,024 elements | 545.9 | 386.6 | 1.41× faster |
| Arguments: bincount weights | 512 elements | 1,060.0 | 750.0 | 1.41× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,980.0 | 11,300.0 | 1.41× faster |
| right shift | 1,024 elements | 576.5 | 406.9 | 1.42× faster |
| iterable | 3 elements | 110.0 | 77.5 | 1.42× faster |
| iterable | 1,024 elements | 110.0 | 77.5 | 1.42× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,700.0 | 2,600.0 | 1.42× faster |
| frombuffer.writable | 3 elements | 167.5 | 117.5 | 1.43× faster |
| frombuffer | 1,024 elements | 167.0 | 117.0 | 1.43× faster |
| operator.left shift | 1,024 elements | 525.1 | 367.8 | 1.43× faster |
| operator.floordiv | 1,024 elements | 1,419.5 | 992.2 | 1.43× faster |
| nvarray | 1,024 elements | 229.5 | 160.1 | 1.43× faster |
| empty | 3 elements | 119.9 | 83.6 | 1.43× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 2,300.0 | 1.43× faster |
| Output reuse: stack | 512 × 3, float64 | 4,500.0 | 3,130.0 | 1.44× faster |
| Array method: reshape | 3 elements | 137.1 | 95.3 | 1.44× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,500.0 | 1.44× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,500.0 | 1.44× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,450.0 | 1,700.0 | 1.44× faster |
| frombuffer.writable | 1,024 elements | 170.0 | 117.5 | 1.45× faster |
| Output reuse: isfinite | 512 × 3, float64 | 420.0 | 290.0 | 1.45× faster |
| Output reuse: exp | 8 × 3, float64 | 290.0 | 200.0 | 1.45× faster |
| minimum | 1,024 elements | 500.5 | 344.8 | 1.45× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 1,650.0 | 1.45× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 800.0 | 550.0 | 1.45× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,780.0 | 10,840.0 | 1.46× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 860.0 | 590.0 | 1.46× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,800.0 | 2,600.0 | 1.46× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 865.0 | 590.0 | 1.47× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,500.0 | 1,700.0 | 1.47× faster |
| Arguments: fromiter count | 8 Python integers | 500.0 | 340.0 | 1.47× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 2,100.0 | 1.48× faster |
| Output reuse: ceil | 512 × 3, float64 | 460.0 | 310.0 | 1.48× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,710.0 | 2,480.0 | 1.50× faster |
| integer not equal | 1,024 elements, int64 | 476.4 | 317.9 | 1.50× faster |
| true divide | 3 elements | 243.1 | 162.1 | 1.50× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 2,000.0 | 1.50× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 400.0 | 1.50× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 400.0 | 1.50× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 2,200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 300.0 | 200.0 | 1.50× faster |
| Arguments: empty like shape | 8 × 3, float64 | 270.0 | 180.0 | 1.50× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 450.0 | 300.0 | 1.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 399.9 | 1.50× faster |
| square | 3 elements | 252.0 | 167.5 | 1.50× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,500.0 | 8,300.0 | 1.51× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,280.0 | 1,510.0 | 1.51× faster |
| fmax | 1,024 elements | 540.0 | 357.0 | 1.51× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,000.0 | 660.0 | 1.52× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 440.0 | 290.0 | 1.52× faster |
| interp | 1,024 elements | 4,794.5 | 3,157.5 | 1.52× faster |
| interp.periodic | 1,024 elements | 25,405.0 | 16,682.5 | 1.52× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 2,100.0 | 1.52× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,200.0 | 2,100.0 | 1.52× faster |
| Output reuse: expm1 | 8 × 3, float64 | 320.0 | 210.0 | 1.52× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,500.0 | 8,200.0 | 1.52× faster |
| Output reuse: square | 8 × 3, float64 | 260.0 | 170.0 | 1.53× faster |
| 3D vector component-wise multiplication | pre-existing rows | 260.8 | 170.5 | 1.53× faster |
| fromiter | 3 elements | 384.0 | 251.0 | 1.53× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,300.0 | 1,500.0 | 1.53× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 1,500.0 | 1.53× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 460.0 | 300.0 | 1.53× faster |
| fabs | 3 elements | 247.0 | 161.0 | 1.53× faster |
| 3D vector addition | pre-existing rows | 262.1 | 170.4 | 1.54× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,000.0 | 2,600.0 | 1.54× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 13,100.0 | 8,500.0 | 1.54× faster |
| fmin | 1,024 elements | 550.0 | 356.5 | 1.54× faster |
| in-place floor divide | 1,024 elements | 1,700.0 | 1,100.0 | 1.55× faster |
| divide | 3 elements | 248.0 | 160.4 | 1.55× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 13,150.0 | 8,500.0 | 1.55× faster |
| floor divide | 3 elements | 275.8 | 178.2 | 1.55× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,215.0 | 1,430.0 | 1.55× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,843.9 | 2,479.6 | 1.55× faster |
| fmin.different | 1,024 elements | 511.5 | 329.0 | 1.55× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,350.0 | 1.56× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,350.0 | 1.56× faster |
| Output reuse: sinh | 8 × 3, float64 | 350.0 | 225.0 | 1.56× faster |
| 3D vector subtraction | pre-existing rows | 265.7 | 170.7 | 1.56× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,300.0 | 7,900.0 | 1.56× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,300.0 | 7,900.0 | 1.56× faster |
| integer greater equal | 1,024 elements, int64 | 448.6 | 288.0 | 1.56× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 12,700.0 | 8,150.0 | 1.56× faster |
| 2D vector component-wise multiplication | pre-existing rows | 259.8 | 166.7 | 1.56× faster |
| empty | 1,024 elements | 141.6 | 90.7 | 1.56× faster |
| integer less equal | 1,024 elements, int64 | 438.3 | 280.7 | 1.56× faster |
| integer less | 1,024 elements, int64 | 441.9 | 282.9 | 1.56× faster |
| integer greater | 1,024 elements, int64 | 442.9 | 283.5 | 1.56× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,500.0 | 1,600.0 | 1.56× faster |
| Output reuse: trunc | 8 × 3, float64 | 250.0 | 160.0 | 1.56× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,000.0 | 8,300.0 | 1.57× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 12,700.0 | 8,100.0 | 1.57× faster |
| 2D vector addition | pre-existing rows | 262.1 | 166.8 | 1.57× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 2,100.0 | 1.57× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,100.0 | 700.0 | 1.57× faster |
| 2D vector subtraction | pre-existing rows | 264.8 | 168.4 | 1.57× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,900.0 | 8,200.0 | 1.57× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,645.0 | 18,840.0 | 1.57× faster |
| power | 1,024 elements | 6,851.4 | 4,333.4 | 1.58× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,850.0 | 1,170.0 | 1.58× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 950.0 | 600.0 | 1.58× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 13,000.0 | 8,200.0 | 1.59× faster |
| concatenate | 3 elements | 430.5 | 271.5 | 1.59× faster |
| Output reuse: rint | 512 × 3, float64 | 460.0 | 290.0 | 1.59× faster |
| Output reuse: square | 512 × 3, float64 | 460.0 | 290.0 | 1.59× faster |
| vecdot | 1,024 elements | 887.0 | 559.0 | 1.59× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,700.0 | 1,700.0 | 1.59× faster |
| Output reuse: radians | 8 × 3, float64 | 270.0 | 170.0 | 1.59× faster |
| negative | 1,024 elements | 427.4 | 268.9 | 1.59× faster |
| pow | 1,024 elements | 6,854.4 | 4,308.2 | 1.59× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 670.0 | 420.0 | 1.60× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 670.0 | 420.0 | 1.60× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 670.0 | 420.0 | 1.60× faster |
| integer equal | 1,024 elements, int64 | 453.2 | 283.9 | 1.60× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,400.0 | 1,500.0 | 1.60× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 500.0 | 1.60× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 500.0 | 1.60× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 800.0 | 500.0 | 1.60× faster |
| Array protocol: unpickle | 3 int64 elements | 1,906.6 | 1,191.2 | 1.60× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,600.0 | 7,850.0 | 1.61× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,290.0 | 18,860.0 | 1.61× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,250.0 | 1,400.0 | 1.61× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 1,400.0 | 1.61× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,300.0 | 2,050.0 | 1.61× faster |
| floor | 1,024 elements | 428.1 | 265.6 | 1.61× faster |
| abs | 1,024 elements | 422.1 | 261.8 | 1.61× faster |
| around.decimals | 1,024 elements | 2,129.5 | 1,320.5 | 1.61× faster |
| copysign | 3 elements | 273.5 | 169.5 | 1.61× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,400.0 | 8,300.0 | 1.61× faster |
| round.decimals | 1,024 elements | 2,149.0 | 1,331.0 | 1.61× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,300.0 | 1.62× faster |
| sqrt | 1,024 elements | 628.0 | 388.0 | 1.62× faster |
| Output reuse: arctan | 8 × 3, float64 | 340.0 | 210.0 | 1.62× faster |
| Output reuse: signbit | 512 × 3, float64 | 405.0 | 250.0 | 1.62× faster |
| Output reuse: round | 512 × 3, float64 | 870.0 | 535.0 | 1.63× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,700.0 | 7,800.0 | 1.63× faster |
| ndim | 1,024 elements | 155.5 | 95.5 | 1.63× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,200.0 | 1,350.0 | 1.63× faster |
| integer operator.not equal | 1,024 elements, int64 | 494.6 | 303.3 | 1.63× faster |
| Output reuse: log | 8 × 3, float64 | 310.0 | 190.0 | 1.63× faster |
| Output reuse: log2 | 8 × 3, float64 | 310.0 | 190.0 | 1.63× faster |
| ndim | 3 elements | 155.0 | 95.0 | 1.63× faster |
| array | 3 elements | 221.5 | 135.6 | 1.63× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 2,200.0 | 1.64× faster |
| Arguments: transpose axes | 8 × 3, float64 | 360.0 | 220.0 | 1.64× faster |
| Arguments: empty like shape | 512 × 3, float64 | 295.0 | 180.0 | 1.64× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,950.0 | 7,900.0 | 1.64× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,000.0 | 3,050.0 | 1.64× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 1,400.0 | 1.64× faster |
| Output reuse: maximum | 512 × 3, float64 | 905.0 | 550.0 | 1.65× faster |
| prod | 1,024 elements | 2,172.0 | 1,319.0 | 1.65× faster |
| squeeze | 1 × 3 | 249.5 | 151.5 | 1.65× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,800.0 | 1,700.0 | 1.65× faster |
| var | 3 elements | 4,649.5 | 2,821.0 | 1.65× faster |
| trunc | 3 elements | 272.0 | 165.0 | 1.65× faster |
| diagonal | 32 × 32 | 448.5 | 272.0 | 1.65× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,200.0 | 8,000.0 | 1.65× faster |
| Output reuse: minimum | 512 × 3, float64 | 910.0 | 550.0 | 1.65× faster |
| var | 1,024 elements | 5,595.0 | 3,378.0 | 1.66× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,260.0 | 760.0 | 1.66× faster |
| multiply | 1,024 elements | 487.2 | 293.4 | 1.66× faster |
| trunc | 1,024 elements | 460.0 | 277.0 | 1.66× faster |
| fmin | 3 elements | 282.5 | 170.0 | 1.66× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 300.0 | 1.67× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 300.0 | 1.67× faster |
| in-place floor divide | 3 elements | 500.0 | 300.0 | 1.67× faster |
| Output reuse: arcsin | 8 × 3, float64 | 350.0 | 210.0 | 1.67× faster |
| bincount | 3 elements | 276.5 | 165.5 | 1.67× faster |
| empty like | 3 elements | 205.0 | 122.5 | 1.67× faster |
| subtract | 1,024 elements | 488.9 | 291.8 | 1.68× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,350.0 | 1,400.0 | 1.68× faster |
| sqrt out | 512 elements | 470.0 | 280.0 | 1.68× faster |
| Output reuse: clip | 512 × 3, float64 | 2,275.0 | 1,355.0 | 1.68× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,200.0 | 2,500.0 | 1.68× faster |
| Arguments: transpose axes | 512 × 3, float64 | 370.0 | 220.0 | 1.68× faster |
| Arguments: take clip | 8 × 3, float64 | 715.0 | 425.0 | 1.68× faster |
| Output reuse: divide | 512 × 3, float64 | 690.0 | 410.0 | 1.68× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,450.0 | 6,200.0 | 1.69× faster |
| fmax | 3 elements | 288.5 | 171.0 | 1.69× faster |
| where(condition): 1d | 8 elements | 270.0 | 160.0 | 1.69× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,300.0 | 1.69× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,300.0 | 1.69× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,300.0 | 1.69× faster |
| logical not | 1,024 elements | 678.6 | 400.5 | 1.69× faster |
| add | 1,024 elements | 498.3 | 293.6 | 1.70× faster |
| arange | 1,024 elements | 452.5 | 266.2 | 1.70× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 850.0 | 500.0 | 1.70× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 340.0 | 200.0 | 1.70× faster |
| Array method: copy | 3 elements | 164.2 | 96.5 | 1.70× faster |
| absolute | 1,024 elements | 445.2 | 261.4 | 1.70× faster |
| integer operator.greater | 1,024 elements, int64 | 456.4 | 267.8 | 1.70× faster |
| integer floor divide | 3 elements, int64 | 247.0 | 144.9 | 1.70× faster |
| sin out | 8 elements | 290.0 | 170.0 | 1.71× faster |
| flip | 3 elements | 342.0 | 200.0 | 1.71× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,450.0 | 6,100.0 | 1.71× faster |
| Output reuse: log1p | 8 × 3, float64 | 360.0 | 210.0 | 1.71× faster |
| arcsin | 3 elements | 253.0 | 147.5 | 1.72× faster |
| integer operator.less | 1,024 elements, int64 | 457.8 | 266.4 | 1.72× faster |
| ones | 1,024 elements | 719.4 | 418.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 1,800.0 | 1.72× faster |
| arcsinh | 3 elements | 268.0 | 155.5 | 1.72× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,000.0 | 5,800.0 | 1.72× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,000.0 | 2,900.0 | 1.72× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,500.0 | 5,500.0 | 1.73× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,330.0 | 770.0 | 1.73× faster |
| atleast 1d | 3 elements | 228.0 | 132.0 | 1.73× faster |
| rint | 3 elements | 244.5 | 141.5 | 1.73× faster |
| integer operator.less equal | 1,024 elements, int64 | 464.9 | 268.5 | 1.73× faster |
| Array method: flatten | 3 elements | 167.6 | 96.7 | 1.73× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 1,500.0 | 1.73× faster |
| sinh | 3 elements | 265.0 | 152.5 | 1.74× faster |
| where(condition): 2d | 8 × 2 | 435.0 | 250.0 | 1.74× faster |
| flip | 1,024 elements | 348.0 | 200.0 | 1.74× faster |
| Output reuse: take | 8 × 3, float64 | 1,010.0 | 580.0 | 1.74× faster |
| diagonal | 1 × 3 | 472.0 | 270.0 | 1.75× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 699.9 | 400.0 | 1.75× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 699.9 | 400.0 | 1.75× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 700.0 | 400.0 | 1.75× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,540.0 | 880.0 | 1.75× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 700.0 | 400.0 | 1.75× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,300.0 | 5,300.0 | 1.75× faster |
| atleast 1d | 1,024 elements | 231.0 | 131.5 | 1.76× faster |
| Arguments: searchsorted right | 512 elements | 650.0 | 370.0 | 1.76× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,235.0 | 18,900.0 | 1.76× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,390.0 | 790.0 | 1.76× faster |
| integer operator.equal | 1,024 elements, int64 | 479.5 | 272.5 | 1.76× faster |
| Output reuse: amax | 512 × 3, float64 | 9,265.0 | 5,265.0 | 1.76× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 1,700.0 | 1.76× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,000.0 | 1,700.0 | 1.76× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,000.0 | 1,700.0 | 1.76× faster |
| arctan | 3 elements | 259.5 | 147.0 | 1.77× faster |
| Output reuse: abs | 512 × 3, float64 | 460.0 | 260.0 | 1.77× faster |
| integer power | 3 elements, int64 | 247.0 | 139.6 | 1.77× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,750.0 | 1.77× faster |
| rad2deg | 3 elements | 227.2 | 128.2 | 1.77× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 1,800.0 | 1.78× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 1,800.0 | 1.78× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 450.0 | 1.78× faster |
| integer greater equal | 3 elements, int64 | 249.5 | 140.2 | 1.78× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,150.0 | 5,700.0 | 1.78× faster |
| Output reuse: tan | 512 × 3, float64 | 4,580.0 | 2,570.0 | 1.78× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,400.0 | 1.79× faster |
| expm1 | 3 elements | 256.5 | 143.5 | 1.79× faster |
| integer pow | 3 elements, int64 | 248.2 | 138.8 | 1.79× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 33,640.0 | 18,810.0 | 1.79× faster |
| Output reuse: less | 512 × 3, float64 | 770.0 | 430.0 | 1.79× faster |
| Output reuse: less equal | 512 × 3, float64 | 770.0 | 430.0 | 1.79× faster |
| integer less equal | 3 elements, int64 | 248.3 | 138.5 | 1.79× faster |
| integer greater | 3 elements, int64 | 251.6 | 140.3 | 1.79× faster |
| Output reuse: floor divide | 8 × 3, float64 | 610.0 | 340.0 | 1.79× faster |
| fmin.different | 3 elements | 257.0 | 143.0 | 1.80× faster |
| 3D vector component-wise division | pre-existing rows | 258.1 | 143.6 | 1.80× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 500.0 | 1.80× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| Arguments: bincount weights | 8 elements | 360.0 | 200.0 | 1.80× faster |
| Output reuse: left shift | 8 × 3, int64 | 450.0 | 250.0 | 1.80× faster |
| Output reuse: right shift | 8 × 3, int64 | 450.0 | 250.0 | 1.80× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 910.0 | 505.0 | 1.80× faster |
| integer mod | 3 elements, int64 | 247.0 | 137.0 | 1.80× faster |
| integer remainder | 3 elements, int64 | 247.2 | 137.0 | 1.80× faster |
| integer less | 3 elements, int64 | 249.3 | 138.1 | 1.81× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,350.0 | 1,300.0 | 1.81× faster |
| size | 3 elements | 183.5 | 101.5 | 1.81× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,650.0 | 8,650.0 | 1.81× faster |
| integer operator.greater equal | 1,024 elements, int64 | 485.3 | 268.2 | 1.81× faster |
| log1p | 3 elements | 266.0 | 147.0 | 1.81× faster |
| degrees | 3 elements | 232.9 | 128.7 | 1.81× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,900.0 | 1,600.0 | 1.81× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,900.0 | 1,600.0 | 1.81× faster |
| Output reuse: equal | 512 × 3, float64 | 780.0 | 430.0 | 1.81× faster |
| Output reuse: not equal | 512 × 3, float64 | 780.0 | 430.0 | 1.81× faster |
| Output reuse: greater | 512 × 3, float64 | 780.0 | 430.0 | 1.81× faster |
| Array method: copy | 1,024 elements | 335.1 | 184.7 | 1.81× faster |
| log10 | 3 elements | 259.5 | 143.0 | 1.81× faster |
| exp | 3 elements | 251.5 | 138.5 | 1.82× faster |
| size | 1,024 elements | 183.0 | 100.5 | 1.82× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 1,700.0 | 1.82× faster |
| not equal | 3 elements | 256.5 | 140.3 | 1.83× faster |
| radians | 3 elements | 227.8 | 124.5 | 1.83× faster |
| logical xor | 3 elements | 253.8 | 138.7 | 1.83× faster |
| full | 1,024 elements | 667.0 | 364.0 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,100.0 | 600.0 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,100.0 | 600.0 | 1.83× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| log2 | 3 elements | 253.0 | 138.0 | 1.83× faster |
| 2D vector component-wise division | pre-existing rows | 259.0 | 141.2 | 1.83× faster |
| Output reuse: greater equal | 512 × 3, float64 | 780.0 | 425.0 | 1.84× faster |
| integer equal | 3 elements, int64 | 254.6 | 138.7 | 1.84× faster |
| less equal | 3 elements | 256.8 | 139.8 | 1.84× faster |
| Output reuse: negative | 512 × 3, float64 | 460.0 | 250.0 | 1.84× faster |
| square | 1,024 elements | 454.0 | 246.5 | 1.84× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,500.0 | 1,900.0 | 1.84× faster |
| Output reuse: log10 | 8 × 3, float64 | 350.0 | 190.0 | 1.84× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,520.0 | 825.0 | 1.84× faster |
| greater equal | 3 elements | 261.2 | 141.6 | 1.84× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| sqrt out | 8 elements | 240.0 | 130.0 | 1.85× faster |
| equal | 3 elements | 258.7 | 140.0 | 1.85× faster |
| deg2rad | 3 elements | 231.4 | 125.1 | 1.85× faster |
| Output reuse: sqrt | 8 × 3, float64 | 250.0 | 135.0 | 1.85× faster |
| isfinite | 1,024 elements | 432.5 | 233.5 | 1.85× faster |
| Array method: flatten | 1,024 elements | 336.5 | 181.4 | 1.86× faster |
| integer add | 3 elements, int64 | 246.0 | 132.6 | 1.86× faster |
| left shift | 3 elements | 249.8 | 134.6 | 1.86× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 650.0 | 350.0 | 1.86× faster |
| less | 3 elements | 258.8 | 139.2 | 1.86× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,350.0 | 6,100.0 | 1.86× faster |
| bitwise and | 3 elements | 251.4 | 135.1 | 1.86× faster |
| concatenate | 1,024 elements | 873.5 | 469.0 | 1.86× faster |
| sign | 1,024 elements | 954.0 | 511.8 | 1.86× faster |
| not equal | 1,024 elements | 593.7 | 318.4 | 1.86× faster |
| log | 3 elements | 256.5 | 137.5 | 1.87× faster |
| bitwise xor | 1,024 elements | 475.8 | 254.9 | 1.87× faster |
| Output reuse: amin | 512 × 3, float64 | 9,280.0 | 4,970.0 | 1.87× faster |
| Arguments: take wrap | 8 × 3, float64 | 730.0 | 390.0 | 1.87× faster |
| greater | 3 elements | 261.9 | 139.8 | 1.87× faster |
| integer not equal | 3 elements, int64 | 260.7 | 139.1 | 1.87× faster |
| in-place left shift | 1,024 elements | 750.0 | 400.0 | 1.88× faster |
| Output reuse: cos | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| logical or | 3 elements | 258.2 | 137.7 | 1.88× faster |
| arctan2 | 3 elements | 268.8 | 143.2 | 1.88× faster |
| Array method: astype | 3 elements | 205.2 | 109.1 | 1.88× faster |
| unique: return counts | 512 elements | 7,255.0 | 3,850.0 | 1.88× faster |
| bitwise xor | 3 elements | 252.0 | 133.6 | 1.89× faster |
| bitwise or | 3 elements | 252.8 | 134.0 | 1.89× faster |
| Arguments: sort descending | 512 × 3, float64 | 8,280.0 | 4,380.0 | 1.89× faster |
| operator.divmod | 3 elements | 563.8 | 298.1 | 1.89× faster |
| integer subtract | 3 elements, int64 | 247.2 | 130.5 | 1.89× faster |
| bitwise and | 1,024 elements | 482.7 | 254.8 | 1.89× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,900.0 | 1.89× faster |
| Array protocol: pickle | 3 int64 elements | 3,133.1 | 1,652.2 | 1.90× faster |
| bitwise or | 1,024 elements | 484.6 | 255.3 | 1.90× faster |
| integer multiply | 3 elements, int64 | 247.6 | 130.2 | 1.90× faster |
| signbit | 3 elements | 253.0 | 133.0 | 1.90× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,800.0 | 5,150.0 | 1.90× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 590.0 | 310.0 | 1.90× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| copysign | 1,024 elements | 743.0 | 388.5 | 1.91× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,000.0 | 5,750.0 | 1.91× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,800.0 | 5,100.0 | 1.92× faster |
| atleast 2d | 1,024 elements | 399.0 | 207.5 | 1.92× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| Output reuse: abs | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| Output reuse: negative | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| Output reuse: floor | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| Output reuse: ceil | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| Output reuse: rint | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| Output reuse: isnan | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| Output reuse: isinf | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| Output reuse: signbit | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| Output reuse: invert | 8 × 3, int64 | 250.0 | 130.0 | 1.92× faster |
| Output reuse: power | 512 × 3, float64 | 10,140.0 | 5,270.0 | 1.92× faster |
| integer divmod | 3 elements, int64 | 545.3 | 283.4 | 1.92× faster |
| atleast 2d | 3 elements | 398.5 | 207.0 | 1.93× faster |
| divmod | 1,024 elements | 7,900.4 | 4,102.4 | 1.93× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 1,350.0 | 1.93× faster |
| nanmax | 1,024 elements, finite/NaN | 1,791.0 | 929.0 | 1.93× faster |
| isscalar | 3 elements | 441.5 | 229.0 | 1.93× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| Output reuse: sign | 8 × 3, float64 | 270.0 | 140.0 | 1.93× faster |
| nanmin | 1,024 elements, finite/NaN | 1,800.0 | 928.0 | 1.94× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 330.0 | 170.0 | 1.94× faster |
| Output reuse: tan | 8 × 3, float64 | 330.0 | 170.0 | 1.94× faster |
| isinf | 3 elements | 259.5 | 133.5 | 1.94× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 1,800.0 | 1.94× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 1,800.0 | 1.94× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,800.0 | 1.94× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,100.0 | 5,700.0 | 1.95× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 1,900.0 | 1.95× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 1,900.0 | 1.95× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 410.0 | 210.0 | 1.95× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 8,400.0 | 4,300.0 | 1.95× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,150.0 | 1,100.0 | 1.95× faster |
| Arguments: astype dtype | 8 × 3, float64 | 245.0 | 125.0 | 1.96× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,550.0 | 1,300.0 | 1.96× faster |
| Output reuse: isfinite | 8 × 3, float64 | 255.0 | 130.0 | 1.96× faster |
| arange | 3 elements | 259.9 | 132.4 | 1.96× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,500.0 | 2,800.0 | 1.96× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,500.0 | 2,800.0 | 1.96× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,500.0 | 2,800.0 | 1.96× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,750.0 | 1,400.0 | 1.96× faster |
| Output reuse: concatenate | 8 × 3, float64 | 570.0 | 290.0 | 1.97× faster |
| isscalar | 1,024 elements | 441.0 | 223.5 | 1.97× faster |
| signbit | 1,024 elements | 414.5 | 210.0 | 1.97× faster |
| full like | 1,024 elements | 819.5 | 415.0 | 1.97× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 8,300.0 | 4,200.0 | 1.98× faster |
| unique | 1,024 elements | 12,360.0 | 6,253.2 | 1.98× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,550.0 | 2,800.0 | 1.98× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,240.0 | 625.0 | 1.98× faster |
| array split | 1,024 elements | 3,836.0 | 1,933.0 | 1.98× faster |
| floor | 3 elements | 231.9 | 116.8 | 1.99× faster |
| round.decimals | 3 elements | 1,468.5 | 738.0 | 1.99× faster |
| logical and | 1,024 elements | 1,015.6 | 510.2 | 1.99× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,650.0 | 5,850.0 | 1.99× faster |
| isfinite | 3 elements | 264.5 | 132.5 | 2.00× faster |
| ceil | 3 elements | 232.0 | 116.2 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 600.0 | 300.0 | 2.00× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 350.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 700.0 | 350.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 350.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 350.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 300.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 900.0 | 450.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 500.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 500.0 | 2.00× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 700.0 | 350.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 500.0 | 250.0 | 2.00× faster |
| in-place right shift | 1,024 elements | 800.0 | 400.0 | 2.00× faster |
| Output reuse: positive | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: arccos | 8 × 3, float64 | 340.0 | 170.0 | 2.00× faster |
| Output reuse: copysign | 512 × 3, float64 | 960.0 | 480.0 | 2.00× faster |
| isnan | 3 elements | 266.0 | 133.0 | 2.00× faster |
| integer pow | 1,024 elements, int64 | 1,297.6 | 648.5 | 2.00× faster |
| operator.floordiv | 3 elements | 261.3 | 130.5 | 2.00× faster |
| logical and | 3 elements | 258.4 | 128.8 | 2.01× faster |
| floor divide | 1,024 elements | 7,503.0 | 3,731.1 | 2.01× faster |
| integer power | 1,024 elements, int64 | 1,307.6 | 649.2 | 2.01× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,390.0 | 1,185.0 | 2.02× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 11,500.0 | 5,700.0 | 2.02× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,000.0 | 4,950.0 | 2.02× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,475.0 | 1,720.0 | 2.02× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,450.0 | 1,700.0 | 2.03× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 6,700.0 | 3,300.0 | 2.03× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 325.0 | 160.0 | 2.03× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,550.0 | 4,700.0 | 2.03× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,100.0 | 3,000.0 | 2.03× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,600.0 | 2,750.0 | 2.04× faster |
| Output reuse: power | 8 × 3, float64 | 550.0 | 270.0 | 2.04× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 495.0 | 242.9 | 2.04× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,650.0 | 1,300.0 | 2.04× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,650.0 | 1,300.0 | 2.04× faster |
| equal | 1,024 elements | 589.6 | 289.2 | 2.04× faster |
| rint | 1,024 elements | 448.5 | 219.5 | 2.04× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,400.0 | 4,600.0 | 2.04× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 499.7 | 244.5 | 2.04× faster |
| hypot | 3 elements | 256.5 | 125.5 | 2.04× faster |
| Output reuse: divmod | 512 × 3, float64 | 12,790.0 | 6,250.0 | 2.05× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,880.0 | 1,405.0 | 2.05× faster |
| integer subtract | 1,024 elements, int64 | 511.7 | 249.5 | 2.05× faster |
| operator.xor | 1,024 elements | 497.5 | 242.4 | 2.05× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11,300.0 | 5,500.0 | 2.05× faster |
| split | 1,024 elements | 4,197.0 | 2,042.5 | 2.05× faster |
| squeeze | 1 × 16 × 64 | 242.5 | 118.0 | 2.06× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,600.0 | 2.06× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,600.0 | 2.06× faster |
| Output reuse: sin | 8 × 3, float64 | 320.0 | 155.0 | 2.06× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,600.0 | 2,700.0 | 2.07× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,360.0 | 1,620.0 | 2.07× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,940.0 | 935.0 | 2.07× faster |
| arccos | 3 elements | 237.6 | 114.5 | 2.08× faster |
| remainder | 1,024 elements | 7,564.6 | 3,642.5 | 2.08× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,300.0 | 2.08× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 810.0 | 390.0 | 2.08× faster |
| Output reuse: arccos | 512 × 3, float64 | 5,505.0 | 2,650.0 | 2.08× faster |
| integer operator.power | 1,024 elements, int64 | 1,317.3 | 633.6 | 2.08× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,250.0 | 2.08× faster |
| linspace: dtype=float64 | 512 samples | 3,270.0 | 1,570.0 | 2.08× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,000.0 | 4,800.0 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| integer operator.subtract | 1,024 elements, int64 | 487.3 | 233.9 | 2.08× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,600.0 | 4,600.0 | 2.09× faster |
| result type | 3 elements | 143.0 | 68.5 | 2.09× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,550.0 | 1,700.0 | 2.09× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,220.0 | 3,930.0 | 2.09× faster |
| result type | 1,024 elements | 143.3 | 68.5 | 2.09× faster |
| integer multiply | 1,024 elements, int64 | 769.0 | 366.9 | 2.10× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 6,500.0 | 3,100.0 | 2.10× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 820.0 | 390.0 | 2.10× faster |
| Output reuse: fmax | 512 × 3, float64 | 820.0 | 390.0 | 2.10× faster |
| Output reuse: fmin | 512 × 3, float64 | 820.0 | 390.0 | 2.10× faster |
| repeat | 1,024 elements | 1,736.0 | 825.0 | 2.10× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 242.1 | 114.9 | 2.11× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,700.0 | 4,600.0 | 2.11× faster |
| less equal | 1,024 elements | 591.8 | 280.5 | 2.11× faster |
| normalize | 1,024 elements | 1,907.1 | 903.7 | 2.11× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,700.0 | 2,700.0 | 2.11× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,700.0 | 2,700.0 | 2.11× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,900.0 | 900.0 | 2.11× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,900.0 | 900.0 | 2.11× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,260.0 | 1,070.0 | 2.11× faster |
| greater | 1,024 elements | 596.1 | 282.1 | 2.11× faster |
| Output reuse: fabs | 8 × 3, float64 | 275.0 | 130.0 | 2.12× faster |
| greater equal | 1,024 elements | 597.3 | 282.2 | 2.12× faster |
| less | 1,024 elements | 594.7 | 280.9 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 850.0 | 400.0 | 2.12× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 850.0 | 400.0 | 2.12× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 850.0 | 400.0 | 2.12× faster |
| maximum | 3 elements | 255.3 | 119.8 | 2.13× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 1,500.0 | 2.13× faster |
| Output reuse: add | 512 × 3, float64 | 640.0 | 300.0 | 2.13× faster |
| integer operator.power | 3 elements, int64 | 262.5 | 123.0 | 2.13× faster |
| integer operator.less equal | 3 elements, int64 | 263.7 | 123.5 | 2.14× faster |
| right shift | 3 elements | 298.4 | 139.7 | 2.14× faster |
| operator.xor | 3 elements | 264.8 | 123.9 | 2.14× faster |
| operator.left shift | 3 elements | 265.4 | 124.0 | 2.14× faster |
| integer operator.bitwise and | 3 elements, int64 | 264.4 | 123.5 | 2.14× faster |
| Output reuse: hypot | 8 × 3, float64 | 450.0 | 210.0 | 2.14× faster |
| array split | 3 elements | 3,281.0 | 1,530.5 | 2.14× faster |
| integer operator.positive | 1,024 elements, int64 | 439.1 | 204.8 | 2.14× faster |
| integer operator.greater equal | 3 elements, int64 | 268.8 | 125.3 | 2.15× faster |
| Output reuse: exp | 512 × 3, float64 | 3,240.0 | 1,510.0 | 2.15× faster |
| operator.right shift | 3 elements | 265.3 | 123.6 | 2.15× faster |
| integer operator.remainder | 3 elements, int64 | 261.0 | 121.4 | 2.15× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 990.0 | 460.0 | 2.15× faster |
| tan | 1,024 elements | 3,715.2 | 1,720.8 | 2.16× faster |
| Array method: max | 1,024 elements | 511.3 | 236.8 | 2.16× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,250.0 | 2.16× faster |
| sin | 3 elements | 237.0 | 109.6 | 2.16× faster |
| integer operator.bitwise or | 3 elements, int64 | 265.9 | 122.8 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 650.0 | 300.0 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 650.0 | 300.0 | 2.17× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 650.0 | 300.0 | 2.17× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 650.0 | 300.0 | 2.17× faster |
| Output reuse: add | 8 × 3, float64 | 390.0 | 180.0 | 2.17× faster |
| Output reuse: divide | 8 × 3, float64 | 390.0 | 180.0 | 2.17× faster |
| integer operator.greater | 3 elements, int64 | 265.8 | 122.6 | 2.17× faster |
| expm1 | 1,024 elements | 2,964.5 | 1,366.5 | 2.17× faster |
| where(condition): 1d | 512 elements | 1,150.0 | 530.0 | 2.17× faster |
| copy | 1,024 elements | 516.5 | 238.0 | 2.17× faster |
| integer operator.less | 3 elements, int64 | 268.1 | 123.5 | 2.17× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 8,250.0 | 3,800.0 | 2.17× faster |
| Output reuse: multiply | 512 × 3, float64 | 630.0 | 290.0 | 2.17× faster |
| around.decimals | 3 elements | 1,472.0 | 676.5 | 2.18× faster |
| linalg.norm | 1,024 elements | 1,203.3 | 552.8 | 2.18× faster |
| integer negative | 3 elements, int64 | 227.9 | 104.6 | 2.18× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 8,500.0 | 3,900.0 | 2.18× faster |
| tan | 3 elements | 236.7 | 108.5 | 2.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,600.0 | 1,650.0 | 2.18× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,100.0 | 2.18× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,100.0 | 2.18× faster |
| Array method: min | 1,024 elements | 520.6 | 238.6 | 2.18× faster |
| Output reuse: floor divide | 512 × 3, float64 | 12,515.0 | 5,735.0 | 2.18× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,500.0 | 1,600.0 | 2.19× faster |
| exp | 1,024 elements | 2,309.0 | 1,054.5 | 2.19× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,050.0 | 2.19× faster |
| shape | 3 elements | 171.0 | 78.0 | 2.19× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 550.0 | 250.0 | 2.20× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,000.0 | 2.20× faster |
| integer operator.equal | 3 elements, int64 | 271.5 | 123.4 | 2.20× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,360.0 | 1,980.0 | 2.20× faster |
| ones like | 1,024 elements | 985.0 | 446.5 | 2.21× faster |
| Output reuse: subtract | 512 × 3, float64 | 640.0 | 290.0 | 2.21× faster |
| integer operator.not equal | 3 elements, int64 | 274.3 | 124.2 | 2.21× faster |
| copy | 3 elements | 332.5 | 150.5 | 2.21× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,200.0 | 1,900.0 | 2.21× faster |
| shape | 1,024 elements | 172.5 | 78.0 | 2.21× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,400.0 | 2.21× faster |
| minimum | 3 elements | 265.7 | 119.6 | 2.22× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,350.0 | 2.22× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,000.0 | 450.0 | 2.22× faster |
| Output reuse: multiply | 8 × 3, float64 | 400.0 | 180.0 | 2.22× faster |
| integer operator.multiply | 1,024 elements, int64 | 782.3 | 351.8 | 2.22× faster |
| logical not | 3 elements | 232.6 | 104.5 | 2.23× faster |
| bitwise not | 3 elements | 230.6 | 103.6 | 2.23× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 915.0 | 410.0 | 2.23× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,800.0 | 1,700.0 | 2.24× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 560.0 | 250.0 | 2.24× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,010.0 | 450.0 | 2.24× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,010.0 | 450.0 | 2.24× faster |
| integer positive | 3 elements, int64 | 229.2 | 102.1 | 2.24× faster |
| integer operator.add | 3 elements, int64 | 261.0 | 116.2 | 2.25× faster |
| cos | 3 elements | 240.4 | 107.0 | 2.25× faster |
| integer operator.subtract | 3 elements, int64 | 260.3 | 115.8 | 2.25× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 899.9 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 899.9 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 899.9 | 400.0 | 2.25× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 399.9 | 2.25× faster |
| integer abs | 3 elements, int64 | 228.7 | 101.6 | 2.25× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,210.0 | 2,310.0 | 2.26× faster |
| invert | 3 elements | 233.8 | 103.6 | 2.26× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,300.0 | 1,900.0 | 2.26× faster |
| arctan | 1,024 elements | 3,589.5 | 1,585.0 | 2.26× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 750.0 | 2.27× faster |
| integer positive | 1,024 elements, int64 | 422.4 | 186.3 | 2.27× faster |
| split | 3 elements | 3,682.0 | 1,623.0 | 2.27× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,950.0 | 1,300.0 | 2.27× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,950.0 | 1,300.0 | 2.27× faster |
| bitwise invert | 3 elements | 250.5 | 110.3 | 2.27× faster |
| sign | 3 elements | 236.2 | 104.0 | 2.27× faster |
| Output reuse: cos | 512 × 3, float64 | 4,180.0 | 1,840.0 | 2.27× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 294.5 | 129.5 | 2.27× faster |
| integer maximum | 3 elements, int64 | 247.5 | 108.8 | 2.27× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 1,450.0 | 2.28× faster |
| positive | 3 elements | 232.5 | 101.9 | 2.28× faster |
| Arguments: interp period | 512 elements | 10,745.0 | 4,705.0 | 2.28× faster |
| integer operator.multiply | 3 elements, int64 | 259.7 | 113.7 | 2.28× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,005.0 | 440.0 | 2.28× faster |
| integer minimum | 3 elements, int64 | 247.4 | 108.3 | 2.28× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 700.0 | 2.29× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 350.0 | 2.29× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 350.0 | 2.29× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 350.0 | 2.29× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,900.0 | 1,700.0 | 2.29× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 390.0 | 170.0 | 2.29× faster |
| Output reuse: subtract | 8 × 3, float64 | 390.0 | 170.0 | 2.29× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| linspace: retstep=True | 512 samples | 3,050.0 | 1,320.0 | 2.31× faster |
| cos | 1,024 elements | 2,846.2 | 1,231.5 | 2.31× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,500.0 | 2,800.0 | 2.32× faster |
| transpose | 1 × 3 | 278.5 | 119.5 | 2.33× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,900.0 | 2,100.0 | 2.33× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,900.0 | 2,100.0 | 2.33× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 630.0 | 270.0 | 2.33× faster |
| Output reuse: round | 8 × 3, float64 | 630.0 | 270.0 | 2.33× faster |
| integer absolute | 3 elements, int64 | 236.7 | 101.4 | 2.33× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 11,500.0 | 4,900.0 | 2.35× faster |
| Array method: all | 1,024 elements | 1,131.3 | 481.5 | 2.35× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,350.0 | 1,000.0 | 2.35× faster |
| transpose | 16 × 64 | 282.0 | 120.0 | 2.35× faster |
| bool | scalar 1,024 | 181.0 | 77.0 | 2.35× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 400.0 | 170.0 | 2.35× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| frombuffer.offset | 3 elements | 334.0 | 141.5 | 2.36× faster |
| count nonzero | 3 elements | 218.5 | 92.5 | 2.36× faster |
| Output reuse: fmax | 8 × 3, float64 | 390.0 | 165.0 | 2.36× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,300.0 | 5,200.0 | 2.37× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,505.0 | 5,280.0 | 2.37× faster |
| bool | scalar 3 | 180.0 | 76.0 | 2.37× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,400.0 | 6,500.0 | 2.37× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,340.0 | 565.0 | 2.37× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,150.0 | 4,700.0 | 2.37× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 5,100.0 | 2.37× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 950.0 | 400.0 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 950.0 | 400.0 | 2.38× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,300.0 | 6,400.0 | 2.39× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 535.1 | 223.6 | 2.39× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,350.0 | 6,400.0 | 2.40× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 1,000.0 | 2.40× faster |
| indices | 32 × 32 | 2,400.0 | 999.0 | 2.40× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 14,900.0 | 6,200.0 | 2.40× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 14,900.0 | 6,200.0 | 2.40× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 14,900.0 | 6,200.0 | 2.40× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,400.0 | 6,400.0 | 2.41× faster |
| absolute | 3 elements | 235.0 | 97.6 | 2.41× faster |
| where | 1,024 elements | 1,095.0 | 454.4 | 2.41× faster |
| linspace: dtype=bool | 512 samples | 3,740.0 | 1,550.0 | 2.41× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,900.0 | 1,200.0 | 2.42× faster |
| sqrt | 3 elements | 226.6 | 93.7 | 2.42× faster |
| unravel index | 3 elements | 514.0 | 212.5 | 2.42× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,000.0 | 6,200.0 | 2.42× faster |
| frombuffer.offset | 1,024 elements | 338.0 | 139.5 | 2.42× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,150.0 | 1,300.0 | 2.42× faster |
| arccos | 1,024 elements | 4,724.3 | 1,947.7 | 2.43× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 700.0 | 2.43× faster |
| 3D vector absolute value | pre-existing rows | 234.4 | 96.4 | 2.43× faster |
| arcsin | 1,024 elements | 4,218.5 | 1,731.0 | 2.44× faster |
| Output reuse: fmin | 8 × 3, float64 | 390.0 | 160.0 | 2.44× faster |
| Output reuse: remainder | 8 × 3, float64 | 610.0 | 250.0 | 2.44× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,100.0 | 450.0 | 2.44× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 450.0 | 2.44× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,170.0 | 2,520.0 | 2.45× faster |
| abs | 3 elements | 239.1 | 97.6 | 2.45× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,100.0 | 2.45× faster |
| Arguments: tobytes order | 8 × 3, float64 | 270.0 | 110.0 | 2.45× faster |
| 2D vector absolute value | pre-existing rows | 234.3 | 95.4 | 2.46× faster |
| Arguments: index range | 512 × 3, float64 | 17,195.0 | 6,990.0 | 2.46× faster |
| column stack | 1,024 elements | 2,248.0 | 913.5 | 2.46× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 650.0 | 2.46× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,850.0 | 750.0 | 2.47× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,550.0 | 6,300.0 | 2.47× faster |
| nonzero | 3 elements | 384.5 | 155.5 | 2.47× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 9,400.0 | 3,800.0 | 2.47× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,500.0 | 6,250.0 | 2.48× faster |
| negative | 3 elements | 236.2 | 94.8 | 2.49× faster |
| isclose | 1,024 elements | 10,758.5 | 4,311.0 | 2.50× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,350.0 | 6,150.0 | 2.50× faster |
| mod | 1,024 elements | 7,506.7 | 3,006.6 | 2.50× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,500.0 | 2,600.0 | 2.50× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,250.0 | 6,100.0 | 2.50× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,250.0 | 6,100.0 | 2.50× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,500.0 | 6,200.0 | 2.50× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 750.0 | 300.0 | 2.50× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 500.0 | 200.0 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| in-place right shift | 3 elements | 500.0 | 200.0 | 2.50× faster |
| Output reuse: maximum | 8 × 3, float64 | 400.0 | 160.0 | 2.50× faster |
| Output reuse: minimum | 8 × 3, float64 | 400.0 | 160.0 | 2.50× faster |
| Output reuse: not equal | 8 × 3, float64 | 400.0 | 160.0 | 2.50× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,320.0 | 925.0 | 2.51× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,300.0 | 6,100.0 | 2.51× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,750.0 | 6,250.0 | 2.52× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,100.0 | 3,600.0 | 2.53× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,800.0 | 1,500.0 | 2.53× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 750.0 | 2.53× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,850.0 | 730.0 | 2.53× faster |
| Array method: min | 3 elements | 380.2 | 149.8 | 2.54× faster |
| Output reuse: sum | 512 × 3, float64 | 4,240.0 | 1,670.0 | 2.54× faster |
| linspace: dtype=int64 | 512 samples | 4,120.0 | 1,620.0 | 2.54× faster |
| take | 1,024 elements | 2,458.5 | 966.5 | 2.54× faster |
| Array method: max | 3 elements | 380.7 | 149.6 | 2.54× faster |
| integer operator.positive | 3 elements, int64 | 250.6 | 98.4 | 2.55× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 1,450.0 | 2.55× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 900.0 | 2.56× faster |
| variable-count repeat | 8 elements, int64, reversed | 900.0 | 350.0 | 2.57× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 700.0 | 2.57× faster |
| integer operator.negative | 3 elements, int64 | 243.4 | 94.4 | 2.58× faster |
| integer operator.invert | 3 elements, int64 | 242.8 | 93.9 | 2.59× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,560.0 | 990.0 | 2.59× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 850.0 | 2.59× faster |
| Output reuse: vecdot | 8 × 3, float64 | 725.0 | 280.0 | 2.59× faster |
| logical or | 1,024 elements | 1,014.9 | 391.8 | 2.59× faster |
| 2D vector unary plus | pre-existing rows | 245.5 | 94.7 | 2.59× faster |
| reshape | 1,024 elements | 442.5 | 170.5 | 2.60× faster |
| fliplr | 3 elements | 269.0 | 103.5 | 2.60× faster |
| Output reuse: copysign | 8 × 3, float64 | 390.0 | 150.0 | 2.60× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,350.0 | 900.0 | 2.61× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,700.0 | 650.0 | 2.62× faster |
| Output reuse: sin | 512 × 3, float64 | 4,540.0 | 1,735.0 | 2.62× faster |
| logical xor | 1,024 elements | 925.8 | 353.6 | 2.62× faster |
| fliplr | 1,024 elements | 272.5 | 104.0 | 2.62× faster |
| 3D vector unary plus | pre-existing rows | 246.9 | 94.0 | 2.63× faster |
| Array protocol: iter | 1,024 int64 elements | 19,319.0 | 7,346.7 | 2.63× faster |
| linspace: array endpoints, axis=1 | 512 samples | 11,890.0 | 4,520.0 | 2.63× faster |
| array equiv | 3 elements | 1,048.5 | 398.5 | 2.63× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 15,000.0 | 5,700.0 | 2.63× faster |
| intp | scalar 1,024 | 198.0 | 75.0 | 2.64× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,355.0 | 2,785.0 | 2.64× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 14,800.0 | 5,600.0 | 2.64× faster |
| int64 | scalar 3 | 197.0 | 74.5 | 2.64× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,005.0 | 380.0 | 2.64× faster |
| int64 | scalar 1,024 | 198.5 | 75.0 | 2.65× faster |
| divmod | 3 elements | 564.4 | 213.2 | 2.65× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,686.0 | 7,425.6 | 2.65× faster |
| integer operator.absolute | 3 elements, int64 | 245.1 | 92.3 | 2.66× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 799.9 | 300.0 | 2.67× faster |
| variable-count repeat | 8 elements, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| variable-count repeat | 8 elements, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 800.0 | 300.0 | 2.67× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| in-place power | 1,024 elements | 800.0 | 300.0 | 2.67× faster |
| Arguments: tobytes order | 512 × 3, float64 | 960.0 | 360.0 | 2.67× faster |
| Output reuse: equal | 8 × 3, float64 | 400.0 | 150.0 | 2.67× faster |
| Output reuse: less | 8 × 3, float64 | 400.0 | 150.0 | 2.67× faster |
| Output reuse: greater equal | 8 × 3, float64 | 400.0 | 150.0 | 2.67× faster |
| Array method: prod | 3 elements | 436.0 | 163.5 | 2.67× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 800.0 | 299.9 | 2.67× faster |
| integer true divide | 1,024 elements, int64 | 1,688.6 | 627.9 | 2.69× faster |
| Output reuse: sinh | 512 × 3, float64 | 7,155.0 | 2,660.0 | 2.69× faster |
| intp | scalar 3 | 200.5 | 74.5 | 2.69× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,500.0 | 1,300.0 | 2.69× faster |
| integer divide | 1,024 elements, int64 | 1,694.9 | 628.1 | 2.70× faster |
| Output reuse: greater | 8 × 3, float64 | 405.0 | 150.0 | 2.70× faster |
| sinh | 1,024 elements | 4,945.0 | 1,829.0 | 2.70× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,100.0 | 4,100.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 950.0 | 350.0 | 2.71× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 380.0 | 140.0 | 2.71× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 570.0 | 210.0 | 2.71× faster |
| array equiv | 1,024 elements | 1,487.0 | 546.0 | 2.72× faster |
| diag | 32 elements | 974.0 | 357.5 | 2.72× faster |
| Array method: sum | 1,024 elements | 590.3 | 216.4 | 2.73× faster |
| Output reuse: less equal | 8 × 3, float64 | 410.0 | 150.0 | 2.73× faster |
| array equal | 3 elements | 893.0 | 326.5 | 2.74× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,700.0 | 3,900.0 | 2.74× faster |
| matmul | 1,024 elements | 898.3 | 326.7 | 2.75× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 550.0 | 200.0 | 2.75× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 400.0 | 2.75× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 400.0 | 2.75× faster |
| empty like | 1,024 elements | 333.0 | 121.0 | 2.75× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,700.0 | 1,700.0 | 2.76× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,500.0 | 900.0 | 2.78× faster |
| Arguments: reshape copy | 512 × 3, float64 | 975.0 | 350.0 | 2.79× faster |
| 2D vector addition | indexed row, tuple as left operand | 510.1 | 183.0 | 2.79× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,150.0 | 4,000.0 | 2.79× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,200.0 | 3,300.0 | 2.79× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,340.0 | 4,060.0 | 2.79× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 14,400.0 | 5,150.0 | 2.80× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,706.6 | 609.9 | 2.80× faster |
| allclose | 1,024 elements | 11,912.5 | 4,256.0 | 2.80× faster |
| in-place bitwise and | 1,024 elements | 700.0 | 250.0 | 2.80× faster |
| Array method: any | 3 elements | 728.5 | 260.0 | 2.80× faster |
| array equal | 1,024 elements | 1,320.5 | 471.0 | 2.80× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 518.9 | 184.7 | 2.81× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,250.0 | 800.0 | 2.81× faster |
| linspace: endpoint=False | 512 samples | 2,870.0 | 1,020.0 | 2.81× faster |
| where(condition): 2d | 512 × 2 | 4,250.0 | 1,510.0 | 2.81× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 525.8 | 186.7 | 2.82× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,300.0 | 3,300.0 | 2.82× faster |
| Arguments: index range | 8 × 3, float64 | 1,240.0 | 440.0 | 2.82× faster |
| Output reuse: var | 512 × 3, float64 | 13,090.0 | 4,640.0 | 2.82× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,330.0 | 4,720.0 | 2.82× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 506.7 | 179.4 | 2.82× faster |
| squared distance | 1,024 elements | 1,357.7 | 480.1 | 2.83× faster |
| 3D vector negation | pre-existing rows | 246.5 | 87.0 | 2.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 850.0 | 300.0 | 2.83× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 850.0 | 300.0 | 2.83× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 850.0 | 300.0 | 2.83× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,000.0 | 350.0 | 2.86× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,000.0 | 4,900.0 | 2.86× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 529.0 | 184.8 | 2.86× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,300.0 | 1,500.0 | 2.87× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 430.0 | 150.0 | 2.87× faster |
| 2D vector negation | pre-existing rows | 247.4 | 86.3 | 2.87× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 524.2 | 182.8 | 2.87× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 536.8 | 187.0 | 2.87× faster |
| unravel index | 1,024 elements | 1,986.0 | 691.5 | 2.87× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 800.0 | 2.88× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 533.2 | 185.4 | 2.88× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 260.5 | 90.5 | 2.88× faster |
| eye | 2 × 2 | 724.0 | 251.5 | 2.88× faster |
| eye | 32 × 32 | 1,024.5 | 355.5 | 2.88× faster |
| vstack | 1,024 elements | 1,899.0 | 657.5 | 2.89× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,700.0 | 3,700.0 | 2.89× faster |
| diag | 3 elements | 751.0 | 259.5 | 2.89× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,490.0 | 1,550.0 | 2.90× faster |
| log2 | 1,024 elements | 3,130.0 | 1,079.5 | 2.90× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,000.0 | 3,100.0 | 2.90× faster |
| outer | 1,024 elements | 7,200.5 | 2,479.5 | 2.90× faster |
| Output reuse: clip | 8 × 3, float64 | 1,250.0 | 430.0 | 2.91× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,570.0 | 540.0 | 2.91× faster |
| 3D vector addition | indexed row, tuple as left operand | 539.0 | 184.8 | 2.92× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,750.0 | 600.0 | 2.92× faster |
| log | 1,024 elements | 3,154.5 | 1,080.5 | 2.92× faster |
| sort | 1,024 elements, non-monotonic, repeated | 11,385.0 | 3,898.0 | 2.92× faster |
| Output reuse: log | 512 × 3, float64 | 4,530.0 | 1,550.0 | 2.92× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 555.5 | 189.8 | 2.93× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,000.0 | 2,050.0 | 2.93× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,700.0 | 1,600.0 | 2.94× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,150.0 | 4,470.0 | 2.94× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,650.0 | 560.0 | 2.95× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,500.0 | 2,200.0 | 2.95× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 534.8 | 181.0 | 2.95× faster |
| log1p | 1,024 elements | 4,866.5 | 1,647.0 | 2.95× faster |
| Array method: astype | 1,024 elements | 629.8 | 213.0 | 2.96× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,070.0 | 2,390.0 | 2.96× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,805.0 | 610.0 | 2.96× faster |
| sort | 3 elements, non-monotonic | 598.5 | 202.0 | 2.96× faster |
| Output reuse: positive | 512 × 3, float64 | 800.0 | 270.0 | 2.96× faster |
| 3D vector addition | indexed row, tuple as right operand | 553.9 | 186.9 | 2.96× faster |
| column stack | 3 elements | 1,276.0 | 430.5 | 2.96× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 8,900.0 | 3,000.0 | 2.97× faster |
| Arguments: var correction | 512 × 3, float64 | 13,305.0 | 4,480.0 | 2.97× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,335.0 | 4,490.0 | 2.97× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,400.0 | 2,150.0 | 2.98× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 536.7 | 180.0 | 2.98× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,105.0 | 370.0 | 2.99× faster |
| clip | 1,024 elements | 1,935.4 | 648.0 | 2.99× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,270.0 | 760.0 | 2.99× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 600.0 | 200.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 500.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,950.0 | 650.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,700.0 | 1,900.0 | 3.00× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,830.0 | 610.0 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 600.0 | 200.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 600.0 | 200.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 600.0 | 200.0 | 3.00× faster |
| in-place power | 3 elements | 300.0 | 100.0 | 3.00× faster |
| random.rand | 1,024 elements | 3,799.0 | 1,261.0 | 3.01× faster |
| matmul | 3 elements | 472.3 | 156.6 | 3.02× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,355.0 | 780.0 | 3.02× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,050.0 | 2,000.0 | 3.02× faster |
| arctan2 | 1,024 elements | 8,671.1 | 2,861.2 | 3.03× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 940.0 | 310.0 | 3.03× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 790.0 | 260.0 | 3.04× faster |
| Output reuse: std | 512 × 3, float64 | 13,660.0 | 4,490.0 | 3.04× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,400.0 | 2,100.0 | 3.05× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,400.0 | 2,100.0 | 3.05× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,100.0 | 2,000.0 | 3.05× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,100.0 | 2,000.0 | 3.05× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,290.0 | 750.0 | 3.05× faster |
| reshape | 3 elements | 472.5 | 154.5 | 3.06× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,530.0 | 500.0 | 3.06× faster |
| operator.matmul | 1,024 elements | 893.0 | 291.5 | 3.06× faster |
| Arguments: reshape copy | 8 × 3, float64 | 705.0 | 230.0 | 3.07× faster |
| Arguments: index tuple | 512 × 3, float64 | 920.0 | 300.0 | 3.07× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,300.0 | 1,400.0 | 3.07× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| random.rand | 3 elements | 398.5 | 129.5 | 3.08× faster |
| vstack | 3 elements | 1,352.5 | 438.0 | 3.09× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,100.0 | 3.09× faster |
| Arguments: searchsorted right | 8 elements | 650.0 | 210.0 | 3.10× faster |
| 2D vector addition | existing row, tuple as right operand | 420.3 | 135.7 | 3.10× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,550.0 | 500.0 | 3.10× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,200.0 | 2,000.0 | 3.10× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 409.6 | 131.8 | 3.11× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| diff | 1,024 elements | 1,565.0 | 502.5 | 3.11× faster |
| 2D vector subtraction | existing row, tuple as right operand | 424.5 | 136.2 | 3.12× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 418.9 | 134.4 | 3.12× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 421.4 | 135.1 | 3.12× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,560.0 | 500.0 | 3.12× faster |
| 2D vector addition | existing row, tuple as left operand | 418.8 | 133.9 | 3.13× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,950.0 | 1,900.0 | 3.13× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,700.0 | 1,500.0 | 3.13× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,175.0 | 1,330.0 | 3.14× faster |
| Arguments: take clip | 512 × 3, float64 | 3,690.0 | 1,170.0 | 3.15× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,670.0 | 1,480.0 | 3.16× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,000.0 | 1,900.0 | 3.16× faster |
| trace | 1 × 3 | 696.5 | 220.0 | 3.17× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,700.0 | 1,800.0 | 3.17× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,700.0 | 1,800.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 950.0 | 300.0 | 3.17× faster |
| Arguments: index tuple | 8 × 3, float64 | 920.0 | 290.0 | 3.17× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,100.0 | 3.18× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,750.0 | 4,320.0 | 3.18× faster |
| 2D vector addition | indexed row, tuple as right operand | 587.9 | 184.6 | 3.18× faster |
| isneginf | 1,024 elements | 1,323.5 | 414.0 | 3.20× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 800.0 | 250.0 | 3.20× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 800.0 | 250.0 | 3.20× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,200.0 | 1,000.0 | 3.20× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,380.0 | 1,365.0 | 3.21× faster |
| 3D vector subtraction | existing row, tuple as left operand | 443.4 | 138.1 | 3.21× faster |
| Arguments: std correction | 512 × 3, float64 | 13,885.0 | 4,320.0 | 3.21× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,380.0 | 740.0 | 3.22× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,255.0 | 390.0 | 3.22× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 442.4 | 137.3 | 3.22× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 900.0 | 3.22× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 900.0 | 3.22× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 900.0 | 3.22× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,800.0 | 1,800.0 | 3.22× faster |
| 3D vector subtraction | existing row, tuple as right operand | 450.5 | 139.8 | 3.22× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,925.0 | 4,320.0 | 3.22× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 446.3 | 138.2 | 3.23× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,100.0 | 650.0 | 3.23× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,850.0 | 1,500.0 | 3.23× faster |
| diff | 3 elements | 1,281.0 | 394.5 | 3.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 650.0 | 200.0 | 3.25× faster |
| 3D vector addition | existing row, tuple as right operand | 445.1 | 136.7 | 3.26× faster |
| broadcast arrays | 3 elements | 823.0 | 252.5 | 3.26× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,200.0 | 1,900.0 | 3.26× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,200.0 | 1,900.0 | 3.26× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 612.4 | 187.3 | 3.27× faster |
| broadcast arrays | 1,024 elements | 826.5 | 252.5 | 3.27× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 20,300.0 | 6,200.0 | 3.27× faster |
| random.uniform | 1,024 elements | 4,620.0 | 1,410.5 | 3.28× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,950.0 | 900.0 | 3.28× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,000.0 | 6,100.0 | 3.28× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,870.0 | 570.0 | 3.28× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,900.0 | 2,100.0 | 3.29× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,900.0 | 2,100.0 | 3.29× faster |
| 3D vector addition | existing row, tuple as left operand | 447.7 | 135.9 | 3.29× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,600.0 | 2,000.0 | 3.30× faster |
| linalg.det | 32 × 32 | 6,455.8 | 1,952.9 | 3.31× faster |
| integer true divide | 3 elements, int64 | 526.6 | 159.1 | 3.31× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 439.8 | 132.8 | 3.31× faster |
| determinant | 32 × 32 | 6,507.1 | 1,964.6 | 3.31× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 427.6 | 128.8 | 3.32× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 999.9 | 300.0 | 3.33× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 999.9 | 300.0 | 3.33× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,000.0 | 1,800.0 | 3.33× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,000.0 | 300.0 | 3.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,000.0 | 300.0 | 3.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,000.0 | 300.0 | 3.33× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,000.0 | 300.0 | 3.33× faster |
| integer divide | 3 elements, int64 | 531.4 | 159.4 | 3.33× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,700.0 | 2,000.0 | 3.35× faster |
| Array protocol: iter | 3 int64 elements | 396.2 | 118.2 | 3.35× faster |
| integer operator.matmul | 3 elements, int64 | 461.6 | 137.2 | 3.36× faster |
| cumprod | 1,024 elements | 4,289.1 | 1,273.1 | 3.37× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,720.0 | 510.0 | 3.37× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| meshgrid | two 32-element vectors | 7,086.5 | 2,094.0 | 3.38× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 433.2 | 127.6 | 3.39× faster |
| dot | 1,024 elements | 818.8 | 241.1 | 3.40× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 440.5 | 129.7 | 3.40× faster |
| Arguments: unique equal nan | 512 elements | 7,710.0 | 2,270.0 | 3.40× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,800.0 | 2,000.0 | 3.40× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,000.0 | 3.40× faster |
| in-place mod | 1,024 elements | 1,700.0 | 500.0 | 3.40× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,770.0 | 520.0 | 3.40× faster |
| 2D vector subtraction | existing row, tuple as left operand | 473.5 | 139.0 | 3.41× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,200.0 | 2,700.0 | 3.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,100.0 | 1,200.0 | 3.42× faster |
| vecdot | 3 elements | 446.0 | 130.5 | 3.42× faster |
| count nonzero | 1,024 elements | 586.5 | 171.5 | 3.42× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,500.0 | 1,900.0 | 3.42× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,500.0 | 1,900.0 | 3.42× faster |
| rollaxis | 16 × 64 | 503.0 | 147.0 | 3.42× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,620.0 | 1,350.0 | 3.42× faster |
| Output reuse: mean | 512 × 3, float64 | 5,240.0 | 1,530.0 | 3.42× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,200.0 | 350.0 | 3.43× faster |
| positive | 1,024 elements | 642.9 | 186.9 | 3.44× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,690.0 | 490.0 | 3.45× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,250.0 | 2,100.0 | 3.45× faster |
| trace | 32 × 32 | 829.0 | 240.0 | 3.45× faster |
| inner | 1,024 elements | 955.5 | 276.0 | 3.46× faster |
| Output reuse: stack | 8 × 3, float64 | 1,600.0 | 460.0 | 3.48× faster |
| ravel multi index | 3 elements | 628.0 | 180.5 | 3.48× faster |
| rollaxis | 1 × 3 | 511.5 | 147.0 | 3.48× faster |
| take | 3 elements | 615.0 | 176.5 | 3.48× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,940.0 | 1,130.0 | 3.49× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,600.0 | 1,600.0 | 3.50× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| in-place bitwise or | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| in-place bitwise xor | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,500.0 | 2,700.0 | 3.52× faster |
| stack | 1,024 elements | 1,901.9 | 539.5 | 3.53× faster |
| sin | 1,024 elements | 4,109.4 | 1,165.0 | 3.53× faster |
| distance | 1,024 elements | 1,812.2 | 512.9 | 3.53× faster |
| moveaxis | 1 × 3 | 1,684.0 | 476.5 | 3.53× faster |
| all | 1,024 elements | 1,553.2 | 438.3 | 3.54× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,220.0 | 1,190.0 | 3.55× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| Output reuse: prod | 512 × 3, float64 | 3,840.0 | 1,080.0 | 3.56× faster |
| identity | 32 × 32 | 1,374.0 | 386.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,850.0 | 800.0 | 3.56× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,135.0 | 2,000.0 | 3.57× faster |
| flatnonzero | 3 elements | 768.5 | 214.0 | 3.59× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 2,700.0 | 3.59× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 900.0 | 250.0 | 3.60× faster |
| Output reuse: argmin | 8 × 3, float64 | 650.0 | 180.0 | 3.61× faster |
| Output reuse: argmax | 8 × 3, float64 | 650.0 | 180.0 | 3.61× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,450.0 | 400.0 | 3.62× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,090.0 | 300.0 | 3.63× faster |
| cross | 1,024 × 3 | 16,378.0 | 4,505.1 | 3.64× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,000.0 | 1,100.0 | 3.64× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,000.0 | 1,100.0 | 3.64× faster |
| Output reuse: take | 512 × 3, float64 | 3,430.0 | 940.0 | 3.65× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,400.0 | 2,850.0 | 3.65× faster |
| moveaxis | 16 × 64 | 1,736.0 | 474.5 | 3.66× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 9,900.0 | 2,700.0 | 3.67× faster |
| arcsinh | 1,024 elements | 6,726.0 | 1,832.0 | 3.67× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,650.0 | 2,900.0 | 3.67× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 9,820.0 | 2,670.0 | 3.68× faster |
| Arguments: astype dtype | 512 × 3, float64 | 920.0 | 250.0 | 3.68× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,950.0 | 800.0 | 3.69× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,660.0 | 450.0 | 3.69× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,550.0 | 420.0 | 3.69× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,600.0 | 700.0 | 3.71× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,115.0 | 300.0 | 3.72× faster |
| interp.unordered | 3 elements | 640.5 | 171.5 | 3.73× faster |
| squared length | 1,024 elements | 860.2 | 230.0 | 3.74× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 750.0 | 200.0 | 3.75× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 750.0 | 200.0 | 3.75× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 825.0 | 220.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 399.9 | 3.75× faster |
| operator.matmul | 3 elements | 465.0 | 123.5 | 3.77× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,620.0 | 430.0 | 3.77× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,355.0 | 1,680.0 | 3.78× faster |
| argmax | 1,024 elements | 1,207.5 | 318.0 | 3.80× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 570.0 | 150.0 | 3.80× faster |
| full | 3 elements | 486.5 | 128.0 | 3.80× faster |
| identity | 2 × 2 | 1,066.5 | 280.5 | 3.80× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,900.0 | 1,550.0 | 3.81× faster |
| degrees | 1,024 elements | 1,258.4 | 329.7 | 3.82× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,795.0 | 470.0 | 3.82× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,910.0 | 760.0 | 3.83× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,860.0 | 485.0 | 3.84× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,680.0 | 1,220.0 | 3.84× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,310.0 | 340.0 | 3.85× faster |
| full like | 3 elements | 628.5 | 163.0 | 3.86× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| rad2deg | 1,024 elements | 1,211.1 | 313.7 | 3.86× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,565.0 | 1,440.0 | 3.86× faster |
| where | 3 elements | 489.7 | 126.4 | 3.87× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,550.0 | 400.0 | 3.88× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,550.0 | 399.9 | 3.88× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 780.0 | 200.0 | 3.90× faster |
| integer operator.true divide | 3 elements, int64 | 547.7 | 140.3 | 3.90× faster |
| Arguments: ones like shape | 8 × 3, float64 | 820.0 | 210.0 | 3.90× faster |
| broadcast shapes | 3 elements | 806.5 | 206.5 | 3.91× faster |
| broadcast shapes | 1,024 elements | 806.0 | 205.0 | 3.93× faster |
| searchsorted | 3 elements | 587.0 | 149.0 | 3.94× faster |
| Array protocol: repr | 1,024 int64 elements | 15,856.0 | 4,012.2 | 3.95× faster |
| Arguments: full like shape | 8 × 3, float64 | 830.0 | 210.0 | 3.95× faster |
| stack | 3 elements | 1,343.5 | 339.0 | 3.96× faster |
| unique: return index | 512 elements | 13,060.0 | 3,295.0 | 3.96× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,115.0 | 280.0 | 3.98× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,760.0 | 440.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,400.0 | 350.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 800.0 | 200.0 | 4.00× faster |
| broadcast to | 3 elements | 1,472.0 | 367.0 | 4.01× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,210.0 | 550.0 | 4.02× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,370.0 | 340.0 | 4.03× faster |
| interp | 3 elements | 649.0 | 161.0 | 4.03× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,145.0 | 530.0 | 4.05× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,400.0 | 1,330.0 | 4.06× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,250.0 | 800.0 | 4.06× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,850.0 | 700.0 | 4.07× faster |
| ptp | 1,024 elements | 1,590.5 | 390.5 | 4.07× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,460.0 | 1,330.0 | 4.11× faster |
| broadcast to | 1,024 elements | 1,510.0 | 367.5 | 4.11× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,625.0 | 395.0 | 4.11× faster |
| repeat | 3 elements | 591.5 | 143.5 | 4.12× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| Array method: sum | 3 elements | 371.2 | 89.8 | 4.13× faster |
| sin out | 512 elements | 2,730.0 | 660.0 | 4.14× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| Arguments: take wrap | 512 × 3, float64 | 4,730.0 | 1,140.0 | 4.15× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,750.0 | 420.0 | 4.17× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 13,800.0 | 3,300.0 | 4.18× faster |
| isposinf | 1,024 elements | 1,736.0 | 414.0 | 4.19× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,100.0 | 500.0 | 4.20× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,950.0 | 700.0 | 4.21× faster |
| around | 1,024 elements | 902.0 | 214.0 | 4.21× faster |
| cumsum | 1,024 elements | 4,280.5 | 1,012.0 | 4.23× faster |
| Array method: mean | 1,024 elements | 1,560.5 | 368.0 | 4.24× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 400.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,700.0 | 400.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,550.0 | 600.0 | 4.25× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,700.0 | 400.0 | 4.25× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,550.0 | 600.0 | 4.25× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,140.0 | 500.0 | 4.28× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 350.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 350.0 | 4.29× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 700.0 | 4.29× faster |
| Array method: all | 3 elements | 648.2 | 151.0 | 4.29× faster |
| ix  | 1,024 elements | 1,469.8 | 339.4 | 4.33× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,300.0 | 300.0 | 4.33× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,050.0 | 700.0 | 4.36× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 31,110.0 | 7,105.0 | 4.38× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 31,515.0 | 7,195.0 | 4.38× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 13,600.0 | 3,100.0 | 4.39× faster |
| log10 | 1,024 elements | 4,740.5 | 1,079.5 | 4.39× faster |
| Output reuse: log10 | 512 × 3, float64 | 6,830.0 | 1,550.0 | 4.41× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,650.0 | 600.0 | 4.42× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 27,845.0 | 6,240.0 | 4.46× faster |
| round | 1,024 elements | 827.3 | 185.3 | 4.46× faster |
| 2D vector cross product | pre-existing rows | 314.3 | 70.2 | 4.48× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,360.0 | 750.0 | 4.48× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,390.0 | 755.0 | 4.49× faster |
| expand dims | 3 elements | 1,032.5 | 229.5 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 899.9 | 200.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,350.0 | 300.0 | 4.50× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,250.0 | 500.0 | 4.50× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,800.0 | 400.0 | 4.50× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,700.0 | 600.0 | 4.50× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,700.0 | 600.0 | 4.50× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,700.0 | 600.0 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 900.0 | 200.0 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 900.0 | 200.0 | 4.50× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,375.0 | 750.0 | 4.50× faster |
| ix  | 3 elements | 1,487.2 | 330.0 | 4.51× faster |
| argmin | 3 elements | 669.5 | 148.0 | 4.52× faster |
| Array protocol: contains | 1,024 int64 elements | 1,187.6 | 260.9 | 4.55× faster |
| Array method: any | 1,024 elements | 1,214.0 | 266.5 | 4.56× faster |
| expand dims | 1,024 elements | 1,049.0 | 229.5 | 4.57× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,600.0 | 350.0 | 4.57× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 700.0 | 4.57× faster |
| nansum | 1,024 elements, finite/NaN | 4,433.0 | 966.5 | 4.59× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,300.0 | 500.0 | 4.60× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,210.0 | 480.0 | 4.60× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,700.0 | 800.0 | 4.62× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,850.0 | 400.0 | 4.62× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,565.0 | 6,150.0 | 4.64× faster |
| argmax | 3 elements | 674.0 | 145.0 | 4.65× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,490.0 | 320.0 | 4.66× faster |
| interp.unordered | 1,024 elements | 49,819.5 | 10,698.0 | 4.66× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,570.0 | 550.0 | 4.67× faster |
| hstack | 1,024 elements | 1,534.0 | 327.4 | 4.69× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,550.0 | 330.0 | 4.70× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,570.0 | 545.0 | 4.72× faster |
| ravel multi index | 1,024 elements | 3,675.0 | 777.5 | 4.73× faster |
| fabs | 1,024 elements | 1,548.5 | 327.5 | 4.73× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,890.0 | 610.0 | 4.74× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,900.0 | 400.0 | 4.75× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,900.0 | 400.0 | 4.75× faster |
| std | 1,024 elements | 5,935.0 | 1,249.0 | 4.75× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,480.0 | 310.0 | 4.77× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,920.0 | 2,070.0 | 4.79× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,905.0 | 2,050.0 | 4.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,450.0 | 300.0 | 4.83× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,450.0 | 300.0 | 4.83× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,450.0 | 300.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,450.0 | 300.0 | 4.83× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| around | 3 elements | 653.5 | 135.0 | 4.84× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,600.0 | 330.0 | 4.85× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,700.0 | 350.0 | 4.86× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,400.0 | 700.0 | 4.86× faster |
| meshgrid | two 3-element vectors | 6,433.0 | 1,313.0 | 4.90× faster |
| inner | 3 elements | 525.5 | 107.0 | 4.91× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 13,800.0 | 2,800.0 | 4.93× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,450.0 | 1,100.0 | 4.95× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 13,900.0 | 2,800.0 | 4.96× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,900.0 | 2,800.0 | 4.96× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,950.0 | 2,800.0 | 4.98× faster |
| argsort | 3 elements, non-monotonic | 781.5 | 156.5 | 4.99× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,500.0 | 700.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,500.0 | 700.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,500.0 | 1,100.0 | 5.00× faster |
| in-place mod | 3 elements | 500.0 | 100.0 | 5.00× faster |
| in-place bitwise or | 3 elements | 500.0 | 100.0 | 5.00× faster |
| in-place bitwise xor | 3 elements | 500.0 | 100.0 | 5.00× faster |
| in-place left shift | 3 elements | 500.0 | 100.0 | 5.00× faster |
| sum | 1,024 elements | 1,093.3 | 218.0 | 5.02× faster |
| amin | 1,024 elements | 1,003.4 | 199.5 | 5.03× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 14,100.0 | 2,800.0 | 5.04× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 14,100.0 | 2,800.0 | 5.04× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,365.0 | 5,030.0 | 5.04× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,455.0 | 5,020.0 | 5.07× faster |
| zeros like | 1,024 elements | 874.7 | 171.8 | 5.09× faster |
| Array method: mean | 3 elements | 1,319.5 | 259.0 | 5.09× faster |
| Output reuse: logical and | 8 × 3, float64 | 920.0 | 180.0 | 5.11× faster |
| Output reuse: amax | 8 × 3, float64 | 1,280.0 | 250.0 | 5.12× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,400.0 | 2,800.0 | 5.14× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,400.0 | 2,800.0 | 5.14× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,700.0 | 330.0 | 5.15× faster |
| Output reuse: amin | 8 × 3, float64 | 1,290.0 | 250.0 | 5.16× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| amax | 1,024 elements | 993.3 | 191.9 | 5.18× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,840.0 | 4,990.0 | 5.18× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 14,500.0 | 2,800.0 | 5.18× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,500.0 | 2,800.0 | 5.18× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,875.0 | 555.0 | 5.18× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 25,875.0 | 4,980.0 | 5.20× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,395.0 | 460.0 | 5.21× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,535.0 | 1,060.0 | 5.22× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 14,650.0 | 2,800.0 | 5.23× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 14,700.0 | 2,800.0 | 5.25× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,735.0 | 5,060.0 | 5.28× faster |
| zeros like: dtype=float | 512 elements | 905.0 | 170.0 | 5.32× faster |
| array | 1,024 elements | 20,979.0 | 3,939.9 | 5.32× faster |
| nonzero | 1,024 elements | 2,960.0 | 555.5 | 5.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 599.9 | 5.33× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 26,965.0 | 5,055.0 | 5.33× faster |
| 3D vector dot product | pre-existing rows | 391.6 | 73.2 | 5.35× faster |
| zeros like: dtype=int | 512 elements | 910.0 | 170.0 | 5.35× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,940.0 | 5,030.0 | 5.36× faster |
| zeros like: dtype=bool | 8 elements | 750.0 | 140.0 | 5.36× faster |
| dot | 3 elements | 396.1 | 73.5 | 5.39× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,140.0 | 5,000.0 | 5.43× faster |
| flatnonzero | 1,024 elements | 3,352.5 | 617.5 | 5.43× faster |
| Output reuse: logical or | 8 × 3, float64 | 925.0 | 170.0 | 5.44× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,000.0 | 1,100.0 | 5.45× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,200.0 | 400.0 | 5.50× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,200.0 | 400.0 | 5.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,650.0 | 300.0 | 5.50× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| in-place bitwise and | 3 elements | 550.0 | 100.0 | 5.50× faster |
| Output reuse: radians | 512 × 3, float64 | 1,660.0 | 300.0 | 5.53× faster |
| 2D vector dot product | pre-existing rows | 394.1 | 71.2 | 5.54× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,550.0 | 1,000.0 | 5.55× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,500.0 | 450.0 | 5.56× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,300.0 | 950.0 | 5.58× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,300.0 | 950.0 | 5.58× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,400.0 | 250.0 | 5.60× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,350.0 | 950.0 | 5.63× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,260.0 | 400.0 | 5.65× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,400.0 | 600.0 | 5.67× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,700.0 | 300.0 | 5.67× faster |
| round | 3 elements | 603.8 | 106.2 | 5.69× faster |
| Output reuse: logical xor | 8 × 3, float64 | 910.0 | 160.0 | 5.69× faster |
| deg2rad | 1,024 elements | 1,210.0 | 212.4 | 5.70× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,315.0 | 580.0 | 5.72× faster |
| argmin | 1,024 elements | 1,227.5 | 214.0 | 5.74× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,300.0 | 400.0 | 5.75× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,300.0 | 400.0 | 5.75× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,590.0 | 450.0 | 5.76× faster |
| radians | 1,024 elements | 1,214.5 | 211.0 | 5.76× faster |
| zeros like: dtype=int | 8 elements | 750.0 | 130.0 | 5.77× faster |
| zeros like: dtype=float | 8 elements | 750.0 | 130.0 | 5.77× faster |
| zeros like: dtype=bool | 512 elements | 810.0 | 140.0 | 5.79× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,550.0 | 440.0 | 5.80× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 550.0 | 5.82× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,250.0 | 900.0 | 5.83× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,500.0 | 600.0 | 5.83× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,250.0 | 550.0 | 5.91× faster |
| argwhere | 1,024 elements | 4,242.9 | 713.8 | 5.94× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 550.0 | 6.00× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,600.0 | 600.0 | 6.00× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,080.0 | 180.0 | 6.00× faster |
| ones like | 3 elements | 773.5 | 128.0 | 6.04× faster |
| unique: return index, return counts, return inverse | 512 elements | 20,995.0 | 3,460.0 | 6.07× faster |
| searchsorted | 1,024 elements | 9,644.0 | 1,589.0 | 6.07× faster |
| diagflat | 32 elements | 2,567.0 | 416.5 | 6.16× faster |
| random.randint | 1,024 elements | 8,189.5 | 1,327.5 | 6.17× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| ptp | 3 elements | 1,340.5 | 216.0 | 6.21× faster |
| ones | 3 elements | 538.2 | 86.7 | 6.21× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,060.0 | 170.0 | 6.24× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,500.0 | 240.0 | 6.25× faster |
| Arguments: interp period | 8 elements | 5,760.0 | 920.0 | 6.26× faster |
| Output reuse: sum | 8 × 3, float64 | 1,190.0 | 190.0 | 6.26× faster |
| Arguments: unique options | 512 elements | 20,700.0 | 3,305.0 | 6.26× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,150.0 | 500.0 | 6.30× faster |
| random.uniform | 3 elements | 1,066.0 | 169.0 | 6.31× faster |
| prod | 3 elements | 892.0 | 141.0 | 6.33× faster |
| Output reuse: prod | 8 × 3, float64 | 1,140.0 | 180.0 | 6.33× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 800.0 | 6.38× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,710.0 | 425.0 | 6.38× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 250.0 | 6.40× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| cumsum | 3 elements | 880.5 | 137.5 | 6.40× faster |
| outer | 3 elements | 1,175.5 | 183.0 | 6.42× faster |
| unique: return index | 8 elements | 2,725.0 | 420.0 | 6.49× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,200.0 | 800.0 | 6.50× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,600.0 | 400.0 | 6.50× faster |
| Output reuse: isneginf | 8 × 3, float64 | 850.0 | 130.0 | 6.54× faster |
| mean | 1,024 elements | 1,838.0 | 273.5 | 6.72× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,815.0 | 270.0 | 6.72× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 400.0 | 6.75× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,700.0 | 400.0 | 6.75× faster |
| Output reuse: all | 8 × 3, float64 | 1,230.0 | 180.0 | 6.83× faster |
| Output reuse: any | 8 × 3, float64 | 1,230.0 | 180.0 | 6.83× faster |
| linspace: dtype=int64 | 8 samples | 3,220.0 | 470.0 | 6.85× faster |
| squared length | 3 elements | 424.3 | 61.9 | 6.85× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 13,831.5 | 2,009.5 | 6.88× faster |
| diagflat | 3 elements | 2,213.5 | 320.0 | 6.92× faster |
| isneginf | 3 elements | 861.0 | 124.0 | 6.94× faster |
| interp.periodic | 3 elements | 5,657.5 | 813.5 | 6.95× faster |
| hstack | 3 elements | 973.7 | 139.5 | 6.98× faster |
| 3D vector squared length | pre-existing rows | 433.6 | 62.0 | 6.99× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| zeros like | 3 elements | 671.3 | 95.7 | 7.01× faster |
| any | 3 elements | 1,176.5 | 167.5 | 7.02× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,090.0 | 155.0 | 7.03× faster |
| tile | 1,024 elements | 2,248.0 | 319.5 | 7.04× faster |
| 2D vector squared length | pre-existing rows | 428.5 | 60.6 | 7.07× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,655.0 | 370.0 | 7.18× faster |
| clip | 3 elements | 1,193.6 | 166.1 | 7.19× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,600.0 | 500.0 | 7.20× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,605.0 | 360.0 | 7.24× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,030.0 | 140.0 | 7.36× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,850.0 | 250.0 | 7.40× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 500.0 | 7.40× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,260.0 | 170.0 | 7.41× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,200.0 | 700.0 | 7.43× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,720.0 | 1,710.0 | 7.44× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,440.0 | 1,660.0 | 7.49× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 200.0 | 7.50× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 200.0 | 7.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 200.0 | 7.50× faster |
| Arguments: index memoryview | 8 × 3, float64 | 980.0 | 130.0 | 7.54× faster |
| linspace: dtype=float64 | 8 samples | 2,800.0 | 370.0 | 7.57× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,300.0 | 700.0 | 7.57× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,550.0 | 1,650.0 | 7.61× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,550.0 | 200.0 | 7.75× faster |
| amax | 3 elements | 852.4 | 107.3 | 7.94× faster |
| indices | 2 × 2 | 1,562.5 | 196.5 | 7.95× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,600.0 | 200.0 | 8.00× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,210.0 | 150.0 | 8.07× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,050.0 | 130.0 | 8.08× faster |
| cumprod | 3 elements | 848.0 | 103.7 | 8.18× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,310.0 | 160.0 | 8.19× faster |
| linspace: dtype=bool | 8 samples | 3,000.0 | 360.0 | 8.33× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,110.0 | 250.0 | 8.44× faster |
| amin | 3 elements | 926.0 | 107.9 | 8.58× faster |
| linspace: retstep=True | 8 samples | 2,580.0 | 300.0 | 8.60× faster |
| linspace: endpoint=False | 8 samples | 2,410.0 | 280.0 | 8.61× faster |
| roll | 1,024 elements | 3,907.5 | 451.0 | 8.66× faster |
| sum | 3 elements | 879.7 | 101.3 | 8.68× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,740.0 | 200.0 | 8.70× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,745.0 | 200.0 | 8.72× faster |
| 3D vector squared distance | pre-existing rows | 675.8 | 76.8 | 8.80× faster |
| isposinf | 3 elements | 1,110.0 | 123.5 | 8.99× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,600.0 | 400.0 | 9.00× faster |
| squared distance | 3 elements | 676.0 | 74.8 | 9.04× faster |
| linspace | 1,024 elements | 3,181.1 | 350.7 | 9.07× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,400.0 | 700.0 | 9.14× faster |
| Output reuse: any | 512 × 3, float64 | 4,340.0 | 470.0 | 9.23× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,500.0 | 700.0 | 9.29× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,500.0 | 700.0 | 9.29× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,925.0 | 850.0 | 9.32× faster |
| nansum | 3 elements, finite/NaN | 2,252.0 | 241.5 | 9.33× faster |
| 2D vector squared distance | pre-existing rows | 676.2 | 72.4 | 9.34× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,550.0 | 700.0 | 9.36× faster |
| 3D vector distance | pre-existing rows | 1,083.4 | 114.5 | 9.46× faster |
| 2D vector distance | pre-existing rows | 1,077.7 | 113.0 | 9.54× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,210.0 | 230.0 | 9.61× faster |
| Output reuse: all | 512 × 3, float64 | 4,625.0 | 480.0 | 9.64× faster |
| distance | 3 elements | 1,096.3 | 113.3 | 9.68× faster |
| any | 1,024 elements | 1,630.5 | 167.5 | 9.73× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,250.0 | 230.0 | 9.78× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 699.9 | 9.86× faster |
| random.randint | 3 elements | 2,389.5 | 241.5 | 9.89× faster |
| all | 3 elements | 1,079.5 | 107.5 | 10.04× faster |
| 3D vector length (norm) | pre-existing rows | 789.8 | 78.6 | 10.05× faster |
| mean | 3 elements | 1,585.5 | 157.5 | 10.07× faster |
| linalg.norm | 3 elements | 793.8 | 78.5 | 10.11× faster |
| 2D vector length (norm) | pre-existing rows | 779.7 | 76.8 | 10.15× faster |
| determinant | 3 × 3 | 1,405.0 | 138.2 | 10.17× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,830.0 | 180.0 | 10.17× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,740.0 | 170.0 | 10.24× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 13,410.0 | 1,290.0 | 10.40× faster |
| linalg.det | 3 × 3 | 1,442.5 | 136.0 | 10.61× faster |
| Output reuse: mean | 8 × 3, float64 | 2,240.0 | 200.0 | 11.20× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,900.0 | 600.0 | 11.50× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,900.0 | 600.0 | 11.50× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,000.0 | 600.0 | 11.67× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,530.0 | 130.0 | 11.77× faster |
| tile | 3 elements | 1,686.0 | 143.0 | 11.79× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,100.0 | 500.0 | 12.20× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,100.0 | 500.0 | 12.20× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,150.0 | 500.0 | 12.30× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,200.0 | 500.0 | 12.40× faster |
| Output reuse: var | 8 × 3, float64 | 5,265.0 | 420.0 | 12.54× faster |
| mean method: out | 512 × 4 × 3, float64 | 26,865.0 | 2,140.0 | 12.55× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 26,770.0 | 2,130.0 | 12.57× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,900.0 | 150.0 | 12.67× faster |
| argwhere | 3 elements | 1,338.9 | 105.4 | 12.70× faster |
| nanmax | 3 elements, finite/NaN | 1,590.5 | 125.0 | 12.72× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,550.0 | 200.0 | 12.75× faster |
| roll | 3 elements | 3,530.5 | 276.5 | 12.77× faster |
| unique: return counts | 8 elements | 4,860.0 | 380.0 | 12.79× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,295.0 | 2,090.0 | 13.06× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,200.0 | 2,080.0 | 13.08× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,600.0 | 500.0 | 13.20× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,600.0 | 500.0 | 13.20× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,600.0 | 500.0 | 13.20× faster |
| Output reuse: std | 8 × 3, float64 | 5,550.0 | 420.0 | 13.21× faster |
| normalize | 3 elements | 1,207.7 | 91.2 | 13.24× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,675.0 | 200.0 | 13.38× faster |
| nanmin | 3 elements, finite/NaN | 1,628.0 | 121.5 | 13.40× faster |
| 3D vector normalization | pre-existing rows | 1,234.6 | 91.6 | 13.48× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 200.0 | 13.50× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,315.0 | 610.0 | 13.63× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,500.0 | 400.0 | 13.75× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,350.0 | 530.0 | 13.87× faster |
| 2D vector normalization | pre-existing rows | 1,231.6 | 88.7 | 13.89× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,500.0 | 180.0 | 13.89× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,600.0 | 400.0 | 14.00× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,700.0 | 400.0 | 14.25× faster |
| linspace | 3 elements | 2,468.2 | 172.3 | 14.33× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,600.0 | 450.0 | 14.67× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,000.0 | 400.0 | 15.00× faster |
| Arguments: unique equal nan | 8 elements | 4,740.0 | 310.0 | 15.29× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,150.0 | 400.0 | 15.37× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,150.0 | 400.0 | 15.37× faster |
| sum method: out | 512 × 4 × 3, float64 | 24,960.0 | 1,620.0 | 15.41× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,055.0 | 1,620.0 | 15.47× faster |
| random.seed | seed value | 1,439.0 | 93.0 | 15.47× faster |
| Array protocol: contains | 3 int64 elements | 933.8 | 59.6 | 15.67× faster |
| Arguments: unique options | 8 elements | 8,375.0 | 520.0 | 16.11× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,700.0 | 350.0 | 16.29× faster |
| sum function: out | 512 × 4 × 3, float64 | 25,580.0 | 1,570.0 | 16.29× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 25,835.0 | 1,580.0 | 16.35× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,510.0 | 330.0 | 16.70× faster |
| Arguments: var correction | 8 × 3, float64 | 5,325.0 | 310.0 | 17.18× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,320.0 | 290.0 | 18.34× faster |
| Arguments: std correction | 8 × 3, float64 | 5,610.0 | 300.0 | 18.70× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,730.0 | 300.0 | 19.10× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,580.0 | 290.0 | 19.24× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,000.0 | 300.0 | 20.00× faster |
| Output reuse: ptp | 512 × 3, float64 | 18,050.0 | 830.0 | 21.75× faster |
| std | 3 elements | 4,934.0 | 213.0 | 23.16× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 17,300.0 | 640.0 | 27.03× faster |
| unique | 3 elements | 5,300.0 | 192.5 | 27.53× faster |
| isclose | 3 elements | 7,979.0 | 274.0 | 29.12× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 19,740.0 | 570.0 | 34.63× faster |
| unique: axis=0, return index | 8 × 2 | 14,215.0 | 410.0 | 34.67× faster |
| unique: axis=0, return counts | 512 × 2 | 136,015.0 | 3,815.0 | 35.65× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 187,135.0 | 5,230.0 | 35.78× faster |
| unique: axis=0, return counts | 8 × 2 | 16,150.0 | 410.0 | 39.39× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 155,035.0 | 3,810.0 | 40.69× faster |
| unique: axis=0, return index | 512 × 2 | 145,510.0 | 3,480.0 | 41.81× faster |
| allclose | 3 elements | 8,993.0 | 187.5 | 47.96× faster |
| 3D vector cross product | pre-existing rows | 9,742.5 | 96.2 | 101.27× faster |
| cross | 3 elements | 9,801.0 | 96.2 | 101.88× faster |
| Array protocol: repr | 3 int64 elements | 11,213.0 | 87.1 | 128.74× faster |
| coplanar | 4 points | 12,285.5 | 66.0 | 186.14× faster |
| coplanar | 1,024 points | 760,115.5 | 986.5 | 770.52× faster |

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

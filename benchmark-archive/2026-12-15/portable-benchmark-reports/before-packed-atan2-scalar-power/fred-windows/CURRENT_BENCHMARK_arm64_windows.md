# nvarray full benchmark (arm64, windows)

**2026-12-15 13:29 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1988/1997**
Median nvarray vs NumPy: **2.36× faster** · Average nvarray vs NumPy: **4.11× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| asarray **NumPy wins** | 1,024 elements | 76.5 | 82.5 | 1.08× slower |
| asarray **NumPy wins** | 3 elements | 77.0 | 82.5 | 1.07× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 76.5 | 79.0 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 76.5 | 79.0 | 1.03× slower |
| Output reuse: invert **NumPy wins** | 512 × 3, int64 | 460.0 | 470.0 | 1.02× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 51.0 | 51.2 | 1.00× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 51.1 | 51.2 | 1.00× slower |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,100.0 | 2,100.0 | same speed |
| Arguments: array copy | 512 × 3, float64 | 100.0 | 100.0 | same speed |
| Array method: tobytes | 1,024 elements | 196.8 | 194.1 | 1.01× faster |
| Array method: tolist | 3 elements | 100.6 | 98.4 | 1.02× faster |
| Array method: tobytes | 3 elements | 81.4 | 78.2 | 1.04× faster |
| Arguments: array copy | 8 × 3, float64 | 100.0 | 95.0 | 1.05× faster |
| Output reuse: isnan | 512 × 3, float64 | 430.0 | 400.0 | 1.07× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 1,100.0 | 1.09× faster |
| Array protocol: reversed | 3 int64 elements | 210.6 | 193.0 | 1.09× faster |
| Arguments: asarray copy | 512 × 3, float64 | 110.0 | 100.0 | 1.10× faster |
| Output reuse: isinf | 512 × 3, float64 | 440.0 | 400.0 | 1.10× faster |
| Arguments: asarray copy | 8 × 3, float64 | 100.0 | 90.0 | 1.11× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 50,327.5 | 44,953.5 | 1.12× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 112.0 | 100.0 | 1.12× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 56,015.0 | 49,826.5 | 1.12× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 450.0 | 400.0 | 1.12× faster |
| Output reuse: left shift | 512 × 3, int64 | 670.0 | 590.0 | 1.14× faster |
| Output reuse: right shift | 512 × 3, int64 | 670.0 | 590.0 | 1.14× faster |
| Array method: tolist.rows | 3 × 3 float64 | 156.0 | 137.0 | 1.14× faster |
| exp | 1,024 elements | 2,312.0 | 2,022.0 | 1.14× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 2,000.0 | 1.15× faster |
| Array method: tolist | 1,024 elements | 11,684.0 | 10,104.0 | 1.16× faster |
| Array method: transpose | 1,024 elements | 174.5 | 148.5 | 1.18× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,000.0 | 1,700.0 | 1.18× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,900.0 | 3,300.0 | 1.18× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,270.0 | 2,740.0 | 1.19× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,950.0 | 3,300.0 | 1.20× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 1,000.0 | 1.20× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 300.0 | 250.0 | 1.20× faster |
| integer mod | 1,024 elements, int64 | 1,405.7 | 1,171.0 | 1.20× faster |
| integer remainder | 1,024 elements, int64 | 1,407.0 | 1,171.4 | 1.20× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,505.0 | 3,750.0 | 1.20× faster |
| hypot | 1,024 elements | 3,042.3 | 2,516.6 | 1.21× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,900.0 | 1.21× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,900.0 | 1.21× faster |
| Array method: transpose | 3 elements | 180.0 | 148.5 | 1.21× faster |
| Arguments: astype copy | 8 × 3, float64 | 110.0 | 90.0 | 1.22× faster |
| Arguments: astype copy | 512 × 3, float64 | 110.0 | 90.0 | 1.22× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,700.0 | 1.24× faster |
| Array method: ravel | 3 elements | 97.5 | 78.7 | 1.24× faster |
| Array method: reshape | 1,024 elements | 137.1 | 110.6 | 1.24× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,432.3 | 1,155.3 | 1.24× faster |
| Array method: ravel | 1,024 elements | 97.5 | 78.4 | 1.24× faster |
| Output reuse: exp | 512 × 3, float64 | 3,235.0 | 2,600.0 | 1.24× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,459.3 | 1,169.1 | 1.25× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| Output reuse: trunc | 512 × 3, float64 | 450.0 | 360.0 | 1.25× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,255.0 | 2,600.0 | 1.25× faster |
| ceil | 1,024 elements | 435.5 | 346.1 | 1.26× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 1,900.0 | 1.26× faster |
| Output reuse: floor | 512 × 3, float64 | 455.0 | 360.0 | 1.26× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,500.0 | 7,500.0 | 1.27× faster |
| Array method: prod | 1,024 elements | 1,694.5 | 1,335.0 | 1.27× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,200.0 | 7,200.0 | 1.28× faster |
| subtract | 3 elements | 248.4 | 193.4 | 1.28× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 2,100.0 | 1.29× faster |
| Output reuse: degrees | 8 × 3, float64 | 270.0 | 210.0 | 1.29× faster |
| integer negative | 1,024 elements, int64 | 419.5 | 326.1 | 1.29× faster |
| invert | 1,024 elements | 426.6 | 328.6 | 1.30× faster |
| Output reuse: sign | 512 × 3, float64 | 1,000.0 | 770.0 | 1.30× faster |
| bitwise invert | 1,024 elements | 426.6 | 328.3 | 1.30× faster |
| Arguments: fromiter count | 512 Python integers | 7,050.0 | 5,420.0 | 1.30× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,890.0 | 4,520.0 | 1.30× faster |
| power | 3 elements | 271.7 | 208.4 | 1.30× faster |
| bitwise not | 1,024 elements | 427.7 | 328.0 | 1.30× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,890.0 | 4,515.0 | 1.30× faster |
| pow | 3 elements | 269.0 | 206.0 | 1.31× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 47,001.5 | 35,803.5 | 1.31× faster |
| add | 3 elements | 249.6 | 190.0 | 1.31× faster |
| fromiter | 1,024 elements | 13,725.5 | 10,435.0 | 1.32× faster |
| Output reuse: logical not | 8 × 3, float64 | 250.0 | 190.0 | 1.32× faster |
| Output reuse: power | 512 × 3, float64 | 10,130.0 | 7,690.0 | 1.32× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 51,616.5 | 39,182.0 | 1.32× faster |
| operator.divmod | 1,024 elements | 1,916.6 | 1,453.4 | 1.32× faster |
| frombuffer.writable | 1,024 elements | 158.5 | 120.0 | 1.32× faster |
| mod | 3 elements | 270.3 | 204.5 | 1.32× faster |
| Output reuse: sqrt | 512 × 3, float64 | 780.0 | 590.0 | 1.32× faster |
| multiply | 3 elements | 249.6 | 188.6 | 1.32× faster |
| integer absolute | 1,024 elements, int64 | 432.1 | 326.1 | 1.33× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,346.0 | 1,013.1 | 1.33× faster |
| integer add | 1,024 elements, int64 | 474.4 | 356.3 | 1.33× faster |
| remainder | 3 elements | 270.5 | 203.1 | 1.33× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 400.0 | 300.0 | 1.33× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 1,800.0 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 400.0 | 300.0 | 1.33× faster |
| bincount | 1,024 elements | 1,550.5 | 1,162.5 | 1.33× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 400.0 | 299.9 | 1.33× faster |
| integer divmod | 1,024 elements, int64 | 1,925.6 | 1,440.6 | 1.34× faster |
| right shift | 1,024 elements | 532.4 | 397.9 | 1.34× faster |
| zeros | 1,024 elements | 232.5 | 173.0 | 1.34× faster |
| nvarray | 3 elements | 119.9 | 88.8 | 1.35× faster |
| float64 | scalar 3 | 106.0 | 78.5 | 1.35× faster |
| float64 | scalar 1,024 | 106.0 | 78.5 | 1.35× faster |
| integer abs | 1,024 elements, int64 | 438.9 | 324.7 | 1.35× faster |
| Output reuse: logical not | 512 × 3, float64 | 840.0 | 620.0 | 1.35× faster |
| frombuffer.writable | 3 elements | 165.0 | 121.5 | 1.36× faster |
| left shift | 1,024 elements | 516.4 | 379.3 | 1.36× faster |
| log | 1,024 elements | 3,144.0 | 2,307.5 | 1.36× faster |
| divide | 1,024 elements | 502.6 | 368.7 | 1.36× faster |
| Output reuse: log | 8 × 3, float64 | 300.0 | 220.0 | 1.36× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,900.0 | 8,700.0 | 1.37× faster |
| zeros | 3 elements | 119.8 | 87.5 | 1.37× faster |
| nvarray | 1,024 elements | 230.4 | 168.0 | 1.37× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,600.0 | 1.38× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,200.0 | 1,600.0 | 1.38× faster |
| integer operator.negative | 1,024 elements, int64 | 438.8 | 318.7 | 1.38× faster |
| true divide | 1,024 elements | 504.7 | 365.6 | 1.38× faster |
| Output reuse: exp | 8 × 3, float64 | 290.0 | 210.0 | 1.38× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,900.0 | 8,600.0 | 1.38× faster |
| log2 | 1,024 elements | 3,131.0 | 2,258.0 | 1.39× faster |
| Output reuse: square | 8 × 3, float64 | 250.0 | 180.0 | 1.39× faster |
| empty | 3 elements | 120.1 | 86.4 | 1.39× faster |
| Output reuse: divmod | 8 × 3, float64 | 890.0 | 640.0 | 1.39× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 320.0 | 230.0 | 1.39× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,600.0 | 11,200.0 | 1.39× faster |
| integer operator.invert | 1,024 elements, int64 | 447.5 | 320.1 | 1.40× faster |
| Output reuse: log | 512 × 3, float64 | 4,520.0 | 3,230.0 | 1.40× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| integer operator.absolute | 1,024 elements, int64 | 441.3 | 315.2 | 1.40× faster |
| operator.right shift | 1,024 elements | 543.3 | 387.5 | 1.40× faster |
| Output reuse: cos | 512 × 3, float64 | 4,170.0 | 2,970.0 | 1.40× faster |
| integer minimum | 1,024 elements, int64 | 518.2 | 368.4 | 1.41× faster |
| Arguments: bincount weights | 512 elements | 1,070.0 | 760.0 | 1.41× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,645.3 | 1,168.6 | 1.41× faster |
| integer floor divide | 1,024 elements, int64 | 1,420.2 | 1,007.2 | 1.41× faster |
| iterable | 3 elements | 110.0 | 78.0 | 1.41× faster |
| operator.left shift | 1,024 elements | 524.4 | 371.7 | 1.41× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 1,700.0 | 1.41× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,400.0 | 1,700.0 | 1.41× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 1,700.0 | 1.41× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,875.0 | 11,210.0 | 1.42× faster |
| iterable | 1,024 elements | 110.5 | 78.0 | 1.42× faster |
| Output reuse: arccos | 512 × 3, float64 | 5,490.0 | 3,860.0 | 1.42× faster |
| integer maximum | 1,024 elements, int64 | 523.5 | 368.0 | 1.42× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,700.0 | 2,600.0 | 1.42× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 855.0 | 600.0 | 1.43× faster |
| frombuffer | 3 elements | 167.5 | 117.5 | 1.43× faster |
| frombuffer | 1,024 elements | 167.0 | 117.0 | 1.43× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,000.0 | 1,400.0 | 1.43× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 8,450.0 | 5,900.0 | 1.43× faster |
| Output reuse: stack | 512 × 3, float64 | 4,470.0 | 3,120.0 | 1.43× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 860.0 | 600.0 | 1.43× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 2,300.0 | 1.43× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,710.0 | 10,940.0 | 1.44× faster |
| isinf | 1,024 elements | 443.5 | 308.0 | 1.44× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,500.0 | 1.44× faster |
| Array method: reshape | 3 elements | 137.4 | 95.3 | 1.44× faster |
| operator.floordiv | 1,024 elements | 1,431.7 | 992.1 | 1.44× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 6,500.0 | 4,500.0 | 1.44× faster |
| Output reuse: isfinite | 512 × 3, float64 | 420.0 | 290.0 | 1.45× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,490.0 | 3,100.0 | 1.45× faster |
| isnan | 1,024 elements | 445.5 | 307.0 | 1.45× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,600.0 | 1,100.0 | 1.45× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,600.0 | 1,100.0 | 1.45× faster |
| integer operator.add | 1,024 elements, int64 | 495.0 | 340.3 | 1.45× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 11,500.0 | 7,900.0 | 1.46× faster |
| minimum | 1,024 elements | 502.2 | 343.6 | 1.46× faster |
| power | 1,024 elements | 6,841.5 | 4,673.4 | 1.46× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,050.0 | 1,400.0 | 1.46× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 8,200.0 | 5,600.0 | 1.46× faster |
| Output reuse: ceil | 512 × 3, float64 | 455.0 | 310.0 | 1.47× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,170.0 | 4,200.0 | 1.47× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,450.0 | 1.47× faster |
| maximum | 1,024 elements | 505.0 | 343.5 | 1.47× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,900.0 | 2,650.0 | 1.47× faster |
| Output reuse: log2 | 8 × 3, float64 | 310.0 | 210.0 | 1.48× faster |
| in-place floor divide | 1,024 elements | 1,700.0 | 1,150.0 | 1.48× faster |
| arctan | 1,024 elements | 3,589.0 | 2,423.0 | 1.48× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,300.0 | 1,550.0 | 1.48× faster |
| integer not equal | 1,024 elements, int64 | 476.5 | 321.1 | 1.48× faster |
| 3D vector subtraction | pre-existing rows | 260.5 | 175.3 | 1.49× faster |
| pow | 1,024 elements | 6,846.6 | 4,606.2 | 1.49× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11,300.0 | 7,600.0 | 1.49× faster |
| trunc | 3 elements | 248.5 | 167.0 | 1.49× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,450.0 | 2,990.0 | 1.49× faster |
| Output reuse: tan | 512 × 3, float64 | 4,570.0 | 3,070.0 | 1.49× faster |
| Output reuse: sin | 512 × 3, float64 | 4,530.0 | 3,040.0 | 1.49× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,223.4 | 1,491.6 | 1.49× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 899.9 | 600.0 | 1.50× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 2,000.0 | 1.50× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,150.0 | 2,100.0 | 1.50× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,400.0 | 1,600.0 | 1.50× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 400.0 | 1.50× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 400.0 | 1.50× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 500.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 400.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 400.0 | 1.50× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 400.0 | 1.50× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 400.0 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 2,200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 300.0 | 200.0 | 1.50× faster |
| in-place power | 3 elements | 300.0 | 200.0 | 1.50× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,020.0 | 680.0 | 1.50× faster |
| true divide | 3 elements | 243.4 | 162.0 | 1.50× faster |
| 3D vector component-wise multiplication | pre-existing rows | 261.0 | 173.5 | 1.50× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 6,700.0 | 4,450.0 | 1.51× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,500.0 | 8,300.0 | 1.51× faster |
| fmin | 1,024 elements | 535.5 | 355.5 | 1.51× faster |
| fmax | 1,024 elements | 536.5 | 355.5 | 1.51× faster |
| divide | 3 elements | 244.3 | 161.7 | 1.51× faster |
| 2D vector subtraction | pre-existing rows | 260.3 | 172.1 | 1.51× faster |
| floor divide | 3 elements | 270.1 | 178.5 | 1.51× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,180.0 | 1,440.0 | 1.51× faster |
| 3D vector addition | pre-existing rows | 260.9 | 172.3 | 1.51× faster |
| 2D vector addition | pre-existing rows | 259.0 | 171.0 | 1.51× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,000.0 | 3,300.0 | 1.52× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,290.0 | 1,510.0 | 1.52× faster |
| Output reuse: square | 512 × 3, float64 | 455.0 | 300.0 | 1.52× faster |
| fmin.different | 1,024 elements | 501.5 | 330.5 | 1.52× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,600.0 | 8,300.0 | 1.52× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,800.0 | 2,500.0 | 1.52× faster |
| concatenate | 3 elements | 413.5 | 271.5 | 1.52× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 2,100.0 | 1.52× faster |
| interp | 1,024 elements | 4,816.0 | 3,159.5 | 1.52× faster |
| 2D vector component-wise multiplication | pre-existing rows | 260.9 | 170.8 | 1.53× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,600.0 | 1,700.0 | 1.53× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 13,000.0 | 8,500.0 | 1.53× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,700.0 | 1.53× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,600.0 | 1,700.0 | 1.53× faster |
| Arguments: fromiter count | 8 Python integers | 520.0 | 340.0 | 1.53× faster |
| Output reuse: radians | 8 × 3, float64 | 260.0 | 170.0 | 1.53× faster |
| trunc | 1,024 elements | 450.5 | 294.5 | 1.53× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,300.0 | 1,500.0 | 1.53× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 1,500.0 | 1.53× faster |
| empty | 1,024 elements | 141.7 | 92.1 | 1.54× faster |
| square | 3 elements | 257.0 | 167.0 | 1.54× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 13,000.0 | 8,400.0 | 1.55× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 2,000.0 | 1.55× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,400.0 | 8,000.0 | 1.55× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 9,300.0 | 6,000.0 | 1.55× faster |
| fromiter | 3 elements | 383.0 | 247.0 | 1.55× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 450.0 | 290.0 | 1.55× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 450.0 | 290.0 | 1.55× faster |
| Output reuse: rint | 512 × 3, float64 | 450.0 | 290.0 | 1.55× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,730.0 | 2,400.0 | 1.55× faster |
| interp.periodic | 1,024 elements | 25,467.0 | 16,379.0 | 1.55× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 450.0 | 1.56× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,350.0 | 1.56× faster |
| Arguments: empty like shape | 8 × 3, float64 | 280.0 | 180.0 | 1.56× faster |
| integer less equal | 1,024 elements, int64 | 440.5 | 283.1 | 1.56× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,500.0 | 8,000.0 | 1.56× faster |
| Output reuse: trunc | 8 × 3, float64 | 250.0 | 160.0 | 1.56× faster |
| integer greater | 1,024 elements, int64 | 445.4 | 284.8 | 1.56× faster |
| integer less | 1,024 elements, int64 | 442.7 | 282.9 | 1.56× faster |
| Arguments: transpose axes | 8 × 3, float64 | 360.0 | 230.0 | 1.57× faster |
| integer greater equal | 1,024 elements, int64 | 447.1 | 285.6 | 1.57× faster |
| floor | 1,024 elements | 424.2 | 270.7 | 1.57× faster |
| arcsin | 1,024 elements | 4,217.5 | 2,690.5 | 1.57× faster |
| integer equal | 1,024 elements, int64 | 450.0 | 286.5 | 1.57× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,100.0 | 700.0 | 1.57× faster |
| Output reuse: arctan | 8 × 3, float64 | 330.0 | 210.0 | 1.57× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 660.0 | 420.0 | 1.57× faster |
| Output reuse: cos | 8 × 3, float64 | 300.0 | 190.0 | 1.58× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,800.0 | 8,100.0 | 1.58× faster |
| integer operator.not equal | 1,024 elements, int64 | 483.1 | 305.6 | 1.58× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,100.0 | 5,750.0 | 1.58× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 950.0 | 600.0 | 1.58× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 950.0 | 600.0 | 1.58× faster |
| Output reuse: round | 512 × 3, float64 | 840.0 | 530.0 | 1.58× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 460.0 | 290.0 | 1.59× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 12,850.0 | 8,100.0 | 1.59× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,850.0 | 8,100.0 | 1.59× faster |
| Arguments: transpose axes | 512 × 3, float64 | 365.0 | 230.0 | 1.59× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.0 | 1,700.0 | 1.59× faster |
| ndim | 3 elements | 152.5 | 96.0 | 1.59× faster |
| ndim | 1,024 elements | 152.5 | 96.0 | 1.59× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,190.0 | 3,265.0 | 1.59× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,200.0 | 8,300.0 | 1.59× faster |
| Arguments: take clip | 8 × 3, float64 | 700.0 | 440.0 | 1.59× faster |
| Output reuse: arcsin | 8 × 3, float64 | 350.0 | 220.0 | 1.59× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 670.0 | 420.0 | 1.60× faster |
| cos | 1,024 elements | 2,845.6 | 1,781.0 | 1.60× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,200.0 | 8,250.0 | 1.60× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 500.0 | 1.60× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 400.0 | 250.0 | 1.60× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 800.0 | 500.0 | 1.60× faster |
| Output reuse: expm1 | 8 × 3, float64 | 320.0 | 200.0 | 1.60× faster |
| Output reuse: signbit | 512 × 3, float64 | 400.0 | 250.0 | 1.60× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 12,800.0 | 7,999.9 | 1.60× faster |
| array | 3 elements | 224.2 | 140.0 | 1.60× faster |
| sqrt | 1,024 elements | 621.6 | 388.1 | 1.60× faster |
| negative | 1,024 elements | 422.5 | 263.7 | 1.60× faster |
| expm1 | 1,024 elements | 2,978.0 | 1,854.0 | 1.61× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,250.0 | 1,400.0 | 1.61× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,250.0 | 1,400.0 | 1.61× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,000.0 | 3,100.0 | 1.61× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,782.8 | 2,343.0 | 1.61× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,300.0 | 1.62× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 680.0 | 420.0 | 1.62× faster |
| abs | 1,024 elements | 428.2 | 263.9 | 1.62× faster |
| fmin | 3 elements | 277.5 | 171.0 | 1.62× faster |
| absolute | 1,024 elements | 428.7 | 264.0 | 1.62× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 650.0 | 400.0 | 1.62× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 650.0 | 400.0 | 1.62× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 650.0 | 400.0 | 1.62× faster |
| fabs | 3 elements | 255.5 | 157.0 | 1.63× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,700.0 | 7,800.0 | 1.63× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,700.0 | 7,800.0 | 1.63× faster |
| around.decimals | 1,024 elements | 2,138.5 | 1,313.0 | 1.63× faster |
| Output reuse: log10 | 8 × 3, float64 | 360.0 | 220.0 | 1.64× faster |
| Output reuse: log1p | 8 × 3, float64 | 360.0 | 220.0 | 1.64× faster |
| vecdot | 1,024 elements | 891.5 | 544.5 | 1.64× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,100.0 | 8,000.0 | 1.64× faster |
| round.decimals | 1,024 elements | 2,135.0 | 1,300.0 | 1.64× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,400.0 | 1.64× faster |
| prod | 1,024 elements | 2,149.0 | 1,307.5 | 1.64× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,150.0 | 8,000.0 | 1.64× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,800.0 | 1,700.0 | 1.65× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,300.0 | 2,000.0 | 1.65× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,300.0 | 2,000.0 | 1.65× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 330.0 | 200.0 | 1.65× faster |
| copysign | 3 elements | 279.0 | 169.0 | 1.65× faster |
| squeeze | 1 × 3 | 251.0 | 152.0 | 1.65× faster |
| Output reuse: maximum | 512 × 3, float64 | 900.0 | 545.0 | 1.65× faster |
| Output reuse: minimum | 512 × 3, float64 | 910.0 | 550.0 | 1.65× faster |
| Output reuse: divide | 512 × 3, float64 | 680.0 | 410.0 | 1.66× faster |
| var | 3 elements | 4,622.5 | 2,784.0 | 1.66× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 999.9 | 600.0 | 1.67× faster |
| Array method: copy | 3 elements | 164.0 | 98.4 | 1.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,250.0 | 750.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 600.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 500.0 | 300.0 | 1.67× faster |
| in-place floor divide | 3 elements | 500.0 | 300.0 | 1.67× faster |
| Arguments: empty like shape | 512 × 3, float64 | 300.0 | 180.0 | 1.67× faster |
| Output reuse: clip | 512 × 3, float64 | 2,240.0 | 1,340.0 | 1.67× faster |
| atleast 1d | 3 elements | 226.0 | 135.0 | 1.67× faster |
| add | 1,024 elements | 495.4 | 295.3 | 1.68× faster |
| var | 1,024 elements | 5,548.5 | 3,305.0 | 1.68× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,620.0 | 17,635.0 | 1.68× faster |
| Array protocol: unpickle | 3 int64 elements | 1,927.1 | 1,145.4 | 1.68× faster |
| multiply | 1,024 elements | 495.7 | 294.6 | 1.68× faster |
| fmax | 3 elements | 287.0 | 170.5 | 1.68× faster |
| empty like | 3 elements | 208.0 | 123.5 | 1.68× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,200.0 | 1,300.0 | 1.69× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,200.0 | 1,300.0 | 1.69× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,200.0 | 1,300.0 | 1.69× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,200.0 | 1,300.0 | 1.69× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,300.0 | 1.69× faster |
| Arguments: searchsorted right | 512 elements | 660.0 | 390.0 | 1.69× faster |
| atleast 1d | 1,024 elements | 228.5 | 135.0 | 1.69× faster |
| Output reuse: floor divide | 8 × 3, float64 | 610.0 | 360.0 | 1.69× faster |
| logical not | 1,024 elements | 674.1 | 397.1 | 1.70× faster |
| arange | 1,024 elements | 446.3 | 262.9 | 1.70× faster |
| Array method: flatten | 3 elements | 167.3 | 98.5 | 1.70× faster |
| integer operator.greater | 1,024 elements, int64 | 455.1 | 267.8 | 1.70× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,550.0 | 1,500.0 | 1.70× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 850.0 | 500.0 | 1.70× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,870.0 | 1,100.0 | 1.70× faster |
| flip | 3 elements | 343.0 | 201.5 | 1.70× faster |
| rint | 3 elements | 249.5 | 146.5 | 1.70× faster |
| sqrt out | 512 elements | 460.0 | 270.0 | 1.70× faster |
| where(condition): 1d | 8 elements | 290.0 | 170.0 | 1.71× faster |
| integer operator.less | 1,024 elements, int64 | 457.3 | 268.0 | 1.71× faster |
| diagonal | 1 × 3 | 458.0 | 268.0 | 1.71× faster |
| subtract | 1,024 elements | 503.0 | 294.2 | 1.71× faster |
| Output reuse: take | 8 × 3, float64 | 1,010.0 | 590.0 | 1.71× faster |
| flip | 1,024 elements | 343.5 | 200.5 | 1.71× faster |
| radians | 3 elements | 225.7 | 131.7 | 1.71× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 350.0 | 1.71× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 2,100.0 | 1.71× faster |
| Output reuse: sinh | 8 × 3, float64 | 360.0 | 210.0 | 1.71× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,290.0 | 17,655.0 | 1.72× faster |
| integer operator.greater equal | 1,024 elements, int64 | 461.1 | 268.5 | 1.72× faster |
| integer operator.less equal | 1,024 elements, int64 | 460.5 | 268.1 | 1.72× faster |
| degrees | 3 elements | 225.9 | 131.4 | 1.72× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,360.0 | 790.0 | 1.72× faster |
| log2 | 3 elements | 250.5 | 145.5 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,800.0 | 1.72× faster |
| integer operator.equal | 1,024 elements, int64 | 462.9 | 268.2 | 1.73× faster |
| tan | 1,024 elements | 3,716.2 | 2,149.9 | 1.73× faster |
| integer floor divide | 3 elements, int64 | 251.0 | 145.2 | 1.73× faster |
| expm1 | 3 elements | 259.5 | 150.0 | 1.73× faster |
| ones | 1,024 elements | 723.0 | 417.7 | 1.73× faster |
| square | 1,024 elements | 445.0 | 257.0 | 1.73× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,500.0 | 1.73× faster |
| Output reuse: isinf | 8 × 3, float64 | 260.0 | 150.0 | 1.73× faster |
| rad2deg | 3 elements | 227.1 | 131.0 | 1.73× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,950.0 | 1,700.0 | 1.74× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 1,900.0 | 1.74× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,340.0 | 770.0 | 1.74× faster |
| deg2rad | 3 elements | 229.4 | 131.8 | 1.74× faster |
| Output reuse: power | 8 × 3, float64 | 540.0 | 310.0 | 1.74× faster |
| Output reuse: arccos | 8 × 3, float64 | 340.0 | 195.0 | 1.74× faster |
| diagonal | 32 × 32 | 472.5 | 270.5 | 1.75× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 399.9 | 1.75× faster |
| integer less equal | 3 elements, int64 | 249.1 | 142.1 | 1.75× faster |
| Output reuse: amax | 512 × 3, float64 | 9,260.0 | 5,270.0 | 1.76× faster |
| Output reuse: left shift | 8 × 3, int64 | 440.0 | 250.0 | 1.76× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,700.0 | 1.76× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 1,700.0 | 1.76× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,000.0 | 1,700.0 | 1.76× faster |
| integer less | 3 elements, int64 | 248.6 | 140.8 | 1.77× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 8,300.0 | 4,700.0 | 1.77× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| integer remainder | 3 elements, int64 | 248.5 | 140.1 | 1.77× faster |
| arcsin | 3 elements | 261.0 | 147.0 | 1.78× faster |
| integer greater equal | 3 elements, int64 | 250.2 | 140.8 | 1.78× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 1,800.0 | 1.78× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 450.0 | 1.78× faster |
| integer equal | 3 elements, int64 | 250.3 | 140.6 | 1.78× faster |
| size | 1,024 elements | 180.0 | 101.0 | 1.78× faster |
| integer greater | 3 elements, int64 | 252.1 | 141.4 | 1.78× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 910.0 | 510.0 | 1.78× faster |
| exp | 3 elements | 257.0 | 144.0 | 1.78× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,580.0 | 885.0 | 1.79× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,400.0 | 1.79× faster |
| integer mod | 3 elements, int64 | 248.0 | 138.8 | 1.79× faster |
| log1p | 1,024 elements | 4,866.5 | 2,723.5 | 1.79× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 8,400.0 | 4,700.0 | 1.79× faster |
| logical xor | 3 elements | 249.5 | 139.5 | 1.79× faster |
| fmin.different | 3 elements | 258.5 | 144.5 | 1.79× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,200.0 | 5,700.0 | 1.79× faster |
| Output reuse: equal | 512 × 3, float64 | 770.0 | 430.0 | 1.79× faster |
| Output reuse: less | 512 × 3, float64 | 770.0 | 430.0 | 1.79× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,150.0 | 1,200.0 | 1.79× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,505.0 | 840.0 | 1.79× faster |
| size | 3 elements | 181.0 | 101.0 | 1.79× faster |
| integer pow | 3 elements, int64 | 250.0 | 139.5 | 1.79× faster |
| Output reuse: greater | 512 × 3, float64 | 780.0 | 435.0 | 1.79× faster |
| 3D vector component-wise division | pre-existing rows | 258.4 | 144.0 | 1.79× faster |
| less equal | 3 elements | 256.4 | 142.8 | 1.80× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,600.0 | 5,900.0 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 900.0 | 500.0 | 1.80× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 500.0 | 1.80× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 900.0 | 500.0 | 1.80× faster |
| Arguments: take wrap | 8 × 3, float64 | 720.0 | 400.0 | 1.80× faster |
| Arguments: bincount weights | 8 elements | 360.0 | 200.0 | 1.80× faster |
| Output reuse: right shift | 8 × 3, int64 | 450.0 | 250.0 | 1.80× faster |
| sinh | 3 elements | 267.5 | 148.5 | 1.80× faster |
| less | 3 elements | 256.4 | 142.3 | 1.80× faster |
| equal | 3 elements | 256.1 | 142.1 | 1.80× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 16,015.0 | 8,875.0 | 1.80× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,300.0 | 5,700.0 | 1.81× faster |
| Output reuse: abs | 512 × 3, float64 | 470.0 | 260.0 | 1.81× faster |
| integer not equal | 3 elements, int64 | 253.9 | 140.3 | 1.81× faster |
| greater | 3 elements | 257.6 | 142.3 | 1.81× faster |
| log | 3 elements | 258.0 | 142.5 | 1.81× faster |
| not equal | 3 elements | 256.6 | 141.7 | 1.81× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,700.0 | 5,900.0 | 1.81× faster |
| logical or | 3 elements | 254.3 | 140.2 | 1.81× faster |
| right shift | 3 elements | 246.6 | 135.9 | 1.81× faster |
| arctan | 3 elements | 267.0 | 147.0 | 1.82× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D vector component-wise division | pre-existing rows | 256.2 | 140.9 | 1.82× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 1,700.0 | 1.82× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 310.0 | 170.0 | 1.82× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,200.0 | 2,300.0 | 1.83× faster |
| bitwise and | 3 elements | 248.2 | 135.8 | 1.83× faster |
| integer power | 3 elements, int64 | 255.4 | 139.7 | 1.83× faster |
| left shift | 3 elements | 247.8 | 135.4 | 1.83× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,075.0 | 3,860.0 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,100.0 | 600.0 | 1.83× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 550.0 | 300.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| Output reuse: not equal | 512 × 3, float64 | 770.0 | 420.0 | 1.83× faster |
| Output reuse: less equal | 512 × 3, float64 | 770.0 | 420.0 | 1.83× faster |
| Output reuse: greater equal | 512 × 3, float64 | 770.0 | 420.0 | 1.83× faster |
| greater equal | 3 elements | 261.0 | 142.2 | 1.84× faster |
| bitwise or | 3 elements | 249.0 | 135.6 | 1.84× faster |
| Output reuse: negative | 512 × 3, float64 | 460.0 | 250.0 | 1.84× faster |
| bitwise xor | 3 elements | 248.6 | 135.1 | 1.84× faster |
| log1p | 3 elements | 273.5 | 148.5 | 1.84× faster |
| not equal | 1,024 elements | 592.7 | 321.8 | 1.84× faster |
| Array method: astype | 3 elements | 203.4 | 110.4 | 1.84× faster |
| arcsinh | 3 elements | 269.0 | 146.0 | 1.84× faster |
| bincount | 3 elements | 266.5 | 144.5 | 1.84× faster |
| concatenate | 1,024 elements | 861.0 | 466.5 | 1.85× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| sqrt out | 8 elements | 240.0 | 130.0 | 1.85× faster |
| Output reuse: rint | 8 × 3, float64 | 240.0 | 130.0 | 1.85× faster |
| integer add | 3 elements, int64 | 248.8 | 134.6 | 1.85× faster |
| copysign | 1,024 elements | 719.5 | 389.0 | 1.85× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,350.0 | 1.85× faster |
| Output reuse: sin | 8 × 3, float64 | 315.0 | 170.0 | 1.85× faster |
| integer subtract | 3 elements, int64 | 246.8 | 132.9 | 1.86× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,400.0 | 1.86× faster |
| sign | 1,024 elements | 954.0 | 513.6 | 1.86× faster |
| log10 | 3 elements | 269.0 | 144.5 | 1.86× faster |
| full | 1,024 elements | 675.0 | 362.5 | 1.86× faster |
| operator.divmod | 3 elements | 559.4 | 299.7 | 1.87× faster |
| bitwise and | 1,024 elements | 476.6 | 254.7 | 1.87× faster |
| Output reuse: amin | 512 × 3, float64 | 9,300.0 | 4,970.0 | 1.87× faster |
| isfinite | 1,024 elements | 433.5 | 231.5 | 1.87× faster |
| bitwise or | 1,024 elements | 477.6 | 254.8 | 1.87× faster |
| nanmax | 1,024 elements, finite/NaN | 1,742.5 | 929.5 | 1.87× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 400.0 | 1.88× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 400.0 | 1.88× faster |
| where(condition): 2d | 8 × 2 | 460.0 | 245.0 | 1.88× faster |
| unique: return counts | 512 elements | 7,240.0 | 3,850.0 | 1.88× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 790.0 | 420.0 | 1.88× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 320.0 | 170.0 | 1.88× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,250.0 | 17,650.0 | 1.88× faster |
| bitwise xor | 1,024 elements | 481.2 | 255.1 | 1.89× faster |
| Array method: copy | 1,024 elements | 342.0 | 181.2 | 1.89× faster |
| integer divmod | 3 elements, int64 | 540.7 | 286.4 | 1.89× faster |
| integer multiply | 3 elements, int64 | 251.8 | 132.9 | 1.89× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,900.0 | 1.89× faster |
| divmod | 1,024 elements | 7,871.5 | 4,154.3 | 1.89× faster |
| Array method: flatten | 1,024 elements | 344.6 | 181.6 | 1.90× faster |
| Arguments: sort descending | 512 × 3, float64 | 8,350.0 | 4,400.0 | 1.90× faster |
| sin out | 8 elements | 285.0 | 150.0 | 1.90× faster |
| logical and | 3 elements | 253.5 | 133.3 | 1.90× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 400.0 | 210.0 | 1.90× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 33,565.0 | 17,610.0 | 1.91× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,050.0 | 1,600.0 | 1.91× faster |
| ceil | 3 elements | 231.7 | 121.4 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,450.0 | 1,800.0 | 1.92× faster |
| signbit | 3 elements | 257.0 | 134.0 | 1.92× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,250.0 | 1.92× faster |
| floor | 3 elements | 231.4 | 120.5 | 1.92× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| Output reuse: positive | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| Output reuse: sqrt | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| Output reuse: floor | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| Output reuse: ceil | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| Output reuse: invert | 8 × 3, int64 | 250.0 | 130.0 | 1.92× faster |
| Output reuse: sign | 8 × 3, float64 | 260.0 | 135.0 | 1.93× faster |
| nanmin | 1,024 elements, finite/NaN | 1,782.5 | 925.5 | 1.93× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,400.0 | 2,800.0 | 1.93× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,400.0 | 2,800.0 | 1.93× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,900.0 | 1,500.0 | 1.93× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,900.0 | 1,500.0 | 1.93× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 580.0 | 300.0 | 1.93× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| integer subtract | 1,024 elements, int64 | 487.5 | 250.9 | 1.94× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 1,800.0 | 1.94× faster |
| signbit | 1,024 elements | 411.5 | 211.5 | 1.95× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,100.0 | 5,700.0 | 1.95× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 1,900.0 | 1.95× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 1,900.0 | 1.95× faster |
| isscalar | 1,024 elements | 438.5 | 224.5 | 1.95× faster |
| log10 | 1,024 elements | 4,709.5 | 2,406.0 | 1.96× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,550.0 | 5,900.0 | 1.96× faster |
| Output reuse: isnan | 8 × 3, float64 | 255.0 | 130.0 | 1.96× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,400.0 | 2,750.0 | 1.96× faster |
| Output reuse: concatenate | 8 × 3, float64 | 550.0 | 280.0 | 1.96× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,600.0 | 5,900.0 | 1.97× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,150.0 | 1,600.0 | 1.97× faster |
| logical and | 1,024 elements | 1,010.2 | 513.1 | 1.97× faster |
| unique | 1,024 elements | 12,322.0 | 6,256.4 | 1.97× faster |
| arctan2 | 1,024 elements | 8,678.0 | 4,405.5 | 1.97× faster |
| Output reuse: tan | 8 × 3, float64 | 335.0 | 170.0 | 1.97× faster |
| hypot | 3 elements | 251.9 | 127.5 | 1.98× faster |
| arange | 3 elements | 263.1 | 132.9 | 1.98× faster |
| array split | 1,024 elements | 3,821.5 | 1,927.0 | 1.98× faster |
| operator.floordiv | 3 elements | 262.3 | 132.0 | 1.99× faster |
| isscalar | 3 elements | 442.5 | 222.5 | 1.99× faster |
| isfinite | 3 elements | 259.0 | 130.0 | 1.99× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,350.0 | 5,680.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 799.9 | 400.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 799.9 | 400.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 799.9 | 400.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,200.0 | 600.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 600.0 | 300.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 1,250.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,350.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 350.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 350.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 350.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 300.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 300.0 | 2.00× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 400.0 | 200.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 800.0 | 400.0 | 2.00× faster |
| in-place left shift | 1,024 elements | 700.0 | 350.0 | 2.00× faster |
| in-place right shift | 1,024 elements | 800.0 | 400.0 | 2.00× faster |
| Arguments: astype dtype | 8 × 3, float64 | 240.0 | 120.0 | 2.00× faster |
| Output reuse: abs | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: negative | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: isfinite | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: signbit | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: copysign | 512 × 3, float64 | 960.0 | 480.0 | 2.00× faster |
| isnan | 3 elements | 261.0 | 130.5 | 2.00× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 800.0 | 399.9 | 2.00× faster |
| sinh | 1,024 elements | 4,937.5 | 2,466.5 | 2.00× faster |
| isinf | 3 elements | 260.5 | 130.0 | 2.00× faster |
| squeeze | 1 × 16 × 64 | 240.5 | 120.0 | 2.00× faster |
| rint | 1,024 elements | 444.0 | 220.5 | 2.01× faster |
| full like | 1,024 elements | 808.0 | 400.5 | 2.02× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,300.0 | 5,600.0 | 2.02× faster |
| around.decimals | 3 elements | 1,488.5 | 737.0 | 2.02× faster |
| Array protocol: pickle | 3 int64 elements | 3,074.2 | 1,521.7 | 2.02× faster |
| floor divide | 1,024 elements | 7,509.0 | 3,715.8 | 2.02× faster |
| sin out | 512 elements | 2,730.0 | 1,350.0 | 2.02× faster |
| integer power | 1,024 elements, int64 | 1,313.5 | 648.9 | 2.02× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,410.0 | 1,190.0 | 2.03× faster |
| integer pow | 1,024 elements, int64 | 1,315.9 | 649.6 | 2.03× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,100.0 | 3,000.0 | 2.03× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,500.0 | 1,720.0 | 2.03× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,500.0 | 2,700.0 | 2.04× faster |
| round.decimals | 3 elements | 1,495.5 | 734.0 | 2.04× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,650.0 | 1,300.0 | 2.04× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,650.0 | 1,300.0 | 2.04× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,650.0 | 1,300.0 | 2.04× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,000.0 | 4,900.0 | 2.04× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,000.0 | 4,900.0 | 2.04× faster |
| copy | 3 elements | 310.5 | 152.0 | 2.04× faster |
| Output reuse: divmod | 512 × 3, float64 | 12,800.0 | 6,260.0 | 2.04× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 499.2 | 244.1 | 2.05× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,250.0 | 610.0 | 2.05× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 810.0 | 395.0 | 2.05× faster |
| operator.xor | 1,024 elements | 499.3 | 243.3 | 2.05× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,650.0 | 4,700.0 | 2.05× faster |
| operator.left shift | 3 elements | 259.5 | 126.3 | 2.05× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,600.0 | 2.06× faster |
| copy | 1,024 elements | 498.5 | 241.5 | 2.06× faster |
| operator.right shift | 3 elements | 259.6 | 125.7 | 2.07× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 1,500.0 | 2.07× faster |
| integer operator.less equal | 3 elements, int64 | 263.6 | 127.4 | 2.07× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 506.6 | 244.8 | 2.07× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,160.0 | 3,940.0 | 2.07× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 239.7 | 115.6 | 2.07× faster |
| Output reuse: fabs | 8 × 3, float64 | 280.0 | 135.0 | 2.07× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,300.0 | 2.08× faster |
| Output reuse: fmin | 512 × 3, float64 | 810.0 | 390.0 | 2.08× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,365.0 | 1,620.0 | 2.08× faster |
| operator.xor | 3 elements | 262.1 | 125.9 | 2.08× faster |
| linspace: dtype=float64 | 512 samples | 3,270.0 | 1,570.0 | 2.08× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| atleast 2d | 1,024 elements | 401.5 | 192.5 | 2.09× faster |
| integer operator.bitwise or | 3 elements, int64 | 261.4 | 125.3 | 2.09× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,550.0 | 1,700.0 | 2.09× faster |
| atleast 2d | 3 elements | 402.0 | 192.5 | 2.09× faster |
| integer operator.power | 1,024 elements, int64 | 1,326.5 | 634.7 | 2.09× faster |
| integer operator.subtract | 1,024 elements, int64 | 495.1 | 236.5 | 2.09× faster |
| integer operator.bitwise and | 3 elements, int64 | 261.9 | 125.0 | 2.10× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,970.0 | 940.0 | 2.10× faster |
| integer operator.power | 3 elements, int64 | 263.0 | 125.4 | 2.10× faster |
| integer operator.not equal | 3 elements, int64 | 267.5 | 127.5 | 2.10× faster |
| less | 1,024 elements | 593.0 | 282.6 | 2.10× faster |
| equal | 1,024 elements | 597.6 | 284.6 | 2.10× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,100.0 | 1,000.0 | 2.10× faster |
| Output reuse: add | 512 × 3, float64 | 630.0 | 300.0 | 2.10× faster |
| cos | 3 elements | 232.1 | 110.5 | 2.10× faster |
| result type | 1,024 elements | 143.7 | 68.4 | 2.10× faster |
| integer operator.equal | 3 elements, int64 | 264.1 | 125.7 | 2.10× faster |
| less equal | 1,024 elements | 596.2 | 283.6 | 2.10× faster |
| integer operator.less | 3 elements, int64 | 264.9 | 126.0 | 2.10× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 820.0 | 390.0 | 2.10× faster |
| Output reuse: fmax | 512 × 3, float64 | 820.0 | 390.0 | 2.10× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,050.0 | 1,450.0 | 2.10× faster |
| result type | 3 elements | 143.8 | 68.3 | 2.11× faster |
| greater | 1,024 elements | 594.8 | 282.2 | 2.11× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,700.0 | 4,600.0 | 2.11× faster |
| arctan2 | 3 elements | 269.5 | 127.7 | 2.11× faster |
| integer operator.remainder | 3 elements, int64 | 259.0 | 122.7 | 2.11× faster |
| Array method: min | 1,024 elements | 502.0 | 237.8 | 2.11× faster |
| integer operator.greater equal | 3 elements, int64 | 267.3 | 126.5 | 2.11× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,500.0 | 2,600.0 | 2.12× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,500.0 | 2,600.0 | 2.12× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,500.0 | 2,600.0 | 2.12× faster |
| shape | 3 elements | 165.0 | 78.0 | 2.12× faster |
| arccos | 3 elements | 237.0 | 112.0 | 2.12× faster |
| integer operator.greater | 3 elements, int64 | 267.5 | 126.4 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,700.0 | 2.12× faster |
| repeat | 1,024 elements | 1,749.0 | 825.0 | 2.12× faster |
| greater equal | 1,024 elements | 597.6 | 281.7 | 2.12× faster |
| integer multiply | 1,024 elements, int64 | 781.6 | 367.9 | 2.12× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 800.0 | 2.12× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 850.0 | 400.0 | 2.12× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 850.0 | 400.0 | 2.12× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 850.0 | 399.9 | 2.13× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,265.0 | 1,065.0 | 2.13× faster |
| shape | 1,024 elements | 166.0 | 78.0 | 2.13× faster |
| minimum | 3 elements | 253.5 | 119.1 | 2.13× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,550.0 | 2.13× faster |
| split | 1,024 elements | 4,272.5 | 2,005.5 | 2.13× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 980.0 | 460.0 | 2.13× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 1,500.0 | 2.13× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,350.0 | 1,100.0 | 2.14× faster |
| Output reuse: divide | 8 × 3, float64 | 385.0 | 180.0 | 2.14× faster |
| tan | 3 elements | 234.6 | 109.5 | 2.14× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,350.0 | 2.15× faster |
| where(condition): 1d | 512 elements | 1,160.0 | 540.0 | 2.15× faster |
| normalize | 1,024 elements | 1,939.7 | 902.3 | 2.15× faster |
| maximum | 3 elements | 255.4 | 118.8 | 2.15× faster |
| logical not | 3 elements | 229.5 | 106.6 | 2.15× faster |
| sin | 3 elements | 239.0 | 111.0 | 2.15× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,600.0 | 2,600.0 | 2.15× faster |
| array split | 3 elements | 3,285.5 | 1,523.0 | 2.16× faster |
| bitwise not | 3 elements | 227.4 | 105.4 | 2.16× faster |
| integer negative | 3 elements, int64 | 228.5 | 105.8 | 2.16× faster |
| Array method: max | 1,024 elements | 514.9 | 237.9 | 2.16× faster |
| invert | 3 elements | 230.3 | 106.3 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 650.0 | 300.0 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 650.0 | 300.0 | 2.17× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 650.0 | 300.0 | 2.17× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 650.0 | 300.0 | 2.17× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 650.0 | 300.0 | 2.17× faster |
| Output reuse: add | 8 × 3, float64 | 390.0 | 180.0 | 2.17× faster |
| bitwise invert | 3 elements | 230.3 | 106.2 | 2.17× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,200.0 | 4,700.0 | 2.17× faster |
| Output reuse: subtract | 512 × 3, float64 | 630.0 | 290.0 | 2.17× faster |
| Output reuse: multiply | 512 × 3, float64 | 630.0 | 290.0 | 2.17× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,000.0 | 460.0 | 2.17× faster |
| Output reuse: log10 | 512 × 3, float64 | 6,830.0 | 3,140.0 | 2.18× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,050.0 | 1,400.0 | 2.18× faster |
| Output reuse: vecdot | 8 × 3, float64 | 610.0 | 280.0 | 2.18× faster |
| ones like | 1,024 elements | 966.5 | 443.5 | 2.18× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,250.0 | 4,700.0 | 2.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,600.0 | 1,650.0 | 2.18× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,100.0 | 2.18× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,500.0 | 1,600.0 | 2.19× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,910.0 | 1,330.0 | 2.19× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,050.0 | 2.19× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,050.0 | 2.19× faster |
| Output reuse: floor divide | 512 × 3, float64 | 12,520.0 | 5,710.0 | 2.19× faster |
| integer operator.add | 3 elements, int64 | 260.0 | 118.4 | 2.20× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,000.0 | 2.20× faster |
| integer absolute | 3 elements, int64 | 231.0 | 104.8 | 2.20× faster |
| positive | 3 elements | 230.4 | 104.5 | 2.20× faster |
| integer positive | 3 elements, int64 | 231.5 | 104.8 | 2.21× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,950.0 | 4,500.0 | 2.21× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,400.0 | 2.21× faster |
| integer abs | 3 elements, int64 | 232.4 | 104.8 | 2.22× faster |
| integer operator.subtract | 3 elements, int64 | 259.8 | 117.1 | 2.22× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,000.0 | 900.0 | 2.22× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,000.0 | 900.0 | 2.22× faster |
| Output reuse: fmin | 8 × 3, float64 | 400.0 | 180.0 | 2.22× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,900.0 | 4,450.0 | 2.22× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 8,900.0 | 4,000.0 | 2.23× faster |
| sign | 3 elements | 234.1 | 105.0 | 2.23× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,800.0 | 1,700.0 | 2.24× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 570.0 | 255.0 | 2.24× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,030.0 | 460.0 | 2.24× faster |
| linalg.norm | 1,024 elements | 1,237.1 | 551.8 | 2.24× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 899.9 | 400.0 | 2.25× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,600.0 | 1,600.0 | 2.25× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 800.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 800.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 800.0 | 2.25× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,150.0 | 1,400.0 | 2.25× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 900.0 | 400.0 | 2.25× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,200.0 | 2.25× faster |
| Output reuse: hypot | 8 × 3, float64 | 450.0 | 200.0 | 2.25× faster |
| integer operator.multiply | 3 elements, int64 | 264.5 | 117.5 | 2.25× faster |
| integer operator.multiply | 1,024 elements, int64 | 796.3 | 352.8 | 2.26× faster |
| Output reuse: multiply | 8 × 3, float64 | 395.0 | 175.0 | 2.26× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,000.0 | 6,200.0 | 2.26× faster |
| Arguments: interp period | 512 elements | 10,660.0 | 4,720.0 | 2.26× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,300.0 | 1,900.0 | 2.26× faster |
| integer maximum | 3 elements, int64 | 247.1 | 109.1 | 2.26× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,020.0 | 450.0 | 2.27× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,020.0 | 450.0 | 2.27× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,100.0 | 4,000.0 | 2.27× faster |
| sin | 1,024 elements | 4,112.6 | 1,806.1 | 2.28× faster |
| Arguments: take clip | 512 × 3, float64 | 3,690.0 | 1,620.0 | 2.28× faster |
| integer minimum | 3 elements, int64 | 248.5 | 108.9 | 2.28× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 8,900.0 | 3,900.0 | 2.28× faster |
| split | 3 elements | 3,666.5 | 1,606.0 | 2.28× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 1,050.0 | 2.29× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 700.0 | 2.29× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 350.0 | 2.29× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 800.0 | 350.0 | 2.29× faster |
| transpose | 16 × 64 | 278.5 | 121.5 | 2.29× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 390.0 | 170.0 | 2.29× faster |
| Output reuse: subtract | 8 × 3, float64 | 390.0 | 170.0 | 2.29× faster |
| integer positive | 1,024 elements, int64 | 430.0 | 187.4 | 2.29× faster |
| linspace: retstep=True | 512 samples | 3,030.0 | 1,320.0 | 2.30× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,350.0 | 2.30× faster |
| bool | scalar 3 | 177.0 | 77.0 | 2.30× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 14,300.0 | 6,200.0 | 2.31× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| Output reuse: remainder | 8 × 3, float64 | 600.0 | 260.0 | 2.31× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 625.0 | 270.0 | 2.31× faster |
| Output reuse: sinh | 512 × 3, float64 | 7,160.0 | 3,090.0 | 2.32× faster |
| bool | scalar 1,024 | 178.5 | 77.0 | 2.32× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,800.0 | 6,800.0 | 2.32× faster |
| transpose | 1 × 3 | 281.5 | 121.0 | 2.33× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 302.0 | 129.5 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 699.9 | 300.0 | 2.33× faster |
| indices | 32 × 32 | 2,328.5 | 998.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 700.0 | 300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 700.0 | 300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 700.0 | 300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 700.0 | 300.0 | 2.33× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,050.0 | 450.0 | 2.33× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 700.0 | 300.0 | 2.33× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,900.0 | 2,100.0 | 2.33× faster |
| Array method: all | 1,024 elements | 1,129.6 | 483.4 | 2.34× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,550.0 | 2,800.0 | 2.34× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,350.0 | 1,000.0 | 2.35× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 400.0 | 170.0 | 2.35× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,300.0 | 6,500.0 | 2.35× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,800.0 | 6,700.0 | 2.36× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,800.0 | 6,700.0 | 2.36× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,800.0 | 6,700.0 | 2.36× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,200.0 | 3,900.0 | 2.36× faster |
| Arguments: tobytes order | 8 × 3, float64 | 260.0 | 110.0 | 2.36× faster |
| arcsinh | 1,024 elements | 6,730.0 | 2,846.0 | 2.36× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,490.0 | 5,280.0 | 2.37× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,500.0 | 6,550.0 | 2.37× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,400.0 | 6,500.0 | 2.37× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,400.0 | 6,500.0 | 2.37× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 950.0 | 400.0 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 950.0 | 400.0 | 2.38× faster |
| absolute | 3 elements | 237.7 | 100.0 | 2.38× faster |
| abs | 3 elements | 238.0 | 100.1 | 2.38× faster |
| 3D vector absolute value | pre-existing rows | 237.2 | 99.7 | 2.38× faster |
| isclose | 1,024 elements | 10,621.5 | 4,454.5 | 2.38× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| Output reuse: round | 8 × 3, float64 | 620.0 | 260.0 | 2.38× faster |
| sqrt | 3 elements | 228.1 | 95.5 | 2.39× faster |
| 2D vector absolute value | pre-existing rows | 236.0 | 98.8 | 2.39× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,300.0 | 1,800.0 | 2.39× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 550.0 | 230.0 | 2.39× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,340.0 | 560.0 | 2.39× faster |
| count nonzero | 3 elements | 219.5 | 91.5 | 2.40× faster |
| unravel index | 3 elements | 514.0 | 214.0 | 2.40× faster |
| negative | 3 elements | 231.9 | 96.2 | 2.41× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,900.0 | 1,200.0 | 2.42× faster |
| Output reuse: sum | 512 × 3, float64 | 4,040.0 | 1,670.0 | 2.42× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,150.0 | 1,300.0 | 2.42× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,900.0 | 6,550.0 | 2.43× faster |
| Arguments: index range | 512 × 3, float64 | 17,090.0 | 7,040.0 | 2.43× faster |
| linspace: dtype=bool | 512 samples | 3,715.0 | 1,530.0 | 2.43× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 700.0 | 2.43× faster |
| frombuffer.offset | 1,024 elements | 326.0 | 134.0 | 2.43× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 365.0 | 150.0 | 2.43× faster |
| frombuffer.offset | 3 elements | 325.0 | 133.5 | 2.43× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,900.0 | 1,600.0 | 2.44× faster |
| integer operator.positive | 1,024 elements, int64 | 436.6 | 179.0 | 2.44× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 16,100.0 | 6,600.0 | 2.44× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,900.0 | 2,000.0 | 2.45× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,280.0 | 930.0 | 2.45× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,500.0 | 6,300.0 | 2.46× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| column stack | 1,024 elements | 2,227.0 | 904.5 | 2.46× faster |
| where | 1,024 elements | 1,098.9 | 446.3 | 2.46× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,900.0 | 6,450.0 | 2.47× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 1,500.0 | 2.47× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 1,500.0 | 2.47× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,600.0 | 6,300.0 | 2.48× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 16,100.0 | 6,500.0 | 2.48× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,450.0 | 2,600.0 | 2.48× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,650.0 | 6,300.0 | 2.48× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,700.0 | 6,300.0 | 2.49× faster |
| integer operator.negative | 3 elements, int64 | 240.6 | 96.3 | 2.50× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 400.0 | 2.50× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| in-place bitwise and | 3 elements | 500.0 | 200.0 | 2.50× faster |
| in-place right shift | 3 elements | 500.0 | 200.0 | 2.50× faster |
| Output reuse: fmax | 8 × 3, float64 | 400.0 | 160.0 | 2.50× faster |
| 3D vector unary plus | pre-existing rows | 238.6 | 95.3 | 2.50× faster |
| fliplr | 3 elements | 263.0 | 105.0 | 2.50× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,270.0 | 2,900.0 | 2.51× faster |
| 2D vector unary plus | pre-existing rows | 242.0 | 96.5 | 2.51× faster |
| linspace: dtype=int64 | 512 samples | 4,065.0 | 1,620.0 | 2.51× faster |
| reshape | 1,024 elements | 446.0 | 177.0 | 2.52× faster |
| integer operator.positive | 3 elements, int64 | 244.2 | 96.8 | 2.52× faster |
| Array method: min | 3 elements | 383.5 | 151.9 | 2.52× faster |
| Array method: max | 3 elements | 381.0 | 150.4 | 2.53× faster |
| take | 1,024 elements | 2,437.5 | 962.0 | 2.53× faster |
| mod | 1,024 elements | 7,501.5 | 2,957.8 | 2.54× faster |
| nonzero | 3 elements | 393.5 | 155.0 | 2.54× faster |
| remainder | 1,024 elements | 7,493.3 | 2,934.9 | 2.55× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,400.0 | 2,500.0 | 2.56× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,400.0 | 2,500.0 | 2.56× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,400.0 | 2,500.0 | 2.56× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,560.0 | 1,000.0 | 2.56× faster |
| integer operator.invert | 3 elements, int64 | 247.2 | 96.2 | 2.57× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 350.0 | 2.57× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 350.0 | 2.57× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 350.0 | 2.57× faster |
| sum method: out | 8 × 4 × 3, float64 | 980.0 | 380.0 | 2.58× faster |
| fliplr | 1,024 elements | 269.5 | 104.5 | 2.58× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,450.0 | 2,500.0 | 2.58× faster |
| logical or | 1,024 elements | 1,009.4 | 391.0 | 2.58× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,860.0 | 720.0 | 2.58× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 9,815.0 | 3,780.0 | 2.60× faster |
| Output reuse: copysign | 8 × 3, float64 | 390.0 | 150.0 | 2.60× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,000.0 | 2,300.0 | 2.61× faster |
| linspace: array endpoints, axis=1 | 512 samples | 11,845.0 | 4,530.0 | 2.61× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,400.0 | 1,300.0 | 2.62× faster |
| integer operator.absolute | 3 elements, int64 | 245.4 | 93.6 | 2.62× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| logical xor | 1,024 elements | 925.7 | 352.5 | 2.63× faster |
| Array protocol: iter | 1,024 int64 elements | 19,318.0 | 7,348.2 | 2.63× faster |
| array equiv | 3 elements | 1,047.0 | 396.5 | 2.64× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,623.0 | 7,420.0 | 2.64× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,100.0 | 2,300.0 | 2.65× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,450.0 | 1,300.0 | 2.65× faster |
| int64 | scalar 3 | 198.5 | 74.5 | 2.66× faster |
| variable-count repeat | 8 elements, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| variable-count repeat | 8 elements, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 800.0 | 300.0 | 2.67× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,600.0 | 600.0 | 2.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,200.0 | 4,200.0 | 2.67× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,400.0 | 900.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 800.0 | 300.0 | 2.67× faster |
| in-place power | 1,024 elements | 800.0 | 300.0 | 2.67× faster |
| Output reuse: maximum | 8 × 3, float64 | 400.0 | 150.0 | 2.67× faster |
| Array method: prod | 3 elements | 433.0 | 162.0 | 2.67× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,900.0 | 2,200.0 | 2.68× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,000.0 | 4,100.0 | 2.68× faster |
| divmod | 3 elements | 573.6 | 213.1 | 2.69× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,500.0 | 1,300.0 | 2.69× faster |
| Arguments: tobytes order | 512 × 3, float64 | 970.0 | 360.0 | 2.69× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,200.0 | 2,300.0 | 2.70× faster |
| integer true divide | 1,024 elements, int64 | 1,699.0 | 629.9 | 2.70× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,100.0 | 2,250.0 | 2.71× faster |
| integer divide | 1,024 elements, int64 | 1,709.7 | 630.1 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| reshape | 3 elements | 445.0 | 163.5 | 2.72× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,000.0 | 2,200.0 | 2.73× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,550.0 | 1,300.0 | 2.73× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,100.0 | 1,500.0 | 2.73× faster |
| Output reuse: minimum | 8 × 3, float64 | 410.0 | 150.0 | 2.73× faster |
| Output reuse: greater | 8 × 3, float64 | 410.0 | 150.0 | 2.73× faster |
| allclose | 1,024 elements | 11,964.5 | 4,371.5 | 2.74× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 11,500.0 | 4,200.0 | 2.74× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 507.4 | 185.3 | 2.74× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,900.0 | 2,150.0 | 2.74× faster |
| diag | 32 elements | 976.0 | 355.5 | 2.75× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 800.0 | 2.75× faster |
| in-place bitwise xor | 3 elements | 550.0 | 200.0 | 2.75× faster |
| matmul | 1,024 elements | 899.6 | 326.6 | 2.75× faster |
| array equal | 3 elements | 886.5 | 321.5 | 2.76× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,900.0 | 2,500.0 | 2.76× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,900.0 | 2,500.0 | 2.76× faster |
| 3D vector negation | pre-existing rows | 244.4 | 88.4 | 2.76× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 508.4 | 183.5 | 2.77× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,100.0 | 2,200.0 | 2.77× faster |
| intp | scalar 3 | 208.0 | 75.0 | 2.77× faster |
| where(condition): 2d | 512 × 2 | 4,245.0 | 1,530.0 | 2.77× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,100.0 | 4,000.0 | 2.77× faster |
| 2D vector addition | indexed row, tuple as right operand | 506.6 | 182.5 | 2.78× faster |
| empty like | 1,024 elements | 333.5 | 120.0 | 2.78× faster |
| intp | scalar 1,024 | 208.5 | 75.0 | 2.78× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,700.0 | 2,050.0 | 2.78× faster |
| Output reuse: less | 8 × 3, float64 | 390.0 | 140.0 | 2.79× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 510.2 | 183.0 | 2.79× faster |
| int64 | scalar 1,024 | 208.0 | 74.5 | 2.79× faster |
| Arguments: index range | 8 × 3, float64 | 1,230.0 | 440.0 | 2.80× faster |
| linspace: endpoint=False | 512 samples | 2,840.0 | 1,015.0 | 2.80× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,713.8 | 612.5 | 2.80× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,600.0 | 2,000.0 | 2.80× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,600.0 | 2,000.0 | 2.80× faster |
| Arguments: reshape copy | 512 × 3, float64 | 980.0 | 350.0 | 2.80× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 730.0 | 260.0 | 2.81× faster |
| Output reuse: var | 512 × 3, float64 | 13,060.0 | 4,645.0 | 2.81× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 516.7 | 183.6 | 2.81× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,700.0 | 3,800.0 | 2.82× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,800.0 | 1,700.0 | 2.82× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 850.0 | 2.82× faster |
| 2D vector addition | indexed row, tuple as left operand | 515.4 | 182.5 | 2.82× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,100.0 | 1,450.0 | 2.83× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,410.0 | 4,740.0 | 2.83× faster |
| unravel index | 1,024 elements | 1,953.0 | 690.0 | 2.83× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 523.3 | 184.7 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 850.0 | 300.0 | 2.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 850.0 | 300.0 | 2.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 850.0 | 300.0 | 2.83× faster |
| Array method: sum | 1,024 elements | 590.7 | 208.3 | 2.84× faster |
| array equiv | 1,024 elements | 1,513.5 | 533.0 | 2.84× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,080.0 | 380.0 | 2.84× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,700.0 | 2,000.0 | 2.85× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 258.0 | 90.5 | 2.85× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,850.0 | 2,400.0 | 2.85× faster |
| arccos | 1,024 elements | 4,446.2 | 1,557.4 | 2.85× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 535.6 | 187.6 | 2.86× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,000.0 | 350.0 | 2.86× faster |
| Output reuse: equal | 8 × 3, float64 | 400.0 | 140.0 | 2.86× faster |
| Output reuse: not equal | 8 × 3, float64 | 400.0 | 140.0 | 2.86× faster |
| Output reuse: less equal | 8 × 3, float64 | 400.0 | 140.0 | 2.86× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 530.7 | 185.6 | 2.86× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,300.0 | 4,300.0 | 2.86× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 430.0 | 150.0 | 2.87× faster |
| 2D vector negation | pre-existing rows | 250.1 | 87.0 | 2.87× faster |
| squared distance | 1,024 elements | 1,373.1 | 477.6 | 2.87× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,450.0 | 1,200.0 | 2.88× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,900.0 | 2,400.0 | 2.88× faster |
| array equal | 1,024 elements | 1,332.0 | 463.0 | 2.88× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 513.2 | 178.3 | 2.88× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 4,200.0 | 2.88× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 504.1 | 174.8 | 2.88× faster |
| outer | 1,024 elements | 7,137.0 | 2,471.5 | 2.89× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,650.0 | 2,300.0 | 2.89× faster |
| 3D vector addition | indexed row, tuple as right operand | 531.5 | 183.2 | 2.90× faster |
| Array method: any | 3 elements | 738.0 | 254.0 | 2.91× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 930.0 | 320.0 | 2.91× faster |
| sort | 1,024 elements, non-monotonic, repeated | 11,221.5 | 3,851.5 | 2.91× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,500.0 | 1,200.0 | 2.92× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,800.0 | 3,700.0 | 2.92× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| diag | 3 elements | 759.0 | 259.5 | 2.92× faster |
| Output reuse: greater equal | 8 × 3, float64 | 410.0 | 140.0 | 2.93× faster |
| Output reuse: clip | 8 × 3, float64 | 1,245.0 | 425.0 | 2.93× faster |
| eye | 32 × 32 | 1,018.5 | 347.5 | 2.93× faster |
| Arguments: searchsorted right | 8 elements | 645.0 | 220.0 | 2.93× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 543.8 | 185.4 | 2.93× faster |
| sort | 3 elements, non-monotonic | 584.0 | 199.0 | 2.93× faster |
| 3D vector addition | indexed row, tuple as left operand | 539.0 | 183.5 | 2.94× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,230.0 | 4,500.0 | 2.94× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,170.0 | 4,470.0 | 2.95× faster |
| Arguments: var correction | 512 × 3, float64 | 13,220.0 | 4,485.0 | 2.95× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,500.0 | 2,200.0 | 2.95× faster |
| vstack | 1,024 elements | 1,854.5 | 626.5 | 2.96× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,280.0 | 770.0 | 2.96× faster |
| Arguments: take wrap | 512 × 3, float64 | 4,730.0 | 1,590.0 | 2.97× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,550.0 | 2,200.0 | 2.98× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,670.0 | 560.0 | 2.98× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 530.0 | 177.7 | 2.98× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 535.7 | 179.2 | 2.99× faster |
| clip | 1,024 elements | 1,948.8 | 650.1 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 600.0 | 200.0 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 600.0 | 200.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,800.0 | 1,600.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 500.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,600.0 | 2,200.0 | 3.00× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,100.0 | 3.00× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,370.0 | 790.0 | 3.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 800.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 200.0 | 3.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 600.0 | 200.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 600.0 | 200.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 600.0 | 200.0 | 3.00× faster |
| Array method: astype | 1,024 elements | 635.4 | 211.7 | 3.00× faster |
| matmul | 3 elements | 471.5 | 156.8 | 3.01× faster |
| column stack | 3 elements | 1,263.0 | 419.5 | 3.01× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,290.0 | 760.0 | 3.01× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,510.0 | 500.0 | 3.02× faster |
| eye | 2 × 2 | 739.0 | 244.5 | 3.02× faster |
| diff | 1,024 elements | 1,540.5 | 509.0 | 3.03× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,060.0 | 1,340.0 | 3.03× faster |
| random.rand | 3 elements | 395.5 | 130.5 | 3.03× faster |
| Output reuse: std | 512 × 3, float64 | 13,635.0 | 4,490.0 | 3.04× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,865.0 | 610.0 | 3.06× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 417.9 | 136.6 | 3.06× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,870.0 | 610.0 | 3.07× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,600.0 | 1,500.0 | 3.07× faster |
| 2D vector subtraction | existing row, tuple as right operand | 423.6 | 138.1 | 3.07× faster |
| 2D vector subtraction | existing row, tuple as left operand | 419.4 | 136.7 | 3.07× faster |
| Output reuse: positive | 512 × 3, float64 | 800.0 | 260.0 | 3.08× faster |
| random.rand | 1,024 elements | 3,796.0 | 1,232.5 | 3.08× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 417.4 | 135.4 | 3.08× faster |
| Arguments: reshape copy | 8 × 3, float64 | 710.0 | 230.0 | 3.09× faster |
| 2D vector addition | existing row, tuple as right operand | 422.4 | 136.8 | 3.09× faster |
| operator.matmul | 1,024 elements | 896.0 | 290.0 | 3.09× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,650.0 | 1,500.0 | 3.10× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,100.0 | 1,000.0 | 3.10× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,900.0 | 1,900.0 | 3.11× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,555.0 | 500.0 | 3.11× faster |
| 2D vector addition | existing row, tuple as left operand | 426.4 | 136.8 | 3.12× faster |
| trace | 32 × 32 | 726.5 | 232.0 | 3.13× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,675.0 | 1,490.0 | 3.14× faster |
| isneginf | 1,024 elements | 1,308.0 | 416.5 | 3.14× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,100.0 | 350.0 | 3.14× faster |
| Arguments: index tuple | 8 × 3, float64 | 945.0 | 300.0 | 3.15× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 418.0 | 132.6 | 3.15× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,000.0 | 1,900.0 | 3.16× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,370.0 | 750.0 | 3.16× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,675.0 | 530.0 | 3.16× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,850.0 | 900.0 | 3.17× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,850.0 | 900.0 | 3.17× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,850.0 | 900.0 | 3.17× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,850.0 | 900.0 | 3.17× faster |
| Arguments: index tuple | 512 × 3, float64 | 950.0 | 300.0 | 3.17× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,240.0 | 390.0 | 3.18× faster |
| vstack | 3 elements | 1,344.5 | 422.5 | 3.18× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,805.0 | 4,330.0 | 3.19× faster |
| Arguments: std correction | 512 × 3, float64 | 13,810.0 | 4,320.0 | 3.20× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,780.0 | 4,310.0 | 3.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 800.0 | 250.0 | 3.20× faster |
| 3D vector subtraction | existing row, tuple as right operand | 447.0 | 139.6 | 3.20× faster |
| Array protocol: iter | 3 int64 elements | 386.5 | 120.5 | 3.21× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 440.7 | 137.3 | 3.21× faster |
| 3D vector addition | existing row, tuple as left operand | 445.9 | 138.5 | 3.22× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,900.0 | 900.0 | 3.22× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 409.4 | 126.6 | 3.23× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,380.0 | 1,350.0 | 3.24× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 446.7 | 137.6 | 3.25× faster |
| 3D vector subtraction | existing row, tuple as left operand | 451.1 | 138.7 | 3.25× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 434.7 | 133.6 | 3.25× faster |
| diff | 3 elements | 1,267.5 | 389.0 | 3.26× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 14,700.0 | 4,500.0 | 3.27× faster |
| trace | 1 × 3 | 713.5 | 218.0 | 3.27× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,710.0 | 520.0 | 3.29× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,875.0 | 570.0 | 3.29× faster |
| determinant | 32 × 32 | 6,403.8 | 1,946.1 | 3.29× faster |
| integer true divide | 3 elements, int64 | 533.3 | 161.9 | 3.29× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,600.0 | 1,700.0 | 3.29× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,600.0 | 1,700.0 | 3.29× faster |
| integer divide | 3 elements, int64 | 530.8 | 161.1 | 3.29× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 15,000.0 | 4,550.0 | 3.30× faster |
| random.uniform | 1,024 elements | 4,570.5 | 1,383.0 | 3.30× faster |
| linalg.det | 32 × 32 | 6,386.6 | 1,931.3 | 3.31× faster |
| count nonzero | 1,024 elements | 576.5 | 173.0 | 3.33× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,000.0 | 300.0 | 3.33× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,000.0 | 300.0 | 3.33× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| in-place mod | 3 elements | 500.0 | 150.0 | 3.33× faster |
| in-place bitwise or | 3 elements | 500.0 | 150.0 | 3.33× faster |
| 3D vector addition | existing row, tuple as right operand | 460.4 | 137.8 | 3.34× faster |
| broadcast arrays | 1,024 elements | 822.5 | 246.0 | 3.34× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,740.0 | 520.0 | 3.35× faster |
| broadcast arrays | 3 elements | 826.5 | 246.5 | 3.35× faster |
| cumprod | 1,024 elements | 4,269.5 | 1,272.6 | 3.35× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,000.0 | 3.40× faster |
| in-place mod | 1,024 elements | 1,700.0 | 500.0 | 3.40× faster |
| Arguments: unique equal nan | 512 elements | 7,720.0 | 2,270.0 | 3.40× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,100.0 | 1,200.0 | 3.42× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 444.6 | 130.1 | 3.42× faster |
| stack | 1,024 elements | 1,826.8 | 534.3 | 3.42× faster |
| positive | 1,024 elements | 641.8 | 187.4 | 3.42× faster |
| Output reuse: stack | 8 × 3, float64 | 1,610.0 | 470.0 | 3.43× faster |
| integer operator.matmul | 3 elements, int64 | 468.8 | 136.5 | 3.43× faster |
| meshgrid | two 32-element vectors | 7,033.5 | 2,044.0 | 3.44× faster |
| inner | 1,024 elements | 952.0 | 276.5 | 3.44× faster |
| dot | 1,024 elements | 825.8 | 239.8 | 3.44× faster |
| Output reuse: mean | 512 × 3, float64 | 5,235.0 | 1,520.0 | 3.44× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 444.9 | 129.1 | 3.45× faster |
| ravel multi index | 3 elements | 632.0 | 183.0 | 3.45× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,600.0 | 1,330.0 | 3.46× faster |
| rollaxis | 1 × 3 | 510.5 | 147.5 | 3.46× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 13,500.0 | 3,900.0 | 3.46× faster |
| rollaxis | 16 × 64 | 513.0 | 147.0 | 3.49× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 699.9 | 200.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,100.0 | 2,600.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| in-place bitwise or | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,400.0 | 399.9 | 3.50× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,960.0 | 1,130.0 | 3.50× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 13,700.0 | 3,900.0 | 3.51× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,030.0 | 2,000.0 | 3.51× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,690.0 | 480.0 | 3.52× faster |
| Arguments: full like shape | 8 × 3, float64 | 810.0 | 230.0 | 3.52× faster |
| vecdot | 3 elements | 444.0 | 125.5 | 3.54× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,200.0 | 2,600.0 | 3.54× faster |
| distance | 1,024 elements | 1,822.7 | 514.9 | 3.54× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| Output reuse: prod | 512 × 3, float64 | 3,830.0 | 1,080.0 | 3.55× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,550.0 | 1,000.0 | 3.55× faster |
| moveaxis | 1 × 3 | 1,684.5 | 473.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,850.0 | 800.0 | 3.56× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,230.0 | 1,180.0 | 3.58× faster |
| take | 3 elements | 626.0 | 174.5 | 3.59× faster |
| identity | 32 × 32 | 1,344.0 | 374.0 | 3.59× faster |
| all | 1,024 elements | 1,570.5 | 436.3 | 3.60× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,700.0 | 750.0 | 3.60× faster |
| moveaxis | 16 × 64 | 1,705.0 | 473.0 | 3.60× faster |
| Output reuse: argmin | 8 × 3, float64 | 650.0 | 180.0 | 3.61× faster |
| Output reuse: argmax | 8 × 3, float64 | 650.0 | 180.0 | 3.61× faster |
| Arguments: astype dtype | 512 × 3, float64 | 905.0 | 250.0 | 3.62× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 800.0 | 3.62× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 770.0 | 210.0 | 3.67× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,120.0 | 305.0 | 3.67× faster |
| Output reuse: take | 512 × 3, float64 | 3,470.0 | 940.0 | 3.69× faster |
| where | 3 elements | 487.6 | 131.4 | 3.71× faster |
| cross | 1,024 × 3 | 16,683.0 | 4,492.6 | 3.71× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,300.0 | 350.0 | 3.71× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,600.0 | 700.0 | 3.71× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,600.0 | 700.0 | 3.71× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,600.0 | 699.9 | 3.71× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 2,600.0 | 3.73× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,120.0 | 300.0 | 3.73× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,550.0 | 415.0 | 3.73× faster |
| integer operator.true divide | 3 elements, int64 | 534.1 | 142.9 | 3.74× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,500.0 | 2,800.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 750.0 | 200.0 | 3.75× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 750.0 | 200.0 | 3.75× faster |
| in-place bitwise and | 1,024 elements | 750.0 | 200.0 | 3.75× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,650.0 | 440.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 399.9 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 399.9 | 3.75× faster |
| full | 3 elements | 476.5 | 127.0 | 3.75× faster |
| squared length | 1,024 elements | 864.5 | 229.9 | 3.76× faster |
| flatnonzero | 3 elements | 785.0 | 208.5 | 3.76× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 830.0 | 220.0 | 3.77× faster |
| Arguments: ones like shape | 8 × 3, float64 | 830.0 | 220.0 | 3.77× faster |
| full like | 3 elements | 621.0 | 164.5 | 3.78× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,600.0 | 2,800.0 | 3.79× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,630.0 | 430.0 | 3.79× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,290.0 | 340.0 | 3.79× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,540.0 | 1,460.0 | 3.79× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 9,900.0 | 2,600.0 | 3.81× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,870.0 | 490.0 | 3.82× faster |
| identity | 2 × 2 | 1,035.0 | 271.0 | 3.82× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,910.0 | 760.0 | 3.83× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,680.0 | 1,220.0 | 3.84× faster |
| argmax | 1,024 elements | 1,196.5 | 311.0 | 3.85× faster |
| degrees | 1,024 elements | 1,213.3 | 314.6 | 3.86× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,350.0 | 350.0 | 3.86× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,495.0 | 1,680.0 | 3.87× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 580.0 | 150.0 | 3.87× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,800.0 | 465.0 | 3.87× faster |
| rad2deg | 1,024 elements | 1,219.1 | 314.8 | 3.87× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| operator.matmul | 3 elements | 469.5 | 121.0 | 3.88× faster |
| broadcast shapes | 3 elements | 798.5 | 205.0 | 3.90× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,205.0 | 565.0 | 3.90× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,150.0 | 800.0 | 3.94× faster |
| Array protocol: repr | 1,024 int64 elements | 15,793.0 | 3,986.8 | 3.96× faster |
| stack | 3 elements | 1,348.1 | 339.0 | 3.98× faster |
| broadcast shapes | 1,024 elements | 813.5 | 204.5 | 3.98× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,110.0 | 530.0 | 3.98× faster |
| interp.unordered | 3 elements | 645.0 | 162.0 | 3.98× faster |
| repeat | 3 elements | 574.0 | 144.0 | 3.99× faster |
| in-place bitwise xor | 1,024 elements | 799.9 | 200.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 550.0 | 4.00× faster |
| unique: return index | 512 elements | 13,180.0 | 3,295.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,400.0 | 350.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,600.0 | 400.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 800.0 | 200.0 | 4.00× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 800.0 | 200.0 | 4.00× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,360.0 | 340.0 | 4.00× faster |
| ptp | 1,024 elements | 1,577.0 | 393.5 | 4.01× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,605.0 | 400.0 | 4.01× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,125.0 | 280.0 | 4.02× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,400.0 | 1,330.0 | 4.06× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,850.0 | 700.0 | 4.07× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,850.0 | 700.0 | 4.07× faster |
| isposinf | 1,024 elements | 1,699.5 | 416.0 | 4.09× faster |
| searchsorted | 3 elements | 601.5 | 147.0 | 4.09× faster |
| Array method: sum | 3 elements | 374.0 | 91.2 | 4.10× faster |
| around | 1,024 elements | 874.5 | 213.0 | 4.11× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,420.0 | 1,320.0 | 4.11× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,650.0 | 400.0 | 4.12× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| broadcast to | 3 elements | 1,484.0 | 358.0 | 4.15× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,120.0 | 510.0 | 4.16× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,800.0 | 430.0 | 4.19× faster |
| Array method: mean | 1,024 elements | 1,565.5 | 373.0 | 4.20× faster |
| Array method: all | 3 elements | 642.0 | 152.9 | 4.20× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,100.0 | 500.0 | 4.20× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 500.0 | 4.20× faster |
| broadcast to | 1,024 elements | 1,501.0 | 357.0 | 4.20× faster |
| interp.unordered | 1,024 elements | 44,984.5 | 10,662.5 | 4.22× faster |
| cumsum | 1,024 elements | 4,266.5 | 1,009.0 | 4.23× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,550.0 | 600.0 | 4.25× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,700.0 | 400.0 | 4.25× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 350.0 | 4.29× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 700.0 | 4.29× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,800.0 | 420.0 | 4.29× faster |
| ix  | 1,024 elements | 1,465.8 | 341.7 | 4.29× faster |
| hstack | 1,024 elements | 1,416.7 | 329.2 | 4.30× faster |
| interp | 3 elements | 652.5 | 151.0 | 4.32× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,250.0 | 750.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,300.0 | 300.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,300.0 | 300.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,300.0 | 300.0 | 4.33× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,600.0 | 600.0 | 4.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,750.0 | 400.0 | 4.38× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,340.0 | 760.0 | 4.39× faster |
| Array protocol: contains | 1,024 int64 elements | 1,140.7 | 259.4 | 4.40× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,300.0 | 750.0 | 4.40× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,200.0 | 500.0 | 4.40× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,210.0 | 500.0 | 4.42× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 700.0 | 4.43× faster |
| ix  | 3 elements | 1,462.1 | 330.0 | 4.43× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,550.0 | 800.0 | 4.44× faster |
| expand dims | 1,024 elements | 1,032.5 | 232.5 | 4.44× faster |
| expand dims | 3 elements | 1,033.0 | 232.0 | 4.45× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,340.0 | 750.0 | 4.45× faster |
| 2D vector cross product | pre-existing rows | 314.2 | 70.4 | 4.46× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,525.0 | 340.0 | 4.49× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 31,085.0 | 6,920.0 | 4.49× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 400.0 | 4.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,350.0 | 300.0 | 4.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,350.0 | 300.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,350.0 | 300.0 | 4.50× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,240.0 | 720.0 | 4.50× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,800.0 | 400.0 | 4.50× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,700.0 | 600.0 | 4.50× faster |
| round | 1,024 elements | 841.9 | 186.0 | 4.53× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 31,470.0 | 6,890.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 350.0 | 4.57× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,510.0 | 330.0 | 4.58× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,300.0 | 500.0 | 4.60× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,210.0 | 480.0 | 4.60× faster |
| nansum | 1,024 elements, finite/NaN | 4,441.5 | 961.0 | 4.62× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,560.0 | 550.0 | 4.65× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| std | 1,024 elements | 5,862.0 | 1,255.0 | 4.67× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 27,900.0 | 5,970.0 | 4.67× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,450.0 | 310.0 | 4.68× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,450.0 | 310.0 | 4.68× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,580.0 | 550.0 | 4.69× faster |
| argmin | 3 elements | 666.0 | 141.0 | 4.72× faster |
| ravel multi index | 1,024 elements | 3,688.0 | 778.5 | 4.74× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,900.0 | 400.0 | 4.75× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,900.0 | 400.0 | 4.75× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,900.0 | 610.0 | 4.75× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,000.0 | 4,200.0 | 4.76× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,910.0 | 2,070.0 | 4.79× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 20,200.0 | 4,200.0 | 4.81× faster |
| fabs | 1,024 elements | 1,543.5 | 320.0 | 4.82× faster |
| zeros like: dtype=int | 512 elements | 870.0 | 180.0 | 4.83× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,600.0 | 5,910.0 | 4.84× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,905.0 | 2,045.0 | 4.84× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 350.0 | 4.86× faster |
| argmax | 3 elements | 676.0 | 139.0 | 4.86× faster |
| inner | 3 elements | 521.5 | 107.0 | 4.87× faster |
| Array method: any | 1,024 elements | 1,228.5 | 252.0 | 4.88× faster |
| around | 3 elements | 665.5 | 136.5 | 4.88× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 13,900.0 | 2,800.0 | 4.96× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,900.0 | 2,800.0 | 4.96× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 13,900.0 | 2,800.0 | 4.96× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,900.0 | 2,800.0 | 4.96× faster |
| meshgrid | two 3-element vectors | 6,390.5 | 1,281.5 | 4.99× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,650.0 | 330.0 | 5.00× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,500.0 | 500.0 | 5.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,500.0 | 1,100.0 | 5.00× faster |
| in-place left shift | 3 elements | 500.0 | 100.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 299.9 | 5.00× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,195.0 | 5,035.0 | 5.00× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,265.0 | 5,020.0 | 5.03× faster |
| sum | 1,024 elements | 1,109.0 | 218.5 | 5.08× faster |
| Output reuse: amax | 8 × 3, float64 | 1,270.0 | 250.0 | 5.08× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,390.0 | 470.0 | 5.09× faster |
| argsort | 3 elements, non-monotonic | 778.5 | 153.0 | 5.09× faster |
| Output reuse: amin | 8 × 3, float64 | 1,280.0 | 250.0 | 5.12× faster |
| amin | 1,024 elements | 990.7 | 193.2 | 5.13× faster |
| zeros like | 1,024 elements | 871.3 | 169.3 | 5.15× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,900.0 | 2,700.0 | 5.15× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 14,450.0 | 2,800.0 | 5.16× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| Output reuse: logical and | 8 × 3, float64 | 930.0 | 180.0 | 5.17× faster |
| Array method: mean | 3 elements | 1,316.0 | 254.5 | 5.17× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,500.0 | 1,060.0 | 5.19× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,865.0 | 4,980.0 | 5.19× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,200.0 | 1,000.0 | 5.20× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,600.0 | 500.0 | 5.20× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,600.0 | 500.0 | 5.20× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 25,920.0 | 4,980.0 | 5.20× faster |
| amax | 1,024 elements | 1,007.1 | 192.9 | 5.22× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 14,100.0 | 2,700.0 | 5.22× faster |
| zeros like: dtype=float | 512 elements | 890.0 | 170.0 | 5.24× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,500.0 | 1,050.0 | 5.24× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,935.0 | 560.0 | 5.24× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,595.0 | 5,055.0 | 5.26× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 14,500.0 | 2,750.0 | 5.27× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,500.0 | 2,750.0 | 5.27× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 14,800.0 | 2,800.0 | 5.29× faster |
| zeros like: dtype=bool | 8 elements | 740.0 | 140.0 | 5.29× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 26,710.0 | 5,045.0 | 5.29× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,400.0 | 2,700.0 | 5.33× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,400.0 | 2,700.0 | 5.33× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 599.9 | 5.33× faster |
| array | 1,024 elements | 21,002.5 | 3,930.8 | 5.34× faster |
| nonzero | 1,024 elements | 2,966.5 | 555.0 | 5.35× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,880.0 | 5,020.0 | 5.35× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,085.0 | 5,000.0 | 5.42× faster |
| dot | 3 elements | 391.2 | 71.9 | 5.44× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,250.0 | 410.0 | 5.49× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,200.0 | 400.0 | 5.50× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,200.0 | 400.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,650.0 | 300.0 | 5.50× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,500.0 | 999.9 | 5.50× faster |
| round | 3 elements | 597.0 | 108.5 | 5.50× faster |
| flatnonzero | 1,024 elements | 3,359.0 | 609.5 | 5.51× faster |
| 3D vector dot product | pre-existing rows | 395.2 | 71.5 | 5.53× faster |
| Output reuse: radians | 512 × 3, float64 | 1,660.0 | 300.0 | 5.53× faster |
| radians | 1,024 elements | 1,206.4 | 216.6 | 5.57× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,230.0 | 400.0 | 5.58× faster |
| argwhere | 1,024 elements | 3,973.6 | 711.5 | 5.58× faster |
| 2D vector dot product | pre-existing rows | 396.8 | 70.5 | 5.63× faster |
| deg2rad | 1,024 elements | 1,217.8 | 215.9 | 5.64× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 900.0 | 5.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,400.0 | 600.0 | 5.67× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,700.0 | 300.0 | 5.67× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,240.0 | 570.0 | 5.68× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,520.0 | 440.0 | 5.73× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,525.0 | 440.0 | 5.74× faster |
| Output reuse: logical xor | 8 × 3, float64 | 920.0 | 160.0 | 5.75× faster |
| zeros like: dtype=int | 8 elements | 750.0 | 130.0 | 5.77× faster |
| zeros like: dtype=float | 8 elements | 750.0 | 130.0 | 5.77× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,200.0 | 900.0 | 5.78× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,200.0 | 900.0 | 5.78× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,200.0 | 900.0 | 5.78× faster |
| zeros like: dtype=bool | 512 elements | 810.0 | 140.0 | 5.79× faster |
| argmin | 1,024 elements | 1,192.0 | 206.0 | 5.79× faster |
| Output reuse: logical or | 8 × 3, float64 | 930.0 | 160.0 | 5.81× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,500.0 | 600.0 | 5.83× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,500.0 | 600.0 | 5.83× faster |
| ones like | 3 elements | 750.5 | 128.5 | 5.84× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,300.0 | 900.0 | 5.89× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,090.0 | 185.0 | 5.89× faster |
| ones | 3 elements | 532.1 | 90.3 | 5.89× faster |
| Output reuse: sum | 8 × 3, float64 | 1,190.0 | 200.0 | 5.95× faster |
| searchsorted | 1,024 elements | 9,515.5 | 1,586.5 | 6.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 250.0 | 6.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 250.0 | 6.00× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,000.0 | 1,000.0 | 6.00× faster |
| Output reuse: prod | 8 × 3, float64 | 1,140.0 | 190.0 | 6.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,050.0 | 500.0 | 6.10× faster |
| unique: return index, return counts, return inverse | 512 elements | 20,915.0 | 3,420.0 | 6.12× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,050.0 | 170.0 | 6.18× faster |
| Arguments: unique options | 512 elements | 20,405.0 | 3,300.0 | 6.18× faster |
| Arguments: interp period | 8 elements | 5,815.0 | 940.0 | 6.19× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 499.9 | 6.20× faster |
| diagflat | 32 elements | 2,560.0 | 407.0 | 6.29× faster |
| ptp | 3 elements | 1,337.5 | 212.5 | 6.29× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,150.0 | 500.0 | 6.30× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,150.0 | 500.0 | 6.30× faster |
| unique: return index | 8 elements | 2,725.0 | 430.0 | 6.34× faster |
| random.randint | 1,024 elements | 8,159.0 | 1,287.0 | 6.34× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,460.0 | 230.0 | 6.35× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,790.0 | 280.0 | 6.39× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,700.0 | 420.0 | 6.43× faster |
| mean | 1,024 elements | 1,824.5 | 281.0 | 6.49× faster |
| outer | 3 elements | 1,176.0 | 180.5 | 6.52× faster |
| random.uniform | 3 elements | 1,106.5 | 169.5 | 6.53× faster |
| Output reuse: isneginf | 8 × 3, float64 | 850.0 | 130.0 | 6.54× faster |
| cumsum | 3 elements | 884.5 | 135.0 | 6.55× faster |
| isneginf | 3 elements | 838.5 | 126.5 | 6.63× faster |
| prod | 3 elements | 885.5 | 133.5 | 6.63× faster |
| linspace: dtype=int64 | 8 samples | 3,195.0 | 480.0 | 6.66× faster |
| hstack | 3 elements | 957.5 | 142.4 | 6.72× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| tile | 1,024 elements | 2,213.5 | 325.5 | 6.80× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 13,727.0 | 2,005.0 | 6.85× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 450.0 | 6.89× faster |
| clip | 3 elements | 1,169.2 | 169.0 | 6.92× faster |
| interp.periodic | 3 elements | 5,572.0 | 803.0 | 6.94× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,400.0 | 200.0 | 7.00× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,120.0 | 160.0 | 7.00× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,500.0 | 499.9 | 7.00× faster |
| zeros like | 3 elements | 684.9 | 97.7 | 7.01× faster |
| 3D vector squared length | pre-existing rows | 440.4 | 62.4 | 7.06× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,560.0 | 360.0 | 7.11× faster |
| squared length | 3 elements | 440.3 | 61.9 | 7.11× faster |
| Output reuse: any | 8 × 3, float64 | 1,210.0 | 170.0 | 7.12× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,575.0 | 360.0 | 7.15× faster |
| Output reuse: all | 8 × 3, float64 | 1,220.0 | 170.0 | 7.18× faster |
| diagflat | 3 elements | 2,259.5 | 313.5 | 7.21× faster |
| any | 3 elements | 1,173.5 | 162.5 | 7.22× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,230.0 | 170.0 | 7.24× faster |
| 2D vector squared length | pre-existing rows | 440.4 | 60.5 | 7.28× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,100.0 | 700.0 | 7.29× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,200.0 | 300.0 | 7.33× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,030.0 | 140.0 | 7.36× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,685.0 | 1,710.0 | 7.42× faster |
| linspace: dtype=float64 | 8 samples | 2,785.0 | 375.0 | 7.43× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,200.0 | 700.0 | 7.43× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,390.0 | 1,660.0 | 7.46× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,420.0 | 1,650.0 | 7.53× faster |
| indices | 2 × 2 | 1,521.0 | 199.0 | 7.64× faster |
| cumprod | 3 elements | 818.8 | 107.0 | 7.65× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,250.0 | 160.0 | 7.81× faster |
| amax | 3 elements | 849.0 | 107.2 | 7.92× faster |
| amin | 3 elements | 851.2 | 106.5 | 7.99× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,600.0 | 450.0 | 8.00× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,110.0 | 260.0 | 8.12× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,060.0 | 130.0 | 8.15× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,225.0 | 150.0 | 8.17× faster |
| linspace: dtype=bool | 8 samples | 2,960.0 | 360.0 | 8.22× faster |
| Arguments: index memoryview | 8 × 3, float64 | 990.0 | 120.0 | 8.25× faster |
| isposinf | 3 elements | 1,065.0 | 126.5 | 8.42× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,730.0 | 200.0 | 8.65× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,730.0 | 200.0 | 8.65× faster |
| linspace: endpoint=False | 8 samples | 2,380.0 | 275.0 | 8.65× faster |
| linspace: retstep=True | 8 samples | 2,580.0 | 295.0 | 8.75× faster |
| sum | 3 elements | 889.2 | 101.1 | 8.80× faster |
| 3D vector squared distance | pre-existing rows | 676.5 | 75.7 | 8.94× faster |
| linspace | 1,024 elements | 3,177.4 | 355.1 | 8.95× faster |
| roll | 1,024 elements | 3,908.0 | 436.5 | 8.95× faster |
| squared distance | 3 elements | 685.7 | 75.1 | 9.13× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,400.0 | 700.0 | 9.14× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,400.0 | 700.0 | 9.14× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,400.0 | 700.0 | 9.14× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,400.0 | 699.9 | 9.14× faster |
| Output reuse: any | 512 × 3, float64 | 4,315.0 | 470.0 | 9.18× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,700.0 | 400.0 | 9.25× faster |
| nansum | 3 elements, finite/NaN | 2,215.5 | 235.5 | 9.41× faster |
| 2D vector squared distance | pre-existing rows | 676.2 | 71.6 | 9.44× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,900.0 | 200.0 | 9.50× faster |
| 2D vector distance | pre-existing rows | 1,088.6 | 113.1 | 9.63× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,220.0 | 230.0 | 9.65× faster |
| 3D vector distance | pre-existing rows | 1,096.3 | 113.1 | 9.69× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,230.0 | 230.0 | 9.70× faster |
| determinant | 3 × 3 | 1,387.3 | 142.4 | 9.74× faster |
| mean | 3 elements | 1,564.0 | 160.5 | 9.74× faster |
| distance | 3 elements | 1,108.2 | 113.6 | 9.76× faster |
| Output reuse: all | 512 × 3, float64 | 4,610.0 | 470.0 | 9.81× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 700.0 | 9.86× faster |
| linalg.det | 3 × 3 | 1,407.9 | 142.3 | 9.89× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,910.0 | 790.0 | 10.01× faster |
| linalg.norm | 3 elements | 787.2 | 78.6 | 10.02× faster |
| 3D vector length (norm) | pre-existing rows | 787.8 | 78.4 | 10.05× faster |
| any | 1,024 elements | 1,639.5 | 163.0 | 10.06× faster |
| all | 3 elements | 1,063.1 | 105.1 | 10.12× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,730.0 | 170.0 | 10.18× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,150.0 | 700.0 | 10.21× faster |
| 2D vector length (norm) | pre-existing rows | 790.3 | 77.2 | 10.24× faster |
| random.randint | 3 elements | 2,380.0 | 230.5 | 10.33× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,860.0 | 180.0 | 10.33× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 13,420.0 | 1,295.0 | 10.36× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 250.0 | 10.40× faster |
| Output reuse: mean | 8 × 3, float64 | 2,220.0 | 200.0 | 11.10× faster |
| tile | 3 elements | 1,664.5 | 146.5 | 11.36× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,900.0 | 600.0 | 11.50× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,900.0 | 600.0 | 11.50× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,550.0 | 130.0 | 11.92× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,100.0 | 500.0 | 12.20× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,100.0 | 500.0 | 12.20× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,100.0 | 500.0 | 12.20× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,100.0 | 500.0 | 12.20× faster |
| Output reuse: var | 8 × 3, float64 | 5,190.0 | 425.0 | 12.21× faster |
| unique: return counts | 8 elements | 4,805.0 | 390.0 | 12.32× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 200.0 | 12.50× faster |
| nanmax | 3 elements, finite/NaN | 1,595.5 | 125.5 | 12.71× faster |
| argwhere | 3 elements | 1,352.4 | 105.3 | 12.84× faster |
| normalize | 3 elements | 1,215.1 | 93.5 | 13.00× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,500.0 | 500.0 | 13.00× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,500.0 | 500.0 | 13.00× faster |
| roll | 3 elements | 3,527.5 | 270.5 | 13.04× faster |
| Output reuse: std | 8 × 3, float64 | 5,490.0 | 420.0 | 13.07× faster |
| nanmin | 3 elements, finite/NaN | 1,610.0 | 123.0 | 13.09× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,945.0 | 2,120.0 | 13.18× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,965.0 | 2,120.0 | 13.19× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,600.0 | 500.0 | 13.20× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,645.0 | 200.0 | 13.22× faster |
| 3D vector normalization | pre-existing rows | 1,247.1 | 93.3 | 13.37× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,400.0 | 400.0 | 13.50× faster |
| mean function: out | 512 × 4 × 3, float64 | 28,265.0 | 2,080.0 | 13.59× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 28,310.0 | 2,080.0 | 13.61× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,305.0 | 610.0 | 13.61× faster |
| linspace | 3 elements | 2,452.5 | 179.0 | 13.70× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,270.0 | 530.0 | 13.72× faster |
| 2D vector normalization | pre-existing rows | 1,248.6 | 91.0 | 13.72× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,940.0 | 140.0 | 13.86× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,300.0 | 450.0 | 14.00× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,600.0 | 400.0 | 14.00× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,600.0 | 400.0 | 14.00× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,600.0 | 400.0 | 14.00× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,500.0 | 450.0 | 14.44× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,850.0 | 400.0 | 14.62× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,500.0 | 170.0 | 14.71× faster |
| Array protocol: contains | 3 int64 elements | 889.3 | 59.6 | 14.92× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,000.0 | 400.0 | 15.00× faster |
| random.seed | seed value | 1,425.5 | 94.0 | 15.16× faster |
| Arguments: unique options | 8 elements | 8,305.0 | 540.0 | 15.38× faster |
| Arguments: unique equal nan | 8 elements | 4,680.0 | 300.0 | 15.60× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,400.0 | 400.0 | 16.00× faster |
| sum method: out | 512 × 4 × 3, float64 | 26,180.0 | 1,620.0 | 16.16× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 26,380.0 | 1,610.0 | 16.39× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,425.0 | 320.0 | 16.95× faster |
| Arguments: var correction | 8 × 3, float64 | 5,265.0 | 310.0 | 16.98× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,805.0 | 1,565.0 | 17.13× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,990.0 | 1,560.0 | 17.30× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,270.0 | 290.0 | 18.17× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,640.0 | 310.0 | 18.19× faster |
| Arguments: std correction | 8 × 3, float64 | 5,535.0 | 290.0 | 19.09× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,550.0 | 290.0 | 19.14× faster |
| Output reuse: ptp | 512 × 3, float64 | 18,030.0 | 830.0 | 21.72× faster |
| std | 3 elements | 4,933.5 | 207.5 | 23.78× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 17,110.0 | 680.0 | 25.16× faster |
| isclose | 3 elements | 7,967.0 | 269.0 | 29.62× faster |
| unique: axis=0, return index | 8 × 2 | 13,985.0 | 410.0 | 34.11× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 19,340.0 | 550.0 | 35.16× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 186,250.0 | 5,285.0 | 35.24× faster |
| unique: axis=0, return counts | 512 × 2 | 135,990.0 | 3,790.0 | 35.88× faster |
| unique: axis=0, return counts | 8 × 2 | 15,890.0 | 415.0 | 38.29× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 152,540.0 | 3,760.0 | 40.57× faster |
| unique: axis=0, return index | 512 × 2 | 145,030.0 | 3,455.0 | 41.98× faster |
| unique | 3 elements | 8,800.0 | 193.0 | 45.60× faster |
| allclose | 3 elements | 8,912.0 | 181.5 | 49.10× faster |
| 3D vector cross product | pre-existing rows | 9,691.5 | 97.8 | 99.10× faster |
| cross | 3 elements | 9,796.5 | 98.2 | 99.76× faster |
| Array protocol: repr | 3 int64 elements | 11,196.5 | 87.9 | 127.38× faster |
| coplanar | 4 points | 12,252.5 | 66.0 | 185.64× faster |
| coplanar | 1,024 points | 755,373.0 | 990.5 | 762.62× faster |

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

# nvarray full benchmark (arm64, windows)

**2026-12-15 13:10 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1985/1997**
Median nvarray vs NumPy: **2.38× faster** · Average nvarray vs NumPy: **4.14× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| asarray **NumPy wins** | 1,024 elements | 77.0 | 82.0 | 1.06× slower |
| asarray **NumPy wins** | 3 elements | 77.5 | 82.0 | 1.06× slower |
| 2D logical xor with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 2,000.0 | 2,100.0 | 1.05× slower |
| Arguments: array copy **NumPy wins** | 8 × 3, float64 | 105.0 | 110.0 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 77.0 | 80.5 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 76.5 | 79.5 | 1.04× slower |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 600.0 | 600.0 | same speed |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 600.0 | 600.0 | same speed |
| Array protocol: len | 1,024 int64 elements | 51.3 | 51.3 | same speed |
| Arguments: array copy | 512 × 3, float64 | 100.0 | 100.0 | same speed |
| Arguments: asarray copy | 512 × 3, float64 | 100.0 | 100.0 | same speed |
| Output reuse: invert | 512 × 3, int64 | 470.0 | 470.0 | same speed |
| Array protocol: len | 3 int64 elements | 51.3 | 51.1 | 1.00× faster |
| Array method: tolist | 3 elements | 100.3 | 98.6 | 1.02× faster |
| Array method: tobytes | 1,024 elements | 197.4 | 193.2 | 1.02× faster |
| Array method: tobytes | 3 elements | 81.9 | 78.3 | 1.05× faster |
| Array protocol: reversed | 3 int64 elements | 207.8 | 191.9 | 1.08× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 1,100.0 | 1.09× faster |
| Arguments: astype copy | 512 × 3, float64 | 110.0 | 100.0 | 1.10× faster |
| Output reuse: isnan | 512 × 3, float64 | 440.0 | 400.0 | 1.10× faster |
| Output reuse: isinf | 512 × 3, float64 | 440.0 | 400.0 | 1.10× faster |
| Arguments: asarray copy | 8 × 3, float64 | 100.0 | 90.0 | 1.11× faster |
| exp | 1,024 elements | 2,303.0 | 2,068.0 | 1.11× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 112.0 | 100.5 | 1.11× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 50,591.5 | 45,280.5 | 1.12× faster |
| Output reuse: right shift | 512 × 3, int64 | 660.0 | 590.0 | 1.12× faster |
| log1p | 1,024 elements | 4,872.5 | 4,345.5 | 1.12× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,070.0 | 6,240.0 | 1.13× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 56,740.5 | 50,075.0 | 1.13× faster |
| Output reuse: left shift | 512 × 3, int64 | 670.0 | 590.0 | 1.14× faster |
| left shift | 1,024 elements | 508.9 | 440.0 | 1.16× faster |
| Array method: tolist | 1,024 elements | 11,534.0 | 9,900.0 | 1.17× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 700.0 | 600.0 | 1.17× faster |
| Array method: transpose | 1,024 elements | 177.0 | 150.5 | 1.18× faster |
| integer remainder | 1,024 elements, int64 | 1,402.0 | 1,170.0 | 1.20× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,400.0 | 2,000.0 | 1.20× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 1,000.0 | 1.20× faster |
| integer mod | 1,024 elements, int64 | 1,407.5 | 1,170.6 | 1.20× faster |
| Array method: transpose | 3 elements | 177.5 | 147.5 | 1.20× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,510.0 | 3,745.0 | 1.20× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,050.0 | 1,700.0 | 1.21× faster |
| ceil | 1,024 elements | 424.7 | 350.9 | 1.21× faster |
| hypot | 1,024 elements | 3,054.5 | 2,517.5 | 1.21× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,340.0 | 2,745.0 | 1.22× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,155.0 | 2,590.0 | 1.22× faster |
| Arguments: astype copy | 8 × 3, float64 | 110.0 | 90.0 | 1.22× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,421.2 | 1,154.7 | 1.23× faster |
| operator.left shift | 1,024 elements | 530.0 | 429.6 | 1.23× faster |
| Array method: tolist.rows | 3 × 3 float64 | 171.5 | 139.0 | 1.23× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,442.8 | 1,167.4 | 1.24× faster |
| Array method: ravel | 3 elements | 97.7 | 79.0 | 1.24× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,600.0 | 2,100.0 | 1.24× faster |
| Array method: ravel | 1,024 elements | 97.7 | 78.5 | 1.24× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 4,200.0 | 3,350.0 | 1.25× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,500.0 | 7,550.0 | 1.26× faster |
| Array method: reshape | 1,024 elements | 137.5 | 108.9 | 1.26× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,150.0 | 1,700.0 | 1.26× faster |
| Array method: prod | 1,024 elements | 1,697.0 | 1,341.5 | 1.27× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 4,200.0 | 3,300.0 | 1.27× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,200.0 | 7,200.0 | 1.28× faster |
| Output reuse: floor | 512 × 3, float64 | 460.0 | 360.0 | 1.28× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 2,100.0 | 1.29× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,450.0 | 1,900.0 | 1.29× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 47,205.5 | 36,574.5 | 1.29× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,860.0 | 4,525.0 | 1.30× faster |
| integer negative | 1,024 elements, int64 | 423.1 | 326.7 | 1.30× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 51,559.0 | 39,646.5 | 1.30× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,880.0 | 4,520.0 | 1.30× faster |
| power | 3 elements | 269.6 | 206.8 | 1.30× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,550.0 | 1,950.0 | 1.31× faster |
| pow | 3 elements | 269.7 | 206.0 | 1.31× faster |
| fromiter | 1,024 elements | 13,616.5 | 10,389.5 | 1.31× faster |
| Output reuse: trunc | 512 × 3, float64 | 460.0 | 350.0 | 1.31× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,500.0 | 1,900.0 | 1.32× faster |
| Arguments: fromiter count | 512 Python integers | 7,050.0 | 5,345.0 | 1.32× faster |
| Output reuse: power | 512 × 3, float64 | 10,130.0 | 7,680.0 | 1.32× faster |
| invert | 1,024 elements | 433.8 | 328.7 | 1.32× faster |
| bitwise not | 1,024 elements | 432.0 | 327.2 | 1.32× faster |
| bitwise invert | 1,024 elements | 432.5 | 327.3 | 1.32× faster |
| integer divmod | 1,024 elements, int64 | 1,902.4 | 1,439.6 | 1.32× faster |
| integer abs | 1,024 elements, int64 | 429.3 | 324.6 | 1.32× faster |
| subtract | 3 elements | 248.9 | 188.1 | 1.32× faster |
| multiply | 3 elements | 249.7 | 188.5 | 1.32× faster |
| integer absolute | 1,024 elements, int64 | 428.9 | 323.2 | 1.33× faster |
| bincount | 1,024 elements | 1,547.0 | 1,164.5 | 1.33× faster |
| operator.divmod | 1,024 elements | 1,934.5 | 1,455.7 | 1.33× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,346.2 | 1,011.4 | 1.33× faster |
| float64 | scalar 1,024 | 104.5 | 78.5 | 1.33× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 400.0 | 300.0 | 1.33× faster |
| Output reuse: sign | 512 × 3, float64 | 1,000.0 | 750.0 | 1.33× faster |
| Output reuse: sqrt | 512 × 3, float64 | 790.0 | 590.0 | 1.34× faster |
| float64 | scalar 3 | 104.5 | 78.0 | 1.34× faster |
| integer add | 1,024 elements, int64 | 477.9 | 356.6 | 1.34× faster |
| remainder | 3 elements | 270.1 | 201.4 | 1.34× faster |
| right shift | 1,024 elements | 534.8 | 398.6 | 1.34× faster |
| mod | 3 elements | 270.1 | 201.3 | 1.34× faster |
| Output reuse: exp | 512 × 3, float64 | 3,250.0 | 2,420.0 | 1.34× faster |
| log2 | 1,024 elements | 3,129.5 | 2,329.0 | 1.34× faster |
| Output reuse: logical not | 512 × 3, float64 | 840.0 | 625.0 | 1.34× faster |
| frombuffer.writable | 1,024 elements | 159.5 | 118.5 | 1.35× faster |
| add | 3 elements | 251.5 | 186.5 | 1.35× faster |
| true divide | 1,024 elements | 494.9 | 366.6 | 1.35× faster |
| Output reuse: degrees | 8 × 3, float64 | 270.0 | 200.0 | 1.35× faster |
| zeros | 1,024 elements | 231.0 | 170.1 | 1.36× faster |
| divide | 1,024 elements | 498.1 | 365.7 | 1.36× faster |
| log | 1,024 elements | 3,150.5 | 2,313.0 | 1.36× faster |
| frombuffer.writable | 3 elements | 161.0 | 118.0 | 1.36× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,600.0 | 1.38× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,250.0 | 8,900.0 | 1.38× faster |
| iterable | 3 elements | 107.5 | 78.0 | 1.38× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,150.0 | 8,800.0 | 1.38× faster |
| integer operator.negative | 1,024 elements, int64 | 440.9 | 319.3 | 1.38× faster |
| Output reuse: exp | 8 × 3, float64 | 290.0 | 210.0 | 1.38× faster |
| isinf | 1,024 elements | 430.0 | 311.0 | 1.38× faster |
| nvarray | 3 elements | 119.9 | 86.6 | 1.38× faster |
| iterable | 1,024 elements | 108.0 | 78.0 | 1.38× faster |
| integer operator.invert | 1,024 elements, int64 | 447.3 | 321.3 | 1.39× faster |
| zeros | 3 elements | 119.6 | 85.9 | 1.39× faster |
| Output reuse: log | 512 × 3, float64 | 4,530.0 | 3,250.0 | 1.39× faster |
| integer floor divide | 1,024 elements, int64 | 1,403.9 | 1,006.8 | 1.39× faster |
| integer minimum | 1,024 elements, int64 | 518.2 | 370.3 | 1.40× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 500.0 | 1.40× faster |
| integer maximum | 1,024 elements, int64 | 516.6 | 368.6 | 1.40× faster |
| integer operator.absolute | 1,024 elements, int64 | 442.8 | 315.4 | 1.40× faster |
| Arguments: bincount weights | 512 elements | 1,060.0 | 755.0 | 1.40× faster |
| operator.right shift | 1,024 elements | 545.9 | 388.4 | 1.41× faster |
| Output reuse: cos | 512 × 3, float64 | 4,180.0 | 2,970.0 | 1.41× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,695.0 | 11,150.0 | 1.41× faster |
| nvarray | 1,024 elements | 230.2 | 163.5 | 1.41× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 8,450.0 | 6,000.0 | 1.41× faster |
| frombuffer | 1,024 elements | 165.5 | 117.5 | 1.41× faster |
| Output reuse: log | 8 × 3, float64 | 310.0 | 220.0 | 1.41× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 1,700.0 | 1.41× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,400.0 | 1,700.0 | 1.41× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 1,700.0 | 1.41× faster |
| isnan | 1,024 elements | 432.0 | 306.0 | 1.41× faster |
| empty | 3 elements | 120.2 | 85.1 | 1.41× faster |
| Output reuse: divmod | 8 × 3, float64 | 890.0 | 630.0 | 1.41× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,645.7 | 1,164.5 | 1.41× faster |
| frombuffer | 3 elements | 164.0 | 116.0 | 1.41× faster |
| Output reuse: arccos | 512 × 3, float64 | 5,490.0 | 3,880.0 | 1.41× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,700.0 | 2,600.0 | 1.42× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,700.0 | 2,600.0 | 1.42× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,945.0 | 11,170.0 | 1.43× faster |
| Array method: reshape | 3 elements | 137.5 | 96.3 | 1.43× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,000.0 | 1,400.0 | 1.43× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 6,500.0 | 4,550.0 | 1.43× faster |
| Output reuse: stack | 512 × 3, float64 | 4,470.0 | 3,120.0 | 1.43× faster |
| operator.floordiv | 1,024 elements | 1,423.0 | 992.1 | 1.43× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 2,300.0 | 1.43× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,300.0 | 1,600.0 | 1.44× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,500.0 | 1.44× faster |
| Output reuse: log1p | 8 × 3, float64 | 360.0 | 250.0 | 1.44× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,480.0 | 3,110.0 | 1.44× faster |
| integer operator.add | 1,024 elements, int64 | 490.4 | 339.7 | 1.44× faster |
| Output reuse: logical not | 8 × 3, float64 | 260.0 | 180.0 | 1.44× faster |
| Output reuse: isfinite | 512 × 3, float64 | 420.0 | 290.0 | 1.45× faster |
| Output reuse: ceil | 512 × 3, float64 | 450.0 | 310.0 | 1.45× faster |
| maximum | 1,024 elements | 499.2 | 343.5 | 1.45× faster |
| minimum | 1,024 elements | 499.5 | 343.7 | 1.45× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,600.0 | 1,100.0 | 1.45× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,600.0 | 1,100.0 | 1.45× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 320.0 | 220.0 | 1.45× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,755.0 | 10,830.0 | 1.45× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 860.0 | 590.0 | 1.46× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 860.0 | 590.0 | 1.46× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 995.0 | 680.0 | 1.46× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 8,200.0 | 5,600.0 | 1.46× faster |
| integer not equal | 1,024 elements, int64 | 466.2 | 318.0 | 1.47× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,200.0 | 1,500.0 | 1.47× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 2,250.0 | 1.47× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,500.0 | 1,700.0 | 1.47× faster |
| Output reuse: square | 8 × 3, float64 | 250.0 | 170.0 | 1.47× faster |
| Output reuse: sin | 512 × 3, float64 | 4,530.0 | 3,080.0 | 1.47× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,170.0 | 4,195.0 | 1.47× faster |
| Output reuse: tan | 512 × 3, float64 | 4,570.0 | 3,100.0 | 1.47× faster |
| Output reuse: log2 | 8 × 3, float64 | 310.0 | 210.0 | 1.48× faster |
| in-place floor divide | 1,024 elements | 1,700.0 | 1,150.0 | 1.48× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 2,500.0 | 1.48× faster |
| power | 1,024 elements | 6,835.0 | 4,616.9 | 1.48× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,420.0 | 2,980.0 | 1.48× faster |
| Arguments: fromiter count | 8 Python integers | 505.0 | 340.0 | 1.49× faster |
| pow | 1,024 elements | 6,838.1 | 4,580.7 | 1.49× faster |
| arctan | 1,024 elements | 3,589.5 | 2,402.0 | 1.49× faster |
| fmin | 1,024 elements | 536.0 | 358.5 | 1.50× faster |
| fmax | 1,024 elements | 537.5 | 358.5 | 1.50× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 400.0 | 1.50× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 400.0 | 1.50× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 400.0 | 1.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 400.0 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 6,750.0 | 4,500.0 | 1.50× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 900.0 | 600.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 300.0 | 200.0 | 1.50× faster |
| in-place power | 3 elements | 300.0 | 200.0 | 1.50× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,780.0 | 2,520.0 | 1.50× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 450.0 | 300.0 | 1.50× faster |
| true divide | 3 elements | 242.9 | 161.4 | 1.50× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,170.0 | 1,440.0 | 1.51× faster |
| floor divide | 3 elements | 270.7 | 179.4 | 1.51× faster |
| divide | 3 elements | 244.1 | 161.4 | 1.51× faster |
| 3D vector addition | pre-existing rows | 261.7 | 172.4 | 1.52× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 13,000.0 | 8,550.0 | 1.52× faster |
| interp | 1,024 elements | 4,788.0 | 3,148.0 | 1.52× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 670.0 | 440.0 | 1.52× faster |
| Output reuse: arctan | 8 × 3, float64 | 320.0 | 210.0 | 1.52× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,860.0 | 1,220.0 | 1.52× faster |
| 3D vector component-wise multiplication | pre-existing rows | 260.8 | 170.7 | 1.53× faster |
| 2D vector component-wise multiplication | pre-existing rows | 259.9 | 170.0 | 1.53× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,600.0 | 1,700.0 | 1.53× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,600.0 | 1,700.0 | 1.53× faster |
| 2D vector addition | pre-existing rows | 259.7 | 169.8 | 1.53× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,310.0 | 1,510.0 | 1.53× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,700.0 | 8,300.0 | 1.53× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,700.0 | 8,300.0 | 1.53× faster |
| integer equal | 1,024 elements, int64 | 439.6 | 286.7 | 1.53× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 1,500.0 | 1.53× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 460.0 | 300.0 | 1.53× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,000.0 | 2,600.0 | 1.54× faster |
| fmin.different | 1,024 elements | 508.0 | 330.0 | 1.54× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 9,400.0 | 6,100.0 | 1.54× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 13,100.0 | 8,500.0 | 1.54× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,285.8 | 1,480.3 | 1.54× faster |
| fromiter | 3 elements | 379.5 | 245.5 | 1.55× faster |
| integer less | 1,024 elements, int64 | 441.8 | 285.5 | 1.55× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 2,000.0 | 1.55× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 2,000.0 | 1.55× faster |
| concatenate | 3 elements | 429.5 | 277.0 | 1.55× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 450.0 | 290.0 | 1.55× faster |
| Output reuse: square | 512 × 3, float64 | 450.0 | 290.0 | 1.55× faster |
| 3D vector subtraction | pre-existing rows | 267.1 | 172.1 | 1.55× faster |
| arcsin | 1,024 elements | 4,227.0 | 2,721.0 | 1.55× faster |
| empty | 1,024 elements | 141.2 | 90.8 | 1.56× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 450.0 | 1.56× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,350.0 | 1.56× faster |
| Arguments: empty like shape | 8 × 3, float64 | 280.0 | 180.0 | 1.56× faster |
| floor | 1,024 elements | 424.9 | 272.6 | 1.56× faster |
| integer greater | 1,024 elements, int64 | 442.1 | 283.4 | 1.56× faster |
| square | 3 elements | 257.5 | 165.0 | 1.56× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 2,050.0 | 1.56× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,800.0 | 8,200.0 | 1.56× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,500.0 | 8,000.0 | 1.56× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,500.0 | 8,000.0 | 1.56× faster |
| Output reuse: trunc | 8 × 3, float64 | 250.0 | 160.0 | 1.56× faster |
| interp.periodic | 1,024 elements | 25,685.0 | 16,410.5 | 1.57× faster |
| integer less equal | 1,024 elements, int64 | 446.6 | 285.2 | 1.57× faster |
| trunc | 1,024 elements | 460.0 | 293.5 | 1.57× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,100.0 | 5,800.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 2,100.0 | 1.57× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,100.0 | 700.0 | 1.57× faster |
| integer greater equal | 1,024 elements, int64 | 445.6 | 283.3 | 1.57× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,900.0 | 8,200.0 | 1.57× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,250.0 | 8,400.0 | 1.58× faster |
| Output reuse: cos | 8 × 3, float64 | 300.0 | 190.0 | 1.58× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 12,950.0 | 8,200.0 | 1.58× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 680.0 | 430.0 | 1.58× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,190.0 | 3,280.0 | 1.58× faster |
| integer operator.not equal | 1,024 elements, int64 | 482.0 | 304.6 | 1.58× faster |
| ndim | 3 elements | 152.0 | 96.0 | 1.58× faster |
| fabs | 3 elements | 253.5 | 160.0 | 1.58× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,000.0 | 8,200.0 | 1.59× faster |
| trunc | 3 elements | 263.5 | 166.0 | 1.59× faster |
| ndim | 1,024 elements | 154.0 | 97.0 | 1.59× faster |
| around.decimals | 1,024 elements | 2,141.5 | 1,348.5 | 1.59× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D vector subtraction | pre-existing rows | 272.3 | 171.3 | 1.59× faster |
| Output reuse: log10 | 8 × 3, float64 | 350.0 | 220.0 | 1.59× faster |
| Output reuse: arcsin | 8 × 3, float64 | 350.0 | 220.0 | 1.59× faster |
| round.decimals | 1,024 elements | 2,099.0 | 1,317.0 | 1.59× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 670.0 | 420.0 | 1.60× faster |
| vecdot | 1,024 elements | 881.5 | 551.5 | 1.60× faster |
| expm1 | 1,024 elements | 2,989.0 | 1,869.0 | 1.60× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 799.9 | 500.0 | 1.60× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,400.0 | 1,500.0 | 1.60× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 800.0 | 500.0 | 1.60× faster |
| Output reuse: expm1 | 8 × 3, float64 | 320.0 | 200.0 | 1.60× faster |
| Output reuse: signbit | 512 × 3, float64 | 400.0 | 250.0 | 1.60× faster |
| squeeze | 1 × 3 | 248.0 | 155.0 | 1.60× faster |
| cos | 1,024 elements | 2,848.0 | 1,779.6 | 1.60× faster |
| negative | 1,024 elements | 421.5 | 262.5 | 1.61× faster |
| Output reuse: rint | 512 × 3, float64 | 450.0 | 280.0 | 1.61× faster |
| var | 3 elements | 4,620.0 | 2,865.5 | 1.61× faster |
| abs | 1,024 elements | 422.9 | 262.2 | 1.61× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,400.0 | 8,300.0 | 1.61× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,300.0 | 1.62× faster |
| copysign | 3 elements | 280.0 | 173.0 | 1.62× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 650.0 | 400.0 | 1.62× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 650.0 | 400.0 | 1.62× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 650.0 | 400.0 | 1.62× faster |
| Arguments: take clip | 8 × 3, float64 | 700.0 | 430.0 | 1.63× faster |
| sqrt | 1,024 elements | 631.8 | 387.8 | 1.63× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,867.0 | 2,371.3 | 1.63× faster |
| var | 1,024 elements | 5,551.5 | 3,403.0 | 1.63× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.0 | 1,650.0 | 1.64× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.0 | 1,650.0 | 1.64× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 550.0 | 1.64× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 2,200.0 | 1.64× faster |
| Arguments: transpose axes | 8 × 3, float64 | 360.0 | 220.0 | 1.64× faster |
| Arguments: transpose axes | 512 × 3, float64 | 360.0 | 220.0 | 1.64× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,850.0 | 7,850.0 | 1.64× faster |
| absolute | 1,024 elements | 428.6 | 261.6 | 1.64× faster |
| prod | 1,024 elements | 2,149.5 | 1,311.0 | 1.64× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,400.0 | 1.64× faster |
| sqrt out | 512 elements | 460.0 | 280.0 | 1.64× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,100.0 | 3,100.0 | 1.65× faster |
| array | 3 elements | 223.0 | 135.4 | 1.65× faster |
| where(condition): 1d | 8 elements | 280.0 | 170.0 | 1.65× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,850.0 | 7,800.0 | 1.65× faster |
| fmin | 3 elements | 283.5 | 172.0 | 1.65× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,300.0 | 2,000.0 | 1.65× faster |
| Output reuse: round | 512 × 3, float64 | 860.0 | 520.0 | 1.65× faster |
| Output reuse: maximum | 512 × 3, float64 | 910.0 | 550.0 | 1.65× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,250.0 | 8,000.0 | 1.66× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,250.0 | 8,000.0 | 1.66× faster |
| add | 1,024 elements | 492.5 | 297.2 | 1.66× faster |
| Output reuse: divide | 512 × 3, float64 | 680.0 | 410.0 | 1.66× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 500.0 | 300.0 | 1.67× faster |
| Arguments: empty like shape | 512 × 3, float64 | 300.0 | 180.0 | 1.67× faster |
| Output reuse: minimum | 512 × 3, float64 | 910.0 | 545.0 | 1.67× faster |
| multiply | 1,024 elements | 489.9 | 293.4 | 1.67× faster |
| empty like | 3 elements | 204.5 | 122.0 | 1.68× faster |
| subtract | 1,024 elements | 492.5 | 293.2 | 1.68× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,260.0 | 750.0 | 1.68× faster |
| Output reuse: take | 8 × 3, float64 | 1,000.0 | 595.0 | 1.68× faster |
| Array method: copy | 3 elements | 164.1 | 97.6 | 1.68× faster |
| flip | 1,024 elements | 338.5 | 201.0 | 1.68× faster |
| fmax | 3 elements | 288.0 | 171.0 | 1.68× faster |
| integer operator.less | 1,024 elements, int64 | 454.6 | 269.7 | 1.69× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,700.0 | 1,600.0 | 1.69× faster |
| Output reuse: radians | 8 × 3, float64 | 270.0 | 160.0 | 1.69× faster |
| Output reuse: sinh | 8 × 3, float64 | 355.0 | 210.0 | 1.69× faster |
| Output reuse: clip | 512 × 3, float64 | 2,250.0 | 1,330.0 | 1.69× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,200.0 | 1,300.0 | 1.69× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,200.0 | 1,300.0 | 1.69× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,300.0 | 1.69× faster |
| integer operator.less equal | 1,024 elements, int64 | 452.9 | 267.4 | 1.69× faster |
| integer operator.equal | 1,024 elements, int64 | 458.9 | 270.7 | 1.70× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,350.0 | 795.0 | 1.70× faster |
| integer operator.greater | 1,024 elements, int64 | 456.6 | 268.8 | 1.70× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,400.0 | 2,000.0 | 1.70× faster |
| ones | 1,024 elements | 715.9 | 421.1 | 1.70× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,350.0 | 1.70× faster |
| atleast 1d | 1,024 elements | 228.0 | 133.5 | 1.71× faster |
| logical not | 1,024 elements | 679.6 | 396.7 | 1.71× faster |
| atleast 1d | 3 elements | 227.0 | 132.5 | 1.71× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 350.0 | 1.71× faster |
| integer operator.greater equal | 1,024 elements, int64 | 457.2 | 266.1 | 1.72× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,325.0 | 770.0 | 1.72× faster |
| Array method: flatten | 3 elements | 166.5 | 96.7 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 1,800.0 | 1.72× faster |
| arange | 1,024 elements | 453.0 | 262.5 | 1.73× faster |
| integer floor divide | 3 elements, int64 | 248.3 | 143.7 | 1.73× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 8,300.0 | 4,800.0 | 1.73× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 1,300.0 | 1.73× faster |
| Output reuse: abs | 512 × 3, float64 | 450.0 | 260.0 | 1.73× faster |
| Output reuse: negative | 512 × 3, float64 | 450.0 | 260.0 | 1.73× faster |
| tan | 1,024 elements | 3,718.2 | 2,148.2 | 1.73× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,500.0 | 1.73× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 330.0 | 190.0 | 1.74× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,580.0 | 17,030.0 | 1.74× faster |
| rint | 3 elements | 251.0 | 143.5 | 1.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 699.9 | 400.0 | 1.75× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,150.0 | 1,800.0 | 1.75× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 350.0 | 200.0 | 1.75× faster |
| in-place left shift | 1,024 elements | 700.0 | 400.0 | 1.75× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 399.9 | 1.75× faster |
| log2 | 3 elements | 252.5 | 144.0 | 1.75× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,200.0 | 5,800.0 | 1.76× faster |
| where(condition): 2d | 8 × 2 | 440.0 | 250.0 | 1.76× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,700.0 | 1.76× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 1,700.0 | 1.76× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,000.0 | 1,700.0 | 1.76× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,000.0 | 1,700.0 | 1.76× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,000.0 | 1,700.0 | 1.76× faster |
| Output reuse: right shift | 8 × 3, int64 | 450.0 | 255.0 | 1.76× faster |
| flip | 3 elements | 354.0 | 200.5 | 1.77× faster |
| Output reuse: amax | 512 × 3, float64 | 9,310.0 | 5,270.0 | 1.77× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,600.0 | 6,000.0 | 1.77× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| sinh | 3 elements | 258.5 | 146.0 | 1.77× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,750.0 | 1.77× faster |
| diagonal | 1 × 3 | 478.5 | 270.0 | 1.77× faster |
| integer less | 3 elements, int64 | 248.8 | 140.3 | 1.77× faster |
| Output reuse: power | 8 × 3, float64 | 550.0 | 310.0 | 1.77× faster |
| Array protocol: unpickle | 3 int64 elements | 1,940.6 | 1,093.1 | 1.78× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 1,800.0 | 1.78× faster |
| Output reuse: sin | 8 × 3, float64 | 320.0 | 180.0 | 1.78× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,310.0 | 17,040.0 | 1.78× faster |
| integer less equal | 3 elements, int64 | 247.3 | 139.0 | 1.78× faster |
| size | 3 elements | 180.0 | 101.0 | 1.78× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,560.0 | 875.0 | 1.78× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,700.0 | 6,000.0 | 1.78× faster |
| Arguments: searchsorted right | 512 elements | 660.0 | 370.0 | 1.78× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 910.0 | 510.0 | 1.78× faster |
| integer equal | 3 elements, int64 | 249.5 | 139.8 | 1.78× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,750.0 | 2,100.0 | 1.79× faster |
| fmin.different | 3 elements | 255.5 | 143.0 | 1.79× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 8,400.0 | 4,700.0 | 1.79× faster |
| log | 3 elements | 256.5 | 143.5 | 1.79× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,100.0 | 2,850.0 | 1.79× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,300.0 | 5,750.0 | 1.79× faster |
| arcsin | 3 elements | 263.5 | 147.0 | 1.79× faster |
| Output reuse: floor divide | 8 × 3, float64 | 610.0 | 340.0 | 1.79× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,715.0 | 8,750.0 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| Output reuse: left shift | 8 × 3, int64 | 450.0 | 250.0 | 1.80× faster |
| arctan | 3 elements | 262.0 | 145.5 | 1.80× faster |
| exp | 3 elements | 257.5 | 143.0 | 1.80× faster |
| integer greater equal | 3 elements, int64 | 251.0 | 139.1 | 1.80× faster |
| size | 1,024 elements | 180.5 | 100.0 | 1.80× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,550.0 | 1.81× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,350.0 | 1,300.0 | 1.81× faster |
| log1p | 3 elements | 267.0 | 147.5 | 1.81× faster |
| logical xor | 3 elements | 251.0 | 138.6 | 1.81× faster |
| square | 1,024 elements | 451.0 | 249.0 | 1.81× faster |
| less equal | 3 elements | 256.6 | 141.5 | 1.81× faster |
| Output reuse: equal | 512 × 3, float64 | 780.0 | 430.0 | 1.81× faster |
| rad2deg | 3 elements | 231.2 | 127.4 | 1.81× faster |
| equal | 3 elements | 255.6 | 140.8 | 1.82× faster |
| log10 | 3 elements | 262.5 | 144.5 | 1.82× faster |
| integer mod | 3 elements, int64 | 247.8 | 136.4 | 1.82× faster |
| expm1 | 3 elements | 266.5 | 146.5 | 1.82× faster |
| less | 3 elements | 256.0 | 140.7 | 1.82× faster |
| integer pow | 3 elements, int64 | 247.9 | 136.1 | 1.82× faster |
| diagonal | 32 × 32 | 491.0 | 269.5 | 1.82× faster |
| arcsinh | 3 elements | 267.0 | 146.5 | 1.82× faster |
| integer greater | 3 elements, int64 | 252.8 | 138.7 | 1.82× faster |
| integer power | 3 elements, int64 | 248.8 | 136.3 | 1.83× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| in-place floor divide | 3 elements | 550.0 | 300.0 | 1.83× faster |
| Output reuse: tan | 8 × 3, float64 | 330.0 | 180.0 | 1.83× faster |
| degrees | 3 elements | 232.3 | 126.7 | 1.83× faster |
| integer remainder | 3 elements, int64 | 250.7 | 136.6 | 1.84× faster |
| Output reuse: not equal | 512 × 3, float64 | 790.0 | 430.0 | 1.84× faster |
| Output reuse: greater | 512 × 3, float64 | 790.0 | 430.0 | 1.84× faster |
| integer not equal | 3 elements, int64 | 252.1 | 137.2 | 1.84× faster |
| deg2rad | 3 elements | 230.8 | 125.5 | 1.84× faster |
| left shift | 3 elements | 248.9 | 135.3 | 1.84× faster |
| bitwise and | 3 elements | 249.0 | 135.3 | 1.84× faster |
| isfinite | 1,024 elements | 430.0 | 233.5 | 1.84× faster |
| Array method: copy | 1,024 elements | 334.5 | 181.4 | 1.84× faster |
| logical or | 3 elements | 254.2 | 137.7 | 1.85× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,200.0 | 650.0 | 1.85× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| full | 1,024 elements | 664.0 | 359.5 | 1.85× faster |
| bitwise or | 3 elements | 249.6 | 134.7 | 1.85× faster |
| greater | 3 elements | 258.5 | 139.3 | 1.86× faster |
| 3D vector component-wise division | pre-existing rows | 260.1 | 140.1 | 1.86× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,400.0 | 1.86× faster |
| Output reuse: positive | 8 × 3, float64 | 260.0 | 140.0 | 1.86× faster |
| Output reuse: sign | 8 × 3, float64 | 260.0 | 140.0 | 1.86× faster |
| Output reuse: isfinite | 8 × 3, float64 | 260.0 | 140.0 | 1.86× faster |
| Output reuse: less | 512 × 3, float64 | 780.0 | 420.0 | 1.86× faster |
| Output reuse: less equal | 512 × 3, float64 | 780.0 | 420.0 | 1.86× faster |
| right shift | 3 elements | 250.0 | 134.6 | 1.86× faster |
| Array method: flatten | 1,024 elements | 337.9 | 181.6 | 1.86× faster |
| 2D vector component-wise division | pre-existing rows | 258.3 | 138.8 | 1.86× faster |
| bitwise xor | 3 elements | 250.8 | 134.6 | 1.86× faster |
| bincount | 3 elements | 269.5 | 144.5 | 1.87× faster |
| bitwise and | 1,024 elements | 477.5 | 256.0 | 1.87× faster |
| sin out | 8 elements | 280.0 | 150.0 | 1.87× faster |
| sign | 1,024 elements | 958.1 | 512.9 | 1.87× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 570.0 | 305.0 | 1.87× faster |
| Output reuse: greater equal | 512 × 3, float64 | 785.0 | 420.0 | 1.87× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,300.0 | 2,300.0 | 1.87× faster |
| integer add | 3 elements, int64 | 246.4 | 131.7 | 1.87× faster |
| Arguments: take wrap | 8 × 3, float64 | 730.0 | 390.0 | 1.87× faster |
| not equal | 1,024 elements | 592.2 | 316.3 | 1.87× faster |
| copysign | 1,024 elements | 729.5 | 389.5 | 1.87× faster |
| integer subtract | 3 elements, int64 | 246.7 | 131.7 | 1.87× faster |
| not equal | 3 elements | 260.0 | 138.8 | 1.87× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 400.0 | 1.88× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 400.0 | 1.88× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 750.0 | 400.0 | 1.88× faster |
| bitwise or | 1,024 elements | 479.2 | 255.4 | 1.88× faster |
| Array method: astype | 3 elements | 204.8 | 109.1 | 1.88× faster |
| greater equal | 3 elements | 261.4 | 139.2 | 1.88× faster |
| Output reuse: amin | 512 × 3, float64 | 9,340.0 | 4,970.0 | 1.88× faster |
| unique: return counts | 512 elements | 7,260.0 | 3,860.0 | 1.88× faster |
| radians | 3 elements | 233.8 | 124.2 | 1.88× faster |
| Output reuse: rint | 8 × 3, float64 | 245.0 | 130.0 | 1.88× faster |
| signbit | 3 elements | 255.5 | 135.0 | 1.89× faster |
| Arguments: bincount weights | 8 elements | 360.0 | 190.0 | 1.89× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,535.0 | 810.0 | 1.90× faster |
| isinf | 3 elements | 255.0 | 134.5 | 1.90× faster |
| isfinite | 3 elements | 256.5 | 135.0 | 1.90× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 400.0 | 210.0 | 1.90× faster |
| Arguments: sort descending | 512 × 3, float64 | 8,365.0 | 4,390.0 | 1.91× faster |
| bitwise xor | 1,024 elements | 485.8 | 254.7 | 1.91× faster |
| signbit | 1,024 elements | 401.5 | 210.5 | 1.91× faster |
| concatenate | 1,024 elements | 889.0 | 466.0 | 1.91× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| integer multiply | 3 elements, int64 | 249.0 | 130.3 | 1.91× faster |
| integer subtract | 1,024 elements, int64 | 478.5 | 249.9 | 1.91× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,450.0 | 1,800.0 | 1.92× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,450.0 | 1,800.0 | 1.92× faster |
| nanmax | 1,024 elements, finite/NaN | 1,772.5 | 924.5 | 1.92× faster |
| sqrt out | 8 elements | 240.0 | 125.0 | 1.92× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,650.0 | 1,900.0 | 1.92× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| Output reuse: sqrt | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| Output reuse: ceil | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| Output reuse: isnan | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| Output reuse: signbit | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| Output reuse: invert | 8 × 3, int64 | 250.0 | 130.0 | 1.92× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,350.0 | 1.93× faster |
| isscalar | 3 elements | 442.5 | 229.5 | 1.93× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,400.0 | 2,800.0 | 1.93× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,900.0 | 1,500.0 | 1.93× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,900.0 | 1,500.0 | 1.93× faster |
| around.decimals | 3 elements | 1,449.0 | 749.0 | 1.93× faster |
| nanmin | 1,024 elements, finite/NaN | 1,787.0 | 923.5 | 1.94× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,600.0 | 1.94× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 330.0 | 170.0 | 1.94× faster |
| Output reuse: arccos | 8 × 3, float64 | 330.0 | 170.0 | 1.94× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,650.0 | 6,000.0 | 1.94× faster |
| isnan | 3 elements | 258.5 | 133.0 | 1.94× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,800.0 | 1.94× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,800.0 | 1,950.0 | 1.95× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,900.0 | 2,000.0 | 1.95× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,245.0 | 17,045.0 | 1.95× faster |
| divmod | 1,024 elements | 7,914.2 | 4,056.0 | 1.95× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,150.0 | 1,100.0 | 1.95× faster |
| operator.divmod | 3 elements | 588.9 | 300.6 | 1.96× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,490.0 | 1,780.0 | 1.96× faster |
| Output reuse: isinf | 8 × 3, float64 | 255.0 | 130.0 | 1.96× faster |
| ceil | 3 elements | 233.2 | 118.7 | 1.96× faster |
| logical and | 3 elements | 256.8 | 130.7 | 1.96× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,200.0 | 5,700.0 | 1.96× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,200.0 | 5,700.0 | 1.96× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11,300.0 | 5,750.0 | 1.97× faster |
| arctan2 | 1,024 elements | 8,677.6 | 4,405.4 | 1.97× faster |
| logical and | 1,024 elements | 1,009.0 | 512.2 | 1.97× faster |
| log10 | 1,024 elements | 4,716.5 | 2,391.0 | 1.97× faster |
| floor | 3 elements | 234.4 | 118.8 | 1.97× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 33,575.0 | 17,010.0 | 1.97× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,650.0 | 5,900.0 | 1.97× faster |
| unique | 1,024 elements | 12,431.0 | 6,263.7 | 1.98× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,390.0 | 1,200.0 | 1.99× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,350.0 | 5,690.0 | 1.99× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 699.9 | 350.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 799.9 | 400.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 799.9 | 400.0 | 2.00× faster |
| in-place right shift | 1,024 elements | 799.9 | 400.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,200.0 | 600.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 600.0 | 300.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,400.0 | 2,700.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,250.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,000.0 | 5,000.0 | 2.00× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,000.0 | 5,000.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 700.0 | 350.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 350.0 | 2.00× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 11,600.0 | 5,800.0 | 2.00× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 700.0 | 350.0 | 2.00× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 500.0 | 250.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 500.0 | 250.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 450.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,900.0 | 1,950.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 300.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 500.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 500.0 | 2.00× faster |
| Arguments: astype dtype | 8 × 3, float64 | 240.0 | 120.0 | 2.00× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 340.0 | 170.0 | 2.00× faster |
| Output reuse: abs | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: negative | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: floor | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: concatenate | 8 × 3, float64 | 560.0 | 280.0 | 2.00× faster |
| sinh | 1,024 elements | 4,937.5 | 2,460.0 | 2.01× faster |
| integer power | 1,024 elements, int64 | 1,302.3 | 648.1 | 2.01× faster |
| integer pow | 1,024 elements, int64 | 1,304.7 | 648.2 | 2.01× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 492.5 | 244.6 | 2.01× faster |
| hypot | 3 elements | 250.9 | 124.6 | 2.01× faster |
| integer divmod | 3 elements, int64 | 575.4 | 285.6 | 2.01× faster |
| isscalar | 1,024 elements | 444.0 | 220.0 | 2.02× faster |
| array split | 1,024 elements | 3,836.0 | 1,899.5 | 2.02× faster |
| atleast 2d | 1,024 elements | 393.0 | 194.5 | 2.02× faster |
| Output reuse: copysign | 512 × 3, float64 | 970.0 | 480.0 | 2.02× faster |
| arange | 3 elements | 263.2 | 130.1 | 2.02× faster |
| operator.floordiv | 3 elements | 260.3 | 128.6 | 2.02× faster |
| Array protocol: pickle | 3 int64 elements | 3,159.8 | 1,559.7 | 2.03× faster |
| floor divide | 1,024 elements | 7,522.2 | 3,707.0 | 2.03× faster |
| squeeze | 1 × 16 × 64 | 242.5 | 119.5 | 2.03× faster |
| sin out | 512 elements | 2,730.0 | 1,345.0 | 2.03× faster |
| operator.xor | 1,024 elements | 498.6 | 244.8 | 2.04× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,500.0 | 2,700.0 | 2.04× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,500.0 | 2,700.0 | 2.04× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,650.0 | 1,300.0 | 2.04× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,235.0 | 605.0 | 2.04× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,920.0 | 1,430.0 | 2.04× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,700.0 | 4,750.0 | 2.04× faster |
| full like | 1,024 elements | 816.0 | 399.5 | 2.04× faster |
| where | 1,024 elements | 1,093.8 | 535.2 | 2.04× faster |
| atleast 2d | 3 elements | 396.5 | 194.0 | 2.04× faster |
| Output reuse: divmod | 512 × 3, float64 | 12,790.0 | 6,255.0 | 2.04× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,150.0 | 3,000.0 | 2.05× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 500.5 | 243.6 | 2.05× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,700.0 | 4,700.0 | 2.06× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,350.0 | 1,620.0 | 2.07× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,400.0 | 2.07× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 560.0 | 270.0 | 2.07× faster |
| integer operator.subtract | 1,024 elements, int64 | 487.3 | 234.9 | 2.07× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,500.0 | 2,650.0 | 2.08× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,170.0 | 3,935.0 | 2.08× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,300.0 | 2.08× faster |
| Output reuse: fmax | 512 × 3, float64 | 810.0 | 390.0 | 2.08× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 240.4 | 115.6 | 2.08× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,250.0 | 2.08× faster |
| rint | 1,024 elements | 460.0 | 221.0 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,100.0 | 2.09× faster |
| integer operator.power | 1,024 elements, int64 | 1,323.8 | 632.8 | 2.09× faster |
| copy | 3 elements | 322.5 | 154.0 | 2.09× faster |
| round.decimals | 3 elements | 1,466.0 | 699.0 | 2.10× faster |
| equal | 1,024 elements | 592.0 | 282.1 | 2.10× faster |
| less | 1,024 elements | 592.4 | 282.2 | 2.10× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,150.0 | 1,500.0 | 2.10× faster |
| less equal | 1,024 elements | 592.1 | 281.7 | 2.10× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,300.0 | 4,900.0 | 2.10× faster |
| Output reuse: vecdot | 8 × 3, float64 | 610.0 | 290.0 | 2.10× faster |
| linspace: dtype=float64 | 512 samples | 3,305.0 | 1,570.0 | 2.11× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,960.0 | 930.0 | 2.11× faster |
| integer multiply | 1,024 elements, int64 | 778.8 | 369.5 | 2.11× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,900.0 | 900.0 | 2.11× faster |
| repeat | 1,024 elements | 1,733.5 | 821.0 | 2.11× faster |
| integer operator.bitwise or | 3 elements, int64 | 263.5 | 124.6 | 2.11× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,500.0 | 2,600.0 | 2.12× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,500.0 | 2,600.0 | 2.12× faster |
| operator.left shift | 3 elements | 260.9 | 123.3 | 2.12× faster |
| operator.right shift | 3 elements | 261.2 | 123.4 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,700.0 | 2.12× faster |
| split | 1,024 elements | 4,224.0 | 1,994.5 | 2.12× faster |
| Array method: min | 1,024 elements | 514.7 | 242.9 | 2.12× faster |
| result type | 3 elements | 143.1 | 67.5 | 2.12× faster |
| greater | 1,024 elements | 595.4 | 280.8 | 2.12× faster |
| greater equal | 1,024 elements | 596.1 | 281.1 | 2.12× faster |
| normalize | 1,024 elements | 1,919.2 | 904.9 | 2.12× faster |
| result type | 1,024 elements | 143.2 | 67.5 | 2.12× faster |
| shape | 1,024 elements | 165.5 | 78.0 | 2.12× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,250.0 | 1,060.0 | 2.12× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 800.0 | 2.12× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 850.0 | 400.0 | 2.12× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 850.0 | 400.0 | 2.12× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 850.0 | 400.0 | 2.12× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 830.0 | 390.0 | 2.13× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 830.0 | 390.0 | 2.13× faster |
| shape | 3 elements | 166.0 | 78.0 | 2.13× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,550.0 | 2.13× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,550.0 | 2.13× faster |
| integer operator.bitwise and | 3 elements, int64 | 261.9 | 123.0 | 2.13× faster |
| integer operator.less equal | 3 elements, int64 | 264.1 | 124.0 | 2.13× faster |
| Output reuse: fmin | 512 × 3, float64 | 810.0 | 380.0 | 2.13× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 1,500.0 | 2.13× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 1,500.0 | 2.13× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 1,500.0 | 2.13× faster |
| Output reuse: add | 512 × 3, float64 | 640.0 | 300.0 | 2.13× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,250.0 | 4,800.0 | 2.14× faster |
| copy | 1,024 elements | 510.5 | 239.0 | 2.14× faster |
| integer operator.equal | 3 elements, int64 | 263.6 | 123.4 | 2.14× faster |
| minimum | 3 elements | 253.9 | 118.8 | 2.14× faster |
| cos | 3 elements | 235.1 | 109.9 | 2.14× faster |
| arccos | 3 elements | 239.9 | 112.0 | 2.14× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 750.0 | 350.0 | 2.14× faster |
| arctan2 | 3 elements | 268.7 | 125.2 | 2.15× faster |
| integer operator.remainder | 3 elements, int64 | 260.9 | 121.5 | 2.15× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,350.0 | 2.15× faster |
| integer operator.greater equal | 3 elements, int64 | 265.5 | 123.5 | 2.15× faster |
| integer operator.less | 3 elements, int64 | 265.4 | 123.4 | 2.15× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,900.0 | 4,600.0 | 2.15× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,600.0 | 2,600.0 | 2.15× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,800.0 | 1,300.0 | 2.15× faster |
| Output reuse: fabs | 8 × 3, float64 | 280.0 | 130.0 | 2.15× faster |
| Output reuse: subtract | 512 × 3, float64 | 625.0 | 290.0 | 2.16× faster |
| Array method: max | 1,024 elements | 522.2 | 242.3 | 2.16× faster |
| integer operator.greater | 3 elements, int64 | 267.1 | 123.7 | 2.16× faster |
| maximum | 3 elements | 254.5 | 117.7 | 2.16× faster |
| integer operator.power | 3 elements, int64 | 261.0 | 120.7 | 2.16× faster |
| integer operator.not equal | 3 elements, int64 | 268.0 | 123.7 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 650.0 | 300.0 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 650.0 | 300.0 | 2.17× faster |
| Output reuse: log10 | 512 × 3, float64 | 6,830.0 | 3,150.0 | 2.17× faster |
| array split | 3 elements | 3,266.0 | 1,505.5 | 2.17× faster |
| ones like | 1,024 elements | 966.5 | 445.5 | 2.17× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,000.0 | 4,600.0 | 2.17× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,000.0 | 460.0 | 2.17× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,700.0 | 1,700.0 | 2.18× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 980.0 | 450.0 | 2.18× faster |
| operator.xor | 3 elements | 267.3 | 122.5 | 2.18× faster |
| Output reuse: floor divide | 512 × 3, float64 | 12,505.0 | 5,720.0 | 2.19× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,050.0 | 2.19× faster |
| linalg.norm | 1,024 elements | 1,216.9 | 555.2 | 2.19× faster |
| where(condition): 1d | 512 elements | 1,165.0 | 530.0 | 2.20× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,000.0 | 2.20× faster |
| sin | 3 elements | 242.6 | 110.2 | 2.20× faster |
| integer operator.subtract | 3 elements, int64 | 258.3 | 117.3 | 2.20× faster |
| Output reuse: multiply | 512 × 3, float64 | 640.0 | 290.0 | 2.21× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,400.0 | 2.21× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,020.0 | 460.0 | 2.22× faster |
| integer operator.multiply | 1,024 elements, int64 | 786.2 | 354.3 | 2.22× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,010.0 | 455.0 | 2.22× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 1,350.0 | 2.22× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,000.0 | 6,300.0 | 2.22× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,000.0 | 900.0 | 2.22× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 450.0 | 2.22× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 8,900.0 | 4,000.0 | 2.23× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 935.0 | 420.0 | 2.23× faster |
| Output reuse: add | 8 × 3, float64 | 390.0 | 175.0 | 2.23× faster |
| Output reuse: multiply | 8 × 3, float64 | 390.0 | 175.0 | 2.23× faster |
| logical not | 3 elements | 235.0 | 105.4 | 2.23× faster |
| tan | 3 elements | 238.8 | 107.1 | 2.23× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| integer negative | 3 elements, int64 | 233.0 | 104.3 | 2.23× faster |
| integer operator.add | 3 elements, int64 | 259.3 | 115.4 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 899.9 | 400.0 | 2.25× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 799.9 | 2.25× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 14,200.0 | 6,300.0 | 2.25× faster |
| invert | 3 elements | 233.2 | 103.4 | 2.26× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,300.0 | 1,900.0 | 2.26× faster |
| Output reuse: divide | 8 × 3, float64 | 385.0 | 170.0 | 2.26× faster |
| positive | 3 elements | 234.2 | 103.4 | 2.26× faster |
| bitwise not | 3 elements | 234.4 | 103.4 | 2.27× faster |
| integer absolute | 3 elements, int64 | 229.0 | 100.9 | 2.27× faster |
| Arguments: tobytes order | 8 × 3, float64 | 250.0 | 110.0 | 2.27× faster |
| integer positive | 3 elements, int64 | 233.6 | 102.7 | 2.27× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,100.0 | 4,000.0 | 2.27× faster |
| Arguments: interp period | 512 elements | 10,770.0 | 4,720.0 | 2.28× faster |
| transpose | 1 × 3 | 278.5 | 122.0 | 2.28× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 350.0 | 2.29× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 350.0 | 2.29× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 350.0 | 2.29× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 350.0 | 2.29× faster |
| integer operator.multiply | 3 elements, int64 | 260.9 | 114.1 | 2.29× faster |
| sin | 1,024 elements | 4,131.9 | 1,805.5 | 2.29× faster |
| bitwise invert | 3 elements | 236.1 | 103.0 | 2.29× faster |
| integer abs | 3 elements, int64 | 230.2 | 100.4 | 2.29× faster |
| Output reuse: subtract | 8 × 3, float64 | 390.0 | 170.0 | 2.29× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,400.0 | 6,700.0 | 2.30× faster |
| integer maximum | 3 elements, int64 | 247.1 | 107.5 | 2.30× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,300.0 | 1,000.0 | 2.30× faster |
| Output reuse: hypot | 8 × 3, float64 | 460.0 | 200.0 | 2.30× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,300.0 | 6,650.0 | 2.30× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 299.5 | 130.0 | 2.30× faster |
| integer minimum | 3 elements, int64 | 247.0 | 107.2 | 2.30× faster |
| integer positive | 1,024 elements, int64 | 430.6 | 186.6 | 2.31× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,000.0 | 3,900.0 | 2.31× faster |
| Output reuse: sinh | 512 × 3, float64 | 7,155.0 | 3,100.0 | 2.31× faster |
| sign | 3 elements | 238.4 | 103.1 | 2.31× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,400.0 | 6,650.0 | 2.32× faster |
| split | 3 elements | 3,669.5 | 1,584.5 | 2.32× faster |
| indices | 32 × 32 | 2,309.0 | 997.0 | 2.32× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,300.0 | 6,600.0 | 2.32× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,020.0 | 440.0 | 2.32× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,500.0 | 2,800.0 | 2.32× faster |
| linspace: retstep=True | 512 samples | 3,070.0 | 1,320.0 | 2.33× faster |
| count nonzero | 3 elements | 217.5 | 93.5 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 700.0 | 300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 700.0 | 300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 700.0 | 300.0 | 2.33× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,900.0 | 2,100.0 | 2.33× faster |
| bool | scalar 1,024 | 181.0 | 77.5 | 2.34× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 14,950.0 | 6,400.0 | 2.34× faster |
| transpose | 16 × 64 | 285.0 | 122.0 | 2.34× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,000.0 | 6,400.0 | 2.34× faster |
| Array method: all | 1,024 elements | 1,126.6 | 480.5 | 2.34× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,350.0 | 1,000.0 | 2.35× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,000.0 | 1,700.0 | 2.35× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 400.0 | 170.0 | 2.35× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,200.0 | 3,900.0 | 2.36× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,100.0 | 6,400.0 | 2.36× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,100.0 | 6,400.0 | 2.36× faster |
| arcsinh | 1,024 elements | 6,734.5 | 2,853.0 | 2.36× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,500.0 | 5,285.0 | 2.37× faster |
| variable-count repeat | 8 elements, float64, reversed | 950.0 | 400.0 | 2.38× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 950.0 | 400.0 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 950.0 | 400.0 | 2.38× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,900.0 | 799.9 | 2.38× faster |
| bool | scalar 3 | 184.5 | 77.5 | 2.38× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| Output reuse: round | 8 × 3, float64 | 620.0 | 260.0 | 2.38× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,900.0 | 2,050.0 | 2.39× faster |
| unravel index | 3 elements | 513.5 | 214.5 | 2.39× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,600.0 | 6,500.0 | 2.40× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 650.0 | 270.0 | 2.41× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,350.0 | 560.0 | 2.41× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,100.0 | 1,700.0 | 2.41× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,700.0 | 6,500.0 | 2.42× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,350.0 | 1,800.0 | 2.42× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,900.0 | 1,200.0 | 2.42× faster |
| isclose | 1,024 elements | 10,679.0 | 4,418.0 | 2.42× faster |
| Output reuse: sum | 512 × 3, float64 | 4,045.0 | 1,670.0 | 2.42× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,150.0 | 1,300.0 | 2.42× faster |
| fliplr | 3 elements | 262.0 | 108.0 | 2.43× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 700.0 | 2.43× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 700.0 | 2.43× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,700.0 | 700.0 | 2.43× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,300.0 | 6,300.0 | 2.43× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,300.0 | 6,300.0 | 2.43× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,600.0 | 6,400.0 | 2.44× faster |
| Output reuse: fmin | 8 × 3, float64 | 390.0 | 160.0 | 2.44× faster |
| Output reuse: remainder | 8 × 3, float64 | 610.0 | 250.0 | 2.44× faster |
| linspace: dtype=bool | 512 samples | 3,760.0 | 1,540.0 | 2.44× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,100.0 | 450.0 | 2.44× faster |
| sqrt | 3 elements | 229.3 | 93.7 | 2.45× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,300.0 | 6,250.0 | 2.45× faster |
| Arguments: index range | 512 × 3, float64 | 17,120.0 | 6,980.0 | 2.45× faster |
| frombuffer.offset | 1,024 elements | 325.0 | 132.5 | 2.45× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,700.0 | 6,400.0 | 2.45× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 650.0 | 2.46× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,600.0 | 650.0 | 2.46× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 1,500.0 | 2.47× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 1,500.0 | 2.47× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 370.0 | 150.0 | 2.47× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,300.0 | 6,200.0 | 2.47× faster |
| 3D vector absolute value | pre-existing rows | 237.8 | 96.3 | 2.47× faster |
| absolute | 3 elements | 238.8 | 96.6 | 2.47× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 570.0 | 230.0 | 2.48× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,450.0 | 2,600.0 | 2.48× faster |
| nonzero | 3 elements | 390.5 | 157.0 | 2.49× faster |
| fliplr | 1,024 elements | 270.0 | 108.5 | 2.49× faster |
| frombuffer.offset | 3 elements | 329.0 | 132.0 | 2.49× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,320.0 | 930.0 | 2.49× faster |
| integer operator.positive | 1,024 elements, int64 | 447.6 | 179.3 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 999.9 | 400.0 | 2.50× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 500.0 | 200.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| in-place bitwise and | 3 elements | 500.0 | 200.0 | 2.50× faster |
| in-place bitwise or | 3 elements | 500.0 | 200.0 | 2.50× faster |
| in-place left shift | 3 elements | 500.0 | 200.0 | 2.50× faster |
| in-place right shift | 3 elements | 500.0 | 200.0 | 2.50× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 400.0 | 160.0 | 2.50× faster |
| Output reuse: fmax | 8 × 3, float64 | 400.0 | 160.0 | 2.50× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,230.0 | 2,890.0 | 2.50× faster |
| abs | 3 elements | 241.7 | 96.6 | 2.50× faster |
| 2D vector absolute value | pre-existing rows | 240.7 | 96.1 | 2.50× faster |
| negative | 3 elements | 236.1 | 94.2 | 2.51× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,400.0 | 1,350.0 | 2.52× faster |
| column stack | 1,024 elements | 2,303.0 | 910.5 | 2.53× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,530.0 | 1,000.0 | 2.53× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 750.0 | 2.53× faster |
| linspace: dtype=int64 | 512 samples | 4,100.0 | 1,610.0 | 2.55× faster |
| remainder | 1,024 elements | 7,527.1 | 2,944.7 | 2.56× faster |
| mod | 1,024 elements | 7,546.6 | 2,947.0 | 2.56× faster |
| Output reuse: equal | 8 × 3, float64 | 410.0 | 160.0 | 2.56× faster |
| sum method: out | 8 × 4 × 3, float64 | 950.0 | 370.0 | 2.57× faster |
| take | 1,024 elements | 2,486.5 | 967.5 | 2.57× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 700.0 | 2.57× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 350.0 | 2.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 350.0 | 2.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 350.0 | 2.57× faster |
| 2D vector unary plus | pre-existing rows | 245.6 | 95.4 | 2.57× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 9,810.0 | 3,810.0 | 2.57× faster |
| logical or | 1,024 elements | 1,010.9 | 392.6 | 2.57× faster |
| Array method: max | 3 elements | 392.1 | 152.0 | 2.58× faster |
| integer operator.invert | 3 elements, int64 | 247.6 | 95.6 | 2.59× faster |
| logical xor | 1,024 elements | 924.9 | 356.0 | 2.60× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,500.0 | 2,500.0 | 2.60× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,500.0 | 2,500.0 | 2.60× faster |
| Output reuse: copysign | 8 × 3, float64 | 390.0 | 150.0 | 2.60× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,000.0 | 2,300.0 | 2.61× faster |
| integer operator.positive | 3 elements, int64 | 250.2 | 95.8 | 2.61× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,400.0 | 1,300.0 | 2.62× faster |
| linspace: array endpoints, axis=1 | 512 samples | 11,850.0 | 4,530.0 | 2.62× faster |
| Array method: min | 3 elements | 393.0 | 150.1 | 2.62× faster |
| 3D vector unary plus | pre-existing rows | 250.4 | 95.5 | 2.62× faster |
| integer operator.negative | 3 elements, int64 | 252.8 | 96.3 | 2.63× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,840.0 | 700.0 | 2.63× faster |
| array equiv | 3 elements | 1,058.0 | 402.5 | 2.63× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 4,600.0 | 2.63× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,450.0 | 2,450.0 | 2.63× faster |
| intp | scalar 3 | 197.5 | 75.0 | 2.63× faster |
| Array protocol: iter | 1,024 int64 elements | 19,431.0 | 7,356.6 | 2.64× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,100.0 | 4,200.0 | 2.64× faster |
| Output reuse: greater | 8 × 3, float64 | 410.0 | 155.0 | 2.65× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,670.5 | 7,417.4 | 2.65× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,450.0 | 1,300.0 | 2.65× faster |
| reshape | 1,024 elements | 450.0 | 169.5 | 2.65× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 800.0 | 300.0 | 2.67× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,400.0 | 900.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 900.0 | 2.67× faster |
| in-place power | 1,024 elements | 800.0 | 300.0 | 2.67× faster |
| Output reuse: maximum | 8 × 3, float64 | 400.0 | 150.0 | 2.67× faster |
| Output reuse: minimum | 8 × 3, float64 | 400.0 | 150.0 | 2.67× faster |
| divmod | 3 elements | 569.7 | 213.2 | 2.67× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 4,150.0 | 2.67× faster |
| int64 | scalar 1,024 | 200.5 | 74.5 | 2.69× faster |
| Arguments: tobytes order | 512 × 3, float64 | 970.0 | 360.0 | 2.69× faster |
| integer operator.absolute | 3 elements, int64 | 251.2 | 93.1 | 2.70× faster |
| integer divide | 1,024 elements, int64 | 1,708.2 | 633.0 | 2.70× faster |
| integer true divide | 1,024 elements, int64 | 1,703.5 | 630.4 | 2.70× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,300.0 | 4,550.0 | 2.70× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,000.0 | 4,050.0 | 2.72× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 501.1 | 183.9 | 2.72× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,000.0 | 2,200.0 | 2.73× faster |
| Output reuse: less | 8 × 3, float64 | 410.0 | 150.0 | 2.73× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,330.0 | 4,870.0 | 2.74× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,850.0 | 2,500.0 | 2.74× faster |
| empty like | 1,024 elements | 327.5 | 119.5 | 2.74× faster |
| array equiv | 1,024 elements | 1,483.5 | 540.0 | 2.75× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 800.0 | 2.75× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,050.0 | 2,200.0 | 2.75× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,600.0 | 2,400.0 | 2.75× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,100.0 | 400.0 | 2.75× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 550.0 | 200.0 | 2.75× faster |
| Arguments: reshape copy | 512 × 3, float64 | 990.0 | 360.0 | 2.75× faster |
| Arguments: index range | 8 × 3, float64 | 1,240.0 | 450.0 | 2.76× faster |
| int64 | scalar 3 | 207.0 | 75.0 | 2.76× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,800.0 | 2,100.0 | 2.76× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 506.9 | 183.5 | 2.76× faster |
| array equal | 3 elements | 908.0 | 328.0 | 2.77× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,300.0 | 2.77× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 720.0 | 260.0 | 2.77× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,100.0 | 2,200.0 | 2.77× faster |
| intp | scalar 1,024 | 208.0 | 75.0 | 2.77× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,400.0 | 2,300.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,950.0 | 700.0 | 2.79× faster |
| diag | 32 elements | 985.0 | 353.5 | 2.79× faster |
| Array method: sum | 1,024 elements | 581.0 | 208.2 | 2.79× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 514.1 | 184.2 | 2.79× faster |
| matmul | 1,024 elements | 905.2 | 324.2 | 2.79× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,200.0 | 1,500.0 | 2.80× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 11,500.0 | 4,100.0 | 2.80× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 515.7 | 183.5 | 2.81× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,700.0 | 3,800.0 | 2.82× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,723.5 | 610.9 | 2.82× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,400.0 | 850.0 | 2.82× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 526.5 | 186.3 | 2.83× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,500.0 | 2,300.0 | 2.83× faster |
| linspace: endpoint=False | 512 samples | 2,860.0 | 1,010.0 | 2.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,800.0 | 2,400.0 | 2.83× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 850.0 | 300.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 850.0 | 300.0 | 2.83× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 850.0 | 300.0 | 2.83× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 850.0 | 300.0 | 2.83× faster |
| Output reuse: var | 512 × 3, float64 | 13,165.0 | 4,640.0 | 2.84× faster |
| Output reuse: clip | 8 × 3, float64 | 1,250.0 | 440.0 | 2.84× faster |
| reshape | 3 elements | 442.0 | 155.5 | 2.84× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 257.5 | 90.5 | 2.85× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,700.0 | 2,000.0 | 2.85× faster |
| squared distance | 1,024 elements | 1,360.6 | 477.3 | 2.85× faster |
| unravel index | 1,024 elements | 1,970.0 | 690.5 | 2.85× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,700.0 | 3,750.0 | 2.85× faster |
| Array method: prod | 3 elements | 479.5 | 168.0 | 2.85× faster |
| allclose | 1,024 elements | 12,083.0 | 4,230.0 | 2.86× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,060.0 | 370.0 | 2.86× faster |
| 2D vector addition | indexed row, tuple as left operand | 517.9 | 180.7 | 2.87× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 538.8 | 187.9 | 2.87× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,600.0 | 2,300.0 | 2.87× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 508.0 | 176.8 | 2.87× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,900.0 | 2,400.0 | 2.88× faster |
| where(condition): 2d | 512 × 2 | 4,255.0 | 1,480.0 | 2.88× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 920.0 | 320.0 | 2.88× faster |
| 2D vector addition | indexed row, tuple as right operand | 522.4 | 181.4 | 2.88× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 537.8 | 186.7 | 2.88× faster |
| Array method: any | 3 elements | 726.0 | 252.0 | 2.88× faster |
| diag | 3 elements | 741.0 | 256.5 | 2.89× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 536.4 | 185.5 | 2.89× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 502.9 | 173.8 | 2.89× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 15,000.0 | 5,150.0 | 2.91× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,000.0 | 2,400.0 | 2.92× faster |
| array equal | 1,024 elements | 1,333.0 | 456.0 | 2.92× faster |
| sort | 3 elements, non-monotonic | 579.0 | 198.0 | 2.92× faster |
| Output reuse: not equal | 8 × 3, float64 | 410.0 | 140.0 | 2.93× faster |
| Output reuse: less equal | 8 × 3, float64 | 410.0 | 140.0 | 2.93× faster |
| Output reuse: greater equal | 8 × 3, float64 | 410.0 | 140.0 | 2.93× faster |
| vstack | 1,024 elements | 1,869.0 | 637.0 | 2.93× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,000.0 | 1,700.0 | 2.94× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,000.0 | 1,700.0 | 2.94× faster |
| 2D vector negation | pre-existing rows | 253.9 | 86.2 | 2.95× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,650.0 | 560.0 | 2.95× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,900.0 | 2,000.0 | 2.95× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,900.0 | 2,000.0 | 2.95× faster |
| clip | 1,024 elements | 1,925.1 | 651.6 | 2.95× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,500.0 | 2,200.0 | 2.95× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,210.0 | 4,470.0 | 2.96× faster |
| 3D vector addition | indexed row, tuple as right operand | 540.9 | 183.0 | 2.96× faster |
| Arguments: var correction | 512 × 3, float64 | 13,245.0 | 4,480.0 | 2.96× faster |
| 3D vector negation | pre-existing rows | 257.9 | 87.1 | 2.96× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,370.0 | 4,500.0 | 2.97× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,490.0 | 500.0 | 2.98× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,580.0 | 530.0 | 2.98× faster |
| Arguments: index tuple | 512 × 3, float64 | 925.0 | 310.0 | 2.98× faster |
| eye | 2 × 2 | 728.5 | 244.0 | 2.99× faster |
| sort | 1,024 elements, non-monotonic, repeated | 11,507.0 | 3,853.5 | 2.99× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,240.0 | 750.0 | 2.99× faster |
| Array method: astype | 1,024 elements | 634.1 | 212.1 | 2.99× faster |
| eye | 32 × 32 | 1,055.0 | 352.5 | 2.99× faster |
| variable-count repeat | 8 elements, float64, contiguous | 900.0 | 300.0 | 3.00× faster |
| variable-count repeat | 8 elements, int64, contiguous | 900.0 | 300.0 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 600.0 | 200.0 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 600.0 | 200.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,200.0 | 1,400.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 800.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 600.0 | 200.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 600.0 | 200.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 600.0 | 200.0 | 3.00× faster |
| random.rand | 3 elements | 389.5 | 129.5 | 3.01× faster |
| matmul | 3 elements | 469.9 | 156.1 | 3.01× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 539.4 | 178.6 | 3.02× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,050.0 | 1,340.0 | 3.02× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 531.2 | 175.7 | 3.02× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,360.0 | 780.0 | 3.03× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 413.2 | 135.5 | 3.05× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,830.0 | 600.0 | 3.05× faster |
| random.rand | 1,024 elements | 3,797.5 | 1,245.0 | 3.05× faster |
| 3D vector addition | indexed row, tuple as left operand | 560.0 | 183.5 | 3.05× faster |
| Output reuse: std | 512 × 3, float64 | 13,725.0 | 4,480.0 | 3.06× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,600.0 | 1,500.0 | 3.07× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,900.0 | 2,250.0 | 3.07× faster |
| Arguments: index tuple | 8 × 3, float64 | 920.0 | 300.0 | 3.07× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 445.0 | 145.0 | 3.07× faster |
| 2D vector subtraction | existing row, tuple as left operand | 425.0 | 137.9 | 3.08× faster |
| column stack | 3 elements | 1,299.5 | 421.5 | 3.08× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,850.0 | 600.0 | 3.08× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,100.0 | 3.09× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,290.0 | 740.0 | 3.09× faster |
| trace | 32 × 32 | 712.0 | 230.0 | 3.10× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,100.0 | 1,000.0 | 3.10× faster |
| diff | 1,024 elements | 1,571.0 | 506.5 | 3.10× faster |
| 2D vector subtraction | existing row, tuple as right operand | 426.0 | 137.2 | 3.10× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,900.0 | 1,900.0 | 3.11× faster |
| isneginf | 1,024 elements | 1,302.0 | 418.5 | 3.11× faster |
| 2D vector addition | existing row, tuple as left operand | 418.8 | 134.1 | 3.12× faster |
| Arguments: take clip | 512 × 3, float64 | 3,690.0 | 1,180.0 | 3.13× faster |
| 2D vector addition | existing row, tuple as right operand | 421.5 | 134.6 | 3.13× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,700.0 | 1,500.0 | 3.13× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,900.0 | 2,200.0 | 3.14× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 424.8 | 135.4 | 3.14× faster |
| operator.matmul | 1,024 elements | 900.5 | 287.0 | 3.14× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 417.1 | 132.5 | 3.15× faster |
| 3D vector subtraction | existing row, tuple as right operand | 439.5 | 138.9 | 3.16× faster |
| variable-count repeat | 8 elements, int64, reversed | 950.0 | 300.0 | 3.17× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,690.0 | 1,480.0 | 3.17× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,000.0 | 2,200.0 | 3.18× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,000.0 | 2,200.0 | 3.18× faster |
| Arguments: reshape copy | 8 × 3, float64 | 700.0 | 220.0 | 3.18× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,560.0 | 490.0 | 3.18× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,820.0 | 4,320.0 | 3.20× faster |
| Output reuse: positive | 512 × 3, float64 | 800.0 | 250.0 | 3.20× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,100.0 | 1,900.0 | 3.21× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 14,800.0 | 4,600.0 | 3.22× faster |
| vstack | 3 elements | 1,390.0 | 432.0 | 3.22× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,970.0 | 4,335.0 | 3.22× faster |
| 3D vector addition | existing row, tuple as left operand | 442.4 | 136.8 | 3.23× faster |
| Arguments: std correction | 512 × 3, float64 | 13,975.0 | 4,320.0 | 3.23× faster |
| diff | 3 elements | 1,279.5 | 395.5 | 3.24× faster |
| positive | 1,024 elements | 647.4 | 199.7 | 3.24× faster |
| 3D vector addition | existing row, tuple as right operand | 442.2 | 136.1 | 3.25× faster |
| Arguments: searchsorted right | 8 elements | 650.0 | 200.0 | 3.25× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 442.7 | 136.2 | 3.25× faster |
| 3D vector subtraction | existing row, tuple as left operand | 451.2 | 138.7 | 3.25× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,375.0 | 730.0 | 3.25× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,430.0 | 1,360.0 | 3.26× faster |
| trace | 1 × 3 | 704.0 | 216.0 | 3.26× faster |
| integer true divide | 3 elements, int64 | 527.4 | 161.8 | 3.26× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,240.0 | 380.0 | 3.26× faster |
| Array protocol: iter | 3 int64 elements | 388.0 | 118.9 | 3.26× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 450.4 | 137.7 | 3.27× faster |
| linalg.det | 32 × 32 | 6,387.0 | 1,942.7 | 3.29× faster |
| count nonzero | 1,024 elements | 577.5 | 174.5 | 3.31× faster |
| random.uniform | 1,024 elements | 4,612.5 | 1,391.0 | 3.32× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 419.7 | 126.3 | 3.32× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 448.8 | 134.8 | 3.33× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,865.0 | 560.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 450.0 | 3.33× faster |
| integer divide | 3 elements, int64 | 538.1 | 161.4 | 3.33× faster |
| broadcast arrays | 1,024 elements | 848.5 | 254.0 | 3.34× faster |
| broadcast arrays | 3 elements | 854.5 | 255.0 | 3.35× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,700.0 | 1,700.0 | 3.35× faster |
| determinant | 32 × 32 | 6,474.8 | 1,928.7 | 3.36× faster |
| rollaxis | 16 × 64 | 507.5 | 151.0 | 3.36× faster |
| cumprod | 1,024 elements | 4,293.2 | 1,272.2 | 3.37× faster |
| rollaxis | 1 × 3 | 507.5 | 150.0 | 3.38× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,760.0 | 520.0 | 3.38× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,760.0 | 520.0 | 3.38× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,000.0 | 3.40× faster |
| in-place mod | 1,024 elements | 1,700.0 | 500.0 | 3.40× faster |
| arccos | 1,024 elements | 4,379.7 | 1,286.1 | 3.41× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,800.0 | 1,700.0 | 3.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,100.0 | 1,200.0 | 3.42× faster |
| dot | 1,024 elements | 822.4 | 240.3 | 3.42× faster |
| Arguments: unique equal nan | 512 elements | 7,775.0 | 2,270.0 | 3.43× faster |
| meshgrid | two 32-element vectors | 6,989.5 | 2,036.0 | 3.43× faster |
| stack | 1,024 elements | 1,814.1 | 527.2 | 3.44× faster |
| integer operator.matmul | 3 elements, int64 | 463.9 | 134.7 | 3.44× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| inner | 1,024 elements | 958.5 | 278.0 | 3.45× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 440.8 | 127.8 | 3.45× faster |
| Output reuse: mean | 512 × 3, float64 | 5,260.0 | 1,520.0 | 3.46× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 13,500.0 | 3,900.0 | 3.46× faster |
| ravel multi index | 3 elements | 625.5 | 180.5 | 3.47× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 444.4 | 127.8 | 3.48× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,640.0 | 1,330.0 | 3.49× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 3,850.0 | 1,100.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 700.0 | 200.0 | 3.50× faster |
| in-place bitwise and | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| in-place bitwise xor | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| Output reuse: stack | 8 × 3, float64 | 1,610.0 | 460.0 | 3.50× faster |
| moveaxis | 1 × 3 | 1,674.5 | 477.5 | 3.51× faster |
| take | 3 elements | 625.0 | 178.0 | 3.51× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,970.0 | 1,130.0 | 3.51× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,690.0 | 480.0 | 3.52× faster |
| identity | 32 × 32 | 1,348.5 | 382.5 | 3.53× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,200.0 | 2,600.0 | 3.54× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,200.0 | 2,600.0 | 3.54× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 13,800.0 | 3,900.0 | 3.54× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,095.0 | 2,000.0 | 3.55× faster |
| Output reuse: argmax | 8 × 3, float64 | 640.0 | 180.0 | 3.56× faster |
| all | 1,024 elements | 1,560.3 | 438.3 | 3.56× faster |
| moveaxis | 16 × 64 | 1,702.5 | 478.0 | 3.56× faster |
| Output reuse: prod | 512 × 3, float64 | 3,850.0 | 1,080.0 | 3.56× faster |
| distance | 1,024 elements | 1,838.0 | 514.9 | 3.57× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,550.0 | 2,950.0 | 3.58× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,220.0 | 1,180.0 | 3.58× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,050.0 | 850.0 | 3.59× faster |
| Arguments: astype dtype | 512 × 3, float64 | 900.0 | 250.0 | 3.60× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,450.0 | 400.0 | 3.62× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,900.0 | 800.0 | 3.62× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 800.0 | 3.62× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,000.0 | 1,100.0 | 3.64× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,000.0 | 1,100.0 | 3.64× faster |
| flatnonzero | 3 elements | 771.0 | 212.0 | 3.64× faster |
| cross | 1,024 × 3 | 16,819.5 | 4,611.2 | 3.65× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,750.0 | 750.0 | 3.67× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| vecdot | 3 elements | 452.0 | 123.0 | 3.67× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 810.0 | 220.0 | 3.68× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,600.0 | 700.0 | 3.71× faster |
| Output reuse: take | 512 × 3, float64 | 3,460.0 | 930.0 | 3.72× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 2,600.0 | 3.73× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,120.0 | 300.0 | 3.73× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,120.0 | 300.0 | 3.73× faster |
| squared length | 1,024 elements | 861.5 | 230.1 | 3.74× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| in-place bitwise or | 1,024 elements | 750.0 | 200.0 | 3.75× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,540.0 | 410.0 | 3.76× faster |
| identity | 2 × 2 | 1,027.5 | 272.5 | 3.77× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,525.0 | 1,465.0 | 3.77× faster |
| Arguments: ones like shape | 8 × 3, float64 | 830.0 | 220.0 | 3.77× faster |
| Arguments: full like shape | 8 × 3, float64 | 830.0 | 220.0 | 3.77× faster |
| ix  | 3 elements | 1,473.5 | 390.5 | 3.77× faster |
| full like | 3 elements | 629.5 | 166.5 | 3.78× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,630.0 | 430.0 | 3.79× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,900.0 | 500.0 | 3.80× faster |
| argmax | 1,024 elements | 1,187.5 | 312.0 | 3.81× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 9,900.0 | 2,600.0 | 3.81× faster |
| where | 3 elements | 486.3 | 127.4 | 3.82× faster |
| integer operator.true divide | 3 elements, int64 | 542.8 | 142.0 | 3.82× faster |
| Output reuse: argmin | 8 × 3, float64 | 650.0 | 170.0 | 3.82× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,680.0 | 1,220.0 | 3.84× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,650.0 | 430.0 | 3.84× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 770.0 | 200.0 | 3.85× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 580.0 | 150.0 | 3.87× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,915.0 | 750.0 | 3.89× faster |
| broadcast shapes | 1,024 elements | 789.0 | 203.0 | 3.89× faster |
| broadcast to | 3 elements | 1,476.0 | 379.5 | 3.89× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,550.0 | 1,675.0 | 3.91× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,800.0 | 460.0 | 3.91× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,880.0 | 480.0 | 3.92× faster |
| rad2deg | 1,024 elements | 1,216.2 | 310.0 | 3.92× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,600.0 | 2,700.0 | 3.93× faster |
| degrees | 1,024 elements | 1,218.1 | 310.2 | 3.93× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,750.0 | 700.0 | 3.93× faster |
| broadcast to | 1,024 elements | 1,503.0 | 382.5 | 3.93× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,150.0 | 800.0 | 3.94× faster |
| operator.matmul | 3 elements | 467.5 | 118.5 | 3.95× faster |
| interp.unordered | 3 elements | 639.5 | 162.0 | 3.95× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,310.0 | 330.0 | 3.97× faster |
| full | 3 elements | 494.5 | 124.5 | 3.97× faster |
| Array protocol: repr | 1,024 int64 elements | 15,900.0 | 3,994.5 | 3.98× faster |
| broadcast shapes | 3 elements | 811.0 | 203.5 | 3.99× faster |
| interp.unordered | 1,024 elements | 42,480.5 | 10,656.0 | 3.99× faster |
| ptp | 1,024 elements | 1,585.5 | 396.5 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 799.9 | 200.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,400.0 | 350.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 350.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,200.0 | 550.0 | 4.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 350.0 | 4.00× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,600.0 | 400.0 | 4.00× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,120.0 | 530.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,400.0 | 350.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,600.0 | 400.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 800.0 | 200.0 | 4.00× faster |
| searchsorted | 3 elements | 590.5 | 147.5 | 4.00× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,330.0 | 1,330.0 | 4.01× faster |
| stack | 3 elements | 1,352.8 | 337.5 | 4.01× faster |
| unique: return index | 512 elements | 13,210.0 | 3,280.0 | 4.03× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,355.0 | 335.0 | 4.04× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,250.0 | 800.0 | 4.06× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,200.0 | 540.0 | 4.07× faster |
| repeat | 3 elements | 572.5 | 140.5 | 4.07× faster |
| isposinf | 1,024 elements | 1,687.0 | 413.0 | 4.08× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,440.0 | 1,330.0 | 4.09× faster |
| Array method: sum | 3 elements | 371.0 | 90.2 | 4.11× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,770.0 | 430.0 | 4.12× faster |
| around | 1,024 elements | 885.0 | 215.0 | 4.12× faster |
| Arguments: take wrap | 512 × 3, float64 | 4,735.0 | 1,150.0 | 4.12× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,650.0 | 400.0 | 4.12× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,115.0 | 270.0 | 4.13× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,500.0 | 600.0 | 4.17× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,100.0 | 500.0 | 4.20× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 500.0 | 4.20× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,950.0 | 700.0 | 4.21× faster |
| cumsum | 1,024 elements | 4,268.0 | 1,011.0 | 4.22× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,120.0 | 500.0 | 4.24× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,550.0 | 600.0 | 4.25× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,400.0 | 800.0 | 4.25× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 850.0 | 200.0 | 4.25× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,000.0 | 4,700.0 | 4.26× faster |
| Array method: mean | 1,024 elements | 1,568.5 | 368.5 | 4.26× faster |
| Array method: all | 3 elements | 639.9 | 149.5 | 4.28× faster |
| ix  | 1,024 elements | 1,469.0 | 342.8 | 4.29× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 699.9 | 4.29× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,780.0 | 410.0 | 4.34× faster |
| interp | 3 elements | 658.0 | 151.5 | 4.34× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 20,300.0 | 4,650.0 | 4.37× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,750.0 | 400.0 | 4.38× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,750.0 | 400.0 | 4.38× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| Array protocol: contains | 1,024 int64 elements | 1,135.1 | 259.2 | 4.38× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,380.0 | 770.0 | 4.39× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,200.0 | 500.0 | 4.40× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,650.0 | 600.0 | 4.42× faster |
| expand dims | 1,024 elements | 1,022.5 | 231.5 | 4.42× faster |
| expand dims | 3 elements | 1,023.5 | 231.5 | 4.42× faster |
| round | 1,024 elements | 824.0 | 186.3 | 4.42× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D vector cross product | pre-existing rows | 313.3 | 70.7 | 4.43× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,550.0 | 800.0 | 4.44× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 31,115.0 | 6,960.0 | 4.47× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,360.0 | 750.0 | 4.48× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 400.0 | 4.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 400.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,150.0 | 700.0 | 4.50× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,800.0 | 400.0 | 4.50× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,700.0 | 600.0 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 900.0 | 200.0 | 4.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 350.0 | 4.57× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 700.0 | 4.57× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 31,460.0 | 6,860.0 | 4.59× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,300.0 | 500.0 | 4.60× faster |
| nansum | 1,024 elements, finite/NaN | 4,432.0 | 956.5 | 4.63× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,530.0 | 330.0 | 4.64× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,440.0 | 310.0 | 4.65× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,235.0 | 480.0 | 4.66× faster |
| argmin | 3 elements | 671.0 | 144.0 | 4.66× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,310.0 | 710.0 | 4.66× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,570.0 | 550.0 | 4.67× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,570.0 | 550.0 | 4.67× faster |
| argmax | 3 elements | 672.0 | 143.0 | 4.70× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 27,825.0 | 5,915.0 | 4.70× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,460.0 | 310.0 | 4.71× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| hstack | 1,024 elements | 1,532.8 | 324.9 | 4.72× faster |
| ravel multi index | 1,024 elements | 3,685.0 | 777.0 | 4.74× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,520.0 | 320.0 | 4.75× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,900.0 | 400.0 | 4.75× faster |
| std | 1,024 elements | 5,932.5 | 1,238.5 | 4.79× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,925.0 | 610.0 | 4.80× faster |
| inner | 3 elements | 528.0 | 110.0 | 4.80× faster |
| Array method: any | 1,024 elements | 1,212.0 | 252.5 | 4.80× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,940.0 | 2,070.0 | 4.80× faster |
| fabs | 1,024 elements | 1,550.0 | 321.5 | 4.82× faster |
| around | 3 elements | 665.5 | 138.0 | 4.82× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,450.0 | 300.0 | 4.83× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,580.0 | 5,910.0 | 4.84× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,700.0 | 350.0 | 4.86× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,940.0 | 2,040.0 | 4.87× faster |
| Output reuse: amax | 8 × 3, float64 | 1,285.0 | 260.0 | 4.94× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 13,850.0 | 2,800.0 | 4.95× faster |
| meshgrid | two 3-element vectors | 6,384.5 | 1,289.0 | 4.95× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,900.0 | 2,800.0 | 4.96× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,640.0 | 330.0 | 4.97× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,130.0 | 5,030.0 | 5.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 14,000.0 | 2,800.0 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,500.0 | 500.0 | 5.00× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,500.0 | 1,100.0 | 5.00× faster |
| in-place bitwise xor | 3 elements | 500.0 | 100.0 | 5.00× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,220.0 | 5,020.0 | 5.02× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 13,900.0 | 2,750.0 | 5.05× faster |
| amin | 1,024 elements | 988.3 | 195.5 | 5.06× faster |
| sum | 1,024 elements | 1,103.2 | 217.9 | 5.06× faster |
| zeros like | 1,024 elements | 861.1 | 169.3 | 5.09× faster |
| amax | 1,024 elements | 996.3 | 195.7 | 5.09× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,550.0 | 500.0 | 5.10× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 350.0 | 5.14× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,400.0 | 2,800.0 | 5.14× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,900.0 | 2,700.0 | 5.15× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,510.0 | 1,070.0 | 5.15× faster |
| Output reuse: amin | 8 × 3, float64 | 1,290.0 | 250.0 | 5.16× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,890.0 | 560.0 | 5.16× faster |
| argsort | 3 elements, non-monotonic | 790.0 | 153.0 | 5.16× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 14,500.0 | 2,800.0 | 5.18× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,500.0 | 2,800.0 | 5.18× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 14,500.0 | 2,800.0 | 5.18× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,845.0 | 4,990.0 | 5.18× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,390.0 | 460.0 | 5.20× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 25,925.0 | 4,970.0 | 5.22× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 14,100.0 | 2,700.0 | 5.22× faster |
| Output reuse: logical and | 8 × 3, float64 | 940.0 | 180.0 | 5.22× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,400.0 | 2,750.0 | 5.24× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,585.0 | 5,060.0 | 5.25× faster |
| Array method: mean | 3 elements | 1,323.5 | 251.0 | 5.27× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 14,800.0 | 2,800.0 | 5.29× faster |
| zeros like: dtype=int | 512 elements | 900.0 | 170.0 | 5.29× faster |
| zeros like: dtype=float | 512 elements | 900.0 | 170.0 | 5.29× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,300.0 | 1,000.0 | 5.30× faster |
| nonzero | 1,024 elements | 2,986.5 | 560.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| array | 1,024 elements | 20,980.5 | 3,914.5 | 5.36× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 27,070.0 | 5,050.0 | 5.36× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,940.0 | 5,020.0 | 5.37× faster |
| zeros like: dtype=bool | 8 elements | 755.0 | 140.0 | 5.39× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,190.0 | 5,000.0 | 5.44× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,235.0 | 410.0 | 5.45× faster |
| dot | 3 elements | 392.2 | 71.7 | 5.47× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,200.0 | 400.0 | 5.50× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,200.0 | 400.0 | 5.50× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,200.0 | 400.0 | 5.50× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,500.0 | 1,000.0 | 5.50× faster |
| in-place mod | 3 elements | 550.0 | 100.0 | 5.50× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,230.0 | 405.0 | 5.51× faster |
| Output reuse: radians | 512 × 3, float64 | 1,660.0 | 300.0 | 5.53× faster |
| flatnonzero | 1,024 elements | 3,402.5 | 612.0 | 5.56× faster |
| 3D vector dot product | pre-existing rows | 401.9 | 72.1 | 5.57× faster |
| round | 3 elements | 597.1 | 107.1 | 5.58× faster |
| argwhere | 1,024 elements | 4,002.7 | 711.0 | 5.63× faster |
| 2D vector dot product | pre-existing rows | 398.1 | 70.4 | 5.65× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,280.0 | 580.0 | 5.66× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,700.0 | 300.0 | 5.67× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,400.0 | 600.0 | 5.67× faster |
| ones like | 3 elements | 751.0 | 131.0 | 5.73× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,450.0 | 600.0 | 5.75× faster |
| Output reuse: logical xor | 8 × 3, float64 | 920.0 | 160.0 | 5.75× faster |
| deg2rad | 1,024 elements | 1,212.0 | 210.4 | 5.76× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,535.0 | 440.0 | 5.76× faster |
| radians | 1,024 elements | 1,209.7 | 209.8 | 5.77× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 900.0 | 5.78× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,450.0 | 250.0 | 5.80× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,900.0 | 499.9 | 5.80× faster |
| argmin | 1,024 elements | 1,218.5 | 209.0 | 5.83× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,750.0 | 300.0 | 5.83× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,250.0 | 900.0 | 5.83× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,500.0 | 600.0 | 5.83× faster |
| zeros like: dtype=int | 8 elements | 760.0 | 130.0 | 5.85× faster |
| zeros like: dtype=float | 8 elements | 760.0 | 130.0 | 5.85× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,575.0 | 440.0 | 5.85× faster |
| zeros like: dtype=bool | 512 elements | 820.0 | 140.0 | 5.86× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 900.0 | 5.89× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,300.0 | 900.0 | 5.89× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,600.0 | 950.0 | 5.89× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,350.0 | 900.0 | 5.94× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 300.0 | 6.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 250.0 | 6.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 300.0 | 6.00× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,000.0 | 1,000.0 | 6.00× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,080.0 | 180.0 | 6.00× faster |
| Output reuse: sum | 8 × 3, float64 | 1,170.0 | 195.0 | 6.00× faster |
| Output reuse: prod | 8 × 3, float64 | 1,140.0 | 190.0 | 6.00× faster |
| searchsorted | 1,024 elements | 9,547.5 | 1,589.0 | 6.01× faster |
| Output reuse: logical or | 8 × 3, float64 | 970.0 | 160.0 | 6.06× faster |
| ones | 3 elements | 531.2 | 87.1 | 6.10× faster |
| Arguments: interp period | 8 elements | 5,805.0 | 950.0 | 6.11× faster |
| unique: return index, return counts, return inverse | 512 elements | 21,095.0 | 3,430.0 | 6.15× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,550.0 | 250.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| diagflat | 32 elements | 2,551.0 | 409.5 | 6.23× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,060.0 | 170.0 | 6.24× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,500.0 | 400.0 | 6.25× faster |
| ptp | 3 elements | 1,367.0 | 217.5 | 6.29× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,450.0 | 230.0 | 6.30× faster |
| Arguments: unique options | 512 elements | 20,750.0 | 3,290.0 | 6.31× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 300.0 | 6.33× faster |
| cumsum | 3 elements | 872.5 | 137.5 | 6.35× faster |
| random.randint | 1,024 elements | 8,222.0 | 1,294.0 | 6.35× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,710.0 | 420.0 | 6.45× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,950.0 | 300.0 | 6.50× faster |
| unique: return index | 8 elements | 2,730.0 | 420.0 | 6.50× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,600.0 | 400.0 | 6.50× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,820.0 | 280.0 | 6.50× faster |
| isneginf | 3 elements | 843.0 | 128.5 | 6.56× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 500.0 | 6.60× faster |
| Output reuse: all | 8 × 3, float64 | 1,190.0 | 180.0 | 6.61× faster |
| Output reuse: isneginf | 8 × 3, float64 | 860.0 | 130.0 | 6.62× faster |
| prod | 3 elements | 891.0 | 134.5 | 6.62× faster |
| mean | 1,024 elements | 1,831.0 | 275.0 | 6.66× faster |
| random.uniform | 3 elements | 1,127.5 | 169.0 | 6.67× faster |
| tile | 1,024 elements | 2,163.0 | 320.5 | 6.75× faster |
| linspace: dtype=int64 | 8 samples | 3,215.0 | 475.0 | 6.77× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,095.0 | 160.0 | 6.84× faster |
| outer | 3 elements | 1,249.0 | 182.0 | 6.86× faster |
| hstack | 3 elements | 962.2 | 139.6 | 6.89× faster |
| interp.periodic | 3 elements | 5,590.0 | 810.5 | 6.90× faster |
| Output reuse: any | 512 × 3, float64 | 4,295.0 | 620.0 | 6.93× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,580.0 | 370.0 | 6.97× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 13,876.5 | 1,988.5 | 6.98× faster |
| any | 3 elements | 1,190.0 | 170.5 | 6.98× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| clip | 3 elements | 1,190.4 | 169.8 | 7.01× faster |
| 3D vector squared length | pre-existing rows | 434.8 | 62.0 | 7.01× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,540.0 | 360.0 | 7.06× faster |
| squared length | 3 elements | 437.4 | 61.9 | 7.07× faster |
| 2D vector squared length | pre-existing rows | 429.2 | 60.6 | 7.08× faster |
| Output reuse: any | 8 × 3, float64 | 1,205.0 | 170.0 | 7.09× faster |
| zeros like | 3 elements | 685.7 | 95.8 | 7.16× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,010.0 | 140.0 | 7.21× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,230.0 | 170.0 | 7.24× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,765.0 | 1,720.0 | 7.42× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,200.0 | 700.0 | 7.43× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| diagflat | 3 elements | 2,345.0 | 311.0 | 7.54× faster |
| cumprod | 3 elements | 804.4 | 106.6 | 7.55× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,300.0 | 700.0 | 7.57× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,505.0 | 1,650.0 | 7.58× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,435.0 | 1,640.0 | 7.58× faster |
| linspace: dtype=float64 | 8 samples | 2,825.0 | 370.0 | 7.64× faster |
| indices | 2 × 2 | 1,520.0 | 197.5 | 7.70× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,500.0 | 450.0 | 7.78× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,270.0 | 160.0 | 7.94× faster |
| amin | 3 elements | 857.5 | 107.7 | 7.96× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 200.0 | 8.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 200.0 | 8.00× faster |
| amax | 3 elements | 859.3 | 107.1 | 8.02× faster |
| linspace: dtype=bool | 8 samples | 2,980.0 | 370.0 | 8.05× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,210.0 | 150.0 | 8.07× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,110.0 | 260.0 | 8.12× faster |
| Arguments: index memoryview | 8 × 3, float64 | 975.0 | 120.0 | 8.12× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,060.0 | 130.0 | 8.15× faster |
| roll | 1,024 elements | 4,032.0 | 475.0 | 8.49× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,550.0 | 300.0 | 8.50× faster |
| isposinf | 3 elements | 1,067.0 | 125.5 | 8.50× faster |
| linspace: endpoint=False | 8 samples | 2,390.0 | 280.0 | 8.54× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,730.0 | 200.0 | 8.65× faster |
| sum | 3 elements | 869.9 | 100.2 | 8.68× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,740.0 | 200.0 | 8.70× faster |
| linspace: retstep=True | 8 samples | 2,590.0 | 290.0 | 8.93× faster |
| 3D vector squared distance | pre-existing rows | 677.6 | 75.2 | 9.01× faster |
| squared distance | 3 elements | 681.5 | 74.9 | 9.10× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,400.0 | 700.0 | 9.14× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,400.0 | 700.0 | 9.14× faster |
| linspace | 1,024 elements | 3,219.7 | 351.1 | 9.17× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,450.0 | 700.0 | 9.21× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 400.0 | 9.25× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,960.0 | 860.0 | 9.26× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,500.0 | 700.0 | 9.29× faster |
| 2D vector squared distance | pre-existing rows | 674.4 | 72.4 | 9.31× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,800.0 | 400.0 | 9.50× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,200.0 | 230.0 | 9.57× faster |
| 3D vector distance | pre-existing rows | 1,091.7 | 113.8 | 9.59× faster |
| any | 1,024 elements | 1,638.5 | 170.0 | 9.64× faster |
| nansum | 3 elements, finite/NaN | 2,281.0 | 236.5 | 9.64× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,225.0 | 230.0 | 9.67× faster |
| 2D vector distance | pre-existing rows | 1,089.1 | 111.7 | 9.75× faster |
| 3D vector length (norm) | pre-existing rows | 779.5 | 79.6 | 9.79× faster |
| distance | 3 elements | 1,103.1 | 112.6 | 9.80× faster |
| Output reuse: all | 512 × 3, float64 | 4,610.0 | 470.0 | 9.81× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,900.0 | 700.0 | 9.86× faster |
| all | 3 elements | 1,057.3 | 106.6 | 9.92× faster |
| linalg.norm | 3 elements | 784.7 | 79.1 | 9.92× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,000.0 | 700.0 | 10.00× faster |
| 2D vector length (norm) | pre-existing rows | 782.5 | 77.6 | 10.08× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,840.0 | 180.0 | 10.22× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,740.0 | 170.0 | 10.24× faster |
| random.randint | 3 elements | 2,348.0 | 229.0 | 10.25× faster |
| mean | 3 elements | 1,584.5 | 154.5 | 10.26× faster |
| outer | 1,024 elements | 25,308.5 | 2,460.5 | 10.29× faster |
| determinant | 3 × 3 | 1,415.3 | 137.0 | 10.33× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 13,420.0 | 1,290.0 | 10.40× faster |
| linalg.det | 3 × 3 | 1,445.9 | 136.5 | 10.59× faster |
| Output reuse: mean | 8 × 3, float64 | 2,210.0 | 200.0 | 11.05× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,850.0 | 600.0 | 11.42× faster |
| tile | 3 elements | 1,650.0 | 144.5 | 11.42× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,000.0 | 600.0 | 11.67× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,550.0 | 130.0 | 11.92× faster |
| unique: return counts | 8 elements | 4,800.0 | 390.0 | 12.31× faster |
| Output reuse: var | 8 × 3, float64 | 5,200.0 | 410.0 | 12.68× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,550.0 | 200.0 | 12.75× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,400.0 | 500.0 | 12.80× faster |
| argwhere | 3 elements | 1,337.7 | 104.3 | 12.83× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,450.0 | 500.0 | 12.90× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,450.0 | 500.0 | 12.90× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,550.0 | 500.0 | 13.10× faster |
| Output reuse: std | 8 × 3, float64 | 5,520.0 | 420.0 | 13.14× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,970.0 | 2,120.0 | 13.19× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,600.0 | 500.0 | 13.20× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 28,070.0 | 2,120.0 | 13.24× faster |
| nanmax | 3 elements, finite/NaN | 1,605.5 | 121.0 | 13.27× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,660.0 | 200.0 | 13.30× faster |
| normalize | 3 elements | 1,221.7 | 91.6 | 13.34× faster |
| roll | 3 elements | 3,548.5 | 264.5 | 13.42× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,885.0 | 140.0 | 13.46× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 28,350.0 | 2,090.0 | 13.56× faster |
| mean function: out | 512 × 4 × 3, float64 | 28,305.0 | 2,080.0 | 13.61× faster |
| 3D vector normalization | pre-existing rows | 1,252.7 | 91.9 | 13.63× faster |
| nanmin | 3 elements, finite/NaN | 1,621.0 | 118.0 | 13.74× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,305.0 | 530.0 | 13.78× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,900.0 | 500.0 | 13.80× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 500.0 | 13.80× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,250.0 | 450.0 | 13.89× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,555.0 | 615.0 | 13.91× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,600.0 | 400.0 | 14.00× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,600.0 | 400.0 | 14.00× faster |
| 2D vector normalization | pre-existing rows | 1,256.4 | 89.1 | 14.10× faster |
| linspace | 3 elements | 2,470.3 | 173.3 | 14.25× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,800.0 | 400.0 | 14.50× faster |
| Array protocol: contains | 3 int64 elements | 878.5 | 59.7 | 14.72× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,510.0 | 170.0 | 14.76× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,950.0 | 400.0 | 14.88× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,000.0 | 400.0 | 15.00× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,050.0 | 400.0 | 15.12× faster |
| Arguments: unique equal nan | 8 elements | 4,690.0 | 310.0 | 15.13× faster |
| random.seed | seed value | 1,431.0 | 92.5 | 15.47× faster |
| Arguments: unique options | 8 elements | 8,320.0 | 530.0 | 15.70× faster |
| sum method: out | 512 × 4 × 3, float64 | 26,240.0 | 1,620.0 | 16.20× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 26,330.0 | 1,620.0 | 16.25× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,430.0 | 330.0 | 16.45× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,725.0 | 1,570.0 | 17.02× faster |
| Arguments: var correction | 8 × 3, float64 | 5,315.0 | 310.0 | 17.15× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,930.0 | 1,570.0 | 17.15× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,245.0 | 300.0 | 17.48× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,000.0 | 400.0 | 17.50× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,715.0 | 310.0 | 18.44× faster |
| Arguments: std correction | 8 × 3, float64 | 5,625.0 | 300.0 | 18.75× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,800.0 | 300.0 | 19.33× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,630.0 | 290.0 | 19.41× faster |
| unique | 3 elements | 3,900.0 | 190.4 | 20.48× faster |
| Output reuse: ptp | 512 × 3, float64 | 18,080.0 | 840.0 | 21.52× faster |
| std | 3 elements | 4,954.0 | 208.0 | 23.82× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 17,245.0 | 660.0 | 26.13× faster |
| isclose | 3 elements | 8,064.5 | 274.0 | 29.43× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 19,445.0 | 550.0 | 35.35× faster |
| unique: axis=0, return index | 8 × 2 | 14,160.0 | 400.0 | 35.40× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 186,735.0 | 5,250.0 | 35.57× faster |
| unique: axis=0, return counts | 512 × 2 | 135,705.0 | 3,800.0 | 35.71× faster |
| unique: axis=0, return counts | 8 × 2 | 16,055.0 | 400.0 | 40.14× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 153,070.0 | 3,780.0 | 40.49× faster |
| unique: axis=0, return index | 512 × 2 | 145,290.0 | 3,470.0 | 41.87× faster |
| allclose | 3 elements | 9,011.0 | 184.5 | 48.84× faster |
| 3D vector cross product | pre-existing rows | 9,725.0 | 96.6 | 100.67× faster |
| cross | 3 elements | 9,800.0 | 96.2 | 101.87× faster |
| Array protocol: repr | 3 int64 elements | 11,264.0 | 86.3 | 130.52× faster |
| coplanar | 4 points | 12,276.0 | 66.0 | 186.00× faster |
| coplanar | 1,024 points | 757,324.5 | 987.5 | 766.91× faster |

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

# nvarray full benchmark (arm64, windows)

**2026-12-12 21:15 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1989/1997**
Median nvarray vs NumPy: **2.38× faster** · Average nvarray vs NumPy: **4.14× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| asarray **NumPy wins** | 1,024 elements | 79.0 | 84.0 | 1.06× slower |
| asarray **NumPy wins** | 3 elements | 79.0 | 83.5 | 1.06× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 79.0 | 83.5 | 1.06× slower |
| 2D logical xor with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 2,200.0 | 2,300.0 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 78.5 | 81.5 | 1.04× slower |
| 2D exp finite-domain **NumPy wins** | 48 × 64, float64, reversed | 7,100.0 | 7,200.0 | 1.01× slower |
| Arguments: asarray copy | 8 × 3, float64 | 100.0 | 100.0 | same speed |
| Output reuse: invert | 512 × 3, int64 | 470.0 | 470.0 | same speed |
| Array protocol: len | 3 int64 elements | 51.5 | 50.9 | 1.01× faster |
| Array protocol: len | 1,024 int64 elements | 51.4 | 50.8 | 1.01× faster |
| Output reuse: isnan | 512 × 3, float64 | 430.0 | 420.0 | 1.02× faster |
| Output reuse: isinf | 512 × 3, float64 | 430.0 | 420.0 | 1.02× faster |
| Array method: tolist | 3 elements | 98.0 | 95.5 | 1.03× faster |
| ceil | 1,024 elements | 429.8 | 416.3 | 1.03× faster |
| Array method: tobytes | 3 elements | 83.5 | 79.5 | 1.05× faster |
| Array method: tobytes | 1,024 elements | 207.9 | 192.9 | 1.08× faster |
| Array protocol: reversed | 3 int64 elements | 209.9 | 194.0 | 1.08× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 57,557.5 | 52,776.0 | 1.09× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 1,100.0 | 1.09× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 6,800.0 | 6,200.0 | 1.10× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 51,699.0 | 47,082.0 | 1.10× faster |
| Arguments: array copy | 8 × 3, float64 | 110.0 | 100.0 | 1.10× faster |
| Arguments: astype copy | 8 × 3, float64 | 110.0 | 100.0 | 1.10× faster |
| Arguments: array copy | 512 × 3, float64 | 110.0 | 100.0 | 1.10× faster |
| Arguments: asarray copy | 512 × 3, float64 | 110.0 | 100.0 | 1.10× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 117.0 | 106.0 | 1.10× faster |
| Array method: tolist.rows | 3 × 3 float64 | 155.0 | 138.0 | 1.12× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,750.0 | 3,320.0 | 1.13× faster |
| Array method: transpose | 1,024 elements | 173.5 | 152.0 | 1.14× faster |
| Array method: transpose | 3 elements | 173.5 | 151.5 | 1.15× faster |
| Array method: tolist | 1,024 elements | 11,463.5 | 9,891.5 | 1.16× faster |
| Output reuse: floor | 512 × 3, float64 | 450.0 | 380.0 | 1.18× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,500.0 | 2,100.0 | 1.19× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,290.0 | 2,760.0 | 1.19× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,130.0 | 2,620.0 | 1.19× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,400.0 | 2,000.0 | 1.20× faster |
| Arguments: astype copy | 512 × 3, float64 | 120.0 | 100.0 | 1.20× faster |
| Output reuse: left shift | 512 × 3, int64 | 710.0 | 590.0 | 1.20× faster |
| exp | 1,024 elements | 2,302.5 | 1,910.5 | 1.21× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,520.0 | 3,750.0 | 1.21× faster |
| hypot | 1,024 elements | 3,050.2 | 2,516.6 | 1.21× faster |
| integer minimum | 1,024 elements, int64 | 544.9 | 448.0 | 1.22× faster |
| integer maximum | 1,024 elements, int64 | 542.3 | 445.5 | 1.22× faster |
| Output reuse: right shift | 512 × 3, int64 | 720.0 | 590.0 | 1.22× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,200.0 | 1,800.0 | 1.22× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,800.0 | 1.22× faster |
| integer mod | 1,024 elements, int64 | 1,478.7 | 1,204.2 | 1.23× faster |
| Array method: ravel | 1,024 elements | 98.0 | 79.7 | 1.23× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 4,200.0 | 3,400.0 | 1.24× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 4,200.0 | 3,400.0 | 1.24× faster |
| floor | 1,024 elements | 448.7 | 361.5 | 1.24× faster |
| log2 | 1,024 elements | 3,132.0 | 2,521.0 | 1.24× faster |
| Array method: reshape | 1,024 elements | 141.6 | 113.4 | 1.25× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,500.0 | 2,000.0 | 1.25× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,500.0 | 2,000.0 | 1.25× faster |
| Output reuse: sign | 512 × 3, float64 | 990.0 | 790.0 | 1.25× faster |
| integer remainder | 1,024 elements, int64 | 1,479.8 | 1,177.9 | 1.26× faster |
| Arguments: fromiter count | 512 Python integers | 6,760.0 | 5,380.0 | 1.26× faster |
| Output reuse: sqrt | 512 × 3, float64 | 780.0 | 620.0 | 1.26× faster |
| Array method: prod | 1,024 elements | 1,689.0 | 1,339.0 | 1.26× faster |
| right shift | 1,024 elements | 527.3 | 417.9 | 1.26× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 1,900.0 | 1.26× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,500.0 | 7,500.0 | 1.27× faster |
| Output reuse: power | 512 × 3, float64 | 10,140.0 | 8,005.0 | 1.27× faster |
| Output reuse: logical not | 512 × 3, float64 | 830.0 | 655.0 | 1.27× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 11,550.0 | 9,100.0 | 1.27× faster |
| Output reuse: trunc | 512 × 3, float64 | 470.0 | 370.0 | 1.27× faster |
| integer negative | 1,024 elements, int64 | 434.9 | 339.4 | 1.28× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,300.0 | 7,200.0 | 1.29× faster |
| fromiter | 1,024 elements | 14,035.0 | 10,860.5 | 1.29× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,730.0 | 3,655.0 | 1.29× faster |
| frombuffer.writable | 3 elements | 157.5 | 121.5 | 1.30× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11,300.0 | 8,700.0 | 1.30× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 650.0 | 500.0 | 1.30× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,300.0 | 1,000.0 | 1.30× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,890.0 | 4,520.0 | 1.30× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,880.0 | 4,510.0 | 1.30× faster |
| integer add | 1,024 elements, int64 | 474.6 | 364.0 | 1.30× faster |
| subtract | 3 elements | 250.2 | 191.4 | 1.31× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 8,900.0 | 6,800.0 | 1.31× faster |
| Output reuse: log | 512 × 3, float64 | 4,520.0 | 3,450.0 | 1.31× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,543.8 | 1,177.9 | 1.31× faster |
| divide | 1,024 elements | 496.0 | 378.3 | 1.31× faster |
| Array method: ravel | 3 elements | 99.3 | 75.7 | 1.31× faster |
| bincount | 1,024 elements | 1,544.5 | 1,175.5 | 1.31× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 2,200.0 | 1.32× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,100.0 | 6,900.0 | 1.32× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,523.9 | 1,155.1 | 1.32× faster |
| mod | 3 elements | 278.5 | 210.6 | 1.32× faster |
| true divide | 1,024 elements | 497.3 | 375.8 | 1.32× faster |
| integer absolute | 1,024 elements, int64 | 435.6 | 328.7 | 1.33× faster |
| invert | 1,024 elements | 455.1 | 343.0 | 1.33× faster |
| Output reuse: cos | 512 × 3, float64 | 4,170.0 | 3,140.0 | 1.33× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 8,900.0 | 6,700.0 | 1.33× faster |
| add | 3 elements | 259.1 | 194.7 | 1.33× faster |
| pow | 3 elements | 275.3 | 206.7 | 1.33× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,000.0 | 1,500.0 | 1.33× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 400.0 | 300.0 | 1.33× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,600.0 | 2,700.0 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 400.0 | 300.0 | 1.33× faster |
| Output reuse: degrees | 8 × 3, float64 | 280.0 | 210.0 | 1.33× faster |
| operator.right shift | 1,024 elements | 546.1 | 409.3 | 1.33× faster |
| integer divmod | 1,024 elements, int64 | 2,025.5 | 1,516.1 | 1.34× faster |
| bitwise invert | 1,024 elements | 439.1 | 328.6 | 1.34× faster |
| integer operator.invert | 1,024 elements, int64 | 446.6 | 333.6 | 1.34× faster |
| float64 | scalar 1,024 | 112.5 | 84.0 | 1.34× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 54,134.0 | 40,394.5 | 1.34× faster |
| around.decimals | 1,024 elements | 2,082.5 | 1,547.0 | 1.35× faster |
| bitwise not | 1,024 elements | 439.6 | 326.3 | 1.35× faster |
| operator.divmod | 1,024 elements | 1,958.8 | 1,453.6 | 1.35× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 310.0 | 230.0 | 1.35× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,200.0 | 6,800.0 | 1.35× faster |
| float64 | scalar 3 | 113.0 | 83.5 | 1.35× faster |
| left shift | 1,024 elements | 517.1 | 382.0 | 1.35× faster |
| multiply | 3 elements | 256.2 | 189.0 | 1.36× faster |
| Output reuse: divmod | 8 × 3, float64 | 895.0 | 660.0 | 1.36× faster |
| integer operator.negative | 1,024 elements, int64 | 452.5 | 333.5 | 1.36× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,381.5 | 1,014.5 | 1.36× faster |
| Output reuse: log2 | 8 × 3, float64 | 300.0 | 220.0 | 1.36× faster |
| Output reuse: ceil | 512 × 3, float64 | 450.0 | 330.0 | 1.36× faster |
| frombuffer.writable | 1,024 elements | 164.5 | 120.5 | 1.37× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,900.0 | 8,700.0 | 1.37× faster |
| operator.floordiv | 1,024 elements | 1,431.5 | 1,041.2 | 1.37× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,600.0 | 1.38× faster |
| 3D vector subtraction | pre-existing rows | 260.6 | 189.4 | 1.38× faster |
| frombuffer | 1,024 elements | 161.0 | 117.0 | 1.38× faster |
| log | 1,024 elements | 3,148.5 | 2,287.0 | 1.38× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,050.0 | 8,750.0 | 1.38× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,350.0 | 1,700.0 | 1.38× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,350.0 | 1,700.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 650.0 | 1.38× faster |
| nvarray | 3 elements | 120.5 | 86.6 | 1.39× faster |
| isnan | 1,024 elements | 426.5 | 306.5 | 1.39× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 49,391.0 | 35,442.5 | 1.39× faster |
| zeros | 1,024 elements | 238.3 | 170.8 | 1.40× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 440.0 | 315.0 | 1.40× faster |
| power | 3 elements | 288.6 | 206.6 | 1.40× faster |
| integer abs | 1,024 elements, int64 | 452.8 | 323.8 | 1.40× faster |
| isinf | 1,024 elements | 433.0 | 309.5 | 1.40× faster |
| Output reuse: arccos | 512 × 3, float64 | 5,500.0 | 3,930.0 | 1.40× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 500.0 | 1.40× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| Output reuse: isfinite | 512 × 3, float64 | 420.0 | 300.0 | 1.40× faster |
| Output reuse: exp | 512 × 3, float64 | 3,400.0 | 2,425.0 | 1.40× faster |
| frombuffer | 3 elements | 172.0 | 122.5 | 1.40× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,652.0 | 1,173.6 | 1.41× faster |
| integer floor divide | 1,024 elements, int64 | 1,489.9 | 1,057.0 | 1.41× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 1,700.0 | 1.41× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,400.0 | 1,700.0 | 1.41× faster |
| Output reuse: sin | 512 × 3, float64 | 4,550.0 | 3,220.0 | 1.41× faster |
| Arguments: bincount weights | 512 elements | 1,060.0 | 750.0 | 1.41× faster |
| Output reuse: tan | 512 × 3, float64 | 4,570.0 | 3,230.0 | 1.41× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 8,500.0 | 6,000.0 | 1.42× faster |
| zeros | 3 elements | 120.1 | 84.5 | 1.42× faster |
| integer not equal | 1,024 elements, int64 | 481.6 | 337.4 | 1.43× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 500.0 | 350.0 | 1.43× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,000.0 | 9,800.0 | 1.43× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 16,520.0 | 11,560.0 | 1.43× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 2,300.0 | 1.43× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,300.0 | 1,600.0 | 1.44× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,300.0 | 1,600.0 | 1.44× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 8,200.0 | 5,700.0 | 1.44× faster |
| pow | 1,024 elements | 6,846.3 | 4,753.4 | 1.44× faster |
| operator.left shift | 1,024 elements | 557.8 | 386.8 | 1.44× faster |
| remainder | 3 elements | 287.6 | 199.3 | 1.44× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,900.0 | 2,700.0 | 1.44× faster |
| minimum | 1,024 elements | 502.2 | 347.5 | 1.45× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 16,555.0 | 11,430.0 | 1.45× faster |
| Output reuse: exp | 8 × 3, float64 | 290.0 | 200.0 | 1.45× faster |
| Output reuse: square | 512 × 3, float64 | 450.0 | 310.0 | 1.45× faster |
| integer greater | 1,024 elements, int64 | 432.2 | 297.5 | 1.45× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 850.0 | 585.0 | 1.45× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,600.0 | 1,100.0 | 1.45× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,600.0 | 1,100.0 | 1.45× faster |
| Array method: reshape | 3 elements | 137.5 | 94.2 | 1.46× faster |
| power | 1,024 elements | 6,875.2 | 4,691.2 | 1.47× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 2,250.0 | 1.47× faster |
| Output reuse: rint | 512 × 3, float64 | 440.0 | 300.0 | 1.47× faster |
| empty | 3 elements | 128.1 | 87.3 | 1.47× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,500.0 | 1,700.0 | 1.47× faster |
| Output reuse: signbit | 512 × 3, float64 | 390.0 | 265.0 | 1.47× faster |
| trunc | 1,024 elements | 431.5 | 293.0 | 1.47× faster |
| integer operator.add | 1,024 elements, int64 | 514.0 | 348.5 | 1.47× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 2,100.0 | 1.48× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 2,500.0 | 1.48× faster |
| fmax | 1,024 elements | 528.0 | 356.5 | 1.48× faster |
| divide | 3 elements | 242.7 | 163.5 | 1.48× faster |
| fmin | 1,024 elements | 532.0 | 358.0 | 1.49× faster |
| Output reuse: log | 8 × 3, float64 | 320.0 | 215.0 | 1.49× faster |
| integer equal | 1,024 elements, int64 | 435.3 | 292.4 | 1.49× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 16,925.0 | 11,365.0 | 1.49× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 8,500.0 | 5,700.0 | 1.49× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,000.0 | 670.0 | 1.49× faster |
| empty | 1,024 elements | 142.4 | 95.3 | 1.49× faster |
| maximum | 1,024 elements | 530.5 | 354.5 | 1.50× faster |
| integer operator.absolute | 1,024 elements, int64 | 482.6 | 322.2 | 1.50× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 2,000.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,050.0 | 700.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 400.0 | 1.50× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 400.0 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,750.0 | 2,500.0 | 1.50× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,900.0 | 2,600.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 300.0 | 200.0 | 1.50× faster |
| in-place power | 3 elements | 300.0 | 200.0 | 1.50× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 450.0 | 300.0 | 1.50× faster |
| iterable | 3 elements | 117.0 | 78.0 | 1.50× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,357.2 | 1,569.5 | 1.50× faster |
| iterable | 1,024 elements | 117.5 | 78.0 | 1.51× faster |
| concatenate | 3 elements | 417.0 | 276.5 | 1.51× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 460.0 | 305.0 | 1.51× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 890.0 | 590.0 | 1.51× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,290.0 | 1,515.0 | 1.51× faster |
| Output reuse: stack | 512 × 3, float64 | 4,720.0 | 3,120.0 | 1.51× faster |
| fmin.different | 1,024 elements | 499.5 | 329.0 | 1.52× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,490.0 | 4,270.0 | 1.52× faster |
| copysign | 3 elements | 270.0 | 177.5 | 1.52× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 13,100.0 | 8,600.0 | 1.52× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 2,100.0 | 1.52× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,200.0 | 2,100.0 | 1.52× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 2,100.0 | 1.52× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 2,100.0 | 1.52× faster |
| Output reuse: arctan | 8 × 3, float64 | 320.0 | 210.0 | 1.52× faster |
| trunc | 3 elements | 252.5 | 165.5 | 1.53× faster |
| Output reuse: cos | 8 × 3, float64 | 290.0 | 190.0 | 1.53× faster |
| interp | 1,024 elements | 4,806.0 | 3,147.0 | 1.53× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 13,900.0 | 9,100.0 | 1.53× faster |
| Arguments: fromiter count | 8 Python integers | 520.0 | 340.0 | 1.53× faster |
| Output reuse: square | 8 × 3, float64 | 260.0 | 170.0 | 1.53× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 1,500.0 | 1.53× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,600.0 | 3,000.0 | 1.53× faster |
| 2D vector addition | pre-existing rows | 275.6 | 179.5 | 1.54× faster |
| integer less | 1,024 elements, int64 | 454.9 | 295.9 | 1.54× faster |
| true divide | 3 elements | 252.9 | 164.0 | 1.54× faster |
| floor divide | 3 elements | 277.2 | 179.6 | 1.54× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 13,600.0 | 8,800.0 | 1.55× faster |
| in-place floor divide | 1,024 elements | 1,700.0 | 1,100.0 | 1.55× faster |
| Output reuse: arcsin | 8 × 3, float64 | 340.0 | 220.0 | 1.55× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 13,500.0 | 8,700.0 | 1.55× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,250.0 | 1,450.0 | 1.55× faster |
| integer less equal | 1,024 elements, int64 | 436.4 | 281.2 | 1.55× faster |
| square | 3 elements | 254.0 | 163.5 | 1.55× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,800.0 | 1.56× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,800.0 | 1.56× faster |
| Arguments: empty like shape | 8 × 3, float64 | 280.0 | 180.0 | 1.56× faster |
| Output reuse: logical not | 8 × 3, float64 | 280.0 | 180.0 | 1.56× faster |
| integer greater equal | 1,024 elements, int64 | 438.9 | 281.9 | 1.56× faster |
| nvarray | 1,024 elements | 249.0 | 159.9 | 1.56× faster |
| interp.periodic | 1,024 elements | 26,813.5 | 17,217.0 | 1.56× faster |
| Output reuse: trunc | 8 × 3, float64 | 250.0 | 160.0 | 1.56× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,100.0 | 5,800.0 | 1.57× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 550.0 | 350.0 | 1.57× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,400.0 | 1.57× faster |
| fromiter | 3 elements | 382.0 | 242.5 | 1.58× faster |
| ndim | 3 elements | 156.0 | 99.0 | 1.58× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 8,850.0 | 5,600.0 | 1.58× faster |
| Arguments: transpose axes | 512 × 3, float64 | 380.0 | 240.0 | 1.58× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,600.0 | 7,950.0 | 1.58× faster |
| Output reuse: round | 512 × 3, float64 | 840.0 | 530.0 | 1.58× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 13,800.0 | 8,700.0 | 1.59× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 13,800.0 | 8,700.0 | 1.59× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 13,250.0 | 8,350.0 | 1.59× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,350.0 | 8,400.0 | 1.59× faster |
| Output reuse: log10 | 8 × 3, float64 | 350.0 | 220.0 | 1.59× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 9,800.0 | 6,150.0 | 1.59× faster |
| 3D vector component-wise multiplication | pre-existing rows | 275.8 | 173.0 | 1.59× faster |
| 2D vector subtraction | pre-existing rows | 274.7 | 172.3 | 1.59× faster |
| integer operator.less | 1,024 elements, int64 | 445.4 | 279.1 | 1.60× faster |
| ndim | 1,024 elements | 156.5 | 98.0 | 1.60× faster |
| array | 3 elements | 219.9 | 137.7 | 1.60× faster |
| round.decimals | 1,024 elements | 2,154.5 | 1,347.5 | 1.60× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,200.0 | 8,250.0 | 1.60× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 500.0 | 1.60× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 500.0 | 1.60× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 14,250.0 | 8,900.0 | 1.60× faster |
| 2D vector component-wise multiplication | pre-existing rows | 287.4 | 179.4 | 1.60× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,700.0 | 8,550.0 | 1.60× faster |
| vecdot | 1,024 elements | 936.0 | 584.0 | 1.60× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 1,400.0 | 1.61× faster |
| abs | 1,024 elements | 429.9 | 266.5 | 1.61× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 14,200.0 | 8,800.0 | 1.61× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 710.0 | 440.0 | 1.61× faster |
| negative | 1,024 elements | 427.1 | 264.6 | 1.61× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,300.0 | 1.62× faster |
| sqrt | 1,024 elements | 659.0 | 407.5 | 1.62× faster |
| fabs | 3 elements | 254.0 | 157.0 | 1.62× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,470.0 | 3,380.0 | 1.62× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 650.0 | 400.0 | 1.62× faster |
| Output reuse: expm1 | 8 × 3, float64 | 325.0 | 200.0 | 1.62× faster |
| Array protocol: unpickle | 3 int64 elements | 1,930.2 | 1,187.2 | 1.63× faster |
| logical not | 1,024 elements | 677.0 | 415.6 | 1.63× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,890.7 | 2,386.2 | 1.63× faster |
| var | 3 elements | 4,579.0 | 2,807.0 | 1.63× faster |
| 3D vector addition | pre-existing rows | 296.1 | 181.5 | 1.63× faster |
| subtract | 1,024 elements | 504.7 | 309.3 | 1.63× faster |
| squeeze | 1 × 3 | 252.5 | 154.5 | 1.63× faster |
| add | 1,024 elements | 508.8 | 311.1 | 1.64× faster |
| absolute | 1,024 elements | 430.3 | 263.0 | 1.64× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 2,200.0 | 1.64× faster |
| Arguments: transpose axes | 8 × 3, float64 | 360.0 | 220.0 | 1.64× faster |
| Output reuse: log1p | 8 × 3, float64 | 360.0 | 220.0 | 1.64× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,300.0 | 1,400.0 | 1.64× faster |
| where(condition): 1d | 8 elements | 280.0 | 170.0 | 1.65× faster |
| Output reuse: radians | 8 × 3, float64 | 280.0 | 170.0 | 1.65× faster |
| fmin | 3 elements | 282.5 | 171.5 | 1.65× faster |
| integer operator.not equal | 1,024 elements, int64 | 501.4 | 304.1 | 1.65× faster |
| Array method: copy | 3 elements | 163.1 | 98.9 | 1.65× faster |
| Arguments: searchsorted right | 512 elements | 660.0 | 400.0 | 1.65× faster |
| prod | 1,024 elements | 2,167.0 | 1,312.5 | 1.65× faster |
| Output reuse: maximum | 512 × 3, float64 | 910.0 | 550.0 | 1.65× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,600.0 | 8,200.0 | 1.66× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 14,100.0 | 8,500.0 | 1.66× faster |
| arcsin | 1,024 elements | 4,230.5 | 2,546.5 | 1.66× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,300.0 | 8,000.0 | 1.66× faster |
| cos | 1,024 elements | 2,997.9 | 1,800.9 | 1.66× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,800.0 | 1.67× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,000.0 | 3,000.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 500.0 | 300.0 | 1.67× faster |
| in-place floor divide | 3 elements | 500.0 | 300.0 | 1.67× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,950.0 | 1,170.0 | 1.67× faster |
| Output reuse: left shift | 8 × 3, int64 | 450.0 | 270.0 | 1.67× faster |
| Output reuse: right shift | 8 × 3, int64 | 450.0 | 270.0 | 1.67× faster |
| Output reuse: abs | 512 × 3, float64 | 450.0 | 270.0 | 1.67× faster |
| Output reuse: negative | 512 × 3, float64 | 450.0 | 270.0 | 1.67× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 700.0 | 420.0 | 1.67× faster |
| integer operator.equal | 1,024 elements, int64 | 469.1 | 279.5 | 1.68× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,350.0 | 1,400.0 | 1.68× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 705.0 | 420.0 | 1.68× faster |
| var | 1,024 elements | 5,669.5 | 3,374.0 | 1.68× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 11,100.0 | 6,600.0 | 1.68× faster |
| Output reuse: divide | 512 × 3, float64 | 690.0 | 410.0 | 1.68× faster |
| empty like | 3 elements | 209.0 | 124.0 | 1.69× faster |
| 2D vector component-wise division | pre-existing rows | 256.9 | 152.3 | 1.69× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,350.0 | 800.0 | 1.69× faster |
| Output reuse: minimum | 512 × 3, float64 | 920.0 | 545.0 | 1.69× faster |
| Arguments: take clip | 8 × 3, float64 | 710.0 | 420.0 | 1.69× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,300.0 | 1.69× faster |
| diagonal | 1 × 3 | 456.5 | 269.5 | 1.69× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,050.0 | 1,800.0 | 1.69× faster |
| fmax | 3 elements | 286.5 | 169.0 | 1.70× faster |
| expm1 | 1,024 elements | 2,972.5 | 1,752.0 | 1.70× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 11,200.0 | 6,600.0 | 1.70× faster |
| flip | 3 elements | 343.0 | 202.0 | 1.70× faster |
| integer floor divide | 3 elements, int64 | 248.3 | 146.2 | 1.70× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,400.0 | 2,000.0 | 1.70× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,200.0 | 6,000.0 | 1.70× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 340.0 | 200.0 | 1.70× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,900.0 | 1,700.0 | 1.71× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,900.0 | 1,700.0 | 1.71× faster |
| 3D vector component-wise division | pre-existing rows | 259.9 | 152.2 | 1.71× faster |
| multiply | 1,024 elements | 505.9 | 296.2 | 1.71× faster |
| integer operator.greater equal | 1,024 elements, int64 | 460.4 | 269.3 | 1.71× faster |
| flip | 1,024 elements | 347.5 | 203.0 | 1.71× faster |
| exp | 3 elements | 248.5 | 145.0 | 1.71× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,900.0 | 8,100.0 | 1.72× faster |
| Output reuse: amax | 512 × 3, float64 | 9,290.0 | 5,410.0 | 1.72× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,340.0 | 780.0 | 1.72× faster |
| integer operator.less equal | 1,024 elements, int64 | 457.2 | 266.1 | 1.72× faster |
| where(condition): 2d | 8 × 2 | 430.0 | 250.0 | 1.72× faster |
| sinh | 3 elements | 259.0 | 150.5 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,850.0 | 6,300.0 | 1.72× faster |
| sqrt out | 512 elements | 465.0 | 270.0 | 1.72× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,100.0 | 1,800.0 | 1.72× faster |
| Arguments: empty like shape | 512 × 3, float64 | 310.0 | 180.0 | 1.72× faster |
| Output reuse: less equal | 512 × 3, float64 | 775.0 | 450.0 | 1.72× faster |
| rint | 3 elements | 247.5 | 143.5 | 1.72× faster |
| log1p | 1,024 elements | 4,860.5 | 2,815.5 | 1.73× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 1,500.0 | 1.73× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,500.0 | 1.73× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,600.0 | 1,500.0 | 1.73× faster |
| Output reuse: less | 512 × 3, float64 | 780.0 | 450.0 | 1.73× faster |
| integer operator.greater | 1,024 elements, int64 | 467.9 | 269.6 | 1.74× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,680.0 | 17,090.0 | 1.74× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,550.0 | 890.0 | 1.74× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,440.0 | 4,270.0 | 1.74× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| in-place left shift | 1,024 elements | 700.0 | 400.0 | 1.75× faster |
| deg2rad | 3 elements | 230.8 | 131.8 | 1.75× faster |
| arange | 1,024 elements | 461.7 | 263.5 | 1.75× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 16,360.0 | 9,330.0 | 1.75× faster |
| ones | 1,024 elements | 737.7 | 420.6 | 1.75× faster |
| Output reuse: take | 8 × 3, float64 | 1,070.0 | 610.0 | 1.75× faster |
| Array method: flatten | 3 elements | 164.1 | 93.5 | 1.76× faster |
| Output reuse: greater | 512 × 3, float64 | 790.0 | 450.0 | 1.76× faster |
| atleast 1d | 1,024 elements | 232.5 | 132.0 | 1.76× faster |
| rad2deg | 3 elements | 227.8 | 129.3 | 1.76× faster |
| diagonal | 32 × 32 | 470.5 | 267.0 | 1.76× faster |
| atleast 1d | 3 elements | 233.5 | 132.5 | 1.76× faster |
| arctan | 1,024 elements | 4,029.5 | 2,285.5 | 1.76× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,700.0 | 1.76× faster |
| integer not equal | 3 elements, int64 | 250.9 | 142.1 | 1.77× faster |
| logical or | 3 elements | 256.7 | 145.3 | 1.77× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| degrees | 3 elements | 228.6 | 129.2 | 1.77× faster |
| expm1 | 3 elements | 261.0 | 147.5 | 1.77× faster |
| arctan | 3 elements | 261.0 | 147.5 | 1.77× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 450.0 | 1.78× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 800.0 | 450.0 | 1.78× faster |
| Output reuse: sin | 8 × 3, float64 | 320.0 | 180.0 | 1.78× faster |
| Output reuse: floor divide | 8 × 3, float64 | 640.0 | 360.0 | 1.78× faster |
| Output reuse: tan | 8 × 3, float64 | 330.0 | 185.0 | 1.78× faster |
| square | 1,024 elements | 441.5 | 247.5 | 1.78× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| Output reuse: sqrt | 8 × 3, float64 | 250.0 | 140.0 | 1.79× faster |
| Output reuse: invert | 8 × 3, int64 | 250.0 | 140.0 | 1.79× faster |
| Output reuse: clip | 512 × 3, float64 | 2,415.0 | 1,350.0 | 1.79× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,100.0 | 6,200.0 | 1.79× faster |
| log2 | 3 elements | 267.0 | 149.0 | 1.79× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 960.0 | 535.0 | 1.79× faster |
| tan | 1,024 elements | 3,918.3 | 2,181.8 | 1.80× faster |
| isfinite | 1,024 elements | 416.5 | 231.5 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,600.0 | 2,000.0 | 1.80× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 900.0 | 500.0 | 1.80× faster |
| Output reuse: sinh | 8 × 3, float64 | 360.0 | 200.0 | 1.80× faster |
| not equal | 3 elements | 258.5 | 143.6 | 1.80× faster |
| size | 3 elements | 182.0 | 101.0 | 1.80× faster |
| fmin.different | 3 elements | 257.0 | 142.5 | 1.80× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,350.0 | 1,300.0 | 1.81× faster |
| logical xor | 3 elements | 249.5 | 137.9 | 1.81× faster |
| integer pow | 3 elements, int64 | 248.3 | 137.2 | 1.81× faster |
| size | 1,024 elements | 182.0 | 100.5 | 1.81× faster |
| copysign | 1,024 elements | 716.5 | 395.5 | 1.81× faster |
| integer remainder | 3 elements, int64 | 258.0 | 142.4 | 1.81× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,900.0 | 1,600.0 | 1.81× faster |
| Output reuse: power | 8 × 3, float64 | 580.0 | 320.0 | 1.81× faster |
| less equal | 3 elements | 256.9 | 141.6 | 1.81× faster |
| left shift | 3 elements | 247.9 | 136.6 | 1.81× faster |
| log10 | 1,024 elements | 4,716.0 | 2,597.0 | 1.82× faster |
| integer greater | 3 elements, int64 | 265.1 | 145.7 | 1.82× faster |
| Output reuse: amin | 512 × 3, float64 | 9,300.0 | 5,110.0 | 1.82× faster |
| integer greater equal | 3 elements, int64 | 266.4 | 146.3 | 1.82× faster |
| Output reuse: abs | 8 × 3, float64 | 255.0 | 140.0 | 1.82× faster |
| log | 3 elements | 261.5 | 143.5 | 1.82× faster |
| integer less | 3 elements, int64 | 254.0 | 139.3 | 1.82× faster |
| not equal | 1,024 elements | 588.6 | 322.8 | 1.82× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,400.0 | 6,800.0 | 1.82× faster |
| log10 | 3 elements | 266.5 | 146.0 | 1.83× faster |
| greater | 3 elements | 272.9 | 149.5 | 1.83× faster |
| integer less equal | 3 elements, int64 | 253.6 | 138.9 | 1.83× faster |
| log1p | 3 elements | 264.0 | 144.5 | 1.83× faster |
| integer equal | 3 elements, int64 | 257.1 | 140.5 | 1.83× faster |
| arcsinh | 3 elements | 270.0 | 147.5 | 1.83× faster |
| bincount | 3 elements | 271.0 | 148.0 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,100.0 | 600.0 | 1.83× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 550.0 | 300.0 | 1.83× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,100.0 | 600.0 | 1.83× faster |
| radians | 3 elements | 229.8 | 125.1 | 1.84× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,470.0 | 800.0 | 1.84× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 13,600.0 | 7,400.0 | 1.84× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 580.0 | 315.0 | 1.84× faster |
| Array method: astype | 3 elements | 200.3 | 108.7 | 1.84× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,200.0 | 650.0 | 1.85× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| equal | 3 elements | 259.9 | 140.7 | 1.85× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,350.0 | 1.85× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,000.0 | 2,700.0 | 1.85× faster |
| arctan2 | 1,024 elements | 8,684.1 | 4,689.4 | 1.85× faster |
| bitwise xor | 3 elements | 249.2 | 134.3 | 1.86× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,400.0 | 1.86× faster |
| Output reuse: negative | 8 × 3, float64 | 260.0 | 140.0 | 1.86× faster |
| Output reuse: positive | 8 × 3, float64 | 260.0 | 140.0 | 1.86× faster |
| Output reuse: greater equal | 512 × 3, float64 | 780.0 | 420.0 | 1.86× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 6,500.0 | 1.86× faster |
| bitwise or | 3 elements | 253.2 | 136.0 | 1.86× faster |
| arcsin | 3 elements | 271.0 | 145.5 | 1.86× faster |
| bitwise and | 3 elements | 252.4 | 135.5 | 1.86× faster |
| less | 3 elements | 262.9 | 141.1 | 1.86× faster |
| full | 1,024 elements | 674.0 | 361.5 | 1.86× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 13,800.0 | 7,400.0 | 1.86× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 31,855.0 | 17,065.0 | 1.87× faster |
| right shift | 3 elements | 260.6 | 139.6 | 1.87× faster |
| nanmin | 1,024 elements, finite/NaN | 1,754.5 | 939.0 | 1.87× faster |
| Arguments: take wrap | 8 × 3, float64 | 730.0 | 390.0 | 1.87× faster |
| repeat | 1,024 elements | 1,706.5 | 911.5 | 1.87× faster |
| unique | 1,024 elements | 12,350.0 | 6,587.9 | 1.87× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 400.0 | 1.88× faster |
| concatenate | 1,024 elements | 936.5 | 499.0 | 1.88× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 12,200.0 | 6,500.0 | 1.88× faster |
| sign | 1,024 elements | 961.3 | 511.5 | 1.88× faster |
| unique: return counts | 512 elements | 7,260.0 | 3,855.0 | 1.88× faster |
| integer mod | 3 elements, int64 | 269.3 | 142.7 | 1.89× faster |
| integer add | 3 elements, int64 | 253.1 | 134.1 | 1.89× faster |
| integer subtract | 3 elements, int64 | 248.1 | 131.4 | 1.89× faster |
| Output reuse: arccos | 8 × 3, float64 | 340.0 | 180.0 | 1.89× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,650.0 | 1,400.0 | 1.89× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 835.0 | 440.0 | 1.90× faster |
| bitwise and | 1,024 elements | 486.4 | 256.2 | 1.90× faster |
| integer power | 3 elements, int64 | 262.6 | 138.3 | 1.90× faster |
| Arguments: sort descending | 512 × 3, float64 | 8,340.0 | 4,390.0 | 1.90× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 950.0 | 500.0 | 1.90× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 950.0 | 500.0 | 1.90× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,800.0 | 2,000.0 | 1.90× faster |
| nanmax | 1,024 elements, finite/NaN | 1,757.5 | 925.0 | 1.90× faster |
| integer subtract | 1,024 elements, int64 | 485.4 | 255.3 | 1.90× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,600.0 | 6,100.0 | 1.90× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,900.0 | 5,200.0 | 1.90× faster |
| empty like | 1,024 elements | 230.5 | 121.0 | 1.90× faster |
| bitwise or | 1,024 elements | 486.6 | 255.0 | 1.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,200.0 | 2,200.0 | 1.91× faster |
| isscalar | 3 elements | 450.0 | 235.5 | 1.91× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,400.0 | 1,255.0 | 1.91× faster |
| sin out | 512 elements | 2,720.0 | 1,420.0 | 1.92× faster |
| integer divmod | 3 elements, int64 | 558.9 | 291.6 | 1.92× faster |
| divmod | 1,024 elements | 7,898.8 | 4,115.4 | 1.92× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| sqrt out | 8 elements | 250.0 | 130.0 | 1.92× faster |
| Output reuse: rint | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,400.0 | 2,800.0 | 1.93× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| Output reuse: not equal | 512 × 3, float64 | 830.0 | 430.0 | 1.93× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,050.0 | 5,200.0 | 1.93× faster |
| greater equal | 3 elements | 272.9 | 141.2 | 1.93× faster |
| isscalar | 1,024 elements | 445.5 | 230.5 | 1.93× faster |
| signbit | 1,024 elements | 403.0 | 208.5 | 1.93× faster |
| sin out | 8 elements | 290.0 | 150.0 | 1.93× faster |
| Output reuse: concatenate | 8 × 3, float64 | 580.0 | 300.0 | 1.93× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 1,600.0 | 1.94× faster |
| signbit | 3 elements | 257.0 | 132.5 | 1.94× faster |
| operator.floordiv | 3 elements | 264.3 | 136.2 | 1.94× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,190.0 | 17,100.0 | 1.94× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 1,800.0 | 1.94× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,500.0 | 5,400.0 | 1.94× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 1,900.0 | 1.95× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,900.0 | 2,000.0 | 1.95× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,900.0 | 2,000.0 | 1.95× faster |
| bitwise xor | 1,024 elements | 499.3 | 256.0 | 1.95× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,620.0 | 830.0 | 1.95× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,350.0 | 5,800.0 | 1.96× faster |
| logical and | 3 elements | 268.7 | 137.0 | 1.96× faster |
| isnan | 3 elements | 255.0 | 130.0 | 1.96× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,500.0 | 2,800.0 | 1.96× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,500.0 | 2,800.0 | 1.96× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,500.0 | 2,800.0 | 1.96× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,050.0 | 5,100.0 | 1.97× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 33,640.0 | 17,060.0 | 1.97× faster |
| logical and | 1,024 elements | 1,010.9 | 511.8 | 1.98× faster |
| Output reuse: equal | 512 × 3, float64 | 830.0 | 420.0 | 1.98× faster |
| round.decimals | 3 elements | 1,445.0 | 730.5 | 1.98× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,190.0 | 4,140.0 | 1.98× faster |
| rint | 1,024 elements | 441.0 | 222.5 | 1.98× faster |
| floor | 3 elements | 232.8 | 117.4 | 1.98× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,220.0 | 615.0 | 1.98× faster |
| isinf | 3 elements | 264.0 | 133.0 | 1.98× faster |
| ceil | 3 elements | 232.6 | 117.1 | 1.99× faster |
| greater | 1,024 elements | 588.5 | 296.0 | 1.99× faster |
| less equal | 1,024 elements | 589.8 | 296.2 | 1.99× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,360.0 | 5,700.0 | 1.99× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,600.0 | 1,800.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 600.0 | 300.0 | 2.00× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,550.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,600.0 | 800.0 | 2.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 800.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 450.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 350.0 | 2.00× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 350.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 500.0 | 250.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 900.0 | 450.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 300.0 | 2.00× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 700.0 | 350.0 | 2.00× faster |
| in-place right shift | 1,024 elements | 800.0 | 400.0 | 2.00× faster |
| Arguments: astype dtype | 8 × 3, float64 | 240.0 | 120.0 | 2.00× faster |
| Arguments: bincount weights | 8 elements | 380.0 | 190.0 | 2.00× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 340.0 | 170.0 | 2.00× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 400.0 | 200.0 | 2.00× faster |
| Output reuse: sign | 8 × 3, float64 | 280.0 | 140.0 | 2.00× faster |
| Output reuse: isinf | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: isfinite | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: signbit | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: add | 512 × 3, float64 | 640.0 | 320.0 | 2.00× faster |
| squeeze | 1 × 16 × 64 | 241.0 | 120.5 | 2.00× faster |
| Array method: copy | 1,024 elements | 376.8 | 188.2 | 2.00× faster |
| operator.left shift | 3 elements | 262.6 | 130.8 | 2.01× faster |
| atleast 2d | 3 elements | 389.0 | 193.5 | 2.01× faster |
| isfinite | 3 elements | 262.5 | 130.5 | 2.01× faster |
| arange | 3 elements | 264.8 | 131.6 | 2.01× faster |
| integer operator.equal | 3 elements, int64 | 266.7 | 132.5 | 2.01× faster |
| operator.xor | 3 elements | 266.1 | 132.2 | 2.01× faster |
| integer pow | 1,024 elements, int64 | 1,309.6 | 650.6 | 2.01× faster |
| Array protocol: pickle | 3 int64 elements | 3,141.6 | 1,559.1 | 2.02× faster |
| integer power | 1,024 elements, int64 | 1,310.6 | 649.5 | 2.02× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,700.0 | 5,300.0 | 2.02× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 506.2 | 250.1 | 2.02× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,150.0 | 5,000.0 | 2.03× faster |
| Array method: flatten | 1,024 elements | 367.9 | 181.2 | 2.03× faster |
| atleast 2d | 1,024 elements | 391.0 | 192.5 | 2.03× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 245.6 | 120.9 | 2.03× faster |
| around.decimals | 3 elements | 1,449.5 | 713.0 | 2.03× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,100.0 | 3,000.0 | 2.03× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,500.0 | 2,700.0 | 2.04× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,500.0 | 2,700.0 | 2.04× faster |
| Output reuse: divmod | 512 × 3, float64 | 12,795.0 | 6,260.0 | 2.04× faster |
| integer multiply | 3 elements, int64 | 268.1 | 131.1 | 2.05× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 502.9 | 245.7 | 2.05× faster |
| cos | 3 elements | 233.9 | 114.1 | 2.05× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,800.0 | 2.06× faster |
| operator.divmod | 3 elements | 625.2 | 303.5 | 2.06× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,300.0 | 5,000.0 | 2.06× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 330.0 | 160.0 | 2.06× faster |
| Output reuse: copysign | 512 × 3, float64 | 990.0 | 480.0 | 2.06× faster |
| Output reuse: subtract | 512 × 3, float64 | 640.0 | 310.0 | 2.06× faster |
| Output reuse: multiply | 512 × 3, float64 | 640.0 | 310.0 | 2.06× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,500.0 | 2.07× faster |
| greater equal | 1,024 elements | 588.0 | 284.2 | 2.07× faster |
| array split | 1,024 elements | 3,942.0 | 1,904.0 | 2.07× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,600.0 | 2,700.0 | 2.07× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,600.0 | 2,700.0 | 2.07× faster |
| operator.right shift | 3 elements | 270.1 | 130.1 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| Output reuse: floor | 8 × 3, float64 | 270.0 | 130.0 | 2.08× faster |
| Output reuse: ceil | 8 × 3, float64 | 270.0 | 130.0 | 2.08× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,470.0 | 1,670.0 | 2.08× faster |
| less | 1,024 elements | 583.9 | 280.7 | 2.08× faster |
| array split | 3 elements | 3,338.0 | 1,604.5 | 2.08× faster |
| floor divide | 1,024 elements | 7,878.0 | 3,783.2 | 2.08× faster |
| integer multiply | 1,024 elements, int64 | 783.5 | 376.2 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| full like | 1,024 elements | 837.0 | 401.5 | 2.08× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,100.0 | 2.09× faster |
| copy | 1,024 elements | 505.0 | 241.5 | 2.09× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 5,300.0 | 2.09× faster |
| hypot | 3 elements | 264.2 | 126.1 | 2.10× faster |
| sinh | 1,024 elements | 4,920.5 | 2,346.0 | 2.10× faster |
| Array method: min | 1,024 elements | 522.0 | 248.8 | 2.10× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,050.0 | 500.0 | 2.10× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,050.0 | 500.0 | 2.10× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,100.0 | 1,000.0 | 2.10× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 820.0 | 390.0 | 2.10× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 820.0 | 390.0 | 2.10× faster |
| Output reuse: fmin | 512 × 3, float64 | 820.0 | 390.0 | 2.10× faster |
| minimum | 3 elements | 256.3 | 121.6 | 2.11× faster |
| integer operator.subtract | 1,024 elements, int64 | 506.7 | 240.1 | 2.11× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,700.0 | 2.12× faster |
| integer operator.subtract | 3 elements, int64 | 261.1 | 123.1 | 2.12× faster |
| integer operator.less | 3 elements, int64 | 264.7 | 124.7 | 2.12× faster |
| operator.xor | 1,024 elements | 525.4 | 247.4 | 2.12× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 850.0 | 400.0 | 2.12× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 850.0 | 400.0 | 2.12× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,600.0 | 2.12× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 850.0 | 400.0 | 2.12× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 850.0 | 400.0 | 2.12× faster |
| Output reuse: fmax | 512 × 3, float64 | 830.0 | 390.0 | 2.13× faster |
| normalize | 1,024 elements | 1,917.9 | 900.8 | 2.13× faster |
| copy | 3 elements | 325.0 | 152.5 | 2.13× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,260.0 | 1,060.0 | 2.13× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 2,090.0 | 980.0 | 2.13× faster |
| integer operator.not equal | 3 elements, int64 | 265.8 | 124.6 | 2.13× faster |
| linspace: dtype=float64 | 512 samples | 3,520.0 | 1,650.0 | 2.13× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,350.0 | 1,100.0 | 2.14× faster |
| invert | 3 elements | 233.9 | 109.4 | 2.14× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,650.0 | 1,700.0 | 2.15× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,195.0 | 3,350.0 | 2.15× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,350.0 | 2.15× faster |
| integer operator.bitwise or | 3 elements, int64 | 268.7 | 125.0 | 2.15× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 990.0 | 460.0 | 2.15× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,800.0 | 1,300.0 | 2.15× faster |
| ones like | 1,024 elements | 963.0 | 447.0 | 2.15× faster |
| integer operator.greater equal | 3 elements, int64 | 266.1 | 123.4 | 2.16× faster |
| integer operator.power | 3 elements, int64 | 275.4 | 127.7 | 2.16× faster |
| Output reuse: isnan | 8 × 3, float64 | 270.0 | 125.0 | 2.16× faster |
| tan | 3 elements | 238.6 | 110.3 | 2.16× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| integer negative | 3 elements, int64 | 234.5 | 108.2 | 2.17× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 11,500.0 | 5,300.0 | 2.17× faster |
| integer operator.bitwise and | 3 elements, int64 | 271.1 | 124.9 | 2.17× faster |
| shape | 3 elements | 172.0 | 79.0 | 2.18× faster |
| Array method: max | 1,024 elements | 535.6 | 246.0 | 2.18× faster |
| integer abs | 3 elements, int64 | 230.8 | 106.0 | 2.18× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,050.0 | 1,400.0 | 2.18× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,400.0 | 1,100.0 | 2.18× faster |
| shape | 1,024 elements | 173.5 | 79.5 | 2.18× faster |
| where(condition): 1d | 512 elements | 1,180.0 | 540.0 | 2.19× faster |
| Output reuse: floor divide | 512 × 3, float64 | 12,550.0 | 5,740.0 | 2.19× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,040.0 | 1,390.0 | 2.19× faster |
| arctan2 | 3 elements | 277.2 | 126.6 | 2.19× faster |
| integer operator.multiply | 1,024 elements, int64 | 815.6 | 372.2 | 2.19× faster |
| sin | 1,024 elements | 4,217.1 | 1,921.5 | 2.19× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| split | 1,024 elements | 4,349.5 | 1,977.0 | 2.20× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 14,750.0 | 6,700.0 | 2.20× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,800.0 | 4,900.0 | 2.20× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,650.0 | 1,200.0 | 2.21× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,200.0 | 1,900.0 | 2.21× faster |
| result type | 3 elements | 146.8 | 66.4 | 2.21× faster |
| arccos | 3 elements | 249.0 | 112.6 | 2.21× faster |
| sin | 3 elements | 240.6 | 108.7 | 2.21× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,400.0 | 2.21× faster |
| equal | 1,024 elements | 626.0 | 282.5 | 2.22× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,570.0 | 1,610.0 | 2.22× faster |
| result type | 1,024 elements | 147.8 | 66.6 | 2.22× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,000.0 | 900.0 | 2.22× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 15,800.0 | 7,100.0 | 2.23× faster |
| bitwise not | 3 elements | 242.9 | 109.1 | 2.23× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,900.0 | 2,200.0 | 2.23× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| integer operator.power | 1,024 elements, int64 | 1,415.9 | 634.3 | 2.23× faster |
| bitwise invert | 3 elements | 231.6 | 103.6 | 2.24× faster |
| integer operator.less equal | 3 elements, int64 | 277.9 | 124.3 | 2.24× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,030.0 | 460.0 | 2.24× faster |
| transpose | 16 × 64 | 277.0 | 123.5 | 2.24× faster |
| Arguments: index range | 512 × 3, float64 | 17,130.0 | 7,630.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 800.0 | 2.25× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 800.0 | 2.25× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 400.0 | 2.25× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 400.0 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 400.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 400.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 900.0 | 400.0 | 2.25× faster |
| integer operator.add | 3 elements, int64 | 274.8 | 122.0 | 2.25× faster |
| logical not | 3 elements | 235.3 | 104.4 | 2.25× faster |
| maximum | 3 elements | 284.5 | 126.1 | 2.26× faster |
| bool | scalar 1,024 | 175.0 | 77.5 | 2.26× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 1,500.0 | 2.27× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,400.0 | 1,500.0 | 2.27× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,500.0 | 2.27× faster |
| integer operator.greater | 3 elements, int64 | 280.3 | 123.4 | 2.27× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,100.0 | 2.27× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 1,450.0 | 2.28× faster |
| Output reuse: add | 8 × 3, float64 | 410.0 | 180.0 | 2.28× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,400.0 | 2,800.0 | 2.29× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 700.0 | 2.29× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,600.0 | 700.0 | 2.29× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,400.0 | 2.29× faster |
| Output reuse: hypot | 8 × 3, float64 | 480.0 | 210.0 | 2.29× faster |
| integer positive | 3 elements, int64 | 236.8 | 103.4 | 2.29× faster |
| integer maximum | 3 elements, int64 | 247.8 | 108.1 | 2.29× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,900.0 | 1,700.0 | 2.29× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,900.0 | 1,700.0 | 2.29× faster |
| Output reuse: round | 8 × 3, float64 | 620.0 | 270.0 | 2.30× faster |
| transpose | 1 × 3 | 282.5 | 123.0 | 2.30× faster |
| Arguments: interp period | 512 elements | 10,820.0 | 4,710.0 | 2.30× faster |
| integer absolute | 3 elements, int64 | 232.9 | 101.3 | 2.30× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| Output reuse: fabs | 8 × 3, float64 | 300.0 | 130.0 | 2.31× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,850.0 | 800.0 | 2.31× faster |
| positive | 3 elements | 235.8 | 101.7 | 2.32× faster |
| integer positive | 1,024 elements, int64 | 436.3 | 187.8 | 2.32× faster |
| sign | 3 elements | 236.8 | 101.8 | 2.33× faster |
| integer operator.multiply | 3 elements, int64 | 282.4 | 121.2 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 700.0 | 300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 700.0 | 300.0 | 2.33× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,100.0 | 900.0 | 2.33× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 900.0 | 2.33× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,900.0 | 2,100.0 | 2.33× faster |
| in-place bitwise and | 1,024 elements | 700.0 | 300.0 | 2.33× faster |
| Array method: all | 1,024 elements | 1,137.3 | 486.6 | 2.34× faster |
| indices | 32 × 32 | 2,343.5 | 1,002.0 | 2.34× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,450.0 | 1,900.0 | 2.34× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,055.0 | 450.0 | 2.34× faster |
| unravel index | 3 elements | 502.0 | 214.0 | 2.35× faster |
| bool | scalar 3 | 179.5 | 76.5 | 2.35× faster |
| where | 1,024 elements | 1,117.5 | 476.0 | 2.35× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,080.0 | 460.0 | 2.35× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,350.0 | 1,000.0 | 2.35× faster |
| count nonzero | 3 elements | 223.5 | 95.0 | 2.35× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 16,200.0 | 6,850.0 | 2.36× faster |
| linalg.norm | 1,024 elements | 1,307.1 | 552.1 | 2.37× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 306.0 | 129.0 | 2.37× faster |
| linspace: dtype=int64 | 512 samples | 4,130.0 | 1,740.0 | 2.37× faster |
| linspace: retstep=True | 512 samples | 3,110.0 | 1,310.0 | 2.37× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 950.0 | 400.0 | 2.38× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,070.0 | 450.0 | 2.38× faster |
| split | 3 elements | 3,791.5 | 1,590.5 | 2.38× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| integer operator.remainder | 3 elements, int64 | 305.7 | 128.0 | 2.39× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,540.0 | 5,250.0 | 2.39× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,050.0 | 6,300.0 | 2.39× faster |
| Output reuse: sinh | 512 × 3, float64 | 7,550.0 | 3,160.0 | 2.39× faster |
| sqrt | 3 elements | 237.2 | 99.2 | 2.39× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 670.0 | 280.0 | 2.39× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 16,300.0 | 6,800.0 | 2.40× faster |
| absolute | 3 elements | 243.5 | 101.5 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 600.0 | 250.0 | 2.40× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 750.0 | 2.40× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 16,350.0 | 6,800.0 | 2.40× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,900.0 | 6,600.0 | 2.41× faster |
| Output reuse: subtract | 8 × 3, float64 | 410.0 | 170.0 | 2.41× faster |
| Output reuse: multiply | 8 × 3, float64 | 410.0 | 170.0 | 2.41× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,150.0 | 1,300.0 | 2.42× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,150.0 | 1,300.0 | 2.42× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 16,000.0 | 6,600.0 | 2.42× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,700.0 | 700.0 | 2.43× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 700.0 | 2.43× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 850.0 | 350.0 | 2.43× faster |
| arcsinh | 1,024 elements | 6,719.0 | 2,762.5 | 2.43× faster |
| integer minimum | 3 elements, int64 | 262.0 | 107.5 | 2.44× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 610.0 | 250.0 | 2.44× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,150.0 | 6,200.0 | 2.44× faster |
| frombuffer.offset | 3 elements | 329.0 | 134.5 | 2.45× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,370.0 | 560.0 | 2.45× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,600.0 | 6,350.0 | 2.46× faster |
| reshape | 1,024 elements | 442.5 | 180.0 | 2.46× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,400.0 | 2,600.0 | 2.46× faster |
| linspace: dtype=bool | 512 samples | 3,990.0 | 1,620.0 | 2.46× faster |
| Array method: min | 3 elements | 388.8 | 157.8 | 2.46× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 370.0 | 150.0 | 2.47× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 420.0 | 170.0 | 2.47× faster |
| Output reuse: divide | 8 × 3, float64 | 420.0 | 170.0 | 2.47× faster |
| isclose | 1,024 elements | 10,659.5 | 4,306.5 | 2.48× faster |
| 3D vector absolute value | pre-existing rows | 236.8 | 95.5 | 2.48× faster |
| Array method: max | 3 elements | 390.1 | 157.2 | 2.48× faster |
| remainder | 1,024 elements | 7,548.9 | 3,031.5 | 2.49× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,700.0 | 6,300.0 | 2.49× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,320.0 | 930.0 | 2.49× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 16,100.0 | 6,450.0 | 2.50× faster |
| mod | 1,024 elements | 7,553.4 | 3,026.0 | 2.50× faster |
| integer operator.positive | 1,024 elements, int64 | 453.9 | 181.6 | 2.50× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,750.0 | 1,500.0 | 2.50× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 750.0 | 300.0 | 2.50× faster |
| in-place mod | 3 elements | 500.0 | 200.0 | 2.50× faster |
| frombuffer.offset | 1,024 elements | 331.5 | 132.5 | 2.50× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 16,550.0 | 6,600.0 | 2.51× faster |
| integer operator.absolute | 3 elements, int64 | 243.0 | 96.9 | 2.51× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,300.0 | 6,100.0 | 2.51× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,300.0 | 6,100.0 | 2.51× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 16,600.0 | 6,600.0 | 2.52× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 16,100.0 | 6,400.0 | 2.52× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,400.0 | 1,350.0 | 2.52× faster |
| logical xor | 1,024 elements | 916.5 | 362.9 | 2.53× faster |
| column stack | 1,024 elements | 2,309.0 | 912.5 | 2.53× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 1,500.0 | 2.53× faster |
| take | 1,024 elements | 2,441.5 | 962.5 | 2.54× faster |
| arccos | 1,024 elements | 4,638.0 | 1,827.3 | 2.54× faster |
| Arguments: tobytes order | 8 × 3, float64 | 280.0 | 110.0 | 2.55× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,702.0 | 7,738.5 | 2.55× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 600.0 | 235.0 | 2.55× faster |
| negative | 3 elements | 239.0 | 93.6 | 2.55× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| Output reuse: sum | 512 × 3, float64 | 4,270.0 | 1,670.0 | 2.56× faster |
| Array protocol: iter | 1,024 int64 elements | 19,581.5 | 7,653.1 | 2.56× faster |
| fliplr | 1,024 elements | 270.0 | 105.5 | 2.56× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 16,400.0 | 6,400.0 | 2.56× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,050.0 | 800.0 | 2.56× faster |
| Output reuse: fmin | 8 × 3, float64 | 410.0 | 160.0 | 2.56× faster |
| abs | 3 elements | 246.4 | 96.1 | 2.56× faster |
| 2D vector absolute value | pre-existing rows | 243.4 | 94.8 | 2.57× faster |
| fliplr | 3 elements | 271.0 | 105.5 | 2.57× faster |
| int64 | scalar 3 | 205.5 | 80.0 | 2.57× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 350.0 | 2.57× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 350.0 | 2.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 350.0 | 2.57× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 720.0 | 280.0 | 2.57× faster |
| integer operator.positive | 3 elements, int64 | 253.7 | 98.6 | 2.57× faster |
| intp | scalar 3 | 193.0 | 75.0 | 2.57× faster |
| intp | scalar 1,024 | 193.0 | 75.0 | 2.57× faster |
| Arguments: tobytes order | 512 × 3, float64 | 980.0 | 380.0 | 2.58× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,580.0 | 1,000.0 | 2.58× faster |
| Output reuse: remainder | 8 × 3, float64 | 645.0 | 250.0 | 2.58× faster |
| integer operator.negative | 3 elements, int64 | 247.4 | 95.4 | 2.59× faster |
| logical or | 1,024 elements | 1,016.3 | 390.8 | 2.60× faster |
| int64 | scalar 1,024 | 204.5 | 78.5 | 2.61× faster |
| nonzero | 3 elements | 405.0 | 155.0 | 2.61× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,830.0 | 700.0 | 2.61× faster |
| 2D vector unary plus | pre-existing rows | 256.8 | 98.2 | 2.62× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,400.0 | 1,300.0 | 2.62× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,330.0 | 3,940.0 | 2.62× faster |
| integer operator.invert | 3 elements, int64 | 245.2 | 93.5 | 2.62× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,050.0 | 400.0 | 2.62× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 420.0 | 160.0 | 2.62× faster |
| Output reuse: maximum | 8 × 3, float64 | 420.0 | 160.0 | 2.62× faster |
| Output reuse: fmax | 8 × 3, float64 | 420.0 | 160.0 | 2.62× faster |
| reshape | 3 elements | 442.5 | 168.0 | 2.63× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,850.0 | 700.0 | 2.64× faster |
| sum method: out | 8 × 4 × 3, float64 | 980.0 | 370.0 | 2.65× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,450.0 | 1,300.0 | 2.65× faster |
| array equiv | 3 elements | 1,058.5 | 398.0 | 2.66× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,860.0 | 2,950.0 | 2.66× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 800.0 | 300.0 | 2.67× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 900.0 | 2.67× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 800.0 | 300.0 | 2.67× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 800.0 | 300.0 | 2.67× faster |
| in-place power | 1,024 elements | 800.0 | 300.0 | 2.67× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,795.0 | 4,770.0 | 2.68× faster |
| 3D vector unary plus | pre-existing rows | 253.9 | 93.9 | 2.70× faster |
| Array method: prod | 3 elements | 447.0 | 165.0 | 2.71× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| integer true divide | 1,024 elements, int64 | 1,722.7 | 631.2 | 2.73× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,200.0 | 4,100.0 | 2.73× faster |
| Output reuse: copysign | 8 × 3, float64 | 410.0 | 150.0 | 2.73× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,100.0 | 4,050.0 | 2.74× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,100.0 | 400.0 | 2.75× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,100.0 | 400.0 | 2.75× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,100.0 | 400.0 | 2.75× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 400.0 | 2.75× faster |
| allclose | 1,024 elements | 11,721.0 | 4,254.0 | 2.76× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 14,000.0 | 5,080.0 | 2.76× faster |
| where(condition): 2d | 512 × 2 | 4,500.0 | 1,630.0 | 2.76× faster |
| integer divide | 1,024 elements, int64 | 1,744.0 | 630.7 | 2.77× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 510.4 | 184.5 | 2.77× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 519.7 | 187.7 | 2.77× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D vector addition | indexed row, tuple as right operand | 536.2 | 193.6 | 2.77× faster |
| array equiv | 1,024 elements | 1,486.0 | 535.0 | 2.78× faster |
| 3D vector negation | pre-existing rows | 252.6 | 90.9 | 2.78× faster |
| diag | 32 elements | 984.5 | 354.0 | 2.78× faster |
| array equal | 3 elements | 908.0 | 325.5 | 2.79× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,200.0 | 1,500.0 | 2.80× faster |
| Output reuse: minimum | 8 × 3, float64 | 420.0 | 150.0 | 2.80× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,650.0 | 3,800.0 | 2.80× faster |
| unravel index | 1,024 elements | 1,946.0 | 691.5 | 2.81× faster |
| matmul | 1,024 elements | 915.8 | 324.9 | 2.82× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,800.0 | 1,700.0 | 2.82× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,800.0 | 1,700.0 | 2.82× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,837.5 | 649.9 | 2.83× faster |
| divmod | 3 elements | 629.7 | 222.6 | 2.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| in-place mod | 1,024 elements | 1,700.0 | 600.0 | 2.83× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 543.1 | 190.7 | 2.85× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| Output reuse: less | 8 × 3, float64 | 400.0 | 140.0 | 2.86× faster |
| Output reuse: less equal | 8 × 3, float64 | 400.0 | 140.0 | 2.86× faster |
| Arguments: var correction | 512 × 3, float64 | 13,545.0 | 4,730.0 | 2.86× faster |
| Output reuse: clip | 8 × 3, float64 | 1,290.0 | 450.0 | 2.87× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 430.0 | 150.0 | 2.87× faster |
| linspace: endpoint=False | 512 samples | 2,900.0 | 1,010.0 | 2.87× faster |
| 2D vector addition | indexed row, tuple as left operand | 522.1 | 181.7 | 2.87× faster |
| squared distance | 1,024 elements | 1,381.9 | 480.9 | 2.87× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,150.0 | 400.0 | 2.88× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 542.3 | 188.5 | 2.88× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,600.0 | 1,250.0 | 2.88× faster |
| diag | 3 elements | 742.0 | 257.5 | 2.88× faster |
| Output reuse: vecdot | 8 × 3, float64 | 865.0 | 300.0 | 2.88× faster |
| array equal | 1,024 elements | 1,347.0 | 466.5 | 2.89× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,600.0 | 900.0 | 2.89× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,700.0 | 3,700.0 | 2.89× faster |
| Output reuse: greater equal | 8 × 3, float64 | 405.0 | 140.0 | 2.89× faster |
| Array method: any | 3 elements | 734.0 | 253.5 | 2.90× faster |
| 3D vector addition | indexed row, tuple as right operand | 567.0 | 195.6 | 2.90× faster |
| outer | 1,024 elements | 7,157.0 | 2,467.5 | 2.90× faster |
| eye | 32 × 32 | 1,026.5 | 353.0 | 2.91× faster |
| Array method: sum | 1,024 elements | 599.2 | 206.0 | 2.91× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,400.0 | 2,200.0 | 2.91× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 509.4 | 175.0 | 2.91× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D vector negation | pre-existing rows | 250.4 | 85.7 | 2.92× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,140.0 | 390.0 | 2.92× faster |
| random.rand | 3 elements | 405.0 | 138.5 | 2.92× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| Output reuse: not equal | 8 × 3, float64 | 410.0 | 140.0 | 2.93× faster |
| Output reuse: greater | 8 × 3, float64 | 410.0 | 140.0 | 2.93× faster |
| sort | 1,024 elements, non-monotonic, repeated | 11,470.0 | 3,909.5 | 2.93× faster |
| eye | 2 × 2 | 725.0 | 247.0 | 2.94× faster |
| column stack | 3 elements | 1,275.0 | 433.5 | 2.94× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 546.2 | 185.7 | 2.94× faster |
| sort | 3 elements, non-monotonic | 596.0 | 202.5 | 2.94× faster |
| 3D vector addition | indexed row, tuple as left operand | 541.1 | 183.3 | 2.95× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,800.0 | 2,300.0 | 2.96× faster |
| Output reuse: positive | 512 × 3, float64 | 800.0 | 270.0 | 2.96× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,300.0 | 1,450.0 | 2.97× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,040.0 | 350.0 | 2.97× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 269.0 | 90.5 | 2.97× faster |
| Arguments: index range | 8 × 3, float64 | 1,310.0 | 440.0 | 2.98× faster |
| variable-count repeat | 8 elements, float64, contiguous | 900.0 | 300.0 | 3.00× faster |
| variable-count repeat | 8 elements, int64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 500.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,900.0 | 2,300.0 | 3.00× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,200.0 | 400.0 | 3.00× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,400.0 | 800.0 | 3.00× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 600.0 | 200.0 | 3.00× faster |
| in-place bitwise xor | 3 elements | 600.0 | 200.0 | 3.00× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 552.9 | 183.9 | 3.01× faster |
| clip | 1,024 elements | 1,953.6 | 649.3 | 3.01× faster |
| Array method: astype | 1,024 elements | 648.4 | 215.2 | 3.01× faster |
| isneginf | 1,024 elements | 1,257.0 | 416.5 | 3.02× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 534.7 | 176.7 | 3.03× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,590.0 | 4,490.0 | 3.03× faster |
| Arguments: index tuple | 512 × 3, float64 | 940.0 | 310.0 | 3.03× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,700.0 | 560.0 | 3.04× faster |
| Output reuse: var | 512 × 3, float64 | 14,040.0 | 4,620.0 | 3.04× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,400.0 | 2,100.0 | 3.05× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,500.0 | 820.0 | 3.05× faster |
| vstack | 1,024 elements | 1,945.5 | 638.0 | 3.05× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,100.0 | 2,000.0 | 3.05× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,530.0 | 500.0 | 3.06× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,280.0 | 745.0 | 3.06× faster |
| 2D vector subtraction | existing row, tuple as right operand | 440.4 | 143.9 | 3.06× faster |
| matmul | 3 elements | 487.8 | 159.1 | 3.07× faster |
| Output reuse: equal | 8 × 3, float64 | 430.0 | 140.0 | 3.07× faster |
| trace | 32 × 32 | 710.5 | 231.0 | 3.08× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,000.0 | 1,950.0 | 3.08× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 584.9 | 189.9 | 3.08× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 579.4 | 188.1 | 3.08× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 571.0 | 184.9 | 3.09× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 3,400.0 | 1,100.0 | 3.09× faster |
| Arguments: searchsorted right | 8 elements | 680.0 | 220.0 | 3.09× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 439.7 | 142.1 | 3.09× faster |
| 3D vector subtraction | existing row, tuple as right operand | 457.6 | 147.4 | 3.10× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,900.0 | 1,900.0 | 3.11× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,000.0 | 320.0 | 3.12× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,720.0 | 550.0 | 3.13× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 420.8 | 134.4 | 3.13× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,700.0 | 1,500.0 | 3.13× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,880.0 | 600.0 | 3.13× faster |
| Arguments: var dtype | 512 × 3, float64 | 14,030.0 | 4,470.0 | 3.14× faster |
| operator.matmul | 1,024 elements | 906.0 | 288.5 | 3.14× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,290.0 | 410.0 | 3.15× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,890.0 | 600.0 | 3.15× faster |
| 2D vector subtraction | existing row, tuple as left operand | 428.6 | 135.9 | 3.15× faster |
| vstack | 3 elements | 1,352.5 | 428.5 | 3.16× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 950.0 | 300.0 | 3.17× faster |
| integer divide | 3 elements, int64 | 533.6 | 168.4 | 3.17× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,300.0 | 2,300.0 | 3.17× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,000.0 | 2,200.0 | 3.18× faster |
| Arguments: reshape copy | 8 × 3, float64 | 700.0 | 220.0 | 3.18× faster |
| diff | 1,024 elements | 1,576.5 | 495.0 | 3.18× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,270.0 | 1,340.0 | 3.19× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,350.0 | 2,300.0 | 3.20× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,800.0 | 1,500.0 | 3.20× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,650.0 | 515.0 | 3.20× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 569.4 | 177.5 | 3.21× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,100.0 | 1,900.0 | 3.21× faster |
| Arguments: std correction | 512 × 3, float64 | 14,615.0 | 4,550.0 | 3.21× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 422.7 | 131.4 | 3.22× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,640.0 | 1,440.0 | 3.22× faster |
| determinant | 32 × 32 | 6,397.3 | 1,980.5 | 3.23× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,200.0 | 1,300.0 | 3.23× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,200.0 | 1,300.0 | 3.23× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,360.0 | 730.0 | 3.23× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,050.0 | 3.24× faster |
| linalg.det | 32 × 32 | 6,398.1 | 1,974.4 | 3.24× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,720.0 | 530.0 | 3.25× faster |
| Array protocol: iter | 3 int64 elements | 424.0 | 130.6 | 3.25× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,300.0 | 400.0 | 3.25× faster |
| random.uniform | 1,024 elements | 4,690.5 | 1,442.0 | 3.25× faster |
| Arguments: std dtype | 512 × 3, float64 | 14,070.0 | 4,320.0 | 3.26× faster |
| 2D vector addition | existing row, tuple as right operand | 464.1 | 142.3 | 3.26× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,850.0 | 2,100.0 | 3.26× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,200.0 | 1,900.0 | 3.26× faster |
| Arguments: std ddof | 512 × 3, float64 | 14,105.0 | 4,320.0 | 3.27× faster |
| stack | 1,024 elements | 1,866.4 | 570.6 | 3.27× faster |
| Output reuse: std | 512 × 3, float64 | 14,675.0 | 4,470.0 | 3.28× faster |
| trace | 1 × 3 | 714.5 | 217.5 | 3.29× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,900.0 | 2,100.0 | 3.29× faster |
| integer true divide | 3 elements, int64 | 526.6 | 160.1 | 3.29× faster |
| Output reuse: stack | 8 × 3, float64 | 1,645.0 | 500.0 | 3.29× faster |
| diff | 3 elements | 1,290.0 | 391.5 | 3.30× faster |
| broadcast arrays | 1,024 elements | 825.5 | 250.5 | 3.30× faster |
| Arguments: index tuple | 8 × 3, float64 | 990.0 | 300.0 | 3.30× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,950.0 | 2,100.0 | 3.31× faster |
| count nonzero | 1,024 elements | 581.0 | 175.5 | 3.31× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,940.0 | 1,490.0 | 3.32× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,300.0 | 1,900.0 | 3.32× faster |
| 2D vector addition | existing row, tuple as left operand | 443.2 | 133.6 | 3.32× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,860.0 | 560.0 | 3.32× faster |
| random.rand | 1,024 elements | 4,301.0 | 1,292.5 | 3.33× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,000.0 | 300.0 | 3.33× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,000.0 | 300.0 | 3.33× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,000.0 | 2,100.0 | 3.33× faster |
| Arguments: take clip | 512 × 3, float64 | 3,910.0 | 1,170.0 | 3.34× faster |
| 3D vector subtraction | existing row, tuple as left operand | 460.2 | 137.5 | 3.35× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 443.3 | 132.4 | 3.35× faster |
| broadcast arrays | 3 elements | 831.5 | 247.5 | 3.36× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,100.0 | 3.36× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,900.0 | 2,050.0 | 3.37× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,900.0 | 2,050.0 | 3.37× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,400.0 | 1,900.0 | 3.37× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,160.0 | 2,120.0 | 3.38× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,960.0 | 580.0 | 3.38× faster |
| cumprod | 1,024 elements | 4,302.4 | 1,270.9 | 3.39× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 436.0 | 128.7 | 3.39× faster |
| take | 3 elements | 590.0 | 174.0 | 3.39× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 466.9 | 137.4 | 3.40× faster |
| dot | 1,024 elements | 826.0 | 242.9 | 3.40× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 457.2 | 134.4 | 3.40× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,100.0 | 1,200.0 | 3.42× faster |
| ravel multi index | 3 elements | 618.5 | 180.5 | 3.43× faster |
| rollaxis | 16 × 64 | 517.5 | 151.0 | 3.43× faster |
| inner | 1,024 elements | 949.5 | 277.0 | 3.43× faster |
| meshgrid | two 32-element vectors | 6,997.5 | 2,039.0 | 3.43× faster |
| rollaxis | 1 × 3 | 520.0 | 151.5 | 3.43× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,750.0 | 800.0 | 3.44× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 760.0 | 220.0 | 3.45× faster |
| 3D vector addition | existing row, tuple as right operand | 491.7 | 142.3 | 3.46× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,695.0 | 490.0 | 3.46× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 451.4 | 129.9 | 3.47× faster |
| integer operator.matmul | 3 elements, int64 | 495.6 | 142.5 | 3.48× faster |
| moveaxis | 1 × 3 | 1,706.0 | 488.5 | 3.49× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,150.0 | 900.0 | 3.50× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,100.0 | 2,600.0 | 3.50× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 21,000.0 | 6,000.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 700.0 | 200.0 | 3.50× faster |
| in-place bitwise or | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| identity | 32 × 32 | 1,321.0 | 377.0 | 3.50× faster |
| vecdot | 3 elements | 440.5 | 125.5 | 3.51× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 483.3 | 137.6 | 3.51× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,980.0 | 1,130.0 | 3.52× faster |
| flatnonzero | 3 elements | 754.0 | 213.5 | 3.53× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,660.0 | 470.0 | 3.53× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,200.0 | 2,600.0 | 3.54× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,550.0 | 1,000.0 | 3.55× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 21,300.0 | 6,000.0 | 3.55× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,400.0 | 1,800.0 | 3.56× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,600.0 | 2,700.0 | 3.56× faster |
| positive | 1,024 elements | 677.7 | 189.9 | 3.57× faster |
| distance | 1,024 elements | 1,838.6 | 515.1 | 3.57× faster |
| all | 1,024 elements | 1,577.8 | 441.2 | 3.58× faster |
| Arguments: unique equal nan | 512 elements | 8,155.0 | 2,280.0 | 3.58× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,110.0 | 310.0 | 3.58× faster |
| 3D vector addition | existing row, tuple as left operand | 486.3 | 135.2 | 3.60× faster |
| Output reuse: argmin | 8 × 3, float64 | 650.0 | 180.0 | 3.61× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,120.0 | 310.0 | 3.61× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,450.0 | 400.0 | 3.62× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,450.0 | 400.0 | 3.62× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,450.0 | 400.0 | 3.62× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,450.0 | 400.0 | 3.62× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,100.0 | 1,950.0 | 3.64× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,860.0 | 1,330.0 | 3.65× faster |
| Output reuse: mean | 512 × 3, float64 | 5,605.0 | 1,530.0 | 3.66× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,000.0 | 1,900.0 | 3.68× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,300.0 | 1,700.0 | 3.71× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,450.0 | 2,000.0 | 3.73× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,100.0 | 1,100.0 | 3.73× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,450.0 | 2,800.0 | 3.73× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,800.0 | 750.0 | 3.73× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,100.0 | 1,900.0 | 3.74× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,570.0 | 420.0 | 3.74× faster |
| squared length | 1,024 elements | 860.8 | 229.6 | 3.75× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,500.0 | 2,800.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,500.0 | 2,000.0 | 3.75× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,000.0 | 1,600.0 | 3.75× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,500.0 | 400.0 | 3.75× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| broadcast shapes | 1,024 elements | 810.0 | 215.0 | 3.77× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 9,800.0 | 2,600.0 | 3.77× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,460.0 | 1,180.0 | 3.78× faster |
| Output reuse: prod | 512 × 3, float64 | 4,045.0 | 1,070.0 | 3.78× faster |
| where | 3 elements | 529.2 | 139.9 | 3.78× faster |
| identity | 2 × 2 | 1,041.0 | 274.5 | 3.79× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 570.0 | 150.0 | 3.80× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,400.0 | 1,420.0 | 3.80× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,640.0 | 430.0 | 3.81× faster |
| full | 3 elements | 481.0 | 126.0 | 3.82× faster |
| Output reuse: argmax | 8 × 3, float64 | 650.0 | 170.0 | 3.82× faster |
| argmax | 1,024 elements | 1,195.5 | 312.5 | 3.83× faster |
| full like | 3 elements | 632.5 | 165.0 | 3.83× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| Arguments: astype dtype | 512 × 3, float64 | 965.0 | 250.0 | 3.86× faster |
| isposinf | 1,024 elements | 1,601.0 | 413.5 | 3.87× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,460.0 | 1,410.0 | 3.87× faster |
| Output reuse: take | 512 × 3, float64 | 3,640.0 | 940.0 | 3.87× faster |
| broadcast shapes | 3 elements | 834.5 | 215.5 | 3.87× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,550.0 | 400.0 | 3.88× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| operator.matmul | 3 elements | 463.5 | 119.5 | 3.88× faster |
| rad2deg | 1,024 elements | 1,280.6 | 329.9 | 3.88× faster |
| cross | 1,024 × 3 | 17,361.0 | 4,461.1 | 3.89× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,870.0 | 480.0 | 3.90× faster |
| interp.unordered | 3 elements | 645.0 | 164.0 | 3.93× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,150.0 | 800.0 | 3.94× faster |
| stack | 3 elements | 1,373.3 | 348.5 | 3.94× faster |
| unique: return index | 512 elements | 13,025.0 | 3,275.0 | 3.98× faster |
| integer operator.true divide | 3 elements, int64 | 572.4 | 143.7 | 3.98× faster |
| Array protocol: repr | 1,024 int64 elements | 15,805.0 | 3,959.8 | 3.99× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,400.0 | 350.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 750.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 350.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,920.0 | 480.0 | 4.00× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,800.0 | 450.0 | 4.00× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,800.0 | 700.0 | 4.00× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,800.0 | 700.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 800.0 | 200.0 | 4.00× faster |
| in-place bitwise xor | 1,024 elements | 800.0 | 200.0 | 4.00× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,895.0 | 1,470.0 | 4.01× faster |
| degrees | 1,024 elements | 1,276.5 | 317.3 | 4.02× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,610.0 | 400.0 | 4.03× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,930.0 | 1,220.0 | 4.04× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 890.0 | 220.0 | 4.05× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,810.0 | 1,680.0 | 4.05× faster |
| moveaxis | 16 × 64 | 1,982.0 | 488.0 | 4.06× faster |
| ptp | 1,024 elements | 1,584.5 | 390.0 | 4.06× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,360.0 | 580.0 | 4.07× faster |
| searchsorted | 3 elements | 598.5 | 146.5 | 4.09× faster |
| interp.unordered | 1,024 elements | 43,987.5 | 10,743.5 | 4.09× faster |
| broadcast to | 1,024 elements | 1,490.0 | 363.5 | 4.10× faster |
| around | 1,024 elements | 882.0 | 215.0 | 4.10× faster |
| repeat | 3 elements | 588.5 | 143.0 | 4.12× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,650.0 | 400.0 | 4.12× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,650.0 | 400.0 | 4.12× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,650.0 | 400.0 | 4.12× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,270.0 | 550.0 | 4.13× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,365.0 | 330.0 | 4.14× faster |
| Arguments: full like shape | 8 × 3, float64 | 910.0 | 220.0 | 4.14× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 3,065.0 | 740.0 | 4.14× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,410.0 | 340.0 | 4.15× faster |
| broadcast to | 3 elements | 1,568.0 | 377.5 | 4.15× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| argwhere | 1,024 elements | 4,051.8 | 970.3 | 4.18× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,180.0 | 280.0 | 4.21× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 400.0 | 4.25× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,700.0 | 400.0 | 4.25× faster |
| interp | 3 elements | 655.0 | 154.0 | 4.25× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,790.0 | 420.0 | 4.26× faster |
| Arguments: ones like shape | 8 × 3, float64 | 895.0 | 210.0 | 4.26× faster |
| Array method: mean | 1,024 elements | 1,567.0 | 367.0 | 4.27× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 350.0 | 4.29× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 350.0 | 4.29× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,500.0 | 350.0 | 4.29× faster |
| 2D vector cross product | pre-existing rows | 314.9 | 73.4 | 4.29× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,810.0 | 420.0 | 4.31× faster |
| Array method: all | 3 elements | 635.3 | 147.0 | 4.32× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,300.0 | 300.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,300.0 | 300.0 | 4.33× faster |
| ix  | 1,024 elements | 1,487.2 | 342.8 | 4.34× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,050.0 | 700.0 | 4.36× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| Arguments: take wrap | 512 × 3, float64 | 5,000.0 | 1,140.0 | 4.39× faster |
| expand dims | 3 elements | 1,033.5 | 235.5 | 4.39× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,200.0 | 500.0 | 4.40× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 27,790.0 | 6,280.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,100.0 | 700.0 | 4.43× faster |
| round | 1,024 elements | 823.8 | 186.0 | 4.43× faster |
| ix  | 3 elements | 1,478.1 | 333.5 | 4.43× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,800.0 | 1,300.0 | 4.46× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,370.0 | 750.0 | 4.49× faster |
| expand dims | 1,024 elements | 1,055.0 | 234.5 | 4.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 400.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 400.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 400.0 | 4.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 400.0 | 4.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 400.0 | 4.50× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,250.0 | 500.0 | 4.50× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,250.0 | 500.0 | 4.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,800.0 | 400.0 | 4.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 900.0 | 200.0 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 900.0 | 200.0 | 4.50× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,700.0 | 600.0 | 4.50× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 32,685.0 | 7,255.0 | 4.51× faster |
| cumsum | 1,024 elements | 4,597.0 | 1,016.5 | 4.52× faster |
| Array protocol: contains | 1,024 int64 elements | 1,243.7 | 273.6 | 4.55× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 31,385.0 | 6,860.0 | 4.58× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,295.0 | 720.0 | 4.58× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,940.0 | 2,150.0 | 4.62× faster |
| Array method: sum | 3 elements | 408.8 | 88.3 | 4.63× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,325.0 | 500.0 | 4.65× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,550.0 | 330.0 | 4.70× faster |
| hstack | 1,024 elements | 1,607.1 | 342.1 | 4.70× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 3,010.0 | 640.0 | 4.70× faster |
| meshgrid | two 3-element vectors | 6,388.5 | 1,356.0 | 4.71× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 700.0 | 4.71× faster |
| inner | 3 elements | 507.0 | 107.5 | 4.72× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,545.0 | 750.0 | 4.73× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,600.0 | 550.0 | 4.73× faster |
| Array method: any | 1,024 elements | 1,199.5 | 253.5 | 4.73× faster |
| argmax | 3 elements | 661.0 | 139.5 | 4.74× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,900.0 | 400.0 | 4.75× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,900.0 | 400.0 | 4.75× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,570.0 | 330.0 | 4.76× faster |
| around | 3 elements | 654.5 | 136.5 | 4.79× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,400.0 | 500.0 | 4.80× faster |
| Output reuse: nanmax | 512 × 3, float64 | 10,470.0 | 2,180.0 | 4.80× faster |
| argmin | 3 elements | 673.0 | 140.0 | 4.81× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,460.0 | 5,910.0 | 4.82× faster |
| nansum | 1,024 elements, finite/NaN | 4,638.0 | 962.5 | 4.82× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,450.0 | 300.0 | 4.83× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,450.0 | 300.0 | 4.83× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,450.0 | 300.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,450.0 | 300.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,450.0 | 300.0 | 4.83× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,800.0 | 1,200.0 | 4.83× faster |
| ravel multi index | 1,024 elements | 3,804.0 | 780.5 | 4.87× faster |
| std | 1,024 elements | 6,076.5 | 1,241.0 | 4.90× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 650.0 | 4.92× faster |
| Output reuse: amax | 8 × 3, float64 | 1,280.0 | 260.0 | 4.92× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,710.0 | 550.0 | 4.93× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,710.0 | 550.0 | 4.93× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 13,850.0 | 2,800.0 | 4.95× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,900.0 | 2,800.0 | 4.96× faster |
| flatnonzero | 1,024 elements | 3,351.0 | 675.0 | 4.96× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,540.0 | 310.0 | 4.97× faster |
| argsort | 3 elements, non-monotonic | 762.5 | 153.0 | 4.98× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,500.0 | 300.0 | 5.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,500.0 | 300.0 | 5.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise and | 3 elements | 500.0 | 100.0 | 5.00× faster |
| in-place bitwise or | 3 elements | 500.0 | 100.0 | 5.00× faster |
| in-place left shift | 3 elements | 500.0 | 100.0 | 5.00× faster |
| in-place right shift | 3 elements | 500.0 | 100.0 | 5.00× faster |
| zeros like | 1,024 elements | 885.0 | 176.5 | 5.01× faster |
| fabs | 1,024 elements | 1,625.5 | 323.5 | 5.02× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,660.0 | 330.0 | 5.03× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 14,600.0 | 2,900.0 | 5.03× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,435.0 | 5,030.0 | 5.06× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,570.0 | 310.0 | 5.06× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 15,300.0 | 3,000.0 | 5.10× faster |
| sum | 1,024 elements | 1,112.6 | 218.1 | 5.10× faster |
| zeros like: dtype=float | 512 elements | 970.0 | 190.0 | 5.11× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,800.0 | 2,700.0 | 5.11× faster |
| Output reuse: amin | 8 × 3, float64 | 1,280.0 | 250.0 | 5.12× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,400.0 | 2,800.0 | 5.14× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,400.0 | 2,800.0 | 5.14× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,450.0 | 2,800.0 | 5.16× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,820.0 | 4,990.0 | 5.17× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 14,500.0 | 2,800.0 | 5.18× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 25,865.0 | 4,980.0 | 5.19× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,500.0 | 480.0 | 5.21× faster |
| Output reuse: logical and | 8 × 3, float64 | 940.0 | 180.0 | 5.22× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 3,085.0 | 590.0 | 5.23× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,400.0 | 650.0 | 5.23× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 14,700.0 | 2,800.0 | 5.25× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,950.0 | 5,320.0 | 5.25× faster |
| Array method: mean | 3 elements | 1,325.0 | 251.5 | 5.27× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,590.0 | 1,060.0 | 5.27× faster |
| zeros like: dtype=int | 512 elements | 950.0 | 180.0 | 5.28× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 14,800.0 | 2,800.0 | 5.29× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,700.0 | 700.0 | 5.29× faster |
| nonzero | 1,024 elements | 2,943.5 | 555.0 | 5.30× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 26,695.0 | 5,030.0 | 5.31× faster |
| 3D vector dot product | pre-existing rows | 392.9 | 74.0 | 5.31× faster |
| array | 1,024 elements | 21,009.5 | 3,950.7 | 5.32× faster |
| Output reuse: radians | 512 × 3, float64 | 1,650.0 | 310.0 | 5.32× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 28,240.0 | 5,300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| zeros like: dtype=bool | 8 elements | 800.0 | 150.0 | 5.33× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,250.0 | 420.0 | 5.36× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,355.0 | 5,285.0 | 5.37× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 950.0 | 5.37× faster |
| amax | 1,024 elements | 1,048.6 | 194.9 | 5.38× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,700.0 | 500.0 | 5.40× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,700.0 | 500.0 | 5.40× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,700.0 | 500.0 | 5.40× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,060.0 | 4,990.0 | 5.42× faster |
| amin | 1,024 elements | 1,058.0 | 193.0 | 5.48× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,200.0 | 400.0 | 5.50× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,570.0 | 465.0 | 5.53× faster |
| round | 3 elements | 628.8 | 113.0 | 5.56× faster |
| 2D vector dot product | pre-existing rows | 410.4 | 73.4 | 5.59× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,600.0 | 1,000.0 | 5.60× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,650.0 | 650.0 | 5.62× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,250.0 | 400.0 | 5.62× faster |
| zeros like: dtype=int | 8 elements | 790.0 | 140.0 | 5.64× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,100.0 | 900.0 | 5.67× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| zeros like: dtype=float | 8 elements | 795.0 | 140.0 | 5.68× faster |
| ones like | 3 elements | 768.5 | 135.0 | 5.69× faster |
| deg2rad | 1,024 elements | 1,211.4 | 211.8 | 5.72× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,300.0 | 1,100.0 | 5.73× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,300.0 | 575.0 | 5.74× faster |
| Output reuse: logical xor | 8 × 3, float64 | 920.0 | 160.0 | 5.75× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,360.0 | 410.0 | 5.76× faster |
| radians | 1,024 elements | 1,280.0 | 221.6 | 5.78× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,200.0 | 900.0 | 5.78× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,200.0 | 900.0 | 5.78× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,100.0 | 190.0 | 5.79× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 15,700.0 | 2,700.0 | 5.81× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 550.0 | 5.82× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,750.0 | 300.0 | 5.83× faster |
| Output reuse: logical or | 8 × 3, float64 | 935.0 | 160.0 | 5.84× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,300.0 | 900.0 | 5.89× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,650.0 | 450.0 | 5.89× faster |
| argmin | 1,024 elements | 1,190.0 | 202.0 | 5.89× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 300.0 | 6.00× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 550.0 | 6.00× faster |
| zeros like: dtype=bool | 512 elements | 840.0 | 140.0 | 6.00× faster |
| dot | 3 elements | 421.2 | 70.1 | 6.01× faster |
| diagflat | 32 elements | 2,527.0 | 414.0 | 6.10× faster |
| ptp | 3 elements | 1,330.5 | 217.5 | 6.12× faster |
| unique: return index, return counts, return inverse | 512 elements | 21,015.0 | 3,430.0 | 6.13× faster |
| Output reuse: sum | 8 × 3, float64 | 1,170.0 | 190.0 | 6.16× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,850.0 | 300.0 | 6.17× faster |
| searchsorted | 1,024 elements | 9,764.5 | 1,580.0 | 6.18× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,000.0 | 800.0 | 6.25× faster |
| Arguments: unique options | 512 elements | 20,765.0 | 3,320.0 | 6.25× faster |
| ones | 3 elements | 566.6 | 90.4 | 6.27× faster |
| cumsum | 3 elements | 854.0 | 134.5 | 6.35× faster |
| Output reuse: prod | 8 × 3, float64 | 1,155.0 | 180.0 | 6.42× faster |
| unique: return index | 8 elements | 2,900.0 | 450.0 | 6.44× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,040.0 | 160.0 | 6.50× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,740.0 | 420.0 | 6.52× faster |
| random.uniform | 3 elements | 1,165.5 | 178.5 | 6.53× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 500.0 | 6.60× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,300.0 | 500.0 | 6.60× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,300.0 | 500.0 | 6.60× faster |
| Arguments: interp period | 8 elements | 6,155.0 | 930.0 | 6.62× faster |
| mean | 1,024 elements | 1,945.0 | 293.5 | 6.63× faster |
| outer | 3 elements | 1,206.5 | 182.0 | 6.63× faster |
| hstack | 3 elements | 998.6 | 150.0 | 6.66× faster |
| prod | 3 elements | 911.0 | 136.5 | 6.67× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,870.0 | 280.0 | 6.68× faster |
| isneginf | 3 elements | 857.0 | 127.5 | 6.72× faster |
| 3D vector squared length | pre-existing rows | 432.0 | 64.0 | 6.75× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 400.0 | 6.75× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,560.0 | 230.0 | 6.78× faster |
| Output reuse: isneginf | 8 × 3, float64 | 890.0 | 130.0 | 6.85× faster |
| tile | 1,024 elements | 2,180.5 | 313.5 | 6.96× faster |
| any | 3 elements | 1,137.5 | 163.5 | 6.96× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| squared length | 3 elements | 451.0 | 64.1 | 7.04× faster |
| random.randint | 1,024 elements | 9,098.0 | 1,290.5 | 7.05× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,200.0 | 170.0 | 7.06× faster |
| linspace: dtype=int64 | 8 samples | 3,250.0 | 460.0 | 7.07× faster |
| 2D vector squared length | pre-existing rows | 427.1 | 60.2 | 7.09× faster |
| Output reuse: all | 8 × 3, float64 | 1,210.0 | 170.0 | 7.12× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 14,098.5 | 1,980.5 | 7.12× faster |
| clip | 3 elements | 1,205.0 | 168.6 | 7.15× faster |
| Output reuse: any | 8 × 3, float64 | 1,220.0 | 170.0 | 7.18× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,590.0 | 360.0 | 7.19× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,615.0 | 1,750.0 | 7.21× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,015.0 | 140.0 | 7.25× faster |
| zeros like | 3 elements | 697.4 | 96.0 | 7.26× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,620.0 | 360.0 | 7.28× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,100.0 | 700.0 | 7.29× faster |
| diagflat | 3 elements | 2,293.5 | 311.0 | 7.37× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,200.0 | 700.0 | 7.43× faster |
| interp.periodic | 3 elements | 6,261.0 | 837.5 | 7.48× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 200.0 | 7.50× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 13,080.0 | 1,730.0 | 7.56× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,900.0 | 250.0 | 7.60× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,800.0 | 500.0 | 7.60× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 13,920.0 | 1,810.0 | 7.69× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,310.0 | 170.0 | 7.71× faster |
| indices | 2 × 2 | 1,544.0 | 200.0 | 7.72× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,110.0 | 270.0 | 7.81× faster |
| cumprod | 3 elements | 860.8 | 109.7 | 7.85× faster |
| linspace: dtype=float64 | 8 samples | 3,015.0 | 380.0 | 7.93× faster |
| amax | 3 elements | 856.4 | 107.5 | 7.97× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,600.0 | 450.0 | 8.00× faster |
| amin | 3 elements | 901.4 | 112.2 | 8.03× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,210.0 | 150.0 | 8.07× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,130.0 | 140.0 | 8.07× faster |
| Arguments: index memoryview | 8 × 3, float64 | 975.0 | 120.0 | 8.12× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,310.0 | 160.0 | 8.19× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,760.0 | 210.0 | 8.38× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,760.0 | 210.0 | 8.38× faster |
| linspace: dtype=bool | 8 samples | 3,190.0 | 380.0 | 8.39× faster |
| isposinf | 3 elements | 1,041.0 | 123.5 | 8.43× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 300.0 | 8.67× faster |
| 3D vector squared distance | pre-existing rows | 675.9 | 76.9 | 8.79× faster |
| squared distance | 3 elements | 667.3 | 74.9 | 8.91× faster |
| linspace | 1,024 elements | 3,242.2 | 360.8 | 8.99× faster |
| roll | 1,024 elements | 3,898.0 | 433.0 | 9.00× faster |
| linspace: endpoint=False | 8 samples | 2,445.0 | 270.0 | 9.06× faster |
| 2D vector squared distance | pre-existing rows | 679.1 | 74.9 | 9.07× faster |
| distance | 3 elements | 1,090.1 | 118.5 | 9.20× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 400.0 | 9.25× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,550.0 | 700.0 | 9.36× faster |
| sum | 3 elements | 940.0 | 99.9 | 9.41× faster |
| nansum | 3 elements, finite/NaN | 2,231.0 | 236.0 | 9.45× faster |
| Output reuse: any | 512 × 3, float64 | 4,570.0 | 480.0 | 9.52× faster |
| linspace: retstep=True | 8 samples | 2,755.0 | 285.0 | 9.67× faster |
| any | 1,024 elements | 1,610.0 | 165.5 | 9.73× faster |
| 2D vector distance | pre-existing rows | 1,145.0 | 117.3 | 9.76× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,250.0 | 230.0 | 9.78× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,850.0 | 700.0 | 9.79× faster |
| Output reuse: all | 512 × 3, float64 | 4,625.0 | 470.0 | 9.84× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,900.0 | 700.0 | 9.86× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,270.0 | 230.0 | 9.87× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,385.0 | 840.0 | 9.98× faster |
| random.randint | 3 elements | 2,496.0 | 250.0 | 9.98× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,000.0 | 700.0 | 10.00× faster |
| 3D vector distance | pre-existing rows | 1,142.7 | 112.7 | 10.14× faster |
| all | 3 elements | 1,075.8 | 105.6 | 10.19× faster |
| mean | 3 elements | 1,637.5 | 159.5 | 10.27× faster |
| linalg.norm | 3 elements | 802.7 | 78.1 | 10.28× faster |
| determinant | 3 × 3 | 1,520.6 | 147.6 | 10.30× faster |
| 2D vector length (norm) | pre-existing rows | 802.0 | 77.6 | 10.34× faster |
| 3D vector length (norm) | pre-existing rows | 806.6 | 78.0 | 10.34× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,880.0 | 180.0 | 10.44× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,350.0 | 700.0 | 10.50× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,450.0 | 700.0 | 10.64× faster |
| linalg.det | 3 × 3 | 1,512.6 | 139.7 | 10.83× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 14,090.0 | 1,300.0 | 10.84× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,890.0 | 170.0 | 11.12× faster |
| Output reuse: mean | 8 × 3, float64 | 2,230.0 | 200.0 | 11.15× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,900.0 | 600.0 | 11.50× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,000.0 | 600.0 | 11.67× faster |
| Output reuse: var | 8 × 3, float64 | 5,250.0 | 450.0 | 11.67× faster |
| tile | 3 elements | 1,673.0 | 143.0 | 11.70× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,560.0 | 130.0 | 12.00× faster |
| argwhere | 3 elements | 1,357.1 | 109.6 | 12.38× faster |
| mean method: out | 512 × 4 × 3, float64 | 28,030.0 | 2,250.0 | 12.46× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 200.0 | 12.50× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,500.0 | 600.0 | 12.50× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 28,020.0 | 2,240.0 | 12.51× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,900.0 | 550.0 | 12.55× faster |
| unique: return counts | 8 elements | 4,900.0 | 390.0 | 12.56× faster |
| Output reuse: std | 8 × 3, float64 | 5,580.0 | 440.0 | 12.68× faster |
| mean function: out | 512 × 4 × 3, float64 | 26,940.0 | 2,080.0 | 12.95× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 26,980.0 | 2,080.0 | 12.97× faster |
| nanmax | 3 elements, finite/NaN | 1,584.0 | 122.0 | 12.98× faster |
| 3D vector normalization | pre-existing rows | 1,240.1 | 95.0 | 13.05× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,635.0 | 200.0 | 13.18× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,600.0 | 500.0 | 13.20× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,365.0 | 630.0 | 13.28× faster |
| 2D vector normalization | pre-existing rows | 1,236.5 | 92.7 | 13.34× faster |
| nanmin | 3 elements, finite/NaN | 1,595.5 | 119.5 | 13.35× faster |
| roll | 3 elements | 3,611.0 | 268.5 | 13.45× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,400.0 | 400.0 | 13.50× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,900.0 | 500.0 | 13.80× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,945.0 | 140.0 | 13.89× faster |
| normalize | 3 elements | 1,263.3 | 90.6 | 13.94× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,000.0 | 500.0 | 14.00× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,745.0 | 550.0 | 14.08× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,650.0 | 400.0 | 14.12× faster |
| linspace | 3 elements | 2,636.1 | 185.1 | 14.24× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,350.0 | 500.0 | 14.70× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,350.0 | 500.0 | 14.70× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,500.0 | 170.0 | 14.71× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,215.0 | 1,690.0 | 14.92× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,500.0 | 500.0 | 15.00× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,050.0 | 400.0 | 15.12× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,100.0 | 400.0 | 15.25× faster |
| Array protocol: contains | 3 int64 elements | 911.2 | 59.7 | 15.26× faster |
| random.seed | seed value | 1,432.0 | 93.0 | 15.40× faster |
| Arguments: unique options | 8 elements | 8,815.0 | 570.0 | 15.46× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 26,355.0 | 1,690.0 | 15.59× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,300.0 | 400.0 | 15.75× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,300.0 | 400.0 | 15.75× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,540.0 | 350.0 | 15.83× faster |
| Arguments: unique equal nan | 8 elements | 4,770.0 | 300.0 | 15.90× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,400.0 | 400.0 | 16.00× faster |
| sum function: out | 512 × 4 × 3, float64 | 25,595.0 | 1,560.0 | 16.41× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 25,770.0 | 1,560.0 | 16.52× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,850.0 | 400.0 | 17.12× faster |
| Arguments: var correction | 8 × 3, float64 | 5,660.0 | 310.0 | 18.26× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,815.0 | 310.0 | 18.76× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,635.0 | 290.0 | 19.43× faster |
| Arguments: std dtype | 8 × 3, float64 | 6,010.0 | 300.0 | 20.03× faster |
| Arguments: std correction | 8 × 3, float64 | 6,010.0 | 300.0 | 20.03× faster |
| Output reuse: ptp | 512 × 3, float64 | 18,805.0 | 830.0 | 22.66× faster |
| std | 3 elements | 4,956.0 | 210.0 | 23.60× faster |
| unique | 3 elements | 4,800.0 | 190.6 | 25.18× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 17,280.0 | 660.0 | 26.18× faster |
| isclose | 3 elements | 7,956.0 | 267.5 | 29.74× faster |
| unique: axis=0, return index | 8 × 2 | 14,080.0 | 420.0 | 33.52× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 19,520.0 | 540.0 | 36.15× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 195,930.0 | 5,260.0 | 37.25× faster |
| unique: axis=0, return counts | 512 × 2 | 143,210.0 | 3,780.0 | 37.89× faster |
| unique: axis=0, return counts | 8 × 2 | 16,005.0 | 410.0 | 39.04× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 153,035.0 | 3,790.0 | 40.38× faster |
| unique: axis=0, return index | 512 × 2 | 145,325.0 | 3,450.0 | 42.12× faster |
| allclose | 3 elements | 9,047.0 | 180.5 | 50.12× faster |
| 3D vector cross product | pre-existing rows | 9,820.0 | 100.6 | 97.61× faster |
| cross | 3 elements | 9,801.0 | 97.1 | 100.94× faster |
| Array protocol: repr | 3 int64 elements | 11,191.0 | 86.7 | 129.08× faster |
| coplanar | 4 points | 13,188.5 | 69.5 | 189.76× faster |
| coplanar | 1,024 points | 772,049.0 | 986.5 | 782.61× faster |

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

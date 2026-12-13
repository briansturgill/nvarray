# nvarray full benchmark (arm64, windows)

**2026-12-12 21:15 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1988/1997**
Median nvarray vs NumPy: **2.38× faster** · Average nvarray vs NumPy: **4.11× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| 2D logical xor with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 2,100.0 | 2,300.0 | 1.10× slower |
| asarray **NumPy wins** | 1,024 elements | 78.0 | 84.0 | 1.08× slower |
| Output reuse: invert **NumPy wins** | 512 × 3, int64 | 460.0 | 495.0 | 1.08× slower |
| asarray **NumPy wins** | 3 elements | 79.5 | 83.0 | 1.04× slower |
| 2D exp finite-domain **NumPy wins** | 48 × 64, float64, reversed | 7,100.0 | 7,400.0 | 1.04× slower |
| Array method: tolist **NumPy wins** | 3 elements | 97.8 | 100.7 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 80.0 | 81.5 | 1.02× slower |
| ceil **NumPy wins** | 1,024 elements | 415.7 | 421.0 | 1.01× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 80.5 | 81.5 | 1.01× slower |
| Array method: tobytes | 1,024 elements | 201.2 | 192.6 | 1.04× faster |
| Arguments: asarray copy | 512 × 3, float64 | 100.0 | 95.0 | 1.05× faster |
| Array protocol: len | 1,024 int64 elements | 53.7 | 50.6 | 1.06× faster |
| Array protocol: len | 3 int64 elements | 53.9 | 50.7 | 1.06× faster |
| Output reuse: right shift | 512 × 3, int64 | 670.0 | 625.0 | 1.07× faster |
| Array protocol: reversed | 3 int64 elements | 219.2 | 204.1 | 1.07× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 6,900.0 | 6,400.0 | 1.08× faster |
| Array method: tobytes | 3 elements | 83.5 | 76.2 | 1.10× faster |
| Output reuse: left shift | 512 × 3, int64 | 680.0 | 620.0 | 1.10× faster |
| Arguments: asarray copy | 8 × 3, float64 | 110.0 | 100.0 | 1.10× faster |
| Arguments: astype copy | 8 × 3, float64 | 110.0 | 100.0 | 1.10× faster |
| Arguments: array copy | 512 × 3, float64 | 110.0 | 100.0 | 1.10× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 117.0 | 106.0 | 1.10× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,670.0 | 3,300.0 | 1.11× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,090.0 | 2,770.0 | 1.12× faster |
| Array method: transpose | 1,024 elements | 164.0 | 147.0 | 1.12× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 52,400.0 | 46,596.5 | 1.12× faster |
| Output reuse: isnan | 512 × 3, float64 | 450.0 | 400.0 | 1.12× faster |
| Output reuse: isinf | 512 × 3, float64 | 450.0 | 400.0 | 1.12× faster |
| Array method: tolist.rows | 3 × 3 float64 | 156.0 | 138.0 | 1.13× faster |
| Array method: transpose | 3 elements | 165.0 | 145.5 | 1.13× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 57,320.5 | 50,223.0 | 1.14× faster |
| Arguments: array copy | 8 × 3, float64 | 110.0 | 95.0 | 1.16× faster |
| hypot | 1,024 elements | 3,036.3 | 2,614.0 | 1.16× faster |
| integer minimum | 1,024 elements, int64 | 522.1 | 448.3 | 1.16× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 2,050.0 | 1.17× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,300.0 | 1,100.0 | 1.18× faster |
| integer remainder | 1,024 elements, int64 | 1,394.9 | 1,173.4 | 1.19× faster |
| integer mod | 1,024 elements, int64 | 1,395.7 | 1,173.8 | 1.19× faster |
| log2 | 1,024 elements | 3,115.0 | 2,607.5 | 1.19× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 2,000.0 | 1.20× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,400.0 | 2,000.0 | 1.20× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 1,000.0 | 1.20× faster |
| exp | 1,024 elements | 2,293.0 | 1,908.0 | 1.20× faster |
| bitwise not | 1,024 elements | 414.4 | 343.2 | 1.21× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,900.0 | 1.21× faster |
| floor | 1,024 elements | 414.4 | 342.3 | 1.21× faster |
| Array method: tolist | 1,024 elements | 12,240.0 | 10,102.5 | 1.21× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,497.1 | 1,234.0 | 1.21× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,410.9 | 1,159.4 | 1.22× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,900.0 | 3,200.0 | 1.22× faster |
| invert | 1,024 elements | 421.2 | 343.2 | 1.23× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,950.0 | 3,200.0 | 1.23× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 8,900.0 | 7,200.0 | 1.24× faster |
| integer absolute | 1,024 elements, int64 | 425.8 | 340.8 | 1.25× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| Arguments: fromiter count | 512 Python integers | 6,750.0 | 5,385.0 | 1.25× faster |
| fromiter | 1,024 elements | 13,188.0 | 10,514.0 | 1.25× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,205.0 | 4,940.0 | 1.26× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,200.0 | 1,750.0 | 1.26× faster |
| Array method: ravel | 3 elements | 95.6 | 75.8 | 1.26× faster |
| Array method: ravel | 1,024 elements | 95.5 | 75.7 | 1.26× faster |
| Arguments: astype copy | 512 × 3, float64 | 120.0 | 95.0 | 1.26× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,230.0 | 4,930.0 | 1.26× faster |
| Array method: prod | 1,024 elements | 1,691.0 | 1,337.5 | 1.26× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,750.0 | 3,755.0 | 1.26× faster |
| integer maximum | 1,024 elements, int64 | 542.1 | 428.4 | 1.27× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,500.0 | 7,500.0 | 1.27× faster |
| bitwise invert | 1,024 elements | 437.1 | 343.2 | 1.27× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,800.0 | 1.28× faster |
| integer negative | 1,024 elements, int64 | 418.9 | 327.7 | 1.28× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,720.0 | 3,680.0 | 1.28× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 2,100.0 | 1.29× faster |
| add | 3 elements | 248.3 | 193.1 | 1.29× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,400.0 | 7,300.0 | 1.29× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 11,600.0 | 9,000.0 | 1.29× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,450.0 | 7,300.0 | 1.29× faster |
| right shift | 1,024 elements | 522.0 | 403.0 | 1.30× faster |
| frombuffer.writable | 3 elements | 163.5 | 126.0 | 1.30× faster |
| integer operator.negative | 1,024 elements, int64 | 448.5 | 345.2 | 1.30× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11,350.0 | 8,700.0 | 1.30× faster |
| Output reuse: log | 512 × 3, float64 | 4,520.0 | 3,460.0 | 1.31× faster |
| float64 | scalar 1,024 | 104.0 | 79.5 | 1.31× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,725.0 | 11,990.0 | 1.31× faster |
| float64 | scalar 3 | 103.0 | 78.5 | 1.31× faster |
| nvarray | 3 elements | 119.8 | 91.3 | 1.31× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 52,380.0 | 39,903.5 | 1.31× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 47,232.0 | 35,948.5 | 1.31× faster |
| subtract | 3 elements | 261.2 | 198.7 | 1.31× faster |
| multiply | 3 elements | 253.4 | 192.2 | 1.32× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,660.0 | 2,775.0 | 1.32× faster |
| pow | 3 elements | 271.8 | 205.9 | 1.32× faster |
| power | 3 elements | 271.6 | 205.7 | 1.32× faster |
| Output reuse: logical not | 512 × 3, float64 | 820.0 | 620.0 | 1.32× faster |
| Output reuse: trunc | 512 × 3, float64 | 470.0 | 355.0 | 1.32× faster |
| Array method: reshape | 1,024 elements | 143.0 | 107.8 | 1.33× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,700.0 | 7,300.0 | 1.33× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,722.6 | 1,293.6 | 1.33× faster |
| left shift | 1,024 elements | 505.1 | 379.0 | 1.33× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,800.0 | 1.33× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,200.0 | 6,900.0 | 1.33× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 400.0 | 300.0 | 1.33× faster |
| Output reuse: floor | 512 × 3, float64 | 480.0 | 360.0 | 1.33× faster |
| bincount | 1,024 elements | 1,551.0 | 1,162.5 | 1.33× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,359.5 | 1,012.2 | 1.34× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 8,200.0 | 6,100.0 | 1.34× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 310.0 | 230.0 | 1.35× faster |
| true divide | 1,024 elements | 499.1 | 369.8 | 1.35× faster |
| divide | 1,024 elements | 510.7 | 378.1 | 1.35× faster |
| Output reuse: stack | 512 × 3, float64 | 4,460.0 | 3,300.0 | 1.35× faster |
| isinf | 1,024 elements | 423.5 | 313.0 | 1.35× faster |
| integer add | 1,024 elements, int64 | 499.4 | 368.4 | 1.36× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,500.0 | 1,100.0 | 1.36× faster |
| integer operator.invert | 1,024 elements, int64 | 439.0 | 321.8 | 1.36× faster |
| integer divmod | 1,024 elements, int64 | 1,971.1 | 1,444.7 | 1.36× faster |
| operator.right shift | 1,024 elements | 561.9 | 408.8 | 1.37× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,200.0 | 1,600.0 | 1.38× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 550.0 | 400.0 | 1.38× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,000.0 | 8,700.0 | 1.38× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,950.0 | 8,650.0 | 1.38× faster |
| operator.divmod | 1,024 elements | 2,035.9 | 1,469.9 | 1.39× faster |
| Output reuse: sign | 512 × 3, float64 | 1,040.0 | 750.0 | 1.39× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 860.0 | 620.0 | 1.39× faster |
| Output reuse: sqrt | 512 × 3, float64 | 820.0 | 590.0 | 1.39× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,600.0 | 1,150.0 | 1.39× faster |
| Output reuse: arccos | 512 × 3, float64 | 5,480.0 | 3,935.0 | 1.39× faster |
| Output reuse: log2 | 8 × 3, float64 | 300.0 | 215.0 | 1.40× faster |
| isnan | 1,024 elements | 428.5 | 307.0 | 1.40× faster |
| Output reuse: cos | 512 × 3, float64 | 4,400.0 | 3,150.0 | 1.40× faster |
| integer floor divide | 1,024 elements, int64 | 1,411.3 | 1,009.4 | 1.40× faster |
| integer operator.absolute | 1,024 elements, int64 | 445.9 | 318.6 | 1.40× faster |
| integer abs | 1,024 elements, int64 | 452.5 | 323.3 | 1.40× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,900.0 | 11,360.0 | 1.40× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| Output reuse: degrees | 8 × 3, float64 | 280.0 | 200.0 | 1.40× faster |
| remainder | 3 elements | 282.5 | 201.6 | 1.40× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 8,500.0 | 6,050.0 | 1.40× faster |
| Output reuse: exp | 512 × 3, float64 | 3,400.0 | 2,420.0 | 1.40× faster |
| integer operator.add | 1,024 elements, int64 | 486.4 | 345.3 | 1.41× faster |
| iterable | 1,024 elements | 110.0 | 78.0 | 1.41× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 1,700.0 | 1.41× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,400.0 | 1,700.0 | 1.41× faster |
| zeros | 3 elements | 120.0 | 85.0 | 1.41× faster |
| Output reuse: divmod | 8 × 3, float64 | 890.0 | 630.0 | 1.41× faster |
| Arguments: bincount weights | 512 elements | 1,060.0 | 750.0 | 1.41× faster |
| Output reuse: tan | 512 × 3, float64 | 4,570.0 | 3,230.0 | 1.41× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,400.0 | 2,400.0 | 1.42× faster |
| iterable | 3 elements | 110.5 | 78.0 | 1.42× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,200.0 | 1,550.0 | 1.42× faster |
| mod | 3 elements | 285.9 | 200.9 | 1.42× faster |
| frombuffer.writable | 1,024 elements | 178.5 | 125.0 | 1.43× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,500.0 | 1,750.0 | 1.43× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,000.0 | 1,400.0 | 1.43× faster |
| Output reuse: log | 8 × 3, float64 | 300.0 | 210.0 | 1.43× faster |
| Output reuse: power | 512 × 3, float64 | 11,120.0 | 7,775.0 | 1.43× faster |
| integer not equal | 1,024 elements, int64 | 471.8 | 329.3 | 1.43× faster |
| operator.floordiv | 1,024 elements | 1,494.1 | 1,042.3 | 1.43× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 2,300.0 | 1.43× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,300.0 | 1,600.0 | 1.44× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,500.0 | 1.44× faster |
| 3D vector addition | pre-existing rows | 261.0 | 181.1 | 1.44× faster |
| maximum | 1,024 elements | 498.7 | 346.0 | 1.44× faster |
| Array method: reshape | 3 elements | 142.8 | 99.0 | 1.44× faster |
| 2D vector addition | pre-existing rows | 260.8 | 180.8 | 1.44× faster |
| trunc | 1,024 elements | 444.5 | 308.0 | 1.44× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,900.0 | 2,700.0 | 1.44× faster |
| Output reuse: logical not | 8 × 3, float64 | 260.0 | 180.0 | 1.44× faster |
| nvarray | 1,024 elements | 241.3 | 166.9 | 1.45× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 16,495.0 | 11,395.0 | 1.45× faster |
| zeros | 1,024 elements | 242.0 | 166.9 | 1.45× faster |
| Output reuse: exp | 8 × 3, float64 | 290.0 | 200.0 | 1.45× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,000.0 | 9,650.0 | 1.45× faster |
| integer greater equal | 1,024 elements, int64 | 444.1 | 305.7 | 1.45× faster |
| pow | 1,024 elements | 6,825.2 | 4,685.2 | 1.46× faster |
| operator.left shift | 1,024 elements | 537.6 | 368.8 | 1.46× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 8,900.0 | 6,100.0 | 1.46× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,800.0 | 2,600.0 | 1.46× faster |
| concatenate | 3 elements | 414.0 | 283.0 | 1.46× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,500.0 | 1.47× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 440.0 | 300.0 | 1.47× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 440.0 | 300.0 | 1.47× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,500.0 | 1,700.0 | 1.47× faster |
| fmin | 1,024 elements | 526.5 | 357.5 | 1.47× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 2,100.0 | 1.48× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 2,100.0 | 1.48× faster |
| true divide | 3 elements | 241.9 | 163.8 | 1.48× faster |
| 3D vector subtraction | pre-existing rows | 273.5 | 185.1 | 1.48× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,000.0 | 2,700.0 | 1.48× faster |
| integer less equal | 1,024 elements, int64 | 435.3 | 293.8 | 1.48× faster |
| divide | 3 elements | 243.0 | 163.8 | 1.48× faster |
| fmax | 1,024 elements | 529.0 | 356.0 | 1.49× faster |
| minimum | 1,024 elements | 516.4 | 347.4 | 1.49× faster |
| Output reuse: sin | 512 × 3, float64 | 4,540.0 | 3,050.0 | 1.49× faster |
| integer less | 1,024 elements, int64 | 431.8 | 289.7 | 1.49× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 8,800.0 | 5,900.0 | 1.49× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 440.0 | 295.0 | 1.49× faster |
| log | 1,024 elements | 3,404.5 | 2,279.0 | 1.49× faster |
| 3D vector component-wise multiplication | pre-existing rows | 259.9 | 173.6 | 1.50× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 500.0 | 1.50× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 500.0 | 1.50× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 500.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,600.0 | 1.50× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 750.0 | 500.0 | 1.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,900.0 | 2,600.0 | 1.50× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,400.0 | 1,600.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 450.0 | 300.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 300.0 | 200.0 | 1.50× faster |
| Arguments: fromiter count | 8 Python integers | 510.0 | 340.0 | 1.50× faster |
| fmin.different | 1,024 elements | 494.5 | 329.5 | 1.50× faster |
| frombuffer | 1,024 elements | 175.0 | 116.5 | 1.50× faster |
| floor divide | 3 elements | 272.0 | 180.7 | 1.51× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 670.0 | 445.0 | 1.51× faster |
| integer greater | 1,024 elements, int64 | 436.2 | 289.1 | 1.51× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,800.0 | 8,450.0 | 1.51× faster |
| interp | 1,024 elements | 4,800.0 | 3,167.0 | 1.52× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,290.0 | 1,510.0 | 1.52× faster |
| Output reuse: isfinite | 512 × 3, float64 | 440.0 | 290.0 | 1.52× faster |
| multiply | 1,024 elements | 486.9 | 320.8 | 1.52× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,260.2 | 1,488.1 | 1.52× faster |
| Arguments: take clip | 8 × 3, float64 | 700.0 | 460.0 | 1.52× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 670.0 | 440.0 | 1.52× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,490.0 | 4,260.0 | 1.52× faster |
| empty | 3 elements | 126.0 | 82.7 | 1.52× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 2,100.0 | 1.52× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 900.0 | 590.0 | 1.53× faster |
| 2D vector subtraction | pre-existing rows | 264.7 | 173.3 | 1.53× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,200.0 | 1,440.0 | 1.53× faster |
| subtract | 1,024 elements | 491.3 | 321.3 | 1.53× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,600.0 | 1,700.0 | 1.53× faster |
| 2D vector component-wise multiplication | pre-existing rows | 262.0 | 171.2 | 1.53× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 13,050.0 | 8,500.0 | 1.54× faster |
| negative | 1,024 elements | 409.8 | 266.5 | 1.54× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 650.0 | 1.54× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 650.0 | 1.54× faster |
| power | 1,024 elements | 7,206.8 | 4,682.6 | 1.54× faster |
| arctan | 1,024 elements | 3,695.5 | 2,400.5 | 1.54× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,590.0 | 2,980.0 | 1.54× faster |
| around.decimals | 1,024 elements | 2,240.5 | 1,452.5 | 1.54× faster |
| array | 3 elements | 224.9 | 145.8 | 1.54× faster |
| ndim | 1,024 elements | 156.0 | 101.0 | 1.54× faster |
| in-place floor divide | 1,024 elements | 1,700.0 | 1,100.0 | 1.55× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 680.0 | 440.0 | 1.55× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 9,900.0 | 6,400.0 | 1.55× faster |
| empty | 1,024 elements | 139.8 | 90.3 | 1.55× faster |
| Output reuse: ceil | 512 × 3, float64 | 480.0 | 310.0 | 1.55× faster |
| square | 3 elements | 254.0 | 164.0 | 1.55× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 2,000.0 | 1.55× faster |
| frombuffer | 3 elements | 191.5 | 123.5 | 1.55× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,800.0 | 1,800.0 | 1.56× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 450.0 | 1.56× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,350.0 | 1.56× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,800.0 | 1.56× faster |
| where(condition): 1d | 8 elements | 265.0 | 170.0 | 1.56× faster |
| add | 1,024 elements | 483.0 | 309.6 | 1.56× faster |
| integer equal | 1,024 elements, int64 | 456.7 | 292.6 | 1.56× faster |
| fromiter | 3 elements | 379.5 | 243.0 | 1.56× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 13,900.0 | 8,900.0 | 1.56× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,000.0 | 3,200.0 | 1.56× faster |
| Arguments: transpose axes | 8 × 3, float64 | 360.0 | 230.0 | 1.57× faster |
| Arguments: transpose axes | 512 × 3, float64 | 360.0 | 230.0 | 1.57× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,050.0 | 670.0 | 1.57× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,550.0 | 8,000.0 | 1.57× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,100.0 | 5,800.0 | 1.57× faster |
| interp.periodic | 1,024 elements | 25,748.0 | 16,398.5 | 1.57× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 13,350.0 | 8,500.0 | 1.57× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,400.0 | 1.57× faster |
| trunc | 3 elements | 258.5 | 164.0 | 1.58× faster |
| abs | 1,024 elements | 413.8 | 262.4 | 1.58× faster |
| Output reuse: cos | 8 × 3, float64 | 300.0 | 190.0 | 1.58× faster |
| copysign | 3 elements | 270.5 | 171.0 | 1.58× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,350.0 | 7,800.0 | 1.58× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.0 | 1,700.0 | 1.59× faster |
| Output reuse: square | 8 × 3, float64 | 270.0 | 170.0 | 1.59× faster |
| Output reuse: round | 512 × 3, float64 | 890.0 | 560.0 | 1.59× faster |
| Output reuse: log10 | 8 × 3, float64 | 350.0 | 220.0 | 1.59× faster |
| Output reuse: arcsin | 8 × 3, float64 | 350.0 | 220.0 | 1.59× faster |
| absolute | 1,024 elements | 418.8 | 263.1 | 1.59× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,350.0 | 2,100.0 | 1.60× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,800.0 | 8,650.0 | 1.60× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 14,200.0 | 8,900.0 | 1.60× faster |
| ndim | 3 elements | 157.5 | 98.5 | 1.60× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 2,000.0 | 1.60× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 500.0 | 1.60× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 800.0 | 500.0 | 1.60× faster |
| Output reuse: expm1 | 8 × 3, float64 | 320.0 | 200.0 | 1.60× faster |
| cos | 1,024 elements | 2,895.9 | 1,806.3 | 1.60× faster |
| Output reuse: rint | 512 × 3, float64 | 465.0 | 290.0 | 1.60× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 13,000.0 | 8,100.0 | 1.60× faster |
| Arguments: empty like shape | 8 × 3, float64 | 290.0 | 180.0 | 1.61× faster |
| integer operator.greater | 1,024 elements, int64 | 455.1 | 282.1 | 1.61× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,100.0 | 8,100.0 | 1.62× faster |
| Output reuse: radians | 8 × 3, float64 | 275.0 | 170.0 | 1.62× faster |
| sqrt | 1,024 elements | 637.7 | 394.2 | 1.62× faster |
| squeeze | 1 × 3 | 267.0 | 165.0 | 1.62× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 12,800.0 | 7,900.0 | 1.62× faster |
| Output reuse: square | 512 × 3, float64 | 470.0 | 290.0 | 1.62× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,600.0 | 1,600.0 | 1.62× faster |
| Output reuse: trunc | 8 × 3, float64 | 260.0 | 160.0 | 1.62× faster |
| Output reuse: amax | 512 × 3, float64 | 9,290.0 | 5,700.0 | 1.63× faster |
| prod | 1,024 elements | 2,135.5 | 1,307.5 | 1.63× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 2,200.0 | 1.64× faster |
| Output reuse: log1p | 8 × 3, float64 | 360.0 | 220.0 | 1.64× faster |
| Output reuse: signbit | 512 × 3, float64 | 410.0 | 250.0 | 1.64× faster |
| integer operator.not equal | 1,024 elements, int64 | 499.3 | 304.3 | 1.64× faster |
| vecdot | 1,024 elements | 890.0 | 542.0 | 1.64× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 1,400.0 | 1.64× faster |
| arcsin | 1,024 elements | 4,216.0 | 2,563.5 | 1.64× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,000.0 | 7,900.0 | 1.65× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,200.0 | 8,000.0 | 1.65× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 330.0 | 200.0 | 1.65× faster |
| Output reuse: arctan | 8 × 3, float64 | 330.0 | 200.0 | 1.65× faster |
| var | 3 elements | 4,575.0 | 2,771.5 | 1.65× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,840.0 | 1,110.0 | 1.66× faster |
| fabs | 3 elements | 259.5 | 156.5 | 1.66× faster |
| empty like | 3 elements | 206.0 | 124.0 | 1.66× faster |
| fmin | 3 elements | 285.5 | 171.5 | 1.66× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,067.6 | 2,440.8 | 1.67× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,500.0 | 6,300.0 | 1.67× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 500.0 | 300.0 | 1.67× faster |
| Arguments: empty like shape | 512 × 3, float64 | 300.0 | 180.0 | 1.67× faster |
| Array method: flatten | 3 elements | 164.3 | 98.4 | 1.67× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,700.0 | 7,600.0 | 1.67× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,200.0 | 6,100.0 | 1.67× faster |
| integer operator.equal | 1,024 elements, int64 | 449.4 | 268.5 | 1.67× faster |
| diagonal | 1 × 3 | 446.5 | 266.5 | 1.68× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,350.0 | 1,400.0 | 1.68× faster |
| var | 1,024 elements | 5,546.0 | 3,300.5 | 1.68× faster |
| integer operator.less equal | 1,024 elements, int64 | 450.8 | 267.6 | 1.68× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,400.0 | 7,950.0 | 1.69× faster |
| flip | 3 elements | 357.5 | 212.0 | 1.69× faster |
| integer operator.less | 1,024 elements, int64 | 472.7 | 279.7 | 1.69× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 13,100.0 | 7,750.0 | 1.69× faster |
| integer floor divide | 3 elements, int64 | 260.9 | 154.2 | 1.69× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,300.0 | 1.69× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,300.0 | 1.69× faster |
| Output reuse: abs | 512 × 3, float64 | 440.0 | 260.0 | 1.69× faster |
| expm1 | 1,024 elements | 2,985.5 | 1,764.0 | 1.69× faster |
| tan | 1,024 elements | 3,708.2 | 2,186.4 | 1.70× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,800.0 | 1,650.0 | 1.70× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,550.0 | 1,500.0 | 1.70× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 850.0 | 500.0 | 1.70× faster |
| Output reuse: divide | 512 × 3, float64 | 680.0 | 400.0 | 1.70× faster |
| Output reuse: clip | 512 × 3, float64 | 2,415.0 | 1,420.0 | 1.70× faster |
| integer not equal | 3 elements, int64 | 253.8 | 149.0 | 1.70× faster |
| sqrt out | 512 elements | 460.0 | 270.0 | 1.70× faster |
| fmax | 3 elements | 289.0 | 169.5 | 1.71× faster |
| signbit | 3 elements | 267.0 | 156.5 | 1.71× faster |
| Array method: copy | 3 elements | 161.3 | 94.5 | 1.71× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,150.0 | 7,700.0 | 1.71× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,420.0 | 830.0 | 1.71× faster |
| flip | 1,024 elements | 363.0 | 212.0 | 1.71× faster |
| logical xor | 3 elements | 249.4 | 145.5 | 1.71× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 700.0 | 1.71× faster |
| Output reuse: amin | 512 × 3, float64 | 9,280.0 | 5,390.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,800.0 | 1.72× faster |
| Output reuse: maximum | 512 × 3, float64 | 950.0 | 550.0 | 1.73× faster |
| expm1 | 3 elements | 258.5 | 149.5 | 1.73× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,280.0 | 740.0 | 1.73× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 13,500.0 | 7,800.0 | 1.73× faster |
| round.decimals | 1,024 elements | 2,309.0 | 1,333.0 | 1.73× faster |
| integer less | 3 elements, int64 | 253.4 | 146.2 | 1.73× faster |
| log1p | 1,024 elements | 4,861.5 | 2,802.5 | 1.73× faster |
| diagonal | 32 × 32 | 468.0 | 269.0 | 1.74× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,550.0 | 1.74× faster |
| integer power | 3 elements, int64 | 250.9 | 144.0 | 1.74× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,440.0 | 4,270.0 | 1.74× faster |
| bitwise and | 1,024 elements | 471.1 | 269.9 | 1.75× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,470.0 | 3,130.0 | 1.75× faster |
| atleast 1d | 3 elements | 233.5 | 133.5 | 1.75× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| where(condition): 2d | 8 × 2 | 455.0 | 260.0 | 1.75× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 700.0 | 400.0 | 1.75× faster |
| in-place right shift | 1,024 elements | 700.0 | 400.0 | 1.75× faster |
| integer operator.greater equal | 1,024 elements, int64 | 469.5 | 268.2 | 1.75× faster |
| ones | 1,024 elements | 736.8 | 420.6 | 1.75× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 11,050.0 | 6,300.0 | 1.75× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,700.0 | 6,100.0 | 1.75× faster |
| arctan | 3 elements | 275.0 | 156.5 | 1.76× faster |
| Output reuse: right shift | 8 × 3, int64 | 440.0 | 250.0 | 1.76× faster |
| logical or | 3 elements | 256.7 | 145.7 | 1.76× faster |
| Output reuse: sinh | 8 × 3, float64 | 370.0 | 210.0 | 1.76× faster |
| atleast 1d | 1,024 elements | 233.5 | 132.5 | 1.76× faster |
| Arguments: searchsorted right | 512 elements | 670.0 | 380.0 | 1.76× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,700.0 | 1.76× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 1,700.0 | 1.76× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,000.0 | 1,700.0 | 1.76× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,000.0 | 1,700.0 | 1.76× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,650.0 | 1,500.0 | 1.77× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,300.0 | 1.77× faster |
| square | 1,024 elements | 441.5 | 249.5 | 1.77× faster |
| sinh | 3 elements | 278.0 | 157.0 | 1.77× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,320.0 | 17,115.0 | 1.77× faster |
| logical not | 1,024 elements | 702.7 | 396.5 | 1.77× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 450.0 | 1.78× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 450.0 | 1.78× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 450.0 | 1.78× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 450.0 | 1.78× faster |
| Output reuse: minimum | 512 × 3, float64 | 960.0 | 540.0 | 1.78× faster |
| isfinite | 1,024 elements | 415.0 | 232.5 | 1.78× faster |
| exp | 3 elements | 261.5 | 146.5 | 1.78× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| Output reuse: positive | 8 × 3, float64 | 250.0 | 140.0 | 1.79× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,680.0 | 940.0 | 1.79× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,400.0 | 1,900.0 | 1.79× faster |
| integer equal | 3 elements, int64 | 249.9 | 139.5 | 1.79× faster |
| not equal | 1,024 elements | 584.7 | 326.1 | 1.79× faster |
| Output reuse: take | 8 × 3, float64 | 1,040.0 | 580.0 | 1.79× faster |
| greater equal | 3 elements | 261.0 | 145.5 | 1.79× faster |
| log | 3 elements | 257.5 | 143.5 | 1.79× faster |
| arange | 1,024 elements | 473.6 | 263.4 | 1.80× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 900.0 | 500.0 | 1.80× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 500.0 | 1.80× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 500.0 | 1.80× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 500.0 | 1.80× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 500.0 | 1.80× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| Arguments: take wrap | 8 × 3, float64 | 720.0 | 400.0 | 1.80× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,440.0 | 800.0 | 1.80× faster |
| Output reuse: left shift | 8 × 3, int64 | 450.0 | 250.0 | 1.80× faster |
| fmin.different | 3 elements | 256.5 | 142.5 | 1.80× faster |
| integer mod | 3 elements, int64 | 248.0 | 137.6 | 1.80× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 920.0 | 510.0 | 1.80× faster |
| 2D vector component-wise division | pre-existing rows | 256.2 | 141.9 | 1.81× faster |
| operator.divmod | 3 elements | 575.1 | 318.4 | 1.81× faster |
| log2 | 3 elements | 262.0 | 145.0 | 1.81× faster |
| Output reuse: negative | 512 × 3, float64 | 470.0 | 260.0 | 1.81× faster |
| rint | 3 elements | 258.5 | 143.0 | 1.81× faster |
| integer pow | 3 elements, int64 | 260.9 | 144.3 | 1.81× faster |
| not equal | 3 elements | 256.2 | 141.7 | 1.81× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,300.0 | 6,800.0 | 1.81× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,900.0 | 1,600.0 | 1.81× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| integer multiply | 3 elements, int64 | 249.7 | 137.3 | 1.82× faster |
| copysign | 1,024 elements | 709.5 | 390.0 | 1.82× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,100.0 | 2,800.0 | 1.82× faster |
| integer remainder | 3 elements, int64 | 251.1 | 137.8 | 1.82× faster |
| integer add | 3 elements, int64 | 259.0 | 142.1 | 1.82× faster |
| bitwise and | 3 elements | 247.7 | 135.6 | 1.83× faster |
| log1p | 3 elements | 264.0 | 144.5 | 1.83× faster |
| integer greater equal | 3 elements, int64 | 252.7 | 138.3 | 1.83× faster |
| degrees | 3 elements | 230.0 | 125.8 | 1.83× faster |
| Array protocol: unpickle | 3 int64 elements | 2,096.5 | 1,146.6 | 1.83× faster |
| integer less equal | 3 elements, int64 | 253.9 | 138.7 | 1.83× faster |
| bitwise xor | 3 elements | 260.3 | 142.1 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,100.0 | 600.0 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,100.0 | 600.0 | 1.83× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,200.0 | 1.83× faster |
| rad2deg | 3 elements | 230.2 | 125.5 | 1.83× faster |
| less | 3 elements | 257.1 | 140.1 | 1.84× faster |
| sign | 1,024 elements | 946.5 | 515.6 | 1.84× faster |
| bitwise or | 3 elements | 261.5 | 142.4 | 1.84× faster |
| right shift | 3 elements | 247.6 | 134.8 | 1.84× faster |
| full | 1,024 elements | 666.0 | 362.5 | 1.84× faster |
| bitwise xor | 1,024 elements | 471.4 | 255.8 | 1.84× faster |
| greater | 3 elements | 259.9 | 141.0 | 1.84× faster |
| integer subtract | 1,024 elements, int64 | 467.3 | 253.5 | 1.84× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,950.0 | 1,600.0 | 1.84× faster |
| sqrt out | 8 elements | 240.0 | 130.0 | 1.85× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,250.0 | 2,300.0 | 1.85× faster |
| log10 | 3 elements | 268.0 | 145.0 | 1.85× faster |
| bitwise or | 1,024 elements | 478.9 | 259.1 | 1.85× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,700.0 | 2,000.0 | 1.85× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,350.0 | 1.85× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,350.0 | 1.85× faster |
| Array method: astype | 3 elements | 201.6 | 108.7 | 1.85× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,400.0 | 1.86× faster |
| Output reuse: equal | 512 × 3, float64 | 780.0 | 420.0 | 1.86× faster |
| Output reuse: not equal | 512 × 3, float64 | 780.0 | 420.0 | 1.86× faster |
| Output reuse: less | 512 × 3, float64 | 780.0 | 420.0 | 1.86× faster |
| Output reuse: less equal | 512 × 3, float64 | 780.0 | 420.0 | 1.86× faster |
| Output reuse: greater | 512 × 3, float64 | 780.0 | 420.0 | 1.86× faster |
| Output reuse: greater equal | 512 × 3, float64 | 780.0 | 420.0 | 1.86× faster |
| 3D vector component-wise division | pre-existing rows | 267.9 | 144.1 | 1.86× faster |
| equal | 3 elements | 261.3 | 140.4 | 1.86× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 31,740.0 | 17,045.0 | 1.86× faster |
| deg2rad | 3 elements | 238.6 | 128.0 | 1.86× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 13,800.0 | 7,400.0 | 1.86× faster |
| arcsin | 3 elements | 272.5 | 146.0 | 1.87× faster |
| logical and | 3 elements | 257.4 | 137.6 | 1.87× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,900.0 | 1,550.0 | 1.87× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 16,190.0 | 8,650.0 | 1.87× faster |
| left shift | 3 elements | 252.9 | 135.1 | 1.87× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 750.0 | 400.0 | 1.88× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 750.0 | 400.0 | 1.88× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 400.0 | 1.88× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 400.0 | 1.88× faster |
| sin out | 8 elements | 300.0 | 160.0 | 1.88× faster |
| unique: return counts | 512 elements | 7,220.0 | 3,850.0 | 1.88× faster |
| size | 1,024 elements | 188.5 | 100.5 | 1.88× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,520.0 | 810.0 | 1.88× faster |
| size | 3 elements | 188.0 | 100.0 | 1.88× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,800.0 | 6,800.0 | 1.88× faster |
| Output reuse: sin | 8 × 3, float64 | 320.0 | 170.0 | 1.88× faster |
| Output reuse: tan | 8 × 3, float64 | 320.0 | 170.0 | 1.88× faster |
| Output reuse: floor divide | 8 × 3, float64 | 640.0 | 340.0 | 1.88× faster |
| empty like | 1,024 elements | 228.0 | 121.0 | 1.88× faster |
| nanmax | 1,024 elements, finite/NaN | 1,753.0 | 930.0 | 1.88× faster |
| arcsinh | 3 elements | 277.5 | 147.0 | 1.89× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,400.0 | 1,800.0 | 1.89× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,400.0 | 1,800.0 | 1.89× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 489.2 | 258.9 | 1.89× faster |
| signbit | 1,024 elements | 394.5 | 208.5 | 1.89× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,300.0 | 2,800.0 | 1.89× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,300.0 | 2,800.0 | 1.89× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,650.0 | 1,400.0 | 1.89× faster |
| integer subtract | 3 elements, int64 | 247.5 | 130.7 | 1.89× faster |
| divmod | 1,024 elements | 7,875.2 | 4,155.2 | 1.90× faster |
| sin out | 512 elements | 2,730.0 | 1,440.0 | 1.90× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 950.0 | 500.0 | 1.90× faster |
| ceil | 3 elements | 231.4 | 121.6 | 1.90× faster |
| Output reuse: power | 8 × 3, float64 | 590.0 | 310.0 | 1.90× faster |
| integer greater | 3 elements, int64 | 264.0 | 138.6 | 1.90× faster |
| arctan2 | 1,024 elements | 8,661.2 | 4,546.1 | 1.91× faster |
| radians | 3 elements | 232.2 | 121.7 | 1.91× faster |
| bincount | 3 elements | 270.0 | 141.5 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,100.0 | 5,800.0 | 1.91× faster |
| nanmin | 1,024 elements, finite/NaN | 1,777.0 | 926.0 | 1.92× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 495.7 | 257.8 | 1.92× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| Output reuse: abs | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| Output reuse: negative | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| Output reuse: sqrt | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| Output reuse: rint | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| Output reuse: invert | 8 × 3, int64 | 250.0 | 130.0 | 1.92× faster |
| unique | 1,024 elements | 12,662.0 | 6,579.7 | 1.92× faster |
| less equal | 3 elements | 270.5 | 140.4 | 1.93× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,400.0 | 2,800.0 | 1.93× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,400.0 | 2,800.0 | 1.93× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| floor divide | 1,024 elements | 7,505.6 | 3,884.9 | 1.93× faster |
| less | 1,024 elements | 585.1 | 302.6 | 1.93× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,200.0 | 1,650.0 | 1.94× faster |
| Output reuse: divmod | 512 × 3, float64 | 12,800.0 | 6,600.0 | 1.94× faster |
| operator.floordiv | 3 elements | 266.2 | 137.2 | 1.94× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,650.0 | 6,000.0 | 1.94× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,800.0 | 1.94× faster |
| isinf | 3 elements | 265.5 | 136.5 | 1.95× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,850.0 | 1.95× faster |
| isscalar | 1,024 elements | 438.0 | 225.0 | 1.95× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 1,900.0 | 1.95× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 34,975.0 | 17,960.0 | 1.95× faster |
| Arguments: bincount weights | 8 elements | 380.0 | 195.0 | 1.95× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,500.0 | 5,900.0 | 1.95× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,500.0 | 5,900.0 | 1.95× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,900.0 | 2,000.0 | 1.95× faster |
| Array method: copy | 1,024 elements | 359.4 | 184.1 | 1.95× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,550.0 | 1,300.0 | 1.96× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 239.8 | 122.1 | 1.96× faster |
| isfinite | 3 elements | 255.5 | 130.0 | 1.97× faster |
| arange | 3 elements | 259.0 | 131.6 | 1.97× faster |
| integer divmod | 3 elements, int64 | 573.3 | 291.2 | 1.97× faster |
| integer pow | 1,024 elements, int64 | 1,302.6 | 660.9 | 1.97× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 33,515.0 | 17,000.0 | 1.97× faster |
| logical and | 1,024 elements | 1,011.0 | 512.4 | 1.97× faster |
| equal | 1,024 elements | 584.5 | 295.9 | 1.98× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,360.0 | 1,700.0 | 1.98× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,400.0 | 4,750.0 | 1.98× faster |
| isnan | 3 elements | 259.0 | 130.5 | 1.98× faster |
| linspace: dtype=float64 | 512 samples | 3,300.0 | 1,660.0 | 1.99× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 835.0 | 420.0 | 1.99× faster |
| integer power | 1,024 elements, int64 | 1,305.7 | 656.0 | 1.99× faster |
| Arguments: sort descending | 512 × 3, float64 | 8,780.0 | 4,405.0 | 1.99× faster |
| repeat | 1,024 elements | 1,733.5 | 867.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 600.0 | 300.0 | 2.00× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,550.0 | 2.00× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,500.0 | 2,750.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 1,250.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,800.0 | 4,900.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,250.0 | 2.00× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 500.0 | 250.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 300.0 | 2.00× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,350.0 | 2.00× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 800.0 | 400.0 | 2.00× faster |
| in-place floor divide | 3 elements | 600.0 | 300.0 | 2.00× faster |
| in-place left shift | 1,024 elements | 800.0 | 400.0 | 2.00× faster |
| Arguments: astype dtype | 8 × 3, float64 | 240.0 | 120.0 | 2.00× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 600.0 | 300.0 | 2.00× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 340.0 | 170.0 | 2.00× faster |
| Output reuse: arccos | 8 × 3, float64 | 340.0 | 170.0 | 2.00× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 400.0 | 200.0 | 2.00× faster |
| Output reuse: floor | 8 × 3, float64 | 270.0 | 135.0 | 2.00× faster |
| Output reuse: ceil | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: isfinite | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: signbit | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Array method: flatten | 1,024 elements | 381.7 | 190.7 | 2.00× faster |
| greater | 1,024 elements | 587.7 | 293.4 | 2.00× faster |
| log10 | 1,024 elements | 4,713.5 | 2,350.0 | 2.01× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,050.0 | 3,000.0 | 2.02× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,470.0 | 1,720.0 | 2.02× faster |
| concatenate | 1,024 elements | 945.5 | 468.5 | 2.02× faster |
| Output reuse: copysign | 512 × 3, float64 | 970.0 | 480.0 | 2.02× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,500.0 | 4,700.0 | 2.02× faster |
| atleast 2d | 3 elements | 391.5 | 193.5 | 2.02× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,550.0 | 1,260.0 | 2.02× faster |
| isscalar | 3 elements | 443.0 | 218.5 | 2.03× faster |
| integer operator.equal | 3 elements, int64 | 266.3 | 131.2 | 2.03× faster |
| operator.xor | 1,024 elements | 501.4 | 247.0 | 2.03× faster |
| rint | 1,024 elements | 450.0 | 221.5 | 2.03× faster |
| Output reuse: concatenate | 8 × 3, float64 | 570.0 | 280.0 | 2.04× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,500.0 | 2,700.0 | 2.04× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,400.0 | 2,650.0 | 2.04× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,650.0 | 1,300.0 | 2.04× faster |
| squeeze | 1 × 16 × 64 | 259.0 | 127.0 | 2.04× faster |
| greater equal | 1,024 elements | 617.6 | 302.7 | 2.04× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,800.0 | 4,800.0 | 2.04× faster |
| operator.xor | 3 elements | 271.1 | 132.7 | 2.04× faster |
| atleast 2d | 1,024 elements | 394.5 | 193.0 | 2.04× faster |
| Array method: max | 1,024 elements | 508.6 | 248.2 | 2.05× faster |
| less equal | 1,024 elements | 589.6 | 287.7 | 2.05× faster |
| hypot | 3 elements | 254.8 | 124.2 | 2.05× faster |
| full like | 1,024 elements | 824.0 | 401.5 | 2.05× faster |
| integer operator.less | 3 elements, int64 | 267.1 | 130.1 | 2.05× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,700.0 | 1,800.0 | 2.06× faster |
| copy | 3 elements | 329.0 | 160.0 | 2.06× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,700.0 | 2.06× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,360.0 | 660.0 | 2.06× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,600.0 | 2.06× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 330.0 | 160.0 | 2.06× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,500.0 | 2,650.0 | 2.08× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,300.0 | 2.08× faster |
| floor | 3 elements | 243.0 | 117.0 | 2.08× faster |
| Output reuse: sign | 8 × 3, float64 | 270.0 | 130.0 | 2.08× faster |
| Output reuse: isnan | 8 × 3, float64 | 270.0 | 130.0 | 2.08× faster |
| Output reuse: fmax | 512 × 3, float64 | 810.0 | 390.0 | 2.08× faster |
| integer operator.power | 1,024 elements, int64 | 1,321.4 | 635.4 | 2.08× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,200.0 | 4,900.0 | 2.08× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,960.0 | 5,740.0 | 2.08× faster |
| linalg.norm | 1,024 elements | 1,211.1 | 580.7 | 2.09× faster |
| array split | 1,024 elements | 4,164.5 | 1,994.5 | 2.09× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,050.0 | 500.0 | 2.10× faster |
| Output reuse: add | 512 × 3, float64 | 630.0 | 300.0 | 2.10× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 2,080.0 | 990.0 | 2.10× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 820.0 | 390.0 | 2.10× faster |
| operator.left shift | 3 elements | 263.3 | 125.1 | 2.10× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,700.0 | 4,600.0 | 2.11× faster |
| integer multiply | 1,024 elements, int64 | 793.8 | 375.9 | 2.11× faster |
| invert | 3 elements | 231.1 | 109.4 | 2.11× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,200.0 | 5,300.0 | 2.11× faster |
| Output reuse: isinf | 8 × 3, float64 | 275.0 | 130.0 | 2.12× faster |
| integer operator.bitwise or | 3 elements, int64 | 264.4 | 124.9 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 1,600.0 | 2.12× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 800.0 | 2.12× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 850.0 | 400.0 | 2.12× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,400.0 | 1,600.0 | 2.12× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 850.0 | 400.0 | 2.12× faster |
| integer operator.power | 3 elements, int64 | 258.9 | 121.7 | 2.13× faster |
| round.decimals | 3 elements | 1,558.0 | 731.5 | 2.13× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 810.0 | 380.0 | 2.13× faster |
| Output reuse: fmin | 512 × 3, float64 | 810.0 | 380.0 | 2.13× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,350.0 | 1,100.0 | 2.14× faster |
| Output reuse: subtract | 512 × 3, float64 | 620.0 | 290.0 | 2.14× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,700.0 | 5,000.0 | 2.14× faster |
| integer operator.subtract | 1,024 elements, int64 | 505.8 | 236.2 | 2.14× faster |
| integer operator.not equal | 3 elements, int64 | 264.6 | 123.5 | 2.14× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,400.0 | 2.14× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,850.0 | 1,330.0 | 2.14× faster |
| Output reuse: vecdot | 8 × 3, float64 | 600.0 | 280.0 | 2.14× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,190.0 | 3,350.0 | 2.15× faster |
| arctan2 | 3 elements | 271.2 | 126.3 | 2.15× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,100.0 | 4,700.0 | 2.15× faster |
| shape | 1,024 elements | 179.5 | 83.5 | 2.15× faster |
| ones like | 1,024 elements | 958.0 | 445.5 | 2.15× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 990.0 | 460.0 | 2.15× faster |
| Array protocol: pickle | 3 int64 elements | 3,351.2 | 1,556.1 | 2.15× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| minimum | 3 elements | 257.1 | 119.2 | 2.16× faster |
| integer positive | 3 elements, int64 | 229.8 | 106.5 | 2.16× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 12,100.0 | 5,600.0 | 2.16× faster |
| operator.right shift | 3 elements | 268.6 | 124.3 | 2.16× faster |
| copy | 1,024 elements | 540.5 | 250.0 | 2.16× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,400.0 | 1,110.0 | 2.16× faster |
| indices | 32 × 32 | 2,408.5 | 1,113.5 | 2.16× faster |
| integer operator.less equal | 3 elements, int64 | 269.2 | 124.2 | 2.17× faster |
| normalize | 1,024 elements | 1,956.9 | 902.7 | 2.17× faster |
| maximum | 3 elements | 254.0 | 116.9 | 2.17× faster |
| around.decimals | 3 elements | 1,458.5 | 671.0 | 2.17× faster |
| integer negative | 3 elements, int64 | 239.5 | 110.1 | 2.18× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,100.0 | 2.18× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 15,500.0 | 7,100.0 | 2.18× faster |
| cos | 3 elements | 233.0 | 106.7 | 2.18× faster |
| Output reuse: floor divide | 512 × 3, float64 | 13,175.0 | 6,030.0 | 2.18× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,620.0 | 3,940.0 | 2.19× faster |
| result type | 3 elements | 154.5 | 70.6 | 2.19× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,850.0 | 1,300.0 | 2.19× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,850.0 | 1,300.0 | 2.19× faster |
| integer operator.add | 3 elements, int64 | 258.8 | 118.0 | 2.19× faster |
| result type | 1,024 elements | 154.0 | 70.2 | 2.19× faster |
| integer operator.greater | 3 elements, int64 | 278.4 | 126.9 | 2.19× faster |
| integer operator.multiply | 1,024 elements, int64 | 773.0 | 351.7 | 2.20× faster |
| integer operator.bitwise and | 3 elements, int64 | 273.9 | 124.5 | 2.20× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| logical not | 3 elements | 240.9 | 109.5 | 2.20× faster |
| integer positive | 1,024 elements, int64 | 437.0 | 198.1 | 2.21× faster |
| tan | 3 elements | 234.3 | 106.2 | 2.21× faster |
| where(condition): 1d | 512 elements | 1,170.0 | 530.0 | 2.21× faster |
| bitwise invert | 3 elements | 229.3 | 103.8 | 2.21× faster |
| sin | 3 elements | 243.0 | 110.0 | 2.21× faster |
| integer operator.subtract | 3 elements, int64 | 258.7 | 117.1 | 2.21× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,200.0 | 1,900.0 | 2.21× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,400.0 | 2.21× faster |
| shape | 3 elements | 185.0 | 83.5 | 2.22× faster |
| arccos | 3 elements | 237.8 | 107.3 | 2.22× faster |
| integer operator.greater equal | 3 elements, int64 | 277.1 | 124.8 | 2.22× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,000.0 | 900.0 | 2.22× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,000.0 | 900.0 | 2.22× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 15,800.0 | 7,100.0 | 2.23× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| Output reuse: fabs | 8 × 3, float64 | 290.0 | 130.0 | 2.23× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,800.0 | 1,700.0 | 2.24× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 1,700.0 | 2.24× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 850.0 | 2.24× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 1,250.0 | 2.24× faster |
| sin | 1,024 elements | 4,109.4 | 1,830.6 | 2.24× faster |
| array split | 3 elements | 3,590.5 | 1,597.5 | 2.25× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,600.0 | 1,600.0 | 2.25× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 800.0 | 2.25× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 400.0 | 2.25× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,150.0 | 1,400.0 | 2.25× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 400.0 | 2.25× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 400.0 | 2.25× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 400.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 400.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 400.0 | 2.25× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| Array method: min | 1,024 elements | 537.7 | 238.7 | 2.25× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,330.0 | 590.0 | 2.25× faster |
| transpose | 16 × 64 | 282.0 | 125.0 | 2.26× faster |
| positive | 3 elements | 231.0 | 102.3 | 2.26× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 565.0 | 250.0 | 2.26× faster |
| split | 1,024 elements | 4,466.0 | 1,976.0 | 2.26× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,040.0 | 460.0 | 2.26× faster |
| integer operator.multiply | 3 elements, int64 | 259.7 | 114.8 | 2.26× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,020.0 | 450.0 | 2.27× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,200.0 | 1,850.0 | 2.27× faster |
| transpose | 1 × 3 | 280.0 | 123.0 | 2.28× faster |
| integer abs | 3 elements, int64 | 228.1 | 100.2 | 2.28× faster |
| integer absolute | 3 elements, int64 | 229.3 | 100.4 | 2.28× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,400.0 | 2,800.0 | 2.29× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 700.0 | 2.29× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,600.0 | 700.0 | 2.29× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,600.0 | 700.0 | 2.29× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 350.0 | 2.29× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,040.0 | 455.0 | 2.29× faster |
| bool | scalar 3 | 175.0 | 76.5 | 2.29× faster |
| integer minimum | 3 elements, int64 | 248.2 | 108.4 | 2.29× faster |
| Output reuse: sum | 512 × 3, float64 | 4,030.0 | 1,760.0 | 2.29× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,750.0 | 1,200.0 | 2.29× faster |
| Arguments: interp period | 512 elements | 10,810.0 | 4,710.0 | 2.30× faster |
| Array method: all | 1,024 elements | 1,140.2 | 496.0 | 2.30× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,650.0 | 6,800.0 | 2.30× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 297.0 | 129.0 | 2.30× faster |
| Output reuse: add | 8 × 3, float64 | 415.0 | 180.0 | 2.31× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| sign | 3 elements | 234.1 | 101.4 | 2.31× faster |
| Output reuse: multiply | 512 × 3, float64 | 670.0 | 290.0 | 2.31× faster |
| bitwise not | 3 elements | 239.9 | 103.5 | 2.32× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,020.0 | 440.0 | 2.32× faster |
| integer maximum | 3 elements, int64 | 262.8 | 113.3 | 2.32× faster |
| 3D vector absolute value | pre-existing rows | 233.7 | 100.6 | 2.32× faster |
| bool | scalar 1,024 | 179.0 | 77.0 | 2.32× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 700.0 | 300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 700.0 | 300.0 | 2.33× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,100.0 | 900.0 | 2.33× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,900.0 | 2,100.0 | 2.33× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,900.0 | 2,100.0 | 2.33× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 630.0 | 270.0 | 2.33× faster |
| Output reuse: round | 8 × 3, float64 | 620.0 | 265.0 | 2.34× faster |
| linspace: retstep=True | 512 samples | 3,110.0 | 1,325.0 | 2.35× faster |
| integer operator.remainder | 3 elements, int64 | 284.8 | 121.1 | 2.35× faster |
| unravel index | 3 elements | 500.5 | 212.5 | 2.36× faster |
| arccos | 1,024 elements | 4,306.0 | 1,826.9 | 2.36× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 590.0 | 250.0 | 2.36× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 16,100.0 | 6,800.0 | 2.37× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 950.0 | 400.0 | 2.38× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 950.0 | 400.0 | 2.38× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,000.0 | 6,300.0 | 2.38× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,000.0 | 6,300.0 | 2.38× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,300.0 | 6,400.0 | 2.39× faster |
| count nonzero | 3 elements | 235.5 | 98.5 | 2.39× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 14,950.0 | 6,250.0 | 2.39× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,800.0 | 6,600.0 | 2.39× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 16,050.0 | 6,700.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 600.0 | 250.0 | 2.40× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| Output reuse: subtract | 8 × 3, float64 | 410.0 | 170.0 | 2.41× faster |
| Output reuse: multiply | 8 × 3, float64 | 410.0 | 170.0 | 2.41× faster |
| Output reuse: divide | 8 × 3, float64 | 410.0 | 170.0 | 2.41× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 700.0 | 2.43× faster |
| integer operator.positive | 1,024 elements, int64 | 463.3 | 190.5 | 2.43× faster |
| linspace: dtype=bool | 512 samples | 3,960.0 | 1,620.0 | 2.44× faster |
| abs | 3 elements | 234.5 | 95.9 | 2.45× faster |
| frombuffer.offset | 1,024 elements | 340.0 | 139.0 | 2.45× faster |
| Output reuse: hypot | 8 × 3, float64 | 490.0 | 200.0 | 2.45× faster |
| absolute | 3 elements | 249.3 | 101.5 | 2.46× faster |
| linspace: dtype=int64 | 512 samples | 4,080.0 | 1,660.0 | 2.46× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,450.0 | 1,400.0 | 2.46× faster |
| Output reuse: fmax | 8 × 3, float64 | 420.0 | 170.0 | 2.47× faster |
| sinh | 1,024 elements | 5,776.0 | 2,329.0 | 2.48× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,450.0 | 2,600.0 | 2.48× faster |
| negative | 3 elements | 245.8 | 98.7 | 2.49× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,600.0 | 6,250.0 | 2.50× faster |
| integer operator.negative | 3 elements, int64 | 246.3 | 98.6 | 2.50× faster |
| arcsinh | 1,024 elements | 7,241.5 | 2,897.0 | 2.50× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,750.0 | 1,500.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,250.0 | 1,300.0 | 2.50× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,000.0 | 800.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 500.0 | 200.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| in-place bitwise xor | 3 elements | 500.0 | 200.0 | 2.50× faster |
| in-place right shift | 3 elements | 500.0 | 200.0 | 2.50× faster |
| Arguments: tobytes order | 8 × 3, float64 | 275.0 | 110.0 | 2.50× faster |
| sqrt | 3 elements | 236.1 | 94.4 | 2.50× faster |
| Output reuse: remainder | 512 × 3, float64 | 13,160.0 | 5,250.0 | 2.51× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,300.0 | 6,100.0 | 2.51× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,300.0 | 6,100.0 | 2.51× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,300.0 | 6,100.0 | 2.51× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,700.0 | 6,250.0 | 2.51× faster |
| Output reuse: sinh | 512 × 3, float64 | 7,540.0 | 3,000.0 | 2.51× faster |
| split | 3 elements | 4,011.0 | 1,590.0 | 2.52× faster |
| remainder | 1,024 elements | 7,548.1 | 2,988.9 | 2.53× faster |
| column stack | 1,024 elements | 2,331.0 | 922.0 | 2.53× faster |
| take | 1,024 elements | 2,435.5 | 961.0 | 2.53× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 16,000.0 | 6,300.0 | 2.54× faster |
| 3D vector unary plus | pre-existing rows | 249.9 | 98.2 | 2.54× faster |
| mod | 1,024 elements | 7,511.6 | 2,951.4 | 2.55× faster |
| Output reuse: fmin | 8 × 3, float64 | 420.0 | 165.0 | 2.55× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,800.0 | 6,200.0 | 2.55× faster |
| Array method: min | 3 elements | 402.0 | 157.7 | 2.55× faster |
| Array protocol: reversed | 1,024 int64 elements | 20,733.5 | 8,126.6 | 2.55× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,380.0 | 930.0 | 2.56× faster |
| Output reuse: remainder | 8 × 3, float64 | 640.0 | 250.0 | 2.56× faster |
| where | 1,024 elements | 1,179.4 | 460.4 | 2.56× faster |
| frombuffer.offset | 3 elements | 356.0 | 138.5 | 2.57× faster |
| isclose | 1,024 elements | 11,080.5 | 4,310.0 | 2.57× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,600.0 | 1,400.0 | 2.57× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 700.0 | 2.57× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 350.0 | 2.57× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 350.0 | 2.57× faster |
| nonzero | 3 elements | 397.5 | 154.5 | 2.57× faster |
| intp | scalar 3 | 193.0 | 75.0 | 2.57× faster |
| Arguments: index range | 512 × 3, float64 | 18,020.0 | 7,000.0 | 2.57× faster |
| Array method: max | 3 elements | 384.5 | 149.3 | 2.58× faster |
| logical or | 1,024 elements | 1,063.4 | 411.8 | 2.58× faster |
| fliplr | 1,024 elements | 288.5 | 111.5 | 2.59× faster |
| integer operator.invert | 3 elements, int64 | 254.9 | 98.4 | 2.59× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 415.0 | 160.0 | 2.59× faster |
| int64 | scalar 1,024 | 193.5 | 74.5 | 2.60× faster |
| reshape | 1,024 elements | 479.5 | 184.5 | 2.60× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,720.0 | 2,970.0 | 2.60× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,600.0 | 1,000.0 | 2.60× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,580.0 | 990.0 | 2.61× faster |
| 2D vector absolute value | pre-existing rows | 247.2 | 94.8 | 2.61× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,330.0 | 3,960.0 | 2.61× faster |
| intp | scalar 1,024 | 194.5 | 74.5 | 2.61× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,350.0 | 900.0 | 2.61× faster |
| fliplr | 3 elements | 290.0 | 111.0 | 2.61× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,400.0 | 1,300.0 | 2.62× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,480.0 | 4,770.0 | 2.62× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,855.0 | 705.0 | 2.63× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 395.0 | 150.0 | 2.63× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 513.8 | 195.0 | 2.63× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 16,650.0 | 6,300.0 | 2.64× faster |
| sum method: out | 8 × 4 × 3, float64 | 980.0 | 370.0 | 2.65× faster |
| Array protocol: iter | 1,024 int64 elements | 20,296.0 | 7,651.5 | 2.65× faster |
| Array method: prod | 3 elements | 432.5 | 163.0 | 2.65× faster |
| variable-count repeat | 8 elements, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| variable-count repeat | 8 elements, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 800.0 | 300.0 | 2.67× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 750.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 900.0 | 2.67× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 800.0 | 300.0 | 2.67× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 800.0 | 300.0 | 2.67× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 800.0 | 300.0 | 2.67× faster |
| in-place power | 1,024 elements | 800.0 | 300.0 | 2.67× faster |
| integer divide | 1,024 elements, int64 | 1,694.9 | 635.2 | 2.67× faster |
| int64 | scalar 3 | 199.0 | 74.5 | 2.67× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,700.0 | 4,000.0 | 2.68× faster |
| logical xor | 1,024 elements | 961.7 | 358.9 | 2.68× faster |
| 2D vector addition | indexed row, tuple as right operand | 517.5 | 192.6 | 2.69× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 430.0 | 160.0 | 2.69× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,300.0 | 2.69× faster |
| Output reuse: var | 512 × 3, float64 | 13,115.0 | 4,870.0 | 2.69× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 514.3 | 190.9 | 2.69× faster |
| integer true divide | 1,024 elements, int64 | 1,698.5 | 630.3 | 2.69× faster |
| 2D vector unary plus | pre-existing rows | 255.6 | 94.8 | 2.70× faster |
| integer operator.positive | 3 elements, int64 | 255.0 | 94.2 | 2.71× faster |
| array equiv | 3 elements | 1,131.5 | 417.5 | 2.71× faster |
| variable-count repeat | 8 elements, float64, reversed | 950.0 | 350.0 | 2.71× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 950.0 | 350.0 | 2.71× faster |
| Output reuse: copysign | 8 × 3, float64 | 410.0 | 150.0 | 2.73× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,000.0 | 4,000.0 | 2.75× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,200.0 | 800.0 | 2.75× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,100.0 | 400.0 | 2.75× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 400.0 | 2.75× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 400.0 | 2.75× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 550.0 | 200.0 | 2.75× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,370.0 | 4,845.0 | 2.76× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 506.6 | 183.5 | 2.76× faster |
| diag | 32 elements | 1,026.0 | 371.5 | 2.76× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,700.0 | 1,700.0 | 2.76× faster |
| 3D vector addition | indexed row, tuple as right operand | 541.1 | 195.6 | 2.77× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,500.0 | 900.0 | 2.78× faster |
| allclose | 1,024 elements | 11,772.0 | 4,229.0 | 2.78× faster |
| linspace: endpoint=False | 512 samples | 2,840.0 | 1,020.0 | 2.78× faster |
| column stack | 3 elements | 1,268.5 | 455.5 | 2.78× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,797.5 | 644.7 | 2.79× faster |
| array equal | 3 elements | 898.0 | 321.5 | 2.79× faster |
| divmod | 3 elements | 592.9 | 212.2 | 2.79× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 519.5 | 185.6 | 2.80× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,200.0 | 1,500.0 | 2.80× faster |
| Output reuse: maximum | 8 × 3, float64 | 420.0 | 150.0 | 2.80× faster |
| Output reuse: minimum | 8 × 3, float64 | 420.0 | 150.0 | 2.80× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,650.0 | 3,800.0 | 2.80× faster |
| array equiv | 1,024 elements | 1,503.0 | 536.0 | 2.80× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,660.0 | 590.0 | 2.81× faster |
| 2D vector addition | indexed row, tuple as left operand | 515.2 | 182.5 | 2.82× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,800.0 | 1,700.0 | 2.82× faster |
| where(condition): 2d | 512 × 2 | 4,490.0 | 1,590.0 | 2.82× faster |
| Arguments: reshape copy | 512 × 3, float64 | 990.0 | 350.0 | 2.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,950.0 | 2,100.0 | 2.83× faster |
| integer operator.absolute | 3 elements, int64 | 260.1 | 91.8 | 2.83× faster |
| unravel index | 1,024 elements | 1,963.5 | 692.5 | 2.84× faster |
| array equal | 1,024 elements | 1,316.5 | 463.5 | 2.84× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 536.0 | 188.1 | 2.85× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,000.0 | 350.0 | 2.86× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,000.0 | 350.0 | 2.86× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,000.0 | 350.0 | 2.86× faster |
| squared distance | 1,024 elements | 1,438.4 | 503.3 | 2.86× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,150.0 | 3,900.0 | 2.86× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 543.5 | 190.1 | 2.86× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,030.0 | 360.0 | 2.86× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,045.0 | 1,410.0 | 2.87× faster |
| matmul | 1,024 elements | 994.6 | 346.5 | 2.87× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 543.0 | 189.1 | 2.87× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,150.0 | 400.0 | 2.88× faster |
| 3D vector addition | indexed row, tuple as left operand | 538.7 | 187.2 | 2.88× faster |
| Array method: any | 3 elements | 731.0 | 254.0 | 2.88× faster |
| outer | 1,024 elements | 7,134.5 | 2,477.5 | 2.88× faster |
| Output reuse: std | 512 × 3, float64 | 13,660.0 | 4,725.0 | 2.89× faster |
| eye | 2 × 2 | 731.0 | 252.5 | 2.90× faster |
| diag | 3 elements | 783.5 | 270.5 | 2.90× faster |
| Output reuse: clip | 8 × 3, float64 | 1,275.0 | 440.0 | 2.90× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 514.1 | 177.2 | 2.90× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,100.0 | 2,100.0 | 2.90× faster |
| random.rand | 1,024 elements | 3,793.0 | 1,305.5 | 2.91× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 538.4 | 185.3 | 2.91× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,400.0 | 2,200.0 | 2.91× faster |
| 3D vector negation | pre-existing rows | 251.8 | 86.5 | 2.91× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,500.0 | 1,200.0 | 2.92× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,080.0 | 370.0 | 2.92× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 424.4 | 144.5 | 2.94× faster |
| 2D vector negation | pre-existing rows | 251.7 | 85.5 | 2.94× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,590.0 | 540.0 | 2.94× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,600.0 | 1,900.0 | 2.95× faster |
| reshape | 3 elements | 488.5 | 165.5 | 2.95× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,200.0 | 2,100.0 | 2.95× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,200.0 | 2,100.0 | 2.95× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 544.9 | 184.4 | 2.95× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 266.0 | 90.0 | 2.96× faster |
| sort | 1,024 elements, non-monotonic, repeated | 11,544.0 | 3,904.5 | 2.96× faster |
| Array method: astype | 1,024 elements | 666.0 | 225.1 | 2.96× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,450.0 | 1,500.0 | 2.97× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,240.0 | 4,460.0 | 2.97× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 950.0 | 320.0 | 2.97× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,340.0 | 4,490.0 | 2.97× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,650.0 | 1,900.0 | 2.97× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,470.0 | 830.0 | 2.98× faster |
| Array method: sum | 1,024 elements | 624.9 | 209.8 | 2.98× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,650.0 | 1,560.0 | 2.98× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,390.0 | 800.0 | 2.99× faster |
| variable-count repeat | 8 elements, int64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 500.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 500.0 | 3.00× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,000.0 | 2,000.0 | 3.00× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,200.0 | 400.0 | 3.00× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,250.0 | 750.0 | 3.00× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 200.0 | 3.00× faster |
| in-place power | 3 elements | 300.0 | 100.0 | 3.00× faster |
| in-place bitwise or | 3 elements | 600.0 | 200.0 | 3.00× faster |
| Output reuse: equal | 8 × 3, float64 | 420.0 | 140.0 | 3.00× faster |
| vstack | 3 elements | 1,315.5 | 438.5 | 3.00× faster |
| isneginf | 1,024 elements | 1,242.5 | 414.0 | 3.00× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,950.0 | 2,300.0 | 3.02× faster |
| Arguments: index range | 8 × 3, float64 | 1,330.0 | 440.0 | 3.02× faster |
| matmul | 3 elements | 503.6 | 166.4 | 3.03× faster |
| vstack | 1,024 elements | 1,938.5 | 640.5 | 3.03× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,940.0 | 640.0 | 3.03× faster |
| sort | 3 elements, non-monotonic | 617.5 | 203.5 | 3.03× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 565.8 | 186.3 | 3.04× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,550.0 | 510.0 | 3.04× faster |
| trace | 32 × 32 | 704.0 | 231.5 | 3.04× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,400.0 | 2,100.0 | 3.05× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,400.0 | 2,100.0 | 3.05× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,400.0 | 2,100.0 | 3.05× faster |
| clip | 1,024 elements | 1,980.6 | 649.3 | 3.05× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 572.3 | 186.9 | 3.06× faster |
| 2D vector subtraction | existing row, tuple as right operand | 444.3 | 144.9 | 3.07× faster |
| 2D vector subtraction | existing row, tuple as left operand | 437.1 | 142.5 | 3.07× faster |
| Output reuse: not equal | 8 × 3, float64 | 430.0 | 140.0 | 3.07× faster |
| Output reuse: less | 8 × 3, float64 | 430.0 | 140.0 | 3.07× faster |
| Output reuse: less equal | 8 × 3, float64 | 430.0 | 140.0 | 3.07× faster |
| Output reuse: greater | 8 × 3, float64 | 430.0 | 140.0 | 3.07× faster |
| Output reuse: greater equal | 8 × 3, float64 | 430.0 | 140.0 | 3.07× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 430.0 | 140.0 | 3.07× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,940.0 | 630.0 | 3.08× faster |
| determinant | 32 × 32 | 6,749.0 | 2,183.7 | 3.09× faster |
| operator.matmul | 1,024 elements | 896.0 | 289.5 | 3.09× faster |
| 3D vector subtraction | existing row, tuple as right operand | 459.3 | 147.8 | 3.11× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,400.0 | 2,050.0 | 3.12× faster |
| Arguments: var correction | 512 × 3, float64 | 13,990.0 | 4,480.0 | 3.12× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,700.0 | 1,500.0 | 3.13× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,700.0 | 1,500.0 | 3.13× faster |
| random.rand | 3 elements | 418.0 | 133.0 | 3.14× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 454.5 | 144.4 | 3.15× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,330.0 | 740.0 | 3.15× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,610.0 | 510.0 | 3.16× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,000.0 | 1,900.0 | 3.16× faster |
| Output reuse: positive | 512 × 3, float64 | 790.0 | 250.0 | 3.16× faster |
| Arguments: take clip | 512 × 3, float64 | 3,700.0 | 1,170.0 | 3.16× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 950.0 | 300.0 | 3.17× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,300.0 | 2,300.0 | 3.17× faster |
| 2D vector addition | existing row, tuple as right operand | 430.7 | 135.6 | 3.18× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,000.0 | 2,200.0 | 3.18× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,500.0 | 1,100.0 | 3.18× faster |
| ravel multi index | 3 elements | 618.0 | 194.0 | 3.19× faster |
| diff | 1,024 elements | 1,666.0 | 522.5 | 3.19× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 800.0 | 250.0 | 3.20× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,100.0 | 1,900.0 | 3.21× faster |
| linalg.det | 32 × 32 | 6,348.1 | 1,973.0 | 3.22× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 900.0 | 3.22× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 900.0 | 3.22× faster |
| 3D vector addition | existing row, tuple as left operand | 459.5 | 142.3 | 3.23× faster |
| 2D vector addition | existing row, tuple as left operand | 454.8 | 140.6 | 3.23× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,150.0 | 1,900.0 | 3.24× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 435.6 | 134.5 | 3.24× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,250.0 | 385.0 | 3.25× faster |
| Arguments: std ddof | 512 × 3, float64 | 14,060.0 | 4,330.0 | 3.25× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,600.0 | 800.0 | 3.25× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 650.0 | 200.0 | 3.25× faster |
| Output reuse: mean | 512 × 3, float64 | 5,230.0 | 1,605.0 | 3.26× faster |
| Arguments: index tuple | 8 × 3, float64 | 980.0 | 300.0 | 3.27× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,550.0 | 2,000.0 | 3.27× faster |
| eye | 32 × 32 | 1,142.5 | 348.5 | 3.28× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 820.0 | 250.0 | 3.28× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,400.0 | 1,950.0 | 3.28× faster |
| trace | 1 × 3 | 712.5 | 217.0 | 3.28× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,900.0 | 2,100.0 | 3.29× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,840.0 | 560.0 | 3.29× faster |
| Array protocol: iter | 3 int64 elements | 395.6 | 120.3 | 3.29× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,610.0 | 1,400.0 | 3.29× faster |
| integer divide | 3 elements, int64 | 555.1 | 168.4 | 3.30× faster |
| diff | 3 elements | 1,358.0 | 411.5 | 3.30× faster |
| stack | 1,024 elements | 1,892.2 | 573.2 | 3.30× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 436.6 | 132.1 | 3.31× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 431.4 | 130.2 | 3.31× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,690.0 | 510.0 | 3.31× faster |
| broadcast arrays | 1,024 elements | 831.0 | 250.5 | 3.32× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 452.5 | 136.1 | 3.32× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 450.0 | 3.33× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,000.0 | 1,800.0 | 3.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,000.0 | 300.0 | 3.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,000.0 | 300.0 | 3.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,000.0 | 300.0 | 3.33× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,970.0 | 1,190.0 | 3.34× faster |
| 3D vector subtraction | existing row, tuple as left operand | 461.2 | 138.2 | 3.34× faster |
| random.uniform | 1,024 elements | 4,588.0 | 1,370.0 | 3.35× faster |
| integer true divide | 3 elements, int64 | 536.0 | 160.0 | 3.35× faster |
| Arguments: reshape copy | 8 × 3, float64 | 740.0 | 220.0 | 3.36× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,750.0 | 520.0 | 3.37× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,900.0 | 2,050.0 | 3.37× faster |
| count nonzero | 1,024 elements | 614.0 | 182.0 | 3.37× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 440.0 | 130.4 | 3.37× faster |
| Arguments: unique equal nan | 512 elements | 7,660.0 | 2,270.0 | 3.37× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,700.0 | 800.0 | 3.38× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,755.0 | 520.0 | 3.38× faster |
| take | 3 elements | 593.0 | 175.5 | 3.38× faster |
| 3D vector addition | existing row, tuple as right operand | 460.9 | 136.4 | 3.38× faster |
| Arguments: index tuple | 512 × 3, float64 | 980.0 | 290.0 | 3.38× faster |
| Arguments: std dtype | 512 × 3, float64 | 14,560.0 | 4,300.0 | 3.39× faster |
| Arguments: std correction | 512 × 3, float64 | 14,610.0 | 4,310.0 | 3.39× faster |
| Output reuse: prod | 512 × 3, float64 | 3,850.0 | 1,135.0 | 3.39× faster |
| cumprod | 1,024 elements | 4,316.6 | 1,271.5 | 3.39× faster |
| in-place mod | 1,024 elements | 1,700.0 | 500.0 | 3.40× faster |
| positive | 1,024 elements | 641.0 | 188.3 | 3.40× faster |
| broadcast arrays | 3 elements | 847.0 | 248.5 | 3.41× faster |
| rollaxis | 16 × 64 | 542.0 | 159.0 | 3.41× faster |
| meshgrid | two 32-element vectors | 7,052.5 | 2,066.0 | 3.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,100.0 | 1,200.0 | 3.42× faster |
| rollaxis | 1 × 3 | 543.5 | 159.0 | 3.42× faster |
| inner | 1,024 elements | 949.0 | 276.5 | 3.43× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 454.7 | 132.4 | 3.43× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,650.0 | 1,350.0 | 3.44× faster |
| dot | 1,024 elements | 867.5 | 251.8 | 3.45× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,900.0 | 2,000.0 | 3.45× faster |
| Arguments: searchsorted right | 8 elements | 690.0 | 200.0 | 3.45× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 458.5 | 132.8 | 3.45× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,700.0 | 2,800.0 | 3.46× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,600.0 | 1,900.0 | 3.47× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,500.0 | 2,150.0 | 3.49× faster |
| moveaxis | 16 × 64 | 1,781.0 | 509.5 | 3.50× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 800.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,800.0 | 800.0 | 3.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,600.0 | 1,600.0 | 3.50× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,950.0 | 1,700.0 | 3.50× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 700.0 | 200.0 | 3.50× faster |
| in-place bitwise or | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| in-place bitwise xor | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| Output reuse: take | 512 × 3, float64 | 3,470.0 | 990.0 | 3.51× faster |
| identity | 32 × 32 | 1,336.0 | 380.0 | 3.52× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,090.0 | 310.0 | 3.52× faster |
| integer operator.matmul | 3 elements, int64 | 471.5 | 133.5 | 3.53× faster |
| distance | 1,024 elements | 1,828.9 | 516.2 | 3.54× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 21,100.0 | 5,950.0 | 3.55× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 21,300.0 | 6,000.0 | 3.55× faster |
| moveaxis | 1 × 3 | 1,721.0 | 484.5 | 3.55× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,225.0 | 1,180.0 | 3.58× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,700.0 | 2,700.0 | 3.59× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,000.0 | 3.60× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,500.0 | 2,900.0 | 3.62× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,630.0 | 450.0 | 3.62× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,450.0 | 400.0 | 3.62× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,450.0 | 400.0 | 3.62× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,450.0 | 400.0 | 3.62× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,450.0 | 400.0 | 3.62× faster |
| all | 1,024 elements | 1,617.6 | 445.0 | 3.64× faster |
| vecdot | 3 elements | 445.5 | 122.5 | 3.64× faster |
| Output reuse: stack | 8 × 3, float64 | 1,710.0 | 470.0 | 3.64× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,200.0 | 2,800.0 | 3.64× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,860.0 | 510.0 | 3.65× faster |
| flatnonzero | 3 elements | 763.0 | 208.5 | 3.66× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| where | 3 elements | 498.5 | 135.8 | 3.67× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,470.0 | 1,760.0 | 3.68× faster |
| degrees | 1,024 elements | 1,204.0 | 327.3 | 3.68× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,950.0 | 800.0 | 3.69× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,000.0 | 3.70× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,110.0 | 300.0 | 3.70× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,150.0 | 850.0 | 3.71× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 10,400.0 | 2,800.0 | 3.71× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,560.0 | 420.0 | 3.71× faster |
| squared length | 1,024 elements | 909.4 | 242.6 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 750.0 | 200.0 | 3.75× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 750.0 | 200.0 | 3.75× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,480.0 | 1,990.0 | 3.76× faster |
| identity | 2 × 2 | 1,035.0 | 272.5 | 3.80× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,530.0 | 1,455.0 | 3.80× faster |
| isposinf | 1,024 elements | 1,587.5 | 416.0 | 3.82× faster |
| full | 3 elements | 481.0 | 126.0 | 3.82× faster |
| full like | 3 elements | 631.0 | 165.0 | 3.82× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,670.0 | 1,220.0 | 3.83× faster |
| operator.matmul | 3 elements | 458.0 | 119.5 | 3.83× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,300.0 | 600.0 | 3.83× faster |
| argmax | 1,024 elements | 1,196.5 | 312.0 | 3.83× faster |
| unique: return index | 512 elements | 13,205.0 | 3,440.0 | 3.84× faster |
| cross | 1,024 × 3 | 17,189.5 | 4,456.6 | 3.86× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,700.0 | 700.0 | 3.86× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,915.0 | 495.0 | 3.87× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| rad2deg | 1,024 elements | 1,267.5 | 326.8 | 3.88× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,910.0 | 750.0 | 3.88× faster |
| Arguments: astype dtype | 512 × 3, float64 | 970.0 | 250.0 | 3.88× faster |
| interp.unordered | 3 elements | 644.0 | 165.0 | 3.90× faster |
| stack | 3 elements | 1,439.4 | 367.4 | 3.92× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,750.0 | 700.0 | 3.93× faster |
| Array protocol: repr | 1,024 int64 elements | 16,717.0 | 4,251.9 | 3.93× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,730.0 | 440.0 | 3.93× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,150.0 | 800.0 | 3.94× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,150.0 | 800.0 | 3.94× faster |
| Output reuse: argmin | 8 × 3, float64 | 670.0 | 170.0 | 3.94× faster |
| broadcast shapes | 1,024 elements | 810.5 | 205.0 | 3.95× faster |
| Arguments: full like shape | 8 × 3, float64 | 870.0 | 220.0 | 3.95× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,700.0 | 2,700.0 | 3.96× faster |
| interp.unordered | 1,024 elements | 42,732.5 | 10,748.5 | 3.98× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,395.0 | 350.0 | 3.99× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,400.0 | 350.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 350.0 | 4.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 350.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 800.0 | 200.0 | 4.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 800.0 | 200.0 | 4.00× faster |
| in-place bitwise and | 1,024 elements | 800.0 | 200.0 | 4.00× faster |
| Output reuse: argmax | 8 × 3, float64 | 680.0 | 170.0 | 4.00× faster |
| integer operator.true divide | 3 elements, int64 | 572.7 | 142.5 | 4.02× faster |
| around | 1,024 elements | 919.0 | 228.5 | 4.02× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,340.0 | 580.0 | 4.03× faster |
| Arguments: ones like shape | 8 × 3, float64 | 890.0 | 220.0 | 4.05× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 810.0 | 200.0 | 4.05× faster |
| searchsorted | 3 elements | 593.0 | 146.0 | 4.06× faster |
| broadcast shapes | 3 elements | 836.0 | 205.5 | 4.07× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 570.0 | 140.0 | 4.07× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 860.0 | 210.0 | 4.10× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,850.0 | 450.0 | 4.11× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,650.0 | 400.0 | 4.12× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,610.0 | 390.0 | 4.13× faster |
| repeat | 3 elements | 589.5 | 142.5 | 4.14× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,865.0 | 450.0 | 4.14× faster |
| ptp | 1,024 elements | 1,605.5 | 386.5 | 4.15× faster |
| Arguments: take wrap | 512 × 3, float64 | 4,740.0 | 1,140.0 | 4.16× faster |
| meshgrid | two 3-element vectors | 6,522.0 | 1,568.5 | 4.16× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,325.0 | 555.0 | 4.19× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,100.0 | 500.0 | 4.20× faster |
| broadcast to | 3 elements | 1,599.5 | 380.5 | 4.20× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,410.0 | 335.0 | 4.21× faster |
| cumsum | 1,024 elements | 4,249.0 | 1,007.5 | 4.22× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,130.0 | 505.0 | 4.22× faster |
| Array method: all | 3 elements | 630.3 | 149.3 | 4.22× faster |
| ix  | 1,024 elements | 1,483.2 | 351.0 | 4.23× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 400.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,700.0 | 400.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,700.0 | 400.0 | 4.25× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,700.0 | 400.0 | 4.25× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,550.0 | 600.0 | 4.25× faster |
| Array method: mean | 1,024 elements | 1,555.5 | 365.5 | 4.26× faster |
| interp | 3 elements | 657.5 | 154.0 | 4.27× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 700.0 | 4.29× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,660.0 | 1,320.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 650.0 | 4.31× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,800.0 | 650.0 | 4.31× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,720.0 | 1,325.0 | 4.32× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,300.0 | 300.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,300.0 | 300.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,300.0 | 300.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,300.0 | 300.0 | 4.33× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 32,720.0 | 7,550.0 | 4.33× faster |
| round | 1,024 elements | 851.1 | 195.3 | 4.36× faster |
| Array method: sum | 3 elements | 380.9 | 87.4 | 4.36× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,500.0 | 800.0 | 4.38× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,200.0 | 500.0 | 4.40× faster |
| 2D vector cross product | pre-existing rows | 314.7 | 71.4 | 4.41× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,205.0 | 500.0 | 4.41× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,560.0 | 580.0 | 4.41× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,560.0 | 580.0 | 4.41× faster |
| expand dims | 3 elements | 1,088.0 | 246.5 | 4.41× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,195.0 | 270.0 | 4.43× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 700.0 | 4.43× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 31,340.0 | 7,070.0 | 4.43× faster |
| Array protocol: contains | 1,024 int64 elements | 1,164.8 | 262.6 | 4.44× faster |
| hstack | 1,024 elements | 1,560.6 | 349.6 | 4.46× faster |
| expand dims | 1,024 elements | 1,097.0 | 245.5 | 4.47× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,190.0 | 490.0 | 4.47× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,360.0 | 750.0 | 4.48× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,400.0 | 1,200.0 | 4.50× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,700.0 | 600.0 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 900.0 | 200.0 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 900.0 | 200.0 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 900.0 | 200.0 | 4.50× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,700.0 | 1,250.0 | 4.56× faster |
| argwhere | 1,024 elements | 4,209.2 | 922.1 | 4.56× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,600.0 | 350.0 | 4.57× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 350.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 350.0 | 4.57× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,930.0 | 2,170.0 | 4.58× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,280.0 | 710.0 | 4.62× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,950.0 | 2,150.0 | 4.63× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,510.0 | 6,140.0 | 4.64× faster |
| ix  | 3 elements | 1,563.3 | 336.4 | 4.65× faster |
| nansum | 1,024 elements, finite/NaN | 4,454.5 | 957.0 | 4.65× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,400.0 | 300.0 | 4.67× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,640.0 | 350.0 | 4.69× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,575.0 | 760.0 | 4.70× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,870.0 | 610.0 | 4.70× faster |
| Array method: any | 1,024 elements | 1,221.5 | 259.5 | 4.71× faster |
| argmax | 3 elements | 657.0 | 139.5 | 4.71× faster |
| broadcast to | 1,024 elements | 1,861.5 | 395.0 | 4.71× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| inner | 3 elements | 510.5 | 108.0 | 4.73× faster |
| argmin | 3 elements | 667.0 | 141.0 | 4.73× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,900.0 | 400.0 | 4.75× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,900.0 | 400.0 | 4.75× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,900.0 | 400.0 | 4.75× faster |
| fabs | 1,024 elements | 1,543.0 | 323.5 | 4.77× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,680.0 | 350.0 | 4.80× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,450.0 | 300.0 | 4.83× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,450.0 | 300.0 | 4.83× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,450.0 | 300.0 | 4.83× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,190.0 | 5,170.0 | 4.87× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,540.0 | 315.0 | 4.89× faster |
| amax | 1,024 elements | 1,002.4 | 204.7 | 4.90× faster |
| around | 3 elements | 710.5 | 145.0 | 4.90× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,300.0 | 2,900.0 | 4.93× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 30,690.0 | 6,215.0 | 4.94× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,535.0 | 310.0 | 4.95× faster |
| std | 1,024 elements | 6,165.0 | 1,242.0 | 4.96× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 13,900.0 | 2,800.0 | 4.96× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,900.0 | 2,800.0 | 4.96× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,500.0 | 300.0 | 5.00× faster |
| in-place mod | 3 elements | 500.0 | 100.0 | 5.00× faster |
| ravel multi index | 1,024 elements | 3,894.5 | 778.5 | 5.00× faster |
| argsort | 3 elements, non-monotonic | 764.5 | 152.5 | 5.01× faster |
| zeros like: dtype=float | 512 elements | 905.0 | 180.0 | 5.03× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 14,600.0 | 2,900.0 | 5.03× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 14,700.0 | 2,900.0 | 5.07× faster |
| sum | 1,024 elements | 1,166.5 | 229.7 | 5.08× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 15,250.0 | 3,000.0 | 5.08× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,550.0 | 5,020.0 | 5.09× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 15,300.0 | 3,000.0 | 5.10× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,800.0 | 2,700.0 | 5.11× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,770.0 | 5,000.0 | 5.15× faster |
| amin | 1,024 elements | 1,051.6 | 203.8 | 5.16× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,480.0 | 480.0 | 5.17× faster |
| zeros like: dtype=bool | 8 elements | 750.0 | 145.0 | 5.17× faster |
| zeros like | 1,024 elements | 871.9 | 167.9 | 5.19× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,200.0 | 1,000.0 | 5.20× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,600.0 | 500.0 | 5.20× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 14,150.0 | 2,700.0 | 5.24× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,100.0 | 400.0 | 5.25× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,150.0 | 600.0 | 5.25× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,950.0 | 5,320.0 | 5.25× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 14,750.0 | 2,800.0 | 5.27× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 15,300.0 | 2,900.0 | 5.28× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,805.0 | 340.0 | 5.31× faster |
| nonzero | 1,024 elements | 2,949.0 | 555.0 | 5.31× faster |
| Array method: mean | 3 elements | 1,325.0 | 249.0 | 5.32× faster |
| zeros like: dtype=int | 512 elements | 905.0 | 170.0 | 5.32× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| array | 1,024 elements | 21,276.5 | 3,974.5 | 5.35× faster |
| zeros like: dtype=float | 8 elements | 750.0 | 140.0 | 5.36× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 3,000.0 | 560.0 | 5.36× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 14,500.0 | 2,700.0 | 5.37× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,985.0 | 5,010.0 | 5.39× faster |
| Output reuse: logical and | 8 × 3, float64 | 970.0 | 180.0 | 5.39× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,700.0 | 500.0 | 5.40× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 26,925.0 | 4,970.0 | 5.42× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,110.0 | 4,990.0 | 5.43× faster |
| Output reuse: amin | 8 × 3, float64 | 1,360.0 | 250.0 | 5.44× faster |
| Output reuse: amax | 8 × 3, float64 | 1,360.0 | 250.0 | 5.44× faster |
| 3D vector dot product | pre-existing rows | 409.2 | 75.1 | 5.45× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,000.0 | 1,100.0 | 5.45× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,500.0 | 1,000.0 | 5.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,650.0 | 300.0 | 5.50× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,650.0 | 300.0 | 5.50× faster |
| in-place bitwise and | 3 elements | 550.0 | 100.0 | 5.50× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,280.0 | 595.0 | 5.51× faster |
| flatnonzero | 1,024 elements | 3,539.0 | 640.5 | 5.53× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,875.0 | 1,060.0 | 5.54× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,050.0 | 550.0 | 5.55× faster |
| dot | 3 elements | 396.3 | 71.3 | 5.56× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 28,130.0 | 5,030.0 | 5.59× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,400.0 | 250.0 | 5.60× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,220.0 | 395.0 | 5.62× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 550.0 | 5.64× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 900.0 | 5.67× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,100.0 | 900.0 | 5.67× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,400.0 | 600.0 | 5.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,400.0 | 600.0 | 5.67× faster |
| round | 3 elements | 608.1 | 107.0 | 5.68× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,580.0 | 450.0 | 5.73× faster |
| radians | 1,024 elements | 1,204.1 | 209.0 | 5.76× faster |
| zeros like: dtype=int | 8 elements | 750.0 | 130.0 | 5.77× faster |
| unique: return index, return counts, return inverse | 512 elements | 20,820.0 | 3,605.0 | 5.78× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,500.0 | 600.0 | 5.83× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,400.0 | 410.0 | 5.85× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,695.0 | 460.0 | 5.86× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,350.0 | 400.0 | 5.88× faster |
| ones like | 3 elements | 752.5 | 128.0 | 5.88× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,300.0 | 900.0 | 5.89× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,300.0 | 900.0 | 5.89× faster |
| 2D vector dot product | pre-existing rows | 409.1 | 69.4 | 5.89× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,065.0 | 180.0 | 5.92× faster |
| zeros like: dtype=bool | 512 elements | 830.0 | 140.0 | 5.93× faster |
| argmin | 1,024 elements | 1,202.5 | 202.5 | 5.94× faster |
| Output reuse: radians | 512 × 3, float64 | 1,730.0 | 290.0 | 5.97× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,400.0 | 400.0 | 6.00× faster |
| in-place left shift | 3 elements | 600.0 | 100.0 | 6.00× faster |
| Output reuse: logical xor | 8 × 3, float64 | 960.0 | 160.0 | 6.00× faster |
| deg2rad | 1,024 elements | 1,267.1 | 208.0 | 6.09× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,100.0 | 180.0 | 6.11× faster |
| Output reuse: logical or | 8 × 3, float64 | 980.0 | 160.0 | 6.13× faster |
| diagflat | 32 elements | 2,537.5 | 411.0 | 6.17× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,720.0 | 440.0 | 6.18× faster |
| ones | 3 elements | 564.2 | 90.5 | 6.23× faster |
| searchsorted | 1,024 elements | 9,871.0 | 1,580.0 | 6.25× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,000.0 | 800.0 | 6.25× faster |
| cumsum | 3 elements | 839.0 | 134.0 | 6.26× faster |
| ptp | 3 elements | 1,438.0 | 225.5 | 6.38× faster |
| unique: return index | 8 elements | 2,750.0 | 430.0 | 6.40× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| random.randint | 1,024 elements | 8,656.5 | 1,352.0 | 6.40× faster |
| outer | 3 elements | 1,153.5 | 179.0 | 6.44× faster |
| random.uniform | 3 elements | 1,115.0 | 172.0 | 6.48× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,250.0 | 500.0 | 6.50× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,600.0 | 400.0 | 6.50× faster |
| Output reuse: sum | 8 × 3, float64 | 1,240.0 | 190.0 | 6.53× faster |
| Arguments: unique options | 512 elements | 21,635.0 | 3,295.0 | 6.57× faster |
| prod | 3 elements | 880.0 | 134.0 | 6.57× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,650.0 | 250.0 | 6.60× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,300.0 | 500.0 | 6.60× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 500.0 | 6.60× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 500.0 | 6.60× faster |
| Output reuse: isneginf | 8 × 3, float64 | 860.0 | 130.0 | 6.62× faster |
| linspace: dtype=int64 | 8 samples | 3,180.0 | 480.0 | 6.62× faster |
| mean | 1,024 elements | 1,838.0 | 276.0 | 6.66× faster |
| Arguments: interp period | 8 elements | 6,155.0 | 920.0 | 6.69× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,700.0 | 400.0 | 6.75× faster |
| Output reuse: prod | 8 × 3, float64 | 1,215.0 | 180.0 | 6.75× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,895.0 | 280.0 | 6.77× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,560.0 | 230.0 | 6.78× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 13,555.5 | 1,979.0 | 6.85× faster |
| isneginf | 3 elements | 850.0 | 123.5 | 6.88× faster |
| hstack | 3 elements | 988.3 | 143.4 | 6.89× faster |
| squared length | 3 elements | 447.7 | 64.6 | 6.93× faster |
| 2D vector squared length | pre-existing rows | 437.3 | 62.8 | 6.96× faster |
| 3D vector squared length | pre-existing rows | 426.1 | 61.0 | 6.99× faster |
| tile | 1,024 elements | 2,208.0 | 316.0 | 6.99× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,400.0 | 200.0 | 7.00× faster |
| any | 3 elements | 1,155.0 | 164.5 | 7.02× faster |
| interp.periodic | 3 elements | 5,671.0 | 792.0 | 7.16× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,150.0 | 300.0 | 7.17× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,600.0 | 500.0 | 7.20× faster |
| zeros like | 3 elements | 726.9 | 100.4 | 7.24× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,755.0 | 380.0 | 7.25× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,100.0 | 700.0 | 7.29× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,625.0 | 360.0 | 7.29× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,650.0 | 500.0 | 7.30× faster |
| clip | 3 elements | 1,240.9 | 168.2 | 7.38× faster |
| linspace: dtype=float64 | 8 samples | 2,810.0 | 380.0 | 7.39× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,200.0 | 700.0 | 7.43× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,745.0 | 1,715.0 | 7.43× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,190.0 | 160.0 | 7.44× faster |
| Output reuse: all | 8 × 3, float64 | 1,265.0 | 170.0 | 7.44× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 200.0 | 7.50× faster |
| cumprod | 3 elements | 805.8 | 107.3 | 7.51× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,490.0 | 1,660.0 | 7.52× faster |
| Output reuse: any | 8 × 3, float64 | 1,280.0 | 170.0 | 7.53× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,080.0 | 140.0 | 7.71× faster |
| diagflat | 3 elements | 2,422.5 | 312.5 | 7.75× faster |
| indices | 2 × 2 | 1,555.0 | 200.0 | 7.78× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,340.0 | 170.0 | 7.88× faster |
| amax | 3 elements | 855.8 | 107.6 | 7.95× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 13,180.0 | 1,650.0 | 7.99× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,280.0 | 160.0 | 8.00× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,360.0 | 170.0 | 8.00× faster |
| amin | 3 elements | 901.4 | 112.1 | 8.04× faster |
| linspace: retstep=True | 8 samples | 2,585.0 | 320.0 | 8.08× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,060.0 | 130.0 | 8.15× faster |
| linspace: dtype=bool | 8 samples | 3,190.0 | 390.0 | 8.18× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,100.0 | 255.0 | 8.24× faster |
| linspace: endpoint=False | 8 samples | 2,380.0 | 285.0 | 8.35× faster |
| isposinf | 3 elements | 1,067.5 | 125.5 | 8.51× faster |
| Output reuse: any | 512 × 3, float64 | 4,340.0 | 510.0 | 8.51× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,030.0 | 120.0 | 8.58× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 300.0 | 8.67× faster |
| sum | 3 elements | 923.3 | 105.5 | 8.75× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,800.0 | 200.0 | 9.00× faster |
| 2D vector squared distance | pre-existing rows | 683.3 | 75.1 | 9.10× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,650.0 | 400.0 | 9.12× faster |
| squared distance | 3 elements | 714.1 | 78.1 | 9.14× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,450.0 | 700.0 | 9.21× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,850.0 | 200.0 | 9.25× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,860.0 | 200.0 | 9.30× faster |
| Output reuse: all | 512 × 3, float64 | 4,615.0 | 490.0 | 9.42× faster |
| linspace | 1,024 elements | 3,698.3 | 390.1 | 9.48× faster |
| 3D vector squared distance | pre-existing rows | 713.7 | 74.7 | 9.55× faster |
| roll | 1,024 elements | 4,237.5 | 442.5 | 9.58× faster |
| 3D vector length (norm) | pre-existing rows | 786.7 | 82.1 | 9.58× faster |
| distance | 3 elements | 1,085.4 | 113.1 | 9.60× faster |
| 3D vector distance | pre-existing rows | 1,085.9 | 112.9 | 9.62× faster |
| 2D vector distance | pre-existing rows | 1,093.9 | 113.0 | 9.68× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,330.0 | 240.0 | 9.71× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,800.0 | 700.0 | 9.71× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,350.0 | 240.0 | 9.79× faster |
| nansum | 3 elements, finite/NaN | 2,287.0 | 233.5 | 9.79× faster |
| random.randint | 3 elements | 2,334.0 | 238.0 | 9.81× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,355.0 | 850.0 | 9.83× faster |
| any | 1,024 elements | 1,612.0 | 163.5 | 9.86× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,000.0 | 700.0 | 10.00× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,000.0 | 700.0 | 10.00× faster |
| mean | 3 elements | 1,586.0 | 158.5 | 10.01× faster |
| linalg.norm | 3 elements | 784.5 | 78.2 | 10.03× faster |
| determinant | 3 × 3 | 1,407.1 | 139.5 | 10.09× faster |
| all | 3 elements | 1,086.1 | 106.0 | 10.25× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,200.0 | 700.0 | 10.29× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,400.0 | 700.0 | 10.57× faster |
| 2D vector length (norm) | pre-existing rows | 820.1 | 76.5 | 10.72× faster |
| linalg.det | 3 × 3 | 1,514.2 | 140.6 | 10.77× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 14,085.0 | 1,290.0 | 10.92× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,890.0 | 170.0 | 11.12× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,800.0 | 600.0 | 11.33× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,960.0 | 170.0 | 11.53× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,950.0 | 600.0 | 11.58× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,625.0 | 140.0 | 11.61× faster |
| tile | 3 elements | 1,669.5 | 142.0 | 11.76× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,100.0 | 500.0 | 12.20× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,100.0 | 500.0 | 12.20× faster |
| Output reuse: mean | 8 × 3, float64 | 2,325.0 | 190.0 | 12.24× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,375.0 | 2,230.0 | 12.28× faster |
| unique: return counts | 8 elements | 4,820.0 | 390.0 | 12.36× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,200.0 | 500.0 | 12.40× faster |
| Output reuse: var | 8 × 3, float64 | 5,225.0 | 420.0 | 12.44× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 200.0 | 12.50× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 26,640.0 | 2,130.0 | 12.51× faster |
| nanmin | 3 elements, finite/NaN | 1,640.5 | 129.5 | 12.67× faster |
| nanmax | 3 elements, finite/NaN | 1,598.0 | 125.0 | 12.78× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,450.0 | 500.0 | 12.90× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,500.0 | 500.0 | 13.00× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,055.0 | 2,080.0 | 13.01× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,090.0 | 2,070.0 | 13.09× faster |
| argwhere | 3 elements | 1,368.7 | 104.2 | 13.14× faster |
| linspace | 3 elements | 2,462.1 | 186.2 | 13.22× faster |
| Output reuse: std | 8 × 3, float64 | 5,500.0 | 415.0 | 13.25× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,265.0 | 620.0 | 13.33× faster |
| normalize | 3 elements | 1,274.1 | 95.4 | 13.36× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,700.0 | 500.0 | 13.40× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,700.0 | 500.0 | 13.40× faster |
| roll | 3 elements | 3,615.0 | 269.0 | 13.44× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,020.0 | 150.0 | 13.47× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,450.0 | 400.0 | 13.62× faster |
| 3D vector normalization | pre-existing rows | 1,305.0 | 95.2 | 13.71× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 500.0 | 13.80× faster |
| 2D vector normalization | pre-existing rows | 1,283.2 | 92.7 | 13.84× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,550.0 | 400.0 | 13.88× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,505.0 | 180.0 | 13.92× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,790.0 | 200.0 | 13.95× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,600.0 | 400.0 | 14.00× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,735.0 | 550.0 | 14.06× faster |
| random.seed | seed value | 1,506.5 | 105.0 | 14.35× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,500.0 | 450.0 | 14.44× faster |
| Array protocol: contains | 3 int64 elements | 889.3 | 59.3 | 15.00× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,000.0 | 400.0 | 15.00× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,100.0 | 400.0 | 15.25× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,150.0 | 400.0 | 15.37× faster |
| sum method: out | 512 × 4 × 3, float64 | 24,925.0 | 1,600.0 | 15.58× faster |
| Arguments: unique equal nan | 8 elements | 4,920.0 | 310.0 | 15.87× faster |
| Arguments: unique options | 8 elements | 8,745.0 | 540.0 | 16.19× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,925.0 | 1,600.0 | 16.20× faster |
| sum function: out | 512 × 4 × 3, float64 | 25,525.0 | 1,560.0 | 16.36× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 25,835.0 | 1,560.0 | 16.56× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,380.0 | 320.0 | 16.81× faster |
| Arguments: var correction | 8 × 3, float64 | 5,585.0 | 310.0 | 18.02× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,650.0 | 310.0 | 18.23× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,545.0 | 300.0 | 18.48× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,800.0 | 300.0 | 19.33× faster |
| Arguments: std correction | 8 × 3, float64 | 5,910.0 | 300.0 | 19.70× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,870.0 | 290.0 | 20.24× faster |
| Output reuse: ptp | 512 × 3, float64 | 18,080.0 | 870.0 | 20.78× faster |
| std | 3 elements | 4,897.0 | 211.0 | 23.21× faster |
| unique | 3 elements | 5,000.0 | 190.5 | 26.25× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 18,195.0 | 650.0 | 27.99× faster |
| isclose | 3 elements | 8,289.5 | 283.0 | 29.29× faster |
| unique: axis=0, return index | 8 × 2 | 14,120.0 | 420.0 | 33.62× faster |
| unique: axis=0, return counts | 512 × 2 | 137,850.0 | 3,990.0 | 34.55× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 21,335.0 | 590.0 | 36.16× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 191,710.0 | 5,245.0 | 36.55× faster |
| unique: axis=0, return counts | 8 × 2 | 15,930.0 | 435.0 | 36.62× faster |
| unique: axis=0, return index | 512 × 2 | 147,415.0 | 3,450.0 | 42.73× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 162,240.0 | 3,770.0 | 43.03× faster |
| allclose | 3 elements | 9,079.5 | 179.0 | 50.72× faster |
| cross | 3 elements | 9,800.5 | 95.7 | 102.41× faster |
| 3D vector cross product | pre-existing rows | 9,839.5 | 95.7 | 102.82× faster |
| Array protocol: repr | 3 int64 elements | 11,252.0 | 91.1 | 123.51× faster |
| coplanar | 4 points | 13,089.5 | 69.5 | 188.34× faster |
| coplanar | 1,024 points | 766,331.0 | 1,038.5 | 737.92× faster |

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

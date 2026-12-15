# nvarray full benchmark (arm64, windows)

**2026-12-15 13:31 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1989/1997**
Median nvarray vs NumPy: **2.45× faster** · Average nvarray vs NumPy: **4.11× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| 2D logical xor with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 2,000.0 | 2,200.0 | 1.10× slower |
| asarray **NumPy wins** | 3 elements | 77.0 | 83.5 | 1.08× slower |
| asarray **NumPy wins** | 1,024 elements | 77.0 | 83.5 | 1.08× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 77.0 | 79.5 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 77.0 | 79.5 | 1.03× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 51.3 | 51.5 | 1.00× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 51.2 | 51.3 | 1.00× slower |
| Arguments: array copy | 8 × 3, float64 | 100.0 | 100.0 | same speed |
| Array method: tobytes | 1,024 elements | 197.1 | 193.3 | 1.02× faster |
| Array method: tolist | 3 elements | 100.3 | 98.3 | 1.02× faster |
| Output reuse: invert | 512 × 3, int64 | 470.0 | 460.0 | 1.02× faster |
| Array method: tobytes | 3 elements | 81.3 | 78.2 | 1.04× faster |
| Array protocol: reversed | 3 int64 elements | 206.1 | 191.4 | 1.08× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 111.0 | 101.0 | 1.10× faster |
| Arguments: array copy | 512 × 3, float64 | 110.0 | 100.0 | 1.10× faster |
| Arguments: asarray copy | 512 × 3, float64 | 110.0 | 100.0 | 1.10× faster |
| Output reuse: isnan | 512 × 3, float64 | 440.0 | 400.0 | 1.10× faster |
| Output reuse: isinf | 512 × 3, float64 | 440.0 | 400.0 | 1.10× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 49,666.5 | 44,945.5 | 1.11× faster |
| Arguments: asarray copy | 8 × 3, float64 | 100.0 | 90.0 | 1.11× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 55,553.0 | 49,932.5 | 1.11× faster |
| Output reuse: left shift | 512 × 3, int64 | 680.0 | 610.0 | 1.11× faster |
| Array method: tolist.rows | 3 × 3 float64 | 155.0 | 138.5 | 1.12× faster |
| Output reuse: right shift | 512 × 3, int64 | 670.0 | 590.0 | 1.14× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 1,050.0 | 1.14× faster |
| Arguments: astype copy | 512 × 3, float64 | 110.0 | 95.0 | 1.16× faster |
| Array method: transpose | 1,024 elements | 172.0 | 147.0 | 1.17× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,080.0 | 2,620.0 | 1.18× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,000.0 | 1,700.0 | 1.18× faster |
| Array method: transpose | 3 elements | 173.0 | 147.0 | 1.18× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,950.0 | 1.18× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,900.0 | 3,300.0 | 1.18× faster |
| Array method: tolist | 1,024 elements | 11,608.0 | 9,789.8 | 1.19× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 1,000.0 | 1.20× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,330.0 | 2,770.0 | 1.20× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,510.0 | 3,750.0 | 1.20× faster |
| integer remainder | 1,024 elements, int64 | 1,405.2 | 1,166.9 | 1.20× faster |
| integer mod | 1,024 elements, int64 | 1,405.9 | 1,166.1 | 1.21× faster |
| hypot | 1,024 elements | 3,039.0 | 2,518.0 | 1.21× faster |
| integer add | 1,024 elements, int64 | 480.0 | 397.1 | 1.21× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,900.0 | 1.21× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,900.0 | 1.21× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,900.0 | 3,200.0 | 1.22× faster |
| Arguments: astype copy | 8 × 3, float64 | 110.0 | 90.0 | 1.22× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,416.8 | 1,150.7 | 1.23× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,700.0 | 1.24× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,453.7 | 1,174.0 | 1.24× faster |
| ceil | 1,024 elements | 424.7 | 342.5 | 1.24× faster |
| Array method: reshape | 1,024 elements | 137.7 | 111.0 | 1.24× faster |
| Array method: ravel | 3 elements | 99.3 | 79.0 | 1.26× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 1,900.0 | 1.26× faster |
| Array method: ravel | 1,024 elements | 99.2 | 78.2 | 1.27× faster |
| Array method: prod | 1,024 elements | 1,694.5 | 1,335.5 | 1.27× faster |
| pow | 3 elements | 268.3 | 210.5 | 1.27× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,800.0 | 1.28× faster |
| Output reuse: floor | 512 × 3, float64 | 460.0 | 360.0 | 1.28× faster |
| power | 3 elements | 269.5 | 210.6 | 1.28× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 2,100.0 | 1.29× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 51,026.5 | 39,582.5 | 1.29× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,830.0 | 4,520.0 | 1.29× faster |
| float64 | scalar 1,024 | 104.0 | 80.5 | 1.29× faster |
| bitwise not | 1,024 elements | 421.4 | 325.9 | 1.29× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,855.0 | 4,520.0 | 1.30× faster |
| invert | 1,024 elements | 426.3 | 327.6 | 1.30× faster |
| bitwise invert | 1,024 elements | 427.5 | 327.3 | 1.31× faster |
| fromiter | 1,024 elements | 13,609.5 | 10,382.0 | 1.31× faster |
| float64 | scalar 3 | 105.0 | 80.0 | 1.31× faster |
| integer divmod | 1,024 elements, int64 | 1,893.5 | 1,442.0 | 1.31× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 46,816.5 | 35,634.5 | 1.31× faster |
| Output reuse: sqrt | 512 × 3, float64 | 790.0 | 600.0 | 1.32× faster |
| integer negative | 1,024 elements, int64 | 429.3 | 325.4 | 1.32× faster |
| integer operator.add | 1,024 elements, int64 | 499.8 | 378.3 | 1.32× faster |
| Arguments: fromiter count | 512 Python integers | 7,040.0 | 5,325.0 | 1.32× faster |
| multiply | 3 elements | 248.5 | 187.5 | 1.33× faster |
| Output reuse: sign | 512 × 3, float64 | 1,010.0 | 760.0 | 1.33× faster |
| subtract | 3 elements | 248.4 | 186.9 | 1.33× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,348.3 | 1,014.4 | 1.33× faster |
| operator.divmod | 1,024 elements | 1,914.5 | 1,439.3 | 1.33× faster |
| add | 3 elements | 248.7 | 186.8 | 1.33× faster |
| frombuffer.writable | 3 elements | 156.5 | 117.5 | 1.33× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 600.0 | 1.33× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 400.0 | 300.0 | 1.33× faster |
| right shift | 1,024 elements | 531.6 | 398.7 | 1.33× faster |
| integer abs | 1,024 elements, int64 | 432.3 | 323.7 | 1.34× faster |
| left shift | 1,024 elements | 508.1 | 380.0 | 1.34× faster |
| bincount | 1,024 elements | 1,550.5 | 1,159.5 | 1.34× faster |
| integer absolute | 1,024 elements, int64 | 433.8 | 323.1 | 1.34× faster |
| mod | 3 elements | 269.4 | 200.6 | 1.34× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,150.0 | 1,600.0 | 1.34× faster |
| divide | 1,024 elements | 490.2 | 364.8 | 1.34× faster |
| zeros | 1,024 elements | 228.9 | 169.9 | 1.35× faster |
| remainder | 3 elements | 272.4 | 201.8 | 1.35× faster |
| Output reuse: degrees | 8 × 3, float64 | 270.0 | 200.0 | 1.35× faster |
| nvarray | 3 elements | 119.4 | 87.6 | 1.36× faster |
| Output reuse: trunc | 512 × 3, float64 | 450.0 | 330.0 | 1.36× faster |
| true divide | 1,024 elements | 500.4 | 365.8 | 1.37× faster |
| Output reuse: logical not | 512 × 3, float64 | 850.0 | 620.0 | 1.37× faster |
| isinf | 1,024 elements | 425.0 | 307.0 | 1.38× faster |
| iterable | 1,024 elements | 108.0 | 78.0 | 1.38× faster |
| iterable | 3 elements | 107.5 | 77.5 | 1.39× faster |
| integer operator.negative | 1,024 elements, int64 | 441.1 | 318.0 | 1.39× faster |
| integer minimum | 1,024 elements, int64 | 514.7 | 370.8 | 1.39× faster |
| zeros | 3 elements | 119.7 | 86.2 | 1.39× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,633.3 | 1,175.6 | 1.39× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,050.0 | 8,650.0 | 1.39× faster |
| isnan | 1,024 elements | 431.0 | 308.5 | 1.40× faster |
| integer floor divide | 1,024 elements, int64 | 1,409.9 | 1,008.3 | 1.40× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 500.0 | 1.40× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 500.0 | 1.40× faster |
| Output reuse: divmod | 8 × 3, float64 | 890.0 | 635.0 | 1.40× faster |
| operator.right shift | 1,024 elements | 546.7 | 389.1 | 1.41× faster |
| Arguments: bincount weights | 512 elements | 1,070.0 | 760.0 | 1.41× faster |
| integer maximum | 1,024 elements, int64 | 518.5 | 368.2 | 1.41× faster |
| frombuffer.writable | 1,024 elements | 165.5 | 117.5 | 1.41× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 1,700.0 | 1.41× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 1,700.0 | 1.41× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,400.0 | 1,700.0 | 1.41× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 325.0 | 230.0 | 1.41× faster |
| integer operator.absolute | 1,024 elements, int64 | 445.6 | 315.3 | 1.41× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,200.0 | 1,550.0 | 1.42× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,700.0 | 2,600.0 | 1.42× faster |
| operator.left shift | 1,024 elements | 527.3 | 369.6 | 1.43× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,000.0 | 1,400.0 | 1.43× faster |
| Array method: reshape | 3 elements | 137.3 | 96.0 | 1.43× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,640.0 | 10,910.0 | 1.43× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 2,300.0 | 1.43× faster |
| frombuffer | 1,024 elements | 165.0 | 115.0 | 1.43× faster |
| Output reuse: stack | 512 × 3, float64 | 4,480.0 | 3,120.0 | 1.44× faster |
| integer operator.invert | 1,024 elements, int64 | 459.2 | 319.5 | 1.44× faster |
| Output reuse: ceil | 512 × 3, float64 | 460.0 | 320.0 | 1.44× faster |
| operator.floordiv | 1,024 elements | 1,427.5 | 992.9 | 1.44× faster |
| frombuffer | 3 elements | 165.5 | 115.0 | 1.44× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,450.0 | 8,650.0 | 1.44× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,500.0 | 1.44× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,500.0 | 1.44× faster |
| nvarray | 1,024 elements | 229.7 | 159.5 | 1.44× faster |
| empty | 3 elements | 120.7 | 83.8 | 1.44× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,750.0 | 2,600.0 | 1.44× faster |
| Output reuse: logical not | 8 × 3, float64 | 260.0 | 180.0 | 1.44× faster |
| minimum | 1,024 elements | 497.0 | 344.0 | 1.44× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,730.0 | 10,860.0 | 1.45× faster |
| maximum | 1,024 elements | 499.2 | 343.8 | 1.45× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,600.0 | 1,100.0 | 1.45× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,600.0 | 1,100.0 | 1.45× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 990.0 | 680.0 | 1.46× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,207.9 | 1,506.5 | 1.47× faster |
| integer not equal | 1,024 elements, int64 | 469.6 | 320.3 | 1.47× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,850.0 | 10,800.0 | 1.47× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,500.0 | 1,700.0 | 1.47× faster |
| Output reuse: trunc | 8 × 3, float64 | 250.0 | 170.0 | 1.47× faster |
| Output reuse: square | 8 × 3, float64 | 250.0 | 170.0 | 1.47× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 870.0 | 590.0 | 1.47× faster |
| fmin | 1,024 elements | 533.5 | 360.0 | 1.48× faster |
| fmax | 1,024 elements | 533.0 | 359.5 | 1.48× faster |
| Output reuse: isfinite | 512 × 3, float64 | 430.0 | 290.0 | 1.48× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,300.0 | 1,550.0 | 1.48× faster |
| Arguments: fromiter count | 8 Python integers | 505.0 | 340.0 | 1.49× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 880.0 | 590.0 | 1.49× faster |
| floor divide | 3 elements | 269.2 | 180.4 | 1.49× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,165.0 | 1,450.0 | 1.49× faster |
| true divide | 3 elements | 242.2 | 161.6 | 1.50× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 2,000.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 400.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 2,200.0 | 1.50× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,900.0 | 2,600.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 300.0 | 200.0 | 1.50× faster |
| Arguments: empty like shape | 8 × 3, float64 | 270.0 | 180.0 | 1.50× faster |
| trunc | 3 elements | 250.5 | 167.0 | 1.50× faster |
| fmin.different | 1,024 elements | 499.0 | 332.0 | 1.50× faster |
| divide | 3 elements | 243.1 | 161.6 | 1.50× faster |
| interp.periodic | 1,024 elements | 25,335.0 | 16,664.5 | 1.52× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 670.0 | 440.0 | 1.52× faster |
| interp | 1,024 elements | 4,795.5 | 3,149.0 | 1.52× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 2,100.0 | 1.52× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 450.0 | 295.0 | 1.53× faster |
| Output reuse: exp | 8 × 3, float64 | 290.0 | 190.0 | 1.53× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,900.0 | 8,450.0 | 1.53× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 13,300.0 | 8,700.0 | 1.53× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 13,300.0 | 8,700.0 | 1.53× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,600.0 | 1,700.0 | 1.53× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,310.0 | 1,510.0 | 1.53× faster |
| 3D vector subtraction | pre-existing rows | 261.4 | 170.8 | 1.53× faster |
| square | 3 elements | 256.0 | 167.0 | 1.53× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,300.0 | 1,500.0 | 1.53× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 1,500.0 | 1.53× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 1,500.0 | 1.53× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,800.0 | 2,470.0 | 1.54× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 13,100.0 | 8,500.0 | 1.54× faster |
| Output reuse: radians | 8 × 3, float64 | 270.0 | 175.0 | 1.54× faster |
| in-place floor divide | 1,024 elements | 1,700.0 | 1,100.0 | 1.55× faster |
| integer equal | 1,024 elements, int64 | 440.9 | 285.0 | 1.55× faster |
| 2D vector subtraction | pre-existing rows | 261.0 | 168.6 | 1.55× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 2,000.0 | 1.55× faster |
| 3D vector component-wise multiplication | pre-existing rows | 262.9 | 169.6 | 1.55× faster |
| integer less equal | 1,024 elements, int64 | 442.8 | 285.6 | 1.55× faster |
| power | 1,024 elements | 6,829.5 | 4,403.9 | 1.55× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 450.0 | 290.0 | 1.55× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 450.0 | 290.0 | 1.55× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 670.0 | 430.0 | 1.56× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,650.0 | 1,700.0 | 1.56× faster |
| fromiter | 3 elements | 380.5 | 244.0 | 1.56× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 13,100.0 | 8,399.9 | 1.56× faster |
| 2D vector component-wise multiplication | pre-existing rows | 261.7 | 167.7 | 1.56× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 2,050.0 | 1.56× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,800.0 | 8,200.0 | 1.56× faster |
| around.decimals | 1,024 elements | 2,060.0 | 1,319.0 | 1.56× faster |
| pow | 1,024 elements | 6,850.7 | 4,385.4 | 1.56× faster |
| 3D vector addition | pre-existing rows | 264.4 | 168.7 | 1.57× faster |
| copysign | 3 elements | 272.0 | 173.5 | 1.57× faster |
| integer less | 1,024 elements, int64 | 444.3 | 283.2 | 1.57× faster |
| Output reuse: square | 512 × 3, float64 | 455.0 | 290.0 | 1.57× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,600.0 | 18,840.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,300.0 | 2,100.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,300.0 | 2,100.0 | 1.57× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,400.0 | 1.57× faster |
| empty | 1,024 elements | 141.5 | 90.0 | 1.57× faster |
| floor | 1,024 elements | 418.9 | 266.3 | 1.57× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,900.0 | 8,200.0 | 1.57× faster |
| ndim | 3 elements | 153.5 | 97.5 | 1.57× faster |
| integer greater | 1,024 elements, int64 | 446.6 | 283.6 | 1.57× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 13,150.0 | 8,350.0 | 1.57× faster |
| ndim | 1,024 elements | 153.0 | 97.0 | 1.58× faster |
| fabs | 3 elements | 252.0 | 159.5 | 1.58× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 680.0 | 430.0 | 1.58× faster |
| 2D vector addition | pre-existing rows | 263.5 | 166.5 | 1.58× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 950.0 | 600.0 | 1.58× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 950.0 | 600.0 | 1.58× faster |
| sqrt out | 512 elements | 460.0 | 290.0 | 1.59× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,700.0 | 1.59× faster |
| where(condition): 1d | 8 elements | 270.0 | 170.0 | 1.59× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,700.0 | 1,700.0 | 1.59× faster |
| integer greater equal | 1,024 elements, int64 | 450.9 | 282.4 | 1.60× faster |
| trunc | 1,024 elements | 445.5 | 278.5 | 1.60× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 500.0 | 1.60× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 500.0 | 1.60× faster |
| sin out | 8 elements | 280.0 | 175.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 400.0 | 250.0 | 1.60× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 500.0 | 1.60× faster |
| round.decimals | 1,024 elements | 2,086.5 | 1,304.0 | 1.60× faster |
| Output reuse: round | 512 × 3, float64 | 865.0 | 540.0 | 1.60× faster |
| var | 3 elements | 4,565.0 | 2,849.5 | 1.60× faster |
| integer operator.not equal | 1,024 elements, int64 | 491.2 | 306.4 | 1.60× faster |
| sqrt | 1,024 elements | 623.1 | 388.5 | 1.60× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,785.7 | 2,358.3 | 1.61× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,290.0 | 18,860.0 | 1.61× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,250.0 | 1,400.0 | 1.61× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,250.0 | 1,400.0 | 1.61× faster |
| Output reuse: rint | 512 × 3, float64 | 450.0 | 280.0 | 1.61× faster |
| Arguments: empty like shape | 512 × 3, float64 | 290.0 | 180.0 | 1.61× faster |
| vecdot | 1,024 elements | 881.0 | 546.0 | 1.61× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,250.0 | 8,200.0 | 1.62× faster |
| negative | 1,024 elements | 422.9 | 261.7 | 1.62× faster |
| var | 1,024 elements | 5,540.0 | 3,415.5 | 1.62× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 650.0 | 400.0 | 1.62× faster |
| squeeze | 1 × 3 | 247.0 | 152.0 | 1.62× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,200.0 | 1,350.0 | 1.63× faster |
| Output reuse: log | 8 × 3, float64 | 310.0 | 190.0 | 1.63× faster |
| Output reuse: log2 | 8 × 3, float64 | 310.0 | 190.0 | 1.63× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,250.0 | 2,600.0 | 1.63× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 2,200.0 | 1.64× faster |
| Arguments: transpose axes | 512 × 3, float64 | 360.0 | 220.0 | 1.64× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,600.0 | 8,300.0 | 1.64× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,600.0 | 8,300.0 | 1.64× faster |
| Arguments: take clip | 8 × 3, float64 | 705.0 | 430.0 | 1.64× faster |
| Output reuse: signbit | 512 × 3, float64 | 410.0 | 250.0 | 1.64× faster |
| prod | 1,024 elements | 2,148.5 | 1,308.5 | 1.64× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,300.0 | 8,100.0 | 1.64× faster |
| abs | 1,024 elements | 428.7 | 261.0 | 1.64× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,400.0 | 1.64× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,250.0 | 760.0 | 1.64× faster |
| absolute | 1,024 elements | 430.0 | 260.9 | 1.65× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,550.0 | 6,400.0 | 1.65× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 330.0 | 200.0 | 1.65× faster |
| Output reuse: expm1 | 8 × 3, float64 | 330.0 | 200.0 | 1.65× faster |
| fmax | 3 elements | 286.5 | 173.5 | 1.65× faster |
| array | 3 elements | 225.9 | 136.6 | 1.65× faster |
| multiply | 1,024 elements | 488.4 | 295.3 | 1.65× faster |
| empty like | 3 elements | 203.5 | 123.0 | 1.65× faster |
| add | 1,024 elements | 488.2 | 294.4 | 1.66× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,330.0 | 800.0 | 1.66× faster |
| diagonal | 32 × 32 | 450.5 | 270.5 | 1.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,000.0 | 3,000.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 500.0 | 300.0 | 1.67× faster |
| in-place floor divide | 3 elements | 500.0 | 300.0 | 1.67× faster |
| Output reuse: arcsin | 8 × 3, float64 | 350.0 | 210.0 | 1.67× faster |
| Output reuse: right shift | 8 × 3, int64 | 450.0 | 270.0 | 1.67× faster |
| fmin | 3 elements | 288.5 | 173.0 | 1.67× faster |
| Output reuse: minimum | 512 × 3, float64 | 910.0 | 545.0 | 1.67× faster |
| concatenate | 3 elements | 455.0 | 272.5 | 1.67× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,700.0 | 6,400.0 | 1.67× faster |
| subtract | 1,024 elements | 491.2 | 292.5 | 1.68× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,100.0 | 7,800.0 | 1.68× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,100.0 | 7,800.0 | 1.68× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,250.0 | 6,100.0 | 1.68× faster |
| Arguments: transpose axes | 8 × 3, float64 | 370.0 | 220.0 | 1.68× faster |
| atleast 1d | 3 elements | 225.5 | 134.0 | 1.68× faster |
| Output reuse: maximum | 512 × 3, float64 | 910.0 | 540.0 | 1.69× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,700.0 | 1,600.0 | 1.69× faster |
| arcsinh | 3 elements | 262.5 | 155.5 | 1.69× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,300.0 | 6,100.0 | 1.69× faster |
| Array protocol: unpickle | 3 int64 elements | 1,906.7 | 1,129.1 | 1.69× faster |
| Output reuse: divide | 512 × 3, float64 | 685.0 | 405.0 | 1.69× faster |
| Array method: copy | 3 elements | 163.3 | 96.5 | 1.69× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,200.0 | 1,300.0 | 1.69× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,200.0 | 1,300.0 | 1.69× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,320.0 | 780.0 | 1.69× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 1,950.0 | 1.69× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,300.0 | 1.69× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,300.0 | 1.69× faster |
| Output reuse: left shift | 8 × 3, int64 | 450.0 | 265.0 | 1.70× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,920.0 | 1,130.0 | 1.70× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,600.0 | 8,000.0 | 1.70× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 850.0 | 500.0 | 1.70× faster |
| Output reuse: arctan | 8 × 3, float64 | 340.0 | 200.0 | 1.70× faster |
| flip | 1,024 elements | 335.0 | 197.0 | 1.70× faster |
| Output reuse: clip | 512 × 3, float64 | 2,280.0 | 1,340.0 | 1.70× faster |
| atleast 1d | 1,024 elements | 228.0 | 134.0 | 1.70× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,900.0 | 1,700.0 | 1.71× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,500.0 | 7,900.0 | 1.71× faster |
| diagonal | 1 × 3 | 464.0 | 271.5 | 1.71× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 350.0 | 1.71× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 700.0 | 1.71× faster |
| Output reuse: sinh | 8 × 3, float64 | 360.0 | 210.0 | 1.71× faster |
| logical not | 1,024 elements | 676.7 | 394.7 | 1.71× faster |
| integer operator.less | 1,024 elements, int64 | 464.4 | 270.6 | 1.72× faster |
| integer floor divide | 3 elements, int64 | 250.4 | 145.9 | 1.72× faster |
| integer operator.less equal | 1,024 elements, int64 | 464.2 | 270.0 | 1.72× faster |
| where(condition): 2d | 8 × 2 | 430.0 | 250.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,800.0 | 1.72× faster |
| integer operator.equal | 1,024 elements, int64 | 464.4 | 269.3 | 1.72× faster |
| Output reuse: take | 8 × 3, float64 | 1,010.0 | 585.0 | 1.73× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,500.0 | 5,500.0 | 1.73× faster |
| arange | 1,024 elements | 458.9 | 264.8 | 1.73× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 1,500.0 | 1.73× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,500.0 | 1.73× faster |
| integer operator.greater | 1,024 elements, int64 | 467.1 | 269.0 | 1.74× faster |
| rint | 3 elements | 247.5 | 142.5 | 1.74× faster |
| integer operator.greater equal | 1,024 elements, int64 | 468.9 | 269.8 | 1.74× faster |
| Array method: flatten | 3 elements | 166.9 | 96.0 | 1.74× faster |
| arcsin | 3 elements | 255.0 | 146.5 | 1.74× faster |
| ones | 1,024 elements | 726.0 | 417.0 | 1.74× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,050.0 | 2,900.0 | 1.74× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,550.0 | 890.0 | 1.74× faster |
| size | 3 elements | 181.5 | 104.0 | 1.75× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 699.9 | 400.0 | 1.75× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,150.0 | 1,800.0 | 1.75× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,150.0 | 1,800.0 | 1.75× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 700.0 | 400.0 | 1.75× faster |
| in-place left shift | 1,024 elements | 700.0 | 400.0 | 1.75× faster |
| in-place right shift | 1,024 elements | 700.0 | 400.0 | 1.75× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,300.0 | 5,300.0 | 1.75× faster |
| Output reuse: log1p | 8 × 3, float64 | 360.0 | 205.0 | 1.76× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,190.0 | 18,850.0 | 1.76× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 2,100.0 | 1.76× faster |
| Output reuse: amax | 512 × 3, float64 | 9,290.0 | 5,270.0 | 1.76× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,700.0 | 1.76× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 1,700.0 | 1.76× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,000.0 | 1,700.0 | 1.76× faster |
| fmin.different | 3 elements | 255.0 | 144.5 | 1.76× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| Output reuse: negative | 512 × 3, float64 | 460.0 | 260.0 | 1.77× faster |
| integer equal | 3 elements, int64 | 249.0 | 140.7 | 1.77× faster |
| square | 1,024 elements | 440.0 | 248.5 | 1.77× faster |
| Output reuse: less equal | 512 × 3, float64 | 780.0 | 440.0 | 1.77× faster |
| flip | 3 elements | 348.5 | 196.5 | 1.77× faster |
| Output reuse: tan | 512 × 3, float64 | 4,580.0 | 2,580.0 | 1.78× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 450.0 | 1.78× faster |
| integer not equal | 3 elements, int64 | 248.3 | 139.6 | 1.78× faster |
| Arguments: searchsorted right | 512 elements | 660.0 | 370.0 | 1.78× faster |
| integer less equal | 3 elements, int64 | 250.5 | 140.4 | 1.78× faster |
| size | 1,024 elements | 182.0 | 102.0 | 1.78× faster |
| log1p | 3 elements | 265.0 | 148.5 | 1.78× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 33,565.0 | 18,800.0 | 1.79× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,400.0 | 1.79× faster |
| Output reuse: sqrt | 8 × 3, float64 | 250.0 | 140.0 | 1.79× faster |
| Output reuse: floor | 8 × 3, float64 | 250.0 | 140.0 | 1.79× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,400.0 | 1,900.0 | 1.79× faster |
| Output reuse: greater | 512 × 3, float64 | 780.0 | 435.0 | 1.79× faster |
| Output reuse: floor divide | 8 × 3, float64 | 610.0 | 340.0 | 1.79× faster |
| integer greater | 3 elements, int64 | 252.8 | 140.8 | 1.80× faster |
| Output reuse: less | 512 × 3, float64 | 790.0 | 440.0 | 1.80× faster |
| Output reuse: greater equal | 512 × 3, float64 | 790.0 | 440.0 | 1.80× faster |
| sinh | 3 elements | 269.5 | 150.0 | 1.80× faster |
| full | 1,024 elements | 655.0 | 364.0 | 1.80× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 500.0 | 1.80× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 500.0 | 1.80× faster |
| logical xor | 3 elements | 249.3 | 138.5 | 1.80× faster |
| rad2deg | 3 elements | 226.4 | 125.7 | 1.80× faster |
| logical or | 3 elements | 253.2 | 140.4 | 1.80× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 920.0 | 510.0 | 1.80× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,350.0 | 1,300.0 | 1.81× faster |
| integer less | 3 elements, int64 | 252.2 | 139.3 | 1.81× faster |
| arctan | 3 elements | 269.0 | 148.5 | 1.81× faster |
| degrees | 3 elements | 227.7 | 125.7 | 1.81× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,900.0 | 1,600.0 | 1.81× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,900.0 | 1,600.0 | 1.81× faster |
| log10 | 3 elements | 261.0 | 144.0 | 1.81× faster |
| equal | 3 elements | 256.2 | 141.2 | 1.81× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,795.0 | 8,700.0 | 1.82× faster |
| not equal | 3 elements | 255.9 | 140.9 | 1.82× faster |
| greater | 3 elements | 258.3 | 142.2 | 1.82× faster |
| expm1 | 3 elements | 262.5 | 144.5 | 1.82× faster |
| left shift | 3 elements | 248.0 | 136.5 | 1.82× faster |
| integer power | 3 elements, int64 | 250.4 | 137.7 | 1.82× faster |
| less | 3 elements | 254.8 | 140.1 | 1.82× faster |
| bitwise and | 3 elements | 247.0 | 135.6 | 1.82× faster |
| integer greater equal | 3 elements, int64 | 255.2 | 140.1 | 1.82× faster |
| log2 | 3 elements | 250.5 | 137.5 | 1.82× faster |
| 3D vector component-wise division | pre-existing rows | 256.9 | 141.0 | 1.82× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 1,700.0 | 1.82× faster |
| concatenate | 1,024 elements | 852.0 | 467.0 | 1.82× faster |
| integer remainder | 3 elements, int64 | 251.0 | 137.4 | 1.83× faster |
| less equal | 3 elements | 256.0 | 140.1 | 1.83× faster |
| integer pow | 3 elements, int64 | 251.6 | 137.6 | 1.83× faster |
| bitwise or | 3 elements | 248.5 | 135.7 | 1.83× faster |
| integer mod | 3 elements, int64 | 250.5 | 136.7 | 1.83× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 1,500.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 770.0 | 420.0 | 1.83× faster |
| not equal | 1,024 elements | 596.2 | 325.0 | 1.83× faster |
| Output reuse: equal | 512 × 3, float64 | 790.0 | 430.0 | 1.84× faster |
| Output reuse: not equal | 512 × 3, float64 | 790.0 | 430.0 | 1.84× faster |
| deg2rad | 3 elements | 227.6 | 123.8 | 1.84× faster |
| Output reuse: abs | 512 × 3, float64 | 460.0 | 250.0 | 1.84× faster |
| copysign | 1,024 elements | 721.5 | 392.0 | 1.84× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 1,900.0 | 1.84× faster |
| bitwise and | 1,024 elements | 472.0 | 256.0 | 1.84× faster |
| Array method: copy | 1,024 elements | 334.1 | 181.1 | 1.84× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| Arguments: take wrap | 8 × 3, float64 | 720.0 | 390.0 | 1.85× faster |
| isfinite | 1,024 elements | 432.0 | 234.0 | 1.85× faster |
| Array method: flatten | 1,024 elements | 336.2 | 181.9 | 1.85× faster |
| Arguments: bincount weights | 8 elements | 370.0 | 200.0 | 1.85× faster |
| bitwise xor | 3 elements | 250.9 | 135.6 | 1.85× faster |
| bitwise or | 1,024 elements | 473.1 | 255.6 | 1.85× faster |
| radians | 3 elements | 229.4 | 123.8 | 1.85× faster |
| 2D vector component-wise division | pre-existing rows | 256.7 | 138.4 | 1.85× faster |
| operator.divmod | 3 elements | 560.9 | 302.3 | 1.86× faster |
| arctan2 | 3 elements | 267.4 | 144.1 | 1.86× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 650.0 | 350.0 | 1.86× faster |
| Output reuse: positive | 8 × 3, float64 | 260.0 | 140.0 | 1.86× faster |
| Output reuse: sign | 8 × 3, float64 | 260.0 | 140.0 | 1.86× faster |
| bitwise xor | 1,024 elements | 474.3 | 254.8 | 1.86× faster |
| log | 3 elements | 256.0 | 137.5 | 1.86× faster |
| sign | 1,024 elements | 953.2 | 511.9 | 1.86× faster |
| right shift | 3 elements | 250.1 | 134.3 | 1.86× faster |
| exp | 3 elements | 261.0 | 140.0 | 1.86× faster |
| integer add | 3 elements, int64 | 250.1 | 134.1 | 1.87× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,530.0 | 820.0 | 1.87× faster |
| greater equal | 3 elements | 260.4 | 139.3 | 1.87× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 580.0 | 310.0 | 1.87× faster |
| Output reuse: amin | 512 × 3, float64 | 9,295.0 | 4,960.0 | 1.87× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 400.0 | 1.88× faster |
| Output reuse: cos | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Array method: astype | 3 elements | 203.3 | 108.2 | 1.88× faster |
| isfinite | 3 elements | 249.0 | 132.5 | 1.88× faster |
| bincount | 3 elements | 269.0 | 143.0 | 1.88× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,600.0 | 5,100.0 | 1.88× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,600.0 | 5,100.0 | 1.88× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 320.0 | 170.0 | 1.88× faster |
| unique: return counts | 512 elements | 7,300.0 | 3,870.0 | 1.89× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,000.0 | 5,300.0 | 1.89× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,000.0 | 5,300.0 | 1.89× faster |
| isscalar | 1,024 elements | 435.0 | 230.5 | 1.89× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,650.0 | 1,400.0 | 1.89× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,400.0 | 2,850.0 | 1.89× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,900.0 | 1.89× faster |
| Output reuse: log10 | 8 × 3, float64 | 360.0 | 190.0 | 1.89× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,200.0 | 5,900.0 | 1.90× faster |
| signbit | 3 elements | 253.5 | 133.5 | 1.90× faster |
| integer subtract | 3 elements, int64 | 248.9 | 131.0 | 1.90× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,600.0 | 6,100.0 | 1.90× faster |
| divmod | 1,024 elements | 7,841.7 | 4,118.7 | 1.90× faster |
| integer multiply | 3 elements, int64 | 249.5 | 130.9 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| Arguments: sort descending | 512 × 3, float64 | 8,405.0 | 4,395.0 | 1.91× faster |
| integer subtract | 1,024 elements, int64 | 478.1 | 249.9 | 1.91× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,150.0 | 600.0 | 1.92× faster |
| atleast 2d | 1,024 elements | 393.5 | 205.0 | 1.92× faster |
| nanmax | 1,024 elements, finite/NaN | 1,782.0 | 927.5 | 1.92× faster |
| isscalar | 3 elements | 441.0 | 229.5 | 1.92× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| sqrt out | 8 elements | 250.0 | 130.0 | 1.92× faster |
| Output reuse: rint | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| Output reuse: signbit | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| Output reuse: invert | 8 × 3, int64 | 250.0 | 130.0 | 1.92× faster |
| Output reuse: power | 512 × 3, float64 | 10,130.0 | 5,260.0 | 1.93× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,400.0 | 2,800.0 | 1.93× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,300.0 | 5,850.0 | 1.93× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,600.0 | 6,000.0 | 1.93× faster |
| Output reuse: tan | 8 × 3, float64 | 330.0 | 170.0 | 1.94× faster |
| nanmin | 1,024 elements, finite/NaN | 1,798.5 | 926.0 | 1.94× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,800.0 | 1.94× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,450.0 | 2,800.0 | 1.95× faster |
| isnan | 3 elements | 257.0 | 132.0 | 1.95× faster |
| signbit | 1,024 elements | 410.5 | 210.5 | 1.95× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 410.0 | 210.0 | 1.95× faster |
| isinf | 3 elements | 257.0 | 131.5 | 1.95× faster |
| atleast 2d | 3 elements | 400.0 | 204.5 | 1.96× faster |
| logical and | 3 elements | 253.5 | 129.3 | 1.96× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,500.0 | 2,800.0 | 1.96× faster |
| logical and | 1,024 elements | 1,011.6 | 511.3 | 1.98× faster |
| floor | 3 elements | 231.3 | 116.8 | 1.98× faster |
| unique | 1,024 elements | 12,375.5 | 6,248.1 | 1.98× faster |
| integer divmod | 3 elements, int64 | 566.5 | 286.0 | 1.98× faster |
| hypot | 3 elements | 251.2 | 126.4 | 1.99× faster |
| full like | 1,024 elements | 800.0 | 402.0 | 1.99× faster |
| ceil | 3 elements | 231.1 | 116.1 | 1.99× faster |
| arange | 3 elements | 265.4 | 133.0 | 2.00× faster |
| array split | 1,024 elements | 3,853.0 | 1,929.5 | 2.00× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 494.8 | 247.6 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 699.9 | 350.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 799.9 | 400.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 799.9 | 400.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,200.0 | 600.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 600.0 | 300.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,350.0 | 2.00× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,350.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 300.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 350.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 450.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 300.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 500.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 500.0 | 2.00× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 800.0 | 400.0 | 2.00× faster |
| in-place power | 3 elements | 300.0 | 150.0 | 2.00× faster |
| Arguments: astype dtype | 8 × 3, float64 | 240.0 | 120.0 | 2.00× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 330.0 | 165.0 | 2.00× faster |
| Output reuse: abs | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: negative | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: sin | 8 × 3, float64 | 320.0 | 160.0 | 2.00× faster |
| Output reuse: arccos | 8 × 3, float64 | 340.0 | 170.0 | 2.00× faster |
| Output reuse: ceil | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: isnan | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: isfinite | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| repeat | 1,024 elements | 1,650.5 | 823.5 | 2.00× faster |
| rint | 1,024 elements | 445.0 | 222.0 | 2.00× faster |
| operator.floordiv | 3 elements | 263.3 | 131.1 | 2.01× faster |
| Array protocol: pickle | 3 int64 elements | 3,164.1 | 1,575.3 | 2.01× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,395.0 | 1,190.0 | 2.01× faster |
| integer pow | 1,024 elements, int64 | 1,308.1 | 649.4 | 2.01× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 494.5 | 245.2 | 2.02× faster |
| integer power | 1,024 elements, int64 | 1,309.6 | 649.1 | 2.02× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11,300.0 | 5,600.0 | 2.02× faster |
| Output reuse: concatenate | 8 × 3, float64 | 565.0 | 280.0 | 2.02× faster |
| Output reuse: copysign | 512 × 3, float64 | 970.0 | 480.0 | 2.02× faster |
| floor divide | 1,024 elements | 7,476.5 | 3,693.2 | 2.02× faster |
| squeeze | 1 × 16 × 64 | 239.0 | 118.0 | 2.03× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,250.0 | 1,600.0 | 2.03× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,100.0 | 3,000.0 | 2.03× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,650.0 | 1,300.0 | 2.04× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,535.0 | 1,730.0 | 2.04× faster |
| Output reuse: divmod | 512 × 3, float64 | 12,785.0 | 6,250.0 | 2.05× faster |
| copy | 3 elements | 310.0 | 151.5 | 2.05× faster |
| operator.xor | 1,024 elements | 500.3 | 244.5 | 2.05× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 8,400.0 | 4,100.0 | 2.05× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,250.0 | 610.0 | 2.05× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 820.0 | 400.0 | 2.05× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 820.0 | 400.0 | 2.05× faster |
| Output reuse: fmax | 512 × 3, float64 | 820.0 | 400.0 | 2.05× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 11,500.0 | 5,600.0 | 2.05× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,600.0 | 2.06× faster |
| Output reuse: add | 512 × 3, float64 | 640.0 | 310.0 | 2.06× faster |
| integer operator.bitwise or | 3 elements, int64 | 261.1 | 126.4 | 2.07× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| Output reuse: vecdot | 8 × 3, float64 | 600.0 | 290.0 | 2.07× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,900.0 | 1,400.0 | 2.07× faster |
| operator.left shift | 3 elements | 260.4 | 125.6 | 2.07× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,960.0 | 945.0 | 2.07× faster |
| Output reuse: arccos | 512 × 3, float64 | 5,500.0 | 2,650.0 | 2.08× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| Output reuse: isinf | 8 × 3, float64 | 270.0 | 130.0 | 2.08× faster |
| around.decimals | 3 elements | 1,436.5 | 691.5 | 2.08× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,200.0 | 4,900.0 | 2.08× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,200.0 | 4,900.0 | 2.08× faster |
| linspace: dtype=float64 | 512 samples | 3,290.0 | 1,580.0 | 2.08× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,205.0 | 3,940.0 | 2.08× faster |
| equal | 1,024 elements | 598.5 | 287.3 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,230.0 | 1,070.0 | 2.08× faster |
| integer operator.bitwise and | 3 elements, int64 | 261.3 | 125.3 | 2.09× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,380.0 | 1,620.0 | 2.09× faster |
| integer operator.power | 1,024 elements, int64 | 1,321.3 | 633.2 | 2.09× faster |
| result type | 3 elements | 143.9 | 68.9 | 2.09× faster |
| result type | 1,024 elements | 143.5 | 68.7 | 2.09× faster |
| operator.xor | 3 elements | 263.4 | 126.0 | 2.09× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,050.0 | 4,800.0 | 2.09× faster |
| copy | 1,024 elements | 502.5 | 240.0 | 2.09× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 6,700.1 | 3,200.0 | 2.09× faster |
| Output reuse: hypot | 8 × 3, float64 | 440.0 | 210.0 | 2.10× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,850.0 | 4,700.0 | 2.10× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 985.0 | 470.0 | 2.10× faster |
| Array method: min | 1,024 elements | 505.3 | 241.1 | 2.10× faster |
| less equal | 1,024 elements | 593.2 | 282.9 | 2.10× faster |
| round.decimals | 3 elements | 1,449.5 | 690.5 | 2.10× faster |
| normalize | 1,024 elements | 1,891.8 | 901.1 | 2.10× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,100.0 | 1,000.0 | 2.10× faster |
| Output reuse: subtract | 512 × 3, float64 | 630.0 | 300.0 | 2.10× faster |
| Output reuse: fmin | 512 × 3, float64 | 820.0 | 390.0 | 2.10× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,000.0 | 1,900.0 | 2.11× faster |
| Output reuse: add | 8 × 3, float64 | 400.0 | 190.0 | 2.11× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,900.0 | 900.0 | 2.11× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,900.0 | 900.0 | 2.11× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 243.0 | 115.1 | 2.11× faster |
| integer multiply | 1,024 elements, int64 | 775.7 | 367.2 | 2.11× faster |
| integer operator.subtract | 1,024 elements, int64 | 497.3 | 235.3 | 2.11× faster |
| operator.right shift | 3 elements | 262.3 | 124.1 | 2.11× faster |
| greater | 1,024 elements | 597.1 | 282.5 | 2.11× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,500.0 | 2,600.0 | 2.12× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,500.0 | 2,600.0 | 2.12× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,750.0 | 1,300.0 | 2.12× faster |
| Output reuse: power | 8 × 3, float64 | 550.0 | 260.0 | 2.12× faster |
| Output reuse: multiply | 512 × 3, float64 | 635.0 | 300.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| less | 1,024 elements | 595.4 | 281.1 | 2.12× faster |
| ones like | 1,024 elements | 945.0 | 446.0 | 2.12× faster |
| greater equal | 1,024 elements | 597.2 | 281.3 | 2.12× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 800.0 | 2.12× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 850.0 | 400.0 | 2.12× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,400.0 | 1,600.0 | 2.12× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 850.0 | 400.0 | 2.12× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 850.0 | 400.0 | 2.12× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 850.0 | 400.0 | 2.12× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 799.9 | 2.13× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,550.0 | 2.13× faster |
| integer operator.not equal | 3 elements, int64 | 268.3 | 126.0 | 2.13× faster |
| where(condition): 1d | 512 elements | 1,140.0 | 535.0 | 2.13× faster |
| tan | 3 elements | 234.7 | 110.1 | 2.13× faster |
| split | 1,024 elements | 4,292.5 | 2,013.0 | 2.13× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 1,500.0 | 2.13× faster |
| shape | 3 elements | 167.5 | 78.5 | 2.13× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,550.0 | 2,600.0 | 2.13× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,350.0 | 1,100.0 | 2.14× faster |
| integer operator.less equal | 3 elements, int64 | 265.9 | 124.4 | 2.14× faster |
| sin | 3 elements | 235.9 | 110.3 | 2.14× faster |
| arccos | 3 elements | 240.0 | 112.1 | 2.14× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,500.0 | 700.0 | 2.14× faster |
| integer operator.equal | 3 elements, int64 | 266.7 | 124.3 | 2.15× faster |
| Output reuse: exp | 512 × 3, float64 | 3,240.0 | 1,510.0 | 2.15× faster |
| array split | 3 elements | 3,266.0 | 1,520.0 | 2.15× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,150.0 | 1,000.0 | 2.15× faster |
| Array method: max | 1,024 elements | 511.4 | 237.6 | 2.15× faster |
| integer operator.power | 3 elements, int64 | 262.4 | 121.9 | 2.15× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,600.0 | 2,600.0 | 2.15× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 8,400.0 | 3,900.0 | 2.15× faster |
| Output reuse: fabs | 8 × 3, float64 | 280.0 | 130.0 | 2.15× faster |
| shape | 1,024 elements | 168.0 | 78.0 | 2.15× faster |
| expm1 | 1,024 elements | 2,957.0 | 1,371.5 | 2.16× faster |
| maximum | 3 elements | 254.1 | 117.8 | 2.16× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 8,200.0 | 3,800.0 | 2.16× faster |
| integer operator.greater equal | 3 elements, int64 | 270.4 | 125.3 | 2.16× faster |
| minimum | 3 elements | 255.0 | 117.9 | 2.16× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,920.0 | 1,350.0 | 2.16× faster |
| tan | 1,024 elements | 3,716.2 | 1,717.5 | 2.16× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 650.0 | 300.0 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 650.0 | 300.0 | 2.17× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 650.0 | 300.0 | 2.17× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 6,500.0 | 3,000.0 | 2.17× faster |
| integer operator.less | 3 elements, int64 | 269.6 | 124.4 | 2.17× faster |
| cos | 3 elements | 231.3 | 106.6 | 2.17× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,150.0 | 1,450.0 | 2.17× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,150.0 | 2.17× faster |
| integer operator.greater | 3 elements, int64 | 272.4 | 125.3 | 2.17× faster |
| linalg.norm | 1,024 elements | 1,213.8 | 558.1 | 2.17× faster |
| integer operator.remainder | 3 elements, int64 | 263.4 | 121.1 | 2.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,600.0 | 1,650.0 | 2.18× faster |
| exp | 1,024 elements | 2,300.0 | 1,054.0 | 2.18× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,750.0 | 800.0 | 2.19× faster |
| Output reuse: floor divide | 512 × 3, float64 | 12,520.0 | 5,720.0 | 2.19× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,850.0 | 1,300.0 | 2.19× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,000.0 | 2.20× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 990.0 | 450.0 | 2.20× faster |
| positive | 3 elements | 230.4 | 104.7 | 2.20× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,400.0 | 2.21× faster |
| bitwise not | 3 elements | 230.6 | 104.0 | 2.22× faster |
| integer negative | 3 elements, int64 | 231.9 | 104.5 | 2.22× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 1,350.0 | 2.22× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,350.0 | 2.22× faster |
| Output reuse: subtract | 8 × 3, float64 | 400.0 | 180.0 | 2.22× faster |
| Output reuse: multiply | 8 × 3, float64 | 400.0 | 180.0 | 2.22× faster |
| bitwise invert | 3 elements | 230.8 | 103.8 | 2.22× faster |
| integer positive | 3 elements, int64 | 231.4 | 104.0 | 2.23× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| invert | 3 elements | 231.7 | 103.8 | 2.23× faster |
| logical not | 3 elements | 231.5 | 103.7 | 2.23× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 1,700.0 | 2.24× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 289.5 | 129.5 | 2.24× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,250.0 | 2.24× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,250.0 | 2.24× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 560.0 | 250.0 | 2.24× faster |
| variable-count repeat | 8 elements, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| variable-count repeat | 8 elements, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 900.0 | 400.0 | 2.25× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,200.0 | 2.25× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,190.0 | 2,305.0 | 2.25× faster |
| arctan | 1,024 elements | 3,588.0 | 1,587.0 | 2.26× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,300.0 | 1,900.0 | 2.26× faster |
| integer operator.multiply | 1,024 elements, int64 | 796.7 | 351.7 | 2.27× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,020.0 | 450.0 | 2.27× faster |
| integer operator.subtract | 3 elements, int64 | 261.7 | 115.4 | 2.27× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,200.0 | 1,850.0 | 2.27× faster |
| Output reuse: cos | 512 × 3, float64 | 4,180.0 | 1,840.0 | 2.27× faster |
| integer minimum | 3 elements, int64 | 247.6 | 108.8 | 2.28× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,500.0 | 6,800.0 | 2.28× faster |
| integer maximum | 3 elements, int64 | 246.4 | 107.9 | 2.28× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,400.0 | 2,800.0 | 2.29× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 350.0 | 2.29× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 350.0 | 2.29× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 350.0 | 2.29× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 350.0 | 2.29× faster |
| Output reuse: fmax | 8 × 3, float64 | 400.0 | 175.0 | 2.29× faster |
| integer positive | 1,024 elements, int64 | 425.4 | 186.1 | 2.29× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 699.9 | 2.29× faster |
| integer operator.multiply | 3 elements, int64 | 262.7 | 114.8 | 2.29× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,030.0 | 450.0 | 2.29× faster |
| sign | 3 elements | 235.9 | 103.0 | 2.29× faster |
| integer operator.add | 3 elements, int64 | 264.1 | 115.3 | 2.29× faster |
| integer abs | 3 elements, int64 | 232.7 | 101.5 | 2.29× faster |
| integer absolute | 3 elements, int64 | 232.5 | 101.4 | 2.29× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,900.0 | 1,700.0 | 2.29× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,600.0 | 6,800.0 | 2.29× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,600.0 | 6,800.0 | 2.29× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,600.0 | 6,800.0 | 2.29× faster |
| Output reuse: divide | 8 × 3, float64 | 390.0 | 170.0 | 2.29× faster |
| transpose | 1 × 3 | 276.5 | 120.5 | 2.29× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,350.0 | 2.30× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 620.0 | 270.0 | 2.30× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| Arguments: interp period | 512 elements | 10,865.0 | 4,720.0 | 2.30× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,200.0 | 6,600.1 | 2.30× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| unravel index | 3 elements | 500.0 | 216.5 | 2.31× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,250.0 | 6,600.0 | 2.31× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 4,800.0 | 2.31× faster |
| transpose | 16 × 64 | 279.0 | 120.5 | 2.32× faster |
| cos | 1,024 elements | 2,844.5 | 1,228.3 | 2.32× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,300.0 | 6,600.0 | 2.32× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,020.0 | 440.0 | 2.32× faster |
| linspace: retstep=True | 512 samples | 3,060.0 | 1,320.0 | 2.32× faster |
| split | 3 elements | 3,735.5 | 1,605.5 | 2.33× faster |
| indices | 32 × 32 | 2,330.5 | 1,001.5 | 2.33× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 699.9 | 300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 700.0 | 300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 700.0 | 300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 700.0 | 300.0 | 2.33× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,900.0 | 2,100.0 | 2.33× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 700.0 | 300.0 | 2.33× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,900.0 | 2,100.0 | 2.33× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,300.0 | 6,550.0 | 2.34× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,200.0 | 5,200.0 | 2.35× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,350.0 | 1,000.0 | 2.35× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,000.0 | 5,100.0 | 2.35× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 400.0 | 170.0 | 2.35× faster |
| Output reuse: maximum | 8 × 3, float64 | 400.0 | 170.0 | 2.35× faster |
| bool | scalar 3 | 180.0 | 76.5 | 2.35× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,650.0 | 700.0 | 2.36× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,480.0 | 5,280.0 | 2.36× faster |
| Array method: all | 1,024 elements | 1,136.2 | 480.4 | 2.37× faster |
| count nonzero | 3 elements | 219.0 | 92.5 | 2.37× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 11,400.0 | 4,800.0 | 2.38× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| Output reuse: remainder | 8 × 3, float64 | 610.0 | 255.0 | 2.39× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,350.0 | 1,400.0 | 2.39× faster |
| bool | scalar 1,024 | 182.0 | 76.0 | 2.39× faster |
| sqrt | 3 elements | 224.8 | 93.7 | 2.40× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,250.0 | 2.40× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,000.0 | 2.40× faster |
| Arguments: tobytes order | 8 × 3, float64 | 265.0 | 110.0 | 2.41× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 410.0 | 170.0 | 2.41× faster |
| Output reuse: fmin | 8 × 3, float64 | 410.0 | 170.0 | 2.41× faster |
| arccos | 1,024 elements | 4,263.4 | 1,767.0 | 2.41× faster |
| linspace: dtype=bool | 512 samples | 3,720.0 | 1,540.0 | 2.42× faster |
| Output reuse: round | 8 × 3, float64 | 630.0 | 260.0 | 2.42× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,700.0 | 700.0 | 2.43× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 850.0 | 350.0 | 2.43× faster |
| Output reuse: sum | 512 × 3, float64 | 4,070.0 | 1,670.0 | 2.44× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,950.0 | 800.0 | 2.44× faster |
| column stack | 1,024 elements | 2,231.0 | 913.5 | 2.44× faster |
| arcsin | 1,024 elements | 4,224.5 | 1,728.0 | 2.44× faster |
| where | 1,024 elements | 1,092.2 | 446.5 | 2.45× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,370.0 | 560.0 | 2.45× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,170.0 | 2,520.0 | 2.45× faster |
| Arguments: index range | 512 × 3, float64 | 17,140.0 | 7,000.0 | 2.45× faster |
| 3D vector absolute value | pre-existing rows | 237.8 | 97.1 | 2.45× faster |
| nonzero | 3 elements | 398.0 | 162.5 | 2.45× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,100.0 | 2.45× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,400.0 | 2,600.0 | 2.46× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,450.0 | 1,400.0 | 2.46× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,280.0 | 925.0 | 2.46× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 1,500.0 | 2.47× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 1,500.0 | 2.47× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 370.0 | 150.0 | 2.47× faster |
| negative | 3 elements | 232.4 | 94.2 | 2.47× faster |
| Array method: max | 3 elements | 371.7 | 150.6 | 2.47× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,800.0 | 6,400.0 | 2.47× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,800.0 | 6,400.0 | 2.47× faster |
| absolute | 3 elements | 238.5 | 96.6 | 2.47× faster |
| abs | 3 elements | 238.8 | 96.7 | 2.47× faster |
| isclose | 1,024 elements | 10,644.0 | 4,303.0 | 2.47× faster |
| 2D vector absolute value | pre-existing rows | 237.1 | 95.7 | 2.48× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,500.0 | 6,250.0 | 2.48× faster |
| integer operator.positive | 1,024 elements, int64 | 445.0 | 178.5 | 2.49× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 999.9 | 400.0 | 2.50× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,500.0 | 6,200.0 | 2.50× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,500.0 | 6,200.0 | 2.50× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 16,000.0 | 6,400.0 | 2.50× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 16,000.0 | 6,400.0 | 2.50× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 750.0 | 300.0 | 2.50× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 500.0 | 200.0 | 2.50× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| in-place bitwise and | 3 elements | 500.0 | 200.0 | 2.50× faster |
| in-place bitwise or | 3 elements | 500.0 | 200.0 | 2.50× faster |
| in-place bitwise xor | 3 elements | 500.0 | 200.0 | 2.50× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,550.0 | 6,200.0 | 2.51× faster |
| take | 1,024 elements | 2,434.5 | 969.0 | 2.51× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 9,300.0 | 3,700.0 | 2.51× faster |
| remainder | 1,024 elements | 7,538.7 | 2,995.2 | 2.52× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,340.0 | 2,915.0 | 2.52× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,840.0 | 730.0 | 2.52× faster |
| linspace: dtype=int64 | 512 samples | 4,090.0 | 1,620.0 | 2.52× faster |
| frombuffer.offset | 3 elements | 333.5 | 131.5 | 2.54× faster |
| Array method: min | 3 elements | 381.0 | 150.1 | 2.54× faster |
| mod | 1,024 elements | 7,529.5 | 2,964.1 | 2.54× faster |
| fliplr | 1,024 elements | 263.0 | 103.5 | 2.54× faster |
| integer operator.invert | 3 elements, int64 | 243.5 | 95.7 | 2.54× faster |
| 2D vector unary plus | pre-existing rows | 240.7 | 94.2 | 2.56× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,400.0 | 2,500.0 | 2.56× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,100.0 | 3,550.0 | 2.56× faster |
| frombuffer.offset | 1,024 elements | 338.5 | 132.0 | 2.56× faster |
| sum method: out | 8 × 4 × 3, float64 | 950.0 | 370.0 | 2.57× faster |
| logical or | 1,024 elements | 1,010.1 | 393.2 | 2.57× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 700.0 | 2.57× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 900.0 | 350.0 | 2.57× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 900.0 | 350.0 | 2.57× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 350.0 | 2.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 350.0 | 2.57× faster |
| 3D vector unary plus | pre-existing rows | 242.5 | 94.2 | 2.57× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,550.0 | 990.0 | 2.58× faster |
| Output reuse: minimum | 8 × 3, float64 | 400.0 | 155.0 | 2.58× faster |
| fliplr | 3 elements | 270.0 | 104.0 | 2.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 650.0 | 250.0 | 2.60× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,500.0 | 2,500.0 | 2.60× faster |
| array equiv | 3 elements | 1,049.0 | 403.0 | 2.60× faster |
| logical xor | 1,024 elements | 920.3 | 353.5 | 2.60× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,000.0 | 2,300.0 | 2.61× faster |
| integer operator.negative | 3 elements, int64 | 250.8 | 96.0 | 2.61× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 14,900.0 | 5,700.0 | 2.61× faster |
| Output reuse: expm1 | 512 × 3, float64 | 5,205.0 | 1,990.0 | 2.62× faster |
| Output reuse: sin | 512 × 3, float64 | 4,540.0 | 1,735.0 | 2.62× faster |
| Array protocol: iter | 1,024 int64 elements | 19,243.0 | 7,349.3 | 2.62× faster |
| integer operator.positive | 3 elements, int64 | 246.7 | 94.1 | 2.62× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| linspace: array endpoints, axis=1 | 512 samples | 11,870.0 | 4,520.0 | 2.63× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,850.0 | 700.0 | 2.64× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,623.5 | 7,422.6 | 2.64× faster |
| allclose | 1,024 elements | 11,970.5 | 4,517.0 | 2.65× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,100.0 | 2,300.0 | 2.65× faster |
| intp | scalar 1,024 | 199.5 | 75.0 | 2.66× faster |
| intp | scalar 3 | 198.5 | 74.5 | 2.66× faster |
| variable-count repeat | 8 elements, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| variable-count repeat | 8 elements, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 800.0 | 300.0 | 2.67× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 600.0 | 2.67× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,400.0 | 2,400.0 | 2.67× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,400.0 | 2,400.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 900.0 | 2.67× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 800.0 | 300.0 | 2.67× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 800.0 | 300.0 | 2.67× faster |
| in-place power | 1,024 elements | 800.0 | 300.0 | 2.67× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 560.0 | 210.0 | 2.67× faster |
| Output reuse: copysign | 8 × 3, float64 | 400.0 | 150.0 | 2.67× faster |
| Output reuse: less | 8 × 3, float64 | 400.0 | 150.0 | 2.67× faster |
| Output reuse: less equal | 8 × 3, float64 | 400.0 | 150.0 | 2.67× faster |
| Output reuse: greater | 8 × 3, float64 | 400.0 | 150.0 | 2.67× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 14,700.0 | 5,500.0 | 2.67× faster |
| Array method: prod | 3 elements | 432.5 | 161.5 | 2.68× faster |
| integer operator.absolute | 3 elements, int64 | 247.3 | 92.3 | 2.68× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,900.0 | 2,200.0 | 2.68× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,000.0 | 4,100.0 | 2.68× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,340.0 | 870.0 | 2.69× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,650.0 | 2,100.0 | 2.69× faster |
| Output reuse: sinh | 512 × 3, float64 | 7,160.0 | 2,660.0 | 2.69× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,500.0 | 1,300.0 | 2.69× faster |
| sinh | 1,024 elements | 4,926.5 | 1,828.0 | 2.70× faster |
| diag | 32 elements | 960.0 | 355.5 | 2.70× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,950.0 | 2,200.0 | 2.70× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,950.0 | 2,200.0 | 2.70× faster |
| array equal | 3 elements | 914.5 | 338.0 | 2.71× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| Arguments: reshape copy | 512 × 3, float64 | 980.0 | 360.0 | 2.72× faster |
| Arguments: tobytes order | 512 × 3, float64 | 980.0 | 360.0 | 2.72× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 503.6 | 184.6 | 2.73× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,200.0 | 4,100.0 | 2.73× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,100.0 | 1,500.0 | 2.73× faster |
| Output reuse: equal | 8 × 3, float64 | 410.0 | 150.0 | 2.73× faster |
| Output reuse: not equal | 8 × 3, float64 | 410.0 | 150.0 | 2.73× faster |
| reshape | 1,024 elements | 455.5 | 166.5 | 2.74× faster |
| divmod | 3 elements | 587.0 | 214.4 | 2.74× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 740.0 | 270.0 | 2.74× faster |
| array equal | 1,024 elements | 1,326.5 | 483.5 | 2.74× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,700.0 | 3,900.0 | 2.74× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 501.7 | 182.5 | 2.75× faster |
| array equiv | 1,024 elements | 1,509.5 | 549.0 | 2.75× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,100.0 | 400.0 | 2.75× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| int64 | scalar 1,024 | 206.5 | 75.0 | 2.75× faster |
| matmul | 1,024 elements | 908.0 | 329.4 | 2.76× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,100.0 | 3,300.0 | 2.76× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,900.0 | 2,500.0 | 2.76× faster |
| int64 | scalar 3 | 207.0 | 75.0 | 2.76× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,100.0 | 5,100.0 | 2.76× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,340.0 | 4,090.0 | 2.77× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,100.0 | 2,200.0 | 2.77× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,150.0 | 3,300.0 | 2.77× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,550.0 | 2,000.0 | 2.77× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,950.0 | 2,500.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| integer divide | 1,024 elements, int64 | 1,752.8 | 629.1 | 2.79× faster |
| integer true divide | 1,024 elements, int64 | 1,757.0 | 628.9 | 2.79× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,150.0 | 2,200.0 | 2.80× faster |
| unravel index | 1,024 elements | 1,943.5 | 695.0 | 2.80× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,711.9 | 609.8 | 2.81× faster |
| linspace: endpoint=False | 512 samples | 2,870.0 | 1,020.0 | 2.81× faster |
| where(condition): 2d | 512 × 2 | 4,250.0 | 1,510.0 | 2.81× faster |
| empty like | 1,024 elements | 343.5 | 122.0 | 2.82× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,700.0 | 3,800.0 | 2.82× faster |
| 2D vector addition | indexed row, tuple as right operand | 515.2 | 182.9 | 2.82× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 930.0 | 330.0 | 2.82× faster |
| Output reuse: clip | 8 × 3, float64 | 1,240.0 | 440.0 | 2.82× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 522.9 | 185.4 | 2.82× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,800.0 | 1,700.0 | 2.82× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,800.0 | 1,700.0 | 2.82× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,260.0 | 800.0 | 2.83× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 518.9 | 183.4 | 2.83× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 531.8 | 187.7 | 2.83× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,250.0 | 1,500.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 850.0 | 300.0 | 2.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 850.0 | 300.0 | 2.83× faster |
| Array method: sum | 1,024 elements | 589.1 | 207.9 | 2.83× faster |
| Output reuse: var | 512 × 3, float64 | 13,150.0 | 4,640.0 | 2.83× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 14,200.0 | 5,000.0 | 2.84× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,350.0 | 4,700.0 | 2.84× faster |
| Arguments: index range | 8 × 3, float64 | 1,250.0 | 440.0 | 2.84× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,700.0 | 2,000.0 | 2.85× faster |
| 2D vector addition | indexed row, tuple as left operand | 516.8 | 181.0 | 2.86× faster |
| squared distance | 1,024 elements | 1,362.5 | 477.0 | 2.86× faster |
| 3D vector negation | pre-existing rows | 249.4 | 87.3 | 2.86× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,300.0 | 2,200.0 | 2.86× faster |
| diag | 3 elements | 739.0 | 258.0 | 2.86× faster |
| Array method: any | 3 elements | 729.5 | 254.5 | 2.87× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,600.0 | 2,300.0 | 2.87× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 8,900.0 | 3,100.0 | 2.87× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 8,900.0 | 3,100.0 | 2.87× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 535.9 | 186.5 | 2.87× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 505.3 | 175.8 | 2.87× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,900.0 | 2,400.0 | 2.88× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 512.3 | 177.8 | 2.88× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 534.7 | 184.9 | 2.89× faster |
| log2 | 1,024 elements | 3,123.5 | 1,079.5 | 2.89× faster |
| eye | 32 × 32 | 1,013.5 | 350.0 | 2.90× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,950.0 | 2,400.0 | 2.90× faster |
| eye | 2 × 2 | 707.5 | 244.0 | 2.90× faster |
| 2D vector negation | pre-existing rows | 253.5 | 87.4 | 2.90× faster |
| sort | 3 elements, non-monotonic | 584.5 | 201.5 | 2.90× faster |
| vstack | 1,024 elements | 1,874.0 | 646.0 | 2.90× faster |
| log | 1,024 elements | 3,147.0 | 1,081.5 | 2.91× faster |
| 3D vector addition | indexed row, tuple as right operand | 538.4 | 184.9 | 2.91× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,700.0 | 2,300.0 | 2.91× faster |
| outer | 1,024 elements | 7,219.0 | 2,476.5 | 2.92× faster |
| Output reuse: log | 512 × 3, float64 | 4,520.0 | 1,550.0 | 2.92× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,500.0 | 1,200.0 | 2.92× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 540.8 | 185.4 | 2.92× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,500.0 | 1,540.0 | 2.92× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 264.5 | 90.5 | 2.92× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,050.0 | 700.0 | 2.93× faster |
| Output reuse: greater equal | 8 × 3, float64 | 410.0 | 140.0 | 2.93× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,085.0 | 370.0 | 2.93× faster |
| reshape | 3 elements | 451.0 | 153.5 | 2.94× faster |
| sort | 1,024 elements, non-monotonic, repeated | 11,328.0 | 3,855.5 | 2.94× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,900.0 | 2,000.0 | 2.95× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 11,800.0 | 4,000.0 | 2.95× faster |
| 3D vector addition | indexed row, tuple as left operand | 543.2 | 183.8 | 2.96× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,065.0 | 2,390.0 | 2.96× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,340.0 | 790.0 | 2.96× faster |
| log1p | 1,024 elements | 4,861.0 | 1,640.5 | 2.96× faster |
| Arguments: var correction | 512 × 3, float64 | 13,305.0 | 4,490.0 | 2.96× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 533.8 | 179.9 | 2.97× faster |
| column stack | 3 elements | 1,273.0 | 428.0 | 2.97× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,305.0 | 4,470.0 | 2.98× faster |
| Array method: astype | 1,024 elements | 631.7 | 212.1 | 2.98× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,385.0 | 4,490.0 | 2.98× faster |
| Output reuse: positive | 512 × 3, float64 | 805.0 | 270.0 | 2.98× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,670.0 | 560.0 | 2.98× faster |
| matmul | 3 elements | 471.8 | 158.1 | 2.98× faster |
| clip | 1,024 elements | 1,934.5 | 647.9 | 2.99× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,270.0 | 760.0 | 2.99× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 500.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 500.0 | 3.00× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,600.0 | 2,200.0 | 3.00× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 800.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 600.0 | 200.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 499.9 | 3.00× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 536.6 | 177.9 | 3.02× faster |
| arctan2 | 1,024 elements | 8,660.8 | 2,867.0 | 3.02× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,650.0 | 2,200.0 | 3.02× faster |
| trace | 32 × 32 | 713.0 | 235.0 | 3.03× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 440.0 | 145.0 | 3.03× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,110.0 | 1,350.0 | 3.04× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,860.0 | 610.0 | 3.05× faster |
| Output reuse: std | 512 × 3, float64 | 13,705.0 | 4,490.0 | 3.05× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,800.0 | 1,900.0 | 3.05× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,710.0 | 560.0 | 3.05× faster |
| random.rand | 3 elements | 397.5 | 130.0 | 3.06× faster |
| 2D vector subtraction | existing row, tuple as right operand | 417.4 | 136.4 | 3.06× faster |
| Arguments: reshape copy | 8 × 3, float64 | 705.0 | 230.0 | 3.07× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,600.0 | 1,500.0 | 3.07× faster |
| Arguments: index tuple | 8 × 3, float64 | 920.0 | 300.0 | 3.07× faster |
| Arguments: index tuple | 512 × 3, float64 | 920.0 | 300.0 | 3.07× faster |
| random.rand | 1,024 elements | 3,786.5 | 1,232.0 | 3.07× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,875.0 | 610.0 | 3.07× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 3,400.0 | 1,100.0 | 3.09× faster |
| isneginf | 1,024 elements | 1,286.0 | 415.5 | 3.10× faster |
| Arguments: searchsorted right | 8 elements | 650.0 | 210.0 | 3.10× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,650.0 | 1,500.0 | 3.10× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,550.0 | 500.0 | 3.10× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,100.0 | 1,000.0 | 3.10× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,550.0 | 500.0 | 3.10× faster |
| operator.matmul | 1,024 elements | 900.5 | 290.0 | 3.11× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,690.0 | 1,510.0 | 3.11× faster |
| 2D vector subtraction | existing row, tuple as left operand | 420.9 | 135.0 | 3.12× faster |
| vstack | 3 elements | 1,366.0 | 433.5 | 3.15× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 424.5 | 134.5 | 3.16× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,000.0 | 1,900.0 | 3.16× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 423.5 | 134.1 | 3.16× faster |
| Arguments: take clip | 512 × 3, float64 | 3,700.0 | 1,170.0 | 3.16× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,550.0 | 490.0 | 3.16× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 414.2 | 130.8 | 3.17× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| diff | 1,024 elements | 1,560.0 | 492.5 | 3.17× faster |
| trace | 1 × 3 | 694.0 | 219.0 | 3.17× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 500.0 | 3.20× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 800.0 | 250.0 | 3.20× faster |
| 2D vector addition | existing row, tuple as right operand | 428.8 | 133.6 | 3.21× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,870.0 | 4,320.0 | 3.21× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 900.0 | 3.22× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 900.0 | 3.22× faster |
| 3D vector subtraction | existing row, tuple as left operand | 442.1 | 136.9 | 3.23× faster |
| Arguments: std correction | 512 × 3, float64 | 13,925.0 | 4,310.0 | 3.23× faster |
| 3D vector subtraction | existing row, tuple as right operand | 445.9 | 137.7 | 3.24× faster |
| Arguments: std ddof | 512 × 3, float64 | 14,030.0 | 4,330.0 | 3.24× faster |
| linalg.det | 32 × 32 | 6,333.4 | 1,949.8 | 3.25× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,300.0 | 400.0 | 3.25× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,600.0 | 800.0 | 3.25× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 448.0 | 137.2 | 3.27× faster |
| broadcast arrays | 1,024 elements | 820.0 | 251.0 | 3.27× faster |
| 2D vector addition | existing row, tuple as left operand | 437.4 | 133.7 | 3.27× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,450.0 | 1,360.0 | 3.27× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 446.3 | 136.3 | 3.27× faster |
| determinant | 32 × 32 | 6,398.7 | 1,948.1 | 3.28× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 422.5 | 128.3 | 3.29× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,600.0 | 1,700.0 | 3.29× faster |
| 3D vector addition | existing row, tuple as right operand | 447.8 | 135.4 | 3.31× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 20,200.0 | 6,100.0 | 3.31× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 438.6 | 132.4 | 3.31× faster |
| random.uniform | 1,024 elements | 4,568.0 | 1,378.5 | 3.31× faster |
| broadcast arrays | 3 elements | 833.5 | 251.0 | 3.32× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,650.0 | 1,700.0 | 3.32× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,265.0 | 380.0 | 3.33× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,000.0 | 300.0 | 3.33× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,000.0 | 300.0 | 3.33× faster |
| ravel multi index | 3 elements | 607.0 | 182.0 | 3.34× faster |
| diff | 3 elements | 1,281.5 | 384.0 | 3.34× faster |
| Array protocol: iter | 3 int64 elements | 395.9 | 118.5 | 3.34× faster |
| count nonzero | 1,024 elements | 575.0 | 172.0 | 3.34× faster |
| 3D vector addition | existing row, tuple as left operand | 452.2 | 135.1 | 3.35× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,895.0 | 565.0 | 3.35× faster |
| cumprod | 1,024 elements | 4,276.6 | 1,272.3 | 3.36× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 423.0 | 125.8 | 3.36× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| integer operator.matmul | 3 elements, int64 | 468.2 | 138.4 | 3.38× faster |
| Output reuse: stack | 8 × 3, float64 | 1,590.0 | 470.0 | 3.38× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,300.0 | 6,000.0 | 3.38× faster |
| in-place mod | 1,024 elements | 1,700.0 | 500.0 | 3.40× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,200.0 | 2,700.0 | 3.41× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,200.0 | 2,700.0 | 3.41× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 850.0 | 3.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,100.0 | 1,200.0 | 3.42× faster |
| Arguments: unique equal nan | 512 elements | 7,765.0 | 2,270.0 | 3.42× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 441.6 | 128.6 | 3.43× faster |
| integer divide | 3 elements, int64 | 547.8 | 159.5 | 3.43× faster |
| rollaxis | 1 × 3 | 508.5 | 148.0 | 3.44× faster |
| dot | 1,024 elements | 829.7 | 241.2 | 3.44× faster |
| positive | 1,024 elements | 641.7 | 186.5 | 3.44× faster |
| integer true divide | 3 elements, int64 | 550.2 | 159.8 | 3.44× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,690.0 | 490.0 | 3.45× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,760.0 | 510.0 | 3.45× faster |
| inner | 1,024 elements | 956.5 | 277.0 | 3.45× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,765.0 | 510.0 | 3.46× faster |
| Output reuse: mean | 512 × 3, float64 | 5,280.0 | 1,520.0 | 3.47× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,655.0 | 1,340.0 | 3.47× faster |
| rollaxis | 16 × 64 | 513.5 | 147.5 | 3.48× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,970.0 | 1,140.0 | 3.48× faster |
| flatnonzero | 3 elements | 757.0 | 216.5 | 3.50× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 800.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 700.0 | 200.0 | 3.50× faster |
| in-place bitwise and | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| in-place bitwise or | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 399.9 | 3.50× faster |
| distance | 1,024 elements | 1,804.3 | 514.9 | 3.50× faster |
| identity | 32 × 32 | 1,334.0 | 380.5 | 3.51× faster |
| stack | 1,024 elements | 1,867.2 | 531.7 | 3.51× faster |
| moveaxis | 1 × 3 | 1,668.5 | 475.0 | 3.51× faster |
| moveaxis | 16 × 64 | 1,677.0 | 477.0 | 3.52× faster |
| meshgrid | two 32-element vectors | 7,032.5 | 1,998.0 | 3.52× faster |
| take | 3 elements | 626.5 | 177.5 | 3.53× faster |
| vecdot | 3 elements | 448.5 | 127.0 | 3.53× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,100.0 | 2,010.0 | 3.53× faster |
| sin | 1,024 elements | 4,107.1 | 1,161.9 | 3.53× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,150.0 | 600.0 | 3.58× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,230.0 | 1,180.0 | 3.58× faster |
| Output reuse: prod | 512 × 3, float64 | 3,840.0 | 1,070.0 | 3.59× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 2,700.0 | 3.59× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,850.0 | 3,000.0 | 3.62× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,450.0 | 400.0 | 3.62× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,450.0 | 400.0 | 3.62× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 800.0 | 3.62× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,900.0 | 800.0 | 3.62× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,900.0 | 800.0 | 3.62× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,900.0 | 800.0 | 3.62× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,900.0 | 800.0 | 3.62× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,450.0 | 400.0 | 3.62× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,450.0 | 400.0 | 3.62× faster |
| Arguments: astype dtype | 512 × 3, float64 | 910.0 | 250.0 | 3.64× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 850.0 | 3.65× faster |
| all | 1,024 elements | 1,596.4 | 435.9 | 3.66× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 9,900.0 | 2,700.0 | 3.67× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 599.9 | 3.67× faster |
| Output reuse: take | 512 × 3, float64 | 3,450.0 | 940.0 | 3.67× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 9,810.0 | 2,670.0 | 3.67× faster |
| arcsinh | 1,024 elements | 6,717.0 | 1,827.5 | 3.68× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 810.0 | 220.0 | 3.68× faster |
| where | 3 elements | 487.9 | 131.4 | 3.71× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,600.0 | 700.0 | 3.71× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,560.0 | 420.0 | 3.71× faster |
| Output reuse: argmax | 8 × 3, float64 | 670.0 | 180.0 | 3.72× faster |
| full like | 3 elements | 622.0 | 167.0 | 3.72× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,120.0 | 300.0 | 3.73× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 750.0 | 200.0 | 3.75× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 750.0 | 200.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 399.9 | 3.75× faster |
| squared length | 1,024 elements | 865.4 | 230.2 | 3.76× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,200.0 | 850.0 | 3.76× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,130.0 | 300.0 | 3.77× faster |
| operator.matmul | 3 elements | 458.0 | 121.5 | 3.77× faster |
| full | 3 elements | 477.0 | 126.5 | 3.77× faster |
| Arguments: ones like shape | 8 × 3, float64 | 830.0 | 220.0 | 3.77× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,660.0 | 440.0 | 3.77× faster |
| argmax | 1,024 elements | 1,205.5 | 319.5 | 3.77× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,000.0 | 2,900.0 | 3.79× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 570.0 | 150.0 | 3.80× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,535.0 | 1,455.0 | 3.80× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,640.0 | 430.0 | 3.81× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,900.0 | 760.0 | 3.82× faster |
| cross | 1,024 × 3 | 16,839.0 | 4,406.4 | 3.82× faster |
| interp.unordered | 1,024 elements | 40,755.0 | 10,657.0 | 3.82× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,390.0 | 1,670.0 | 3.83× faster |
| identity | 2 × 2 | 1,031.0 | 269.0 | 3.83× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,680.0 | 1,220.0 | 3.84× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,310.0 | 340.0 | 3.85× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,700.0 | 699.9 | 3.86× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,550.0 | 400.0 | 3.88× faster |
| Arguments: full like shape | 8 × 3, float64 | 815.0 | 210.0 | 3.88× faster |
| integer operator.true divide | 3 elements, int64 | 545.4 | 140.5 | 3.88× faster |
| Output reuse: argmin | 8 × 3, float64 | 660.0 | 170.0 | 3.88× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,865.0 | 480.0 | 3.89× faster |
| interp.unordered | 3 elements | 641.0 | 164.0 | 3.91× faster |
| degrees | 1,024 elements | 1,208.7 | 308.9 | 3.91× faster |
| broadcast shapes | 3 elements | 799.0 | 204.0 | 3.92× faster |
| rad2deg | 1,024 elements | 1,211.4 | 309.0 | 3.92× faster |
| isposinf | 1,024 elements | 1,626.0 | 414.5 | 3.92× faster |
| broadcast shapes | 1,024 elements | 804.5 | 204.0 | 3.94× faster |
| Array protocol: repr | 1,024 int64 elements | 15,800.0 | 3,997.6 | 3.95× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,820.0 | 460.0 | 3.96× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,110.0 | 530.0 | 3.98× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 799.9 | 200.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 350.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,600.0 | 400.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 800.0 | 200.0 | 4.00× faster |
| in-place bitwise xor | 1,024 elements | 800.0 | 200.0 | 4.00× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,120.0 | 280.0 | 4.00× faster |
| around | 1,024 elements | 858.5 | 214.0 | 4.01× faster |
| stack | 3 elements | 1,361.0 | 339.1 | 4.01× faster |
| searchsorted | 3 elements | 602.5 | 149.5 | 4.03× faster |
| unique: return index | 512 elements | 13,260.0 | 3,285.0 | 4.04× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,380.0 | 1,330.0 | 4.05× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,620.0 | 400.0 | 4.05× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,790.0 | 440.0 | 4.07× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,850.0 | 700.0 | 4.07× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,200.0 | 540.0 | 4.07× faster |
| sin out | 512 elements | 2,730.0 | 670.0 | 4.07× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,650.0 | 650.0 | 4.08× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,470.0 | 1,340.0 | 4.08× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,390.0 | 340.0 | 4.09× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 780.0 | 190.0 | 4.11× faster |
| ptp | 1,024 elements | 1,619.0 | 393.0 | 4.12× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,650.0 | 400.0 | 4.12× faster |
| repeat | 3 elements | 588.0 | 142.0 | 4.14× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,115.0 | 510.0 | 4.15× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 13,700.0 | 3,300.0 | 4.15× faster |
| ix  | 1,024 elements | 1,467.3 | 353.1 | 4.16× faster |
| Arguments: take wrap | 512 × 3, float64 | 4,740.0 | 1,140.0 | 4.16× faster |
| interp | 3 elements | 639.5 | 153.5 | 4.17× faster |
| broadcast to | 3 elements | 1,500.5 | 359.5 | 4.17× faster |
| Array method: sum | 3 elements | 377.7 | 90.2 | 4.19× faster |
| broadcast to | 1,024 elements | 1,520.5 | 362.5 | 4.19× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,100.0 | 500.0 | 4.20× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 500.0 | 4.20× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,765.0 | 420.0 | 4.20× faster |
| cumsum | 1,024 elements | 4,247.5 | 1,010.5 | 4.20× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,700.0 | 400.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 850.0 | 200.0 | 4.25× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 350.0 | 4.29× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 350.0 | 4.29× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 700.0 | 4.29× faster |
| Array method: all | 3 elements | 643.6 | 149.6 | 4.30× faster |
| Array method: mean | 1,024 elements | 1,572.0 | 364.5 | 4.31× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,300.0 | 300.0 | 4.33× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 13,500.0 | 3,100.0 | 4.35× faster |
| log10 | 1,024 elements | 4,709.5 | 1,078.5 | 4.37× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,500.0 | 800.0 | 4.38× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,190.0 | 500.0 | 4.38× faster |
| Output reuse: log10 | 512 × 3, float64 | 6,830.0 | 1,555.0 | 4.39× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,300.0 | 750.0 | 4.40× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,350.0 | 760.0 | 4.41× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,360.0 | 760.0 | 4.42× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| ix  | 3 elements | 1,463.2 | 329.7 | 4.44× faster |
| Array protocol: contains | 1,024 int64 elements | 1,154.6 | 259.7 | 4.45× faster |
| round | 1,024 elements | 820.1 | 184.0 | 4.46× faster |
| 2D vector cross product | pre-existing rows | 314.0 | 70.4 | 4.46× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 31,120.0 | 6,975.0 | 4.46× faster |
| expand dims | 1,024 elements | 1,026.0 | 229.5 | 4.47× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,700.0 | 600.0 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 900.0 | 200.0 | 4.50× faster |
| expand dims | 3 elements | 1,041.0 | 229.5 | 4.54× faster |
| argmax | 3 elements | 666.5 | 146.5 | 4.55× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 31,445.0 | 6,910.0 | 4.55× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 350.0 | 4.57× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 700.0 | 4.57× faster |
| hstack | 1,024 elements | 1,483.6 | 324.5 | 4.57× faster |
| nansum | 1,024 elements, finite/NaN | 4,401.5 | 957.5 | 4.60× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,300.0 | 500.0 | 4.60× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,520.0 | 330.0 | 4.61× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,370.0 | 730.0 | 4.62× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,530.0 | 330.0 | 4.64× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 27,915.0 | 6,000.0 | 4.65× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,560.0 | 550.0 | 4.65× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,200.0 | 470.0 | 4.68× faster |
| ravel multi index | 1,024 elements | 3,658.5 | 778.0 | 4.70× faster |
| argmin | 3 elements | 666.0 | 141.5 | 4.71× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,600.0 | 550.0 | 4.73× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,470.0 | 310.0 | 4.74× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,900.0 | 400.0 | 4.75× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,900.0 | 400.0 | 4.75× faster |
| std | 1,024 elements | 5,900.5 | 1,241.0 | 4.75× faster |
| fabs | 1,024 elements | 1,545.5 | 324.0 | 4.77× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,910.0 | 610.0 | 4.77× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,480.0 | 310.0 | 4.77× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,580.0 | 540.0 | 4.78× faster |
| Array method: any | 1,024 elements | 1,218.0 | 254.0 | 4.80× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,600.0 | 5,950.0 | 4.81× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,930.0 | 2,060.0 | 4.82× faster |
| inner | 3 elements | 517.0 | 107.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,450.0 | 300.0 | 4.83× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,450.0 | 300.0 | 4.83× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,940.0 | 2,040.0 | 4.87× faster |
| zeros like: dtype=bool | 8 elements | 735.0 | 150.0 | 4.90× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,400.0 | 1,100.0 | 4.91× faster |
| meshgrid | two 3-element vectors | 6,374.5 | 1,295.5 | 4.92× faster |
| around | 3 elements | 674.5 | 137.0 | 4.92× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 13,800.0 | 2,800.0 | 4.93× faster |
| amin | 1,024 elements | 978.5 | 197.7 | 4.95× faster |
| Output reuse: amax | 8 × 3, float64 | 1,290.0 | 260.0 | 4.96× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,900.0 | 2,800.0 | 4.96× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,900.0 | 2,800.0 | 4.96× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,640.0 | 330.0 | 4.97× faster |
| argsort | 3 elements, non-monotonic | 776.0 | 155.5 | 4.99× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,500.0 | 700.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,500.0 | 1,100.0 | 5.00× faster |
| in-place mod | 3 elements | 500.0 | 100.0 | 5.00× faster |
| in-place left shift | 3 elements | 500.0 | 100.0 | 5.00× faster |
| in-place right shift | 3 elements | 500.0 | 100.0 | 5.00× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,245.0 | 5,040.0 | 5.01× faster |
| sum | 1,024 elements | 1,102.5 | 219.8 | 5.02× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 13,800.0 | 2,750.0 | 5.02× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,345.0 | 5,020.0 | 5.05× faster |
| zeros like | 1,024 elements | 865.5 | 168.8 | 5.13× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 14,400.0 | 2,800.0 | 5.14× faster |
| zeros like: dtype=float | 512 elements | 900.0 | 175.0 | 5.14× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,900.0 | 2,700.0 | 5.15× faster |
| amax | 1,024 elements | 997.3 | 193.3 | 5.16× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,450.0 | 2,800.0 | 5.16× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,810.0 | 4,990.0 | 5.17× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 25,815.0 | 4,990.0 | 5.17× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,380.0 | 460.0 | 5.17× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 14,500.0 | 2,800.0 | 5.18× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,500.0 | 2,800.0 | 5.18× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,200.0 | 1,000.0 | 5.20× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,600.0 | 500.0 | 5.20× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 14,100.0 | 2,700.0 | 5.22× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,540.0 | 1,060.0 | 5.23× faster |
| zeros like: dtype=int | 512 elements | 890.0 | 170.0 | 5.24× faster |
| Output reuse: amin | 8 × 3, float64 | 1,310.0 | 250.0 | 5.24× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,935.0 | 560.0 | 5.24× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,100.0 | 400.0 | 5.25× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,725.0 | 5,060.0 | 5.28× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 26,730.0 | 5,040.0 | 5.30× faster |
| Array method: mean | 3 elements | 1,311.5 | 247.0 | 5.31× faster |
| array | 1,024 elements | 21,017.5 | 3,949.9 | 5.32× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,600.0 | 300.0 | 5.33× faster |
| Output reuse: logical and | 8 × 3, float64 | 960.0 | 180.0 | 5.33× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,400.1 | 2,700.0 | 5.33× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 599.9 | 5.33× faster |
| nonzero | 1,024 elements | 3,004.5 | 561.5 | 5.35× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,850.0 | 5,010.0 | 5.36× faster |
| 3D vector dot product | pre-existing rows | 395.9 | 73.2 | 5.41× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,060.0 | 5,000.0 | 5.41× faster |
| flatnonzero | 1,024 elements | 3,342.5 | 616.0 | 5.43× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 14,700.0 | 2,700.0 | 5.44× faster |
| dot | 3 elements | 396.6 | 72.7 | 5.46× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,500.0 | 1,000.0 | 5.50× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,200.0 | 400.0 | 5.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,650.0 | 300.0 | 5.50× faster |
| 2D vector dot product | pre-existing rows | 396.3 | 71.6 | 5.53× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,000.0 | 900.0 | 5.56× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,300.0 | 950.0 | 5.58× faster |
| argwhere | 1,024 elements | 3,966.4 | 710.8 | 5.58× faster |
| Output reuse: radians | 512 × 3, float64 | 1,660.0 | 295.0 | 5.63× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 900.0 | 5.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,400.0 | 600.0 | 5.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,400.0 | 600.0 | 5.67× faster |
| zeros like: dtype=float | 8 elements | 740.0 | 130.0 | 5.69× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,280.0 | 400.0 | 5.70× faster |
| round | 3 elements | 605.1 | 105.9 | 5.71× faster |
| zeros like: dtype=int | 8 elements | 745.0 | 130.0 | 5.73× faster |
| radians | 1,024 elements | 1,210.3 | 210.8 | 5.74× faster |
| deg2rad | 1,024 elements | 1,208.9 | 210.5 | 5.74× faster |
| argmin | 1,024 elements | 1,192.0 | 207.0 | 5.76× faster |
| ones like | 3 elements | 752.0 | 130.5 | 5.76× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,595.0 | 450.0 | 5.77× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,250.0 | 390.0 | 5.77× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 450.0 | 5.78× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,200.0 | 900.0 | 5.78× faster |
| zeros like: dtype=bool | 512 elements | 810.0 | 140.0 | 5.79× faster |
| Output reuse: logical xor | 8 × 3, float64 | 930.0 | 160.0 | 5.81× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,250.0 | 900.0 | 5.83× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,500.0 | 600.0 | 5.83× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,340.0 | 570.0 | 5.86× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,525.0 | 430.0 | 5.87× faster |
| Output reuse: logical or | 8 × 3, float64 | 940.0 | 160.0 | 5.88× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 250.0 | 6.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 250.0 | 6.00× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,000.0 | 1,000.0 | 6.00× faster |
| ones | 3 elements | 530.5 | 88.0 | 6.03× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,095.0 | 180.0 | 6.08× faster |
| searchsorted | 1,024 elements | 9,680.0 | 1,587.5 | 6.10× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,050.0 | 500.0 | 6.10× faster |
| diagflat | 32 elements | 2,505.0 | 410.0 | 6.11× faster |
| unique: return index, return counts, return inverse | 512 elements | 21,125.0 | 3,440.0 | 6.14× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,050.0 | 170.0 | 6.18× faster |
| Arguments: interp period | 8 elements | 5,815.0 | 940.0 | 6.19× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| random.randint | 1,024 elements | 8,056.5 | 1,298.0 | 6.21× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,500.0 | 400.0 | 6.25× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,500.0 | 400.0 | 6.25× faster |
| Output reuse: sum | 8 × 3, float64 | 1,190.0 | 190.0 | 6.26× faster |
| Arguments: unique options | 512 elements | 20,740.0 | 3,300.0 | 6.28× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,200.0 | 350.0 | 6.29× faster |
| ptp | 3 elements | 1,348.5 | 213.0 | 6.33× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,460.0 | 230.0 | 6.35× faster |
| outer | 3 elements | 1,156.0 | 182.0 | 6.35× faster |
| Output reuse: prod | 8 × 3, float64 | 1,150.0 | 180.0 | 6.39× faster |
| unique: return index | 8 elements | 2,750.0 | 430.0 | 6.40× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,725.0 | 425.0 | 6.41× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,810.0 | 280.0 | 6.46× faster |
| random.uniform | 3 elements | 1,094.0 | 168.5 | 6.49× faster |
| cumsum | 3 elements | 885.5 | 136.0 | 6.51× faster |
| mean | 1,024 elements | 1,810.0 | 275.5 | 6.57× faster |
| Output reuse: isneginf | 8 × 3, float64 | 860.0 | 130.0 | 6.62× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| tile | 1,024 elements | 2,165.0 | 320.0 | 6.77× faster |
| linspace: dtype=int64 | 8 samples | 3,190.0 | 470.0 | 6.79× faster |
| prod | 3 elements | 901.0 | 132.0 | 6.83× faster |
| hstack | 3 elements | 970.1 | 141.4 | 6.86× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 13,660.0 | 1,986.5 | 6.88× faster |
| interp.periodic | 3 elements | 5,595.5 | 811.0 | 6.90× faster |
| isneginf | 3 elements | 869.5 | 125.5 | 6.93× faster |
| zeros like | 3 elements | 681.5 | 97.6 | 6.98× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 3D vector squared length | pre-existing rows | 431.9 | 61.3 | 7.05× faster |
| squared length | 3 elements | 437.0 | 62.0 | 7.05× faster |
| any | 3 elements | 1,160.0 | 164.5 | 7.05× faster |
| Output reuse: all | 8 × 3, float64 | 1,200.0 | 170.0 | 7.06× faster |
| diagflat | 3 elements | 2,214.5 | 313.5 | 7.06× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,580.0 | 365.0 | 7.07× faster |
| clip | 3 elements | 1,177.2 | 165.3 | 7.12× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,570.0 | 360.0 | 7.14× faster |
| Output reuse: any | 8 × 3, float64 | 1,220.0 | 170.0 | 7.18× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,230.0 | 170.0 | 7.24× faster |
| 2D vector squared length | pre-existing rows | 438.5 | 60.5 | 7.25× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,100.0 | 700.0 | 7.29× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,020.0 | 140.0 | 7.29× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,110.0 | 150.0 | 7.40× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,200.0 | 700.0 | 7.43× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,695.0 | 1,705.0 | 7.45× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 200.0 | 7.50× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,360.0 | 1,640.0 | 7.54× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,465.0 | 1,650.0 | 7.55× faster |
| linspace: dtype=float64 | 8 samples | 2,800.0 | 370.0 | 7.57× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,800.0 | 500.0 | 7.60× faster |
| cumprod | 3 elements | 801.9 | 104.3 | 7.69× faster |
| indices | 2 × 2 | 1,558.0 | 198.5 | 7.85× faster |
| amin | 3 elements | 851.4 | 107.3 | 7.93× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,270.0 | 160.0 | 7.94× faster |
| amax | 3 elements | 861.6 | 108.1 | 7.97× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,600.0 | 450.0 | 8.00× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,210.0 | 150.0 | 8.07× faster |
| Arguments: index memoryview | 8 × 3, float64 | 970.0 | 120.0 | 8.08× faster |
| isposinf | 3 elements | 1,015.0 | 125.0 | 8.12× faster |
| linspace: dtype=bool | 8 samples | 2,970.0 | 365.0 | 8.14× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,070.0 | 130.0 | 8.23× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,745.0 | 210.0 | 8.31× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 300.0 | 8.33× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,120.0 | 250.0 | 8.48× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,550.0 | 300.0 | 8.50× faster |
| linspace: endpoint=False | 8 samples | 2,390.0 | 280.0 | 8.54× faster |
| linspace: retstep=True | 8 samples | 2,575.0 | 300.0 | 8.58× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,740.0 | 200.0 | 8.70× faster |
| sum | 3 elements | 876.9 | 100.3 | 8.74× faster |
| roll | 1,024 elements | 3,898.5 | 440.0 | 8.86× faster |
| 3D vector squared distance | pre-existing rows | 669.6 | 74.9 | 8.94× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,600.0 | 400.0 | 9.00× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,920.0 | 880.0 | 9.00× faster |
| linspace | 1,024 elements | 3,212.8 | 355.7 | 9.03× faster |
| squared distance | 3 elements | 684.6 | 75.1 | 9.12× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,400.0 | 700.0 | 9.14× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,400.0 | 700.0 | 9.14× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,450.0 | 700.0 | 9.21× faster |
| Output reuse: any | 512 × 3, float64 | 4,340.0 | 470.0 | 9.23× faster |
| 3D vector distance | pre-existing rows | 1,076.2 | 115.5 | 9.32× faster |
| 2D vector squared distance | pre-existing rows | 674.1 | 72.0 | 9.36× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,600.0 | 700.0 | 9.43× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,220.0 | 235.0 | 9.45× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,900.0 | 200.0 | 9.50× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,200.0 | 230.0 | 9.57× faster |
| distance | 3 elements | 1,099.3 | 113.6 | 9.68× faster |
| 2D vector distance | pre-existing rows | 1,085.7 | 111.9 | 9.70× faster |
| nansum | 3 elements, finite/NaN | 2,267.5 | 233.5 | 9.71× faster |
| any | 1,024 elements | 1,621.5 | 165.0 | 9.83× faster |
| Output reuse: all | 512 × 3, float64 | 4,620.0 | 470.0 | 9.83× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,900.0 | 700.0 | 9.86× faster |
| 3D vector length (norm) | pre-existing rows | 780.5 | 78.5 | 9.94× faster |
| random.randint | 3 elements | 2,300.0 | 231.0 | 9.96× faster |
| linalg.norm | 3 elements | 784.5 | 78.4 | 10.01× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,100.0 | 700.0 | 10.14× faster |
| determinant | 3 × 3 | 1,392.0 | 137.2 | 10.15× faster |
| 2D vector length (norm) | pre-existing rows | 784.4 | 76.8 | 10.21× faster |
| mean | 3 elements | 1,610.5 | 157.5 | 10.23× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,745.0 | 170.0 | 10.26× faster |
| all | 3 elements | 1,088.3 | 105.1 | 10.35× faster |
| linalg.det | 3 × 3 | 1,417.8 | 136.5 | 10.39× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 13,420.0 | 1,290.0 | 10.40× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,910.0 | 170.0 | 11.24× faster |
| tile | 3 elements | 1,661.5 | 144.5 | 11.50× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,900.0 | 600.0 | 11.50× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 600.0 | 11.50× faster |
| Output reuse: mean | 8 × 3, float64 | 2,260.0 | 190.0 | 11.89× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,550.0 | 130.0 | 11.92× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,100.0 | 500.0 | 12.20× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,150.0 | 500.0 | 12.30× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,200.0 | 500.0 | 12.40× faster |
| Output reuse: var | 8 × 3, float64 | 5,235.0 | 420.0 | 12.46× faster |
| unique: return counts | 8 elements | 4,865.0 | 390.0 | 12.47× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,700.0 | 450.0 | 12.67× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,910.0 | 150.0 | 12.73× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,400.0 | 500.0 | 12.80× faster |
| argwhere | 3 elements | 1,355.3 | 105.1 | 12.90× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,350.0 | 640.0 | 13.05× faster |
| nanmax | 3 elements, finite/NaN | 1,626.5 | 124.5 | 13.06× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,970.0 | 2,140.0 | 13.07× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,875.0 | 2,130.0 | 13.09× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,550.0 | 500.0 | 13.10× faster |
| normalize | 3 elements | 1,213.2 | 92.2 | 13.16× faster |
| nanmin | 3 elements, finite/NaN | 1,594.0 | 121.0 | 13.17× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,600.0 | 500.0 | 13.20× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,600.0 | 500.0 | 13.20× faster |
| Output reuse: std | 8 × 3, float64 | 5,580.0 | 420.0 | 13.29× faster |
| roll | 3 elements | 3,573.5 | 265.5 | 13.46× faster |
| 3D vector normalization | pre-existing rows | 1,243.7 | 92.2 | 13.49× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,750.0 | 500.0 | 13.50× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 28,300.0 | 2,090.0 | 13.54× faster |
| mean function: out | 512 × 4 × 3, float64 | 28,285.0 | 2,080.0 | 13.60× faster |
| 2D vector normalization | pre-existing rows | 1,246.7 | 90.2 | 13.82× faster |
| linspace | 3 elements | 2,470.9 | 177.4 | 13.93× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,600.0 | 400.0 | 14.00× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,600.0 | 400.0 | 14.00× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,280.0 | 520.0 | 14.00× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,690.0 | 190.0 | 14.16× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,700.0 | 400.0 | 14.25× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,900.0 | 400.0 | 14.75× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,520.0 | 170.0 | 14.82× faster |
| Array protocol: contains | 3 int64 elements | 888.7 | 59.8 | 14.86× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,000.0 | 400.0 | 15.00× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,100.0 | 400.0 | 15.25× faster |
| Arguments: unique equal nan | 8 elements | 4,705.0 | 305.0 | 15.43× faster |
| random.seed | seed value | 1,427.5 | 92.5 | 15.43× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,200.0 | 400.0 | 15.50× faster |
| Arguments: unique options | 8 elements | 8,225.0 | 520.0 | 15.82× faster |
| sum method: out | 512 × 4 × 3, float64 | 26,105.0 | 1,610.0 | 16.21× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 26,305.0 | 1,620.0 | 16.24× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,500.0 | 330.0 | 16.67× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,675.0 | 1,570.0 | 16.99× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,960.0 | 1,570.0 | 17.17× faster |
| Arguments: var correction | 8 × 3, float64 | 5,325.0 | 310.0 | 17.18× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,280.0 | 290.0 | 18.21× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,705.0 | 310.0 | 18.40× faster |
| Arguments: std correction | 8 × 3, float64 | 5,670.0 | 295.0 | 19.22× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,630.0 | 290.0 | 19.41× faster |
| Output reuse: ptp | 512 × 3, float64 | 18,080.0 | 830.0 | 21.78× faster |
| unique | 3 elements | 4,300.0 | 191.1 | 22.50× faster |
| std | 3 elements | 4,910.0 | 206.5 | 23.78× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 17,270.0 | 660.0 | 26.17× faster |
| isclose | 3 elements | 7,954.0 | 271.0 | 29.35× faster |
| unique: axis=0, return index | 8 × 2 | 14,035.0 | 400.0 | 35.09× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 19,485.0 | 550.0 | 35.43× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 186,485.0 | 5,260.0 | 35.45× faster |
| unique: axis=0, return counts | 512 × 2 | 135,690.0 | 3,820.0 | 35.52× faster |
| unique: axis=0, return counts | 8 × 2 | 15,950.0 | 440.0 | 36.25× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 153,345.0 | 3,795.0 | 40.41× faster |
| unique: axis=0, return index | 512 × 2 | 145,490.0 | 3,490.0 | 41.69× faster |
| allclose | 3 elements | 9,027.0 | 183.0 | 49.33× faster |
| 3D vector cross product | pre-existing rows | 9,772.5 | 96.4 | 101.37× faster |
| cross | 3 elements | 9,823.0 | 96.5 | 101.79× faster |
| Array protocol: repr | 3 int64 elements | 11,221.0 | 86.4 | 129.87× faster |
| coplanar | 4 points | 12,147.0 | 66.0 | 184.05× faster |
| coplanar | 1,024 points | 749,108.5 | 987.5 | 758.59× faster |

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

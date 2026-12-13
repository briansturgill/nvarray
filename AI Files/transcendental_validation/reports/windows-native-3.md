# nvarray full benchmark (arm64, windows)

**2026-12-12 21:16 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1988/1997**
Median nvarray vs NumPy: **2.39× faster** · Average nvarray vs NumPy: **4.05× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| asarray **NumPy wins** | 3 elements | 78.0 | 83.5 | 1.07× slower |
| asarray **NumPy wins** | 1,024 elements | 78.5 | 83.5 | 1.06× slower |
| 2D logical xor with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 2,100.0 | 2,200.0 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 78.0 | 81.5 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 79.5 | 82.0 | 1.03× slower |
| Output reuse: invert **NumPy wins** | 512 × 3, int64 | 460.0 | 470.0 | 1.02× slower |
| 2D exp finite-domain **NumPy wins** | 48 × 64, float64, reversed | 6,700.0 | 6,800.0 | 1.01× slower |
| Array method: tobytes **NumPy wins** | 3 elements | 79.3 | 79.9 | 1.01× slower |
| Arguments: array copy | 8 × 3, float64 | 100.0 | 100.0 | same speed |
| Array protocol: len | 3 int64 elements | 51.2 | 50.8 | 1.01× faster |
| Array protocol: len | 1,024 int64 elements | 51.3 | 50.7 | 1.01× faster |
| Array method: tolist | 3 elements | 98.2 | 96.4 | 1.02× faster |
| Output reuse: isinf | 512 × 3, float64 | 420.0 | 410.0 | 1.02× faster |
| Output reuse: isnan | 512 × 3, float64 | 430.0 | 405.0 | 1.06× faster |
| Array protocol: reversed | 3 int64 elements | 208.1 | 194.3 | 1.07× faster |
| ceil | 1,024 elements | 447.8 | 415.4 | 1.08× faster |
| Array method: tobytes | 1,024 elements | 207.1 | 191.6 | 1.08× faster |
| Arguments: asarray copy | 512 × 3, float64 | 110.0 | 100.0 | 1.10× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 111.0 | 100.5 | 1.10× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 51,260.0 | 46,275.0 | 1.11× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 56,768.5 | 50,739.5 | 1.12× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 6,500.0 | 5,800.0 | 1.12× faster |
| Array method: tolist.rows | 3 × 3 float64 | 155.5 | 137.5 | 1.13× faster |
| Output reuse: right shift | 512 × 3, int64 | 670.0 | 590.0 | 1.14× faster |
| exp | 1,024 elements | 2,289.0 | 2,009.0 | 1.14× faster |
| Array method: transpose | 1,024 elements | 180.5 | 157.0 | 1.15× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 2,000.0 | 1.15× faster |
| Output reuse: left shift | 512 × 3, int64 | 680.0 | 590.0 | 1.15× faster |
| Arguments: asarray copy | 8 × 3, float64 | 110.0 | 95.0 | 1.16× faster |
| Arguments: array copy | 512 × 3, float64 | 110.0 | 95.0 | 1.16× faster |
| Array method: tolist | 1,024 elements | 11,529.5 | 9,952.5 | 1.16× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,000.0 | 1,700.0 | 1.18× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,095.0 | 2,630.0 | 1.18× faster |
| Array method: transpose | 3 elements | 184.5 | 156.5 | 1.18× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,280.0 | 2,780.0 | 1.18× faster |
| Output reuse: trunc | 512 × 3, float64 | 450.0 | 380.0 | 1.18× faster |
| Output reuse: floor | 512 × 3, float64 | 450.0 | 380.0 | 1.18× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,885.0 | 3,280.0 | 1.18× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 1,000.0 | 1.20× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 1,000.0 | 1.20× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,515.0 | 3,760.0 | 1.20× faster |
| integer remainder | 1,024 elements, int64 | 1,416.2 | 1,171.6 | 1.21× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,900.0 | 1.21× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,900.0 | 1.21× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,900.0 | 1.21× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,411.6 | 1,165.6 | 1.21× faster |
| integer mod | 1,024 elements, int64 | 1,490.3 | 1,230.0 | 1.21× faster |
| integer minimum | 1,024 elements, int64 | 534.5 | 440.3 | 1.21× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,900.0 | 3,200.0 | 1.22× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,900.0 | 3,200.0 | 1.22× faster |
| integer maximum | 1,024 elements, int64 | 550.8 | 451.8 | 1.22× faster |
| Arguments: astype copy | 8 × 3, float64 | 110.0 | 90.0 | 1.22× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,490.0 | 3,670.0 | 1.22× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,700.0 | 1.24× faster |
| Output reuse: sqrt | 512 × 3, float64 | 780.0 | 630.0 | 1.24× faster |
| fromiter | 1,024 elements | 13,765.0 | 11,050.0 | 1.25× faster |
| Arguments: fromiter count | 512 Python integers | 6,770.0 | 5,390.0 | 1.26× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,500.0 | 7,550.0 | 1.26× faster |
| Array method: prod | 1,024 elements | 1,691.5 | 1,343.0 | 1.26× faster |
| Array method: ravel | 1,024 elements | 95.4 | 75.7 | 1.26× faster |
| Output reuse: log | 512 × 3, float64 | 4,520.0 | 3,580.0 | 1.26× faster |
| Array method: reshape | 1,024 elements | 143.4 | 113.5 | 1.26× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,348.8 | 1,066.3 | 1.26× faster |
| Array method: ravel | 3 elements | 100.6 | 79.5 | 1.27× faster |
| integer operator.negative | 1,024 elements, int64 | 425.8 | 336.0 | 1.27× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 52,187.0 | 41,173.5 | 1.27× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 11,550.0 | 9,050.0 | 1.28× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,200.0 | 7,200.0 | 1.28× faster |
| hypot | 1,024 elements | 3,219.1 | 2,516.6 | 1.28× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,600.0 | 7,500.0 | 1.28× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11,300.0 | 8,800.0 | 1.28× faster |
| Output reuse: sign | 512 × 3, float64 | 980.0 | 760.0 | 1.29× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 310.0 | 240.0 | 1.29× faster |
| Output reuse: ceil | 512 × 3, float64 | 440.0 | 340.0 | 1.29× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,508.7 | 1,165.2 | 1.29× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 1,850.0 | 1.30× faster |
| Output reuse: power | 512 × 3, float64 | 10,140.0 | 7,810.0 | 1.30× faster |
| Output reuse: logical not | 8 × 3, float64 | 260.0 | 200.0 | 1.30× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,400.0 | 7,200.0 | 1.31× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,205.0 | 4,750.0 | 1.31× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,220.0 | 4,750.0 | 1.31× faster |
| float64 | scalar 1,024 | 109.0 | 83.0 | 1.31× faster |
| integer negative | 1,024 elements, int64 | 441.2 | 335.6 | 1.31× faster |
| operator.right shift | 1,024 elements | 537.7 | 409.0 | 1.31× faster |
| floor | 1,024 elements | 450.8 | 342.2 | 1.32× faster |
| float64 | scalar 3 | 110.0 | 83.5 | 1.32× faster |
| add | 3 elements | 264.6 | 200.7 | 1.32× faster |
| integer abs | 1,024 elements, int64 | 445.7 | 337.9 | 1.32× faster |
| multiply | 3 elements | 264.0 | 199.8 | 1.32× faster |
| log2 | 1,024 elements | 3,369.0 | 2,546.5 | 1.32× faster |
| Output reuse: degrees | 8 × 3, float64 | 265.0 | 200.0 | 1.32× faster |
| bincount | 1,024 elements | 1,545.0 | 1,164.5 | 1.33× faster |
| Output reuse: divmod | 8 × 3, float64 | 890.0 | 670.0 | 1.33× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 600.0 | 450.0 | 1.33× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,600.0 | 7,200.0 | 1.33× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 400.0 | 300.0 | 1.33× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,600.0 | 2,700.0 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 400.0 | 300.0 | 1.33× faster |
| Arguments: astype copy | 512 × 3, float64 | 120.0 | 90.0 | 1.33× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 9,350.0 | 7,000.0 | 1.34× faster |
| bitwise not | 1,024 elements | 435.6 | 325.7 | 1.34× faster |
| Output reuse: exp | 512 × 3, float64 | 3,230.0 | 2,415.0 | 1.34× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 47,032.0 | 34,977.0 | 1.34× faster |
| zeros | 3 elements | 120.1 | 89.2 | 1.35× faster |
| Output reuse: log2 | 8 × 3, float64 | 310.0 | 230.0 | 1.35× faster |
| integer absolute | 1,024 elements, int64 | 442.6 | 328.2 | 1.35× faster |
| Output reuse: logical not | 512 × 3, float64 | 830.0 | 615.0 | 1.35× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 2,000.0 | 1.35× faster |
| invert | 1,024 elements | 441.7 | 326.2 | 1.35× faster |
| isinf | 1,024 elements | 416.0 | 307.0 | 1.36× faster |
| integer divmod | 1,024 elements, int64 | 1,962.3 | 1,442.6 | 1.36× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,650.0 | 11,470.0 | 1.36× faster |
| divide | 1,024 elements | 502.5 | 368.2 | 1.36× faster |
| operator.floordiv | 1,024 elements | 1,420.4 | 1,040.6 | 1.36× faster |
| left shift | 1,024 elements | 518.5 | 379.7 | 1.37× faster |
| frombuffer | 3 elements | 162.0 | 118.5 | 1.37× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,900.0 | 8,700.0 | 1.37× faster |
| true divide | 1,024 elements | 528.1 | 385.6 | 1.37× faster |
| log | 1,024 elements | 3,135.5 | 2,285.5 | 1.37× faster |
| zeros | 1,024 elements | 229.4 | 167.0 | 1.37× faster |
| power | 3 elements | 298.1 | 216.0 | 1.38× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,905.0 | 11,510.0 | 1.38× faster |
| integer operator.absolute | 1,024 elements, int64 | 436.8 | 315.6 | 1.38× faster |
| operator.divmod | 1,024 elements | 2,024.9 | 1,459.1 | 1.39× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,500.0 | 1,800.0 | 1.39× faster |
| operator.left shift | 1,024 elements | 520.6 | 374.7 | 1.39× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,300.0 | 1,650.0 | 1.39× faster |
| Output reuse: arccos | 512 × 3, float64 | 5,490.0 | 3,930.0 | 1.40× faster |
| bitwise invert | 1,024 elements | 460.2 | 329.0 | 1.40× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| Output reuse: cos | 512 × 3, float64 | 4,400.0 | 3,140.0 | 1.40× faster |
| integer operator.invert | 1,024 elements, int64 | 447.0 | 318.7 | 1.40× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 8,500.0 | 6,050.0 | 1.40× faster |
| Output reuse: sin | 512 × 3, float64 | 4,530.0 | 3,220.0 | 1.41× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,685.0 | 11,140.0 | 1.41× faster |
| Output reuse: log | 8 × 3, float64 | 310.0 | 220.0 | 1.41× faster |
| right shift | 1,024 elements | 563.9 | 400.1 | 1.41× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,727.0 | 1,225.0 | 1.41× faster |
| isnan | 1,024 elements | 435.0 | 308.5 | 1.41× faster |
| integer add | 1,024 elements, int64 | 514.3 | 364.7 | 1.41× faster |
| empty | 3 elements | 119.6 | 84.8 | 1.41× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 1,700.0 | 1.41× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 1,700.0 | 1.41× faster |
| Output reuse: tan | 512 × 3, float64 | 4,570.0 | 3,235.0 | 1.41× faster |
| Output reuse: isfinite | 512 × 3, float64 | 410.0 | 290.0 | 1.41× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,550.0 | 1.42× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 8,600.0 | 6,050.0 | 1.42× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,700.0 | 2,600.0 | 1.42× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,000.0 | 1,400.0 | 1.43× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 500.0 | 350.0 | 1.43× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 350.0 | 1.43× faster |
| Output reuse: exp | 8 × 3, float64 | 300.0 | 210.0 | 1.43× faster |
| mod | 3 elements | 285.3 | 199.7 | 1.43× faster |
| 3D vector component-wise multiplication | pre-existing rows | 259.9 | 181.8 | 1.43× faster |
| Output reuse: stack | 512 × 3, float64 | 4,480.0 | 3,130.0 | 1.43× faster |
| frombuffer.writable | 3 elements | 170.5 | 119.0 | 1.43× faster |
| frombuffer | 1,024 elements | 167.0 | 116.5 | 1.43× faster |
| integer not equal | 1,024 elements, int64 | 482.2 | 336.3 | 1.43× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 2,300.0 | 1.43× faster |
| nvarray | 1,024 elements | 239.9 | 166.7 | 1.44× faster |
| iterable | 1,024 elements | 113.0 | 78.5 | 1.44× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,500.0 | 1.44× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,500.0 | 1.44× faster |
| subtract | 3 elements | 277.8 | 192.8 | 1.44× faster |
| Output reuse: square | 8 × 3, float64 | 260.0 | 180.0 | 1.44× faster |
| pow | 1,024 elements | 6,846.9 | 4,735.4 | 1.45× faster |
| Array method: reshape | 3 elements | 136.5 | 94.4 | 1.45× faster |
| iterable | 3 elements | 113.0 | 78.0 | 1.45× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 450.0 | 310.0 | 1.45× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,600.0 | 1,100.0 | 1.45× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,600.0 | 1,100.0 | 1.45× faster |
| pow | 3 elements | 299.2 | 205.7 | 1.45× faster |
| nvarray | 3 elements | 127.0 | 87.2 | 1.46× faster |
| remainder | 3 elements | 298.1 | 204.6 | 1.46× faster |
| integer operator.add | 1,024 elements, int64 | 503.6 | 345.5 | 1.46× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 860.0 | 590.0 | 1.46× faster |
| Output reuse: log1p | 8 × 3, float64 | 350.0 | 240.0 | 1.46× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,900.0 | 10,200.0 | 1.46× faster |
| frombuffer.writable | 1,024 elements | 175.0 | 119.5 | 1.46× faster |
| Output reuse: rint | 512 × 3, float64 | 440.0 | 300.0 | 1.47× faster |
| 2D vector component-wise multiplication | pre-existing rows | 264.0 | 179.6 | 1.47× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,500.0 | 1,700.0 | 1.47× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,500.0 | 1,700.0 | 1.47× faster |
| Arguments: fromiter count | 8 Python integers | 500.0 | 340.0 | 1.47× faster |
| Output reuse: trunc | 8 × 3, float64 | 250.0 | 170.0 | 1.47× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,360.0 | 2,960.0 | 1.47× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 8,400.0 | 5,700.0 | 1.47× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,850.0 | 8,700.0 | 1.48× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 990.0 | 670.0 | 1.48× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 8,300.0 | 5,600.0 | 1.48× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 445.0 | 300.0 | 1.48× faster |
| integer floor divide | 1,024 elements, int64 | 1,493.6 | 1,006.3 | 1.48× faster |
| maximum | 1,024 elements | 520.7 | 350.7 | 1.48× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,335.0 | 4,265.0 | 1.49× faster |
| integer operator.not equal | 1,024 elements, int64 | 484.6 | 325.6 | 1.49× faster |
| Arguments: bincount weights | 512 elements | 1,120.0 | 750.0 | 1.49× faster |
| fmax | 1,024 elements | 532.5 | 356.5 | 1.49× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,400.0 | 1,600.0 | 1.50× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 2,000.0 | 1.50× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 500.0 | 1.50× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 500.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 400.0 | 1.50× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 450.0 | 300.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 2,200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 300.0 | 200.0 | 1.50× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 450.0 | 300.0 | 1.50× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,280.0 | 1,520.0 | 1.50× faster |
| cos | 1,024 elements | 2,854.0 | 1,898.6 | 1.50× faster |
| trunc | 1,024 elements | 447.0 | 297.0 | 1.51× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 890.0 | 590.0 | 1.51× faster |
| 3D vector subtraction | pre-existing rows | 278.4 | 184.5 | 1.51× faster |
| 2D vector subtraction | pre-existing rows | 270.7 | 179.3 | 1.51× faster |
| empty | 1,024 elements | 140.1 | 92.7 | 1.51× faster |
| fmin | 1,024 elements | 538.5 | 356.0 | 1.51× faster |
| Output reuse: square | 512 × 3, float64 | 440.0 | 290.0 | 1.52× faster |
| integer less equal | 1,024 elements, int64 | 451.3 | 297.0 | 1.52× faster |
| minimum | 1,024 elements | 530.9 | 348.8 | 1.52× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 2,100.0 | 1.52× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 2,100.0 | 1.52× faster |
| trunc | 3 elements | 254.0 | 166.5 | 1.53× faster |
| Output reuse: cos | 8 × 3, float64 | 290.0 | 190.0 | 1.53× faster |
| fmin.different | 1,024 elements | 503.5 | 329.5 | 1.53× faster |
| interp | 1,024 elements | 4,811.5 | 3,147.0 | 1.53× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,600.0 | 1,700.0 | 1.53× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 9,800.0 | 6,400.0 | 1.53× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,500.0 | 1.53× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 1,500.0 | 1.53× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 13,500.0 | 8,800.0 | 1.53× faster |
| concatenate | 3 elements | 427.5 | 278.0 | 1.54× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 650.0 | 1.54× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,000.0 | 2,600.0 | 1.54× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,200.0 | 1,430.0 | 1.54× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 13,100.0 | 8,500.0 | 1.54× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,800.0 | 8,300.0 | 1.54× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,750.0 | 1.54× faster |
| in-place floor divide | 1,024 elements | 1,700.0 | 1,100.0 | 1.55× faster |
| power | 1,024 elements | 7,206.5 | 4,662.6 | 1.55× faster |
| square | 3 elements | 254.0 | 164.0 | 1.55× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 2,000.0 | 1.55× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 13,200.0 | 8,500.0 | 1.55× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 450.0 | 1.56× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 450.0 | 1.56× faster |
| Arguments: empty like shape | 8 × 3, float64 | 280.0 | 180.0 | 1.56× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 2,050.0 | 1.56× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,818.5 | 2,445.8 | 1.56× faster |
| Arguments: transpose axes | 512 × 3, float64 | 360.0 | 230.0 | 1.57× faster |
| Output reuse: maximum | 512 × 3, float64 | 910.0 | 580.0 | 1.57× faster |
| arctan | 1,024 elements | 3,571.5 | 2,276.0 | 1.57× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,100.0 | 700.0 | 1.57× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,100.0 | 700.0 | 1.57× faster |
| Output reuse: arctan | 8 × 3, float64 | 330.0 | 210.0 | 1.57× faster |
| true divide | 3 elements | 278.2 | 176.1 | 1.58× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,190.0 | 3,280.0 | 1.58× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 13,000.0 | 8,200.0 | 1.59× faster |
| copysign | 3 elements | 273.5 | 172.5 | 1.59× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.0 | 1,700.0 | 1.59× faster |
| Output reuse: radians | 8 × 3, float64 | 270.0 | 170.0 | 1.59× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,550.0 | 7,900.0 | 1.59× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,500.0 | 2,200.0 | 1.59× faster |
| Output reuse: log10 | 8 × 3, float64 | 350.0 | 220.0 | 1.59× faster |
| Output reuse: arcsin | 8 × 3, float64 | 350.0 | 220.0 | 1.59× faster |
| 3D vector addition | pre-existing rows | 274.4 | 172.1 | 1.59× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 670.0 | 420.0 | 1.60× faster |
| floor divide | 3 elements | 286.9 | 179.6 | 1.60× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,200.0 | 2,000.0 | 1.60× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 500.0 | 1.60× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 500.0 | 1.60× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 500.0 | 1.60× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,600.0 | 6,000.0 | 1.60× faster |
| Output reuse: expm1 | 8 × 3, float64 | 320.0 | 200.0 | 1.60× faster |
| vecdot | 1,024 elements | 934.5 | 584.0 | 1.60× faster |
| around.decimals | 1,024 elements | 2,228.0 | 1,392.0 | 1.60× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 14,100.0 | 8,800.0 | 1.60× faster |
| Output reuse: round | 512 × 3, float64 | 850.0 | 530.0 | 1.60× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,000.0 | 9,350.0 | 1.60× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 13,000.0 | 8,100.0 | 1.60× faster |
| Output reuse: negative | 512 × 3, float64 | 450.0 | 280.0 | 1.61× faster |
| fromiter | 3 elements | 395.5 | 246.0 | 1.61× faster |
| 2D vector addition | pre-existing rows | 273.8 | 170.2 | 1.61× faster |
| integer less | 1,024 elements, int64 | 479.0 | 297.4 | 1.61× faster |
| where(condition): 1d | 8 elements | 290.0 | 180.0 | 1.61× faster |
| Arguments: empty like shape | 512 × 3, float64 | 290.0 | 180.0 | 1.61× faster |
| negative | 1,024 elements | 429.9 | 266.6 | 1.61× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,000.0 | 3,100.0 | 1.61× faster |
| ndim | 1,024 elements | 159.0 | 98.5 | 1.61× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 13,400.0 | 8,300.0 | 1.61× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,300.0 | 1.62× faster |
| Output reuse: signbit | 512 × 3, float64 | 420.0 | 260.0 | 1.62× faster |
| ndim | 3 elements | 157.5 | 97.5 | 1.62× faster |
| squeeze | 1 × 3 | 251.5 | 155.5 | 1.62× faster |
| integer greater | 1,024 elements, int64 | 479.8 | 296.3 | 1.62× faster |
| array | 3 elements | 222.5 | 137.4 | 1.62× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,450.0 | 8,300.0 | 1.62× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 665.0 | 410.0 | 1.62× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,364.6 | 1,456.7 | 1.62× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,800.0 | 8,500.0 | 1.62× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,600.0 | 1,600.0 | 1.62× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 650.0 | 400.0 | 1.62× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 650.0 | 400.0 | 1.62× faster |
| var | 1,024 elements | 5,493.0 | 3,373.5 | 1.63× faster |
| sqrt | 1,024 elements | 637.2 | 390.4 | 1.63× faster |
| integer greater equal | 1,024 elements, int64 | 461.9 | 282.9 | 1.63× faster |
| interp.periodic | 1,024 elements | 26,724.0 | 16,364.5 | 1.63× faster |
| empty like | 3 elements | 205.0 | 125.5 | 1.63× faster |
| fabs | 3 elements | 256.5 | 157.0 | 1.63× faster |
| flip | 3 elements | 332.0 | 203.0 | 1.64× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 550.0 | 1.64× faster |
| Arguments: transpose axes | 8 × 3, float64 | 360.0 | 220.0 | 1.64× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 680.0 | 415.0 | 1.64× faster |
| Output reuse: take | 8 × 3, float64 | 1,000.0 | 610.0 | 1.64× faster |
| fmin | 3 elements | 278.0 | 169.5 | 1.64× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,400.0 | 1.64× faster |
| sqrt out | 512 elements | 460.0 | 280.0 | 1.64× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,800.0 | 1,700.0 | 1.65× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,060.0 | 4,285.0 | 1.65× faster |
| Output reuse: right shift | 8 × 3, int64 | 445.0 | 270.0 | 1.65× faster |
| prod | 1,024 elements | 2,155.0 | 1,307.0 | 1.65× faster |
| integer operator.greater equal | 1,024 elements, int64 | 464.2 | 281.5 | 1.65× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 330.0 | 200.0 | 1.65× faster |
| Arguments: take clip | 8 × 3, float64 | 710.0 | 430.0 | 1.65× faster |
| arcsin | 1,024 elements | 4,224.0 | 2,557.0 | 1.65× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,800.0 | 2,300.0 | 1.65× faster |
| divide | 3 elements | 271.8 | 164.4 | 1.65× faster |
| Output reuse: minimum | 512 × 3, float64 | 910.0 | 550.0 | 1.65× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,750.0 | 8,300.0 | 1.66× faster |
| absolute | 1,024 elements | 435.5 | 262.3 | 1.66× faster |
| round.decimals | 1,024 elements | 2,295.5 | 1,382.5 | 1.66× faster |
| flip | 1,024 elements | 338.0 | 203.5 | 1.66× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 750.0 | 450.0 | 1.67× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,400.0 | 840.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 300.0 | 1.67× faster |
| Output reuse: sinh | 8 × 3, float64 | 350.0 | 210.0 | 1.67× faster |
| Output reuse: isnan | 8 × 3, float64 | 250.0 | 150.0 | 1.67× faster |
| Output reuse: isinf | 8 × 3, float64 | 250.0 | 150.0 | 1.67× faster |
| Output reuse: abs | 512 × 3, float64 | 450.0 | 270.0 | 1.67× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,400.0 | 8,000.0 | 1.68× faster |
| Output reuse: divide | 512 × 3, float64 | 670.0 | 400.0 | 1.68× faster |
| subtract | 1,024 elements | 526.5 | 313.4 | 1.68× faster |
| integer operator.equal | 1,024 elements, int64 | 471.1 | 280.4 | 1.68× faster |
| Array protocol: unpickle | 3 int64 elements | 1,910.9 | 1,137.1 | 1.68× faster |
| Output reuse: clip | 512 × 3, float64 | 2,270.0 | 1,350.0 | 1.68× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,300.0 | 7,900.0 | 1.68× faster |
| fmax | 3 elements | 285.5 | 169.5 | 1.68× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,650.0 | 8,100.0 | 1.69× faster |
| var | 3 elements | 4,622.5 | 2,742.0 | 1.69× faster |
| integer equal | 1,024 elements, int64 | 482.1 | 285.7 | 1.69× faster |
| Output reuse: power | 8 × 3, float64 | 540.0 | 320.0 | 1.69× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,000.0 | 7,700.0 | 1.69× faster |
| expm1 | 1,024 elements | 2,961.0 | 1,751.0 | 1.69× faster |
| diagonal | 1 × 3 | 461.0 | 272.5 | 1.69× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,200.0 | 1,300.0 | 1.69× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,200.0 | 1,300.0 | 1.69× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,300.0 | 1.69× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,300.0 | 1.69× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,300.0 | 1.69× faster |
| Output reuse: floor divide | 8 × 3, float64 | 610.0 | 360.0 | 1.69× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,700.0 | 6,300.0 | 1.70× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 850.0 | 500.0 | 1.70× faster |
| integer operator.less equal | 1,024 elements, int64 | 473.0 | 278.2 | 1.70× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,900.0 | 1,700.0 | 1.71× faster |
| Output reuse: amax | 512 × 3, float64 | 9,290.0 | 5,430.0 | 1.71× faster |
| exp | 3 elements | 252.5 | 147.5 | 1.71× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| Output reuse: rint | 8 × 3, float64 | 240.0 | 140.0 | 1.71× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,340.0 | 780.0 | 1.72× faster |
| expm1 | 3 elements | 258.0 | 150.0 | 1.72× faster |
| integer operator.less | 1,024 elements, int64 | 463.4 | 269.3 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 1,800.0 | 1.72× faster |
| Output reuse: sin | 8 × 3, float64 | 310.0 | 180.0 | 1.72× faster |
| log1p | 1,024 elements | 4,853.0 | 2,815.5 | 1.72× faster |
| logical not | 1,024 elements | 719.8 | 417.2 | 1.73× faster |
| abs | 1,024 elements | 458.7 | 265.6 | 1.73× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,200.0 | 5,900.0 | 1.73× faster |
| Output reuse: left shift | 8 × 3, int64 | 450.0 | 260.0 | 1.73× faster |
| arctan | 3 elements | 258.0 | 149.0 | 1.73× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 1,500.0 | 1.73× faster |
| Array method: flatten | 3 elements | 161.9 | 93.4 | 1.73× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,600.0 | 6,100.0 | 1.74× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 31,205.0 | 17,950.0 | 1.74× faster |
| log2 | 3 elements | 253.5 | 145.5 | 1.74× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,500.0 | 6,600.0 | 1.74× faster |
| log | 3 elements | 251.0 | 144.0 | 1.74× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,150.0 | 1,800.0 | 1.75× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| sin out | 8 elements | 280.0 | 160.0 | 1.75× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 700.0 | 400.0 | 1.75× faster |
| integer operator.greater | 1,024 elements, int64 | 472.5 | 270.0 | 1.75× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 770.0 | 440.0 | 1.75× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 910.0 | 520.0 | 1.75× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,385.0 | 790.0 | 1.75× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,700.0 | 6,100.0 | 1.75× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,000.0 | 2,850.0 | 1.75× faster |
| atleast 1d | 3 elements | 233.5 | 132.5 | 1.76× faster |
| square | 1,024 elements | 438.0 | 248.5 | 1.76× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,660.0 | 940.0 | 1.77× faster |
| add | 1,024 elements | 524.4 | 296.7 | 1.77× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| size | 3 elements | 180.5 | 102.0 | 1.77× faster |
| isfinite | 1,024 elements | 412.5 | 233.0 | 1.77× faster |
| multiply | 1,024 elements | 526.1 | 296.8 | 1.77× faster |
| atleast 1d | 1,024 elements | 234.0 | 132.0 | 1.77× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,280.0 | 17,075.0 | 1.77× faster |
| sinh | 3 elements | 266.5 | 150.0 | 1.78× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 1,800.0 | 1.78× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 450.0 | 1.78× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,350.0 | 1.78× faster |
| Output reuse: tan | 8 × 3, float64 | 320.0 | 180.0 | 1.78× faster |
| 3D vector component-wise division | pre-existing rows | 256.8 | 144.3 | 1.78× faster |
| Array method: astype | 3 elements | 203.8 | 114.5 | 1.78× faster |
| ones | 1,024 elements | 764.1 | 428.7 | 1.78× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,400.0 | 1.79× faster |
| Output reuse: positive | 8 × 3, float64 | 250.0 | 140.0 | 1.79× faster |
| Output reuse: sqrt | 8 × 3, float64 | 250.0 | 140.0 | 1.79× faster |
| Output reuse: floor | 8 × 3, float64 | 250.0 | 140.0 | 1.79× faster |
| Output reuse: ceil | 8 × 3, float64 | 250.0 | 140.0 | 1.79× faster |
| Output reuse: isfinite | 8 × 3, float64 | 250.0 | 140.0 | 1.79× faster |
| Output reuse: signbit | 8 × 3, float64 | 250.0 | 140.0 | 1.79× faster |
| Output reuse: invert | 8 × 3, int64 | 250.0 | 140.0 | 1.79× faster |
| fmin.different | 3 elements | 255.5 | 143.0 | 1.79× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,400.0 | 1,900.0 | 1.79× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,500.0 | 5,300.0 | 1.79× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,450.0 | 1.79× faster |
| rint | 3 elements | 261.0 | 145.5 | 1.79× faster |
| Array method: copy | 3 elements | 170.6 | 95.1 | 1.79× faster |
| sign | 1,024 elements | 965.1 | 537.9 | 1.79× faster |
| bitwise or | 1,024 elements | 484.7 | 269.6 | 1.80× faster |
| bincount | 3 elements | 263.5 | 146.5 | 1.80× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 900.0 | 500.0 | 1.80× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 500.0 | 1.80× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 500.0 | 1.80× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 500.0 | 1.80× faster |
| arcsinh | 3 elements | 269.5 | 149.5 | 1.80× faster |
| size | 1,024 elements | 180.5 | 100.0 | 1.80× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,350.0 | 1,300.0 | 1.81× faster |
| where(condition): 2d | 8 × 2 | 470.0 | 260.0 | 1.81× faster |
| Output reuse: amin | 512 × 3, float64 | 9,295.0 | 5,130.0 | 1.81× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,600.0 | 1.81× faster |
| Output reuse: equal | 512 × 3, float64 | 780.0 | 430.0 | 1.81× faster |
| integer floor divide | 3 elements, int64 | 272.3 | 150.1 | 1.81× faster |
| arcsin | 3 elements | 265.5 | 146.0 | 1.82× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 14,200.0 | 7,800.0 | 1.82× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,300.0 | 6,750.0 | 1.82× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,700.0 | 1.82× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 1,700.0 | 1.82× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,700.0 | 1.82× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,200.0 | 2,300.0 | 1.83× faster |
| log1p | 3 elements | 265.5 | 145.0 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,100.0 | 600.0 | 1.83× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| Output reuse: not equal | 512 × 3, float64 | 770.0 | 420.0 | 1.83× faster |
| Output reuse: less | 512 × 3, float64 | 770.0 | 420.0 | 1.83× faster |
| Output reuse: greater | 512 × 3, float64 | 770.0 | 420.0 | 1.83× faster |
| less | 3 elements | 271.2 | 147.7 | 1.84× faster |
| log10 | 3 elements | 266.0 | 144.5 | 1.84× faster |
| arange | 1,024 elements | 490.9 | 266.6 | 1.84× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,900.0 | 1.84× faster |
| integer equal | 3 elements, int64 | 266.2 | 144.3 | 1.84× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| sqrt out | 8 elements | 240.0 | 130.0 | 1.85× faster |
| greater | 3 elements | 273.1 | 147.9 | 1.85× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,060.0 | 1,115.0 | 1.85× faster |
| divmod | 1,024 elements | 7,928.1 | 4,290.6 | 1.85× faster |
| tan | 1,024 elements | 3,920.6 | 2,119.3 | 1.85× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 2,000.0 | 1.85× faster |
| Arguments: bincount weights | 8 elements | 370.0 | 200.0 | 1.85× faster |
| bitwise and | 3 elements | 263.8 | 142.5 | 1.85× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,350.0 | 1.85× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,970.0 | 8,620.0 | 1.85× faster |
| copysign | 1,024 elements | 724.5 | 391.0 | 1.85× faster |
| empty like | 1,024 elements | 228.0 | 123.0 | 1.85× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 650.0 | 350.0 | 1.86× faster |
| unique: return counts | 512 elements | 7,540.0 | 4,060.0 | 1.86× faster |
| Output reuse: sign | 8 × 3, float64 | 260.0 | 140.0 | 1.86× faster |
| Output reuse: less equal | 512 × 3, float64 | 780.0 | 420.0 | 1.86× faster |
| integer not equal | 3 elements, int64 | 278.2 | 149.7 | 1.86× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 14,500.0 | 7,800.0 | 1.86× faster |
| integer pow | 3 elements, int64 | 267.8 | 143.9 | 1.86× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 6,500.0 | 1.86× faster |
| degrees | 3 elements | 240.7 | 129.3 | 1.86× faster |
| nanmin | 1,024 elements, finite/NaN | 1,726.5 | 926.5 | 1.86× faster |
| Array method: copy | 1,024 elements | 354.7 | 189.9 | 1.87× faster |
| Arguments: take wrap | 8 × 3, float64 | 730.0 | 390.0 | 1.87× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 400.0 | 1.88× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 400.0 | 1.88× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 400.0 | 1.88× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 750.0 | 400.0 | 1.88× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,000.0 | 1,600.0 | 1.88× faster |
| unique | 1,024 elements | 12,361.0 | 6,574.1 | 1.88× faster |
| signbit | 3 elements | 253.0 | 134.5 | 1.88× faster |
| not equal | 1,024 elements | 608.2 | 323.1 | 1.88× faster |
| full | 1,024 elements | 680.5 | 361.0 | 1.89× faster |
| signbit | 1,024 elements | 398.0 | 211.0 | 1.89× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 900.0 | 1.89× faster |
| Output reuse: arccos | 8 × 3, float64 | 340.0 | 180.0 | 1.89× faster |
| Arguments: searchsorted right | 512 elements | 700.0 | 370.0 | 1.89× faster |
| sin out | 512 elements | 2,725.0 | 1,440.0 | 1.89× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,650.0 | 1,400.0 | 1.89× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,650.0 | 1,400.0 | 1.89× faster |
| not equal | 3 elements | 271.2 | 142.8 | 1.90× faster |
| Arguments: sort descending | 512 × 3, float64 | 8,340.0 | 4,390.0 | 1.90× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 950.0 | 500.0 | 1.90× faster |
| isfinite | 3 elements | 249.0 | 131.0 | 1.90× faster |
| operator.divmod | 3 elements | 605.6 | 318.4 | 1.90× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,800.0 | 6,200.0 | 1.90× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 400.0 | 210.0 | 1.90× faster |
| integer greater equal | 3 elements, int64 | 279.3 | 146.6 | 1.91× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,050.0 | 1,600.0 | 1.91× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,250.0 | 5,900.0 | 1.91× faster |
| bitwise and | 1,024 elements | 506.7 | 265.7 | 1.91× faster |
| integer mod | 3 elements, int64 | 275.1 | 144.2 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| deg2rad | 3 elements | 253.2 | 132.5 | 1.91× faster |
| radians | 3 elements | 241.1 | 126.0 | 1.91× faster |
| 2D vector component-wise division | pre-existing rows | 271.2 | 141.7 | 1.91× faster |
| integer less | 3 elements, int64 | 280.3 | 146.4 | 1.91× faster |
| nanmax | 1,024 elements, finite/NaN | 1,776.0 | 927.0 | 1.92× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,450.0 | 1,800.0 | 1.92× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| concatenate | 1,024 elements | 916.5 | 477.5 | 1.92× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| Output reuse: abs | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| Output reuse: negative | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,560.0 | 810.0 | 1.93× faster |
| Array method: flatten | 1,024 elements | 348.9 | 181.1 | 1.93× faster |
| diagonal | 32 × 32 | 556.0 | 288.5 | 1.93× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| arange | 3 elements | 268.7 | 139.0 | 1.93× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,600.0 | 6,000.0 | 1.93× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 580.0 | 300.0 | 1.93× faster |
| rad2deg | 3 elements | 250.3 | 129.4 | 1.93× faster |
| right shift | 3 elements | 275.9 | 142.4 | 1.94× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,100.0 | 1,600.0 | 1.94× faster |
| left shift | 3 elements | 262.5 | 135.4 | 1.94× faster |
| bitwise xor | 1,024 elements | 507.8 | 261.9 | 1.94× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,900.0 | 5,100.0 | 1.94× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,900.0 | 5,100.0 | 1.94× faster |
| integer multiply | 1,024 elements, int64 | 828.5 | 426.6 | 1.94× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,100.0 | 5,200.0 | 1.94× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 1,800.0 | 1.94× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,800.0 | 1.94× faster |
| arctan2 | 1,024 elements | 8,685.5 | 4,461.5 | 1.95× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 1,900.0 | 1.95× faster |
| integer operator.power | 3 elements, int64 | 258.7 | 132.7 | 1.95× faster |
| isscalar | 1,024 elements | 433.0 | 222.0 | 1.95× faster |
| isscalar | 3 elements | 436.0 | 223.5 | 1.95× faster |
| Output reuse: greater equal | 512 × 3, float64 | 820.0 | 420.0 | 1.95× faster |
| bitwise or | 3 elements | 278.7 | 142.5 | 1.96× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,370.0 | 17,045.0 | 1.96× faster |
| integer remainder | 3 elements, int64 | 268.9 | 137.2 | 1.96× faster |
| equal | 3 elements | 289.5 | 147.7 | 1.96× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,550.0 | 1,300.0 | 1.96× faster |
| integer less equal | 3 elements, int64 | 274.6 | 139.8 | 1.96× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,500.0 | 2,800.0 | 1.96× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,500.0 | 2,800.0 | 1.96× faster |
| rint | 1,024 elements | 443.0 | 225.5 | 1.96× faster |
| integer add | 3 elements, int64 | 265.7 | 135.2 | 1.97× faster |
| greater equal | 3 elements | 278.1 | 141.5 | 1.97× faster |
| bitwise xor | 3 elements | 266.3 | 134.8 | 1.98× faster |
| squeeze | 1 × 16 × 64 | 242.5 | 122.5 | 1.98× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 33,775.0 | 17,000.0 | 1.99× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,350.0 | 5,710.0 | 1.99× faster |
| logical and | 1,024 elements | 1,073.2 | 538.7 | 1.99× faster |
| isnan | 3 elements | 264.0 | 132.5 | 1.99× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 489.0 | 245.4 | 1.99× faster |
| log10 | 1,024 elements | 4,712.0 | 2,360.0 | 2.00× faster |
| operator.floordiv | 3 elements | 260.0 | 130.1 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 600.0 | 300.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,400.0 | 2,700.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,400.0 | 2,700.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 350.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 350.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 350.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 350.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 350.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 350.0 | 2.00× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 500.0 | 250.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 500.0 | 250.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 500.0 | 250.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 500.0 | 250.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,750.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 300.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 500.0 | 2.00× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 500.0 | 250.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 400.0 | 200.0 | 2.00× faster |
| in-place floor divide | 3 elements | 600.0 | 300.0 | 2.00× faster |
| in-place left shift | 1,024 elements | 800.0 | 400.0 | 2.00× faster |
| in-place right shift | 1,024 elements | 800.0 | 400.0 | 2.00× faster |
| Output reuse: fabs | 8 × 3, float64 | 270.0 | 135.0 | 2.00× faster |
| Output reuse: concatenate | 8 × 3, float64 | 580.0 | 290.0 | 2.00× faster |
| Output reuse: copysign | 512 × 3, float64 | 960.0 | 480.0 | 2.00× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 513.7 | 256.7 | 2.00× faster |
| operator.xor | 1,024 elements | 519.1 | 258.8 | 2.01× faster |
| integer subtract | 3 elements, int64 | 278.0 | 138.3 | 2.01× faster |
| logical and | 3 elements | 268.8 | 133.4 | 2.01× faster |
| atleast 2d | 1,024 elements | 389.0 | 193.0 | 2.02× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,290.0 | 640.0 | 2.02× faster |
| integer power | 3 elements, int64 | 275.8 | 136.5 | 2.02× faster |
| Output reuse: hypot | 8 × 3, float64 | 445.0 | 220.0 | 2.02× faster |
| atleast 2d | 3 elements | 390.5 | 193.0 | 2.02× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,530.0 | 1,250.0 | 2.02× faster |
| integer pow | 1,024 elements, int64 | 1,315.5 | 649.8 | 2.02× faster |
| logical xor | 3 elements | 282.1 | 139.2 | 2.03× faster |
| integer greater | 3 elements, int64 | 286.9 | 141.4 | 2.03× faster |
| floor divide | 1,024 elements | 7,541.4 | 3,716.0 | 2.03× faster |
| less | 1,024 elements | 601.9 | 296.3 | 2.03× faster |
| Output reuse: log10 | 512 × 3, float64 | 6,830.0 | 3,360.0 | 2.03× faster |
| Array protocol: pickle | 3 int64 elements | 3,197.2 | 1,570.8 | 2.04× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,650.0 | 1,300.0 | 2.04× faster |
| less equal | 3 elements | 285.2 | 139.9 | 2.04× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,400.0 | 5,100.0 | 2.04× faster |
| Output reuse: divmod | 512 × 3, float64 | 12,790.0 | 6,250.0 | 2.05× faster |
| logical or | 3 elements | 282.3 | 137.8 | 2.05× faster |
| Array method: min | 1,024 elements | 515.3 | 251.5 | 2.05× faster |
| array split | 1,024 elements | 3,928.0 | 1,914.0 | 2.05× faster |
| Output reuse: add | 8 × 3, float64 | 390.0 | 190.0 | 2.05× faster |
| repeat | 1,024 elements | 1,695.5 | 824.5 | 2.06× faster |
| integer operator.equal | 3 elements, int64 | 270.3 | 131.3 | 2.06× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,300.0 | 5,000.0 | 2.06× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,200.0 | 4,950.0 | 2.06× faster |
| integer operator.subtract | 1,024 elements, int64 | 490.4 | 237.9 | 2.06× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 330.0 | 160.0 | 2.06× faster |
| integer operator.power | 1,024 elements, int64 | 1,309.0 | 634.6 | 2.06× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,200.0 | 3,000.0 | 2.07× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 1,500.0 | 2.07× faster |
| round.decimals | 3 elements | 1,576.0 | 759.5 | 2.08× faster |
| isinf | 3 elements | 271.0 | 130.5 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,300.0 | 2.08× faster |
| Output reuse: fmax | 512 × 3, float64 | 810.0 | 390.0 | 2.08× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,700.0 | 5,150.0 | 2.08× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,190.0 | 3,940.0 | 2.08× faster |
| linspace: dtype=float64 | 512 samples | 3,310.0 | 1,590.0 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| Arguments: astype dtype | 8 × 3, float64 | 250.0 | 120.0 | 2.08× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,960.0 | 940.0 | 2.09× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,380.0 | 1,620.0 | 2.09× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,550.0 | 1,700.0 | 2.09× faster |
| full like | 1,024 elements | 842.0 | 403.0 | 2.09× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,100.0 | 2.09× faster |
| Array method: max | 1,024 elements | 511.5 | 244.6 | 2.09× faster |
| integer operator.bitwise or | 3 elements, int64 | 261.0 | 124.7 | 2.09× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 253.4 | 121.0 | 2.09× faster |
| integer subtract | 1,024 elements, int64 | 523.6 | 249.9 | 2.10× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 820.0 | 390.0 | 2.10× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 820.0 | 390.0 | 2.10× faster |
| Output reuse: fmin | 512 × 3, float64 | 820.0 | 390.0 | 2.10× faster |
| result type | 1,024 elements | 147.5 | 70.1 | 2.10× faster |
| operator.xor | 3 elements | 263.5 | 125.2 | 2.10× faster |
| ceil | 3 elements | 243.8 | 115.5 | 2.11× faster |
| integer operator.bitwise and | 3 elements, int64 | 262.8 | 124.5 | 2.11× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,720.0 | 1,760.0 | 2.11× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,500.0 | 2,600.0 | 2.12× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,500.0 | 2,600.0 | 2.12× faster |
| Output reuse: add | 512 × 3, float64 | 635.0 | 300.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,700.0 | 2.12× faster |
| integer operator.greater equal | 3 elements, int64 | 277.4 | 130.9 | 2.12× faster |
| integer operator.less equal | 3 elements, int64 | 269.1 | 126.8 | 2.12× faster |
| less equal | 1,024 elements | 603.4 | 284.1 | 2.12× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 1,600.0 | 2.12× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 800.0 | 2.12× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,600.0 | 2.12× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 850.0 | 400.0 | 2.12× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,600.0 | 2.12× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 850.0 | 400.0 | 2.12× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 850.0 | 400.0 | 2.12× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,400.0 | 1,600.0 | 2.12× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 850.0 | 400.0 | 2.12× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 340.0 | 160.0 | 2.12× faster |
| integer power | 1,024 elements, int64 | 1,384.5 | 650.4 | 2.13× faster |
| operator.right shift | 3 elements | 266.5 | 125.0 | 2.13× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,300.0 | 5,300.0 | 2.13× faster |
| ones like | 1,024 elements | 955.5 | 448.0 | 2.13× faster |
| integer operator.less | 3 elements, int64 | 276.0 | 129.3 | 2.13× faster |
| integer divmod | 3 elements, int64 | 611.9 | 286.6 | 2.14× faster |
| around.decimals | 3 elements | 1,581.5 | 740.5 | 2.14× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,350.0 | 1,100.0 | 2.14× faster |
| normalize | 1,024 elements | 1,930.4 | 902.6 | 2.14× faster |
| Output reuse: multiply | 8 × 3, float64 | 385.0 | 180.0 | 2.14× faster |
| arctan2 | 3 elements | 284.3 | 132.8 | 2.14× faster |
| greater equal | 1,024 elements | 606.1 | 283.0 | 2.14× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,400.0 | 2.14× faster |
| split | 3 elements | 3,776.5 | 1,761.0 | 2.14× faster |
| hypot | 3 elements | 280.1 | 130.5 | 2.15× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,350.0 | 2.15× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 11,400.0 | 5,300.0 | 2.15× faster |
| shape | 1,024 elements | 171.0 | 79.5 | 2.15× faster |
| shape | 3 elements | 170.0 | 79.0 | 2.15× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,600.0 | 2,600.0 | 2.15× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 560.0 | 260.0 | 2.15× faster |
| greater | 1,024 elements | 637.7 | 295.9 | 2.16× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 995.0 | 460.0 | 2.16× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 650.0 | 300.0 | 2.17× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 650.0 | 300.0 | 2.17× faster |
| Output reuse: subtract | 8 × 3, float64 | 390.0 | 180.0 | 2.17× faster |
| Output reuse: divide | 8 × 3, float64 | 390.0 | 180.0 | 2.17× faster |
| integer multiply | 3 elements, int64 | 303.8 | 140.1 | 2.17× faster |
| split | 1,024 elements | 4,335.0 | 1,999.0 | 2.17× faster |
| floor | 3 elements | 251.3 | 115.7 | 2.17× faster |
| Output reuse: subtract | 512 × 3, float64 | 630.0 | 290.0 | 2.17× faster |
| Output reuse: multiply | 512 × 3, float64 | 630.0 | 290.0 | 2.17× faster |
| where(condition): 1d | 512 elements | 1,240.0 | 570.0 | 2.18× faster |
| sinh | 1,024 elements | 5,117.5 | 2,351.5 | 2.18× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,440.0 | 1,120.0 | 2.18× faster |
| Output reuse: floor divide | 512 × 3, float64 | 12,510.0 | 5,740.0 | 2.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,600.0 | 1,650.0 | 2.18× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,400.0 | 1,100.0 | 2.18× faster |
| integer operator.subtract | 3 elements, int64 | 268.2 | 122.7 | 2.19× faster |
| integer operator.greater | 3 elements, int64 | 287.9 | 131.2 | 2.19× faster |
| integer operator.remainder | 3 elements, int64 | 279.3 | 127.1 | 2.20× faster |
| integer operator.not equal | 3 elements, int64 | 273.7 | 124.5 | 2.20× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,000.0 | 2.20× faster |
| integer operator.multiply | 3 elements, int64 | 266.1 | 120.7 | 2.20× faster |
| copy | 1,024 elements | 522.5 | 237.0 | 2.20× faster |
| result type | 3 elements | 147.1 | 66.6 | 2.21× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 14,800.0 | 6,700.0 | 2.21× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,400.0 | 2.21× faster |
| Output reuse: round | 8 × 3, float64 | 620.0 | 280.0 | 2.21× faster |
| tan | 3 elements | 248.2 | 112.0 | 2.22× faster |
| array split | 3 elements | 3,368.5 | 1,516.5 | 2.22× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,000.0 | 900.0 | 2.22× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,000.0 | 900.0 | 2.22× faster |
| bitwise invert | 3 elements | 243.0 | 109.0 | 2.23× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,400.0 | 6,900.0 | 2.23× faster |
| linalg.norm | 1,024 elements | 1,234.3 | 552.3 | 2.23× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,800.0 | 1,700.0 | 2.24× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 15,000.0 | 6,700.0 | 2.24× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 560.0 | 250.0 | 2.24× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,010.0 | 450.0 | 2.24× faster |
| equal | 1,024 elements | 638.8 | 284.4 | 2.25× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 400.0 | 2.25× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 3,150.0 | 1,400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 900.0 | 400.0 | 2.25× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,200.0 | 2.25× faster |
| transpose | 16 × 64 | 278.0 | 123.0 | 2.26× faster |
| copy | 3 elements | 345.0 | 152.5 | 2.26× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,300.0 | 1,900.0 | 2.26× faster |
| Output reuse: remainder | 8 × 3, float64 | 600.0 | 265.0 | 2.26× faster |
| integer operator.add | 3 elements, int64 | 261.2 | 115.2 | 2.27× faster |
| transpose | 1 × 3 | 282.5 | 124.5 | 2.27× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,900.0 | 2,600.0 | 2.27× faster |
| Output reuse: sinh | 512 × 3, float64 | 7,150.0 | 3,150.0 | 2.27× faster |
| logical not | 3 elements | 248.4 | 109.4 | 2.27× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,000.0 | 6,600.0 | 2.27× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,100.0 | 2.27× faster |
| integer operator.positive | 1,024 elements, int64 | 434.0 | 190.7 | 2.28× faster |
| operator.left shift | 3 elements | 285.2 | 125.1 | 2.28× faster |
| bool | scalar 1,024 | 174.5 | 76.5 | 2.28× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,400.0 | 2,800.0 | 2.29× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 700.0 | 2.29× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 350.0 | 2.29× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,030.0 | 450.0 | 2.29× faster |
| sin | 1,024 elements | 4,135.6 | 1,804.0 | 2.29× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,900.0 | 1,700.0 | 2.29× faster |
| Output reuse: fmax | 8 × 3, float64 | 390.0 | 170.0 | 2.29× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| cos | 3 elements | 246.1 | 106.6 | 2.31× faster |
| minimum | 3 elements | 270.9 | 117.3 | 2.31× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,850.0 | 2,100.0 | 2.31× faster |
| maximum | 3 elements | 271.6 | 117.1 | 2.32× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 300.5 | 129.5 | 2.32× faster |
| Output reuse: maximum | 8 × 3, float64 | 395.0 | 170.0 | 2.32× faster |
| Output reuse: minimum | 8 × 3, float64 | 395.0 | 170.0 | 2.32× faster |
| bitwise not | 3 elements | 254.6 | 109.5 | 2.33× faster |
| sin | 3 elements | 255.8 | 109.8 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 700.0 | 300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 700.0 | 300.0 | 2.33× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,900.0 | 2,100.0 | 2.33× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,050.0 | 450.0 | 2.33× faster |
| arccos | 3 elements | 250.7 | 107.1 | 2.34× faster |
| invert | 3 elements | 243.0 | 103.5 | 2.35× faster |
| integer operator.multiply | 1,024 elements, int64 | 827.1 | 352.2 | 2.35× faster |
| linspace: retstep=True | 512 samples | 3,130.0 | 1,330.0 | 2.35× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,300.0 | 6,500.0 | 2.35× faster |
| unravel index | 3 elements | 498.0 | 211.5 | 2.35× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,320.0 | 560.0 | 2.36× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,250.0 | 1,800.0 | 2.36× faster |
| integer negative | 3 elements, int64 | 250.8 | 106.2 | 2.36× faster |
| bool | scalar 3 | 182.0 | 77.0 | 2.36× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,400.0 | 6,500.0 | 2.37× faster |
| Array method: all | 1,024 elements | 1,204.5 | 508.3 | 2.37× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,350.0 | 2.37× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 14,950.0 | 6,300.0 | 2.37× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 950.0 | 400.0 | 2.38× faster |
| indices | 32 × 32 | 2,508.5 | 1,054.0 | 2.38× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,170.0 | 1,330.0 | 2.38× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,400.0 | 6,450.0 | 2.39× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,540.0 | 5,250.0 | 2.39× faster |
| Arguments: interp period | 512 elements | 11,280.0 | 4,720.0 | 2.39× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,800.0 | 6,600.0 | 2.39× faster |
| count nonzero | 3 elements | 223.0 | 93.0 | 2.40× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,850.0 | 6,600.0 | 2.40× faster |
| sqrt | 3 elements | 239.1 | 99.4 | 2.41× faster |
| Output reuse: sum | 512 × 3, float64 | 4,050.0 | 1,680.0 | 2.41× faster |
| linspace: dtype=bool | 512 samples | 3,740.0 | 1,550.0 | 2.41× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,400.0 | 2,650.0 | 2.42× faster |
| integer positive | 1,024 elements, int64 | 455.4 | 188.2 | 2.42× faster |
| frombuffer.offset | 1,024 elements | 335.5 | 138.5 | 2.42× faster |
| integer absolute | 3 elements, int64 | 243.0 | 100.3 | 2.42× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 3,150.0 | 1,300.0 | 2.42× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,150.0 | 1,300.0 | 2.42× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 400.0 | 165.0 | 2.42× faster |
| positive | 3 elements | 245.1 | 101.1 | 2.42× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 700.0 | 2.43× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,700.0 | 700.0 | 2.43× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 700.0 | 2.43× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 850.0 | 350.0 | 2.43× faster |
| Output reuse: fmin | 8 × 3, float64 | 390.0 | 160.0 | 2.44× faster |
| Arguments: index range | 512 × 3, float64 | 17,100.0 | 7,000.0 | 2.44× faster |
| isclose | 1,024 elements | 10,524.0 | 4,306.5 | 2.44× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| linspace: dtype=int64 | 512 samples | 4,090.0 | 1,670.0 | 2.45× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,100.0 | 2.45× faster |
| Arguments: tobytes order | 8 × 3, float64 | 270.0 | 110.0 | 2.45× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,600.0 | 650.0 | 2.46× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| arcsinh | 1,024 elements | 6,808.5 | 2,762.0 | 2.47× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 1,500.0 | 2.47× faster |
| frombuffer.offset | 3 elements | 324.5 | 131.5 | 2.47× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,300.0 | 6,200.0 | 2.47× faster |
| 2D vector unary plus | pre-existing rows | 242.5 | 98.2 | 2.47× faster |
| remainder | 1,024 elements | 7,753.7 | 3,136.7 | 2.47× faster |
| integer minimum | 3 elements, int64 | 266.7 | 107.7 | 2.48× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 670.0 | 270.0 | 2.48× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 9,810.0 | 3,950.0 | 2.48× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,700.0 | 6,300.0 | 2.49× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,600.0 | 6,250.0 | 2.50× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,500.0 | 1,400.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,100.0 | 440.0 | 2.50× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,000.0 | 800.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 400.0 | 2.50× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 400.0 | 160.0 | 2.50× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,325.0 | 930.0 | 2.50× faster |
| Output reuse: copysign | 8 × 3, float64 | 400.0 | 160.0 | 2.50× faster |
| fliplr | 3 elements | 264.0 | 105.5 | 2.50× faster |
| fliplr | 1,024 elements | 264.0 | 105.5 | 2.50× faster |
| arccos | 1,024 elements | 4,815.4 | 1,922.4 | 2.50× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,280.0 | 2,900.0 | 2.51× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,350.0 | 6,100.0 | 2.52× faster |
| Array method: max | 3 elements | 385.8 | 153.1 | 2.52× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 16,150.0 | 6,400.0 | 2.52× faster |
| integer abs | 3 elements, int64 | 256.3 | 101.5 | 2.53× faster |
| Array protocol: iter | 1,024 int64 elements | 19,333.0 | 7,651.1 | 2.53× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 380.0 | 150.0 | 2.53× faster |
| column stack | 1,024 elements | 2,320.5 | 914.5 | 2.54× faster |
| take | 1,024 elements | 2,452.0 | 963.5 | 2.54× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,685.0 | 7,730.4 | 2.55× faster |
| Output reuse: vecdot | 8 × 3, float64 | 815.0 | 320.0 | 2.55× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,550.0 | 1,000.0 | 2.55× faster |
| sign | 3 elements | 256.9 | 100.7 | 2.55× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 16,100.0 | 6,300.0 | 2.56× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 900.0 | 2.56× faster |
| Array method: min | 3 elements | 402.6 | 157.4 | 2.56× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 16,650.0 | 6,500.0 | 2.56× faster |
| integer maximum | 3 elements, int64 | 275.0 | 107.0 | 2.57× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 700.0 | 2.57× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| 2D vector addition | indexed row, tuple as right operand | 513.8 | 199.2 | 2.58× faster |
| int64 | scalar 1,024 | 204.0 | 79.0 | 2.58× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,500.0 | 1,350.0 | 2.59× faster |
| int64 | scalar 3 | 204.0 | 78.5 | 2.60× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,600.0 | 1,000.0 | 2.60× faster |
| logical or | 1,024 elements | 1,027.1 | 394.7 | 2.60× faster |
| abs | 3 elements | 250.2 | 95.9 | 2.61× faster |
| absolute | 3 elements | 250.6 | 95.9 | 2.61× faster |
| intp | scalar 1,024 | 205.5 | 78.5 | 2.62× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,860.0 | 710.0 | 2.62× faster |
| logical xor | 1,024 elements | 977.4 | 372.6 | 2.62× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,050.0 | 400.0 | 2.62× faster |
| intp | scalar 3 | 207.5 | 79.0 | 2.63× faster |
| 2D vector absolute value | pre-existing rows | 262.6 | 99.7 | 2.63× faster |
| integer operator.absolute | 3 elements, int64 | 253.4 | 96.2 | 2.63× faster |
| Array method: prod | 3 elements | 432.0 | 164.0 | 2.63× faster |
| 3D vector unary plus | pre-existing rows | 247.6 | 93.6 | 2.65× faster |
| nonzero | 3 elements | 409.0 | 154.0 | 2.66× faster |
| where | 1,024 elements | 1,187.9 | 447.2 | 2.66× faster |
| integer operator.invert | 3 elements, int64 | 248.5 | 93.4 | 2.66× faster |
| mod | 1,024 elements | 7,896.1 | 2,961.7 | 2.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 800.0 | 300.0 | 2.67× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 800.0 | 300.0 | 2.67× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 800.0 | 300.0 | 2.67× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 800.0 | 300.0 | 2.67× faster |
| in-place power | 1,024 elements | 800.0 | 300.0 | 2.67× faster |
| in-place bitwise xor | 1,024 elements | 800.0 | 300.0 | 2.67× faster |
| Output reuse: less | 8 × 3, float64 | 400.0 | 150.0 | 2.67× faster |
| Output reuse: greater | 8 × 3, float64 | 400.0 | 150.0 | 2.67× faster |
| Output reuse: greater equal | 8 × 3, float64 | 400.0 | 150.0 | 2.67× faster |
| integer true divide | 1,024 elements, int64 | 1,768.7 | 663.2 | 2.67× faster |
| reshape | 1,024 elements | 454.0 | 170.0 | 2.67× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 504.5 | 188.7 | 2.67× faster |
| 3D vector addition | indexed row, tuple as right operand | 526.7 | 197.0 | 2.67× faster |
| integer divide | 1,024 elements, int64 | 1,780.1 | 664.1 | 2.68× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,050.0 | 390.0 | 2.69× faster |
| Arguments: tobytes order | 512 × 3, float64 | 970.0 | 360.0 | 2.69× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 17,000.0 | 6,300.0 | 2.70× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,100.0 | 4,100.0 | 2.71× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| Output reuse: clip | 8 × 3, float64 | 1,250.0 | 460.0 | 2.72× faster |
| 3D vector absolute value | pre-existing rows | 263.5 | 96.7 | 2.72× faster |
| integer operator.positive | 3 elements, int64 | 256.2 | 94.0 | 2.73× faster |
| Output reuse: equal | 8 × 3, float64 | 410.0 | 150.0 | 2.73× faster |
| Output reuse: not equal | 8 × 3, float64 | 410.0 | 150.0 | 2.73× faster |
| Output reuse: less equal | 8 × 3, float64 | 410.0 | 150.0 | 2.73× faster |
| integer operator.negative | 3 elements, int64 | 256.8 | 93.8 | 2.74× faster |
| negative | 3 elements | 256.7 | 93.6 | 2.74× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,220.0 | 4,815.0 | 2.75× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,100.0 | 400.0 | 2.75× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,100.0 | 400.0 | 2.75× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,100.0 | 400.0 | 2.75× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,100.0 | 400.0 | 2.75× faster |
| in-place bitwise and | 3 elements | 550.0 | 200.0 | 2.75× faster |
| array equiv | 3 elements | 1,082.0 | 393.0 | 2.75× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,480.0 | 4,530.0 | 2.75× faster |
| Array method: any | 3 elements | 766.0 | 278.0 | 2.76× faster |
| diag | 32 elements | 986.5 | 358.0 | 2.76× faster |
| 2D vector addition | indexed row, tuple as left operand | 526.4 | 190.8 | 2.76× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,200.0 | 4,050.0 | 2.77× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 509.0 | 184.0 | 2.77× faster |
| divmod | 3 elements | 585.0 | 211.4 | 2.77× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 720.0 | 260.0 | 2.77× faster |
| squared distance | 1,024 elements | 1,399.6 | 503.2 | 2.78× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| sort | 1,024 elements, non-monotonic, repeated | 11,397.5 | 4,087.0 | 2.79× faster |
| 3D vector addition | indexed row, tuple as left operand | 538.8 | 193.1 | 2.79× faster |
| allclose | 1,024 elements | 11,794.0 | 4,225.5 | 2.79× faster |
| linspace: endpoint=False | 512 samples | 2,875.0 | 1,030.0 | 2.79× faster |
| array equiv | 1,024 elements | 1,488.0 | 532.0 | 2.80× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,200.0 | 1,500.0 | 2.80× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,200.0 | 1,500.0 | 2.80× faster |
| Arguments: index range | 8 × 3, float64 | 1,235.0 | 440.0 | 2.81× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,719.7 | 612.5 | 2.81× faster |
| unravel index | 1,024 elements | 1,941.0 | 690.5 | 2.81× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,700.0 | 3,800.0 | 2.82× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,700.0 | 3,800.0 | 2.82× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 516.7 | 183.4 | 2.82× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 519.6 | 184.4 | 2.82× faster |
| Array method: astype | 1,024 elements | 634.3 | 224.8 | 2.82× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,800.0 | 1,700.0 | 2.82× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,400.0 | 1,200.0 | 2.83× faster |
| where(condition): 2d | 512 × 2 | 4,505.0 | 1,590.0 | 2.83× faster |
| in-place mod | 1,024 elements | 1,700.0 | 600.0 | 2.83× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 538.4 | 190.0 | 2.83× faster |
| Output reuse: var | 512 × 3, float64 | 13,155.0 | 4,640.0 | 2.84× faster |
| eye | 32 × 32 | 1,022.0 | 359.5 | 2.84× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,300.0 | 2.85× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,000.0 | 350.0 | 2.86× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,000.0 | 2,100.0 | 2.86× faster |
| array equal | 3 elements | 915.5 | 320.0 | 2.86× faster |
| matmul | 1,024 elements | 928.7 | 324.2 | 2.86× faster |
| diag | 3 elements | 748.0 | 261.0 | 2.87× faster |
| array equal | 1,024 elements | 1,335.0 | 464.0 | 2.88× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,900.0 | 2,050.0 | 2.88× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,900.0 | 1,700.0 | 2.88× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 534.9 | 185.5 | 2.88× faster |
| reshape | 3 elements | 450.5 | 156.0 | 2.89× faster |
| 3D vector negation | pre-existing rows | 251.0 | 86.8 | 2.89× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,130.0 | 390.0 | 2.90× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 435.0 | 150.0 | 2.90× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 542.4 | 186.5 | 2.91× faster |
| eye | 2 × 2 | 733.0 | 251.5 | 2.91× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,750.0 | 600.0 | 2.92× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,050.0 | 360.0 | 2.92× faster |
| 2D vector negation | pre-existing rows | 249.5 | 85.5 | 2.92× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| Output reuse: positive | 512 × 3, float64 | 790.0 | 270.0 | 2.93× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,640.0 | 560.0 | 2.93× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 522.8 | 178.2 | 2.93× faster |
| outer | 1,024 elements | 7,236.0 | 2,466.0 | 2.93× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,260.0 | 770.0 | 2.94× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 515.6 | 175.5 | 2.94× faster |
| column stack | 3 elements | 1,273.0 | 432.5 | 2.94× faster |
| Arguments: var correction | 512 × 3, float64 | 13,295.0 | 4,500.0 | 2.95× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,500.0 | 2,200.0 | 2.95× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,500.0 | 2,200.0 | 2.95× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,280.0 | 770.0 | 2.96× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,010.0 | 1,350.0 | 2.97× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,375.0 | 4,500.0 | 2.97× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 267.5 | 90.0 | 2.97× faster |
| clip | 1,024 elements | 2,039.0 | 683.7 | 2.98× faster |
| sort | 3 elements, non-monotonic | 591.0 | 198.0 | 2.98× faster |
| variable-count repeat | 8 elements, float64, contiguous | 900.0 | 300.0 | 3.00× faster |
| variable-count repeat | 8 elements, int64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 500.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 500.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,000.0 | 2,000.0 | 3.00× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,830.0 | 610.0 | 3.00× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 750.0 | 250.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 800.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 200.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 600.0 | 200.0 | 3.00× faster |
| in-place power | 3 elements | 300.0 | 100.0 | 3.00× faster |
| in-place bitwise or | 3 elements | 600.0 | 200.0 | 3.00× faster |
| in-place right shift | 3 elements | 600.0 | 200.0 | 3.00× faster |
| random.rand | 3 elements | 418.5 | 139.5 | 3.00× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,350.0 | 780.0 | 3.01× faster |
| Array method: sum | 1,024 elements | 626.9 | 207.5 | 3.02× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,050.0 | 2,000.0 | 3.02× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 576.1 | 190.3 | 3.03× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,850.0 | 610.0 | 3.03× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,700.0 | 2,200.0 | 3.05× faster |
| Output reuse: std | 512 × 3, float64 | 13,680.0 | 4,490.0 | 3.05× faster |
| broadcast arrays | 1,024 elements | 879.0 | 288.5 | 3.05× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,100.0 | 2,000.0 | 3.05× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,800.0 | 1,900.0 | 3.05× faster |
| trace | 32 × 32 | 717.5 | 235.0 | 3.05× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,530.0 | 500.0 | 3.06× faster |
| vstack | 3 elements | 1,348.0 | 440.0 | 3.06× faster |
| isneginf | 1,024 elements | 1,269.5 | 414.0 | 3.07× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,150.0 | 700.0 | 3.07× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,450.0 | 2,100.0 | 3.07× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,450.0 | 2,100.0 | 3.07× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 578.1 | 188.0 | 3.08× faster |
| diff | 1,024 elements | 1,548.0 | 502.0 | 3.08× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,265.0 | 410.0 | 3.09× faster |
| Arguments: reshape copy | 8 × 3, float64 | 710.0 | 230.0 | 3.09× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 3,400.0 | 1,100.0 | 3.09× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 990.0 | 320.0 | 3.09× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,550.0 | 500.0 | 3.10× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,200.0 | 2,000.0 | 3.10× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,200.0 | 2,000.0 | 3.10× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 549.8 | 177.2 | 3.10× faster |
| operator.matmul | 1,024 elements | 946.5 | 304.5 | 3.11× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,650.0 | 530.0 | 3.11× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,640.0 | 1,490.0 | 3.11× faster |
| 2D vector subtraction | existing row, tuple as left operand | 447.5 | 143.7 | 3.11× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,940.0 | 4,470.0 | 3.12× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,550.0 | 2,100.0 | 3.12× faster |
| 3D vector subtraction | existing row, tuple as left operand | 452.6 | 145.1 | 3.12× faster |
| random.rand | 1,024 elements | 4,039.0 | 1,292.0 | 3.13× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,700.0 | 1,500.0 | 3.13× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,900.0 | 2,200.0 | 3.14× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,570.0 | 500.0 | 3.14× faster |
| vstack | 1,024 elements | 2,055.5 | 654.0 | 3.14× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,100.0 | 1,300.0 | 3.15× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,100.0 | 1,300.0 | 3.15× faster |
| Arguments: take clip | 512 × 3, float64 | 3,690.0 | 1,170.0 | 3.15× faster |
| 2D vector addition | existing row, tuple as right operand | 428.9 | 135.8 | 3.16× faster |
| trace | 1 × 3 | 700.0 | 221.5 | 3.16× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 950.0 | 300.0 | 3.17× faster |
| diff | 3 elements | 1,255.5 | 396.0 | 3.17× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 431.9 | 136.2 | 3.17× faster |
| Arguments: index tuple | 512 × 3, float64 | 920.0 | 290.0 | 3.17× faster |
| 3D vector addition | existing row, tuple as left operand | 452.7 | 142.6 | 3.17× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,355.0 | 740.0 | 3.18× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,050.0 | 1,900.0 | 3.18× faster |
| Output reuse: stack | 8 × 3, float64 | 1,595.0 | 500.0 | 3.19× faster |
| Arguments: std correction | 512 × 3, float64 | 13,835.0 | 4,330.0 | 3.20× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,600.0 | 500.0 | 3.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 800.0 | 250.0 | 3.20× faster |
| Arguments: searchsorted right | 8 elements | 640.0 | 200.0 | 3.20× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,890.0 | 590.0 | 3.20× faster |
| Arguments: index tuple | 8 × 3, float64 | 930.0 | 290.0 | 3.21× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,900.0 | 2,150.0 | 3.21× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 900.0 | 3.22× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 900.0 | 3.22× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,850.0 | 1,500.0 | 3.23× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,405.0 | 1,360.0 | 3.24× faster |
| matmul | 3 elements | 526.3 | 162.2 | 3.24× faster |
| Array protocol: iter | 3 int64 elements | 389.3 | 119.8 | 3.25× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,500.0 | 2,000.0 | 3.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 650.0 | 200.0 | 3.25× faster |
| 2D vector subtraction | existing row, tuple as right operand | 450.5 | 138.5 | 3.25× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 446.9 | 136.6 | 3.27× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,100.0 | 3.27× faster |
| Output reuse: mean | 512 × 3, float64 | 5,255.0 | 1,600.0 | 3.28× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 453.0 | 137.9 | 3.28× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,900.0 | 2,100.0 | 3.29× faster |
| all | 1,024 elements | 1,571.1 | 477.8 | 3.29× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 448.5 | 136.1 | 3.30× faster |
| broadcast arrays | 3 elements | 834.0 | 253.0 | 3.30× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 424.4 | 128.4 | 3.31× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,950.0 | 1,800.0 | 3.31× faster |
| Arguments: std dtype | 512 × 3, float64 | 14,295.0 | 4,310.0 | 3.32× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,760.0 | 530.0 | 3.32× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 446.9 | 134.1 | 3.33× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,000.0 | 300.0 | 3.33× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,000.0 | 1,800.0 | 3.33× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,100.0 | 330.0 | 3.33× faster |
| 3D vector addition | existing row, tuple as right operand | 456.9 | 136.8 | 3.34× faster |
| integer true divide | 3 elements, int64 | 547.4 | 163.8 | 3.34× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,740.0 | 520.0 | 3.35× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,700.0 | 2,000.0 | 3.35× faster |
| 2D vector addition | existing row, tuple as left operand | 453.5 | 135.0 | 3.36× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 442.5 | 131.6 | 3.36× faster |
| count nonzero | 1,024 elements | 583.5 | 173.5 | 3.36× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,110.0 | 330.0 | 3.36× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,700.0 | 800.0 | 3.38× faster |
| Arguments: std ddof | 512 × 3, float64 | 14,700.0 | 4,340.0 | 3.39× faster |
| 3D vector subtraction | existing row, tuple as right operand | 475.9 | 140.1 | 3.40× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,700.0 | 500.0 | 3.40× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,800.0 | 2,000.0 | 3.40× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 850.0 | 250.0 | 3.40× faster |
| positive | 1,024 elements | 671.2 | 197.4 | 3.40× faster |
| integer divide | 3 elements, int64 | 572.9 | 168.2 | 3.41× faster |
| determinant | 32 × 32 | 6,735.7 | 1,977.0 | 3.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,100.0 | 1,200.0 | 3.42× faster |
| linalg.det | 32 × 32 | 6,767.5 | 1,977.6 | 3.42× faster |
| inner | 1,024 elements | 960.0 | 280.5 | 3.42× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,625.0 | 1,350.0 | 3.43× faster |
| random.uniform | 1,024 elements | 4,950.0 | 1,444.0 | 3.43× faster |
| ravel multi index | 3 elements | 618.0 | 180.0 | 3.43× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 442.6 | 128.9 | 3.43× faster |
| identity | 32 × 32 | 1,335.5 | 387.5 | 3.45× faster |
| rollaxis | 1 × 3 | 520.5 | 151.0 | 3.45× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,900.0 | 2,000.0 | 3.45× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,900.0 | 2,000.0 | 3.45× faster |
| rollaxis | 16 × 64 | 520.0 | 150.5 | 3.46× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 451.3 | 130.3 | 3.46× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,900.0 | 1,700.0 | 3.47× faster |
| dot | 1,024 elements | 848.1 | 244.1 | 3.47× faster |
| meshgrid | two 32-element vectors | 7,545.5 | 2,171.0 | 3.48× faster |
| take | 3 elements | 609.5 | 175.0 | 3.48× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,800.0 | 800.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,800.0 | 800.0 | 3.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,800.0 | 800.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 700.0 | 200.0 | 3.50× faster |
| cross | 1,024 × 3 | 16,509.0 | 4,714.0 | 3.50× faster |
| cumprod | 1,024 elements | 4,468.5 | 1,271.1 | 3.52× faster |
| distance | 1,024 elements | 1,818.9 | 515.2 | 3.53× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,695.0 | 480.0 | 3.53× faster |
| Arguments: unique equal nan | 512 elements | 8,090.0 | 2,290.0 | 3.53× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,200.0 | 2,600.0 | 3.54× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,045.0 | 1,990.0 | 3.54× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,980.0 | 1,120.0 | 3.55× faster |
| moveaxis | 1 × 3 | 1,720.5 | 484.0 | 3.55× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| Output reuse: argmin | 8 × 3, float64 | 640.0 | 180.0 | 3.56× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,700.0 | 1,600.0 | 3.56× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 570.0 | 160.0 | 3.56× faster |
| Output reuse: prod | 512 × 3, float64 | 3,850.0 | 1,080.0 | 3.56× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,220.0 | 1,180.0 | 3.58× faster |
| moveaxis | 16 × 64 | 1,727.5 | 482.0 | 3.58× faster |
| stack | 1,024 elements | 1,918.8 | 534.8 | 3.59× faster |
| vecdot | 3 elements | 466.5 | 130.0 | 3.59× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,700.0 | 2,700.0 | 3.59× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 20,300.0 | 5,650.0 | 3.59× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,550.0 | 2,100.0 | 3.60× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,000.0 | 3.60× faster |
| Arguments: astype dtype | 512 × 3, float64 | 900.0 | 250.0 | 3.60× faster |
| integer operator.matmul | 3 elements, int64 | 485.1 | 134.6 | 3.60× faster |
| Output reuse: argmax | 8 × 3, float64 | 650.0 | 180.0 | 3.61× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,670.0 | 460.0 | 3.63× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,350.0 | 5,600.0 | 3.63× faster |
| flatnonzero | 3 elements | 762.0 | 208.0 | 3.66× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| identity | 2 × 2 | 1,027.5 | 279.5 | 3.68× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,950.0 | 800.0 | 3.69× faster |
| rad2deg | 1,024 elements | 1,229.2 | 332.5 | 3.70× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,000.0 | 3.70× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,400.0 | 2,800.0 | 3.71× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,300.0 | 350.0 | 3.71× faster |
| Output reuse: take | 512 × 3, float64 | 3,640.0 | 980.0 | 3.71× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,100.0 | 1,100.0 | 3.73× faster |
| squared length | 1,024 elements | 859.8 | 230.5 | 3.73× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 2,600.0 | 3.73× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,500.0 | 400.0 | 3.75× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,650.0 | 440.0 | 3.75× faster |
| degrees | 1,024 elements | 1,249.0 | 331.5 | 3.77× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 9,800.0 | 2,600.0 | 3.77× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,600.0 | 2,800.0 | 3.79× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,630.0 | 430.0 | 3.79× faster |
| argmax | 1,024 elements | 1,184.5 | 312.0 | 3.80× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 760.0 | 200.0 | 3.80× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,870.0 | 490.0 | 3.82× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,375.0 | 1,670.0 | 3.82× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,665.0 | 1,220.0 | 3.82× faster |
| full like | 3 elements | 629.5 | 164.5 | 3.83× faster |
| integer operator.true divide | 3 elements, int64 | 545.2 | 142.3 | 3.83× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,560.0 | 1,450.0 | 3.83× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,550.0 | 400.0 | 3.88× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| operator.matmul | 3 elements | 488.5 | 126.0 | 3.88× faster |
| where | 3 elements | 517.5 | 133.3 | 3.88× faster |
| isposinf | 1,024 elements | 1,609.5 | 414.0 | 3.89× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 820.0 | 210.0 | 3.90× faster |
| full | 3 elements | 493.5 | 126.0 | 3.92× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 3,085.0 | 785.0 | 3.93× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,360.0 | 1,360.0 | 3.94× faster |
| interp.unordered | 3 elements | 650.5 | 165.0 | 3.94× faster |
| broadcast shapes | 1,024 elements | 815.0 | 206.5 | 3.95× faster |
| Arguments: full like shape | 8 × 3, float64 | 830.0 | 210.0 | 3.95× faster |
| around | 1,024 elements | 896.5 | 226.0 | 3.97× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,310.0 | 330.0 | 3.97× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,790.0 | 450.0 | 3.98× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,400.0 | 350.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 350.0 | 4.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| unique: return index | 512 elements | 13,820.0 | 3,455.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,600.0 | 400.0 | 4.00× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,800.0 | 700.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 800.0 | 200.0 | 4.00× faster |
| in-place bitwise and | 1,024 elements | 800.0 | 200.0 | 4.00× faster |
| in-place bitwise or | 1,024 elements | 800.0 | 200.0 | 4.00× faster |
| Arguments: ones like shape | 8 × 3, float64 | 840.0 | 210.0 | 4.00× faster |
| broadcast shapes | 3 elements | 824.5 | 205.5 | 4.01× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,425.0 | 1,350.0 | 4.02× faster |
| repeat | 3 elements | 581.5 | 144.0 | 4.04× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,230.0 | 550.0 | 4.05× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,150.0 | 530.0 | 4.06× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,720.0 | 420.0 | 4.10× faster |
| broadcast to | 3 elements | 1,460.5 | 356.5 | 4.10× faster |
| searchsorted | 3 elements | 598.0 | 145.5 | 4.11× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,110.0 | 270.0 | 4.11× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,360.0 | 330.0 | 4.12× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,650.0 | 400.0 | 4.12× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,650.0 | 400.0 | 4.12× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 750.0 | 4.13× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,780.0 | 430.0 | 4.14× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| Arguments: take wrap | 512 × 3, float64 | 4,740.0 | 1,140.0 | 4.16× faster |
| broadcast to | 1,024 elements | 1,490.0 | 358.0 | 4.16× faster |
| round | 1,024 elements | 814.6 | 195.7 | 4.16× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| interp.unordered | 1,024 elements | 44,931.0 | 10,722.5 | 4.19× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,765.0 | 420.0 | 4.20× faster |
| Array method: all | 3 elements | 630.7 | 149.5 | 4.22× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,900.0 | 450.0 | 4.22× faster |
| ix  | 1,024 elements | 1,481.6 | 350.7 | 4.22× faster |
| std | 1,024 elements | 5,842.0 | 1,380.5 | 4.23× faster |
| Array method: mean | 1,024 elements | 1,573.0 | 371.5 | 4.23× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,160.0 | 510.0 | 4.24× faster |
| cumsum | 1,024 elements | 4,267.5 | 1,007.0 | 4.24× faster |
| Array method: sum | 3 elements | 381.0 | 89.8 | 4.24× faster |
| expand dims | 1,024 elements | 1,048.5 | 247.0 | 4.24× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,550.0 | 600.0 | 4.25× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,400.0 | 800.0 | 4.25× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,700.0 | 400.0 | 4.25× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,700.0 | 400.0 | 4.25× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,170.0 | 510.0 | 4.25× faster |
| ptp | 1,024 elements | 1,643.0 | 386.0 | 4.26× faster |
| interp | 3 elements | 657.0 | 154.0 | 4.27× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 350.0 | 4.29× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 350.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 350.0 | 4.29× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 700.0 | 4.29× faster |
| stack | 3 elements | 1,478.6 | 344.3 | 4.29× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,800.0 | 650.0 | 4.31× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,800.0 | 650.0 | 4.31× faster |
| argmin | 3 elements | 671.0 | 155.5 | 4.32× faster |
| 2D vector cross product | pre-existing rows | 316.8 | 73.4 | 4.32× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,300.0 | 300.0 | 4.33× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,600.0 | 600.0 | 4.33× faster |
| Array protocol: repr | 1,024 int64 elements | 16,900.0 | 3,898.1 | 4.34× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,370.0 | 770.0 | 4.38× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,700.0 | 1,300.0 | 4.38× faster |
| expand dims | 3 elements | 1,037.5 | 236.0 | 4.40× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,200.0 | 500.0 | 4.40× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,200.0 | 500.0 | 4.40× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,200.0 | 500.0 | 4.40× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 32,630.0 | 7,305.0 | 4.47× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,570.0 | 350.0 | 4.49× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 400.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 400.0 | 4.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,150.0 | 700.0 | 4.50× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,700.0 | 600.0 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 900.0 | 200.0 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 900.0 | 200.0 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 900.0 | 200.0 | 4.50× faster |
| ix  | 3 elements | 1,497.8 | 331.7 | 4.52× faster |
| Array protocol: contains | 1,024 int64 elements | 1,183.6 | 262.0 | 4.52× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,500.0 | 550.0 | 4.55× faster |
| nansum | 1,024 elements, finite/NaN | 4,401.0 | 967.5 | 4.55× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,460.0 | 320.0 | 4.56× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,600.0 | 350.0 | 4.57× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 350.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 350.0 | 4.57× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 700.0 | 4.57× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,250.0 | 710.0 | 4.58× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 31,410.0 | 6,850.0 | 4.59× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,470.0 | 320.0 | 4.59× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,545.0 | 335.0 | 4.61× faster |
| hstack | 1,024 elements | 1,541.8 | 331.3 | 4.65× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,330.0 | 500.0 | 4.66× faster |
| Output reuse: amax | 8 × 3, float64 | 1,305.0 | 280.0 | 4.66× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,400.0 | 300.0 | 4.67× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 29,255.0 | 6,260.0 | 4.67× faster |
| argwhere | 1,024 elements | 4,355.9 | 926.2 | 4.70× faster |
| inner | 3 elements | 518.0 | 110.0 | 4.71× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| ravel multi index | 1,024 elements | 3,682.5 | 780.0 | 4.72× faster |
| fabs | 1,024 elements | 1,537.0 | 324.5 | 4.74× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,700.0 | 1,200.0 | 4.75× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 3,075.0 | 645.0 | 4.77× faster |
| argmax | 3 elements | 671.5 | 140.0 | 4.80× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,400.0 | 500.0 | 4.80× faster |
| around | 3 elements | 698.0 | 145.0 | 4.81× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,525.0 | 5,925.0 | 4.81× faster |
| Output reuse: amin | 8 × 3, float64 | 1,300.0 | 270.0 | 4.81× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,570.0 | 740.0 | 4.82× faster |
| integer positive | 3 elements, int64 | 513.0 | 106.3 | 4.83× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,450.0 | 300.0 | 4.83× faster |
| argsort | 3 elements, non-monotonic | 755.5 | 155.0 | 4.87× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,700.0 | 550.0 | 4.91× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,680.0 | 340.0 | 4.94× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,720.0 | 550.0 | 4.95× faster |
| Output reuse: logical and | 8 × 3, float64 | 945.0 | 190.0 | 4.97× faster |
| Array method: any | 1,024 elements | 1,296.5 | 259.5 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,500.0 | 300.0 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,000.0 | 400.0 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,000.0 | 400.0 | 5.00× faster |
| in-place mod | 3 elements | 500.0 | 100.0 | 5.00× faster |
| meshgrid | two 3-element vectors | 6,758.0 | 1,348.5 | 5.01× faster |
| Output reuse: nanmax | 512 × 3, float64 | 10,430.0 | 2,080.0 | 5.01× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 14,550.0 | 2,900.0 | 5.02× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,245.0 | 5,030.0 | 5.02× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,220.0 | 5,020.0 | 5.02× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 14,600.0 | 2,900.0 | 5.03× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 26,760.0 | 5,310.0 | 5.04× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 15,200.0 | 3,000.0 | 5.07× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 15,200.0 | 3,000.0 | 5.07× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 14,700.0 | 2,900.0 | 5.07× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 14,750.0 | 2,900.0 | 5.09× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 15,300.0 | 3,000.0 | 5.10× faster |
| Output reuse: nanmin | 512 × 3, float64 | 10,460.0 | 2,050.0 | 5.10× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,860.0 | 560.0 | 5.11× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,600.0 | 700.0 | 5.14× faster |
| zeros like: dtype=float | 512 elements | 980.0 | 190.0 | 5.16× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,190.0 | 5,270.0 | 5.16× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 15,000.0 | 2,900.0 | 5.17× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,550.0 | 1,070.0 | 5.19× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 27,260.0 | 5,250.0 | 5.19× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,200.0 | 1,000.0 | 5.20× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,600.0 | 500.0 | 5.20× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,940.0 | 5,320.0 | 5.25× faster |
| zeros like | 1,024 elements | 928.6 | 176.5 | 5.26× faster |
| Array method: mean | 3 elements | 1,322.0 | 251.0 | 5.27× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 15,300.0 | 2,900.0 | 5.28× faster |
| amax | 1,024 elements | 1,059.2 | 200.0 | 5.30× faster |
| array | 1,024 elements | 21,062.5 | 3,962.5 | 5.32× faster |
| nonzero | 1,024 elements | 2,943.0 | 553.5 | 5.32× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 14,900.0 | 2,800.0 | 5.32× faster |
| amin | 1,024 elements | 1,079.9 | 202.9 | 5.32× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| zeros like: dtype=bool | 8 elements | 800.0 | 150.0 | 5.33× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 15,500.0 | 2,900.0 | 5.34× faster |
| zeros like: dtype=int | 512 elements | 910.0 | 170.0 | 5.35× faster |
| Output reuse: sum | 8 × 3, float64 | 1,180.0 | 220.0 | 5.36× faster |
| sum | 1,024 elements | 1,172.4 | 218.2 | 5.37× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 15,100.0 | 2,800.0 | 5.39× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,585.0 | 5,300.0 | 5.39× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,700.0 | 500.0 | 5.40× faster |
| Output reuse: logical or | 8 × 3, float64 | 920.0 | 170.0 | 5.41× faster |
| Output reuse: logical xor | 8 × 3, float64 | 920.0 | 170.0 | 5.41× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,500.0 | 460.0 | 5.43× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,400.0 | 5,010.0 | 5.47× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,240.0 | 590.0 | 5.49× faster |
| flatnonzero | 1,024 elements | 3,340.0 | 608.0 | 5.49× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,500.0 | 1,000.0 | 5.50× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,650.0 | 300.0 | 5.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,650.0 | 300.0 | 5.50× faster |
| zeros like: dtype=float | 8 elements | 770.0 | 140.0 | 5.50× faster |
| Output reuse: radians | 512 × 3, float64 | 1,650.0 | 300.0 | 5.50× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,350.0 | 600.0 | 5.58× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| zeros like: dtype=int | 8 elements | 760.0 | 135.0 | 5.63× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,260.0 | 400.0 | 5.65× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,400.0 | 600.0 | 5.67× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,080.0 | 190.0 | 5.68× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,335.0 | 410.0 | 5.70× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,660.0 | 465.0 | 5.72× faster |
| radians | 1,024 elements | 1,219.8 | 213.2 | 5.72× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,150.0 | 900.0 | 5.72× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,300.0 | 1,100.0 | 5.73× faster |
| ones like | 3 elements | 758.0 | 131.5 | 5.76× faster |
| searchsorted | 1,024 elements | 9,593.0 | 1,664.0 | 5.77× faster |
| argmin | 1,024 elements | 1,195.5 | 207.0 | 5.78× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,200.0 | 900.0 | 5.78× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,200.0 | 900.0 | 5.78× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,600.0 | 450.0 | 5.78× faster |
| deg2rad | 1,024 elements | 1,291.6 | 223.2 | 5.79× faster |
| 3D vector dot product | pre-existing rows | 412.9 | 71.2 | 5.80× faster |
| dot | 3 elements | 430.6 | 73.9 | 5.83× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,500.0 | 600.0 | 5.83× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,300.0 | 900.0 | 5.89× faster |
| unique: return index, return counts, return inverse | 512 elements | 20,850.0 | 3,535.0 | 5.90× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,660.0 | 450.0 | 5.91× faster |
| round | 3 elements | 634.5 | 107.2 | 5.92× faster |
| zeros like: dtype=bool | 512 elements | 890.0 | 150.0 | 5.93× faster |
| diagflat | 32 elements | 2,520.0 | 422.5 | 5.96× faster |
| ones | 3 elements | 540.9 | 90.3 | 5.99× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,100.0 | 350.0 | 6.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 250.0 | 6.00× faster |
| in-place bitwise xor | 3 elements | 600.0 | 100.0 | 6.00× faster |
| in-place left shift | 3 elements | 600.0 | 100.0 | 6.00× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,030.0 | 170.0 | 6.06× faster |
| Output reuse: prod | 8 × 3, float64 | 1,165.0 | 190.0 | 6.13× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,850.0 | 300.0 | 6.17× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,480.0 | 240.0 | 6.17× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,800.0 | 290.0 | 6.21× faster |
| Arguments: interp period | 8 elements | 5,780.0 | 930.0 | 6.22× faster |
| 2D vector dot product | pre-existing rows | 436.2 | 69.5 | 6.28× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,150.0 | 500.0 | 6.30× faster |
| unique: return index | 8 elements | 2,835.0 | 450.0 | 6.30× faster |
| random.randint | 1,024 elements | 8,747.5 | 1,387.0 | 6.31× faster |
| Output reuse: any | 8 × 3, float64 | 1,200.0 | 190.0 | 6.32× faster |
| Output reuse: all | 8 × 3, float64 | 1,210.0 | 190.0 | 6.37× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 800.0 | 6.38× faster |
| Arguments: unique options | 512 elements | 21,165.0 | 3,315.0 | 6.38× faster |
| ptp | 3 elements | 1,364.0 | 213.5 | 6.39× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,720.0 | 420.0 | 6.48× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,200.0 | 800.0 | 6.50× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,105.0 | 170.0 | 6.50× faster |
| outer | 3 elements | 1,178.0 | 179.5 | 6.56× faster |
| random.uniform | 3 elements | 1,174.0 | 178.5 | 6.58× faster |
| mean | 1,024 elements | 1,825.0 | 277.0 | 6.59× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,300.0 | 500.0 | 6.60× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 500.0 | 6.60× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,300.0 | 500.0 | 6.60× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 500.0 | 6.60× faster |
| Output reuse: isneginf | 8 × 3, float64 | 865.0 | 130.0 | 6.65× faster |
| prod | 3 elements | 894.5 | 133.5 | 6.70× faster |
| cumsum | 3 elements | 898.5 | 134.0 | 6.71× faster |
| linspace: dtype=int64 | 8 samples | 3,220.0 | 480.0 | 6.71× faster |
| hstack | 3 elements | 1,017.9 | 150.1 | 6.78× faster |
| diagflat | 3 elements | 2,205.0 | 325.0 | 6.78× faster |
| tile | 1,024 elements | 2,193.0 | 319.5 | 6.86× faster |
| squared length | 3 elements | 426.7 | 61.8 | 6.90× faster |
| 3D vector squared length | pre-existing rows | 423.9 | 61.1 | 6.94× faster |
| any | 3 elements | 1,132.5 | 163.0 | 6.95× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,400.0 | 200.0 | 7.00× faster |
| isneginf | 3 elements | 881.0 | 124.0 | 7.10× faster |
| clip | 3 elements | 1,216.8 | 170.6 | 7.13× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,570.0 | 360.0 | 7.14× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,570.0 | 360.0 | 7.14× faster |
| 2D vector squared length | pre-existing rows | 428.5 | 59.8 | 7.17× faster |
| linspace: dtype=float64 | 8 samples | 2,810.0 | 390.0 | 7.21× faster |
| interp.periodic | 3 elements | 5,791.5 | 802.0 | 7.22× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,100.0 | 700.0 | 7.29× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 14,495.5 | 1,982.0 | 7.31× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,200.0 | 300.0 | 7.33× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,250.0 | 170.0 | 7.35× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,750.0 | 1,725.0 | 7.39× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,700.0 | 500.0 | 7.40× faster |
| zeros like | 3 elements | 707.3 | 95.3 | 7.42× faster |
| indices | 2 × 2 | 1,573.5 | 211.5 | 7.44× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,405.0 | 1,660.0 | 7.47× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 200.0 | 7.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 200.0 | 7.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 200.0 | 7.50× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,050.0 | 140.0 | 7.50× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,435.0 | 1,650.0 | 7.54× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,900.0 | 250.0 | 7.60× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,300.0 | 300.0 | 7.67× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,710.0 | 220.0 | 7.77× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,900.0 | 500.0 | 7.80× faster |
| linspace: dtype=bool | 8 samples | 2,970.0 | 380.0 | 7.82× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,730.0 | 220.0 | 7.86× faster |
| amax | 3 elements | 905.2 | 113.4 | 7.98× faster |
| amin | 3 elements | 864.2 | 106.7 | 8.10× faster |
| Arguments: index memoryview | 8 × 3, float64 | 975.0 | 120.0 | 8.12× faster |
| cumprod | 3 elements | 854.4 | 104.9 | 8.14× faster |
| linspace: endpoint=False | 8 samples | 2,405.0 | 295.0 | 8.15× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,060.0 | 130.0 | 8.15× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,270.0 | 155.0 | 8.19× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,105.0 | 250.0 | 8.42× faster |
| linspace: retstep=True | 8 samples | 2,635.0 | 310.0 | 8.50× faster |
| isposinf | 3 elements | 1,058.5 | 124.0 | 8.54× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,370.0 | 160.0 | 8.56× faster |
| sum | 3 elements | 886.4 | 100.2 | 8.85× faster |
| linspace | 1,024 elements | 3,323.4 | 371.3 | 8.95× faster |
| roll | 1,024 elements | 3,973.5 | 441.0 | 9.01× faster |
| 3D vector squared distance | pre-existing rows | 674.8 | 74.5 | 9.06× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,400.0 | 700.0 | 9.14× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,450.0 | 700.0 | 9.21× faster |
| 3D vector distance | pre-existing rows | 1,093.0 | 118.5 | 9.22× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,700.0 | 400.0 | 9.25× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,500.0 | 700.0 | 9.29× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,500.0 | 700.0 | 9.29× faster |
| nansum | 3 elements, finite/NaN | 2,252.5 | 241.5 | 9.33× faster |
| squared distance | 3 elements | 728.6 | 78.0 | 9.34× faster |
| 2D vector distance | pre-existing rows | 1,094.8 | 117.1 | 9.35× faster |
| 2D vector squared distance | pre-existing rows | 674.7 | 71.5 | 9.44× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,360.0 | 250.0 | 9.44× faster |
| Output reuse: any | 512 × 3, float64 | 4,550.0 | 480.0 | 9.48× faster |
| any | 1,024 elements | 1,608.0 | 165.0 | 9.75× faster |
| distance | 3 elements | 1,102.5 | 113.0 | 9.76× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,345.0 | 240.0 | 9.77× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,850.0 | 800.0 | 9.81× faster |
| mean | 3 elements | 1,570.5 | 159.0 | 9.88× faster |
| random.randint | 3 elements | 2,470.5 | 250.0 | 9.88× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,870.0 | 185.0 | 10.11× faster |
| linalg.norm | 3 elements | 799.8 | 78.2 | 10.23× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 13,370.0 | 1,300.0 | 10.28× faster |
| 3D vector length (norm) | pre-existing rows | 806.4 | 78.1 | 10.33× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,760.0 | 170.0 | 10.35× faster |
| Output reuse: all | 512 × 3, float64 | 4,870.0 | 470.0 | 10.36× faster |
| determinant | 3 × 3 | 1,439.0 | 138.8 | 10.37× faster |
| linalg.det | 3 × 3 | 1,473.0 | 140.4 | 10.49× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 650.0 | 10.62× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,400.0 | 600.0 | 10.67× faster |
| all | 3 elements | 1,133.0 | 105.7 | 10.72× faster |
| Output reuse: mean | 8 × 3, float64 | 2,195.0 | 200.0 | 10.97× faster |
| 2D vector length (norm) | pre-existing rows | 849.2 | 76.4 | 11.12× faster |
| Output reuse: var | 8 × 3, float64 | 5,130.0 | 460.0 | 11.15× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,800.0 | 600.0 | 11.33× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,900.0 | 600.0 | 11.50× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,900.0 | 600.0 | 11.50× faster |
| tile | 3 elements | 1,672.5 | 144.0 | 11.61× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,645.0 | 140.0 | 11.75× faster |
| unique: return counts | 8 elements | 5,035.0 | 420.0 | 11.99× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,000.0 | 500.0 | 12.00× faster |
| Output reuse: std | 8 × 3, float64 | 5,460.0 | 450.0 | 12.13× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 28,165.0 | 2,275.0 | 12.38× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,200.0 | 500.0 | 12.40× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 200.0 | 12.50× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 200.0 | 12.50× faster |
| mean method: out | 512 × 4 × 3, float64 | 28,125.0 | 2,240.0 | 12.56× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,400.0 | 500.0 | 12.80× faster |
| nanmin | 3 elements, finite/NaN | 1,575.0 | 123.0 | 12.80× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,640.0 | 205.0 | 12.88× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,310.0 | 640.0 | 12.98× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,500.0 | 500.0 | 13.00× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,210.0 | 2,080.0 | 13.08× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,900.0 | 450.0 | 13.11× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,245.0 | 2,065.0 | 13.19× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,600.0 | 500.0 | 13.20× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,600.0 | 500.0 | 13.20× faster |
| normalize | 3 elements | 1,211.8 | 90.7 | 13.36× faster |
| roll | 3 elements | 3,607.5 | 270.0 | 13.36× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,350.0 | 400.0 | 13.38× faster |
| argwhere | 3 elements | 1,471.4 | 109.8 | 13.40× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,030.0 | 150.0 | 13.53× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,220.0 | 530.0 | 13.62× faster |
| linspace | 3 elements | 2,528.8 | 185.3 | 13.65× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,500.0 | 400.0 | 13.75× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,200.0 | 450.0 | 13.78× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 500.0 | 13.80× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,900.0 | 500.0 | 13.80× faster |
| 2D vector normalization | pre-existing rows | 1,245.0 | 88.3 | 14.10× faster |
| nanmax | 3 elements, finite/NaN | 1,744.0 | 122.5 | 14.24× faster |
| Array protocol: contains | 3 int64 elements | 901.8 | 62.5 | 14.43× faster |
| 3D vector normalization | pre-existing rows | 1,311.8 | 90.5 | 14.50× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,500.0 | 170.0 | 14.71× faster |
| Arguments: unique equal nan | 8 elements | 4,725.0 | 320.0 | 14.77× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,950.0 | 400.0 | 14.88× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,000.0 | 400.0 | 15.00× faster |
| Arguments: unique options | 8 elements | 8,315.0 | 550.0 | 15.12× faster |
| random.seed | seed value | 1,513.0 | 98.5 | 15.36× faster |
| sum function: out | 512 × 4 × 3, float64 | 25,585.0 | 1,660.0 | 15.41× faster |
| sum method: out | 512 × 4 × 3, float64 | 24,915.0 | 1,605.0 | 15.52× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 26,385.0 | 1,690.0 | 15.61× faster |
| Arguments: var correction | 8 × 3, float64 | 5,250.0 | 330.0 | 15.91× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,450.0 | 340.0 | 16.03× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 25,765.0 | 1,570.0 | 16.41× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,850.0 | 350.0 | 16.71× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,230.0 | 310.0 | 16.87× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,640.0 | 320.0 | 17.62× faster |
| Arguments: std correction | 8 × 3, float64 | 5,550.0 | 310.0 | 17.90× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,550.0 | 300.0 | 18.50× faster |
| unique | 3 elements | 3,800.0 | 202.1 | 18.80× faster |
| Output reuse: ptp | 512 × 3, float64 | 19,015.0 | 830.0 | 22.91× faster |
| std | 3 elements | 4,962.5 | 207.5 | 23.92× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 17,375.0 | 670.0 | 25.93× faster |
| isclose | 3 elements | 8,071.5 | 264.5 | 30.52× faster |
| unique: axis=0, return index | 8 × 2 | 14,040.0 | 440.0 | 31.91× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 20,465.0 | 610.0 | 33.55× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 186,800.0 | 5,285.0 | 35.35× faster |
| unique: axis=0, return counts | 512 × 2 | 143,840.0 | 4,035.0 | 35.65× faster |
| unique: axis=0, return counts | 8 × 2 | 16,785.0 | 450.0 | 37.30× faster |
| unique: axis=0, return index | 512 × 2 | 144,860.0 | 3,680.0 | 39.36× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 160,480.0 | 3,795.0 | 42.29× faster |
| allclose | 3 elements | 8,978.0 | 183.5 | 48.93× faster |
| cross | 3 elements | 9,965.0 | 102.3 | 97.41× faster |
| 3D vector cross product | pre-existing rows | 9,943.0 | 100.5 | 98.94× faster |
| Array protocol: repr | 3 int64 elements | 11,978.0 | 92.9 | 128.93× faster |
| coplanar | 4 points | 12,345.0 | 70.0 | 176.36× faster |
| coplanar | 1,024 points | 763,759.0 | 1,064.0 | 717.82× faster |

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

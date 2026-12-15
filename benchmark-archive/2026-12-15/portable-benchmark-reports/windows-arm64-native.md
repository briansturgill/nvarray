# nvarray full benchmark (arm64, windows)

Measured on December 15, 2026 on Fred Windows ARM64 with MSVC and Zig 0.17.1. The source is the shared transcendental checkout with the two-lane atan2 loop and scalar power reuse (_probe_transcendental.c 18961406eed7, _bounded_transcendental.inc 28381067b750).

**2026-12-15 13:41 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1989/1997**
Median nvarray vs NumPy: **2.38× faster** · Average nvarray vs NumPy: **4.13× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| asarray **NumPy wins** | 1,024 elements | 76.5 | 83.5 | 1.09× slower |
| asarray **NumPy wins** | 3 elements | 77.0 | 82.5 | 1.07× slower |
| 2D logical xor with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 2,100.0 | 2,200.0 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 76.5 | 79.5 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 76.5 | 79.5 | 1.04× slower |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 600.0 | 600.0 | same speed |
| Arguments: array copy | 8 × 3, float64 | 100.0 | 100.0 | same speed |
| Output reuse: invert | 512 × 3, int64 | 470.0 | 470.0 | same speed |
| Array protocol: len | 3 int64 elements | 51.5 | 51.3 | 1.00× faster |
| Array protocol: len | 1,024 int64 elements | 51.7 | 51.3 | 1.01× faster |
| Array method: tobytes | 1,024 elements | 196.9 | 193.4 | 1.02× faster |
| Array method: tolist | 3 elements | 100.5 | 98.6 | 1.02× faster |
| Array method: tobytes | 3 elements | 81.1 | 78.6 | 1.03× faster |
| Array protocol: reversed | 3 int64 elements | 208.1 | 192.6 | 1.08× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 50,588.5 | 46,349.5 | 1.09× faster |
| Output reuse: isnan | 512 × 3, float64 | 440.0 | 400.0 | 1.10× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 112.0 | 101.0 | 1.11× faster |
| Arguments: asarray copy | 8 × 3, float64 | 100.0 | 90.0 | 1.11× faster |
| Arguments: array copy | 512 × 3, float64 | 100.0 | 90.0 | 1.11× faster |
| Arguments: asarray copy | 512 × 3, float64 | 100.0 | 90.0 | 1.11× faster |
| Output reuse: isinf | 512 × 3, float64 | 445.0 | 400.0 | 1.11× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 56,430.0 | 50,469.5 | 1.12× faster |
| exp | 1,024 elements | 2,302.0 | 2,034.0 | 1.13× faster |
| Output reuse: left shift | 512 × 3, int64 | 670.0 | 590.0 | 1.14× faster |
| Output reuse: right shift | 512 × 3, int64 | 670.0 | 590.0 | 1.14× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,250.0 | 1,100.0 | 1.14× faster |
| Array method: transpose | 3 elements | 170.5 | 149.5 | 1.14× faster |
| Array method: tolist.rows | 3 × 3 float64 | 157.0 | 137.5 | 1.14× faster |
| Array method: transpose | 1,024 elements | 170.5 | 148.5 | 1.15× faster |
| Array method: tolist | 1,024 elements | 11,471.0 | 9,833.8 | 1.17× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,000.0 | 1,700.0 | 1.18× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,950.0 | 3,300.0 | 1.20× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 1,000.0 | 1.20× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,510.0 | 3,750.0 | 1.20× faster |
| integer mod | 1,024 elements, int64 | 1,414.2 | 1,171.8 | 1.21× faster |
| hypot | 1,024 elements | 3,040.6 | 2,516.9 | 1.21× faster |
| integer remainder | 1,024 elements, int64 | 1,415.2 | 1,171.4 | 1.21× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,300.0 | 2,730.0 | 1.21× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,900.0 | 1.21× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,900.0 | 1.21× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,900.0 | 1.21× faster |
| ceil | 1,024 elements | 420.0 | 346.9 | 1.21× faster |
| Output reuse: floor | 512 × 3, float64 | 450.0 | 370.0 | 1.22× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,155.0 | 2,590.0 | 1.22× faster |
| Arguments: astype copy | 8 × 3, float64 | 110.0 | 90.0 | 1.22× faster |
| Arguments: astype copy | 512 × 3, float64 | 110.0 | 90.0 | 1.22× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,427.1 | 1,155.7 | 1.23× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,700.0 | 1.24× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,446.3 | 1,166.7 | 1.24× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,200.0 | 7,400.0 | 1.24× faster |
| Array method: reshape | 1,024 elements | 136.7 | 109.9 | 1.24× faster |
| Array method: ravel | 3 elements | 97.5 | 78.3 | 1.25× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 4,000.0 | 3,200.0 | 1.25× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,500.0 | 7,550.0 | 1.26× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 1,900.0 | 1.26× faster |
| Array method: ravel | 1,024 elements | 98.9 | 78.2 | 1.26× faster |
| Array method: prod | 1,024 elements | 1,712.5 | 1,343.5 | 1.27× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,800.0 | 1.28× faster |
| Output reuse: trunc | 512 × 3, float64 | 455.0 | 355.0 | 1.28× faster |
| invert | 1,024 elements | 429.3 | 334.1 | 1.28× faster |
| integer negative | 1,024 elements, int64 | 419.3 | 326.0 | 1.29× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 51,554.0 | 39,905.5 | 1.29× faster |
| pow | 3 elements | 268.3 | 207.6 | 1.29× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,830.0 | 4,510.0 | 1.29× faster |
| Output reuse: power | 512 × 3, float64 | 10,120.0 | 7,820.0 | 1.29× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,850.0 | 4,520.0 | 1.29× faster |
| power | 3 elements | 268.3 | 206.3 | 1.30× faster |
| fromiter | 1,024 elements | 13,606.0 | 10,438.5 | 1.30× faster |
| bitwise invert | 1,024 elements | 428.7 | 328.3 | 1.31× faster |
| bitwise not | 1,024 elements | 427.8 | 327.0 | 1.31× faster |
| Arguments: fromiter count | 512 Python integers | 7,030.0 | 5,370.0 | 1.31× faster |
| multiply | 3 elements | 249.0 | 190.2 | 1.31× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,750.0 | 2,100.0 | 1.31× faster |
| subtract | 3 elements | 248.3 | 189.0 | 1.31× faster |
| operator.divmod | 1,024 elements | 1,911.7 | 1,454.7 | 1.31× faster |
| Output reuse: square | 8 × 3, float64 | 250.0 | 190.0 | 1.32× faster |
| integer divmod | 1,024 elements, int64 | 1,898.4 | 1,440.6 | 1.32× faster |
| float64 | scalar 1,024 | 103.5 | 78.5 | 1.32× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 46,888.5 | 35,512.0 | 1.32× faster |
| Output reuse: sqrt | 512 × 3, float64 | 780.0 | 590.0 | 1.32× faster |
| add | 3 elements | 249.8 | 188.8 | 1.32× faster |
| right shift | 1,024 elements | 527.2 | 398.2 | 1.32× faster |
| bincount | 1,024 elements | 1,541.5 | 1,162.5 | 1.33× faster |
| integer absolute | 1,024 elements, int64 | 431.6 | 324.6 | 1.33× faster |
| integer add | 1,024 elements, int64 | 474.3 | 356.5 | 1.33× faster |
| frombuffer.writable | 1,024 elements | 161.0 | 121.0 | 1.33× faster |
| nvarray | 3 elements | 119.6 | 89.7 | 1.33× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 400.0 | 300.0 | 1.33× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 320.0 | 240.0 | 1.33× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,352.2 | 1,013.9 | 1.33× faster |
| log | 1,024 elements | 3,152.5 | 2,359.5 | 1.34× faster |
| integer abs | 1,024 elements, int64 | 433.7 | 324.6 | 1.34× faster |
| mod | 3 elements | 272.0 | 203.5 | 1.34× faster |
| float64 | scalar 3 | 105.0 | 78.5 | 1.34× faster |
| divide | 1,024 elements | 490.3 | 366.2 | 1.34× faster |
| left shift | 1,024 elements | 509.1 | 379.9 | 1.34× faster |
| true divide | 1,024 elements | 493.5 | 368.1 | 1.34× faster |
| zeros | 1,024 elements | 229.3 | 170.9 | 1.34× faster |
| Output reuse: sign | 512 × 3, float64 | 1,010.0 | 750.0 | 1.35× faster |
| remainder | 3 elements | 273.8 | 203.3 | 1.35× faster |
| Output reuse: exp | 512 × 3, float64 | 3,240.0 | 2,405.0 | 1.35× faster |
| Output reuse: degrees | 8 × 3, float64 | 270.0 | 200.0 | 1.35× faster |
| zeros | 3 elements | 119.5 | 88.1 | 1.36× faster |
| integer operator.negative | 1,024 elements, int64 | 435.6 | 320.2 | 1.36× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,500.0 | 1,100.0 | 1.36× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,765.0 | 11,560.0 | 1.36× faster |
| Output reuse: logical not | 512 × 3, float64 | 850.0 | 620.0 | 1.37× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,600.0 | 1.38× faster |
| Output reuse: exp | 8 × 3, float64 | 290.0 | 210.0 | 1.38× faster |
| frombuffer.writable | 3 elements | 166.5 | 120.5 | 1.38× faster |
| iterable | 3 elements | 108.0 | 78.0 | 1.38× faster |
| iterable | 1,024 elements | 108.0 | 78.0 | 1.38× faster |
| integer operator.invert | 1,024 elements, int64 | 444.7 | 321.1 | 1.38× faster |
| Output reuse: divmod | 8 × 3, float64 | 890.0 | 640.0 | 1.39× faster |
| empty | 3 elements | 120.2 | 86.4 | 1.39× faster |
| log2 | 1,024 elements | 3,135.0 | 2,248.5 | 1.39× faster |
| operator.left shift | 1,024 elements | 519.4 | 372.5 | 1.39× faster |
| integer maximum | 1,024 elements, int64 | 513.6 | 368.0 | 1.40× faster |
| frombuffer | 1,024 elements | 165.5 | 118.5 | 1.40× faster |
| Output reuse: log | 512 × 3, float64 | 4,530.0 | 3,240.0 | 1.40× faster |
| integer floor divide | 1,024 elements, int64 | 1,408.7 | 1,007.4 | 1.40× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,450.0 | 8,900.0 | 1.40× faster |
| integer operator.absolute | 1,024 elements, int64 | 443.6 | 317.1 | 1.40× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,629.8 | 1,164.8 | 1.40× faster |
| operator.right shift | 1,024 elements | 545.8 | 389.9 | 1.40× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 500.0 | 1.40× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| Arguments: fromiter count | 8 Python integers | 490.0 | 350.0 | 1.40× faster |
| integer minimum | 1,024 elements, int64 | 516.6 | 367.4 | 1.41× faster |
| Output reuse: log | 8 × 3, float64 | 310.0 | 220.0 | 1.41× faster |
| nvarray | 1,024 elements | 229.5 | 162.7 | 1.41× faster |
| isinf | 1,024 elements | 434.5 | 308.0 | 1.41× faster |
| frombuffer | 3 elements | 166.5 | 118.0 | 1.41× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,250.0 | 2,300.0 | 1.41× faster |
| in-place floor divide | 1,024 elements | 1,700.0 | 1,200.0 | 1.42× faster |
| Output reuse: cos | 512 × 3, float64 | 4,180.0 | 2,950.0 | 1.42× faster |
| Output reuse: arccos | 512 × 3, float64 | 5,500.0 | 3,875.0 | 1.42× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,700.0 | 2,600.0 | 1.42× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,700.0 | 2,600.0 | 1.42× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 8,400.0 | 5,900.0 | 1.42× faster |
| Array method: reshape | 3 elements | 137.4 | 96.5 | 1.42× faster |
| isnan | 1,024 elements | 438.0 | 307.5 | 1.42× faster |
| Arguments: bincount weights | 512 elements | 1,070.0 | 750.0 | 1.43× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,000.0 | 1,400.0 | 1.43× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,965.0 | 11,140.0 | 1.43× faster |
| operator.floordiv | 1,024 elements | 1,424.6 | 993.4 | 1.43× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,350.0 | 8,600.0 | 1.44× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,500.0 | 1.44× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,500.0 | 1.44× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 850.0 | 590.0 | 1.44× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,795.0 | 10,940.0 | 1.44× faster |
| Output reuse: logical not | 8 × 3, float64 | 260.0 | 180.0 | 1.44× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 8,100.0 | 5,600.0 | 1.45× faster |
| Output reuse: stack | 512 × 3, float64 | 4,520.0 | 3,120.0 | 1.45× faster |
| integer operator.add | 1,024 elements, int64 | 494.5 | 341.0 | 1.45× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,500.0 | 3,100.0 | 1.45× faster |
| Output reuse: ceil | 512 × 3, float64 | 450.0 | 310.0 | 1.45× faster |
| Output reuse: square | 512 × 3, float64 | 450.0 | 310.0 | 1.45× faster |
| maximum | 1,024 elements | 502.3 | 345.4 | 1.45× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,600.0 | 1,100.0 | 1.45× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 1,650.0 | 1.45× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 6,500.0 | 4,450.0 | 1.46× faster |
| integer not equal | 1,024 elements, int64 | 466.2 | 318.8 | 1.46× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 980.0 | 670.0 | 1.46× faster |
| minimum | 1,024 elements | 505.8 | 345.8 | 1.46× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,200.0 | 1,500.0 | 1.47× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,500.0 | 1,700.0 | 1.47× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 870.0 | 590.0 | 1.47× faster |
| Output reuse: log2 | 8 × 3, float64 | 310.0 | 210.0 | 1.48× faster |
| Output reuse: isfinite | 512 × 3, float64 | 430.0 | 290.0 | 1.48× faster |
| Output reuse: tan | 512 × 3, float64 | 4,580.0 | 3,085.0 | 1.48× faster |
| arctan | 1,024 elements | 3,592.0 | 2,418.0 | 1.49× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,180.0 | 4,160.0 | 1.49× faster |
| true divide | 3 elements | 243.8 | 163.8 | 1.49× faster |
| power | 1,024 elements | 6,832.0 | 4,589.1 | 1.49× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 6,700.0 | 4,500.0 | 1.49× faster |
| Output reuse: sin | 512 × 3, float64 | 4,530.0 | 3,040.0 | 1.49× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,390.0 | 2,940.0 | 1.49× faster |
| pow | 1,024 elements | 6,830.6 | 4,572.4 | 1.49× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,400.0 | 1,600.0 | 1.50× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 2,000.0 | 1.50× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 2,000.0 | 1.50× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 1,600.0 | 1.50× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 400.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 2,200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 300.0 | 200.0 | 1.50× faster |
| in-place power | 3 elements | 300.0 | 200.0 | 1.50× faster |
| Arguments: empty like shape | 8 × 3, float64 | 270.0 | 180.0 | 1.50× faster |
| 3D vector subtraction | pre-existing rows | 262.0 | 174.6 | 1.50× faster |
| 3D vector component-wise multiplication | pre-existing rows | 261.2 | 173.6 | 1.50× faster |
| divide | 3 elements | 244.3 | 162.3 | 1.51× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,251.2 | 1,493.8 | 1.51× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 13,000.0 | 8,600.0 | 1.51× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,700.0 | 8,400.0 | 1.51× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,400.0 | 8,200.0 | 1.51× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 13,100.0 | 8,650.0 | 1.51× faster |
| floor divide | 3 elements | 271.9 | 179.5 | 1.51× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,000.0 | 3,300.0 | 1.52× faster |
| 3D vector addition | pre-existing rows | 261.5 | 172.4 | 1.52× faster |
| 2D vector component-wise multiplication | pre-existing rows | 260.5 | 171.6 | 1.52× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,600.0 | 8,300.0 | 1.52× faster |
| 2D vector subtraction | pre-existing rows | 261.8 | 172.4 | 1.52× faster |
| fmin | 1,024 elements | 543.5 | 357.0 | 1.52× faster |
| interp | 1,024 elements | 4,797.5 | 3,150.5 | 1.52× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,300.0 | 1,510.0 | 1.52× faster |
| empty | 1,024 elements | 141.1 | 92.6 | 1.52× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 2,100.0 | 1.52× faster |
| Output reuse: expm1 | 8 × 3, float64 | 320.0 | 210.0 | 1.52× faster |
| fmin.different | 1,024 elements | 505.5 | 330.5 | 1.53× faster |
| fmax | 1,024 elements | 547.0 | 357.5 | 1.53× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,300.0 | 1,500.0 | 1.53× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 1,500.0 | 1.53× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,900.0 | 8,400.0 | 1.54× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,840.0 | 2,500.0 | 1.54× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,150.0 | 2,050.0 | 1.54× faster |
| floor | 1,024 elements | 416.2 | 270.8 | 1.54× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 9,300.0 | 6,050.0 | 1.54× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,000.0 | 2,600.0 | 1.54× faster |
| arcsin | 1,024 elements | 4,222.5 | 2,743.5 | 1.54× faster |
| 2D vector addition | pre-existing rows | 263.0 | 170.5 | 1.54× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,500.0 | 8,100.0 | 1.54× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 13,000.0 | 8,400.0 | 1.55× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 450.0 | 290.0 | 1.55× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 450.0 | 290.0 | 1.55× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,220.0 | 1,430.0 | 1.55× faster |
| Arguments: empty like shape | 512 × 3, float64 | 295.0 | 190.0 | 1.55× faster |
| integer less equal | 1,024 elements, int64 | 443.3 | 285.2 | 1.55× faster |
| square | 3 elements | 256.5 | 165.0 | 1.55× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 700.0 | 450.0 | 1.56× faster |
| trunc | 3 elements | 259.0 | 166.5 | 1.56× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,500.0 | 1,600.0 | 1.56× faster |
| Output reuse: trunc | 8 × 3, float64 | 250.0 | 160.0 | 1.56× faster |
| integer equal | 1,024 elements, int64 | 444.3 | 283.9 | 1.56× faster |
| Arguments: transpose axes | 8 × 3, float64 | 360.0 | 230.0 | 1.57× faster |
| Arguments: transpose axes | 512 × 3, float64 | 360.0 | 230.0 | 1.57× faster |
| interp.periodic | 1,024 elements | 25,669.5 | 16,391.0 | 1.57× faster |
| copysign | 3 elements | 268.0 | 171.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,300.0 | 2,100.0 | 1.57× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,400.0 | 1.57× faster |
| Output reuse: arctan | 8 × 3, float64 | 330.0 | 210.0 | 1.57× faster |
| integer greater equal | 1,024 elements, int64 | 448.5 | 284.8 | 1.57× faster |
| integer less | 1,024 elements, int64 | 444.8 | 282.1 | 1.58× faster |
| Output reuse: cos | 8 × 3, float64 | 300.0 | 190.0 | 1.58× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 450.0 | 285.0 | 1.58× faster |
| trunc | 1,024 elements | 464.0 | 293.5 | 1.58× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 950.0 | 600.0 | 1.58× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 950.0 | 600.0 | 1.58× faster |
| array | 3 elements | 221.5 | 139.7 | 1.59× faster |
| Output reuse: rint | 512 × 3, float64 | 460.0 | 290.0 | 1.59× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,250.0 | 8,350.0 | 1.59× faster |
| expm1 | 1,024 elements | 2,971.5 | 1,871.0 | 1.59× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,700.0 | 1.59× faster |
| integer greater | 1,024 elements, int64 | 450.2 | 283.2 | 1.59× faster |
| ndim | 3 elements | 155.0 | 97.5 | 1.59× faster |
| Arguments: take clip | 8 × 3, float64 | 700.0 | 440.0 | 1.59× faster |
| Output reuse: log10 | 8 × 3, float64 | 350.0 | 220.0 | 1.59× faster |
| Output reuse: arcsin | 8 × 3, float64 | 350.0 | 220.0 | 1.59× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 12,900.0 | 8,100.0 | 1.59× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 12,900.0 | 8,100.0 | 1.59× faster |
| negative | 1,024 elements | 419.7 | 263.5 | 1.59× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 670.0 | 420.0 | 1.60× faster |
| ndim | 1,024 elements | 154.0 | 96.5 | 1.60× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,100.0 | 5,700.0 | 1.60× faster |
| concatenate | 3 elements | 433.0 | 271.0 | 1.60× faster |
| cos | 1,024 elements | 2,845.0 | 1,779.8 | 1.60× faster |
| fromiter | 3 elements | 391.0 | 244.5 | 1.60× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 400.0 | 250.0 | 1.60× faster |
| integer operator.not equal | 1,024 elements, int64 | 488.0 | 305.0 | 1.60× faster |
| Output reuse: log1p | 8 × 3, float64 | 360.0 | 225.0 | 1.60× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,200.0 | 3,250.0 | 1.60× faster |
| Output reuse: signbit | 512 × 3, float64 | 400.0 | 250.0 | 1.60× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,650.0 | 1,650.0 | 1.61× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,350.0 | 8,300.0 | 1.61× faster |
| absolute | 1,024 elements | 425.6 | 264.0 | 1.61× faster |
| sqrt | 1,024 elements | 626.0 | 388.3 | 1.61× faster |
| abs | 1,024 elements | 425.5 | 263.9 | 1.61× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 670.0 | 415.0 | 1.61× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,300.0 | 1.62× faster |
| fabs | 3 elements | 253.5 | 156.5 | 1.62× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,800.0 | 7,900.0 | 1.62× faster |
| Output reuse: round | 512 × 3, float64 | 860.0 | 530.0 | 1.62× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 650.0 | 400.0 | 1.62× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 650.0 | 400.0 | 1.62× faster |
| squeeze | 1 × 3 | 248.5 | 152.5 | 1.63× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,800.0 | 7,850.0 | 1.63× faster |
| var | 3 elements | 4,567.5 | 2,796.5 | 1.63× faster |
| Output reuse: divide | 512 × 3, float64 | 670.0 | 410.0 | 1.63× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 670.0 | 410.0 | 1.63× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 2,200.0 | 1.64× faster |
| Output reuse: minimum | 512 × 3, float64 | 900.0 | 550.0 | 1.64× faster |
| vecdot | 1,024 elements | 886.0 | 540.5 | 1.64× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,000.0 | 3,050.0 | 1.64× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,400.0 | 1.64× faster |
| sqrt out | 512 elements | 460.0 | 280.0 | 1.64× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,150.0 | 8,000.0 | 1.64× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,800.0 | 1,700.0 | 1.65× faster |
| where(condition): 1d | 8 elements | 280.0 | 170.0 | 1.65× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,800.0 | 1,700.0 | 1.65× faster |
| Output reuse: radians | 8 × 3, float64 | 280.0 | 170.0 | 1.65× faster |
| around.decimals | 1,024 elements | 2,166.0 | 1,314.5 | 1.65× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,300.0 | 2,000.0 | 1.65× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 330.0 | 200.0 | 1.65× faster |
| round.decimals | 1,024 elements | 2,162.5 | 1,310.5 | 1.65× faster |
| prod | 1,024 elements | 2,162.5 | 1,308.0 | 1.65× faster |
| Output reuse: maximum | 512 × 3, float64 | 910.0 | 550.0 | 1.65× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,925.1 | 2,368.8 | 1.66× faster |
| var | 1,024 elements | 5,518.5 | 3,326.5 | 1.66× faster |
| empty like | 3 elements | 205.0 | 123.5 | 1.66× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,245.0 | 750.0 | 1.66× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,200.0 | 7,950.0 | 1.66× faster |
| fmin | 3 elements | 283.5 | 170.5 | 1.66× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,630.0 | 17,800.0 | 1.66× faster |
| subtract | 1,024 elements | 490.6 | 294.6 | 1.67× faster |
| add | 1,024 elements | 492.3 | 295.5 | 1.67× faster |
| Array method: copy | 3 elements | 164.3 | 98.6 | 1.67× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 500.0 | 300.0 | 1.67× faster |
| in-place floor divide | 3 elements | 500.0 | 300.0 | 1.67× faster |
| Output reuse: sinh | 8 × 3, float64 | 350.0 | 210.0 | 1.67× faster |
| fmax | 3 elements | 282.5 | 169.5 | 1.67× faster |
| flip | 1,024 elements | 331.0 | 198.5 | 1.67× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,520.0 | 910.0 | 1.67× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,960.0 | 1,170.0 | 1.68× faster |
| multiply | 1,024 elements | 497.2 | 294.8 | 1.69× faster |
| rint | 3 elements | 246.5 | 146.0 | 1.69× faster |
| Array method: flatten | 3 elements | 166.0 | 98.3 | 1.69× faster |
| Output reuse: clip | 512 × 3, float64 | 2,280.0 | 1,350.0 | 1.69× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,300.0 | 1.69× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,300.0 | 1.69× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,340.0 | 790.0 | 1.70× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 850.0 | 500.0 | 1.70× faster |
| integer operator.less | 1,024 elements, int64 | 456.7 | 268.5 | 1.70× faster |
| atleast 1d | 3 elements | 226.5 | 133.0 | 1.70× faster |
| logical not | 1,024 elements | 673.5 | 395.4 | 1.70× faster |
| arange | 1,024 elements | 449.4 | 263.8 | 1.70× faster |
| integer operator.equal | 1,024 elements, int64 | 457.4 | 268.2 | 1.71× faster |
| atleast 1d | 1,024 elements | 227.5 | 133.0 | 1.71× faster |
| integer operator.less equal | 1,024 elements, int64 | 459.9 | 268.7 | 1.71× faster |
| exp | 3 elements | 256.0 | 149.5 | 1.71× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 350.0 | 1.71× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 350.0 | 1.71× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 2,100.0 | 1.71× faster |
| integer operator.greater equal | 1,024 elements, int64 | 460.8 | 268.7 | 1.71× faster |
| expm1 | 3 elements | 256.5 | 149.5 | 1.72× faster |
| ones | 1,024 elements | 720.5 | 418.4 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 1,800.0 | 1.72× faster |
| integer floor divide | 3 elements, int64 | 250.4 | 145.2 | 1.72× faster |
| integer operator.greater | 1,024 elements, int64 | 461.5 | 267.1 | 1.73× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 900.0 | 520.0 | 1.73× faster |
| tan | 1,024 elements | 3,717.8 | 2,147.9 | 1.73× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,600.0 | 6,100.0 | 1.74× faster |
| log1p | 3 elements | 259.0 | 149.0 | 1.74× faster |
| flip | 3 elements | 346.0 | 198.5 | 1.74× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,360.0 | 780.0 | 1.74× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,300.0 | 5,900.0 | 1.75× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 700.0 | 400.0 | 1.75× faster |
| in-place left shift | 1,024 elements | 700.0 | 400.0 | 1.75× faster |
| in-place right shift | 1,024 elements | 700.0 | 400.0 | 1.75× faster |
| diagonal | 32 × 32 | 475.5 | 271.5 | 1.75× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,700.0 | 6,100.0 | 1.75× faster |
| Arguments: take wrap | 8 × 3, float64 | 720.0 | 410.0 | 1.76× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,200.0 | 5,800.0 | 1.76× faster |
| Output reuse: take | 8 × 3, float64 | 1,020.0 | 580.0 | 1.76× faster |
| deg2rad | 3 elements | 226.2 | 128.6 | 1.76× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,550.0 | 880.0 | 1.76× faster |
| Output reuse: amax | 512 × 3, float64 | 9,290.0 | 5,265.0 | 1.76× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 1,700.0 | 1.76× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,000.0 | 1,700.0 | 1.76× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,000.0 | 1,700.0 | 1.76× faster |
| diagonal | 1 × 3 | 475.0 | 269.0 | 1.77× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 8,300.0 | 4,700.0 | 1.77× faster |
| Array protocol: unpickle | 3 int64 elements | 2,013.9 | 1,140.1 | 1.77× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,650.0 | 1,500.0 | 1.77× faster |
| logical xor | 3 elements | 249.0 | 140.8 | 1.77× faster |
| Output reuse: abs | 512 × 3, float64 | 460.0 | 260.0 | 1.77× faster |
| log | 3 elements | 258.5 | 146.0 | 1.77× faster |
| fmin.different | 3 elements | 256.5 | 144.5 | 1.78× faster |
| integer less | 3 elements, int64 | 251.0 | 141.3 | 1.78× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 1,800.0 | 1.78× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 1,800.0 | 1.78× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,350.0 | 1.78× faster |
| integer less equal | 3 elements, int64 | 250.6 | 140.8 | 1.78× faster |
| less | 3 elements | 255.3 | 143.3 | 1.78× faster |
| sinh | 3 elements | 264.0 | 148.0 | 1.78× faster |
| size | 3 elements | 183.0 | 102.5 | 1.79× faster |
| integer power | 3 elements, int64 | 249.8 | 139.9 | 1.79× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,400.0 | 1.79× faster |
| integer equal | 3 elements, int64 | 250.3 | 140.1 | 1.79× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,400.0 | 1,900.0 | 1.79× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,400.0 | 1,900.0 | 1.79× faster |
| integer pow | 3 elements, int64 | 251.9 | 140.5 | 1.79× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,050.0 | 1,700.0 | 1.79× faster |
| Output reuse: floor divide | 8 × 3, float64 | 610.0 | 340.0 | 1.79× faster |
| integer not equal | 3 elements, int64 | 250.5 | 139.6 | 1.79× faster |
| integer greater | 3 elements, int64 | 254.5 | 141.8 | 1.79× faster |
| degrees | 3 elements | 229.1 | 127.6 | 1.80× faster |
| less equal | 3 elements | 256.5 | 142.7 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 900.0 | 500.0 | 1.80× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 900.0 | 500.0 | 1.80× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 500.0 | 1.80× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 500.0 | 1.80× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| Output reuse: left shift | 8 × 3, int64 | 450.0 | 250.0 | 1.80× faster |
| Output reuse: right shift | 8 × 3, int64 | 450.0 | 250.0 | 1.80× faster |
| Output reuse: negative | 512 × 3, float64 | 450.0 | 250.0 | 1.80× faster |
| log1p | 1,024 elements | 4,900.5 | 2,720.5 | 1.80× faster |
| 3D vector component-wise division | pre-existing rows | 260.6 | 144.6 | 1.80× faster |
| Output reuse: power | 8 × 3, float64 | 550.0 | 305.0 | 1.80× faster |
| bitwise xor | 3 elements | 248.0 | 137.5 | 1.80× faster |
| equal | 3 elements | 255.9 | 141.8 | 1.80× faster |
| radians | 3 elements | 228.5 | 126.5 | 1.81× faster |
| log2 | 3 elements | 263.0 | 145.5 | 1.81× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,350.0 | 1,300.0 | 1.81× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,350.0 | 1,300.0 | 1.81× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,350.0 | 1,300.0 | 1.81× faster |
| rad2deg | 3 elements | 230.2 | 127.2 | 1.81× faster |
| arcsin | 3 elements | 262.5 | 145.0 | 1.81× faster |
| Arguments: searchsorted right | 512 elements | 670.0 | 370.0 | 1.81× faster |
| left shift | 3 elements | 246.5 | 136.1 | 1.81× faster |
| size | 1,024 elements | 183.0 | 101.0 | 1.81× faster |
| Output reuse: less equal | 512 × 3, float64 | 780.0 | 430.0 | 1.81× faster |
| full | 1,024 elements | 661.5 | 364.5 | 1.81× faster |
| arctan | 3 elements | 268.0 | 147.5 | 1.82× faster |
| logical or | 3 elements | 252.4 | 138.9 | 1.82× faster |
| integer greater equal | 3 elements, int64 | 256.2 | 140.8 | 1.82× faster |
| where(condition): 2d | 8 × 2 | 455.0 | 250.0 | 1.82× faster |
| bincount | 3 elements | 261.5 | 143.5 | 1.82× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 1,700.0 | 1.82× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,700.0 | 1.82× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 1,700.0 | 1.82× faster |
| greater equal | 3 elements | 258.8 | 141.9 | 1.82× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 32,355.0 | 17,740.0 | 1.82× faster |
| bitwise and | 3 elements | 251.2 | 137.7 | 1.82× faster |
| 2D vector component-wise division | pre-existing rows | 257.8 | 141.3 | 1.82× faster |
| arcsinh | 3 elements | 266.5 | 146.0 | 1.83× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,200.0 | 2,300.0 | 1.83× faster |
| Array method: astype | 3 elements | 203.6 | 111.4 | 1.83× faster |
| Array method: flatten | 1,024 elements | 333.6 | 182.5 | 1.83× faster |
| right shift | 3 elements | 247.4 | 135.2 | 1.83× faster |
| greater | 3 elements | 258.2 | 141.1 | 1.83× faster |
| not equal | 3 elements | 258.6 | 141.2 | 1.83× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,070.0 | 3,860.0 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,100.0 | 600.0 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| Output reuse: not equal | 512 × 3, float64 | 770.0 | 420.0 | 1.83× faster |
| Output reuse: greater equal | 512 × 3, float64 | 770.0 | 420.0 | 1.83× faster |
| Output reuse: equal | 512 × 3, float64 | 780.0 | 425.0 | 1.84× faster |
| Output reuse: less | 512 × 3, float64 | 780.0 | 425.0 | 1.84× faster |
| Array method: copy | 1,024 elements | 333.6 | 181.3 | 1.84× faster |
| isfinite | 1,024 elements | 426.0 | 231.5 | 1.84× faster |
| square | 1,024 elements | 453.0 | 246.0 | 1.84× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 1,900.0 | 1.84× faster |
| integer remainder | 3 elements, int64 | 257.0 | 139.3 | 1.84× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| sqrt out | 8 elements | 240.0 | 130.0 | 1.85× faster |
| integer add | 3 elements, int64 | 246.7 | 133.6 | 1.85× faster |
| integer mod | 3 elements, int64 | 257.8 | 139.1 | 1.85× faster |
| log10 | 3 elements | 268.0 | 144.5 | 1.85× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 650.0 | 350.0 | 1.86× faster |
| Output reuse: abs | 8 × 3, float64 | 260.0 | 140.0 | 1.86× faster |
| Output reuse: sign | 8 × 3, float64 | 260.0 | 140.0 | 1.86× faster |
| Output reuse: greater | 512 × 3, float64 | 780.0 | 420.0 | 1.86× faster |
| copysign | 1,024 elements | 725.0 | 390.0 | 1.86× faster |
| bitwise or | 3 elements | 253.2 | 136.2 | 1.86× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 16,000.0 | 8,600.0 | 1.86× faster |
| bitwise or | 1,024 elements | 476.6 | 255.5 | 1.87× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,190.0 | 17,790.0 | 1.87× faster |
| sign | 1,024 elements | 958.7 | 513.8 | 1.87× faster |
| sin out | 8 elements | 280.0 | 150.0 | 1.87× faster |
| bitwise xor | 1,024 elements | 474.7 | 254.3 | 1.87× faster |
| not equal | 1,024 elements | 596.5 | 319.2 | 1.87× faster |
| Output reuse: amin | 512 × 3, float64 | 9,300.0 | 4,970.0 | 1.87× faster |
| Arguments: bincount weights | 8 elements | 365.0 | 195.0 | 1.87× faster |
| unique: return counts | 512 elements | 7,195.0 | 3,840.0 | 1.87× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 400.0 | 1.88× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 400.0 | 1.88× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 400.0 | 1.88× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 750.0 | 400.0 | 1.88× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 310.0 | 165.0 | 1.88× faster |
| concatenate | 1,024 elements | 870.5 | 463.0 | 1.88× faster |
| Output reuse: sin | 8 × 3, float64 | 320.0 | 170.0 | 1.88× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,800.0 | 1.89× faster |
| isscalar | 1,024 elements | 431.0 | 228.0 | 1.89× faster |
| integer multiply | 3 elements, int64 | 251.5 | 132.7 | 1.90× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 33,650.0 | 17,750.0 | 1.90× faster |
| bitwise and | 1,024 elements | 486.3 | 255.7 | 1.90× faster |
| Arguments: sort descending | 512 × 3, float64 | 8,360.0 | 4,390.0 | 1.90× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 400.0 | 210.0 | 1.90× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,050.0 | 550.0 | 1.91× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| nanmax | 1,024 elements, finite/NaN | 1,781.0 | 929.0 | 1.92× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| Output reuse: sqrt | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| Output reuse: floor | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| Output reuse: ceil | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| Output reuse: rint | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| Output reuse: isnan | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| Output reuse: signbit | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| Output reuse: invert | 8 × 3, int64 | 250.0 | 130.0 | 1.92× faster |
| integer subtract | 3 elements, int64 | 255.4 | 132.7 | 1.92× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,350.0 | 1.93× faster |
| ceil | 3 elements | 234.5 | 121.7 | 1.93× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| isinf | 3 elements | 257.0 | 133.0 | 1.93× faster |
| divmod | 1,024 elements | 7,868.0 | 4,068.0 | 1.93× faster |
| floor | 3 elements | 230.2 | 119.0 | 1.93× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| Output reuse: tan | 8 × 3, float64 | 330.0 | 170.0 | 1.94× faster |
| nanmin | 1,024 elements, finite/NaN | 1,793.5 | 923.5 | 1.94× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,450.0 | 2,800.0 | 1.95× faster |
| isfinite | 3 elements | 257.0 | 132.0 | 1.95× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 1,900.0 | 1.95× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 1,900.0 | 1.95× faster |
| signbit | 3 elements | 260.0 | 133.5 | 1.95× faster |
| integer subtract | 1,024 elements, int64 | 489.0 | 251.0 | 1.95× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,500.0 | 5,900.0 | 1.95× faster |
| logical and | 3 elements | 259.9 | 133.1 | 1.95× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,150.0 | 1,100.0 | 1.95× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,150.0 | 1,100.0 | 1.95× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,150.0 | 5,700.0 | 1.96× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,600.0 | 4,900.0 | 1.96× faster |
| Output reuse: copysign | 512 × 3, float64 | 960.0 | 490.0 | 1.96× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,000.0 | 5,100.0 | 1.96× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,550.0 | 1,300.0 | 1.96× faster |
| signbit | 1,024 elements | 411.0 | 209.5 | 1.96× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,500.0 | 2,800.0 | 1.96× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,500.0 | 2,800.0 | 1.96× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,500.0 | 2,800.0 | 1.96× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,200.0 | 5,700.0 | 1.96× faster |
| operator.divmod | 3 elements | 589.6 | 299.3 | 1.97× faster |
| unique | 1,024 elements | 12,356.0 | 6,263.7 | 1.97× faster |
| log10 | 1,024 elements | 4,726.0 | 2,395.0 | 1.97× faster |
| arctan2 | 1,024 elements | 8,671.1 | 4,383.0 | 1.98× faster |
| squeeze | 1 × 16 × 64 | 239.5 | 121.0 | 1.98× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,700.0 | 4,900.0 | 1.98× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,900.0 | 5,000.0 | 1.98× faster |
| logical and | 1,024 elements | 1,016.8 | 513.1 | 1.98× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 11,500.0 | 5,800.0 | 1.98× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,350.0 | 5,710.0 | 1.99× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 855.0 | 430.0 | 1.99× faster |
| sinh | 1,024 elements | 4,947.5 | 2,486.5 | 1.99× faster |
| isscalar | 3 elements | 443.0 | 222.5 | 1.99× faster |
| isnan | 3 elements | 265.0 | 133.0 | 1.99× faster |
| hypot | 3 elements | 252.7 | 126.7 | 1.99× faster |
| arange | 3 elements | 264.7 | 132.4 | 2.00× faster |
| array split | 1,024 elements | 3,869.5 | 1,935.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 799.9 | 400.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 799.9 | 400.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 600.0 | 300.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,250.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 350.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 300.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 300.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 350.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 350.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11,300.0 | 5,650.0 | 2.00× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,380.0 | 1,190.0 | 2.00× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 450.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 300.0 | 2.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 250.0 | 2.00× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| Arguments: astype dtype | 8 × 3, float64 | 240.0 | 120.0 | 2.00× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 600.0 | 300.0 | 2.00× faster |
| Output reuse: negative | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: positive | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: arccos | 8 × 3, float64 | 340.0 | 170.0 | 2.00× faster |
| Output reuse: isinf | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| operator.floordiv | 3 elements | 263.5 | 131.1 | 2.01× faster |
| full like | 1,024 elements | 810.0 | 401.5 | 2.02× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 495.7 | 245.5 | 2.02× faster |
| integer pow | 1,024 elements, int64 | 1,311.9 | 649.2 | 2.02× faster |
| floor divide | 1,024 elements | 7,519.2 | 3,720.0 | 2.02× faster |
| integer power | 1,024 elements, int64 | 1,312.3 | 649.0 | 2.02× faster |
| repeat | 1,024 elements | 1,665.5 | 823.5 | 2.02× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,585.0 | 1,770.0 | 2.03× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 497.1 | 245.3 | 2.03× faster |
| integer divmod | 3 elements, int64 | 579.3 | 285.6 | 2.03× faster |
| operator.xor | 1,024 elements | 494.3 | 243.4 | 2.03× faster |
| atleast 2d | 3 elements | 394.0 | 194.0 | 2.03× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,240.0 | 610.0 | 2.03× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,100.0 | 3,000.0 | 2.03× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,800.0 | 5,800.0 | 2.03× faster |
| Output reuse: concatenate | 8 × 3, float64 | 570.0 | 280.0 | 2.04× faster |
| Array protocol: pickle | 3 int64 elements | 3,199.5 | 1,571.6 | 2.04× faster |
| sin out | 512 elements | 2,730.0 | 1,340.0 | 2.04× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,650.0 | 1,300.0 | 2.04× faster |
| cos | 3 elements | 229.2 | 112.2 | 2.04× faster |
| Output reuse: divmod | 512 × 3, float64 | 12,790.0 | 6,250.0 | 2.05× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,300.0 | 1,600.0 | 2.06× faster |
| atleast 2d | 1,024 elements | 399.5 | 193.5 | 2.06× faster |
| operator.left shift | 3 elements | 262.4 | 127.0 | 2.07× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 1,500.0 | 2.07× faster |
| rint | 1,024 elements | 457.0 | 221.0 | 2.07× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,900.0 | 1,400.0 | 2.07× faster |
| operator.right shift | 3 elements | 260.7 | 125.8 | 2.07× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,600.0 | 2,700.0 | 2.07× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,350.0 | 2.07× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 810.0 | 390.0 | 2.08× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 810.0 | 390.0 | 2.08× faster |
| Output reuse: isfinite | 8 × 3, float64 | 270.0 | 130.0 | 2.08× faster |
| Output reuse: fmax | 512 × 3, float64 | 810.0 | 390.0 | 2.08× faster |
| Output reuse: fmin | 512 × 3, float64 | 810.0 | 390.0 | 2.08× faster |
| operator.xor | 3 elements | 261.2 | 125.7 | 2.08× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,370.0 | 1,620.0 | 2.08× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 1,200.0 | 2.08× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 980.0 | 470.0 | 2.09× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,960.0 | 940.0 | 2.09× faster |
| integer operator.power | 1,024 elements, int64 | 1,324.3 | 634.7 | 2.09× faster |
| result type | 1,024 elements | 143.3 | 68.6 | 2.09× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,220.0 | 3,935.0 | 2.09× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 241.8 | 115.6 | 2.09× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 335.0 | 160.0 | 2.09× faster |
| result type | 3 elements | 143.4 | 68.3 | 2.10× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,100.0 | 1,000.0 | 2.10× faster |
| Output reuse: add | 512 × 3, float64 | 630.0 | 300.0 | 2.10× faster |
| arctan2 | 3 elements | 268.9 | 127.9 | 2.10× faster |
| linspace: dtype=float64 | 512 samples | 3,280.0 | 1,560.0 | 2.10× faster |
| less | 1,024 elements | 592.1 | 281.6 | 2.10× faster |
| greater equal | 1,024 elements | 594.5 | 282.7 | 2.10× faster |
| equal | 1,024 elements | 597.2 | 283.7 | 2.11× faster |
| integer operator.less equal | 3 elements, int64 | 267.5 | 127.0 | 2.11× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,800.0 | 4,650.0 | 2.11× faster |
| minimum | 3 elements | 255.1 | 121.0 | 2.11× faster |
| less equal | 1,024 elements | 595.7 | 282.3 | 2.11× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,900.0 | 900.0 | 2.11× faster |
| greater | 1,024 elements | 597.8 | 283.0 | 2.11× faster |
| integer multiply | 1,024 elements, int64 | 775.9 | 367.3 | 2.11× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,250.0 | 1,065.0 | 2.11× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,500.0 | 2,600.0 | 2.12× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,500.0 | 2,600.0 | 2.12× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,500.0 | 2,600.0 | 2.12× faster |
| integer operator.bitwise or | 3 elements, int64 | 264.1 | 124.8 | 2.12× faster |
| arccos | 3 elements | 237.3 | 112.1 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,700.0 | 2.12× faster |
| integer operator.power | 3 elements, int64 | 265.5 | 125.1 | 2.12× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,550.0 | 1,200.0 | 2.12× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,550.0 | 1,200.0 | 2.12× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 800.0 | 2.12× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 850.0 | 400.0 | 2.12× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 850.0 | 400.0 | 2.12× faster |
| integer operator.bitwise and | 3 elements, int64 | 265.5 | 124.8 | 2.13× faster |
| Array method: max | 1,024 elements | 505.7 | 237.7 | 2.13× faster |
| integer operator.subtract | 1,024 elements, int64 | 503.9 | 236.7 | 2.13× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,300.0 | 1,550.0 | 2.13× faster |
| integer operator.equal | 3 elements, int64 | 266.9 | 125.2 | 2.13× faster |
| sin | 3 elements | 236.0 | 110.7 | 2.13× faster |
| integer operator.not equal | 3 elements, int64 | 268.2 | 125.8 | 2.13× faster |
| normalize | 1,024 elements | 1,920.7 | 900.5 | 2.13× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 1,500.0 | 2.13× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 1,500.0 | 2.13× faster |
| maximum | 3 elements | 254.1 | 119.1 | 2.13× faster |
| shape | 3 elements | 167.5 | 78.5 | 2.13× faster |
| copy | 3 elements | 324.5 | 152.0 | 2.13× faster |
| integer operator.greater equal | 3 elements, int64 | 268.6 | 125.8 | 2.14× faster |
| integer operator.greater | 3 elements, int64 | 268.4 | 125.7 | 2.14× faster |
| integer operator.less | 3 elements, int64 | 268.5 | 125.4 | 2.14× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 750.0 | 350.0 | 2.14× faster |
| ones like | 1,024 elements | 949.0 | 442.5 | 2.14× faster |
| copy | 1,024 elements | 517.0 | 241.0 | 2.15× faster |
| Output reuse: hypot | 8 × 3, float64 | 440.0 | 205.0 | 2.15× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,050.0 | 1,420.0 | 2.15× faster |
| around.decimals | 3 elements | 1,427.5 | 664.5 | 2.15× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,150.0 | 1,000.0 | 2.15× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,900.0 | 4,600.0 | 2.15× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,800.0 | 1,300.0 | 2.15× faster |
| Output reuse: fabs | 8 × 3, float64 | 280.0 | 130.0 | 2.15× faster |
| shape | 1,024 elements | 168.0 | 78.0 | 2.15× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,450.0 | 1,600.0 | 2.16× faster |
| tan | 3 elements | 237.6 | 110.1 | 2.16× faster |
| split | 1,024 elements | 4,252.5 | 1,970.5 | 2.16× faster |
| Array method: min | 1,024 elements | 511.1 | 236.8 | 2.16× faster |
| bitwise not | 3 elements | 228.5 | 105.7 | 2.16× faster |
| bitwise invert | 3 elements | 228.9 | 105.7 | 2.17× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 650.0 | 300.0 | 2.17× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 650.0 | 300.0 | 2.17× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 650.0 | 300.0 | 2.17× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 650.0 | 300.0 | 2.17× faster |
| where(condition): 1d | 512 elements | 1,170.0 | 540.0 | 2.17× faster |
| Output reuse: add | 8 × 3, float64 | 390.0 | 180.0 | 2.17× faster |
| Output reuse: multiply | 8 × 3, float64 | 390.0 | 180.0 | 2.17× faster |
| array split | 3 elements | 3,255.5 | 1,501.0 | 2.17× faster |
| invert | 3 elements | 229.1 | 105.6 | 2.17× faster |
| Output reuse: subtract | 512 × 3, float64 | 630.0 | 290.0 | 2.17× faster |
| Output reuse: multiply | 512 × 3, float64 | 630.0 | 290.0 | 2.17× faster |
| Output reuse: log10 | 512 × 3, float64 | 6,840.0 | 3,140.0 | 2.18× faster |
| integer negative | 3 elements, int64 | 229.4 | 105.2 | 2.18× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,250.0 | 4,700.0 | 2.18× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,400.0 | 1,100.0 | 2.18× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,100.0 | 2.18× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,100.0 | 2.18× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,100.0 | 2.18× faster |
| Output reuse: floor divide | 512 × 3, float64 | 12,510.0 | 5,710.0 | 2.19× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,300.0 | 4,700.0 | 2.19× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 550.0 | 250.0 | 2.20× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 990.0 | 450.0 | 2.20× faster |
| integer operator.add | 3 elements, int64 | 260.0 | 118.1 | 2.20× faster |
| logical not | 3 elements | 233.7 | 105.9 | 2.21× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 1,450.0 | 2.21× faster |
| linalg.norm | 1,024 elements | 1,219.8 | 552.5 | 2.21× faster |
| integer operator.remainder | 3 elements, int64 | 270.3 | 122.3 | 2.21× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,400.0 | 2.21× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,020.0 | 460.0 | 2.22× faster |
| round.decimals | 3 elements | 1,465.5 | 660.5 | 2.22× faster |
| integer operator.multiply | 3 elements, int64 | 261.1 | 117.6 | 2.22× faster |
| positive | 3 elements | 233.0 | 104.9 | 2.22× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,000.0 | 900.0 | 2.22× faster |
| integer positive | 3 elements, int64 | 232.5 | 104.6 | 2.22× faster |
| sign | 3 elements | 235.4 | 105.8 | 2.22× faster |
| integer abs | 3 elements, int64 | 231.9 | 103.8 | 2.23× faster |
| integer absolute | 3 elements, int64 | 232.5 | 103.8 | 2.24× faster |
| integer operator.multiply | 1,024 elements, int64 | 792.2 | 352.7 | 2.25× faster |
| variable-count repeat | 8 elements, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 450.0 | 200.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,200.0 | 2.25× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 295.0 | 131.0 | 2.25× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,000.0 | 6,200.0 | 2.26× faster |
| integer minimum | 3 elements, int64 | 247.7 | 109.6 | 2.26× faster |
| integer positive | 1,024 elements, int64 | 427.2 | 189.0 | 2.26× faster |
| split | 3 elements | 3,691.5 | 1,632.5 | 2.26× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,300.0 | 1,900.0 | 2.26× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 750.0 | 2.27× faster |
| Arguments: take clip | 512 × 3, float64 | 3,700.0 | 1,630.0 | 2.27× faster |
| Arguments: tobytes order | 8 × 3, float64 | 250.0 | 110.0 | 2.27× faster |
| sin | 1,024 elements | 4,107.7 | 1,806.9 | 2.27× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,800.0 | 6,950.0 | 2.27× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,700.0 | 6,900.0 | 2.28× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,700.0 | 6,900.0 | 2.28× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,700.0 | 6,900.0 | 2.28× faster |
| integer operator.subtract | 3 elements, int64 | 269.9 | 118.3 | 2.28× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 8,900.0 | 3,900.0 | 2.28× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,300.0 | 6,700.0 | 2.28× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,300.0 | 6,700.0 | 2.28× faster |
| integer maximum | 3 elements, int64 | 250.4 | 109.6 | 2.28× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 350.0 | 2.29× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 350.0 | 2.29× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 350.0 | 2.29× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 350.0 | 2.29× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 350.0 | 2.29× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 800.0 | 350.0 | 2.29× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,100.0 | 6,600.0 | 2.29× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,030.0 | 450.0 | 2.29× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 14,200.0 | 6,200.0 | 2.29× faster |
| Output reuse: subtract | 8 × 3, float64 | 390.0 | 170.0 | 2.29× faster |
| Output reuse: divide | 8 × 3, float64 | 390.0 | 170.0 | 2.29× faster |
| Output reuse: fmax | 8 × 3, float64 | 390.0 | 170.0 | 2.29× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,350.0 | 2.30× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,300.0 | 1,000.0 | 2.30× faster |
| transpose | 1 × 3 | 281.0 | 122.0 | 2.30× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,000.0 | 3,900.0 | 2.31× faster |
| Arguments: interp period | 512 elements | 10,880.0 | 4,710.0 | 2.31× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,250.0 | 6,600.0 | 2.31× faster |
| Output reuse: sinh | 512 × 3, float64 | 7,165.0 | 3,100.0 | 2.31× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,850.0 | 800.0 | 2.31× faster |
| bool | scalar 3 | 176.0 | 76.0 | 2.32× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,020.0 | 440.0 | 2.32× faster |
| transpose | 16 × 64 | 283.0 | 122.0 | 2.32× faster |
| linspace: retstep=True | 512 samples | 3,040.0 | 1,310.0 | 2.32× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,550.0 | 2.32× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 700.0 | 300.0 | 2.33× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,200.0 | 1,800.0 | 2.33× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,100.0 | 3,900.0 | 2.33× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,900.0 | 2,100.0 | 2.33× faster |
| in-place bitwise or | 1,024 elements | 700.0 | 300.0 | 2.33× faster |
| 3D vector absolute value | pre-existing rows | 233.8 | 99.9 | 2.34× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,050.0 | 1,300.0 | 2.35× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 400.0 | 170.0 | 2.35× faster |
| Output reuse: fmin | 8 × 3, float64 | 400.0 | 170.0 | 2.35× faster |
| indices | 32 × 32 | 2,349.0 | 998.0 | 2.35× faster |
| arcsinh | 1,024 elements | 6,728.0 | 2,858.0 | 2.35× faster |
| abs | 3 elements | 235.3 | 99.9 | 2.36× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| bool | scalar 1,024 | 181.5 | 77.0 | 2.36× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,200.0 | 3,900.0 | 2.36× faster |
| count nonzero | 3 elements | 218.5 | 92.5 | 2.36× faster |
| absolute | 3 elements | 236.4 | 100.0 | 2.36× faster |
| unravel index | 3 elements | 512.5 | 216.5 | 2.37× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 640.0 | 270.0 | 2.37× faster |
| sqrt | 3 elements | 227.4 | 95.9 | 2.37× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,525.0 | 5,280.0 | 2.37× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 950.0 | 400.0 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 950.0 | 400.0 | 2.38× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 950.0 | 400.0 | 2.38× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 950.0 | 400.0 | 2.38× faster |
| Array method: all | 1,024 elements | 1,142.5 | 480.1 | 2.38× faster |
| 2D vector absolute value | pre-existing rows | 236.2 | 99.2 | 2.38× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| Output reuse: round | 8 × 3, float64 | 620.0 | 260.0 | 2.38× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 550.0 | 230.0 | 2.39× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,700.0 | 2,800.0 | 2.39× faster |
| frombuffer.offset | 1,024 elements | 322.5 | 134.5 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 600.0 | 250.0 | 2.40× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,900.0 | 6,600.1 | 2.41× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,900.0 | 6,600.0 | 2.41× faster |
| isclose | 1,024 elements | 10,744.0 | 4,456.5 | 2.41× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 16,000.0 | 6,600.0 | 2.42× faster |
| negative | 3 elements | 234.5 | 96.6 | 2.43× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,700.0 | 700.0 | 2.43× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,600.0 | 6,400.0 | 2.44× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 390.0 | 160.0 | 2.44× faster |
| Output reuse: remainder | 8 × 3, float64 | 610.0 | 250.0 | 2.44× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,300.0 | 1,350.0 | 2.44× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 899.9 | 2.44× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,900.0 | 6,500.0 | 2.45× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,370.0 | 560.0 | 2.45× faster |
| linspace: dtype=bool | 512 samples | 3,720.0 | 1,520.0 | 2.45× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,900.0 | 2,000.0 | 2.45× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,100.0 | 2.45× faster |
| Arguments: index range | 512 × 3, float64 | 17,160.0 | 6,990.0 | 2.45× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,500.0 | 6,300.0 | 2.46× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| integer operator.invert | 3 elements, int64 | 241.1 | 97.9 | 2.46× faster |
| integer operator.positive | 1,024 elements, int64 | 440.0 | 178.4 | 2.47× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 1,500.0 | 2.47× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 1,500.0 | 2.47× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,300.0 | 930.0 | 2.47× faster |
| frombuffer.offset | 3 elements | 333.0 | 134.5 | 2.48× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,600.0 | 6,300.0 | 2.48× faster |
| 2D vector unary plus | pre-existing rows | 240.1 | 96.9 | 2.48× faster |
| where | 1,024 elements | 1,104.8 | 445.8 | 2.48× faster |
| column stack | 1,024 elements | 2,255.5 | 907.5 | 2.49× faster |
| fliplr | 3 elements | 262.5 | 105.5 | 2.49× faster |
| Array method: max | 3 elements | 376.4 | 151.0 | 2.49× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,400.0 | 2.50× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,400.0 | 2.50× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 400.0 | 2.50× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| in-place mod | 3 elements | 500.0 | 200.0 | 2.50× faster |
| in-place bitwise and | 3 elements | 500.0 | 200.0 | 2.50× faster |
| in-place left shift | 3 elements | 500.0 | 200.0 | 2.50× faster |
| mod | 1,024 elements | 7,532.7 | 3,008.0 | 2.50× faster |
| Output reuse: sum | 512 × 3, float64 | 4,190.0 | 1,670.0 | 2.51× faster |
| integer operator.negative | 3 elements, int64 | 244.1 | 97.2 | 2.51× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,600.0 | 6,200.0 | 2.52× faster |
| nonzero | 3 elements | 390.0 | 155.0 | 2.52× faster |
| Output reuse: vecdot | 8 × 3, float64 | 730.0 | 290.0 | 2.52× faster |
| Array method: min | 3 elements | 379.7 | 150.3 | 2.53× faster |
| 3D vector unary plus | pre-existing rows | 244.2 | 96.6 | 2.53× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 11,900.0 | 4,700.0 | 2.53× faster |
| linspace: dtype=int64 | 512 samples | 4,090.0 | 1,615.0 | 2.53× faster |
| remainder | 1,024 elements | 7,532.7 | 2,971.8 | 2.53× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,300.0 | 1,300.0 | 2.54× faster |
| take | 1,024 elements | 2,459.0 | 963.0 | 2.55× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 900.0 | 2.56× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,420.0 | 2,890.0 | 2.57× faster |
| integer operator.positive | 3 elements, int64 | 246.4 | 95.9 | 2.57× faster |
| logical or | 1,024 elements | 1,010.4 | 393.0 | 2.57× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 700.0 | 2.57× faster |
| fliplr | 1,024 elements | 270.0 | 105.0 | 2.57× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,700.0 | 2,600.0 | 2.58× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,560.0 | 990.0 | 2.59× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 9,820.0 | 3,790.0 | 2.59× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,350.0 | 2.59× faster |
| logical xor | 1,024 elements | 918.5 | 354.1 | 2.59× faster |
| Output reuse: maximum | 8 × 3, float64 | 390.0 | 150.0 | 2.60× faster |
| linspace: array endpoints, axis=1 | 512 samples | 11,775.0 | 4,520.0 | 2.61× faster |
| integer operator.absolute | 3 elements, int64 | 244.8 | 93.8 | 2.61× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,880.0 | 720.0 | 2.61× faster |
| intp | scalar 1,024 | 197.0 | 75.0 | 2.63× faster |
| int64 | scalar 1,024 | 197.5 | 75.0 | 2.63× faster |
| intp | scalar 3 | 197.5 | 75.0 | 2.63× faster |
| Array protocol: iter | 1,024 int64 elements | 19,360.0 | 7,348.5 | 2.63× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 4,200.0 | 2.64× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 11,400.0 | 4,300.0 | 2.65× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,745.0 | 7,420.7 | 2.66× faster |
| sum method: out | 8 × 4 × 3, float64 | 985.0 | 370.0 | 2.66× faster |
| variable-count repeat | 8 elements, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| variable-count repeat | 8 elements, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 800.0 | 300.0 | 2.67× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 750.0 | 2.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,400.0 | 900.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 800.0 | 300.0 | 2.67× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 800.0 | 300.0 | 2.67× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 800.0 | 300.0 | 2.67× faster |
| in-place power | 1,024 elements | 800.0 | 300.0 | 2.67× faster |
| Arguments: tobytes order | 512 × 3, float64 | 960.0 | 360.0 | 2.67× faster |
| reshape | 1,024 elements | 453.0 | 169.5 | 2.67× faster |
| array equiv | 3 elements | 1,060.0 | 396.0 | 2.68× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 375.0 | 140.0 | 2.68× faster |
| empty like | 1,024 elements | 322.5 | 120.0 | 2.69× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 4,500.0 | 2.69× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,300.0 | 2.69× faster |
| integer divide | 1,024 elements, int64 | 1,697.4 | 630.3 | 2.69× faster |
| integer true divide | 1,024 elements, int64 | 1,697.6 | 630.1 | 2.69× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| Array method: prod | 3 elements | 449.5 | 165.0 | 2.72× faster |
| allclose | 1,024 elements | 11,919.0 | 4,373.5 | 2.73× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 505.3 | 184.9 | 2.73× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,100.0 | 1,500.0 | 2.73× faster |
| Output reuse: minimum | 8 × 3, float64 | 410.0 | 150.0 | 2.73× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 505.3 | 184.1 | 2.74× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,000.0 | 4,000.0 | 2.75× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,100.0 | 400.0 | 2.75× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 400.0 | 2.75× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 400.0 | 2.75× faster |
| int64 | scalar 3 | 207.0 | 75.0 | 2.76× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 509.0 | 184.2 | 2.76× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 510.0 | 183.2 | 2.78× faster |
| matmul | 1,024 elements | 908.0 | 326.1 | 2.78× faster |
| Output reuse: copysign | 8 × 3, float64 | 390.0 | 140.0 | 2.79× faster |
| Output reuse: greater equal | 8 × 3, float64 | 390.0 | 140.0 | 2.79× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,150.0 | 4,000.0 | 2.79× faster |
| arccos | 1,024 elements | 4,317.9 | 1,548.0 | 2.79× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,600.0 | 3,800.0 | 2.79× faster |
| Array method: sum | 1,024 elements | 582.6 | 208.8 | 2.79× faster |
| array equal | 3 elements | 893.0 | 320.0 | 2.79× faster |
| 2D vector addition | indexed row, tuple as right operand | 514.3 | 184.0 | 2.80× faster |
| diag | 32 elements | 985.0 | 352.0 | 2.80× faster |
| divmod | 3 elements | 599.1 | 213.8 | 2.80× faster |
| 3D vector negation | pre-existing rows | 246.9 | 88.1 | 2.80× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,720.1 | 612.5 | 2.81× faster |
| linspace: endpoint=False | 512 samples | 2,840.0 | 1,010.0 | 2.81× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,800.0 | 1,700.0 | 2.82× faster |
| unravel index | 1,024 elements | 1,958.5 | 693.0 | 2.83× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 531.9 | 188.1 | 2.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 850.0 | 300.0 | 2.83× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 500.2 | 176.1 | 2.84× faster |
| Arguments: index range | 8 × 3, float64 | 1,250.0 | 440.0 | 2.84× faster |
| Output reuse: clip | 8 × 3, float64 | 1,250.0 | 440.0 | 2.84× faster |
| 2D vector addition | indexed row, tuple as left operand | 520.0 | 182.8 | 2.84× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,300.0 | 2.85× faster |
| squared distance | 1,024 elements | 1,379.8 | 483.7 | 2.85× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,000.0 | 2,100.0 | 2.86× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,000.0 | 700.0 | 2.86× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,000.0 | 350.0 | 2.86× faster |
| Output reuse: equal | 8 × 3, float64 | 400.0 | 140.0 | 2.86× faster |
| Output reuse: less | 8 × 3, float64 | 400.0 | 140.0 | 2.86× faster |
| Output reuse: less equal | 8 × 3, float64 | 400.0 | 140.0 | 2.86× faster |
| Output reuse: greater | 8 × 3, float64 | 400.0 | 140.0 | 2.86× faster |
| Output reuse: var | 512 × 3, float64 | 13,255.0 | 4,635.0 | 2.86× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,260.0 | 790.0 | 2.86× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 532.9 | 186.1 | 2.86× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 512.1 | 178.8 | 2.86× faster |
| array equiv | 1,024 elements | 1,514.0 | 527.5 | 2.87× faster |
| 2D vector negation | pre-existing rows | 250.6 | 87.3 | 2.87× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 534.9 | 186.2 | 2.87× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 260.0 | 90.5 | 2.87× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,150.0 | 400.0 | 2.88× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,150.0 | 400.0 | 2.88× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,700.0 | 3,700.0 | 2.89× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 536.1 | 185.3 | 2.89× faster |
| vstack | 1,024 elements | 1,829.5 | 632.0 | 2.89× faster |
| reshape | 3 elements | 446.0 | 154.0 | 2.90× faster |
| sort | 3 elements, non-monotonic | 582.5 | 201.0 | 2.90× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,710.0 | 4,730.0 | 2.90× faster |
| outer | 1,024 elements | 7,176.0 | 2,472.5 | 2.90× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 930.0 | 320.0 | 2.91× faster |
| 3D vector addition | indexed row, tuple as right operand | 540.2 | 185.7 | 2.91× faster |
| Arguments: reshape copy | 512 × 3, float64 | 990.0 | 340.0 | 2.91× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,500.0 | 1,200.0 | 2.92× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,080.0 | 370.0 | 2.92× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 3D vector addition | indexed row, tuple as left operand | 536.7 | 183.5 | 2.92× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,340.0 | 800.0 | 2.92× faster |
| array equal | 1,024 elements | 1,348.5 | 461.0 | 2.93× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,100.0 | 1,400.0 | 2.93× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,050.0 | 700.0 | 2.93× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,300.0 | 4,200.0 | 2.93× faster |
| Output reuse: not equal | 8 × 3, float64 | 410.0 | 140.0 | 2.93× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 530.3 | 181.0 | 2.93× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,450.0 | 2,200.0 | 2.93× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 440.0 | 150.0 | 2.93× faster |
| diag | 3 elements | 756.5 | 257.0 | 2.94× faster |
| eye | 32 × 32 | 1,020.5 | 346.5 | 2.95× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,680.0 | 570.0 | 2.95× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,900.0 | 2,000.0 | 2.95× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,610.0 | 545.0 | 2.95× faster |
| Array method: any | 3 elements | 755.5 | 255.0 | 2.96× faster |
| Arguments: var correction | 512 × 3, float64 | 13,305.0 | 4,480.0 | 2.97× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,260.0 | 760.0 | 2.97× faster |
| Array method: astype | 1,024 elements | 629.9 | 211.8 | 2.97× faster |
| Arguments: take wrap | 512 × 3, float64 | 4,730.0 | 1,590.0 | 2.97× faster |
| eye | 2 × 2 | 731.5 | 245.5 | 2.98× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 530.8 | 178.1 | 2.98× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,300.0 | 4,460.0 | 2.98× faster |
| column stack | 3 elements | 1,260.0 | 422.5 | 2.98× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,820.0 | 610.0 | 2.98× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,400.0 | 4,490.0 | 2.98× faster |
| where(condition): 2d | 512 × 2 | 4,520.0 | 1,510.0 | 2.99× faster |
| variable-count repeat | 8 elements, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 600.0 | 200.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,800.0 | 1,600.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,000.0 | 2,000.0 | 3.00× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,000.0 | 2,000.0 | 3.00× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,830.0 | 610.0 | 3.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 600.0 | 200.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 600.0 | 200.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 600.0 | 200.0 | 3.00× faster |
| matmul | 3 elements | 469.7 | 156.4 | 3.00× faster |
| clip | 1,024 elements | 1,959.9 | 650.3 | 3.01× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 785.0 | 260.0 | 3.02× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,500.0 | 2,150.0 | 3.02× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,500.0 | 2,150.0 | 3.02× faster |
| 2D vector subtraction | existing row, tuple as right operand | 417.9 | 138.1 | 3.03× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,060.0 | 1,340.0 | 3.03× faster |
| random.rand | 3 elements | 392.0 | 128.5 | 3.05× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 414.9 | 136.0 | 3.05× faster |
| trace | 32 × 32 | 719.0 | 234.0 | 3.07× faster |
| Output reuse: std | 512 × 3, float64 | 13,775.0 | 4,480.0 | 3.07× faster |
| 2D vector addition | existing row, tuple as left operand | 422.0 | 137.2 | 3.08× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| Output reuse: positive | 512 × 3, float64 | 800.0 | 260.0 | 3.08× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,700.0 | 1,850.0 | 3.08× faster |
| diff | 1,024 elements | 1,568.5 | 508.0 | 3.09× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D vector subtraction | existing row, tuple as left operand | 423.8 | 137.1 | 3.09× faster |
| operator.matmul | 1,024 elements | 897.0 | 290.0 | 3.09× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,200.0 | 2,000.0 | 3.10× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,200.0 | 2,000.0 | 3.10× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,200.0 | 2,000.0 | 3.10× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 424.4 | 136.9 | 3.10× faster |
| 2D vector addition | existing row, tuple as right operand | 425.4 | 137.0 | 3.11× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,600.0 | 1,800.0 | 3.11× faster |
| random.rand | 1,024 elements | 3,832.0 | 1,229.5 | 3.12× faster |
| isneginf | 1,024 elements | 1,293.0 | 414.5 | 3.12× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,500.0 | 800.0 | 3.12× faster |
| vstack | 3 elements | 1,336.0 | 427.5 | 3.13× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,345.0 | 750.0 | 3.13× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,700.0 | 1,500.0 | 3.13× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,700.0 | 1,500.0 | 3.13× faster |
| Arguments: index tuple | 512 × 3, float64 | 940.0 | 300.0 | 3.13× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,900.0 | 2,200.0 | 3.14× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,570.0 | 500.0 | 3.14× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 415.9 | 132.4 | 3.14× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,600.0 | 2,100.0 | 3.14× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,300.0 | 2,000.0 | 3.15× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 950.0 | 300.0 | 3.17× faster |
| Arguments: index tuple | 8 × 3, float64 | 950.0 | 300.0 | 3.17× faster |
| 3D vector subtraction | existing row, tuple as right operand | 445.1 | 140.2 | 3.17× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,700.0 | 1,480.0 | 3.18× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,100.0 | 3.18× faster |
| sort | 1,024 elements, non-monotonic, repeated | 12,320.5 | 3,870.0 | 3.18× faster |
| 3D vector addition | existing row, tuple as left operand | 443.7 | 139.2 | 3.19× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,750.0 | 1,800.0 | 3.19× faster |
| Array protocol: iter | 3 int64 elements | 384.2 | 120.2 | 3.20× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 500.0 | 3.20× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,200.0 | 1,000.0 | 3.20× faster |
| Arguments: searchsorted right | 8 elements | 640.0 | 200.0 | 3.20× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 443.2 | 138.2 | 3.21× faster |
| Arguments: std correction | 512 × 3, float64 | 13,885.0 | 4,320.0 | 3.21× faster |
| 3D vector subtraction | existing row, tuple as left operand | 448.1 | 139.3 | 3.22× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,885.0 | 4,310.0 | 3.22× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 900.0 | 3.22× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,900.0 | 900.0 | 3.22× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,800.0 | 1,800.0 | 3.22× faster |
| 3D vector addition | existing row, tuple as right operand | 445.9 | 138.2 | 3.23× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 448.8 | 138.5 | 3.24× faster |
| integer divide | 3 elements, int64 | 525.9 | 162.2 | 3.24× faster |
| Arguments: std ddof | 512 × 3, float64 | 14,045.0 | 4,330.0 | 3.24× faster |
| trace | 1 × 3 | 711.0 | 219.0 | 3.25× faster |
| determinant | 32 × 32 | 6,328.0 | 1,940.0 | 3.26× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,600.0 | 490.0 | 3.27× faster |
| Arguments: reshape copy | 8 × 3, float64 | 720.0 | 220.0 | 3.27× faster |
| diff | 3 elements | 1,261.0 | 384.5 | 3.28× faster |
| integer true divide | 3 elements, int64 | 533.7 | 162.7 | 3.28× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,280.0 | 390.0 | 3.28× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,435.0 | 1,350.0 | 3.29× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,900.0 | 2,100.0 | 3.29× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 14,800.0 | 4,500.0 | 3.29× faster |
| broadcast arrays | 3 elements | 823.0 | 250.0 | 3.29× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,910.0 | 580.0 | 3.29× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,600.0 | 2,000.0 | 3.30× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 422.4 | 127.7 | 3.31× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 431.3 | 130.1 | 3.32× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 443.2 | 133.4 | 3.32× faster |
| broadcast arrays | 1,024 elements | 833.0 | 250.5 | 3.33× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 450.0 | 3.33× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,000.0 | 2,100.0 | 3.33× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,000.0 | 1,800.0 | 3.33× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 15,000.0 | 4,500.0 | 3.33× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,000.0 | 300.0 | 3.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,000.0 | 300.0 | 3.33× faster |
| in-place bitwise xor | 3 elements | 500.0 | 150.0 | 3.33× faster |
| count nonzero | 1,024 elements | 577.5 | 172.5 | 3.35× faster |
| cumprod | 1,024 elements | 4,282.9 | 1,273.8 | 3.36× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,750.0 | 520.0 | 3.37× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,750.0 | 520.0 | 3.37× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 440.6 | 130.8 | 3.37× faster |
| random.uniform | 1,024 elements | 4,646.5 | 1,378.0 | 3.37× faster |
| integer operator.matmul | 3 elements, int64 | 463.1 | 137.0 | 3.38× faster |
| meshgrid | two 32-element vectors | 7,021.0 | 2,070.0 | 3.39× faster |
| Arguments: unique equal nan | 512 elements | 7,700.0 | 2,270.0 | 3.39× faster |
| in-place mod | 1,024 elements | 1,700.0 | 500.0 | 3.40× faster |
| stack | 1,024 elements | 1,847.9 | 543.2 | 3.40× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,100.0 | 1,200.0 | 3.42× faster |
| linalg.det | 32 × 32 | 6,586.8 | 1,923.2 | 3.42× faster |
| Output reuse: mean | 512 × 3, float64 | 5,250.0 | 1,530.0 | 3.43× faster |
| positive | 1,024 elements | 644.6 | 187.8 | 3.43× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,900.0 | 2,000.0 | 3.45× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,450.0 | 1,000.0 | 3.45× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,450.0 | 1,000.0 | 3.45× faster |
| inner | 1,024 elements | 949.0 | 275.0 | 3.45× faster |
| rollaxis | 16 × 64 | 511.0 | 148.0 | 3.45× faster |
| dot | 1,024 elements | 828.8 | 239.8 | 3.46× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 13,500.0 | 3,900.0 | 3.46× faster |
| rollaxis | 1 × 3 | 512.5 | 148.0 | 3.46× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,600.0 | 1,900.0 | 3.47× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,640.0 | 1,330.0 | 3.49× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,600.0 | 1,600.0 | 3.50× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,100.0 | 2,600.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 700.0 | 200.0 | 3.50× faster |
| in-place bitwise and | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| in-place bitwise xor | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,690.0 | 480.0 | 3.52× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,700.0 | 1,900.0 | 3.53× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,700.0 | 1,900.0 | 3.53× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,000.0 | 1,700.0 | 3.53× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,200.0 | 2,600.0 | 3.54× faster |
| Output reuse: stack | 8 × 3, float64 | 1,665.0 | 470.0 | 3.54× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| identity | 32 × 32 | 1,335.0 | 376.5 | 3.55× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,850.0 | 800.0 | 3.56× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,700.0 | 1,600.0 | 3.56× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,030.0 | 1,130.0 | 3.57× faster |
| Output reuse: prod | 512 × 3, float64 | 3,855.0 | 1,080.0 | 3.57× faster |
| moveaxis | 1 × 3 | 1,712.0 | 479.0 | 3.57× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,120.0 | 1,990.0 | 3.58× faster |
| moveaxis | 16 × 64 | 1,709.0 | 477.0 | 3.58× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 13,800.0 | 3,850.0 | 3.58× faster |
| ravel multi index | 3 elements | 648.0 | 180.5 | 3.59× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,240.0 | 1,180.0 | 3.59× faster |
| all | 1,024 elements | 1,568.2 | 435.9 | 3.60× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 900.0 | 250.0 | 3.60× faster |
| distance | 1,024 elements | 1,851.1 | 514.1 | 3.60× faster |
| where | 3 elements | 485.1 | 134.5 | 3.61× faster |
| Output reuse: argmin | 8 × 3, float64 | 650.0 | 180.0 | 3.61× faster |
| Output reuse: argmax | 8 × 3, float64 | 650.0 | 180.0 | 3.61× faster |
| take | 3 elements | 630.0 | 174.0 | 3.62× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,900.0 | 800.0 | 3.62× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,900.0 | 800.0 | 3.62× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 800.0 | 3.62× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,450.0 | 400.0 | 3.62× faster |
| vecdot | 3 elements | 444.0 | 122.0 | 3.64× faster |
| Arguments: astype dtype | 512 × 3, float64 | 910.0 | 250.0 | 3.64× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 810.0 | 220.0 | 3.68× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 950.0 | 3.68× faster |
| flatnonzero | 3 elements | 767.0 | 207.0 | 3.71× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,560.0 | 420.0 | 3.71× faster |
| Output reuse: take | 512 × 3, float64 | 3,460.0 | 930.0 | 3.72× faster |
| full like | 3 elements | 619.5 | 166.0 | 3.73× faster |
| squared length | 1,024 elements | 864.6 | 230.6 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 750.0 | 200.0 | 3.75× faster |
| cross | 1,024 × 3 | 16,597.5 | 4,422.6 | 3.75× faster |
| identity | 2 × 2 | 1,035.0 | 275.5 | 3.76× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,655.0 | 440.0 | 3.76× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,800.0 | 2,600.0 | 3.77× faster |
| Arguments: full like shape | 8 × 3, float64 | 830.0 | 220.0 | 3.77× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,800.0 | 2,850.0 | 3.79× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,630.0 | 430.0 | 3.79× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 9,900.0 | 2,600.0 | 3.81× faster |
| integer operator.true divide | 3 elements, int64 | 545.0 | 142.8 | 3.82× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,145.0 | 300.0 | 3.82× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 765.0 | 200.0 | 3.82× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,425.0 | 1,675.0 | 3.84× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,650.0 | 1,470.0 | 3.84× faster |
| operator.matmul | 3 elements | 467.0 | 121.5 | 3.84× faster |
| full | 3 elements | 486.5 | 126.5 | 3.85× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,700.0 | 1,220.0 | 3.85× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,700.0 | 700.0 | 3.86× faster |
| interp.unordered | 1,024 elements | 41,389.5 | 10,712.0 | 3.86× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,160.0 | 300.0 | 3.87× faster |
| argmax | 1,024 elements | 1,204.5 | 311.0 | 3.87× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,550.0 | 400.0 | 3.88× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,550.0 | 400.0 | 3.88× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,865.0 | 480.0 | 3.89× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,930.0 | 750.0 | 3.91× faster |
| rad2deg | 1,024 elements | 1,210.8 | 309.3 | 3.91× faster |
| degrees | 1,024 elements | 1,211.6 | 309.0 | 3.92× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,610.0 | 410.0 | 3.93× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,800.0 | 2,750.0 | 3.93× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,750.0 | 700.0 | 3.93× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 570.0 | 145.0 | 3.93× faster |
| interp.unordered | 3 elements | 640.0 | 162.5 | 3.94× faster |
| Array protocol: repr | 1,024 int64 elements | 15,756.0 | 3,987.0 | 3.95× faster |
| Arguments: ones like shape | 8 × 3, float64 | 830.0 | 210.0 | 3.95× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,100.0 | 530.0 | 3.96× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,400.0 | 350.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 650.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 350.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 800.0 | 200.0 | 4.00× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,805.0 | 450.0 | 4.01× faster |
| stack | 3 elements | 1,362.6 | 339.7 | 4.01× faster |
| unique: return index | 512 elements | 13,145.0 | 3,275.0 | 4.01× faster |
| broadcast shapes | 1,024 elements | 821.0 | 204.0 | 4.02× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,330.0 | 330.0 | 4.03× faster |
| searchsorted | 3 elements | 593.0 | 147.0 | 4.03× faster |
| broadcast shapes | 3 elements | 825.0 | 204.5 | 4.03× faster |
| broadcast to | 1,024 elements | 1,508.0 | 372.5 | 4.05× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,230.0 | 550.0 | 4.05× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,380.0 | 340.0 | 4.06× faster |
| isposinf | 1,024 elements | 1,680.5 | 414.0 | 4.06× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,850.0 | 700.0 | 4.07× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,140.0 | 280.0 | 4.07× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,775.0 | 435.0 | 4.08× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,410.0 | 1,320.0 | 4.10× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,050.0 | 500.0 | 4.10× faster |
| Array method: sum | 3 elements | 374.7 | 91.1 | 4.11× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,300.0 | 800.0 | 4.12× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,100.0 | 750.0 | 4.13× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| ptp | 1,024 elements | 1,628.5 | 391.5 | 4.16× faster |
| broadcast to | 3 elements | 1,491.0 | 358.0 | 4.16× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,125.0 | 510.0 | 4.17× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,500.0 | 600.0 | 4.17× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,540.0 | 1,325.0 | 4.18× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 500.0 | 4.20× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,770.0 | 420.0 | 4.21× faster |
| repeat | 3 elements | 599.0 | 142.0 | 4.22× faster |
| around | 1,024 elements | 904.0 | 213.5 | 4.23× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,550.0 | 600.0 | 4.25× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,700.0 | 400.0 | 4.25× faster |
| cumsum | 1,024 elements | 4,300.0 | 1,009.5 | 4.26× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 350.0 | 4.29× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 350.0 | 4.29× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 700.0 | 4.29× faster |
| ix  | 1,024 elements | 1,474.3 | 343.9 | 4.29× faster |
| Array method: mean | 1,024 elements | 1,586.5 | 369.5 | 4.29× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,190.0 | 510.0 | 4.29× faster |
| interp | 3 elements | 655.5 | 152.0 | 4.31× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,300.0 | 300.0 | 4.33× faster |
| Array method: all | 3 elements | 647.9 | 149.4 | 4.34× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 500.0 | 4.40× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,650.0 | 600.0 | 4.42× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,650.0 | 600.0 | 4.42× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,650.0 | 600.0 | 4.42× faster |
| Array protocol: contains | 1,024 int64 elements | 1,150.4 | 260.2 | 4.42× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,550.0 | 350.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| hstack | 1,024 elements | 1,462.3 | 330.1 | 4.43× faster |
| round | 1,024 elements | 827.8 | 186.0 | 4.45× faster |
| expand dims | 3 elements | 1,048.0 | 235.0 | 4.46× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 31,125.0 | 6,930.0 | 4.49× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 400.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 400.0 | 4.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,150.0 | 700.0 | 4.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,800.0 | 400.0 | 4.50× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,700.0 | 600.0 | 4.50× faster |
| 2D vector cross product | pre-existing rows | 315.5 | 70.1 | 4.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 399.9 | 4.50× faster |
| ix  | 3 elements | 1,476.5 | 327.9 | 4.50× faster |
| expand dims | 1,024 elements | 1,059.5 | 234.0 | 4.53× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,500.0 | 550.0 | 4.55× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,280.0 | 720.0 | 4.56× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,550.0 | 340.0 | 4.56× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,515.0 | 770.0 | 4.56× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,600.0 | 350.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 350.0 | 4.57× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 350.0 | 4.57× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,200.0 | 480.0 | 4.58× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 31,515.0 | 6,870.0 | 4.59× faster |
| meshgrid | two 3-element vectors | 6,384.0 | 1,385.0 | 4.61× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,520.0 | 760.0 | 4.63× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,510.0 | 325.0 | 4.65× faster |
| nansum | 1,024 elements, finite/NaN | 4,507.5 | 967.0 | 4.66× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,500.0 | 750.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,500.0 | 750.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,570.0 | 550.0 | 4.67× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,900.0 | 620.0 | 4.68× faster |
| argmin | 3 elements | 662.0 | 141.5 | 4.68× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 27,955.0 | 5,960.0 | 4.69× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,580.0 | 550.0 | 4.69× faster |
| ravel multi index | 1,024 elements | 3,696.5 | 779.5 | 4.74× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,900.0 | 400.0 | 4.75× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,900.0 | 400.0 | 4.75× faster |
| argmax | 3 elements | 666.5 | 140.0 | 4.76× faster |
| std | 1,024 elements | 5,908.0 | 1,237.0 | 4.78× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,890.0 | 2,070.0 | 4.78× faster |
| fabs | 1,024 elements | 1,550.5 | 323.0 | 4.80× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,490.0 | 310.0 | 4.81× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,495.0 | 310.0 | 4.82× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,640.0 | 340.0 | 4.82× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,895.0 | 2,050.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,450.0 | 300.0 | 4.83× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 20,300.0 | 4,200.0 | 4.83× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,450.0 | 300.0 | 4.83× faster |
| around | 3 elements | 665.5 | 137.5 | 4.84× faster |
| inner | 3 elements | 520.0 | 107.0 | 4.86× faster |
| Array method: any | 1,024 elements | 1,238.5 | 254.5 | 4.87× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,000.0 | 4,100.0 | 4.88× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,900.0 | 2,800.0 | 4.96× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,500.0 | 700.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 14,000.0 | 2,800.0 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,500.0 | 500.0 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,500.0 | 500.0 | 5.00× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,500.0 | 1,100.0 | 5.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,500.0 | 1,100.0 | 5.00× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,500.0 | 700.0 | 5.00× faster |
| in-place bitwise or | 3 elements | 500.0 | 100.0 | 5.00× faster |
| in-place right shift | 3 elements | 500.0 | 100.0 | 5.00× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,160.0 | 5,030.0 | 5.00× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,295.0 | 5,025.0 | 5.03× faster |
| zeros like | 1,024 elements | 863.0 | 171.2 | 5.04× faster |
| amax | 1,024 elements | 983.6 | 194.9 | 5.05× faster |
| amin | 1,024 elements | 980.1 | 193.3 | 5.07× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,550.0 | 700.0 | 5.07× faster |
| sum | 1,024 elements | 1,109.1 | 218.2 | 5.08× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,360.0 | 460.0 | 5.13× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,400.0 | 2,800.0 | 5.14× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 13,900.0 | 2,700.0 | 5.15× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 13,900.0 | 2,700.0 | 5.15× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,780.0 | 5,000.0 | 5.16× faster |
| Output reuse: amax | 8 × 3, float64 | 1,290.0 | 250.0 | 5.16× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,450.0 | 2,800.0 | 5.16× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,900.0 | 560.0 | 5.18× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 14,000.0 | 2,700.0 | 5.19× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 25,850.0 | 4,980.0 | 5.19× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,600.0 | 500.0 | 5.20× faster |
| Output reuse: amin | 8 × 3, float64 | 1,300.0 | 250.0 | 5.20× faster |
| Array method: mean | 3 elements | 1,346.5 | 258.0 | 5.22× faster |
| Output reuse: logical and | 8 × 3, float64 | 940.0 | 180.0 | 5.22× faster |
| zeros like: dtype=int | 512 elements | 890.0 | 170.0 | 5.24× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,535.0 | 5,060.0 | 5.24× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,560.0 | 1,060.0 | 5.25× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,100.0 | 400.0 | 5.25× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 14,750.0 | 2,800.0 | 5.27× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 26,690.0 | 5,050.0 | 5.29× faster |
| zeros like: dtype=bool | 8 elements | 740.0 | 140.0 | 5.29× faster |
| zeros like: dtype=float | 512 elements | 900.0 | 170.0 | 5.29× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 14,300.0 | 2,700.0 | 5.30× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 31,455.0 | 5,905.0 | 5.33× faster |
| nonzero | 1,024 elements | 2,966.5 | 556.5 | 5.33× faster |
| argsort | 3 elements, non-monotonic | 813.0 | 152.5 | 5.33× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| array | 1,024 elements | 20,975.5 | 3,920.2 | 5.35× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 14,500.0 | 2,700.0 | 5.37× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,915.0 | 5,010.0 | 5.37× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,095.0 | 5,000.0 | 5.42× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,700.0 | 2,700.0 | 5.44× faster |
| 3D vector dot product | pre-existing rows | 393.4 | 71.8 | 5.48× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,195.0 | 400.0 | 5.49× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,200.0 | 400.0 | 5.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,650.0 | 300.0 | 5.50× faster |
| round | 3 elements | 602.2 | 109.2 | 5.51× faster |
| Output reuse: radians | 512 × 3, float64 | 1,660.0 | 300.0 | 5.53× faster |
| flatnonzero | 1,024 elements | 3,372.5 | 608.5 | 5.54× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,235.0 | 580.0 | 5.58× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,300.0 | 950.0 | 5.58× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,300.0 | 950.0 | 5.58× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,240.0 | 400.0 | 5.60× faster |
| dot | 3 elements | 401.6 | 71.6 | 5.61× faster |
| Output reuse: logical xor | 8 × 3, float64 | 900.0 | 160.0 | 5.62× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 15,200.0 | 2,700.0 | 5.63× faster |
| argwhere | 1,024 elements | 4,014.6 | 710.9 | 5.65× faster |
| 2D vector dot product | pre-existing rows | 399.0 | 70.6 | 5.65× faster |
| zeros like: dtype=bool | 512 elements | 820.0 | 145.0 | 5.66× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| radians | 1,024 elements | 1,212.3 | 213.7 | 5.67× faster |
| deg2rad | 1,024 elements | 1,211.0 | 213.3 | 5.68× faster |
| zeros like: dtype=float | 8 elements | 740.0 | 130.0 | 5.69× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,000.0 | 1,050.0 | 5.71× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,520.0 | 440.0 | 5.73× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,300.0 | 400.0 | 5.75× faster |
| zeros like: dtype=int | 8 elements | 750.0 | 130.0 | 5.77× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,200.0 | 900.0 | 5.78× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,200.0 | 900.0 | 5.78× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,500.0 | 600.0 | 5.83× faster |
| ones | 3 elements | 535.1 | 91.2 | 5.87× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,600.0 | 950.0 | 5.89× faster |
| ones like | 3 elements | 752.0 | 127.5 | 5.90× faster |
| Output reuse: logical or | 8 × 3, float64 | 945.0 | 160.0 | 5.91× faster |
| argmin | 1,024 elements | 1,201.0 | 202.5 | 5.93× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 300.0 | 6.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 250.0 | 6.00× faster |
| Output reuse: prod | 8 × 3, float64 | 1,140.0 | 190.0 | 6.00× faster |
| searchsorted | 1,024 elements | 9,553.0 | 1,585.5 | 6.03× faster |
| unique: return index, return counts, return inverse | 512 elements | 20,895.0 | 3,445.0 | 6.07× faster |
| Output reuse: sum | 8 × 3, float64 | 1,190.0 | 195.0 | 6.10× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,100.0 | 180.0 | 6.11× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,690.0 | 440.0 | 6.11× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| diagflat | 32 elements | 2,538.5 | 408.5 | 6.21× faster |
| Arguments: interp period | 8 elements | 5,905.0 | 940.0 | 6.28× faster |
| Arguments: unique options | 512 elements | 20,695.0 | 3,290.0 | 6.29× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,150.0 | 500.0 | 6.30× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,780.0 | 280.0 | 6.36× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 800.0 | 6.38× faster |
| ptp | 3 elements | 1,377.0 | 216.0 | 6.38× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| random.randint | 1,024 elements | 8,245.5 | 1,287.0 | 6.41× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,700.0 | 420.0 | 6.43× faster |
| random.uniform | 3 elements | 1,090.5 | 169.5 | 6.43× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,485.0 | 230.0 | 6.46× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,200.0 | 800.0 | 6.50× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,040.0 | 160.0 | 6.50× faster |
| mean | 1,024 elements | 1,790.5 | 275.0 | 6.51× faster |
| unique: return index | 8 elements | 2,810.0 | 430.0 | 6.53× faster |
| Output reuse: isneginf | 8 × 3, float64 | 860.0 | 130.0 | 6.62× faster |
| outer | 3 elements | 1,199.0 | 180.5 | 6.64× faster |
| isneginf | 3 elements | 837.0 | 126.0 | 6.64× faster |
| linspace: dtype=int64 | 8 samples | 3,160.0 | 470.0 | 6.72× faster |
| prod | 3 elements | 898.5 | 133.0 | 6.76× faster |
| tile | 1,024 elements | 2,168.0 | 320.5 | 6.76× faster |
| hstack | 3 elements | 964.1 | 142.5 | 6.77× faster |
| cumsum | 3 elements | 926.0 | 136.5 | 6.78× faster |
| squared length | 3 elements | 433.1 | 62.0 | 6.99× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| interp.periodic | 3 elements | 5,581.0 | 796.5 | 7.01× faster |
| zeros like | 3 elements | 686.4 | 97.6 | 7.03× faster |
| any | 3 elements | 1,181.5 | 167.5 | 7.05× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,540.0 | 360.0 | 7.06× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 13,974.0 | 1,978.0 | 7.06× faster |
| 3D vector squared length | pre-existing rows | 437.5 | 61.9 | 7.07× faster |
| clip | 3 elements | 1,205.6 | 169.9 | 7.10× faster |
| 2D vector squared length | pre-existing rows | 430.1 | 60.5 | 7.11× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,570.0 | 360.0 | 7.14× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,150.0 | 300.0 | 7.17× faster |
| Output reuse: all | 8 × 3, float64 | 1,220.0 | 170.0 | 7.18× faster |
| diagflat | 3 elements | 2,250.0 | 312.0 | 7.21× faster |
| Output reuse: any | 8 × 3, float64 | 1,230.0 | 170.0 | 7.24× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,100.0 | 700.0 | 7.29× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,240.0 | 170.0 | 7.29× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,030.0 | 140.0 | 7.36× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,200.0 | 700.0 | 7.43× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,790.0 | 1,710.0 | 7.48× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,470.0 | 1,660.0 | 7.51× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,575.0 | 1,660.0 | 7.58× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,140.0 | 150.0 | 7.60× faster |
| indices | 2 × 2 | 1,531.5 | 201.0 | 7.62× faster |
| linspace: dtype=float64 | 8 samples | 2,770.0 | 360.0 | 7.69× faster |
| cumprod | 3 elements | 821.7 | 106.6 | 7.71× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,550.0 | 200.0 | 7.75× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,260.0 | 160.0 | 7.88× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,550.0 | 450.0 | 7.89× faster |
| amax | 3 elements | 851.6 | 107.0 | 7.96× faster |
| amin | 3 elements | 850.1 | 106.5 | 7.98× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 200.0 | 8.00× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,210.0 | 150.0 | 8.07× faster |
| Arguments: index memoryview | 8 × 3, float64 | 970.0 | 120.0 | 8.08× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,110.0 | 260.0 | 8.12× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,720.0 | 210.0 | 8.19× faster |
| linspace: dtype=bool | 8 samples | 2,960.0 | 360.0 | 8.22× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,090.0 | 130.0 | 8.38× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,710.0 | 200.0 | 8.55× faster |
| isposinf | 3 elements | 1,073.5 | 125.5 | 8.55× faster |
| linspace: retstep=True | 8 samples | 2,570.0 | 300.0 | 8.57× faster |
| sum | 3 elements | 871.3 | 101.1 | 8.62× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| roll | 1,024 elements | 3,912.0 | 442.0 | 8.85× faster |
| linspace: endpoint=False | 8 samples | 2,390.0 | 270.0 | 8.85× faster |
| linspace | 1,024 elements | 3,164.1 | 356.2 | 8.88× faster |
| 3D vector squared distance | pre-existing rows | 670.4 | 75.1 | 8.93× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,190.0 | 245.0 | 8.94× faster |
| squared distance | 3 elements | 684.2 | 75.8 | 9.03× faster |
| Output reuse: any | 512 × 3, float64 | 4,340.0 | 480.0 | 9.04× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,400.0 | 700.0 | 9.14× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,700.0 | 400.0 | 9.25× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 400.0 | 9.25× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,500.0 | 700.0 | 9.29× faster |
| 2D vector squared distance | pre-existing rows | 670.3 | 72.0 | 9.31× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,600.0 | 700.0 | 9.43× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,900.0 | 200.0 | 9.50× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,190.0 | 230.0 | 9.52× faster |
| distance | 3 elements | 1,093.6 | 113.5 | 9.64× faster |
| nansum | 3 elements, finite/NaN | 2,294.5 | 238.0 | 9.64× faster |
| 3D vector distance | pre-existing rows | 1,098.1 | 112.8 | 9.73× faster |
| 2D vector distance | pre-existing rows | 1,093.6 | 111.8 | 9.78× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 700.0 | 9.86× faster |
| any | 1,024 elements | 1,657.0 | 167.5 | 9.89× faster |
| 3D vector length (norm) | pre-existing rows | 787.4 | 79.0 | 9.97× faster |
| Output reuse: all | 512 × 3, float64 | 4,685.0 | 470.0 | 9.97× faster |
| linalg.norm | 3 elements | 791.1 | 79.2 | 9.99× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,895.0 | 790.0 | 9.99× faster |
| mean | 3 elements | 1,584.5 | 157.0 | 10.09× faster |
| random.randint | 3 elements | 2,351.0 | 231.5 | 10.16× faster |
| 2D vector length (norm) | pre-existing rows | 789.6 | 77.7 | 10.16× faster |
| all | 3 elements | 1,068.4 | 105.1 | 10.17× faster |
| determinant | 3 × 3 | 1,395.5 | 135.9 | 10.27× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,850.0 | 180.0 | 10.28× faster |
| linalg.det | 3 × 3 | 1,404.1 | 136.0 | 10.32× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 13,410.0 | 1,290.0 | 10.40× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 250.0 | 10.40× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,770.0 | 170.0 | 10.41× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,500.0 | 600.0 | 10.83× faster |
| Output reuse: mean | 8 × 3, float64 | 2,210.0 | 200.0 | 11.05× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,550.0 | 140.0 | 11.07× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,850.0 | 600.0 | 11.42× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,900.0 | 600.0 | 11.50× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,900.0 | 600.0 | 11.50× faster |
| tile | 3 elements | 1,681.5 | 141.0 | 11.93× faster |
| unique: return counts | 8 elements | 4,815.0 | 400.0 | 12.04× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,100.0 | 500.0 | 12.20× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,100.0 | 500.0 | 12.20× faster |
| 3D vector normalization | pre-existing rows | 1,255.5 | 101.7 | 12.35× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,200.0 | 500.0 | 12.40× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,200.0 | 500.0 | 12.40× faster |
| Output reuse: var | 8 × 3, float64 | 5,245.0 | 420.0 | 12.49× faster |
| argwhere | 3 elements | 1,350.9 | 105.4 | 12.82× faster |
| normalize | 3 elements | 1,214.4 | 93.8 | 12.95× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,500.0 | 500.0 | 13.00× faster |
| nanmax | 3 elements, finite/NaN | 1,644.5 | 125.5 | 13.10× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,825.0 | 2,120.0 | 13.12× faster |
| Output reuse: std | 8 × 3, float64 | 5,520.0 | 420.0 | 13.14× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,915.0 | 2,120.0 | 13.17× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,600.0 | 500.0 | 13.20× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,600.0 | 500.0 | 13.20× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,600.0 | 500.0 | 13.20× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,640.0 | 200.0 | 13.20× faster |
| roll | 3 elements | 3,583.0 | 268.0 | 13.37× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 28,345.0 | 2,090.0 | 13.56× faster |
| mean function: out | 512 × 4 × 3, float64 | 28,345.0 | 2,080.0 | 13.63× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,225.0 | 530.0 | 13.63× faster |
| 2D vector normalization | pre-existing rows | 1,259.9 | 92.4 | 13.64× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,910.0 | 140.0 | 13.64× faster |
| linspace | 3 elements | 2,434.0 | 177.3 | 13.73× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,410.0 | 610.0 | 13.79× faster |
| nanmin | 3 elements, finite/NaN | 1,697.0 | 120.0 | 14.14× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,700.0 | 400.0 | 14.25× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,700.0 | 400.0 | 14.25× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,750.0 | 400.0 | 14.38× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,510.0 | 170.0 | 14.76× faster |
| Array protocol: contains | 3 int64 elements | 889.0 | 59.8 | 14.87× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,950.0 | 400.0 | 14.88× faster |
| random.seed | seed value | 1,435.5 | 93.5 | 15.35× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,250.0 | 400.0 | 15.62× faster |
| Arguments: unique equal nan | 8 elements | 4,795.0 | 305.0 | 15.72× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,300.0 | 400.0 | 15.75× faster |
| sum method: out | 512 × 4 × 3, float64 | 26,095.0 | 1,610.0 | 16.21× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 26,285.0 | 1,610.0 | 16.33× faster |
| Arguments: unique options | 8 elements | 8,530.0 | 520.0 | 16.40× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,835.0 | 1,595.0 | 16.82× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,950.0 | 350.0 | 17.00× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,480.0 | 320.0 | 17.12× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,990.0 | 1,570.0 | 17.19× faster |
| Arguments: var correction | 8 × 3, float64 | 5,335.0 | 310.0 | 17.21× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,310.0 | 290.0 | 18.31× faster |
| Arguments: std correction | 8 × 3, float64 | 5,615.0 | 295.0 | 19.03× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,720.0 | 300.0 | 19.07× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,620.0 | 290.0 | 19.38× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,000.0 | 300.0 | 20.00× faster |
| Output reuse: ptp | 512 × 3, float64 | 18,060.0 | 830.0 | 21.76× faster |
| std | 3 elements | 4,911.5 | 208.0 | 23.61× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 17,285.0 | 665.0 | 25.99× faster |
| unique | 3 elements | 5,100.0 | 192.3 | 26.52× faster |
| isclose | 3 elements | 7,966.5 | 269.5 | 29.56× faster |
| unique: axis=0, return index | 8 × 2 | 14,095.0 | 460.0 | 30.64× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 19,515.0 | 550.0 | 35.48× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 186,800.0 | 5,230.0 | 35.72× faster |
| unique: axis=0, return counts | 512 × 2 | 136,450.0 | 3,795.0 | 35.96× faster |
| unique: axis=0, return counts | 8 × 2 | 16,045.0 | 420.0 | 38.20× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 152,905.0 | 3,755.0 | 40.72× faster |
| unique: axis=0, return index | 512 × 2 | 145,285.0 | 3,470.0 | 41.87× faster |
| allclose | 3 elements | 9,033.0 | 180.5 | 50.04× faster |
| cross | 3 elements | 9,845.5 | 98.0 | 100.46× faster |
| 3D vector cross product | pre-existing rows | 9,880.5 | 98.0 | 100.82× faster |
| Array protocol: repr | 3 int64 elements | 11,189.0 | 87.9 | 127.29× faster |
| coplanar | 4 points | 12,437.5 | 66.5 | 187.03× faster |
| coplanar | 1,024 points | 749,689.5 | 988.0 | 758.80× faster |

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

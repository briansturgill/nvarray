# nvarray full benchmark (arm64, windows)

**2026-12-15 20:30 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1988/1997**
Median nvarray vs NumPy: **2.46× faster** · Average nvarray vs NumPy: **4.16× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| asarray **NumPy wins** | 3 elements | 77.0 | 82.0 | 1.06× slower |
| asarray **NumPy wins** | 1,024 elements | 77.0 | 81.5 | 1.06× slower |
| 2D logical xor with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 2,100.0 | 2,200.0 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 76.5 | 79.5 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 77.0 | 79.5 | 1.03× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 51.0 | 51.2 | 1.00× slower |
| Arguments: array copy | 8 × 3, float64 | 100.0 | 100.0 | same speed |
| Arguments: array copy | 512 × 3, float64 | 100.0 | 100.0 | same speed |
| Output reuse: invert | 512 × 3, int64 | 470.0 | 470.0 | same speed |
| Array protocol: len | 3 int64 elements | 51.4 | 51.3 | 1.00× faster |
| Array method: tolist | 3 elements | 100.2 | 98.4 | 1.02× faster |
| Array method: tobytes | 1,024 elements | 197.8 | 193.6 | 1.02× faster |
| Array method: tobytes | 3 elements | 81.2 | 78.8 | 1.03× faster |
| Array protocol: reversed | 3 int64 elements | 206.3 | 193.0 | 1.07× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 1,100.0 | 1.09× faster |
| Output reuse: isnan | 512 × 3, float64 | 440.0 | 400.0 | 1.10× faster |
| Output reuse: isinf | 512 × 3, float64 | 440.0 | 400.0 | 1.10× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 50,975.5 | 46,024.5 | 1.11× faster |
| Arguments: asarray copy | 8 × 3, float64 | 100.0 | 90.0 | 1.11× faster |
| Arguments: asarray copy | 512 × 3, float64 | 100.0 | 90.0 | 1.11× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 112.5 | 101.0 | 1.11× faster |
| Output reuse: left shift | 512 × 3, int64 | 670.0 | 590.0 | 1.14× faster |
| Output reuse: right shift | 512 × 3, int64 | 670.0 | 590.0 | 1.14× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 57,148.0 | 50,170.0 | 1.14× faster |
| Array method: tolist.rows | 3 × 3 float64 | 157.5 | 138.0 | 1.14× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,950.0 | 1.18× faster |
| integer remainder | 1,024 elements, int64 | 1,401.4 | 1,170.9 | 1.20× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,100.0 | 2,590.0 | 1.20× faster |
| integer mod | 1,024 elements, int64 | 1,404.0 | 1,170.7 | 1.20× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,900.0 | 3,250.0 | 1.20× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 1,000.0 | 1.20× faster |
| Array method: transpose | 3 elements | 176.5 | 147.0 | 1.20× faster |
| hypot | 1,024 elements | 3,033.4 | 2,518.7 | 1.20× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,520.0 | 3,750.0 | 1.21× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,300.0 | 2,730.0 | 1.21× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,900.0 | 1.21× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,900.0 | 1.21× faster |
| ceil | 1,024 elements | 417.1 | 343.2 | 1.22× faster |
| Arguments: astype copy | 8 × 3, float64 | 110.0 | 90.0 | 1.22× faster |
| Arguments: astype copy | 512 × 3, float64 | 110.0 | 90.0 | 1.22× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,414.4 | 1,155.4 | 1.22× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,448.6 | 1,182.1 | 1.23× faster |
| Array method: ravel | 3 elements | 97.4 | 79.1 | 1.23× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,950.0 | 3,200.0 | 1.23× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,100.0 | 1,700.0 | 1.24× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,700.0 | 1.24× faster |
| Array method: transpose | 1,024 elements | 173.0 | 140.0 | 1.24× faster |
| Array method: tolist | 1,024 elements | 12,426.5 | 10,022.0 | 1.24× faster |
| Array method: ravel | 1,024 elements | 97.4 | 78.3 | 1.24× faster |
| Array method: reshape | 1,024 elements | 136.9 | 109.9 | 1.25× faster |
| power | 3 elements | 268.5 | 212.6 | 1.26× faster |
| pow | 3 elements | 268.4 | 212.4 | 1.26× faster |
| integer negative | 1,024 elements, int64 | 412.4 | 326.2 | 1.26× faster |
| Array method: prod | 1,024 elements | 1,705.0 | 1,336.5 | 1.28× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,800.0 | 1.28× faster |
| invert | 1,024 elements | 422.2 | 330.1 | 1.28× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 2,100.0 | 1.29× faster |
| Output reuse: degrees | 8 × 3, float64 | 270.0 | 210.0 | 1.29× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,450.0 | 1,900.0 | 1.29× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,840.0 | 4,520.0 | 1.29× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,840.0 | 4,510.0 | 1.29× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 51,645.0 | 39,819.5 | 1.30× faster |
| bitwise invert | 1,024 elements | 423.2 | 325.8 | 1.30× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 47,031.5 | 36,081.5 | 1.30× faster |
| Output reuse: floor | 512 × 3, float64 | 470.0 | 360.0 | 1.31× faster |
| fromiter | 1,024 elements | 13,609.5 | 10,403.0 | 1.31× faster |
| subtract | 3 elements | 250.0 | 190.9 | 1.31× faster |
| integer abs | 1,024 elements, int64 | 423.8 | 323.1 | 1.31× faster |
| float64 | scalar 1,024 | 103.0 | 78.5 | 1.31× faster |
| multiply | 3 elements | 249.4 | 189.9 | 1.31× faster |
| operator.divmod | 1,024 elements | 1,912.5 | 1,455.8 | 1.31× faster |
| Arguments: fromiter count | 512 Python integers | 7,030.0 | 5,350.0 | 1.31× faster |
| right shift | 1,024 elements | 524.6 | 397.6 | 1.32× faster |
| Output reuse: sqrt | 512 × 3, float64 | 780.0 | 590.0 | 1.32× faster |
| integer absolute | 1,024 elements, int64 | 426.5 | 322.6 | 1.32× faster |
| float64 | scalar 3 | 104.5 | 79.0 | 1.32× faster |
| Output reuse: trunc | 512 × 3, float64 | 450.0 | 340.0 | 1.32× faster |
| add | 3 elements | 251.5 | 189.3 | 1.33× faster |
| divide | 1,024 elements | 488.6 | 367.4 | 1.33× faster |
| bitwise not | 1,024 elements | 434.1 | 325.7 | 1.33× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 400.0 | 300.0 | 1.33× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,351.2 | 1,011.7 | 1.34× faster |
| bincount | 1,024 elements | 1,548.5 | 1,159.0 | 1.34× faster |
| Output reuse: sign | 512 × 3, float64 | 1,005.0 | 750.0 | 1.34× faster |
| nvarray | 3 elements | 119.8 | 89.3 | 1.34× faster |
| mod | 3 elements | 274.6 | 204.4 | 1.34× faster |
| integer divmod | 1,024 elements, int64 | 1,936.9 | 1,439.1 | 1.35× faster |
| integer add | 1,024 elements, int64 | 481.1 | 356.3 | 1.35× faster |
| left shift | 1,024 elements | 513.9 | 379.9 | 1.35× faster |
| Output reuse: logical not | 512 × 3, float64 | 840.0 | 620.0 | 1.35× faster |
| remainder | 3 elements | 276.8 | 203.8 | 1.36× faster |
| isnan | 1,024 elements | 426.0 | 313.0 | 1.36× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,500.0 | 1,100.0 | 1.36× faster |
| true divide | 1,024 elements | 504.6 | 369.7 | 1.36× faster |
| Output reuse: logical not | 8 × 3, float64 | 260.0 | 190.0 | 1.37× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,835.0 | 11,560.0 | 1.37× faster |
| zeros | 3 elements | 119.4 | 86.9 | 1.37× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,600.0 | 1.38× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,200.0 | 1,600.0 | 1.38× faster |
| integer operator.negative | 1,024 elements, int64 | 439.3 | 318.2 | 1.38× faster |
| Arguments: bincount weights | 512 elements | 1,050.0 | 760.0 | 1.38× faster |
| zeros | 1,024 elements | 231.3 | 167.3 | 1.38× faster |
| isinf | 1,024 elements | 425.5 | 307.5 | 1.38× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,600.0 | 2,600.0 | 1.38× faster |
| iterable | 1,024 elements | 108.0 | 78.0 | 1.38× faster |
| integer operator.absolute | 1,024 elements, int64 | 436.8 | 315.2 | 1.39× faster |
| frombuffer.writable | 1,024 elements | 165.0 | 119.0 | 1.39× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 320.0 | 230.0 | 1.39× faster |
| integer operator.invert | 1,024 elements, int64 | 442.0 | 317.4 | 1.39× faster |
| integer minimum | 1,024 elements, int64 | 511.8 | 367.3 | 1.39× faster |
| iterable | 3 elements | 108.0 | 77.5 | 1.39× faster |
| integer maximum | 1,024 elements, int64 | 513.3 | 367.3 | 1.40× faster |
| integer floor divide | 1,024 elements, int64 | 1,413.2 | 1,009.8 | 1.40× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 500.0 | 1.40× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,735.0 | 11,230.0 | 1.40× faster |
| frombuffer.writable | 3 elements | 166.5 | 118.5 | 1.41× faster |
| operator.right shift | 1,024 elements | 547.4 | 389.3 | 1.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,550.0 | 1,100.0 | 1.41× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 1,700.0 | 1.41× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 1,700.0 | 1.41× faster |
| empty | 3 elements | 120.5 | 85.3 | 1.41× faster |
| Arguments: fromiter count | 8 Python integers | 495.0 | 350.0 | 1.41× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 850.0 | 600.0 | 1.42× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 850.0 | 600.0 | 1.42× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,669.3 | 1,177.5 | 1.42× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,885.0 | 11,200.0 | 1.42× faster |
| Output reuse: divmod | 8 × 3, float64 | 895.0 | 630.0 | 1.42× faster |
| frombuffer | 1,024 elements | 165.0 | 116.0 | 1.42× faster |
| Output reuse: stack | 512 × 3, float64 | 4,460.0 | 3,135.0 | 1.42× faster |
| integer operator.add | 1,024 elements, int64 | 486.1 | 341.5 | 1.42× faster |
| frombuffer | 3 elements | 165.0 | 115.5 | 1.43× faster |
| minimum | 1,024 elements | 492.8 | 344.0 | 1.43× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 2,300.0 | 1.43× faster |
| operator.floordiv | 1,024 elements | 1,425.1 | 992.7 | 1.44× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,300.0 | 1,600.0 | 1.44× faster |
| operator.left shift | 1,024 elements | 529.0 | 368.0 | 1.44× faster |
| Array method: reshape | 3 elements | 137.2 | 95.4 | 1.44× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,500.0 | 1.44× faster |
| maximum | 1,024 elements | 494.9 | 343.1 | 1.44× faster |
| Output reuse: isfinite | 512 × 3, float64 | 420.0 | 290.0 | 1.45× faster |
| Output reuse: exp | 8 × 3, float64 | 290.0 | 200.0 | 1.45× faster |
| nvarray | 1,024 elements | 230.8 | 159.1 | 1.45× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,700.0 | 2,550.0 | 1.45× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,250.0 | 1,550.0 | 1.45× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 860.0 | 590.0 | 1.46× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 860.0 | 590.0 | 1.46× faster |
| integer not equal | 1,024 elements, int64 | 465.6 | 319.3 | 1.46× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,500.0 | 1,700.0 | 1.47× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,500.0 | 1,700.0 | 1.47× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 2,500.0 | 1.48× faster |
| concatenate | 3 elements | 414.5 | 279.0 | 1.49× faster |
| Output reuse: square | 8 × 3, float64 | 260.0 | 175.0 | 1.49× faster |
| floor divide | 3 elements | 269.8 | 180.6 | 1.49× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,170.0 | 1,450.0 | 1.50× faster |
| divide | 3 elements | 243.1 | 162.2 | 1.50× faster |
| 3D vector subtraction | pre-existing rows | 260.7 | 173.8 | 1.50× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 2,000.0 | 1.50× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 2,000.0 | 1.50× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 400.0 | 1.50× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 500.0 | 1.50× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 500.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 2,200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 300.0 | 200.0 | 1.50× faster |
| Arguments: empty like shape | 8 × 3, float64 | 270.0 | 180.0 | 1.50× faster |
| true divide | 3 elements | 243.0 | 161.6 | 1.50× faster |
| 3D vector component-wise multiplication | pre-existing rows | 261.8 | 174.0 | 1.50× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,258.1 | 1,495.9 | 1.51× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 2,050.0 | 1.51× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,900.0 | 8,500.0 | 1.52× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 13,000.0 | 8,550.0 | 1.52× faster |
| interp | 1,024 elements | 4,797.0 | 3,154.0 | 1.52× faster |
| 2D vector component-wise multiplication | pre-existing rows | 261.3 | 171.7 | 1.52× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,300.0 | 1,510.0 | 1.52× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 2,100.0 | 1.52× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 2,100.0 | 1.52× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 2,100.0 | 1.52× faster |
| fmin | 1,024 elements | 543.5 | 356.0 | 1.53× faster |
| 3D vector addition | pre-existing rows | 262.8 | 171.9 | 1.53× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,700.0 | 2,420.0 | 1.53× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,010.0 | 660.0 | 1.53× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 1,500.0 | 1.53× faster |
| Output reuse: ceil | 512 × 3, float64 | 460.0 | 300.0 | 1.53× faster |
| Output reuse: square | 512 × 3, float64 | 460.0 | 300.0 | 1.53× faster |
| fmin.different | 1,024 elements | 507.0 | 330.0 | 1.54× faster |
| integer less equal | 1,024 elements, int64 | 433.9 | 282.4 | 1.54× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,000.0 | 2,600.0 | 1.54× faster |
| empty | 1,024 elements | 143.8 | 93.4 | 1.54× faster |
| integer greater | 1,024 elements, int64 | 440.1 | 285.3 | 1.54× faster |
| in-place floor divide | 1,024 elements | 1,700.0 | 1,100.0 | 1.55× faster |
| fmax | 1,024 elements | 549.5 | 355.5 | 1.55× faster |
| integer less | 1,024 elements, int64 | 436.1 | 282.1 | 1.55× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,810.0 | 1,170.0 | 1.55× faster |
| 2D vector addition | pre-existing rows | 262.4 | 169.5 | 1.55× faster |
| square | 3 elements | 254.0 | 164.0 | 1.55× faster |
| integer equal | 1,024 elements, int64 | 436.4 | 281.7 | 1.55× faster |
| 2D vector subtraction | pre-existing rows | 265.3 | 171.0 | 1.55× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 450.0 | 290.0 | 1.55× faster |
| Output reuse: rint | 512 × 3, float64 | 450.0 | 290.0 | 1.55× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,900.0 | 8,300.0 | 1.55× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 450.0 | 1.56× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,350.0 | 1.56× faster |
| trunc | 3 elements | 255.5 | 163.5 | 1.56× faster |
| interp.periodic | 1,024 elements | 25,227.0 | 16,139.0 | 1.56× faster |
| integer greater equal | 1,024 elements, int64 | 442.4 | 282.4 | 1.57× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,850.0 | 8,200.0 | 1.57× faster |
| sqrt out | 512 elements | 455.0 | 290.0 | 1.57× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 455.0 | 290.0 | 1.57× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,100.0 | 700.0 | 1.57× faster |
| Output reuse: arctan | 8 × 3, float64 | 330.0 | 210.0 | 1.57× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 13,050.0 | 8,300.0 | 1.57× faster |
| floor | 1,024 elements | 418.5 | 266.1 | 1.57× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,900.0 | 8,200.0 | 1.57× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,690.0 | 18,840.0 | 1.58× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,050.0 | 1,300.0 | 1.58× faster |
| pow | 1,024 elements | 6,822.1 | 4,317.3 | 1.58× faster |
| power | 1,024 elements | 6,822.8 | 4,311.5 | 1.58× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 950.0 | 600.0 | 1.58× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 460.0 | 290.0 | 1.59× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,700.0 | 1,700.0 | 1.59× faster |
| array | 3 elements | 222.2 | 139.8 | 1.59× faster |
| ndim | 1,024 elements | 152.0 | 95.5 | 1.59× faster |
| sqrt | 1,024 elements | 622.1 | 390.8 | 1.59× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 670.0 | 420.0 | 1.60× faster |
| copysign | 3 elements | 272.0 | 170.5 | 1.60× faster |
| fromiter | 3 elements | 388.0 | 243.0 | 1.60× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,800.0 | 8,000.0 | 1.60× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 500.0 | 1.60× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 500.0 | 1.60× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 500.0 | 1.60× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 500.0 | 1.60× faster |
| Output reuse: signbit | 512 × 3, float64 | 400.0 | 250.0 | 1.60× faster |
| around.decimals | 1,024 elements | 2,118.0 | 1,323.5 | 1.60× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 499.9 | 1.60× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,300.0 | 8,299.9 | 1.60× faster |
| negative | 1,024 elements | 423.0 | 263.4 | 1.61× faster |
| integer operator.not equal | 1,024 elements, int64 | 491.4 | 305.2 | 1.61× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,360.0 | 18,840.0 | 1.61× faster |
| ndim | 3 elements | 154.0 | 95.5 | 1.61× faster |
| trunc | 1,024 elements | 444.0 | 275.0 | 1.61× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,300.0 | 1.62× faster |
| Output reuse: log | 8 × 3, float64 | 315.0 | 195.0 | 1.62× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,100.0 | 8,100.0 | 1.62× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 680.0 | 420.0 | 1.62× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 680.0 | 420.0 | 1.62× faster |
| fabs | 3 elements | 255.0 | 157.5 | 1.62× faster |
| abs | 1,024 elements | 423.6 | 261.2 | 1.62× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,300.0 | 8,200.0 | 1.62× faster |
| Output reuse: round | 512 × 3, float64 | 860.0 | 530.0 | 1.62× faster |
| add | 1,024 elements | 484.3 | 298.3 | 1.62× faster |
| Output reuse: trunc | 8 × 3, float64 | 260.0 | 160.0 | 1.62× faster |
| squeeze | 1 × 3 | 246.5 | 151.5 | 1.63× faster |
| absolute | 1,024 elements | 425.0 | 261.2 | 1.63× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,200.0 | 1,350.0 | 1.63× faster |
| where(condition): 2d | 8 × 2 | 440.0 | 270.0 | 1.63× faster |
| Output reuse: log2 | 8 × 3, float64 | 310.0 | 190.0 | 1.63× faster |
| vecdot | 1,024 elements | 887.0 | 543.5 | 1.63× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,900.0 | 7,900.0 | 1.63× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 2,200.0 | 1.64× faster |
| Arguments: transpose axes | 8 × 3, float64 | 360.0 | 220.0 | 1.64× faster |
| Arguments: transpose axes | 512 × 3, float64 | 360.0 | 220.0 | 1.64× faster |
| Output reuse: sinh | 8 × 3, float64 | 360.0 | 220.0 | 1.64× faster |
| Output reuse: radians | 8 × 3, float64 | 270.0 | 165.0 | 1.64× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,100.0 | 8,000.0 | 1.64× faster |
| prod | 1,024 elements | 2,146.0 | 1,310.5 | 1.64× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,600.0 | 8,300.0 | 1.64× faster |
| round.decimals | 1,024 elements | 2,173.5 | 1,325.0 | 1.64× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,400.0 | 1.64× faster |
| var | 1,024 elements | 5,561.5 | 3,383.0 | 1.64× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,250.0 | 760.0 | 1.64× faster |
| where(condition): 1d | 8 elements | 280.0 | 170.0 | 1.65× faster |
| fmax | 3 elements | 278.5 | 169.0 | 1.65× faster |
| Output reuse: expm1 | 8 × 3, float64 | 330.0 | 200.0 | 1.65× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,835.9 | 2,321.2 | 1.65× faster |
| Output reuse: maximum | 512 × 3, float64 | 910.0 | 550.0 | 1.65× faster |
| Output reuse: minimum | 512 × 3, float64 | 910.0 | 550.0 | 1.65× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,000.0 | 3,000.0 | 1.67× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 500.0 | 300.0 | 1.67× faster |
| Arguments: empty like shape | 512 × 3, float64 | 300.0 | 180.0 | 1.67× faster |
| Output reuse: arcsin | 8 × 3, float64 | 350.0 | 210.0 | 1.67× faster |
| multiply | 1,024 elements | 489.8 | 293.7 | 1.67× faster |
| Array method: copy | 3 elements | 164.1 | 98.3 | 1.67× faster |
| Arguments: take clip | 8 × 3, float64 | 735.0 | 440.0 | 1.67× faster |
| integer floor divide | 3 elements, int64 | 247.3 | 147.9 | 1.67× faster |
| empty like | 3 elements | 205.0 | 122.5 | 1.67× faster |
| logical not | 1,024 elements | 670.0 | 400.1 | 1.67× faster |
| subtract | 1,024 elements | 494.4 | 294.7 | 1.68× faster |
| flip | 1,024 elements | 337.5 | 201.0 | 1.68× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,100.0 | 7,800.0 | 1.68× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.0 | 1,600.0 | 1.69× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,500.0 | 8,000.0 | 1.69× faster |
| arange | 1,024 elements | 449.4 | 266.3 | 1.69× faster |
| fmin | 3 elements | 288.5 | 170.5 | 1.69× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,300.0 | 1.69× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,300.0 | 1.69× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,200.0 | 6,000.0 | 1.70× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,400.0 | 2,000.0 | 1.70× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,310.0 | 770.0 | 1.70× faster |
| flip | 3 elements | 342.0 | 201.0 | 1.70× faster |
| arcsinh | 3 elements | 263.0 | 154.5 | 1.70× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,300.0 | 7,800.0 | 1.71× faster |
| sin out | 8 elements | 290.0 | 170.0 | 1.71× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,900.0 | 1,700.0 | 1.71× faster |
| integer operator.less equal | 1,024 elements, int64 | 458.4 | 268.4 | 1.71× faster |
| var | 3 elements | 4,804.5 | 2,812.5 | 1.71× faster |
| ones | 1,024 elements | 715.4 | 417.9 | 1.71× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,750.0 | 1.71× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 1,750.0 | 1.71× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 350.0 | 1.71× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,400.0 | 1,400.0 | 1.71× faster |
| Output reuse: log1p | 8 × 3, float64 | 360.0 | 210.0 | 1.71× faster |
| integer operator.less | 1,024 elements, int64 | 458.6 | 267.5 | 1.71× faster |
| Output reuse: amax | 512 × 3, float64 | 9,310.0 | 5,420.0 | 1.72× faster |
| integer operator.greater equal | 1,024 elements, int64 | 459.8 | 267.4 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 1,800.0 | 1.72× faster |
| integer greater equal | 3 elements, int64 | 251.2 | 145.7 | 1.72× faster |
| Output reuse: take | 8 × 3, float64 | 1,000.0 | 580.0 | 1.72× faster |
| integer operator.equal | 1,024 elements, int64 | 458.7 | 266.0 | 1.72× faster |
| Output reuse: divide | 512 × 3, float64 | 690.0 | 400.0 | 1.72× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,500.0 | 5,500.0 | 1.73× faster |
| Output reuse: clip | 512 × 3, float64 | 2,315.0 | 1,340.0 | 1.73× faster |
| Array method: flatten | 3 elements | 168.6 | 97.5 | 1.73× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,300.0 | 5,950.0 | 1.73× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,500.0 | 1.73× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,200.0 | 5,300.0 | 1.74× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 330.0 | 190.0 | 1.74× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,600.0 | 6,100.0 | 1.74× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,600.0 | 6,100.0 | 1.74× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,360.0 | 780.0 | 1.74× faster |
| integer operator.greater | 1,024 elements, int64 | 468.3 | 268.2 | 1.75× faster |
| Arguments: searchsorted right | 512 elements | 655.0 | 375.0 | 1.75× faster |
| integer greater | 3 elements, int64 | 248.7 | 142.2 | 1.75× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 699.9 | 400.0 | 1.75× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,150.0 | 1,800.0 | 1.75× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 700.0 | 400.0 | 1.75× faster |
| in-place right shift | 1,024 elements | 700.0 | 400.0 | 1.75× faster |
| atleast 1d | 3 elements | 229.5 | 131.0 | 1.75× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,180.0 | 18,880.0 | 1.76× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,250.0 | 1.76× faster |
| sinh | 3 elements | 264.0 | 150.0 | 1.76× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 1,700.0 | 1.76× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,000.0 | 1,700.0 | 1.76× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,000.0 | 1,700.0 | 1.76× faster |
| Output reuse: floor divide | 8 × 3, float64 | 600.0 | 340.0 | 1.76× faster |
| rint | 3 elements | 248.0 | 140.5 | 1.77× faster |
| integer equal | 3 elements, int64 | 247.2 | 140.0 | 1.77× faster |
| integer less | 3 elements, int64 | 247.5 | 140.1 | 1.77× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| Output reuse: abs | 512 × 3, float64 | 460.0 | 260.0 | 1.77× faster |
| atleast 1d | 1,024 elements | 231.0 | 130.5 | 1.77× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,560.0 | 880.0 | 1.77× faster |
| log1p | 3 elements | 261.5 | 147.5 | 1.77× faster |
| integer less equal | 3 elements, int64 | 248.4 | 140.0 | 1.77× faster |
| Output reuse: tan | 512 × 3, float64 | 4,570.0 | 2,575.0 | 1.77× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 450.0 | 1.78× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 900.0 | 505.0 | 1.78× faster |
| size | 3 elements | 180.0 | 101.0 | 1.78× faster |
| degrees | 3 elements | 226.7 | 127.1 | 1.78× faster |
| arctan | 3 elements | 264.0 | 148.0 | 1.78× faster |
| Output reuse: negative | 512 × 3, float64 | 455.0 | 255.0 | 1.78× faster |
| integer remainder | 3 elements, int64 | 248.1 | 139.0 | 1.78× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,400.0 | 1.79× faster |
| rad2deg | 3 elements | 231.3 | 129.5 | 1.79× faster |
| isfinite | 1,024 elements | 420.0 | 235.0 | 1.79× faster |
| Output reuse: not equal | 512 × 3, float64 | 770.0 | 430.0 | 1.79× faster |
| Output reuse: greater equal | 512 × 3, float64 | 770.0 | 430.0 | 1.79× faster |
| integer not equal | 3 elements, int64 | 251.5 | 140.1 | 1.80× faster |
| size | 1,024 elements | 181.5 | 101.0 | 1.80× faster |
| Array protocol: unpickle | 3 int64 elements | 1,935.5 | 1,076.9 | 1.80× faster |
| 3D vector component-wise division | pre-existing rows | 257.0 | 142.9 | 1.80× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 500.0 | 1.80× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 500.0 | 1.80× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,500.0 | 1.80× faster |
| Arguments: bincount weights | 8 elements | 360.0 | 200.0 | 1.80× faster |
| Output reuse: left shift | 8 × 3, int64 | 450.0 | 250.0 | 1.80× faster |
| Output reuse: right shift | 8 × 3, int64 | 450.0 | 250.0 | 1.80× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 499.9 | 1.80× faster |
| equal | 3 elements | 255.8 | 141.9 | 1.80× faster |
| arcsin | 3 elements | 262.5 | 145.5 | 1.80× faster |
| fmin.different | 3 elements | 258.0 | 143.0 | 1.80× faster |
| integer power | 3 elements, int64 | 255.2 | 141.3 | 1.81× faster |
| square | 1,024 elements | 447.5 | 247.5 | 1.81× faster |
| Output reuse: less equal | 512 × 3, float64 | 770.0 | 425.0 | 1.81× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,900.0 | 1,600.0 | 1.81× faster |
| not equal | 3 elements | 256.0 | 141.2 | 1.81× faster |
| diagonal | 1 × 3 | 456.0 | 251.5 | 1.81× faster |
| Output reuse: equal | 512 × 3, float64 | 780.0 | 430.0 | 1.81× faster |
| Output reuse: greater | 512 × 3, float64 | 780.0 | 430.0 | 1.81× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 34,140.0 | 18,810.0 | 1.81× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 16,065.0 | 8,820.0 | 1.82× faster |
| logical or | 3 elements | 253.0 | 138.9 | 1.82× faster |
| bitwise or | 3 elements | 247.8 | 135.9 | 1.82× faster |
| less | 3 elements | 258.0 | 141.4 | 1.82× faster |
| log10 | 3 elements | 262.0 | 143.5 | 1.83× faster |
| not equal | 1,024 elements | 584.1 | 319.9 | 1.83× faster |
| logical xor | 3 elements | 254.1 | 138.9 | 1.83× faster |
| left shift | 3 elements | 249.1 | 136.1 | 1.83× faster |
| greater | 3 elements | 262.6 | 143.3 | 1.83× faster |
| integer mod | 3 elements, int64 | 253.5 | 138.3 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,100.0 | 600.0 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,100.0 | 600.0 | 1.83× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 550.0 | 300.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 4,950.0 | 2,700.0 | 1.83× faster |
| Output reuse: less | 512 × 3, float64 | 770.0 | 420.0 | 1.83× faster |
| deg2rad | 3 elements | 227.4 | 123.9 | 1.84× faster |
| isnan | 3 elements | 255.5 | 139.0 | 1.84× faster |
| arctan2 | 3 elements | 268.3 | 145.9 | 1.84× faster |
| bitwise and | 3 elements | 249.3 | 135.4 | 1.84× faster |
| Output reuse: power | 512 × 3, float64 | 10,175.0 | 5,525.0 | 1.84× faster |
| 2D vector component-wise division | pre-existing rows | 256.0 | 139.0 | 1.84× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,520.0 | 825.0 | 1.84× faster |
| full | 1,024 elements | 665.5 | 361.0 | 1.84× faster |
| integer subtract | 3 elements, int64 | 245.7 | 133.2 | 1.84× faster |
| less equal | 3 elements | 258.9 | 140.3 | 1.85× faster |
| right shift | 3 elements | 249.5 | 135.2 | 1.85× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| sqrt out | 8 elements | 240.0 | 130.0 | 1.85× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,250.0 | 2,300.0 | 1.85× faster |
| exp | 3 elements | 255.0 | 138.0 | 1.85× faster |
| Arguments: take wrap | 8 × 3, float64 | 740.0 | 400.0 | 1.85× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,350.0 | 1.85× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,350.0 | 1.85× faster |
| radians | 3 elements | 229.7 | 124.0 | 1.85× faster |
| bitwise and | 1,024 elements | 471.4 | 254.4 | 1.85× faster |
| integer add | 3 elements, int64 | 248.8 | 134.2 | 1.85× faster |
| Array method: astype | 3 elements | 204.0 | 109.9 | 1.86× faster |
| copysign | 1,024 elements | 725.0 | 390.5 | 1.86× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 650.0 | 350.0 | 1.86× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 650.0 | 350.0 | 1.86× faster |
| bitwise xor | 3 elements | 251.1 | 135.2 | 1.86× faster |
| expm1 | 3 elements | 263.0 | 141.5 | 1.86× faster |
| unique: return counts | 512 elements | 7,245.0 | 3,890.0 | 1.86× faster |
| sign | 1,024 elements | 953.4 | 511.7 | 1.86× faster |
| greater equal | 3 elements | 262.0 | 140.4 | 1.87× faster |
| concatenate | 1,024 elements | 879.0 | 471.0 | 1.87× faster |
| bitwise xor | 1,024 elements | 476.6 | 254.8 | 1.87× faster |
| Array method: copy | 1,024 elements | 339.0 | 181.2 | 1.87× faster |
| integer multiply | 3 elements, int64 | 247.9 | 132.4 | 1.87× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 400.0 | 1.88× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 400.0 | 1.88× faster |
| Output reuse: cos | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: amin | 512 × 3, float64 | 9,320.0 | 4,970.0 | 1.88× faster |
| integer pow | 3 elements, int64 | 268.6 | 143.2 | 1.88× faster |
| nanmax | 1,024 elements, finite/NaN | 1,736.0 | 923.5 | 1.88× faster |
| integer subtract | 1,024 elements, int64 | 475.8 | 252.8 | 1.88× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 320.0 | 170.0 | 1.88× faster |
| Array method: flatten | 1,024 elements | 342.2 | 181.7 | 1.88× faster |
| nanmin | 1,024 elements, finite/NaN | 1,742.0 | 923.5 | 1.89× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,400.0 | 1,800.0 | 1.89× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,400.0 | 1,800.0 | 1.89× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,650.0 | 1,400.0 | 1.89× faster |
| diagonal | 32 × 32 | 478.0 | 252.5 | 1.89× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,900.0 | 1.89× faster |
| Output reuse: log10 | 8 × 3, float64 | 360.0 | 190.0 | 1.89× faster |
| Output reuse: concatenate | 8 × 3, float64 | 550.0 | 290.0 | 1.90× faster |
| bincount | 3 elements | 267.5 | 141.0 | 1.90× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 1,950.0 | 1.90× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,200.0 | 5,900.0 | 1.90× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 950.0 | 500.0 | 1.90× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 950.0 | 500.0 | 1.90× faster |
| bitwise or | 1,024 elements | 484.3 | 254.7 | 1.90× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,600.0 | 6,100.0 | 1.90× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 580.0 | 305.0 | 1.90× faster |
| Arguments: sort descending | 512 × 3, float64 | 8,360.0 | 4,395.0 | 1.90× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 400.0 | 210.0 | 1.90× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 810.0 | 425.0 | 1.91× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,250.0 | 5,900.0 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| log2 | 3 elements | 259.0 | 135.5 | 1.91× faster |
| integer power | 1,024 elements, int64 | 1,300.2 | 680.2 | 1.91× faster |
| log | 3 elements | 265.0 | 138.5 | 1.91× faster |
| integer divmod | 3 elements, int64 | 546.5 | 285.6 | 1.91× faster |
| signbit | 1,024 elements | 402.5 | 209.5 | 1.92× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| Output reuse: ceil | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| Output reuse: rint | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| Output reuse: invert | 8 × 3, int64 | 250.0 | 130.0 | 1.92× faster |
| signbit | 3 elements | 256.0 | 133.0 | 1.92× faster |
| operator.divmod | 3 elements | 581.3 | 302.0 | 1.92× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,550.0 | 6,000.0 | 1.93× faster |
| Output reuse: abs | 8 × 3, float64 | 260.0 | 135.0 | 1.93× faster |
| Output reuse: positive | 8 × 3, float64 | 260.0 | 135.0 | 1.93× faster |
| ceil | 3 elements | 228.6 | 118.6 | 1.93× faster |
| divmod | 1,024 elements | 7,840.6 | 4,066.5 | 1.93× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,400.0 | 2,800.0 | 1.93× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| Output reuse: sign | 8 × 3, float64 | 270.0 | 140.0 | 1.93× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,500.0 | 4,900.0 | 1.94× faster |
| isfinite | 3 elements | 261.0 | 134.5 | 1.94× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 330.0 | 170.0 | 1.94× faster |
| logical and | 3 elements | 253.5 | 130.3 | 1.95× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 1,900.0 | 1.95× faster |
| arange | 3 elements | 260.6 | 133.8 | 1.95× faster |
| Arguments: astype dtype | 8 × 3, float64 | 235.0 | 120.0 | 1.96× faster |
| floor | 3 elements | 231.0 | 117.9 | 1.96× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,400.0 | 2,750.0 | 1.96× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,500.0 | 2,800.0 | 1.96× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,500.0 | 2,800.0 | 1.96× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,650.0 | 4,900.0 | 1.97× faster |
| logical and | 1,024 elements | 1,005.5 | 510.1 | 1.97× faster |
| unique | 1,024 elements | 12,345.0 | 6,256.0 | 1.97× faster |
| operator.floordiv | 3 elements | 261.2 | 132.1 | 1.98× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,700.0 | 4,900.0 | 1.98× faster |
| isscalar | 1,024 elements | 450.0 | 227.0 | 1.98× faster |
| isscalar | 3 elements | 448.5 | 226.0 | 1.98× faster |
| isinf | 3 elements | 261.5 | 131.5 | 1.99× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,370.0 | 1,190.0 | 1.99× faster |
| hypot | 3 elements | 251.0 | 126.0 | 1.99× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,450.0 | 1,730.0 | 1.99× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 599.9 | 300.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 799.9 | 400.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 600.0 | 300.0 | 2.00× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,000.0 | 3,000.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,600.0 | 800.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 8,400.0 | 4,200.0 | 2.00× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 500.0 | 250.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 450.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 300.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 500.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 500.0 | 2.00× faster |
| in-place floor divide | 3 elements | 600.0 | 300.0 | 2.00× faster |
| in-place power | 3 elements | 300.0 | 150.0 | 2.00× faster |
| Output reuse: negative | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: sqrt | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: tan | 8 × 3, float64 | 330.0 | 165.0 | 2.00× faster |
| Output reuse: arccos | 8 × 3, float64 | 340.0 | 170.0 | 2.00× faster |
| Output reuse: floor | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: isnan | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: isinf | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: isfinite | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: signbit | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: power | 8 × 3, float64 | 540.0 | 270.0 | 2.00× faster |
| Output reuse: copysign | 512 × 3, float64 | 960.0 | 480.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 399.9 | 2.00× faster |
| integer pow | 1,024 elements, int64 | 1,301.2 | 649.6 | 2.00× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,850.0 | 4,900.0 | 2.01× faster |
| rint | 1,024 elements | 440.0 | 218.0 | 2.02× faster |
| full like | 1,024 elements | 805.5 | 399.0 | 2.02× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,100.0 | 5,000.0 | 2.02× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,000.0 | 4,950.0 | 2.02× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,700.0 | 4,800.0 | 2.02× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 493.3 | 243.7 | 2.02× faster |
| floor divide | 1,024 elements | 7,537.6 | 3,707.4 | 2.03× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,500.0 | 2,700.0 | 2.04× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,500.0 | 2,700.0 | 2.04× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,650.0 | 1,300.0 | 2.04× faster |
| Output reuse: divmod | 512 × 3, float64 | 12,795.0 | 6,250.0 | 2.05× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,910.0 | 1,420.0 | 2.05× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 502.0 | 244.8 | 2.05× faster |
| squeeze | 1 × 16 × 64 | 242.0 | 118.0 | 2.05× faster |
| linspace: dtype=float64 | 512 samples | 3,245.0 | 1,580.0 | 2.05× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11,300.0 | 5,500.0 | 2.05× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,255.0 | 610.0 | 2.06× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,700.0 | 2.06× faster |
| operator.xor | 3 elements | 263.3 | 127.7 | 2.06× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,600.0 | 2.06× faster |
| Array method: max | 1,024 elements | 491.1 | 237.9 | 2.06× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,155.0 | 3,950.0 | 2.06× faster |
| operator.xor | 1,024 elements | 505.5 | 244.8 | 2.06× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 1,500.0 | 2.07× faster |
| repeat | 1,024 elements | 1,697.0 | 821.0 | 2.07× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,000.0 | 1,450.0 | 2.07× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,400.0 | 2.07× faster |
| integer operator.power | 1,024 elements, int64 | 1,314.6 | 634.5 | 2.07× faster |
| normalize | 1,024 elements | 1,875.5 | 905.2 | 2.07× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 8,300.0 | 4,000.0 | 2.08× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 810.0 | 390.0 | 2.08× faster |
| integer operator.bitwise and | 3 elements, int64 | 260.7 | 125.2 | 2.08× faster |
| equal | 1,024 elements | 586.5 | 281.6 | 2.08× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| Output reuse: arccos | 512 × 3, float64 | 5,500.0 | 2,640.0 | 2.08× faster |
| atleast 2d | 3 elements | 396.0 | 190.0 | 2.08× faster |
| operator.left shift | 3 elements | 261.6 | 125.2 | 2.09× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 247.1 | 118.1 | 2.09× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,650.0 | 2,700.0 | 2.09× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,370.0 | 1,610.0 | 2.09× faster |
| integer operator.power | 3 elements, int64 | 260.1 | 124.2 | 2.09× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,220.0 | 1,060.0 | 2.09× faster |
| less equal | 1,024 elements | 589.6 | 281.5 | 2.09× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,050.0 | 2.10× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 6,500.0 | 3,100.0 | 2.10× faster |
| greater equal | 1,024 elements | 592.4 | 282.1 | 2.10× faster |
| Output reuse: add | 512 × 3, float64 | 630.0 | 300.0 | 2.10× faster |
| Output reuse: multiply | 512 × 3, float64 | 630.0 | 300.0 | 2.10× faster |
| Array method: min | 1,024 elements | 496.2 | 236.2 | 2.10× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 820.0 | 390.0 | 2.10× faster |
| Output reuse: fmax | 512 × 3, float64 | 820.0 | 390.0 | 2.10× faster |
| Output reuse: fmin | 512 × 3, float64 | 820.0 | 390.0 | 2.10× faster |
| integer operator.bitwise or | 3 elements, int64 | 262.0 | 124.6 | 2.10× faster |
| greater | 1,024 elements | 594.4 | 282.4 | 2.10× faster |
| integer multiply | 1,024 elements, int64 | 775.7 | 368.1 | 2.11× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 11,600.0 | 5,500.0 | 2.11× faster |
| integer operator.remainder | 3 elements, int64 | 261.4 | 123.9 | 2.11× faster |
| operator.right shift | 3 elements | 265.0 | 125.6 | 2.11× faster |
| integer operator.equal | 3 elements, int64 | 264.2 | 125.2 | 2.11× faster |
| copy | 3 elements | 313.5 | 148.5 | 2.11× faster |
| less | 1,024 elements | 596.5 | 282.2 | 2.11× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,500.0 | 2,600.0 | 2.12× faster |
| arccos | 3 elements | 236.3 | 111.7 | 2.12× faster |
| sin | 3 elements | 236.1 | 111.6 | 2.12× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,990.0 | 940.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,700.0 | 2.12× faster |
| integer operator.not equal | 3 elements, int64 | 264.5 | 124.9 | 2.12× faster |
| minimum | 3 elements | 253.1 | 119.5 | 2.12× faster |
| integer operator.less equal | 3 elements, int64 | 264.4 | 124.8 | 2.12× faster |
| atleast 2d | 1,024 elements | 401.5 | 189.5 | 2.12× faster |
| cos | 3 elements | 230.0 | 108.5 | 2.12× faster |
| integer operator.greater | 3 elements, int64 | 266.9 | 125.9 | 2.12× faster |
| integer operator.subtract | 1,024 elements, int64 | 497.5 | 234.6 | 2.12× faster |
| integer operator.greater equal | 3 elements, int64 | 266.8 | 125.8 | 2.12× faster |
| shape | 3 elements | 165.5 | 78.0 | 2.12× faster |
| result type | 3 elements | 143.5 | 67.6 | 2.12× faster |
| result type | 1,024 elements | 143.5 | 67.6 | 2.12× faster |
| maximum | 3 elements | 253.3 | 119.3 | 2.12× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 6,800.0 | 3,200.0 | 2.12× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,400.0 | 1,600.0 | 2.12× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 850.0 | 400.0 | 2.12× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 850.0 | 400.0 | 2.12× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 850.0 | 400.0 | 2.12× faster |
| integer operator.less | 3 elements, int64 | 265.9 | 125.0 | 2.13× faster |
| arctan | 1,024 elements | 3,594.5 | 1,689.5 | 2.13× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,550.0 | 2.13× faster |
| Array protocol: pickle | 3 int64 elements | 3,223.6 | 1,511.1 | 2.13× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 1,500.0 | 2.13× faster |
| Output reuse: sin | 8 × 3, float64 | 320.0 | 150.0 | 2.13× faster |
| Output reuse: exp | 512 × 3, float64 | 3,230.0 | 1,510.0 | 2.14× faster |
| shape | 1,024 elements | 167.0 | 78.0 | 2.14× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 750.0 | 350.0 | 2.14× faster |
| in-place left shift | 1,024 elements | 750.0 | 350.0 | 2.14× faster |
| integer negative | 3 elements, int64 | 228.1 | 106.4 | 2.14× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,350.0 | 2.15× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,350.0 | 2.15× faster |
| copy | 1,024 elements | 514.0 | 239.0 | 2.15× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 990.0 | 460.0 | 2.15× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 1,300.0 | 2.15× faster |
| Output reuse: fabs | 8 × 3, float64 | 280.0 | 130.0 | 2.15× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 8,200.0 | 3,800.0 | 2.16× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,250.0 | 2.16× faster |
| tan | 3 elements | 236.6 | 109.4 | 2.16× faster |
| tan | 1,024 elements | 3,716.1 | 1,717.1 | 2.16× faster |
| expm1 | 1,024 elements | 2,958.5 | 1,366.0 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 650.0 | 300.0 | 2.17× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,900.0 | 1,800.0 | 2.17× faster |
| where(condition): 1d | 512 elements | 1,150.0 | 530.0 | 2.17× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,200.0 | 4,700.0 | 2.17× faster |
| invert | 3 elements | 229.2 | 105.6 | 2.17× faster |
| Output reuse: subtract | 512 × 3, float64 | 630.0 | 290.0 | 2.17× faster |
| bitwise not | 3 elements | 229.0 | 105.1 | 2.18× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 8,500.0 | 3,900.0 | 2.18× faster |
| linalg.norm | 1,024 elements | 1,203.8 | 552.3 | 2.18× faster |
| around.decimals | 3 elements | 1,458.5 | 668.5 | 2.18× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,100.0 | 2.18× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,100.0 | 2.18× faster |
| exp | 1,024 elements | 2,306.5 | 1,057.0 | 2.18× faster |
| Output reuse: floor divide | 512 × 3, float64 | 12,530.0 | 5,720.0 | 2.19× faster |
| bitwise invert | 3 elements | 230.4 | 105.0 | 2.19× faster |
| ones like | 1,024 elements | 974.5 | 444.0 | 2.19× faster |
| logical not | 3 elements | 231.6 | 105.5 | 2.20× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,000.0 | 2.20× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,370.0 | 1,985.0 | 2.20× faster |
| integer positive | 3 elements, int64 | 229.4 | 104.2 | 2.20× faster |
| round.decimals | 3 elements | 1,472.5 | 668.0 | 2.20× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 1,450.0 | 2.21× faster |
| integer operator.subtract | 3 elements, int64 | 258.8 | 116.9 | 2.21× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,000.0 | 900.0 | 2.22× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,000.0 | 900.0 | 2.22× faster |
| positive | 3 elements | 230.0 | 103.4 | 2.22× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| integer operator.multiply | 1,024 elements, int64 | 787.0 | 352.4 | 2.23× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,800.0 | 1,700.0 | 2.24× faster |
| integer operator.add | 3 elements, int64 | 261.4 | 116.8 | 2.24× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 560.0 | 250.0 | 2.24× faster |
| integer abs | 3 elements, int64 | 229.0 | 102.2 | 2.24× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,010.0 | 450.0 | 2.24× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,010.0 | 450.0 | 2.24× faster |
| integer absolute | 3 elements, int64 | 228.8 | 101.9 | 2.25× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 800.0 | 2.25× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,150.0 | 1,400.0 | 2.25× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 630.0 | 280.0 | 2.25× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,205.0 | 2,310.0 | 2.25× faster |
| linspace: retstep=True | 512 samples | 3,000.0 | 1,330.0 | 2.26× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,800.0 | 7,000.0 | 2.26× faster |
| integer operator.multiply | 3 elements, int64 | 262.6 | 116.2 | 2.26× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,300.0 | 1,900.0 | 2.26× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,020.0 | 450.0 | 2.27× faster |
| integer minimum | 3 elements, int64 | 247.3 | 109.0 | 2.27× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,200.0 | 1,850.0 | 2.27× faster |
| Output reuse: cos | 512 × 3, float64 | 4,180.0 | 1,840.0 | 2.27× faster |
| integer positive | 1,024 elements, int64 | 423.5 | 186.2 | 2.27× faster |
| Output reuse: hypot | 8 × 3, float64 | 455.0 | 200.0 | 2.27× faster |
| count nonzero | 3 elements | 217.5 | 95.5 | 2.28× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 700.0 | 2.29× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 700.0 | 2.29× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 350.0 | 2.29× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 350.0 | 2.29× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 350.0 | 2.29× faster |
| Arguments: interp period | 512 elements | 10,760.0 | 4,700.0 | 2.29× faster |
| Output reuse: add | 8 × 3, float64 | 390.0 | 170.0 | 2.29× faster |
| Output reuse: subtract | 8 × 3, float64 | 390.0 | 170.0 | 2.29× faster |
| Output reuse: multiply | 8 × 3, float64 | 390.0 | 170.0 | 2.29× faster |
| Output reuse: divide | 8 × 3, float64 | 390.0 | 170.0 | 2.29× faster |
| integer maximum | 3 elements, int64 | 252.9 | 110.2 | 2.29× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,350.0 | 2.30× faster |
| indices | 32 × 32 | 2,314.5 | 1,007.5 | 2.30× faster |
| unravel index | 3 elements | 489.5 | 213.0 | 2.30× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| cos | 1,024 elements | 2,845.8 | 1,229.5 | 2.31× faster |
| transpose | 1 × 3 | 277.0 | 119.5 | 2.32× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,300.0 | 5,300.0 | 2.32× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 700.0 | 300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 700.0 | 300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 700.0 | 300.0 | 2.33× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,750.0 | 750.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,900.0 | 2,100.0 | 2.33× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,900.0 | 2,100.0 | 2.33× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,200.0 | 6,500.0 | 2.34× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,030.0 | 440.0 | 2.34× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 11,500.0 | 4,900.0 | 2.35× faster |
| sign | 3 elements | 246.5 | 105.0 | 2.35× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 5,150.0 | 2.35× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,340.0 | 570.0 | 2.35× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| bool | scalar 3 | 181.5 | 77.0 | 2.36× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,800.0 | 6,700.0 | 2.36× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,100.0 | 6,400.0 | 2.36× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 4,700.0 | 2.36× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 305.5 | 129.0 | 2.37× faster |
| sqrt | 3 elements | 225.7 | 95.3 | 2.37× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,350.0 | 2.37× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,350.0 | 2.37× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,495.0 | 5,270.0 | 2.37× faster |
| Array method: all | 1,024 elements | 1,139.2 | 480.3 | 2.37× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,200.0 | 6,400.0 | 2.38× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,200.0 | 6,400.0 | 2.38× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 16,150.0 | 6,800.0 | 2.38× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 950.0 | 400.0 | 2.38× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 950.0 | 400.0 | 2.38× faster |
| 3D vector absolute value | pre-existing rows | 232.6 | 97.8 | 2.38× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| linspace: dtype=bool | 512 samples | 3,690.0 | 1,540.0 | 2.40× faster |
| bool | scalar 1,024 | 184.5 | 77.0 | 2.40× faster |
| absolute | 3 elements | 235.5 | 98.2 | 2.40× faster |
| 2D vector absolute value | pre-existing rows | 233.2 | 97.2 | 2.40× faster |
| abs | 3 elements | 235.2 | 98.0 | 2.40× faster |
| transpose | 16 × 64 | 287.0 | 119.5 | 2.40× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,900.0 | 6,600.0 | 2.41× faster |
| Arguments: tobytes order | 8 × 3, float64 | 265.0 | 110.0 | 2.41× faster |
| arccos | 1,024 elements | 4,264.7 | 1,767.2 | 2.41× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,950.0 | 6,600.0 | 2.42× faster |
| negative | 3 elements | 234.9 | 97.1 | 2.42× faster |
| Output reuse: sum | 512 × 3, float64 | 4,040.0 | 1,670.0 | 2.42× faster |
| Output reuse: remainder | 8 × 3, float64 | 605.0 | 250.0 | 2.42× faster |
| Output reuse: round | 8 × 3, float64 | 630.0 | 260.0 | 2.42× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 700.0 | 2.43× faster |
| column stack | 1,024 elements | 2,219.0 | 913.0 | 2.43× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,950.0 | 800.0 | 2.44× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 390.0 | 160.0 | 2.44× faster |
| Output reuse: fmax | 8 × 3, float64 | 390.0 | 160.0 | 2.44× faster |
| Array method: max | 3 elements | 374.1 | 152.8 | 2.45× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,170.0 | 2,520.0 | 2.45× faster |
| arcsin | 1,024 elements | 4,227.0 | 1,724.5 | 2.45× faster |
| Arguments: index range | 512 × 3, float64 | 17,140.0 | 6,990.0 | 2.45× faster |
| isclose | 1,024 elements | 10,572.5 | 4,307.5 | 2.45× faster |
| integer operator.positive | 1,024 elements, int64 | 437.5 | 178.1 | 2.46× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,400.0 | 2,600.0 | 2.46× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,290.0 | 930.0 | 2.46× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 1,500.0 | 2.47× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 370.0 | 150.0 | 2.47× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 395.0 | 160.0 | 2.47× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 9,400.0 | 3,800.0 | 2.47× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,600.0 | 6,300.0 | 2.48× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,900.0 | 6,400.0 | 2.48× faster |
| remainder | 1,024 elements | 7,504.5 | 3,018.0 | 2.49× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,300.0 | 6,150.0 | 2.49× faster |
| mod | 1,024 elements | 7,493.2 | 3,009.0 | 2.49× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,700.0 | 6,300.0 | 2.49× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,100.0 | 3,650.0 | 2.49× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,330.0 | 2,940.0 | 2.49× faster |
| nonzero | 3 elements | 388.5 | 155.5 | 2.50× faster |
| linspace: dtype=int64 | 512 samples | 4,060.0 | 1,625.0 | 2.50× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,500.0 | 6,200.0 | 2.50× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 16,000.0 | 6,400.0 | 2.50× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 500.0 | 200.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| in-place mod | 3 elements | 500.0 | 200.0 | 2.50× faster |
| in-place bitwise xor | 3 elements | 500.0 | 200.0 | 2.50× faster |
| in-place left shift | 3 elements | 500.0 | 200.0 | 2.50× faster |
| Output reuse: fmin | 8 × 3, float64 | 400.0 | 160.0 | 2.50× faster |
| where | 1,024 elements | 1,106.3 | 441.0 | 2.51× faster |
| Array method: min | 3 elements | 381.5 | 151.8 | 2.51× faster |
| Output reuse: vecdot | 8 × 3, float64 | 710.0 | 280.0 | 2.54× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,600.0 | 2,600.0 | 2.54× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 1,450.0 | 2.55× faster |
| integer operator.positive | 3 elements, int64 | 245.3 | 96.0 | 2.56× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,545.0 | 995.0 | 2.56× faster |
| take | 1,024 elements | 2,459.5 | 961.5 | 2.56× faster |
| integer operator.negative | 3 elements, int64 | 245.7 | 96.0 | 2.56× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,870.0 | 730.0 | 2.56× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,900.0 | 2,300.0 | 2.57× faster |
| integer operator.invert | 3 elements, int64 | 246.5 | 96.0 | 2.57× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 700.0 | 2.57× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 350.0 | 2.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 900.0 | 350.0 | 2.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 350.0 | 2.57× faster |
| frombuffer.offset | 3 elements | 337.0 | 131.0 | 2.57× faster |
| logical or | 1,024 elements | 1,002.8 | 389.5 | 2.57× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,450.0 | 2,500.0 | 2.58× faster |
| 3D vector unary plus | pre-existing rows | 247.5 | 95.8 | 2.58× faster |
| logical xor | 1,024 elements | 911.6 | 352.7 | 2.58× faster |
| sum method: out | 8 × 4 × 3, float64 | 970.0 | 375.0 | 2.59× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,950.0 | 2,300.0 | 2.59× faster |
| 2D vector unary plus | pre-existing rows | 248.4 | 95.9 | 2.59× faster |
| fliplr | 3 elements | 269.5 | 104.0 | 2.59× faster |
| frombuffer.offset | 1,024 elements | 344.0 | 132.5 | 2.60× faster |
| divmod | 3 elements | 557.2 | 214.6 | 2.60× faster |
| integer operator.absolute | 3 elements, int64 | 244.1 | 93.9 | 2.60× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,500.0 | 2,500.0 | 2.60× faster |
| linspace: array endpoints, axis=1 | 512 samples | 11,810.0 | 4,520.0 | 2.61× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,400.0 | 1,300.0 | 2.62× faster |
| fliplr | 1,024 elements | 272.0 | 104.0 | 2.62× faster |
| Output reuse: sin | 512 × 3, float64 | 4,540.0 | 1,730.0 | 2.62× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,050.0 | 400.0 | 2.62× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,050.0 | 400.0 | 2.62× faster |
| reshape | 1,024 elements | 451.5 | 172.0 | 2.62× faster |
| Array protocol: iter | 1,024 int64 elements | 19,313.0 | 7,351.5 | 2.63× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,050.0 | 2,300.0 | 2.63× faster |
| Output reuse: maximum | 8 × 3, float64 | 395.0 | 150.0 | 2.63× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,600.0 | 2,500.0 | 2.64× faster |
| integer true divide | 1,024 elements, int64 | 1,684.3 | 636.9 | 2.64× faster |
| int64 | scalar 1,024 | 197.5 | 74.5 | 2.65× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,695.0 | 7,428.1 | 2.65× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,100.0 | 2,300.0 | 2.65× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,100.0 | 2,300.0 | 2.65× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,100.0 | 2,300.0 | 2.65× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,450.0 | 1,300.0 | 2.65× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 14,750.0 | 5,550.0 | 2.66× faster |
| int64 | scalar 3 | 198.0 | 74.5 | 2.66× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,300.0 | 4,250.0 | 2.66× faster |
| intp | scalar 3 | 199.5 | 75.0 | 2.66× faster |
| variable-count repeat | 8 elements, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 600.0 | 2.67× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,600.0 | 2,100.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 900.0 | 2.67× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 800.0 | 300.0 | 2.67× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 800.0 | 300.0 | 2.67× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 800.0 | 300.0 | 2.67× faster |
| in-place power | 1,024 elements | 800.0 | 300.0 | 2.67× faster |
| Output reuse: minimum | 8 × 3, float64 | 400.0 | 150.0 | 2.67× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 502.7 | 187.8 | 2.68× faster |
| intp | scalar 1,024 | 199.5 | 74.5 | 2.68× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 15,000.0 | 5,600.0 | 2.68× faster |
| Arguments: tobytes order | 512 × 3, float64 | 965.0 | 360.0 | 2.68× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,900.0 | 2,200.0 | 2.68× faster |
| integer divide | 1,024 elements, int64 | 1,693.1 | 630.4 | 2.69× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,150.0 | 800.0 | 2.69× faster |
| Output reuse: sinh | 512 × 3, float64 | 7,180.0 | 2,665.0 | 2.69× faster |
| sinh | 1,024 elements | 4,935.5 | 1,825.5 | 2.70× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,700.0 | 2,100.0 | 2.71× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 950.0 | 350.0 | 2.71× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,450.0 | 900.0 | 2.72× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,100.0 | 1,500.0 | 2.73× faster |
| Output reuse: greater | 8 × 3, float64 | 410.0 | 150.0 | 2.73× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,850.0 | 2,500.0 | 2.74× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,100.0 | 4,050.0 | 2.74× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 515.1 | 187.5 | 2.75× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,100.0 | 400.0 | 2.75× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| 2D vector addition | indexed row, tuple as right operand | 512.2 | 186.1 | 2.75× faster |
| linspace: endpoint=False | 512 samples | 2,810.0 | 1,020.0 | 2.75× faster |
| diag | 32 elements | 968.5 | 351.5 | 2.76× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,100.0 | 3,300.0 | 2.76× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,900.0 | 2,500.0 | 2.76× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,900.0 | 2,500.0 | 2.76× faster |
| array equal | 3 elements | 881.0 | 319.0 | 2.76× faster |
| array equiv | 3 elements | 1,067.0 | 386.0 | 2.76× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,150.0 | 1,500.0 | 2.77× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 510.9 | 184.6 | 2.77× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,800.0 | 3,900.0 | 2.77× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,300.0 | 2.77× faster |
| Array method: sum | 1,024 elements | 575.4 | 207.7 | 2.77× faster |
| Arguments: reshape copy | 512 × 3, float64 | 970.0 | 350.0 | 2.77× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,350.0 | 4,090.0 | 2.78× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,200.0 | 1,150.0 | 2.78× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,950.0 | 700.0 | 2.79× faster |
| Output reuse: copysign | 8 × 3, float64 | 390.0 | 140.0 | 2.79× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,200.0 | 3,300.0 | 2.79× faster |
| empty like | 1,024 elements | 330.5 | 118.5 | 2.79× faster |
| Arguments: index range | 8 × 3, float64 | 1,230.0 | 440.0 | 2.80× faster |
| allclose | 1,024 elements | 11,807.5 | 4,220.0 | 2.80× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 524.7 | 187.5 | 2.80× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,710.8 | 611.2 | 2.80× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,500.0 | 1,250.0 | 2.80× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,300.0 | 2,250.0 | 2.80× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,000.0 | 2,500.0 | 2.80× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 560.0 | 200.0 | 2.80× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 7,850.0 | 2,800.0 | 2.80× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 730.0 | 260.0 | 2.81× faster |
| matmul | 1,024 elements | 907.9 | 323.3 | 2.81× faster |
| where(condition): 2d | 512 × 2 | 4,260.0 | 1,515.0 | 2.81× faster |
| 3D vector negation | pre-existing rows | 249.7 | 88.8 | 2.81× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,270.0 | 4,710.0 | 2.82× faster |
| squared distance | 1,024 elements | 1,359.9 | 482.4 | 2.82× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 508.9 | 180.5 | 2.82× faster |
| 2D vector addition | indexed row, tuple as left operand | 523.4 | 185.6 | 2.82× faster |
| 3D vector addition | indexed row, tuple as left operand | 541.7 | 192.0 | 2.82× faster |
| Output reuse: equal | 8 × 3, float64 | 395.0 | 140.0 | 2.82× faster |
| unravel index | 1,024 elements | 1,959.5 | 693.0 | 2.83× faster |
| Output reuse: var | 512 × 3, float64 | 13,125.0 | 4,640.0 | 2.83× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,750.0 | 3,800.0 | 2.83× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 850.0 | 300.0 | 2.83× faster |
| 2D vector negation | pre-existing rows | 249.7 | 88.1 | 2.83× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 539.1 | 190.2 | 2.83× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 14,200.0 | 5,000.0 | 2.84× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 540.3 | 189.5 | 2.85× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,000.0 | 4,900.0 | 2.86× faster |
| Output reuse: less | 8 × 3, float64 | 400.0 | 140.0 | 2.86× faster |
| Output reuse: less equal | 8 × 3, float64 | 400.0 | 140.0 | 2.86× faster |
| 3D vector addition | indexed row, tuple as right operand | 540.2 | 189.0 | 2.86× faster |
| array equal | 1,024 elements | 1,307.0 | 457.0 | 2.86× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 430.0 | 150.0 | 2.87× faster |
| Array method: prod | 3 elements | 456.0 | 159.0 | 2.87× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 543.9 | 189.5 | 2.87× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 512.4 | 178.4 | 2.87× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 539.1 | 187.6 | 2.87× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 920.0 | 320.0 | 2.88× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,750.0 | 1,650.0 | 2.88× faster |
| array equiv | 1,024 elements | 1,516.0 | 526.0 | 2.88× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 8,800.0 | 3,050.0 | 2.89× faster |
| sort | 3 elements, non-monotonic | 571.0 | 197.5 | 2.89× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,505.0 | 520.0 | 2.89× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,800.0 | 2,000.0 | 2.90× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,800.0 | 2,000.0 | 2.90× faster |
| eye | 32 × 32 | 1,013.0 | 349.0 | 2.90× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,000.0 | 3,100.0 | 2.90× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,500.0 | 1,550.0 | 2.90× faster |
| log2 | 1,024 elements | 3,133.5 | 1,078.5 | 2.91× faster |
| log | 1,024 elements | 3,147.5 | 1,081.0 | 2.91× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,700.0 | 2,300.0 | 2.91× faster |
| Output reuse: log | 512 × 3, float64 | 4,520.0 | 1,550.0 | 2.92× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,500.0 | 1,200.0 | 2.92× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,080.0 | 370.0 | 2.92× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| Output reuse: greater equal | 8 × 3, float64 | 410.0 | 140.0 | 2.93× faster |
| diag | 3 elements | 746.0 | 254.0 | 2.94× faster |
| Array method: astype | 1,024 elements | 625.4 | 212.8 | 2.94× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 267.0 | 90.5 | 2.95× faster |
| column stack | 3 elements | 1,261.5 | 427.5 | 2.95× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,200.0 | 4,470.0 | 2.95× faster |
| sort | 1,024 elements, non-monotonic, repeated | 11,667.0 | 3,946.0 | 2.96× faster |
| Arguments: var correction | 512 × 3, float64 | 13,310.0 | 4,500.0 | 2.96× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,070.0 | 2,390.0 | 2.96× faster |
| eye | 2 × 2 | 726.5 | 245.5 | 2.96× faster |
| 3D vector subtraction | existing row, tuple as right operand | 440.9 | 148.9 | 2.96× faster |
| log1p | 1,024 elements | 4,861.0 | 1,640.5 | 2.96× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,660.0 | 560.0 | 2.96× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 541.4 | 182.5 | 2.97× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,380.0 | 4,510.0 | 2.97× faster |
| Arguments: index tuple | 512 × 3, float64 | 920.0 | 310.0 | 2.97× faster |
| clip | 1,024 elements | 1,925.8 | 647.8 | 2.97× faster |
| Output reuse: clip | 8 × 3, float64 | 1,250.0 | 420.0 | 2.98× faster |
| reshape | 3 elements | 472.0 | 158.5 | 2.98× faster |
| vstack | 1,024 elements | 1,892.5 | 633.0 | 2.99× faster |
| Array method: any | 3 elements | 760.0 | 254.0 | 2.99× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 541.2 | 180.6 | 3.00× faster |
| 2D vector subtraction | existing row, tuple as right operand | 422.5 | 140.9 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 899.9 | 300.0 | 3.00× faster |
| variable-count repeat | 8 elements, float64, contiguous | 900.0 | 300.0 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 600.0 | 200.0 | 3.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 900.0 | 300.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,800.0 | 1,600.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 500.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 500.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,600.0 | 2,200.0 | 3.00× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,600.0 | 2,200.0 | 3.00× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,000.0 | 2,000.0 | 3.00× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 800.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| in-place bitwise and | 3 elements | 600.0 | 200.0 | 3.00× faster |
| Arguments: index tuple | 8 × 3, float64 | 930.0 | 310.0 | 3.00× faster |
| Output reuse: not equal | 8 × 3, float64 | 420.0 | 140.0 | 3.00× faster |
| matmul | 3 elements | 468.5 | 156.1 | 3.00× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,035.0 | 1,340.0 | 3.01× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,290.0 | 760.0 | 3.01× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 416.6 | 138.1 | 3.02× faster |
| arctan2 | 1,024 elements | 8,660.3 | 2,869.9 | 3.02× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,375.0 | 785.0 | 3.03× faster |
| diff | 1,024 elements | 1,563.0 | 516.0 | 3.03× faster |
| Output reuse: std | 512 × 3, float64 | 13,670.0 | 4,490.0 | 3.04× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,700.0 | 2,200.0 | 3.05× faster |
| 2D vector subtraction | existing row, tuple as left operand | 422.0 | 138.5 | 3.05× faster |
| Arguments: searchsorted right | 8 elements | 640.0 | 210.0 | 3.05× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,860.0 | 610.0 | 3.05× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,650.0 | 540.0 | 3.06× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,600.0 | 1,500.0 | 3.07× faster |
| Output reuse: positive | 512 × 3, float64 | 800.0 | 260.0 | 3.08× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,315.0 | 750.0 | 3.09× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 3,400.0 | 1,100.0 | 3.09× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,855.0 | 600.0 | 3.09× faster |
| random.rand | 3 elements | 400.0 | 128.5 | 3.11× faster |
| random.rand | 1,024 elements | 3,807.5 | 1,222.0 | 3.12× faster |
| 2D vector addition | existing row, tuple as left operand | 426.2 | 136.7 | 3.12× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,560.0 | 500.0 | 3.12× faster |
| trace | 32 × 32 | 724.5 | 232.0 | 3.12× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 426.1 | 136.1 | 3.13× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,670.0 | 1,490.0 | 3.13× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 422.0 | 133.8 | 3.15× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 443.8 | 140.6 | 3.16× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,000.0 | 1,900.0 | 3.16× faster |
| outer | 1,024 elements | 7,778.0 | 2,462.0 | 3.16× faster |
| isneginf | 1,024 elements | 1,309.0 | 414.0 | 3.16× faster |
| variable-count repeat | 8 elements, int64, reversed | 950.0 | 300.0 | 3.17× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 950.0 | 300.0 | 3.17× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 950.0 | 300.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 950.0 | 300.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 950.0 | 300.0 | 3.17× faster |
| 2D vector addition | existing row, tuple as right operand | 429.8 | 135.7 | 3.17× faster |
| vstack | 3 elements | 1,347.0 | 425.0 | 3.17× faster |
| Arguments: take clip | 512 × 3, float64 | 3,690.0 | 1,160.0 | 3.18× faster |
| Arguments: reshape copy | 8 × 3, float64 | 700.0 | 220.0 | 3.18× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,355.0 | 740.0 | 3.18× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 800.0 | 250.0 | 3.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 800.0 | 250.0 | 3.20× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,950.0 | 4,330.0 | 3.22× faster |
| 3D vector addition | existing row, tuple as right operand | 441.9 | 137.1 | 3.22× faster |
| Arguments: std correction | 512 × 3, float64 | 13,925.0 | 4,320.0 | 3.22× faster |
| trace | 1 × 3 | 700.0 | 217.0 | 3.23× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,955.0 | 4,320.0 | 3.23× faster |
| 3D vector subtraction | existing row, tuple as left operand | 453.3 | 140.1 | 3.24× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,700.0 | 1,450.0 | 3.24× faster |
| 3D vector addition | existing row, tuple as left operand | 448.1 | 138.2 | 3.24× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,410.0 | 1,360.0 | 3.24× faster |
| count nonzero | 1,024 elements | 580.0 | 178.5 | 3.25× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,300.0 | 400.0 | 3.25× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,600.0 | 800.0 | 3.25× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 415.1 | 127.7 | 3.25× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 20,200.0 | 6,200.0 | 3.26× faster |
| Array protocol: iter | 3 int64 elements | 389.7 | 119.6 | 3.26× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 454.7 | 139.4 | 3.26× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 445.9 | 136.3 | 3.27× faster |
| determinant | 32 × 32 | 6,417.9 | 1,961.3 | 3.27× faster |
| operator.matmul | 1,024 elements | 944.5 | 287.5 | 3.29× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,200.0 | 2,800.0 | 3.29× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,875.0 | 570.0 | 3.29× faster |
| integer divide | 3 elements, int64 | 526.7 | 160.0 | 3.29× faster |
| linalg.det | 32 × 32 | 6,435.9 | 1,950.2 | 3.30× faster |
| diff | 3 elements | 1,279.5 | 386.0 | 3.31× faster |
| integer true divide | 3 elements, int64 | 532.2 | 160.2 | 3.32× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,650.0 | 1,700.0 | 3.32× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,650.0 | 1,700.0 | 3.32× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,000.0 | 900.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,000.0 | 6,000.0 | 3.33× faster |
| random.uniform | 1,024 elements | 4,587.5 | 1,372.0 | 3.34× faster |
| cumprod | 1,024 elements | 4,255.7 | 1,272.0 | 3.35× faster |
| Output reuse: stack | 8 × 3, float64 | 1,615.0 | 480.0 | 3.36× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 443.5 | 131.0 | 3.39× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,730.0 | 510.0 | 3.39× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,730.0 | 510.0 | 3.39× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,000.0 | 3.40× faster |
| in-place mod | 1,024 elements | 1,700.0 | 500.0 | 3.40× faster |
| Arguments: unique equal nan | 512 elements | 7,730.0 | 2,270.0 | 3.41× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,200.0 | 2,700.0 | 3.41× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 436.6 | 127.9 | 3.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,100.0 | 1,200.0 | 3.42× faster |
| Output reuse: mean | 512 × 3, float64 | 5,230.0 | 1,530.0 | 3.42× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,300.0 | 380.0 | 3.42× faster |
| rollaxis | 1 × 3 | 507.0 | 148.0 | 3.43× faster |
| broadcast arrays | 1,024 elements | 819.5 | 238.5 | 3.44× faster |
| positive | 1,024 elements | 643.4 | 187.2 | 3.44× faster |
| inner | 1,024 elements | 949.5 | 276.0 | 3.44× faster |
| distance | 1,024 elements | 1,778.5 | 516.7 | 3.44× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| broadcast arrays | 3 elements | 819.0 | 236.5 | 3.46× faster |
| rollaxis | 16 × 64 | 513.0 | 148.0 | 3.47× faster |
| dot | 1,024 elements | 833.3 | 240.2 | 3.47× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,650.0 | 1,340.0 | 3.47× faster |
| stack | 1,024 elements | 1,877.3 | 538.9 | 3.48× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,940.0 | 1,130.0 | 3.49× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,220.0 | 1,210.0 | 3.49× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 700.0 | 200.0 | 3.50× faster |
| in-place bitwise and | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| in-place bitwise or | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| in-place bitwise xor | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,680.0 | 480.0 | 3.50× faster |
| meshgrid | two 32-element vectors | 7,095.5 | 2,027.0 | 3.50× faster |
| integer operator.matmul | 3 elements, int64 | 471.6 | 134.1 | 3.52× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 850.0 | 3.53× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 24,000.0 | 6,800.0 | 3.53× faster |
| vecdot | 3 elements | 446.5 | 126.0 | 3.54× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| ravel multi index | 3 elements | 633.0 | 178.0 | 3.56× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,500.0 | 2,950.0 | 3.56× faster |
| Arguments: astype dtype | 512 × 3, float64 | 890.0 | 250.0 | 3.56× faster |
| Output reuse: prod | 512 × 3, float64 | 3,840.0 | 1,075.0 | 3.57× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,650.0 | 2,700.0 | 3.57× faster |
| identity | 32 × 32 | 1,351.5 | 376.5 | 3.59× faster |
| take | 3 elements | 625.0 | 174.0 | 3.59× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,875.0 | 800.0 | 3.59× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,125.0 | 1,980.0 | 3.60× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 900.0 | 250.0 | 3.60× faster |
| moveaxis | 1 × 3 | 1,705.5 | 473.5 | 3.60× faster |
| all | 1,024 elements | 1,572.4 | 435.7 | 3.61× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,120.0 | 310.0 | 3.61× faster |
| moveaxis | 16 × 64 | 1,714.0 | 473.0 | 3.62× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,900.0 | 800.0 | 3.62× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,450.0 | 400.0 | 3.62× faster |
| sin | 1,024 elements | 4,224.2 | 1,163.1 | 3.63× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,130.0 | 310.0 | 3.65× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,800.0 | 2,950.0 | 3.66× faster |
| cross | 1,024 × 3 | 16,989.0 | 4,639.7 | 3.66× faster |
| arcsinh | 1,024 elements | 6,715.0 | 1,827.5 | 3.67× faster |
| flatnonzero | 3 elements | 765.0 | 208.0 | 3.68× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 9,820.0 | 2,670.0 | 3.68× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,660.0 | 450.0 | 3.69× faster |
| Output reuse: take | 512 × 3, float64 | 3,435.0 | 930.0 | 3.69× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,600.0 | 700.0 | 3.71× faster |
| squared length | 1,024 elements | 854.8 | 230.1 | 3.71× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 9,900.0 | 2,650.0 | 3.74× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 750.0 | 200.0 | 3.75× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 750.0 | 200.0 | 3.75× faster |
| Arguments: full like shape | 8 × 3, float64 | 825.0 | 220.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 399.9 | 3.75× faster |
| Output reuse: argmin | 8 × 3, float64 | 640.0 | 170.0 | 3.76× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,520.0 | 1,465.0 | 3.77× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,900.0 | 500.0 | 3.80× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,635.0 | 430.0 | 3.80× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,650.0 | 1,220.0 | 3.81× faster |
| where | 3 elements | 487.8 | 127.9 | 3.81× faster |
| full like | 3 elements | 620.5 | 162.5 | 3.82× faster |
| integer operator.true divide | 3 elements, int64 | 544.3 | 142.2 | 3.83× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,450.0 | 1,680.0 | 3.84× faster |
| argmax | 1,024 elements | 1,195.0 | 310.5 | 3.85× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,580.0 | 410.0 | 3.85× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,700.0 | 700.0 | 3.86× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 580.0 | 150.0 | 3.87× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,550.0 | 400.0 | 3.88× faster |
| broadcast shapes | 1,024 elements | 791.0 | 204.0 | 3.88× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,280.0 | 330.0 | 3.88× faster |
| full | 3 elements | 485.0 | 125.0 | 3.88× faster |
| Output reuse: argmax | 8 × 3, float64 | 660.0 | 170.0 | 3.88× faster |
| identity | 2 × 2 | 1,056.0 | 271.5 | 3.89× faster |
| degrees | 1,024 elements | 1,208.9 | 309.9 | 3.90× faster |
| rad2deg | 1,024 elements | 1,213.3 | 310.2 | 3.91× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,840.0 | 470.0 | 3.91× faster |
| interp.unordered | 1,024 elements | 41,544.5 | 10,610.5 | 3.92× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,880.0 | 480.0 | 3.92× faster |
| Array protocol: repr | 1,024 int64 elements | 15,690.0 | 3,991.0 | 3.93× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 790.0 | 200.0 | 3.95× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 830.0 | 210.0 | 3.95× faster |
| Arguments: ones like shape | 8 × 3, float64 | 830.0 | 210.0 | 3.95× faster |
| stack | 3 elements | 1,339.0 | 338.6 | 3.95× faster |
| interp.unordered | 3 elements | 644.5 | 162.0 | 3.98× faster |
| broadcast shapes | 3 elements | 813.0 | 204.0 | 3.99× faster |
| isposinf | 1,024 elements | 1,647.0 | 413.0 | 3.99× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,400.0 | 350.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,400.0 | 350.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 550.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 800.0 | 200.0 | 4.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 800.0 | 200.0 | 4.00× faster |
| unique: return index | 512 elements | 13,240.0 | 3,300.0 | 4.01× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,360.0 | 1,330.0 | 4.03× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,220.0 | 550.0 | 4.04× faster |
| searchsorted | 3 elements | 589.5 | 145.5 | 4.05× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,360.0 | 335.0 | 4.06× faster |
| ptp | 1,024 elements | 1,568.5 | 386.0 | 4.06× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,130.0 | 520.0 | 4.10× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,050.0 | 500.0 | 4.10× faster |
| operator.matmul | 3 elements | 480.5 | 117.0 | 4.11× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| sin out | 512 elements | 2,730.0 | 660.0 | 4.14× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,120.0 | 270.0 | 4.15× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,480.0 | 1,320.0 | 4.15× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,700.0 | 650.0 | 4.15× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,625.0 | 390.0 | 4.17× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,500.0 | 600.0 | 4.17× faster |
| repeat | 3 elements | 584.0 | 140.0 | 4.17× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,795.0 | 430.0 | 4.17× faster |
| Arguments: take wrap | 512 × 3, float64 | 4,740.0 | 1,130.0 | 4.19× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,100.0 | 500.0 | 4.20× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 500.0 | 4.20× faster |
| Array method: mean | 1,024 elements | 1,542.0 | 365.5 | 4.22× faster |
| cumsum | 1,024 elements | 4,262.5 | 1,008.0 | 4.23× faster |
| Array method: sum | 3 elements | 376.1 | 88.9 | 4.23× faster |
| interp | 3 elements | 644.5 | 152.0 | 4.24× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,700.0 | 400.0 | 4.25× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,200.0 | 750.0 | 4.27× faster |
| Array method: all | 3 elements | 638.7 | 149.3 | 4.28× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,140.0 | 500.0 | 4.28× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 700.0 | 4.29× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 13,800.0 | 3,200.0 | 4.31× faster |
| around | 1,024 elements | 910.0 | 211.0 | 4.31× faster |
| ix  | 1,024 elements | 1,482.0 | 342.5 | 4.33× faster |
| Array protocol: contains | 1,024 int64 elements | 1,123.4 | 259.5 | 4.33× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,300.0 | 300.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,300.0 | 300.0 | 4.33× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,050.0 | 700.0 | 4.36× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,050.0 | 700.0 | 4.36× faster |
| log10 | 1,024 elements | 4,712.0 | 1,080.0 | 4.36× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 13,550.0 | 3,100.0 | 4.37× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,350.0 | 765.0 | 4.38× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,800.0 | 410.0 | 4.39× faster |
| Output reuse: log10 | 512 × 3, float64 | 6,830.0 | 1,550.0 | 4.41× faster |
| ix  | 3 elements | 1,466.8 | 332.2 | 4.42× faster |
| round | 1,024 elements | 841.3 | 190.3 | 4.42× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,550.0 | 350.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,550.0 | 800.0 | 4.44× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,340.0 | 750.0 | 4.45× faster |
| 2D vector cross product | pre-existing rows | 314.2 | 70.4 | 4.46× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 31,030.0 | 6,950.0 | 4.46× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 400.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 400.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 400.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 400.0 | 4.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 400.0 | 4.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,350.0 | 300.0 | 4.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,350.0 | 300.0 | 4.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,350.0 | 300.0 | 4.50× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,150.0 | 700.0 | 4.50× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,330.0 | 740.0 | 4.50× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,800.0 | 400.0 | 4.50× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,700.0 | 600.0 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 900.0 | 200.0 | 4.50× faster |
| expand dims | 1,024 elements | 1,040.5 | 231.0 | 4.50× faster |
| expand dims | 3 elements | 1,043.5 | 231.5 | 4.51× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,220.0 | 490.0 | 4.53× faster |
| broadcast to | 1,024 elements | 1,493.5 | 328.5 | 4.55× faster |
| hstack | 1,024 elements | 1,488.5 | 327.1 | 4.55× faster |
| broadcast to | 3 elements | 1,498.0 | 328.5 | 4.56× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,235.0 | 490.0 | 4.56× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,600.0 | 350.0 | 4.57× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,600.0 | 350.0 | 4.57× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,440.0 | 315.0 | 4.57× faster |
| argmin | 3 elements | 659.0 | 144.0 | 4.58× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,300.0 | 500.0 | 4.60× faster |
| nansum | 1,024 elements, finite/NaN | 4,400.5 | 955.0 | 4.61× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,530.0 | 330.0 | 4.64× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,530.0 | 330.0 | 4.64× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 32,015.0 | 6,880.0 | 4.65× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 27,775.0 | 5,960.0 | 4.66× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,565.0 | 550.0 | 4.66× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,570.0 | 550.0 | 4.67× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,950.0 | 630.0 | 4.68× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| argmax | 3 elements | 663.5 | 140.5 | 4.72× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,465.0 | 310.0 | 4.73× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,900.0 | 400.0 | 4.75× faster |
| std | 1,024 elements | 5,888.5 | 1,236.5 | 4.76× faster |
| ravel multi index | 1,024 elements | 3,701.0 | 776.5 | 4.77× faster |
| fabs | 1,024 elements | 1,549.5 | 323.0 | 4.80× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,935.0 | 2,070.0 | 4.80× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,505.0 | 5,920.0 | 4.82× faster |
| inner | 3 elements | 515.5 | 107.0 | 4.82× faster |
| array split | 3 elements | 3,257.0 | 673.0 | 4.84× faster |
| array split | 1,024 elements | 3,822.5 | 787.5 | 4.85× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 350.0 | 4.86× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 350.0 | 4.86× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,910.0 | 2,040.0 | 4.86× faster |
| split | 1,024 elements | 4,265.5 | 870.0 | 4.90× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,400.0 | 1,100.0 | 4.91× faster |
| split | 3 elements | 3,679.0 | 748.0 | 4.92× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 13,800.0 | 2,800.0 | 4.93× faster |
| Array method: any | 1,024 elements | 1,249.0 | 253.0 | 4.94× faster |
| nonzero | 1,024 elements | 2,967.0 | 600.5 | 4.94× faster |
| argsort | 3 elements, non-monotonic | 771.0 | 156.0 | 4.94× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 13,850.0 | 2,800.0 | 4.95× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,900.0 | 2,800.0 | 4.96× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,900.0 | 2,800.0 | 4.96× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,900.0 | 2,800.0 | 4.96× faster |
| amin | 1,024 elements | 961.3 | 193.6 | 4.97× faster |
| around | 3 elements | 666.0 | 133.5 | 4.99× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,140.0 | 5,030.0 | 5.00× faster |
| meshgrid | two 3-element vectors | 6,386.0 | 1,277.5 | 5.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,500.0 | 700.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,500.0 | 1,100.0 | 5.00× faster |
| in-place right shift | 3 elements | 500.0 | 100.0 | 5.00× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,170.0 | 5,020.0 | 5.01× faster |
| sum | 1,024 elements | 1,089.2 | 217.1 | 5.02× faster |
| amax | 1,024 elements | 972.9 | 193.8 | 5.02× faster |
| array | 1,024 elements | 21,006.0 | 4,181.3 | 5.02× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,415.0 | 480.0 | 5.03× faster |
| Output reuse: logical and | 8 × 3, float64 | 920.0 | 180.0 | 5.11× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,890.0 | 565.0 | 5.12× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,690.0 | 330.0 | 5.12× faster |
| zeros like | 1,024 elements | 872.8 | 170.0 | 5.13× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 350.0 | 5.14× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,400.0 | 2,800.0 | 5.14× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,400.0 | 2,800.0 | 5.14× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,400.0 | 2,800.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 14,500.0 | 2,800.0 | 5.18× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 14,500.0 | 2,800.0 | 5.18× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,875.0 | 4,990.0 | 5.19× faster |
| flatnonzero | 1,024 elements | 3,380.0 | 651.5 | 5.19× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,500.0 | 1,060.0 | 5.19× faster |
| Output reuse: amin | 8 × 3, float64 | 1,300.0 | 250.0 | 5.20× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 25,945.0 | 4,980.0 | 5.21× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 14,100.0 | 2,700.0 | 5.22× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,530.0 | 5,080.0 | 5.22× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,400.0 | 650.0 | 5.23× faster |
| zeros like: dtype=int | 512 elements | 890.0 | 170.0 | 5.24× faster |
| zeros like: dtype=float | 512 elements | 890.0 | 170.0 | 5.24× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,100.0 | 400.0 | 5.25× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 14,700.0 | 2,800.0 | 5.25× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 26,750.0 | 5,060.0 | 5.29× faster |
| zeros like: dtype=bool | 8 elements | 745.0 | 140.0 | 5.32× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 799.9 | 150.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,220.0 | 415.0 | 5.35× faster |
| Array method: mean | 3 elements | 1,320.5 | 246.5 | 5.36× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,270.0 | 420.0 | 5.40× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,000.0 | 1,100.0 | 5.45× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,200.0 | 950.0 | 5.47× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,200.0 | 400.0 | 5.50× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,200.0 | 400.0 | 5.50× faster |
| in-place bitwise or | 3 elements | 550.0 | 100.0 | 5.50× faster |
| dot | 3 elements | 396.0 | 71.9 | 5.51× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,660.0 | 5,010.0 | 5.52× faster |
| Output reuse: radians | 512 × 3, float64 | 1,660.0 | 300.0 | 5.53× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,325.0 | 600.0 | 5.54× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,870.0 | 5,010.0 | 5.56× faster |
| 3D vector dot product | pre-existing rows | 399.6 | 71.8 | 5.57× faster |
| argwhere | 1,024 elements | 3,980.4 | 713.4 | 5.58× faster |
| 2D vector dot product | pre-existing rows | 394.3 | 70.6 | 5.58× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,400.0 | 250.0 | 5.60× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,070.0 | 190.0 | 5.63× faster |
| argmin | 1,024 elements | 1,188.5 | 210.0 | 5.66× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,400.0 | 600.0 | 5.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,400.0 | 600.0 | 5.67× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,150.0 | 900.0 | 5.72× faster |
| radians | 1,024 elements | 1,208.7 | 210.8 | 5.73× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,585.0 | 450.0 | 5.74× faster |
| deg2rad | 1,024 elements | 1,209.5 | 210.4 | 5.75× faster |
| zeros like: dtype=float | 8 elements | 750.0 | 130.0 | 5.77× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,200.0 | 900.0 | 5.78× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,200.0 | 900.0 | 5.78× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,200.0 | 900.0 | 5.78× faster |
| Output reuse: logical xor | 8 × 3, float64 | 925.0 | 160.0 | 5.78× faster |
| zeros like: dtype=bool | 512 elements | 810.0 | 140.0 | 5.79× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,800.0 | 1,000.0 | 5.80× faster |
| ones like | 3 elements | 749.0 | 129.0 | 5.81× faster |
| Output reuse: logical or | 8 × 3, float64 | 930.0 | 160.0 | 5.81× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,560.0 | 440.0 | 5.82× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,750.0 | 300.0 | 5.83× faster |
| zeros like: dtype=int | 8 elements | 760.0 | 130.0 | 5.85× faster |
| round | 3 elements | 630.6 | 107.3 | 5.88× faster |
| searchsorted | 1,024 elements | 9,442.0 | 1,586.0 | 5.95× faster |
| ones | 3 elements | 529.7 | 88.9 | 5.96× faster |
| unique: return index, return counts, return inverse | 512 elements | 20,860.0 | 3,480.0 | 5.99× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 300.0 | 6.00× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 450.0 | 6.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 300.0 | 6.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,800.0 | 300.0 | 6.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,050.0 | 500.0 | 6.10× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,040.0 | 170.0 | 6.12× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,450.0 | 400.0 | 6.13× faster |
| diagflat | 32 elements | 2,498.5 | 407.0 | 6.14× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,550.0 | 250.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| Output reuse: sum | 8 × 3, float64 | 1,180.0 | 190.0 | 6.21× faster |
| Arguments: interp period | 8 elements | 5,800.0 | 930.0 | 6.24× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,500.0 | 400.0 | 6.25× faster |
| Arguments: unique options | 512 elements | 20,510.0 | 3,280.0 | 6.25× faster |
| ptp | 3 elements | 1,334.5 | 213.0 | 6.27× faster |
| unique: return index | 8 elements | 2,715.0 | 430.0 | 6.31× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,725.0 | 430.0 | 6.34× faster |
| random.randint | 1,024 elements | 8,144.5 | 1,282.0 | 6.35× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 800.0 | 6.38× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,785.0 | 280.0 | 6.38× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| Output reuse: prod | 8 × 3, float64 | 1,155.0 | 180.0 | 6.42× faster |
| outer | 3 elements | 1,153.5 | 179.0 | 6.44× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,485.0 | 230.0 | 6.46× faster |
| cumsum | 3 elements | 866.5 | 133.5 | 6.49× faster |
| random.uniform | 3 elements | 1,112.0 | 169.5 | 6.56× faster |
| mean | 1,024 elements | 1,811.5 | 275.5 | 6.58× faster |
| isneginf | 3 elements | 825.5 | 125.0 | 6.60× faster |
| Output reuse: isneginf | 8 × 3, float64 | 860.0 | 130.0 | 6.62× faster |
| prod | 3 elements | 908.0 | 136.5 | 6.65× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,700.0 | 400.0 | 6.75× faster |
| tile | 1,024 elements | 2,184.0 | 323.5 | 6.75× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 13,595.5 | 2,006.5 | 6.78× faster |
| linspace: dtype=int64 | 8 samples | 3,200.0 | 470.0 | 6.81× faster |
| 2D vector squared length | pre-existing rows | 426.2 | 62.3 | 6.84× faster |
| 3D vector squared length | pre-existing rows | 426.1 | 61.9 | 6.88× faster |
| hstack | 3 elements | 989.4 | 143.3 | 6.90× faster |
| squared length | 3 elements | 428.1 | 61.9 | 6.92× faster |
| any | 3 elements | 1,161.5 | 167.0 | 6.96× faster |
| zeros like | 3 elements | 678.0 | 97.4 | 6.96× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| interp.periodic | 3 elements | 5,615.0 | 800.0 | 7.02× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,600.0 | 370.0 | 7.03× faster |
| Output reuse: all | 8 × 3, float64 | 1,200.0 | 170.0 | 7.06× faster |
| diagflat | 3 elements | 2,192.0 | 310.0 | 7.07× faster |
| clip | 3 elements | 1,178.9 | 166.4 | 7.08× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,590.0 | 360.0 | 7.19× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,600.0 | 500.0 | 7.20× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,300.0 | 1,700.0 | 7.24× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,230.0 | 170.0 | 7.24× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,100.0 | 700.0 | 7.29× faster |
| Output reuse: any | 8 × 3, float64 | 1,240.0 | 170.0 | 7.29× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,185.0 | 160.0 | 7.41× faster |
| Arguments: index memoryview | 8 × 3, float64 | 965.0 | 130.0 | 7.42× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,200.0 | 700.0 | 7.43× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,900.0 | 1,600.0 | 7.44× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,440.0 | 1,665.0 | 7.47× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 200.0 | 7.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,785.0 | 1,700.0 | 7.52× faster |
| linspace: dtype=float64 | 8 samples | 2,790.0 | 370.0 | 7.54× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,495.0 | 1,650.0 | 7.57× faster |
| indices | 2 × 2 | 1,539.5 | 200.0 | 7.70× faster |
| amax | 3 elements | 836.1 | 108.0 | 7.74× faster |
| cumprod | 3 elements | 823.1 | 105.1 | 7.83× faster |
| amin | 3 elements | 839.2 | 106.3 | 7.89× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,030.0 | 130.0 | 7.92× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,000.0 | 250.0 | 8.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 200.0 | 8.00× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,210.0 | 150.0 | 8.07× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,060.0 | 130.0 | 8.15× faster |
| isposinf | 3 elements | 1,016.5 | 124.0 | 8.20× faster |
| linspace: dtype=bool | 8 samples | 2,980.0 | 360.0 | 8.28× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,740.0 | 210.0 | 8.29× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,110.0 | 250.0 | 8.44× faster |
| linspace: retstep=True | 8 samples | 2,580.0 | 300.0 | 8.60× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,290.0 | 150.0 | 8.60× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,730.0 | 200.0 | 8.65× faster |
| 3D vector squared distance | pre-existing rows | 663.9 | 76.2 | 8.71× faster |
| roll | 1,024 elements | 3,873.5 | 441.5 | 8.77× faster |
| squared distance | 3 elements | 666.0 | 75.7 | 8.80× faster |
| linspace: endpoint=False | 8 samples | 2,390.0 | 270.0 | 8.85× faster |
| sum | 3 elements | 882.7 | 99.5 | 8.87× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,600.0 | 400.0 | 9.00× faster |
| 2D vector squared distance | pre-existing rows | 669.7 | 73.6 | 9.10× faster |
| linspace | 1,024 elements | 3,240.9 | 354.2 | 9.15× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,450.0 | 700.0 | 9.21× faster |
| Output reuse: any | 512 × 3, float64 | 4,340.0 | 470.0 | 9.23× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 400.0 | 9.25× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,500.0 | 700.0 | 9.29× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,500.0 | 700.0 | 9.29× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,600.0 | 700.0 | 9.43× faster |
| 3D vector distance | pre-existing rows | 1,075.9 | 113.9 | 9.45× faster |
| 2D vector distance | pre-existing rows | 1,075.1 | 113.3 | 9.49× faster |
| distance | 3 elements | 1,091.6 | 113.6 | 9.61× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,220.0 | 230.0 | 9.65× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,220.0 | 230.0 | 9.65× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,800.1 | 700.0 | 9.71× faster |
| 3D vector length (norm) | pre-existing rows | 776.6 | 79.1 | 9.82× faster |
| any | 1,024 elements | 1,650.5 | 168.0 | 9.82× faster |
| nansum | 3 elements, finite/NaN | 2,252.5 | 229.0 | 9.84× faster |
| Output reuse: all | 512 × 3, float64 | 4,625.0 | 470.0 | 9.84× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,900.0 | 700.0 | 9.86× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,900.0 | 700.0 | 9.86× faster |
| linalg.norm | 3 elements | 774.2 | 78.4 | 9.88× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 250.0 | 10.00× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,000.0 | 700.0 | 10.00× faster |
| random.randint | 3 elements | 2,324.0 | 231.5 | 10.04× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,050.0 | 800.0 | 10.06× faster |
| mean | 3 elements | 1,590.0 | 157.0 | 10.13× faster |
| 2D vector length (norm) | pre-existing rows | 784.9 | 77.3 | 10.15× faster |
| all | 3 elements | 1,073.2 | 104.8 | 10.24× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,850.0 | 180.0 | 10.28× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,750.0 | 170.0 | 10.29× faster |
| determinant | 3 × 3 | 1,413.3 | 136.1 | 10.38× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 13,425.0 | 1,285.0 | 10.45× faster |
| linalg.det | 3 × 3 | 1,424.7 | 135.9 | 10.48× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,550.0 | 140.0 | 11.07× faster |
| tile | 3 elements | 1,672.0 | 145.5 | 11.49× faster |
| Output reuse: mean | 8 × 3, float64 | 2,250.0 | 190.0 | 11.84× faster |
| Output reuse: var | 8 × 3, float64 | 5,235.0 | 430.0 | 12.17× faster |
| mean method: out | 512 × 4 × 3, float64 | 26,690.0 | 2,170.0 | 12.30× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,200.0 | 500.0 | 12.40× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,200.0 | 500.0 | 12.40× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,200.0 | 500.0 | 12.40× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 26,705.0 | 2,150.0 | 12.42× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,250.0 | 500.0 | 12.50× faster |
| argwhere | 3 elements | 1,342.8 | 105.8 | 12.69× faster |
| unique: return counts | 8 elements | 4,835.0 | 380.0 | 12.72× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,400.0 | 500.0 | 12.80× faster |
| normalize | 3 elements | 1,197.4 | 93.4 | 12.82× faster |
| nanmax | 3 elements, finite/NaN | 1,571.5 | 122.0 | 12.88× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,450.0 | 500.0 | 12.90× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 200.0 | 13.00× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,500.0 | 500.0 | 13.00× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,500.0 | 500.0 | 13.00× faster |
| Output reuse: std | 8 × 3, float64 | 5,540.0 | 420.0 | 13.19× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,600.0 | 500.0 | 13.20× faster |
| nanmin | 3 elements, finite/NaN | 1,585.5 | 119.5 | 13.27× faster |
| roll | 3 elements | 3,501.0 | 262.0 | 13.36× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,680.0 | 200.0 | 13.40× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,330.0 | 615.0 | 13.54× faster |
| mean function: out | 512 × 4 × 3, float64 | 28,335.0 | 2,090.0 | 13.56× faster |
| 3D vector normalization | pre-existing rows | 1,250.3 | 92.2 | 13.56× faster |
| linspace | 3 elements | 2,423.3 | 177.0 | 13.69× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 28,640.0 | 2,080.0 | 13.77× faster |
| 2D vector normalization | pre-existing rows | 1,242.6 | 90.2 | 13.78× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,935.0 | 140.0 | 13.82× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,345.0 | 530.0 | 13.86× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,550.0 | 400.0 | 13.88× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,600.0 | 400.0 | 14.00× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,600.0 | 400.0 | 14.00× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,700.0 | 400.0 | 14.25× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,900.0 | 400.0 | 14.75× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,510.0 | 170.0 | 14.76× faster |
| Array protocol: contains | 3 int64 elements | 885.8 | 59.6 | 14.86× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,000.0 | 400.0 | 15.00× faster |
| sum method: out | 512 × 4 × 3, float64 | 24,935.0 | 1,620.0 | 15.39× faster |
| random.seed | seed value | 1,425.5 | 92.5 | 15.41× faster |
| Arguments: unique equal nan | 8 elements | 4,785.0 | 310.0 | 15.44× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,090.0 | 1,620.0 | 15.49× faster |
| Arguments: unique options | 8 elements | 8,260.0 | 530.0 | 15.58× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,300.0 | 400.0 | 15.75× faster |
| sum function: out | 512 × 4 × 3, float64 | 25,530.0 | 1,580.0 | 16.16× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 25,760.0 | 1,570.0 | 16.41× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,450.0 | 330.0 | 16.52× faster |
| Arguments: var correction | 8 × 3, float64 | 5,285.0 | 310.0 | 17.05× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,265.0 | 300.0 | 17.55× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,690.0 | 310.0 | 18.35× faster |
| Arguments: std correction | 8 × 3, float64 | 5,620.0 | 300.0 | 18.73× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,580.0 | 290.0 | 19.24× faster |
| Output reuse: ptp | 512 × 3, float64 | 18,030.0 | 830.0 | 21.72× faster |
| std | 3 elements | 4,990.0 | 205.5 | 24.28× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 17,370.0 | 655.0 | 26.52× faster |
| unique | 3 elements | 5,300.0 | 191.1 | 27.73× faster |
| Output reuse: amax | 8 × 3, float64 | 7,470.0 | 260.0 | 28.73× faster |
| isclose | 3 elements | 7,962.0 | 269.5 | 29.54× faster |
| unique: axis=0, return index | 8 × 2 | 14,060.0 | 450.0 | 31.24× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 19,420.0 | 550.0 | 35.31× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 186,430.0 | 5,230.0 | 35.65× faster |
| unique: axis=0, return counts | 512 × 2 | 135,830.0 | 3,780.0 | 35.93× faster |
| unique: axis=0, return counts | 8 × 2 | 16,095.0 | 410.0 | 39.26× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 153,700.0 | 3,830.0 | 40.13× faster |
| unique: axis=0, return index | 512 × 2 | 145,150.0 | 3,485.0 | 41.65× faster |
| allclose | 3 elements | 9,057.5 | 180.0 | 50.32× faster |
| 3D vector cross product | pre-existing rows | 9,771.0 | 99.0 | 98.70× faster |
| cross | 3 elements | 9,772.5 | 98.6 | 99.11× faster |
| Array protocol: repr | 3 int64 elements | 11,153.5 | 86.9 | 128.35× faster |
| coplanar | 4 points | 12,320.0 | 66.5 | 185.26× faster |
| coplanar | 1,024 points | 754,608.0 | 987.0 | 764.55× faster |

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

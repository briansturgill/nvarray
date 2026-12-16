# nvarray full benchmark (arm64, windows)

**2026-12-16 01:05 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1989/1997**
Median nvarray vs NumPy: **2.43× faster** · Average nvarray vs NumPy: **3.99× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| asarray **NumPy wins** | 1,024 elements | 77.0 | 82.5 | 1.07× slower |
| asarray **NumPy wins** | 3 elements | 78.0 | 82.5 | 1.06× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 77.0 | 80.0 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 77.0 | 80.0 | 1.04× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 51.1 | 51.2 | 1.00× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 51.2 | 51.3 | 1.00× slower |
| Arguments: asarray copy | 8 × 3, float64 | 110.0 | 110.0 | same speed |
| Arguments: array copy | 512 × 3, float64 | 110.0 | 110.0 | same speed |
| Array method: tolist | 3 elements | 100.2 | 99.4 | 1.01× faster |
| Array method: tobytes | 1,024 elements | 197.4 | 194.3 | 1.02× faster |
| Array method: tobytes | 3 elements | 81.2 | 78.2 | 1.04× faster |
| Arguments: array copy | 8 × 3, float64 | 110.0 | 105.0 | 1.05× faster |
| Arguments: asarray copy | 512 × 3, float64 | 110.0 | 105.0 | 1.05× faster |
| Output reuse: isnan | 512 × 3, float64 | 445.0 | 410.0 | 1.09× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,400.0 | 3,100.0 | 1.10× faster |
| Output reuse: isinf | 512 × 3, float64 | 450.0 | 410.0 | 1.10× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 55,506.0 | 50,526.5 | 1.10× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 50,575.0 | 45,843.0 | 1.10× faster |
| Array protocol: reversed | 3 int64 elements | 214.4 | 192.9 | 1.11× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 112.0 | 100.0 | 1.12× faster |
| Array method: tolist.rows | 3 × 3 float64 | 156.0 | 137.5 | 1.13× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,250.0 | 1,100.0 | 1.14× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 2,200.0 | 1.14× faster |
| Output reuse: left shift | 512 × 3, int64 | 690.0 | 600.0 | 1.15× faster |
| Output reuse: right shift | 512 × 3, int64 | 690.0 | 595.0 | 1.16× faster |
| Array method: tolist | 1,024 elements | 11,588.5 | 9,849.0 | 1.18× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,900.0 | 3,300.0 | 1.18× faster |
| Array method: transpose | 1,024 elements | 180.0 | 152.0 | 1.18× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,085.0 | 2,600.0 | 1.19× faster |
| integer mod | 1,024 elements, int64 | 1,391.9 | 1,169.5 | 1.19× faster |
| integer remainder | 1,024 elements, int64 | 1,392.0 | 1,169.2 | 1.19× faster |
| ceil | 1,024 elements | 412.7 | 345.2 | 1.20× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,275.0 | 2,730.0 | 1.20× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 1,000.0 | 1.20× faster |
| Arguments: astype copy | 8 × 3, float64 | 120.0 | 100.0 | 1.20× faster |
| Arguments: astype copy | 512 × 3, float64 | 120.0 | 100.0 | 1.20× faster |
| hypot | 1,024 elements | 3,032.5 | 2,519.6 | 1.20× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,540.0 | 3,760.0 | 1.21× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,900.0 | 1.21× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,900.0 | 1.21× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,900.0 | 1.21× faster |
| Array method: transpose | 3 elements | 183.5 | 151.0 | 1.22× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,405.8 | 1,154.1 | 1.22× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,900.0 | 3,200.0 | 1.22× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,430.4 | 1,168.8 | 1.22× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,100.0 | 1,700.0 | 1.24× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,700.0 | 1.24× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,850.0 | 1.24× faster |
| Array method: reshape | 1,024 elements | 136.8 | 109.7 | 1.25× faster |
| power | 3 elements | 268.7 | 215.3 | 1.25× faster |
| Array method: ravel | 1,024 elements | 97.8 | 78.3 | 1.25× faster |
| Array method: ravel | 3 elements | 97.9 | 78.3 | 1.25× faster |
| pow | 3 elements | 269.5 | 214.3 | 1.26× faster |
| integer negative | 1,024 elements, int64 | 415.5 | 329.8 | 1.26× faster |
| Array method: prod | 1,024 elements | 1,690.5 | 1,339.0 | 1.26× faster |
| integer absolute | 1,024 elements, int64 | 419.9 | 331.2 | 1.27× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 51,044.0 | 40,219.0 | 1.27× faster |
| Output reuse: floor | 512 × 3, float64 | 470.0 | 370.0 | 1.27× faster |
| integer abs | 1,024 elements, int64 | 418.5 | 326.2 | 1.28× faster |
| add | 3 elements | 249.3 | 194.1 | 1.28× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 2,100.0 | 1.29× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,860.0 | 4,540.0 | 1.29× faster |
| integer add | 1,024 elements, int64 | 468.6 | 361.9 | 1.29× faster |
| Output reuse: sqrt | 512 × 3, float64 | 790.0 | 610.0 | 1.30× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,885.0 | 4,540.0 | 1.30× faster |
| true divide | 1,024 elements | 485.6 | 373.2 | 1.30× faster |
| remainder | 3 elements | 269.7 | 207.0 | 1.30× faster |
| divide | 1,024 elements | 483.2 | 370.1 | 1.31× faster |
| right shift | 1,024 elements | 525.3 | 402.3 | 1.31× faster |
| multiply | 3 elements | 247.8 | 189.6 | 1.31× faster |
| Arguments: fromiter count | 512 Python integers | 7,020.0 | 5,360.0 | 1.31× faster |
| subtract | 3 elements | 248.5 | 189.5 | 1.31× faster |
| integer divmod | 1,024 elements, int64 | 1,895.8 | 1,445.2 | 1.31× faster |
| float64 | scalar 1,024 | 103.0 | 78.5 | 1.31× faster |
| mod | 3 elements | 271.1 | 206.4 | 1.31× faster |
| operator.divmod | 1,024 elements | 1,916.9 | 1,458.8 | 1.31× faster |
| Output reuse: sign | 512 × 3, float64 | 1,000.0 | 760.0 | 1.32× faster |
| fromiter | 1,024 elements | 13,605.0 | 10,333.5 | 1.32× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 47,043.5 | 35,695.5 | 1.32× faster |
| Output reuse: degrees | 8 × 3, float64 | 290.0 | 220.0 | 1.32× faster |
| left shift | 1,024 elements | 509.2 | 385.4 | 1.32× faster |
| integer operator.negative | 1,024 elements, int64 | 424.4 | 320.9 | 1.32× faster |
| bincount | 1,024 elements | 1,546.5 | 1,166.5 | 1.33× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 400.0 | 300.0 | 1.33× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 320.0 | 240.0 | 1.33× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,350.3 | 1,012.6 | 1.33× faster |
| float64 | scalar 3 | 105.0 | 78.5 | 1.34× faster |
| Arguments: fromiter count | 8 Python integers | 470.0 | 350.0 | 1.34× faster |
| isnan | 1,024 elements | 419.0 | 309.0 | 1.36× faster |
| integer operator.absolute | 1,024 elements, int64 | 431.3 | 316.9 | 1.36× faster |
| isinf | 1,024 elements | 419.5 | 307.5 | 1.36× faster |
| Output reuse: logical not | 512 × 3, float64 | 860.0 | 630.0 | 1.37× faster |
| operator.right shift | 1,024 elements | 535.2 | 390.7 | 1.37× faster |
| zeros | 1,024 elements | 230.5 | 167.8 | 1.37× faster |
| integer minimum | 1,024 elements, int64 | 509.2 | 370.6 | 1.37× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,600.0 | 1.38× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,200.0 | 1,600.0 | 1.38× faster |
| zeros | 3 elements | 119.7 | 87.0 | 1.38× faster |
| nvarray | 3 elements | 119.6 | 86.5 | 1.38× faster |
| operator.left shift | 1,024 elements | 515.8 | 372.6 | 1.38× faster |
| integer floor divide | 1,024 elements, int64 | 1,401.1 | 1,006.7 | 1.39× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,700.0 | 2,650.0 | 1.40× faster |
| integer maximum | 1,024 elements, int64 | 517.4 | 370.1 | 1.40× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 500.0 | 1.40× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 500.0 | 1.40× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,641.9 | 1,167.1 | 1.41× faster |
| frombuffer.writable | 1,024 elements | 167.5 | 119.0 | 1.41× faster |
| frombuffer | 1,024 elements | 165.5 | 117.5 | 1.41× faster |
| frombuffer.writable | 3 elements | 165.5 | 117.5 | 1.41× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,825.0 | 11,210.0 | 1.41× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,890.0 | 11,220.0 | 1.42× faster |
| in-place floor divide | 1,024 elements | 1,700.0 | 1,200.0 | 1.42× faster |
| maximum | 1,024 elements | 489.3 | 345.2 | 1.42× faster |
| integer operator.add | 1,024 elements, int64 | 484.9 | 342.0 | 1.42× faster |
| Arguments: bincount weights | 512 elements | 1,080.0 | 760.0 | 1.42× faster |
| Output reuse: square | 8 × 3, float64 | 270.0 | 190.0 | 1.42× faster |
| Output reuse: divmod | 8 × 3, float64 | 910.0 | 640.0 | 1.42× faster |
| Array method: reshape | 3 elements | 137.1 | 96.4 | 1.42× faster |
| operator.floordiv | 1,024 elements | 1,408.9 | 990.5 | 1.42× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,700.0 | 2,600.0 | 1.42× faster |
| iterable | 3 elements | 111.0 | 78.0 | 1.42× faster |
| frombuffer | 3 elements | 166.5 | 117.0 | 1.42× faster |
| minimum | 1,024 elements | 494.8 | 347.5 | 1.42× faster |
| Output reuse: trunc | 512 × 3, float64 | 470.0 | 330.0 | 1.42× faster |
| Output reuse: exp | 8 × 3, float64 | 300.0 | 210.0 | 1.43× faster |
| iterable | 1,024 elements | 111.5 | 78.0 | 1.43× faster |
| integer not equal | 1,024 elements, int64 | 460.8 | 322.0 | 1.43× faster |
| nvarray | 1,024 elements | 230.5 | 160.8 | 1.43× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 2,300.0 | 1.43× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,300.0 | 1,600.0 | 1.44× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,300.0 | 1,600.0 | 1.44× faster |
| Output reuse: square | 512 × 3, float64 | 460.0 | 320.0 | 1.44× faster |
| Output reuse: stack | 512 × 3, float64 | 4,500.0 | 3,130.0 | 1.44× faster |
| empty | 3 elements | 120.5 | 83.8 | 1.44× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,500.0 | 1.44× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,500.0 | 1.44× faster |
| Output reuse: logical not | 8 × 3, float64 | 275.0 | 190.0 | 1.45× faster |
| fmax | 1,024 elements | 520.5 | 359.5 | 1.45× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,050.0 | 2,100.0 | 1.45× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,600.0 | 1,100.0 | 1.45× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 1,650.0 | 1.45× faster |
| fmin | 1,024 elements | 525.0 | 360.5 | 1.46× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 860.0 | 590.0 | 1.46× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 16,000.0 | 10,950.0 | 1.46× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 865.0 | 590.0 | 1.47× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,500.0 | 1,700.0 | 1.47× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,500.0 | 1,700.0 | 1.47× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,000.0 | 680.0 | 1.47× faster |
| fmin.different | 1,024 elements | 493.5 | 335.0 | 1.47× faster |
| Arguments: empty like shape | 8 × 3, float64 | 280.0 | 190.0 | 1.47× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 2,100.0 | 1.48× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,000.0 | 2,700.0 | 1.48× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 460.0 | 310.0 | 1.48× faster |
| Output reuse: ceil | 512 × 3, float64 | 460.0 | 310.0 | 1.48× faster |
| fromiter | 3 elements | 371.0 | 248.5 | 1.49× faster |
| integer greater equal | 1,024 elements, int64 | 426.7 | 285.5 | 1.49× faster |
| true divide | 3 elements | 242.6 | 162.3 | 1.49× faster |
| integer less equal | 1,024 elements, int64 | 427.3 | 285.3 | 1.50× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 2,000.0 | 1.50× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 1,600.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 400.0 | 1.50× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 2,200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 300.0 | 200.0 | 1.50× faster |
| Arguments: transpose axes | 8 × 3, float64 | 360.0 | 240.0 | 1.50× faster |
| Output reuse: log | 8 × 3, float64 | 330.0 | 220.0 | 1.50× faster |
| Output reuse: trunc | 8 × 3, float64 | 270.0 | 180.0 | 1.50× faster |
| divide | 3 elements | 243.5 | 162.3 | 1.50× faster |
| integer equal | 1,024 elements, int64 | 427.8 | 285.0 | 1.50× faster |
| trunc | 3 elements | 252.5 | 168.0 | 1.50× faster |
| floor divide | 3 elements | 270.1 | 179.7 | 1.50× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,500.0 | 8,300.0 | 1.51× faster |
| 3D vector subtraction | pre-existing rows | 260.8 | 172.9 | 1.51× faster |
| integer less | 1,024 elements, int64 | 431.4 | 286.0 | 1.51× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 470.0 | 310.0 | 1.52× faster |
| Output reuse: isfinite | 512 × 3, float64 | 440.0 | 290.0 | 1.52× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,600.0 | 8,300.0 | 1.52× faster |
| 3D vector component-wise multiplication | pre-existing rows | 260.1 | 171.1 | 1.52× faster |
| integer greater | 1,024 elements, int64 | 433.5 | 285.1 | 1.52× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,315.0 | 1,520.0 | 1.52× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 2,100.0 | 1.52× faster |
| 2D vector subtraction | pre-existing rows | 260.6 | 170.4 | 1.53× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,600.0 | 1,700.0 | 1.53× faster |
| floor | 1,024 elements | 412.6 | 269.3 | 1.53× faster |
| ndim | 3 elements | 152.5 | 99.5 | 1.53× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 1,500.0 | 1.53× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 460.0 | 300.0 | 1.53× faster |
| Output reuse: rint | 512 × 3, float64 | 460.0 | 300.0 | 1.53× faster |
| 2D vector component-wise multiplication | pre-existing rows | 260.1 | 169.2 | 1.54× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,300.0 | 8,000.0 | 1.54× faster |
| Arguments: empty like shape | 512 × 3, float64 | 300.0 | 195.0 | 1.54× faster |
| ndim | 1,024 elements | 152.5 | 99.0 | 1.54× faster |
| 3D vector addition | pre-existing rows | 261.2 | 169.5 | 1.54× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,220.0 | 1,440.0 | 1.54× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,800.0 | 8,300.0 | 1.54× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,700.0 | 1,100.0 | 1.55× faster |
| interp.periodic | 1,024 elements | 25,446.0 | 16,451.0 | 1.55× faster |
| array | 3 elements | 219.0 | 141.4 | 1.55× faster |
| 2D vector addition | pre-existing rows | 259.3 | 167.3 | 1.55× faster |
| negative | 1,024 elements | 411.8 | 265.2 | 1.55× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,900.0 | 8,300.0 | 1.55× faster |
| Output reuse: radians | 8 × 3, float64 | 280.0 | 180.0 | 1.56× faster |
| round.decimals | 1,024 elements | 2,152.0 | 1,382.0 | 1.56× faster |
| empty | 1,024 elements | 142.5 | 91.4 | 1.56× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,760.0 | 2,410.0 | 1.56× faster |
| integer operator.not equal | 1,024 elements, int64 | 477.6 | 305.7 | 1.56× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,500.0 | 8,000.0 | 1.56× faster |
| around.decimals | 1,024 elements | 2,096.5 | 1,340.5 | 1.56× faster |
| Output reuse: arcsin | 8 × 3, float64 | 360.0 | 230.0 | 1.57× faster |
| Output reuse: expm1 | 8 × 3, float64 | 345.0 | 220.0 | 1.57× faster |
| abs | 1,024 elements | 413.0 | 263.2 | 1.57× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,300.0 | 2,100.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,300.0 | 2,100.0 | 1.57× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,400.0 | 1.57× faster |
| Output reuse: log2 | 8 × 3, float64 | 330.0 | 210.0 | 1.57× faster |
| fabs | 3 elements | 253.5 | 161.0 | 1.57× faster |
| sqrt | 1,024 elements | 612.6 | 388.8 | 1.58× faster |
| Output reuse: signbit | 512 × 3, float64 | 410.0 | 260.0 | 1.58× faster |
| absolute | 1,024 elements | 416.5 | 263.9 | 1.58× faster |
| pow | 1,024 elements | 6,831.0 | 4,323.9 | 1.58× faster |
| power | 1,024 elements | 6,824.8 | 4,316.7 | 1.58× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 950.0 | 600.0 | 1.58× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 950.0 | 600.0 | 1.58× faster |
| add | 1,024 elements | 481.1 | 303.4 | 1.59× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,329.1 | 1,466.7 | 1.59× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,700.0 | 1.59× faster |
| where(condition): 1d | 8 elements | 270.0 | 170.0 | 1.59× faster |
| Output reuse: arctan | 8 × 3, float64 | 350.0 | 220.0 | 1.59× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 12,900.0 | 8,100.0 | 1.59× faster |
| concatenate | 3 elements | 441.5 | 276.5 | 1.60× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,200.0 | 8,250.0 | 1.60× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 500.0 | 1.60× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 400.0 | 250.0 | 1.60× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 500.0 | 1.60× faster |
| square | 3 elements | 267.5 | 167.0 | 1.60× faster |
| copysign | 3 elements | 278.0 | 173.5 | 1.60× faster |
| signbit | 3 elements | 263.0 | 164.0 | 1.60× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 690.0 | 430.0 | 1.60× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 690.0 | 430.0 | 1.60× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 690.0 | 430.0 | 1.60× faster |
| Arguments: transpose axes | 512 × 3, float64 | 370.0 | 230.0 | 1.61× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,200.0 | 8,200.0 | 1.61× faster |
| Output reuse: round | 512 × 3, float64 | 870.0 | 540.0 | 1.61× faster |
| Arguments: take clip | 8 × 3, float64 | 710.0 | 440.0 | 1.61× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,750.0 | 1,700.0 | 1.62× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 12,950.0 | 8,000.0 | 1.62× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 340.0 | 210.0 | 1.62× faster |
| sqrt out | 512 elements | 470.0 | 290.0 | 1.62× faster |
| squeeze | 1 × 3 | 247.5 | 152.5 | 1.62× faster |
| fmin | 3 elements | 285.0 | 175.5 | 1.62× faster |
| var | 3 elements | 4,562.5 | 2,808.5 | 1.62× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 650.0 | 400.0 | 1.62× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 650.0 | 400.0 | 1.62× faster |
| vecdot | 1,024 elements | 889.0 | 547.0 | 1.63× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,845.5 | 2,365.6 | 1.63× faster |
| Output reuse: divide | 512 × 3, float64 | 700.0 | 430.0 | 1.63× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,700.0 | 7,800.0 | 1.63× faster |
| fmax | 3 elements | 281.0 | 172.5 | 1.63× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,250.0 | 2,600.0 | 1.63× faster |
| subtract | 1,024 elements | 492.5 | 301.1 | 1.64× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,700.0 | 1,650.0 | 1.64× faster |
| integer operator.equal | 1,024 elements, int64 | 442.8 | 270.6 | 1.64× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,100.0 | 8,000.0 | 1.64× faster |
| integer operator.greater equal | 1,024 elements, int64 | 443.2 | 270.6 | 1.64× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,800.0 | 7,800.0 | 1.64× faster |
| multiply | 1,024 elements | 488.1 | 297.3 | 1.64× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,400.0 | 1.64× faster |
| Output reuse: minimum | 512 × 3, float64 | 920.0 | 560.0 | 1.64× faster |
| prod | 1,024 elements | 2,148.0 | 1,307.0 | 1.64× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,150.0 | 8,000.0 | 1.64× faster |
| trunc | 1,024 elements | 443.0 | 269.0 | 1.65× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,800.0 | 1,700.0 | 1.65× faster |
| integer operator.less | 1,024 elements, int64 | 445.1 | 270.2 | 1.65× faster |
| integer operator.greater | 1,024 elements, int64 | 445.4 | 270.0 | 1.65× faster |
| Output reuse: sinh | 8 × 3, float64 | 380.0 | 230.0 | 1.65× faster |
| integer operator.less equal | 1,024 elements, int64 | 447.1 | 269.8 | 1.66× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,360.0 | 820.0 | 1.66× faster |
| empty like | 3 elements | 206.5 | 124.5 | 1.66× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,315.0 | 790.0 | 1.66× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 1,800.0 | 1.67× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 600.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 500.0 | 300.0 | 1.67× faster |
| in-place floor divide | 3 elements | 500.0 | 300.0 | 1.67× faster |
| Output reuse: log1p | 8 × 3, float64 | 375.0 | 225.0 | 1.67× faster |
| integer floor divide | 3 elements, int64 | 247.0 | 148.1 | 1.67× faster |
| logical not | 1,024 elements | 664.7 | 398.1 | 1.67× faster |
| Array method: copy | 3 elements | 163.0 | 97.5 | 1.67× faster |
| Output reuse: maximum | 512 × 3, float64 | 920.0 | 550.0 | 1.67× faster |
| Output reuse: clip | 512 × 3, float64 | 2,260.0 | 1,350.0 | 1.67× faster |
| sin out | 8 elements | 310.0 | 185.0 | 1.68× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,350.0 | 1,400.0 | 1.68× faster |
| sinh | 3 elements | 257.5 | 153.0 | 1.68× faster |
| Output reuse: take | 8 × 3, float64 | 1,010.0 | 600.0 | 1.68× faster |
| arange | 1,024 elements | 450.6 | 266.8 | 1.69× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,300.0 | 1.69× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,300.0 | 1.69× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,300.0 | 1.69× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,050.0 | 1,800.0 | 1.69× faster |
| arctan | 3 elements | 257.5 | 151.5 | 1.70× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,100.0 | 3,000.0 | 1.70× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,260.0 | 740.0 | 1.70× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,910.0 | 1,120.0 | 1.71× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,900.0 | 1,700.0 | 1.71× faster |
| atleast 1d | 3 elements | 229.0 | 134.0 | 1.71× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,200.0 | 700.0 | 1.71× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 1,750.0 | 1.71× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 700.0 | 1.71× faster |
| arcsinh | 3 elements | 267.5 | 156.0 | 1.71× faster |
| fmin.different | 3 elements | 256.5 | 149.5 | 1.72× faster |
| Output reuse: abs | 8 × 3, float64 | 275.0 | 160.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,000.0 | 2,900.0 | 1.72× faster |
| atleast 1d | 1,024 elements | 229.0 | 132.5 | 1.73× faster |
| Array method: flatten | 3 elements | 164.2 | 94.9 | 1.73× faster |
| Output reuse: left shift | 8 × 3, int64 | 450.0 | 260.0 | 1.73× faster |
| Output reuse: right shift | 8 × 3, int64 | 450.0 | 260.0 | 1.73× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,500.0 | 1.73× faster |
| logical xor | 3 elements | 248.1 | 143.1 | 1.73× faster |
| integer equal | 3 elements, int64 | 248.2 | 143.0 | 1.74× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,600.0 | 6,100.0 | 1.74× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,650.0 | 17,060.0 | 1.74× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,540.0 | 885.0 | 1.74× faster |
| Output reuse: abs | 512 × 3, float64 | 470.0 | 270.0 | 1.74× faster |
| Output reuse: negative | 512 × 3, float64 | 470.0 | 270.0 | 1.74× faster |
| rad2deg | 3 elements | 225.7 | 129.6 | 1.74× faster |
| degrees | 3 elements | 225.6 | 129.5 | 1.74× faster |
| Output reuse: floor divide | 8 × 3, float64 | 610.0 | 350.0 | 1.74× faster |
| var | 1,024 elements | 5,909.5 | 3,389.5 | 1.74× faster |
| left shift | 3 elements | 244.9 | 140.3 | 1.75× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,300.0 | 5,900.0 | 1.75× faster |
| ones | 1,024 elements | 730.6 | 418.2 | 1.75× faster |
| expm1 | 3 elements | 254.5 | 145.5 | 1.75× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| in-place left shift | 1,024 elements | 700.0 | 400.0 | 1.75× faster |
| in-place right shift | 1,024 elements | 700.0 | 400.0 | 1.75× faster |
| integer greater | 3 elements, int64 | 249.3 | 142.4 | 1.75× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,700.0 | 6,100.0 | 1.75× faster |
| integer greater equal | 3 elements, int64 | 249.1 | 142.0 | 1.75× faster |
| integer less equal | 3 elements, int64 | 247.9 | 141.2 | 1.76× faster |
| arcsin | 3 elements | 262.5 | 149.5 | 1.76× faster |
| Array protocol: unpickle | 3 int64 elements | 1,952.9 | 1,112.0 | 1.76× faster |
| integer less | 3 elements, int64 | 248.3 | 141.3 | 1.76× faster |
| square | 1,024 elements | 436.0 | 248.0 | 1.76× faster |
| signbit | 1,024 elements | 400.0 | 227.5 | 1.76× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,200.0 | 5,800.0 | 1.76× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,500.0 | 5,400.0 | 1.76× faster |
| Arguments: bincount weights | 8 elements | 370.0 | 210.0 | 1.76× faster |
| Output reuse: log10 | 8 × 3, float64 | 370.0 | 210.0 | 1.76× faster |
| integer not equal | 3 elements, int64 | 247.8 | 140.6 | 1.76× faster |
| Arguments: searchsorted right | 512 elements | 670.0 | 380.0 | 1.76× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,700.0 | 1.76× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,000.0 | 1,700.0 | 1.76× faster |
| integer power | 3 elements, int64 | 246.2 | 139.5 | 1.76× faster |
| rint | 3 elements | 257.0 | 145.5 | 1.77× faster |
| Output reuse: amax | 512 × 3, float64 | 9,330.0 | 5,280.0 | 1.77× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| integer pow | 3 elements, int64 | 246.4 | 139.1 | 1.77× faster |
| integer remainder | 3 elements, int64 | 247.2 | 139.4 | 1.77× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,400.0 | 5,300.0 | 1.77× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,200.0 | 1,800.0 | 1.78× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 1,800.0 | 1.78× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 450.0 | 1.78× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 450.0 | 1.78× faster |
| integer mod | 3 elements, int64 | 247.2 | 139.0 | 1.78× faster |
| Output reuse: tan | 512 × 3, float64 | 4,590.0 | 2,580.0 | 1.78× faster |
| isfinite | 1,024 elements | 419.5 | 235.5 | 1.78× faster |
| logical or | 3 elements | 253.0 | 142.0 | 1.78× faster |
| copysign | 1,024 elements | 702.0 | 394.0 | 1.78× faster |
| flip | 3 elements | 355.5 | 199.5 | 1.78× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,405.0 | 17,060.0 | 1.78× faster |
| right shift | 3 elements | 246.0 | 138.0 | 1.78× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,400.0 | 1.79× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 920.0 | 515.0 | 1.79× faster |
| size | 3 elements | 185.0 | 103.5 | 1.79× faster |
| size | 1,024 elements | 185.0 | 103.5 | 1.79× faster |
| log1p | 3 elements | 264.0 | 147.5 | 1.79× faster |
| not equal | 3 elements | 254.5 | 142.1 | 1.79× faster |
| integer add | 3 elements, int64 | 247.1 | 137.9 | 1.79× faster |
| bitwise and | 3 elements | 248.4 | 138.6 | 1.79× faster |
| flip | 1,024 elements | 358.5 | 200.0 | 1.79× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,050.0 | 1,700.0 | 1.79× faster |
| less | 3 elements | 255.2 | 142.2 | 1.79× faster |
| Output reuse: less equal | 512 × 3, float64 | 790.0 | 440.0 | 1.80× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,810.0 | 8,800.0 | 1.80× faster |
| less equal | 3 elements | 255.5 | 142.2 | 1.80× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| where(condition): 2d | 8 × 2 | 450.0 | 250.0 | 1.80× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 500.0 | 1.80× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 500.0 | 1.80× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 500.0 | 1.80× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 500.0 | 1.80× faster |
| Output reuse: negative | 8 × 3, float64 | 270.0 | 150.0 | 1.80× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 499.9 | 1.80× faster |
| bitwise and | 1,024 elements | 469.2 | 260.4 | 1.80× faster |
| greater | 3 elements | 256.6 | 142.4 | 1.80× faster |
| exp | 3 elements | 250.5 | 139.0 | 1.80× faster |
| equal | 3 elements | 256.1 | 142.0 | 1.80× faster |
| bitwise or | 3 elements | 250.0 | 138.6 | 1.80× faster |
| bitwise xor | 3 elements | 248.6 | 137.6 | 1.81× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,350.0 | 1,300.0 | 1.81× faster |
| not equal | 1,024 elements | 582.1 | 321.6 | 1.81× faster |
| greater equal | 3 elements | 257.5 | 142.1 | 1.81× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 580.0 | 320.0 | 1.81× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 780.0 | 430.0 | 1.81× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,450.0 | 1,900.0 | 1.82× faster |
| log10 | 3 elements | 261.5 | 144.0 | 1.82× faster |
| Output reuse: less | 512 × 3, float64 | 790.0 | 435.0 | 1.82× faster |
| Output reuse: greater | 512 × 3, float64 | 790.0 | 435.0 | 1.82× faster |
| Output reuse: greater equal | 512 × 3, float64 | 800.0 | 440.0 | 1.82× faster |
| deg2rad | 3 elements | 228.9 | 125.8 | 1.82× faster |
| 3D vector component-wise division | pre-existing rows | 256.2 | 140.8 | 1.82× faster |
| radians | 3 elements | 227.2 | 124.6 | 1.82× faster |
| Output reuse: cos | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| log2 | 3 elements | 250.0 | 137.0 | 1.82× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 420.0 | 230.0 | 1.83× faster |
| Array method: astype | 3 elements | 202.7 | 111.0 | 1.83× faster |
| full | 1,024 elements | 670.5 | 367.0 | 1.83× faster |
| Output reuse: equal | 512 × 3, float64 | 805.0 | 440.0 | 1.83× faster |
| bitwise or | 1,024 elements | 474.1 | 259.0 | 1.83× faster |
| bincount | 3 elements | 273.0 | 149.0 | 1.83× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| bitwise xor | 1,024 elements | 472.8 | 257.7 | 1.83× faster |
| Output reuse: tan | 8 × 3, float64 | 340.0 | 185.0 | 1.84× faster |
| integer subtract | 3 elements, int64 | 245.9 | 133.7 | 1.84× faster |
| operator.divmod | 3 elements | 559.2 | 303.7 | 1.84× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 1,900.0 | 1.84× faster |
| Output reuse: power | 512 × 3, float64 | 10,170.0 | 5,520.0 | 1.84× faster |
| sign | 1,024 elements | 950.4 | 515.7 | 1.84× faster |
| arctan2 | 3 elements | 268.8 | 145.7 | 1.84× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,200.0 | 650.0 | 1.85× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| Output reuse: invert | 512 × 3, int64 | 480.0 | 260.0 | 1.85× faster |
| 2D vector component-wise division | pre-existing rows | 256.1 | 138.6 | 1.85× faster |
| Arguments: take wrap | 8 × 3, float64 | 740.0 | 400.0 | 1.85× faster |
| diagonal | 1 × 3 | 468.5 | 253.0 | 1.85× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,350.0 | 1.85× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 1,400.0 | 1.86× faster |
| sqrt out | 8 elements | 260.0 | 140.0 | 1.86× faster |
| Output reuse: rint | 8 × 3, float64 | 260.0 | 140.0 | 1.86× faster |
| integer multiply | 3 elements, int64 | 247.5 | 133.1 | 1.86× faster |
| Output reuse: not equal | 512 × 3, float64 | 800.0 | 430.0 | 1.86× faster |
| Array method: copy | 1,024 elements | 339.6 | 182.2 | 1.86× faster |
| integer subtract | 1,024 elements, int64 | 468.7 | 251.3 | 1.87× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,500.0 | 1.87× faster |
| Output reuse: positive | 8 × 3, float64 | 280.0 | 150.0 | 1.87× faster |
| Output reuse: sign | 8 × 3, float64 | 280.0 | 150.0 | 1.87× faster |
| unique: return counts | 512 elements | 7,210.0 | 3,860.0 | 1.87× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,900.0 | 1,550.0 | 1.87× faster |
| Array method: flatten | 1,024 elements | 340.2 | 181.8 | 1.87× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 400.0 | 1.88× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,600.0 | 1.88× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 400.0 | 1.88× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 400.0 | 1.88× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 400.0 | 1.88× faster |
| Output reuse: amin | 512 × 3, float64 | 9,330.0 | 4,975.0 | 1.88× faster |
| isscalar | 3 elements | 445.0 | 236.0 | 1.89× faster |
| Arguments: sort descending | 512 × 3, float64 | 8,300.0 | 4,400.0 | 1.89× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,540.0 | 815.0 | 1.89× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,050.0 | 3,200.0 | 1.89× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,650.0 | 1,400.0 | 1.89× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,900.0 | 1.89× faster |
| concatenate | 1,024 elements | 894.5 | 469.0 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 325.0 | 170.0 | 1.91× faster |
| nanmin | 1,024 elements, finite/NaN | 1,775.5 | 928.5 | 1.91× faster |
| Arguments: astype dtype | 8 × 3, float64 | 230.0 | 120.0 | 1.92× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,150.0 | 5,800.0 | 1.92× faster |
| nanmax | 1,024 elements, finite/NaN | 1,778.5 | 925.0 | 1.92× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| ceil | 3 elements | 229.7 | 119.4 | 1.92× faster |
| log | 3 elements | 261.0 | 135.5 | 1.93× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,400.0 | 2,800.0 | 1.93× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,400.0 | 2,800.0 | 1.93× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| Output reuse: sqrt | 8 × 3, float64 | 270.0 | 140.0 | 1.93× faster |
| Output reuse: floor | 8 × 3, float64 | 270.0 | 140.0 | 1.93× faster |
| Output reuse: ceil | 8 × 3, float64 | 270.0 | 140.0 | 1.93× faster |
| Output reuse: isinf | 8 × 3, float64 | 270.0 | 140.0 | 1.93× faster |
| Output reuse: signbit | 8 × 3, float64 | 270.0 | 140.0 | 1.93× faster |
| Output reuse: invert | 8 × 3, int64 | 270.0 | 140.0 | 1.93× faster |
| floor | 3 elements | 231.7 | 120.1 | 1.93× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 479.5 | 248.1 | 1.93× faster |
| logical and | 3 elements | 253.3 | 131.0 | 1.93× faster |
| isnan | 3 elements | 256.5 | 132.5 | 1.94× faster |
| divmod | 1,024 elements | 7,875.6 | 4,068.0 | 1.94× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| Output reuse: copysign | 512 × 3, float64 | 970.0 | 500.0 | 1.94× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 330.0 | 170.0 | 1.94× faster |
| Output reuse: sin | 8 × 3, float64 | 330.0 | 170.0 | 1.94× faster |
| Output reuse: arccos | 8 × 3, float64 | 350.0 | 180.0 | 1.94× faster |
| logical and | 1,024 elements | 999.0 | 513.6 | 1.95× faster |
| isinf | 3 elements | 255.0 | 131.0 | 1.95× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 1,900.0 | 1.95× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 1,900.0 | 1.95× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,275.0 | 17,070.0 | 1.95× faster |
| arange | 3 elements | 258.1 | 132.2 | 1.95× faster |
| isfinite | 3 elements | 260.0 | 133.0 | 1.95× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,550.0 | 5,900.0 | 1.96× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,600.0 | 4,900.0 | 1.96× faster |
| diagonal | 32 × 32 | 497.0 | 253.5 | 1.96× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,550.0 | 1,300.0 | 1.96× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,500.0 | 2,800.0 | 1.96× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,500.0 | 2,800.0 | 1.96× faster |
| Output reuse: isnan | 8 × 3, float64 | 275.0 | 140.0 | 1.96× faster |
| unique | 1,024 elements | 12,327.5 | 6,272.0 | 1.97× faster |
| Output reuse: concatenate | 8 × 3, float64 | 570.0 | 290.0 | 1.97× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,150.0 | 1,600.0 | 1.97× faster |
| hypot | 3 elements | 249.9 | 126.9 | 1.97× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 491.8 | 249.6 | 1.97× faster |
| isscalar | 1,024 elements | 436.5 | 221.5 | 1.97× faster |
| operator.xor | 1,024 elements | 486.7 | 246.7 | 1.97× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 247.0 | 125.1 | 1.97× faster |
| around.decimals | 3 elements | 1,430.5 | 724.5 | 1.97× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,650.0 | 5,900.0 | 1.97× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 33,645.0 | 17,030.0 | 1.98× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 8,300.0 | 4,200.0 | 1.98× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,300.0 | 5,700.0 | 1.98× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,250.0 | 630.0 | 1.98× faster |
| operator.floordiv | 3 elements | 260.0 | 131.0 | 1.98× faster |
| integer power | 1,024 elements, int64 | 1,293.2 | 651.0 | 1.99× faster |
| integer pow | 1,024 elements, int64 | 1,293.5 | 650.2 | 1.99× faster |
| integer divmod | 3 elements, int64 | 575.2 | 288.8 | 1.99× faster |
| operator.left shift | 3 elements | 258.6 | 129.5 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 350.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,500.0 | 1,750.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 500.0 | 250.0 | 2.00× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 6,800.0 | 3,400.0 | 2.00× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 8,400.0 | 4,200.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 500.0 | 250.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 300.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 300.0 | 150.0 | 2.00× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,560.0 | 1,780.0 | 2.00× faster |
| Output reuse: isfinite | 8 × 3, float64 | 280.0 | 140.0 | 2.00× faster |
| rint | 1,024 elements | 449.0 | 224.5 | 2.00× faster |
| squeeze | 1 × 16 × 64 | 240.5 | 120.0 | 2.00× faster |
| floor divide | 1,024 elements | 7,525.0 | 3,745.4 | 2.01× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,050.0 | 5,000.0 | 2.01× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,650.0 | 4,800.0 | 2.01× faster |
| integer operator.subtract | 1,024 elements, int64 | 477.7 | 236.9 | 2.02× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,410.0 | 1,195.0 | 2.02× faster |
| Array protocol: pickle | 3 int64 elements | 3,105.2 | 1,538.7 | 2.02× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,100.0 | 5,000.0 | 2.02× faster |
| full like | 1,024 elements | 822.0 | 406.0 | 2.02× faster |
| operator.right shift | 3 elements | 258.8 | 127.5 | 2.03× faster |
| Array method: min | 1,024 elements | 496.9 | 244.3 | 2.03× faster |
| Output reuse: power | 8 × 3, float64 | 570.0 | 280.0 | 2.04× faster |
| atleast 2d | 3 elements | 398.0 | 195.5 | 2.04× faster |
| atleast 2d | 1,024 elements | 398.0 | 195.5 | 2.04× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,500.0 | 2,700.0 | 2.04× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,750.0 | 1,350.0 | 2.04× faster |
| less equal | 1,024 elements | 578.9 | 284.1 | 2.04× faster |
| linspace: dtype=float64 | 512 samples | 3,240.0 | 1,590.0 | 2.04× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,650.0 | 1,300.0 | 2.04× faster |
| greater equal | 1,024 elements | 582.5 | 285.7 | 2.04× faster |
| less | 1,024 elements | 579.8 | 284.0 | 2.04× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,920.0 | 940.0 | 2.04× faster |
| equal | 1,024 elements | 580.3 | 284.0 | 2.04× faster |
| minimum | 3 elements | 252.8 | 123.7 | 2.04× faster |
| Output reuse: divmod | 512 × 3, float64 | 12,810.0 | 6,260.0 | 2.05× faster |
| greater | 1,024 elements | 583.2 | 284.8 | 2.05× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 820.0 | 400.0 | 2.05× faster |
| integer operator.bitwise and | 3 elements, int64 | 260.8 | 126.8 | 2.06× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,600.0 | 2.06× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,600.0 | 2.06× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 11,550.0 | 5,600.0 | 2.06× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 825.0 | 400.0 | 2.06× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,650.0 | 799.9 | 2.06× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,800.0 | 4,750.0 | 2.06× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,230.0 | 1,080.0 | 2.06× faster |
| arccos | 3 elements | 235.0 | 113.8 | 2.07× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 1,500.0 | 2.07× faster |
| normalize | 1,024 elements | 1,895.3 | 916.4 | 2.07× faster |
| integer operator.power | 1,024 elements, int64 | 1,316.6 | 636.2 | 2.07× faster |
| integer operator.equal | 3 elements, int64 | 262.0 | 126.6 | 2.07× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,400.0 | 2.07× faster |
| integer operator.bitwise or | 3 elements, int64 | 260.8 | 125.8 | 2.07× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,600.0 | 2,700.0 | 2.07× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,600.0 | 2,700.0 | 2.07× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,360.0 | 1,620.0 | 2.07× faster |
| Output reuse: fmax | 512 × 3, float64 | 830.0 | 400.0 | 2.08× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,300.0 | 2.08× faster |
| Output reuse: add | 8 × 3, float64 | 405.0 | 195.0 | 2.08× faster |
| operator.xor | 3 elements | 261.6 | 125.9 | 2.08× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,200.0 | 3,945.0 | 2.08× faster |
| integer multiply | 1,024 elements, int64 | 766.4 | 368.7 | 2.08× faster |
| Output reuse: arccos | 512 × 3, float64 | 5,510.0 | 2,650.0 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| integer operator.less equal | 3 elements, int64 | 263.1 | 126.0 | 2.09× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,550.0 | 1,700.0 | 2.09× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,100.0 | 2.09× faster |
| integer operator.not equal | 3 elements, int64 | 263.4 | 125.9 | 2.09× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11,300.0 | 5,400.0 | 2.09× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,350.0 | 1,600.0 | 2.09× faster |
| Array method: max | 1,024 elements | 501.0 | 239.2 | 2.09× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,200.0 | 1,050.0 | 2.10× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 6,500.0 | 3,100.0 | 2.10× faster |
| Output reuse: subtract | 512 × 3, float64 | 650.0 | 310.0 | 2.10× faster |
| Output reuse: multiply | 512 × 3, float64 | 650.0 | 310.0 | 2.10× faster |
| maximum | 3 elements | 253.4 | 120.7 | 2.10× faster |
| Output reuse: fmin | 512 × 3, float64 | 840.0 | 400.0 | 2.10× faster |
| shape | 3 elements | 165.0 | 78.5 | 2.10× faster |
| Output reuse: vecdot | 8 × 3, float64 | 610.0 | 290.0 | 2.10× faster |
| Output reuse: subtract | 8 × 3, float64 | 400.0 | 190.0 | 2.11× faster |
| Output reuse: multiply | 8 × 3, float64 | 400.0 | 190.0 | 2.11× faster |
| Output reuse: divide | 8 × 3, float64 | 400.0 | 190.0 | 2.11× faster |
| integer operator.power | 3 elements, int64 | 260.6 | 123.6 | 2.11× faster |
| shape | 1,024 elements | 164.5 | 78.0 | 2.11× faster |
| copy | 1,024 elements | 510.0 | 241.5 | 2.11× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,600.0 | 2,650.0 | 2.11× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,700.0 | 2.12× faster |
| integer operator.less | 3 elements, int64 | 264.1 | 124.5 | 2.12× faster |
| repeat | 1,024 elements | 1,754.5 | 827.0 | 2.12× faster |
| integer operator.greater | 3 elements, int64 | 265.7 | 125.2 | 2.12× faster |
| result type | 1,024 elements | 143.3 | 67.5 | 2.12× faster |
| Output reuse: exp | 512 × 3, float64 | 3,250.0 | 1,530.0 | 2.12× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 800.0 | 2.12× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 850.0 | 400.0 | 2.12× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 850.0 | 400.0 | 2.12× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 850.0 | 400.0 | 2.12× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 850.0 | 400.0 | 2.12× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 850.0 | 400.0 | 2.12× faster |
| integer operator.remainder | 3 elements, int64 | 260.5 | 122.5 | 2.13× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,000.0 | 4,700.0 | 2.13× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,000.0 | 470.0 | 2.13× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,000.0 | 470.0 | 2.13× faster |
| Output reuse: add | 512 × 3, float64 | 660.0 | 310.0 | 2.13× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,400.0 | 3,000.0 | 2.13× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 1,500.0 | 2.13× faster |
| result type | 3 elements | 143.9 | 67.4 | 2.14× faster |
| tan | 3 elements | 236.0 | 110.5 | 2.14× faster |
| integer operator.greater equal | 3 elements, int64 | 266.6 | 124.8 | 2.14× faster |
| Output reuse: hypot | 8 × 3, float64 | 470.0 | 220.0 | 2.14× faster |
| sin | 3 elements | 236.1 | 110.3 | 2.14× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,400.0 | 2.14× faster |
| Output reuse: fabs | 8 × 3, float64 | 300.0 | 140.0 | 2.14× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,300.0 | 4,800.0 | 2.15× faster |
| Output reuse: floor divide | 512 × 3, float64 | 12,555.0 | 5,850.0 | 2.15× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,650.0 | 1,700.0 | 2.15× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,350.0 | 2.15× faster |
| round.decimals | 3 elements | 1,476.0 | 687.0 | 2.15× faster |
| copy | 3 elements | 330.0 | 153.5 | 2.15× faster |
| tan | 1,024 elements | 3,702.5 | 1,720.9 | 2.15× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 1,300.0 | 2.15× faster |
| Arguments: tobytes order | 8 × 3, float64 | 280.0 | 130.0 | 2.15× faster |
| expm1 | 1,024 elements | 2,948.5 | 1,367.0 | 2.16× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 8,200.0 | 3,800.0 | 2.16× faster |
| logical not | 3 elements | 230.8 | 106.6 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 650.0 | 300.0 | 2.17× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,250.0 | 1,500.0 | 2.17× faster |
| cos | 3 elements | 232.3 | 107.2 | 2.17× faster |
| integer operator.subtract | 3 elements, int64 | 259.1 | 119.2 | 2.17× faster |
| linalg.norm | 1,024 elements | 1,205.9 | 554.5 | 2.17× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 8,500.0 | 3,900.0 | 2.18× faster |
| exp | 1,024 elements | 2,292.0 | 1,051.5 | 2.18× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,100.0 | 2.18× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,100.0 | 2.18× faster |
| ones like | 1,024 elements | 976.5 | 447.5 | 2.18× faster |
| Output reuse: fmin | 8 × 3, float64 | 415.0 | 190.0 | 2.18× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,380.0 | 2,000.0 | 2.19× faster |
| sign | 3 elements | 232.8 | 106.3 | 2.19× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,300.0 | 4,700.0 | 2.19× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,940.0 | 1,340.0 | 2.19× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,010.0 | 460.0 | 2.20× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 292.5 | 133.0 | 2.20× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,000.0 | 2.20× faster |
| integer negative | 3 elements, int64 | 229.5 | 104.2 | 2.20× faster |
| integer positive | 3 elements, int64 | 230.0 | 104.3 | 2.21× faster |
| integer operator.multiply | 3 elements, int64 | 259.2 | 117.5 | 2.21× faster |
| integer operator.multiply | 1,024 elements, int64 | 785.8 | 356.0 | 2.21× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,200.0 | 1,900.0 | 2.21× faster |
| bitwise not | 3 elements | 231.5 | 104.6 | 2.21× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,400.0 | 2.21× faster |
| integer absolute | 3 elements, int64 | 232.5 | 104.8 | 2.22× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,000.0 | 450.0 | 2.22× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,000.0 | 900.0 | 2.22× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,000.0 | 900.0 | 2.22× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 450.0 | 2.22× faster |
| bitwise invert | 3 elements | 232.9 | 104.8 | 2.22× faster |
| integer operator.add | 3 elements, int64 | 259.8 | 116.9 | 2.22× faster |
| invert | 3 elements | 232.6 | 104.6 | 2.22× faster |
| positive | 3 elements | 230.4 | 103.6 | 2.22× faster |
| integer abs | 3 elements, int64 | 233.8 | 104.9 | 2.23× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,210.0 | 2,330.0 | 2.24× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,350.0 | 1,050.0 | 2.24× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,030.0 | 460.0 | 2.24× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,250.0 | 2.24× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 899.9 | 400.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 800.0 | 2.25× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 400.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 400.0 | 2.25× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 450.0 | 200.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 450.0 | 200.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 900.0 | 400.0 | 2.25× faster |
| variable-count repeat | 8 elements, int64, reversed | 900.0 | 399.9 | 2.25× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 620.0 | 275.0 | 2.25× faster |
| integer positive | 1,024 elements, int64 | 421.8 | 187.0 | 2.26× faster |
| arctan | 1,024 elements | 3,585.5 | 1,586.0 | 2.26× faster |
| integer minimum | 3 elements, int64 | 248.8 | 110.0 | 2.26× faster |
| where(condition): 1d | 512 elements | 1,200.0 | 530.0 | 2.26× faster |
| Output reuse: cos | 512 × 3, float64 | 4,180.0 | 1,845.0 | 2.27× faster |
| invert | 1,024 elements | 419.8 | 185.2 | 2.27× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 590.0 | 260.0 | 2.27× faster |
| Arguments: interp period | 512 elements | 10,770.0 | 4,740.0 | 2.27× faster |
| indices | 32 × 32 | 2,330.0 | 1,024.5 | 2.27× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 14,900.0 | 6,550.0 | 2.27× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 410.0 | 180.0 | 2.28× faster |
| Output reuse: fmax | 8 × 3, float64 | 410.0 | 180.0 | 2.28× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,300.0 | 6,700.0 | 2.28× faster |
| integer maximum | 3 elements, int64 | 249.5 | 109.2 | 2.28× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,400.0 | 2,800.0 | 2.29× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 700.0 | 2.29× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 700.0 | 2.29× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,200.0 | 1,400.0 | 2.29× faster |
| linspace: retstep=True | 512 samples | 3,040.0 | 1,330.0 | 2.29× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 350.0 | 2.29× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 800.0 | 350.0 | 2.29× faster |
| bitwise not | 1,024 elements | 422.3 | 184.4 | 2.29× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,350.0 | 2.30× faster |
| Output reuse: remainder | 8 × 3, float64 | 620.0 | 270.0 | 2.30× faster |
| bitwise invert | 1,024 elements | 423.3 | 184.2 | 2.30× faster |
| unravel index | 3 elements | 500.0 | 217.5 | 2.30× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 14,950.0 | 6,500.0 | 2.30× faster |
| cos | 1,024 elements | 2,837.0 | 1,232.4 | 2.30× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,000.0 | 6,500.0 | 2.31× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,000.0 | 6,500.0 | 2.31× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,040.0 | 450.0 | 2.31× faster |
| bool | scalar 1,024 | 179.5 | 77.5 | 2.32× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,300.0 | 6,600.0 | 2.32× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,350.0 | 6,600.0 | 2.33× faster |
| sqrt | 3 elements | 225.1 | 96.7 | 2.33× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,400.0 | 6,600.1 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 700.0 | 300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 700.0 | 300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 700.0 | 300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 700.0 | 300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 700.0 | 300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 700.0 | 300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 700.0 | 300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 700.0 | 300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 700.0 | 300.0 | 2.33× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,100.0 | 900.0 | 2.33× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 700.0 | 300.0 | 2.33× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,900.0 | 2,100.0 | 2.33× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 700.0 | 300.0 | 2.33× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,900.0 | 2,100.0 | 2.33× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,450.0 | 1,900.0 | 2.34× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 11,500.0 | 4,900.0 | 2.35× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,150.0 | 2.35× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,340.0 | 570.0 | 2.35× faster |
| count nonzero | 3 elements | 217.5 | 92.5 | 2.35× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,000.0 | 1,700.0 | 2.35× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,650.0 | 700.0 | 2.36× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 4,700.0 | 2.36× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,300.0 | 5,200.0 | 2.37× faster |
| Array method: all | 1,024 elements | 1,140.1 | 480.9 | 2.37× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 5,100.0 | 2.37× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,555.0 | 5,290.0 | 2.37× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| abs | 3 elements | 235.4 | 99.0 | 2.38× faster |
| integer operator.positive | 1,024 elements, int64 | 428.4 | 180.1 | 2.38× faster |
| linspace: dtype=bool | 512 samples | 3,700.0 | 1,555.0 | 2.38× faster |
| Output reuse: minimum | 8 × 3, float64 | 405.0 | 170.0 | 2.38× faster |
| 3D vector absolute value | pre-existing rows | 234.9 | 98.3 | 2.39× faster |
| bool | scalar 3 | 184.5 | 77.0 | 2.40× faster |
| 2D vector absolute value | pre-existing rows | 234.2 | 97.6 | 2.40× faster |
| Output reuse: round | 8 × 3, float64 | 650.0 | 270.0 | 2.41× faster |
| arccos | 1,024 elements | 4,264.2 | 1,769.8 | 2.41× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,100.0 | 1,700.0 | 2.41× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 410.0 | 170.0 | 2.41× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,150.0 | 1,300.0 | 2.42× faster |
| absolute | 3 elements | 239.2 | 98.7 | 2.42× faster |
| logical or | 1,024 elements | 998.9 | 411.9 | 2.43× faster |
| transpose | 16 × 64 | 293.5 | 121.0 | 2.43× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,400.0 | 1,400.0 | 2.43× faster |
| Output reuse: sum | 512 × 3, float64 | 4,080.0 | 1,680.0 | 2.43× faster |
| transpose | 1 × 3 | 294.0 | 121.0 | 2.43× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,180.0 | 2,540.0 | 2.43× faster |
| arcsin | 1,024 elements | 4,209.0 | 1,727.5 | 2.44× faster |
| nonzero | 3 elements | 393.5 | 161.5 | 2.44× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,100.0 | 450.0 | 2.44× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 9,300.0 | 3,800.0 | 2.45× faster |
| frombuffer.offset | 1,024 elements | 325.5 | 133.0 | 2.45× faster |
| Arguments: index range | 512 × 3, float64 | 17,160.0 | 7,000.0 | 2.45× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,950.0 | 1,200.0 | 2.46× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| isclose | 1,024 elements | 10,632.5 | 4,318.0 | 2.46× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,300.0 | 6,200.0 | 2.47× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,300.0 | 6,200.0 | 2.47× faster |
| where | 1,024 elements | 1,100.4 | 445.4 | 2.47× faster |
| negative | 3 elements | 238.3 | 96.4 | 2.47× faster |
| linspace: dtype=int64 | 512 samples | 4,030.0 | 1,630.0 | 2.47× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,300.0 | 930.0 | 2.47× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,600.0 | 6,300.0 | 2.48× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,650.0 | 6,300.0 | 2.48× faster |
| Array method: min | 3 elements | 376.5 | 151.4 | 2.49× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,700.0 | 6,300.0 | 2.49× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,700.0 | 6,300.0 | 2.49× faster |
| frombuffer.offset | 3 elements | 333.5 | 133.5 | 2.50× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,395.0 | 2,960.0 | 2.50× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,750.0 | 1,500.0 | 2.50× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,500.0 | 1,400.0 | 2.50× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| in-place bitwise and | 3 elements | 500.0 | 200.0 | 2.50× faster |
| in-place bitwise or | 3 elements | 500.0 | 200.0 | 2.50× faster |
| in-place right shift | 3 elements | 500.0 | 200.0 | 2.50× faster |
| Output reuse: copysign | 8 × 3, float64 | 400.0 | 160.0 | 2.50× faster |
| column stack | 1,024 elements | 2,318.5 | 927.0 | 2.50× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,400.0 | 6,150.0 | 2.50× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 506.9 | 201.3 | 2.52× faster |
| integer operator.invert | 1,024 elements, int64 | 437.4 | 173.3 | 2.52× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,100.0 | 3,600.0 | 2.53× faster |
| 2D vector unary plus | pre-existing rows | 241.5 | 95.5 | 2.53× faster |
| mod | 1,024 elements | 7,517.7 | 2,970.3 | 2.53× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,450.0 | 6,100.0 | 2.53× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 1,500.0 | 2.53× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 380.0 | 150.0 | 2.53× faster |
| remainder | 1,024 elements | 7,533.1 | 2,972.5 | 2.53× faster |
| take | 1,024 elements | 2,457.0 | 967.5 | 2.54× faster |
| integer operator.positive | 3 elements, int64 | 243.0 | 95.6 | 2.54× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 560.0 | 220.0 | 2.55× faster |
| logical xor | 1,024 elements | 911.1 | 357.9 | 2.55× faster |
| integer operator.negative | 3 elements, int64 | 246.2 | 96.7 | 2.55× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,560.0 | 1,000.0 | 2.56× faster |
| Output reuse: maximum | 8 × 3, float64 | 410.0 | 160.0 | 2.56× faster |
| Output reuse: equal | 8 × 3, float64 | 410.0 | 160.0 | 2.56× faster |
| Output reuse: less | 8 × 3, float64 | 410.0 | 160.0 | 2.56× faster |
| Output reuse: less equal | 8 × 3, float64 | 410.0 | 160.0 | 2.56× faster |
| Output reuse: greater equal | 8 × 3, float64 | 410.0 | 160.0 | 2.56× faster |
| fliplr | 1,024 elements | 268.0 | 104.5 | 2.56× faster |
| integer operator.invert | 3 elements, int64 | 247.5 | 96.4 | 2.57× faster |
| 3D vector unary plus | pre-existing rows | 245.3 | 95.4 | 2.57× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 700.0 | 2.57× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 350.0 | 2.57× faster |
| Array method: max | 3 elements | 388.8 | 151.0 | 2.57× faster |
| fliplr | 3 elements | 269.5 | 104.0 | 2.59× faster |
| sum method: out | 8 × 4 × 3, float64 | 985.0 | 380.0 | 2.59× faster |
| array equiv | 3 elements | 1,037.0 | 399.5 | 2.60× faster |
| integer operator.absolute | 3 elements, int64 | 245.1 | 94.3 | 2.60× faster |
| linspace: array endpoints, axis=1 | 512 samples | 11,795.0 | 4,530.0 | 2.60× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,850.0 | 710.0 | 2.61× faster |
| Arguments: tobytes order | 512 × 3, float64 | 965.0 | 370.0 | 2.61× faster |
| Output reuse: sin | 512 × 3, float64 | 4,550.0 | 1,740.0 | 2.61× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,300.0 | 2.62× faster |
| Array protocol: iter | 1,024 int64 elements | 19,292.0 | 7,352.9 | 2.62× faster |
| Output reuse: greater | 8 × 3, float64 | 420.0 | 160.0 | 2.62× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 15,000.0 | 5,700.0 | 2.63× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,611.0 | 7,438.9 | 2.64× faster |
| divmod | 3 elements | 564.7 | 213.9 | 2.64× faster |
| integer true divide | 1,024 elements, int64 | 1,673.8 | 632.6 | 2.65× faster |
| intp | scalar 1,024 | 198.5 | 75.0 | 2.65× faster |
| integer divide | 1,024 elements, int64 | 1,676.8 | 632.6 | 2.65× faster |
| Output reuse: sinh | 512 × 3, float64 | 7,170.0 | 2,690.0 | 2.67× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 799.9 | 300.0 | 2.67× faster |
| variable-count repeat | 8 elements, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| variable-count repeat | 8 elements, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 600.0 | 2.67× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,000.0 | 750.0 | 2.67× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,400.0 | 900.0 | 2.67× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 900.0 | 2.67× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 800.0 | 300.0 | 2.67× faster |
| in-place power | 1,024 elements | 800.0 | 300.0 | 2.67× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 14,700.0 | 5,500.0 | 2.67× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,100.0 | 4,150.0 | 2.67× faster |
| reshape | 1,024 elements | 454.5 | 169.0 | 2.69× faster |
| sinh | 1,024 elements | 4,917.5 | 1,827.5 | 2.69× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 507.2 | 188.4 | 2.69× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| diag | 32 elements | 959.0 | 353.0 | 2.72× faster |
| matmul | 1,024 elements | 896.5 | 329.4 | 2.72× faster |
| unravel index | 1,024 elements | 1,903.0 | 699.0 | 2.72× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,550.0 | 1,300.0 | 2.73× faster |
| Arguments: reshape copy | 512 × 3, float64 | 970.0 | 355.0 | 2.73× faster |
| linspace: endpoint=False | 512 samples | 2,815.0 | 1,030.0 | 2.73× faster |
| 2D vector addition | indexed row, tuple as right operand | 509.7 | 186.2 | 2.74× faster |
| int64 | scalar 3 | 204.0 | 74.5 | 2.74× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 510.5 | 186.3 | 2.74× faster |
| int64 | scalar 1,024 | 204.5 | 74.5 | 2.74× faster |
| 2D vector addition | indexed row, tuple as left operand | 508.4 | 185.2 | 2.75× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 800.0 | 2.75× faster |
| in-place mod | 3 elements | 550.0 | 200.0 | 2.75× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 440.0 | 160.0 | 2.75× faster |
| Arguments: index range | 8 × 3, float64 | 1,240.0 | 450.0 | 2.76× faster |
| array equiv | 1,024 elements | 1,487.5 | 539.0 | 2.76× faster |
| array equal | 3 elements | 892.0 | 323.0 | 2.76× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 513.3 | 185.7 | 2.76× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,800.0 | 650.0 | 2.77× faster |
| 3D vector negation | pre-existing rows | 246.0 | 88.8 | 2.77× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,370.0 | 4,100.0 | 2.77× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,100.0 | 4,000.0 | 2.77× faster |
| Array method: sum | 1,024 elements | 577.6 | 207.6 | 2.78× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,705.6 | 612.5 | 2.78× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 530.9 | 190.6 | 2.79× faster |
| allclose | 1,024 elements | 11,769.0 | 4,225.0 | 2.79× faster |
| intp | scalar 3 | 209.0 | 75.0 | 2.79× faster |
| array equal | 1,024 elements | 1,300.0 | 466.5 | 2.79× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,230.0 | 800.0 | 2.79× faster |
| where(condition): 2d | 512 × 2 | 4,240.0 | 1,520.0 | 2.79× faster |
| 3D vector addition | indexed row, tuple as right operand | 527.2 | 188.6 | 2.80× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,200.0 | 1,500.0 | 2.80× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,200.0 | 1,500.0 | 2.80× faster |
| Output reuse: not equal | 8 × 3, float64 | 420.0 | 150.0 | 2.80× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,250.0 | 3,300.0 | 2.80× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,235.0 | 4,720.0 | 2.80× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 535.0 | 190.4 | 2.81× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,100.0 | 5,000.0 | 2.82× faster |
| 2D vector negation | pre-existing rows | 247.5 | 87.6 | 2.83× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,200.0 | 3,250.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,950.0 | 2,100.0 | 2.83× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 534.0 | 188.4 | 2.83× faster |
| Output reuse: clip | 8 × 3, float64 | 1,250.0 | 440.0 | 2.84× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,800.0 | 3,800.0 | 2.84× faster |
| squared distance | 1,024 elements | 1,367.4 | 481.0 | 2.84× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 537.9 | 189.1 | 2.84× faster |
| empty like | 1,024 elements | 351.5 | 123.5 | 2.85× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 940.0 | 330.0 | 2.85× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,000.0 | 2,100.0 | 2.86× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,000.0 | 350.0 | 2.86× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,000.0 | 350.0 | 2.86× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,000.0 | 350.0 | 2.86× faster |
| Output reuse: var | 512 × 3, float64 | 13,230.0 | 4,620.0 | 2.86× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,090.0 | 380.0 | 2.87× faster |
| 3D vector addition | indexed row, tuple as left operand | 535.3 | 186.6 | 2.87× faster |
| diag | 3 elements | 742.0 | 258.5 | 2.87× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 8,900.0 | 3,100.0 | 2.87× faster |
| log2 | 1,024 elements | 3,102.5 | 1,079.0 | 2.88× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,640.0 | 570.0 | 2.88× faster |
| Array method: any | 3 elements | 727.5 | 252.5 | 2.88× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,900.0 | 1,700.0 | 2.88× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 520.7 | 180.6 | 2.88× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,250.0 | 780.0 | 2.88× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,500.0 | 1,560.0 | 2.88× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 8,950.0 | 3,100.0 | 2.89× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,820.0 | 630.0 | 2.89× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 14,450.0 | 5,000.0 | 2.89× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,700.0 | 3,700.0 | 2.89× faster |
| reshape | 3 elements | 446.5 | 154.0 | 2.90× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 515.4 | 177.5 | 2.90× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,400.0 | 2,200.0 | 2.91× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,950.0 | 1,700.0 | 2.91× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,500.0 | 1,200.0 | 2.92× faster |
| eye | 32 × 32 | 1,024.5 | 351.0 | 2.92× faster |
| Array method: prod | 3 elements | 454.0 | 155.5 | 2.92× faster |
| Output reuse: log | 512 × 3, float64 | 4,560.0 | 1,560.0 | 2.92× faster |
| Arguments: index tuple | 8 × 3, float64 | 910.0 | 310.0 | 2.94× faster |
| eye | 2 × 2 | 710.5 | 242.0 | 2.94× faster |
| outer | 1,024 elements | 7,258.0 | 2,471.0 | 2.94× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,080.0 | 2,410.0 | 2.94× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 266.0 | 90.5 | 2.94× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,330.0 | 790.0 | 2.95× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 530.5 | 179.8 | 2.95× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,830.0 | 620.0 | 2.95× faster |
| sort | 1,024 elements, non-monotonic, repeated | 11,660.0 | 3,948.5 | 2.95× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 537.9 | 182.1 | 2.95× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,500.0 | 2,200.0 | 2.95× faster |
| log1p | 1,024 elements | 4,847.0 | 1,637.0 | 2.96× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,340.0 | 790.0 | 2.96× faster |
| Array method: astype | 1,024 elements | 633.0 | 213.6 | 2.96× faster |
| Arguments: index tuple | 512 × 3, float64 | 920.0 | 310.0 | 2.97× faster |
| clip | 1,024 elements | 1,939.5 | 652.3 | 2.97× faster |
| vstack | 1,024 elements | 1,922.5 | 646.5 | 2.97× faster |
| matmul | 3 elements | 469.5 | 157.8 | 2.98× faster |
| column stack | 3 elements | 1,282.0 | 429.5 | 2.98× faster |
| log | 1,024 elements | 3,221.0 | 1,078.0 | 2.99× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,645.0 | 550.0 | 2.99× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,450.0 | 4,490.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 899.9 | 300.0 | 3.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 900.0 | 300.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 500.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,000.0 | 2,000.0 | 3.00× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,000.0 | 2,000.0 | 3.00× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 800.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 200.0 | 3.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 600.0 | 200.0 | 3.00× faster |
| in-place power | 3 elements | 300.0 | 100.0 | 3.00× faster |
| in-place bitwise xor | 3 elements | 600.0 | 200.0 | 3.00× faster |
| Arguments: reshape copy | 8 × 3, float64 | 690.0 | 230.0 | 3.00× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,380.0 | 4,460.0 | 3.00× faster |
| Output reuse: positive | 512 × 3, float64 | 810.0 | 270.0 | 3.00× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,050.0 | 1,350.0 | 3.00× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 900.0 | 299.9 | 3.00× faster |
| sort | 3 elements, non-monotonic | 600.5 | 200.0 | 3.00× faster |
| Arguments: var correction | 512 × 3, float64 | 13,470.0 | 4,470.0 | 3.01× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 410.5 | 136.0 | 3.02× faster |
| arctan2 | 1,024 elements | 8,666.4 | 2,871.0 | 3.02× faster |
| trace | 32 × 32 | 711.0 | 233.5 | 3.04× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,400.0 | 2,100.0 | 3.05× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,400.0 | 2,100.0 | 3.05× faster |
| Arguments: searchsorted right | 8 elements | 640.0 | 210.0 | 3.05× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,800.0 | 1,900.0 | 3.05× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 411.9 | 134.9 | 3.05× faster |
| random.rand | 3 elements | 400.0 | 131.0 | 3.05× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,530.0 | 500.0 | 3.06× faster |
| 2D vector subtraction | existing row, tuple as right operand | 418.0 | 136.5 | 3.06× faster |
| random.rand | 1,024 elements | 3,801.0 | 1,233.0 | 3.08× faster |
| Output reuse: std | 512 × 3, float64 | 13,815.0 | 4,470.0 | 3.09× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,800.0 | 2,200.0 | 3.09× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 3,400.0 | 1,100.0 | 3.09× faster |
| diff | 1,024 elements | 1,546.5 | 500.0 | 3.09× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,900.0 | 1,900.0 | 3.11× faster |
| 2D vector subtraction | existing row, tuple as left operand | 423.1 | 136.0 | 3.11× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,560.0 | 500.0 | 3.12× faster |
| trace | 1 × 3 | 690.5 | 220.5 | 3.13× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,700.0 | 1,500.0 | 3.13× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,700.0 | 1,500.0 | 3.13× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,900.0 | 2,200.0 | 3.14× faster |
| vstack | 3 elements | 1,358.5 | 433.0 | 3.14× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,675.0 | 1,490.0 | 3.14× faster |
| 2D vector addition | existing row, tuple as left operand | 420.5 | 133.6 | 3.15× faster |
| 3D vector subtraction | existing row, tuple as left operand | 434.7 | 137.9 | 3.15× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 435.5 | 138.1 | 3.15× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 820.0 | 260.0 | 3.15× faster |
| 2D vector addition | existing row, tuple as right operand | 422.5 | 133.7 | 3.16× faster |
| Arguments: take clip | 512 × 3, float64 | 3,700.0 | 1,170.0 | 3.16× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 950.0 | 300.0 | 3.17× faster |
| isneginf | 1,024 elements | 1,329.0 | 419.0 | 3.17× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 437.3 | 137.2 | 3.19× faster |
| 3D vector subtraction | existing row, tuple as right operand | 446.1 | 139.6 | 3.20× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 500.0 | 3.20× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 417.9 | 129.9 | 3.22× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 20,300.0 | 6,300.0 | 3.22× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,895.0 | 4,310.0 | 3.22× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,870.0 | 580.0 | 3.22× faster |
| Arguments: std ddof | 512 × 3, float64 | 14,035.0 | 4,330.0 | 3.24× faster |
| operator.matmul | 1,024 elements | 943.0 | 290.5 | 3.25× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,300.0 | 400.0 | 3.25× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,300.0 | 400.0 | 3.25× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,300.0 | 400.0 | 3.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 650.0 | 200.0 | 3.25× faster |
| Arguments: std correction | 512 × 3, float64 | 14,010.0 | 4,310.0 | 3.25× faster |
| integer true divide | 3 elements, int64 | 525.2 | 161.2 | 3.26× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,440.0 | 1,360.0 | 3.26× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,050.0 | 1,850.0 | 3.27× faster |
| 3D vector addition | existing row, tuple as right operand | 442.3 | 135.2 | 3.27× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,550.0 | 2,000.0 | 3.27× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,900.0 | 1,800.0 | 3.28× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,280.0 | 390.0 | 3.28× faster |
| Array protocol: iter | 3 int64 elements | 391.4 | 119.2 | 3.28× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,900.0 | 2,100.0 | 3.29× faster |
| 3D vector addition | existing row, tuple as left operand | 445.4 | 135.2 | 3.29× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,950.0 | 1,800.0 | 3.31× faster |
| random.uniform | 1,024 elements | 4,590.0 | 1,388.5 | 3.31× faster |
| determinant | 32 × 32 | 6,428.8 | 1,942.4 | 3.31× faster |
| integer divide | 3 elements, int64 | 535.3 | 161.7 | 3.31× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 437.8 | 131.4 | 3.33× faster |
| linalg.det | 32 × 32 | 6,406.1 | 1,922.7 | 3.33× faster |
| variable-count repeat | 8 elements, float64, reversed | 999.9 | 300.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 900.0 | 3.33× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 450.0 | 3.33× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,500.0 | 1,950.0 | 3.33× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,000.0 | 1,800.0 | 3.33× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 13,000.0 | 3,900.0 | 3.33× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,000.0 | 6,000.0 | 3.33× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,000.0 | 300.0 | 3.33× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,000.0 | 300.0 | 3.33× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,850.0 | 2,050.0 | 3.34× faster |
| diff | 3 elements | 1,296.5 | 387.5 | 3.35× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 419.1 | 125.2 | 3.35× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 443.0 | 132.3 | 3.35× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,700.0 | 2,000.0 | 3.35× faster |
| ravel multi index | 3 elements | 613.0 | 182.5 | 3.36× faster |
| cumprod | 1,024 elements | 4,278.3 | 1,273.6 | 3.36× faster |
| count nonzero | 1,024 elements | 578.0 | 172.0 | 3.36× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,750.0 | 520.0 | 3.37× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,900.0 | 2,050.0 | 3.37× faster |
| Arguments: unique equal nan | 512 elements | 7,675.0 | 2,280.0 | 3.37× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| positive | 1,024 elements | 631.9 | 186.8 | 3.38× faster |
| dot | 1,024 elements | 815.3 | 240.6 | 3.39× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 432.1 | 127.4 | 3.39× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,000.0 | 3.40× faster |
| in-place mod | 1,024 elements | 1,700.0 | 500.0 | 3.40× faster |
| rollaxis | 1 × 3 | 508.5 | 149.5 | 3.40× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,550.0 | 3,100.0 | 3.40× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,200.0 | 2,700.0 | 3.41× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,200.0 | 2,700.0 | 3.41× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 13,000.0 | 3,800.0 | 3.42× faster |
| Output reuse: argmax | 8 × 3, float64 | 650.0 | 190.0 | 3.42× faster |
| rollaxis | 16 × 64 | 508.5 | 148.0 | 3.44× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,770.0 | 515.0 | 3.44× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,750.0 | 800.0 | 3.44× faster |
| inner | 1,024 elements | 954.0 | 277.0 | 3.44× faster |
| Output reuse: mean | 512 × 3, float64 | 5,270.0 | 1,530.0 | 3.44× faster |
| Output reuse: stack | 8 × 3, float64 | 1,620.0 | 470.0 | 3.45× faster |
| take | 3 elements | 617.0 | 179.0 | 3.45× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,900.0 | 2,000.0 | 3.45× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,700.0 | 490.0 | 3.47× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,670.0 | 1,340.0 | 3.49× faster |
| integer operator.matmul | 3 elements, int64 | 472.1 | 135.4 | 3.49× faster |
| distance | 1,024 elements | 1,810.2 | 519.1 | 3.49× faster |
| identity | 32 × 32 | 1,352.0 | 386.5 | 3.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,200.0 | 1,200.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,000.0 | 2,000.0 | 3.50× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,000.0 | 2,000.0 | 3.50× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 700.0 | 200.0 | 3.50× faster |
| in-place bitwise and | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| in-place bitwise or | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,240.0 | 1,210.0 | 3.50× faster |
| stack | 1,024 elements | 1,878.1 | 535.8 | 3.51× faster |
| meshgrid | two 32-element vectors | 7,027.0 | 2,003.5 | 3.51× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,970.0 | 1,130.0 | 3.51× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,800.0 | 1,650.0 | 3.52× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,800.0 | 1,650.0 | 3.52× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,550.0 | 3,000.0 | 3.52× faster |
| sin | 1,024 elements | 4,108.8 | 1,163.8 | 3.53× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,090.0 | 2,000.0 | 3.54× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,100.0 | 310.0 | 3.55× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,550.0 | 1,000.0 | 3.55× faster |
| all | 1,024 elements | 1,550.3 | 436.3 | 3.55× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| broadcast arrays | 3 elements | 826.5 | 232.0 | 3.56× faster |
| vecdot | 3 elements | 440.0 | 123.5 | 3.56× faster |
| Output reuse: prod | 512 × 3, float64 | 3,855.0 | 1,080.0 | 3.57× faster |
| broadcast arrays | 1,024 elements | 830.5 | 232.5 | 3.57× faster |
| Output reuse: argmin | 8 × 3, float64 | 645.0 | 180.0 | 3.58× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 2,700.0 | 3.59× faster |
| flatnonzero | 3 elements | 762.5 | 212.0 | 3.60× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,115.0 | 310.0 | 3.60× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 900.0 | 250.0 | 3.60× faster |
| Output reuse: take | 512 × 3, float64 | 3,460.0 | 960.0 | 3.60× faster |
| Arguments: full like shape | 8 × 3, float64 | 830.0 | 230.0 | 3.61× faster |
| moveaxis | 1 × 3 | 1,693.0 | 469.0 | 3.61× faster |
| Arguments: astype dtype | 512 × 3, float64 | 905.0 | 250.0 | 3.62× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,450.0 | 400.0 | 3.62× faster |
| moveaxis | 16 × 64 | 1,707.5 | 470.5 | 3.63× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,000.0 | 1,100.0 | 3.64× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,000.0 | 1,100.0 | 3.64× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 800.0 | 220.0 | 3.64× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 800.0 | 220.0 | 3.64× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 850.0 | 3.65× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 9,830.0 | 2,690.0 | 3.65× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,950.0 | 1,900.0 | 3.66× faster |
| arcsinh | 1,024 elements | 6,708.0 | 1,833.0 | 3.66× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,100.0 | 300.0 | 3.67× faster |
| cross | 1,024 × 3 | 16,718.0 | 4,542.5 | 3.68× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,950.0 | 800.0 | 3.69× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,555.0 | 420.0 | 3.70× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,670.0 | 450.0 | 3.71× faster |
| rad2deg | 1,024 elements | 1,199.6 | 323.0 | 3.71× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,600.0 | 700.0 | 3.71× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,600.0 | 700.0 | 3.71× faster |
| squared length | 1,024 elements | 852.8 | 229.6 | 3.71× faster |
| full like | 3 elements | 624.0 | 167.5 | 3.73× faster |
| full | 3 elements | 481.0 | 129.0 | 3.73× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 9,900.0 | 2,650.0 | 3.74× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| in-place bitwise xor | 1,024 elements | 750.0 | 200.0 | 3.75× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 600.0 | 160.0 | 3.75× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,650.0 | 440.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 399.9 | 3.75× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 399.9 | 3.75× faster |
| integer operator.true divide | 3 elements, int64 | 535.0 | 142.6 | 3.75× faster |
| degrees | 1,024 elements | 1,205.1 | 321.1 | 3.75× faster |
| where | 3 elements | 492.3 | 130.9 | 3.76× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 850.0 | 3.76× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,885.0 | 500.0 | 3.77× faster |
| broadcast shapes | 1,024 elements | 797.5 | 211.0 | 3.78× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,580.0 | 1,470.0 | 3.80× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,900.0 | 500.0 | 3.80× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,700.0 | 1,230.0 | 3.82× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,300.0 | 340.0 | 3.82× faster |
| isposinf | 1,024 elements | 1,591.0 | 416.0 | 3.82× faster |
| argmax | 1,024 elements | 1,197.5 | 311.0 | 3.85× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,810.0 | 470.0 | 3.85× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,485.0 | 1,680.0 | 3.86× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,390.0 | 360.0 | 3.86× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,125.0 | 550.0 | 3.86× faster |
| Arguments: ones like shape | 8 × 3, float64 | 850.0 | 220.0 | 3.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,920.0 | 750.0 | 3.89× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,190.0 | 560.0 | 3.91× faster |
| unique: return index | 512 elements | 13,080.0 | 3,330.0 | 3.93× faster |
| Array protocol: repr | 1,024 int64 elements | 15,930.0 | 4,051.4 | 3.93× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,770.0 | 450.0 | 3.93× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,150.0 | 800.0 | 3.94× faster |
| broadcast shapes | 3 elements | 831.5 | 210.5 | 3.95× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,110.0 | 280.0 | 3.96× faster |
| around | 1,024 elements | 851.5 | 214.5 | 3.97× faster |
| interp.unordered | 3 elements | 655.0 | 164.0 | 3.99× faster |
| searchsorted | 3 elements | 595.5 | 149.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,400.0 | 850.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,200.0 | 550.0 | 4.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,120.0 | 530.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,400.0 | 350.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 800.0 | 200.0 | 4.00× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 800.0 | 200.0 | 4.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 800.0 | 200.0 | 4.00× faster |
| stack | 3 elements | 1,363.5 | 340.3 | 4.01× faster |
| ptp | 1,024 elements | 1,546.5 | 385.0 | 4.02× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,630.0 | 405.0 | 4.02× faster |
| repeat | 3 elements | 574.0 | 142.5 | 4.03× faster |
| sin out | 512 elements | 2,740.0 | 680.0 | 4.03× faster |
| identity | 2 × 2 | 1,086.5 | 269.5 | 4.03× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,370.0 | 1,330.0 | 4.04× faster |
| operator.matmul | 3 elements | 492.0 | 120.0 | 4.10× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,765.0 | 430.0 | 4.10× faster |
| interp.unordered | 1,024 elements | 44,299.5 | 10,714.5 | 4.13× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,500.0 | 1,330.0 | 4.14× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| Arguments: take wrap | 512 × 3, float64 | 4,740.0 | 1,140.0 | 4.16× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| Array method: mean | 1,024 elements | 1,538.0 | 368.0 | 4.18× faster |
| cumsum | 1,024 elements | 4,235.0 | 1,013.0 | 4.18× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 13,800.0 | 3,300.0 | 4.18× faster |
| Array method: sum | 3 elements | 376.8 | 90.0 | 4.19× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,950.0 | 700.0 | 4.21× faster |
| interp | 3 elements | 651.5 | 154.5 | 4.22× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 400.0 | 4.25× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,550.0 | 600.0 | 4.25× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,210.0 | 520.0 | 4.25× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,700.0 | 400.0 | 4.25× faster |
| Array method: all | 3 elements | 639.0 | 150.3 | 4.25× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,200.0 | 750.0 | 4.27× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 350.0 | 4.29× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 350.0 | 4.29× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 350.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 700.0 | 4.29× faster |
| Array protocol: contains | 1,024 int64 elements | 1,116.3 | 259.9 | 4.30× faster |
| ix  | 1,024 elements | 1,460.0 | 339.2 | 4.30× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,300.0 | 300.0 | 4.33× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,600.0 | 600.0 | 4.33× faster |
| hstack | 1,024 elements | 1,425.1 | 327.4 | 4.35× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,050.0 | 700.0 | 4.36× faster |
| Output reuse: log10 | 512 × 3, float64 | 6,850.0 | 1,570.0 | 4.36× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,365.0 | 770.0 | 4.37× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| log10 | 1,024 elements | 4,717.5 | 1,077.0 | 4.38× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,200.0 | 500.0 | 4.40× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,370.0 | 765.0 | 4.41× faster |
| round | 1,024 elements | 818.5 | 185.6 | 4.41× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,650.0 | 600.0 | 4.42× faster |
| ix  | 3 elements | 1,458.7 | 329.7 | 4.42× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,550.0 | 350.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| broadcast to | 3 elements | 1,488.0 | 334.0 | 4.46× faster |
| broadcast to | 1,024 elements | 1,496.0 | 335.0 | 4.47× faster |
| 2D vector cross product | pre-existing rows | 314.1 | 70.1 | 4.48× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 31,230.0 | 6,950.0 | 4.49× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 400.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 400.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 400.0 | 4.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 400.0 | 4.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 400.0 | 4.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 400.0 | 4.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,150.0 | 700.0 | 4.50× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,530.0 | 340.0 | 4.50× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,800.0 | 400.0 | 4.50× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,700.0 | 600.0 | 4.50× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,700.0 | 600.0 | 4.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 900.0 | 200.0 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 900.0 | 200.0 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 900.0 | 200.0 | 4.50× faster |
| expand dims | 1,024 elements | 1,043.0 | 231.0 | 4.52× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,215.0 | 490.0 | 4.52× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,580.0 | 570.0 | 4.53× faster |
| expand dims | 3 elements | 1,042.0 | 230.0 | 4.53× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 13,600.0 | 3,000.0 | 4.53× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,500.0 | 330.0 | 4.55× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 350.0 | 4.57× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 350.0 | 4.57× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 31,450.0 | 6,875.0 | 4.57× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,500.0 | 1,200.0 | 4.58× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,305.0 | 720.0 | 4.59× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,300.0 | 500.0 | 4.60× faster |
| nansum | 1,024 elements, finite/NaN | 4,412.0 | 956.5 | 4.61× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,580.0 | 555.0 | 4.65× faster |
| argmin | 3 elements | 697.5 | 150.0 | 4.65× faster |
| ravel multi index | 1,024 elements | 3,658.5 | 784.5 | 4.66× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 27,900.0 | 5,970.0 | 4.67× faster |
| fabs | 1,024 elements | 1,536.0 | 327.0 | 4.70× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,560.0 | 330.0 | 4.73× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,900.0 | 400.0 | 4.75× faster |
| std | 1,024 elements | 5,906.0 | 1,241.5 | 4.76× faster |
| inner | 3 elements | 517.0 | 108.5 | 4.76× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,960.0 | 620.0 | 4.77× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,940.0 | 2,080.0 | 4.78× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,900.0 | 2,060.0 | 4.81× faster |
| Array method: any | 1,024 elements | 1,218.5 | 253.5 | 4.81× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,525.0 | 5,920.0 | 4.82× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,495.0 | 310.0 | 4.82× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,450.0 | 300.0 | 4.83× faster |
| zeros like: dtype=int | 512 elements | 870.0 | 180.0 | 4.83× faster |
| array split | 1,024 elements | 3,858.0 | 796.5 | 4.84× faster |
| array split | 3 elements | 3,280.5 | 674.5 | 4.86× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,200.0 | 450.0 | 4.89× faster |
| split | 1,024 elements | 4,222.5 | 861.0 | 4.90× faster |
| argmax | 3 elements | 685.5 | 139.5 | 4.91× faster |
| around | 3 elements | 663.5 | 135.0 | 4.91× faster |
| Output reuse: amax | 8 × 3, float64 | 1,280.0 | 260.0 | 4.92× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 13,800.0 | 2,800.0 | 4.93× faster |
| zeros like: dtype=bool | 8 elements | 740.0 | 150.0 | 4.93× faster |
| zeros like: dtype=float | 512 elements | 890.0 | 180.0 | 4.94× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,900.0 | 2,800.0 | 4.96× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 13,900.0 | 2,800.0 | 4.96× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,900.0 | 2,800.0 | 4.96× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,385.0 | 480.0 | 4.97× faster |
| split | 3 elements | 3,716.5 | 746.5 | 4.98× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,500.0 | 500.0 | 5.00× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,500.0 | 1,100.0 | 5.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,500.0 | 1,100.0 | 5.00× faster |
| in-place left shift | 3 elements | 500.0 | 100.0 | 5.00× faster |
| Output reuse: logical and | 8 × 3, float64 | 950.0 | 190.0 | 5.00× faster |
| zeros like | 1,024 elements | 858.2 | 171.3 | 5.01× faster |
| Output reuse: amin | 8 × 3, float64 | 1,305.0 | 260.0 | 5.02× faster |
| nonzero | 1,024 elements | 2,965.0 | 589.5 | 5.03× faster |
| amin | 1,024 elements | 973.8 | 193.6 | 5.03× faster |
| sum | 1,024 elements | 1,093.3 | 217.2 | 5.03× faster |
| amax | 1,024 elements | 972.5 | 193.0 | 5.04× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,350.0 | 5,030.0 | 5.04× faster |
| meshgrid | two 3-element vectors | 6,319.5 | 1,253.0 | 5.04× faster |
| argsort | 3 elements, non-monotonic | 796.0 | 157.5 | 5.05× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,425.0 | 5,030.0 | 5.05× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,885.0 | 570.0 | 5.06× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,100.0 | 1,000.0 | 5.10× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 350.0 | 5.14× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 14,400.0 | 2,800.0 | 5.14× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,900.0 | 2,700.0 | 5.15× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,700.0 | 330.0 | 5.15× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,500.0 | 2,800.0 | 5.18× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,500.0 | 2,800.0 | 5.18× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,885.0 | 4,995.0 | 5.18× faster |
| flatnonzero | 1,024 elements | 3,343.0 | 645.0 | 5.18× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,550.0 | 1,070.0 | 5.19× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 25,900.0 | 4,990.0 | 5.19× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,600.0 | 500.0 | 5.20× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 14,100.0 | 2,700.0 | 5.22× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,705.0 | 5,065.0 | 5.27× faster |
| 3D vector dot product | pre-existing rows | 381.3 | 72.3 | 5.27× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 14,800.0 | 2,800.0 | 5.29× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,300.1 | 2,700.0 | 5.30× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 26,865.0 | 5,060.0 | 5.31× faster |
| dot | 3 elements | 386.1 | 72.4 | 5.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,600.0 | 300.0 | 5.33× faster |
| array | 1,024 elements | 20,977.0 | 3,929.1 | 5.34× faster |
| Array method: mean | 3 elements | 1,329.5 | 249.0 | 5.34× faster |
| zeros like: dtype=int | 8 elements | 750.0 | 140.0 | 5.36× faster |
| zeros like: dtype=float | 8 elements | 750.0 | 140.0 | 5.36× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 14,500.0 | 2,700.0 | 5.37× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,960.0 | 5,020.0 | 5.37× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,150.0 | 400.0 | 5.38× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,500.0 | 650.0 | 5.38× faster |
| Output reuse: radians | 512 × 3, float64 | 1,670.0 | 310.0 | 5.39× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,095.0 | 5,020.0 | 5.40× faster |
| zeros like: dtype=bool | 512 elements | 810.0 | 150.0 | 5.40× faster |
| interp | 1,024 elements | 4,794.5 | 880.5 | 5.45× faster |
| 2D vector dot product | pre-existing rows | 389.8 | 71.1 | 5.48× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,200.0 | 400.0 | 5.50× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,255.0 | 410.0 | 5.50× faster |
| Output reuse: logical xor | 8 × 3, float64 | 940.0 | 170.0 | 5.53× faster |
| argwhere | 1,024 elements | 3,944.9 | 712.8 | 5.53× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,000.0 | 900.0 | 5.56× faster |
| deg2rad | 1,024 elements | 1,197.8 | 215.2 | 5.57× faster |
| radians | 1,024 elements | 1,198.0 | 214.4 | 5.59× faster |
| Output reuse: logical or | 8 × 3, float64 | 950.0 | 170.0 | 5.59× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 250.0 | 5.60× faster |
| argmin | 1,024 elements | 1,201.0 | 212.5 | 5.65× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 900.0 | 5.67× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,100.0 | 900.0 | 5.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,400.0 | 600.0 | 5.67× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,270.0 | 400.0 | 5.67× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,300.0 | 580.0 | 5.69× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,000.0 | 1,050.0 | 5.71× faster |
| round | 3 elements | 614.3 | 107.1 | 5.74× faster |
| ones like | 3 elements | 751.0 | 130.5 | 5.75× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,200.0 | 900.0 | 5.78× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,600.0 | 450.0 | 5.78× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,105.0 | 190.0 | 5.82× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,500.0 | 600.0 | 5.83× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,580.0 | 440.0 | 5.86× faster |
| searchsorted | 1,024 elements | 9,452.0 | 1,593.0 | 5.93× faster |
| Output reuse: sum | 8 × 3, float64 | 1,190.0 | 200.0 | 5.95× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 250.0 | 6.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 300.0 | 6.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 250.0 | 6.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| Arguments: interp period | 8 elements | 5,825.0 | 970.0 | 6.01× faster |
| unique: return index | 8 elements | 2,765.0 | 460.0 | 6.01× faster |
| random.uniform | 3 elements | 1,059.5 | 175.5 | 6.04× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,060.0 | 175.0 | 6.06× faster |
| unique: return index, return counts, return inverse | 512 elements | 21,000.0 | 3,440.0 | 6.10× faster |
| Output reuse: prod | 8 × 3, float64 | 1,160.0 | 190.0 | 6.11× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,470.0 | 240.0 | 6.13× faster |
| Output reuse: isneginf | 8 × 3, float64 | 860.0 | 140.0 | 6.14× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,710.0 | 440.0 | 6.16× faster |
| ptp | 3 elements | 1,306.5 | 211.5 | 6.18× faster |
| diagflat | 32 elements | 2,532.0 | 408.5 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| Arguments: unique options | 512 elements | 20,550.0 | 3,310.0 | 6.21× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,810.0 | 290.0 | 6.24× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,500.0 | 400.0 | 6.25× faster |
| ones | 3 elements | 545.1 | 86.7 | 6.29× faster |
| cumsum | 3 elements | 886.5 | 141.0 | 6.29× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,150.0 | 500.0 | 6.30× faster |
| Output reuse: any | 8 × 3, float64 | 1,200.0 | 190.0 | 6.32× faster |
| random.randint | 1,024 elements | 8,146.0 | 1,287.5 | 6.33× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,900.0 | 300.0 | 6.33× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,100.0 | 800.0 | 6.38× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| Output reuse: all | 8 × 3, float64 | 1,200.0 | 185.0 | 6.49× faster |
| linspace: dtype=int64 | 8 samples | 3,200.0 | 490.0 | 6.53× faster |
| mean | 1,024 elements | 1,824.0 | 279.0 | 6.54× faster |
| isneginf | 3 elements | 850.0 | 128.0 | 6.64× faster |
| tile | 1,024 elements | 2,192.5 | 329.0 | 6.66× faster |
| squared length | 3 elements | 419.6 | 62.1 | 6.76× faster |
| 3D vector squared length | pre-existing rows | 421.7 | 61.9 | 6.81× faster |
| hstack | 3 elements | 976.0 | 143.1 | 6.82× faster |
| prod | 3 elements | 903.5 | 132.0 | 6.84× faster |
| clip | 3 elements | 1,176.3 | 171.0 | 6.88× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,240.0 | 180.0 | 6.89× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 13,734.5 | 1,989.5 | 6.90× faster |
| 2D vector squared length | pre-existing rows | 418.6 | 60.4 | 6.93× faster |
| any | 3 elements | 1,172.5 | 169.0 | 6.94× faster |
| outer | 3 elements | 1,257.0 | 180.5 | 6.96× faster |
| zeros like | 3 elements | 681.8 | 97.9 | 6.96× faster |
| interp.periodic | 3 elements | 5,591.5 | 801.0 | 6.98× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,120.0 | 160.0 | 7.00× faster |
| Arguments: index memoryview | 8 × 3, float64 | 990.0 | 140.0 | 7.07× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,620.0 | 370.0 | 7.08× faster |
| diagflat | 3 elements | 2,213.5 | 311.5 | 7.11× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,580.0 | 360.0 | 7.17× faster |
| linspace: dtype=float64 | 8 samples | 2,800.0 | 390.0 | 7.18× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,600.0 | 500.0 | 7.20× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,100.0 | 700.0 | 7.29× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,100.0 | 700.0 | 7.29× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,030.0 | 140.0 | 7.36× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,800.0 | 1,600.0 | 7.38× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,835.0 | 1,740.0 | 7.38× faster |
| indices | 2 × 2 | 1,501.5 | 203.0 | 7.40× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,900.0 | 1,600.0 | 7.44× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,565.0 | 1,670.0 | 7.52× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,055.0 | 140.0 | 7.54× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,210.0 | 160.0 | 7.56× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,555.0 | 1,660.0 | 7.56× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,800.0 | 500.0 | 7.60× faster |
| cumprod | 3 elements | 821.5 | 106.7 | 7.70× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,500.0 | 450.0 | 7.78× faster |
| amin | 3 elements | 850.7 | 108.9 | 7.81× faster |
| amax | 3 elements | 837.3 | 107.1 | 7.82× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,730.0 | 220.0 | 7.86× faster |
| linspace: dtype=bool | 8 samples | 2,965.0 | 370.0 | 8.01× faster |
| isposinf | 3 elements | 1,025.0 | 127.0 | 8.07× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,300.0 | 160.0 | 8.12× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,120.0 | 260.0 | 8.15× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,720.0 | 210.0 | 8.19× faster |
| roll | 1,024 elements | 3,881.0 | 468.0 | 8.29× faster |
| linspace: retstep=True | 8 samples | 2,600.0 | 310.0 | 8.39× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,550.0 | 300.0 | 8.50× faster |
| linspace: endpoint=False | 8 samples | 2,390.0 | 280.0 | 8.54× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| linspace | 1,024 elements | 3,147.1 | 357.6 | 8.80× faster |
| 3D vector squared distance | pre-existing rows | 662.7 | 75.3 | 8.80× faster |
| sum | 3 elements | 881.5 | 99.9 | 8.82× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,220.0 | 250.0 | 8.88× faster |
| squared distance | 3 elements | 667.2 | 75.1 | 8.88× faster |
| Output reuse: any | 512 × 3, float64 | 4,320.0 | 480.0 | 9.00× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,220.0 | 245.0 | 9.06× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,400.0 | 700.0 | 9.14× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,400.0 | 700.0 | 9.14× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,400.0 | 699.9 | 9.14× faster |
| 2D vector squared distance | pre-existing rows | 660.4 | 72.2 | 9.15× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,450.0 | 700.0 | 9.21× faster |
| distance | 3 elements | 1,074.6 | 114.0 | 9.43× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,840.0 | 195.0 | 9.44× faster |
| 3D vector distance | pre-existing rows | 1,069.0 | 113.0 | 9.46× faster |
| determinant | 3 × 3 | 1,360.6 | 142.6 | 9.54× faster |
| nansum | 3 elements, finite/NaN | 2,219.0 | 231.5 | 9.59× faster |
| Output reuse: all | 512 × 3, float64 | 4,605.0 | 480.0 | 9.59× faster |
| 2D vector distance | pre-existing rows | 1,077.9 | 112.2 | 9.61× faster |
| 3D vector length (norm) | pre-existing rows | 770.3 | 79.8 | 9.65× faster |
| linalg.norm | 3 elements | 768.8 | 79.5 | 9.67× faster |
| any | 1,024 elements | 1,642.0 | 169.5 | 9.69× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,800.0 | 700.0 | 9.71× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,765.0 | 180.0 | 9.81× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,900.0 | 700.0 | 9.86× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,910.0 | 800.0 | 9.89× faster |
| 2D vector length (norm) | pre-existing rows | 773.2 | 77.8 | 9.94× faster |
| mean | 3 elements | 1,604.0 | 161.0 | 9.96× faster |
| random.randint | 3 elements | 2,338.5 | 234.5 | 9.97× faster |
| all | 3 elements | 1,058.6 | 105.1 | 10.07× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 13,370.0 | 1,300.0 | 10.28× faster |
| linalg.det | 3 × 3 | 1,426.5 | 135.8 | 10.50× faster |
| Output reuse: mean | 8 × 3, float64 | 2,260.0 | 210.0 | 10.76× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,500.0 | 500.0 | 11.00× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,500.0 | 500.0 | 11.00× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,560.0 | 140.0 | 11.14× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,900.0 | 600.0 | 11.50× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,900.0 | 600.0 | 11.50× faster |
| unique: return counts | 8 elements | 4,780.0 | 410.0 | 11.66× faster |
| tile | 3 elements | 1,669.0 | 143.0 | 11.67× faster |
| Output reuse: var | 8 × 3, float64 | 5,240.0 | 430.0 | 12.19× faster |
| mean method: out | 512 × 4 × 3, float64 | 26,800.0 | 2,140.0 | 12.52× faster |
| argwhere | 3 elements | 1,325.0 | 105.6 | 12.55× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 26,860.0 | 2,140.0 | 12.55× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,325.0 | 655.0 | 12.71× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,910.0 | 150.0 | 12.73× faster |
| Output reuse: std | 8 × 3, float64 | 5,480.0 | 430.0 | 12.74× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,400.0 | 500.0 | 12.80× faster |
| normalize | 3 elements | 1,202.2 | 93.7 | 12.83× faster |
| nanmin | 3 elements, finite/NaN | 1,594.5 | 123.5 | 12.91× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,140.0 | 2,090.0 | 12.99× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,500.0 | 500.0 | 13.00× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,500.0 | 500.0 | 13.00× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,500.0 | 500.0 | 13.00× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,200.0 | 2,090.0 | 13.01× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,630.0 | 200.0 | 13.15× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,600.0 | 500.0 | 13.20× faster |
| roll | 3 elements | 3,551.0 | 268.0 | 13.25× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,530.0 | 190.0 | 13.32× faster |
| 3D vector normalization | pre-existing rows | 1,243.8 | 92.5 | 13.45× faster |
| 2D vector normalization | pre-existing rows | 1,236.9 | 91.6 | 13.50× faster |
| nanmax | 3 elements, finite/NaN | 1,637.5 | 121.0 | 13.53× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,100.0 | 450.0 | 13.56× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,100.0 | 450.0 | 13.56× faster |
| linspace | 3 elements | 2,418.4 | 176.1 | 13.73× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,280.0 | 530.0 | 13.74× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,900.0 | 500.0 | 13.80× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,900.0 | 500.0 | 13.80× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,950.0 | 500.0 | 13.90× faster |
| Array protocol: contains | 3 int64 elements | 875.4 | 60.6 | 14.45× faster |
| Arguments: unique options | 8 elements | 8,280.0 | 570.0 | 14.53× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,900.0 | 400.0 | 14.75× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,950.0 | 400.0 | 14.88× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,000.0 | 400.0 | 15.00× faster |
| Arguments: unique equal nan | 8 elements | 4,710.0 | 310.0 | 15.19× faster |
| sum method: out | 512 × 4 × 3, float64 | 24,950.0 | 1,610.0 | 15.50× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,140.0 | 1,610.0 | 15.61× faster |
| sum function: out | 512 × 4 × 3, float64 | 25,625.0 | 1,585.0 | 16.17× faster |
| random.seed | seed value | 1,528.0 | 93.5 | 16.34× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 25,915.0 | 1,580.0 | 16.40× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,510.0 | 335.0 | 16.45× faster |
| Arguments: var correction | 8 × 3, float64 | 5,310.0 | 320.0 | 16.59× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,285.0 | 310.0 | 17.05× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,710.0 | 310.0 | 18.42× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,590.0 | 300.0 | 18.63× faster |
| Arguments: std correction | 8 × 3, float64 | 5,590.0 | 300.0 | 18.63× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,800.0 | 300.0 | 19.33× faster |
| Output reuse: ptp | 512 × 3, float64 | 18,030.0 | 840.0 | 21.46× faster |
| std | 3 elements | 4,973.0 | 209.5 | 23.74× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 17,190.0 | 705.0 | 24.38× faster |
| unique | 3 elements | 5,000.0 | 194.2 | 25.75× faster |
| isclose | 3 elements | 7,985.0 | 270.5 | 29.52× faster |
| unique: axis=0, return index | 8 × 2 | 14,045.0 | 455.0 | 30.87× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 19,540.0 | 560.0 | 34.89× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 186,565.0 | 5,250.0 | 35.54× faster |
| unique: axis=0, return counts | 512 × 2 | 136,270.0 | 3,810.0 | 35.77× faster |
| unique: axis=0, return counts | 8 × 2 | 15,980.0 | 430.0 | 37.16× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 153,200.0 | 3,795.0 | 40.37× faster |
| unique: axis=0, return index | 512 × 2 | 146,035.0 | 3,480.0 | 41.96× faster |
| allclose | 3 elements | 9,027.5 | 184.5 | 48.93× faster |
| 3D vector cross product | pre-existing rows | 9,714.0 | 96.2 | 100.98× faster |
| cross | 3 elements | 9,824.5 | 96.7 | 101.60× faster |
| Array protocol: repr | 3 int64 elements | 11,227.5 | 86.3 | 130.10× faster |
| coplanar | 4 points | 12,168.5 | 66.0 | 184.37× faster |
| coplanar | 1,024 points | 740,672.5 | 1,327.5 | 557.95× faster |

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

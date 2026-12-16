# nvarray full benchmark (arm64, windows)

**2026-12-16 02:24 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1990/1997**
Median nvarray vs NumPy: **2.60× faster** · Average nvarray vs NumPy: **4.25× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| asarray **NumPy wins** | 3 elements | 77.0 | 82.0 | 1.06× slower |
| asarray **NumPy wins** | 1,024 elements | 77.0 | 81.5 | 1.06× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 76.5 | 79.5 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 77.0 | 79.5 | 1.03× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 51.1 | 51.6 | 1.01× slower |
| Arguments: asarray copy | 8 × 3, float64 | 100.0 | 100.0 | same speed |
| Arguments: array copy | 512 × 3, float64 | 100.0 | 100.0 | same speed |
| Array protocol: len | 3 int64 elements | 51.6 | 51.0 | 1.01× faster |
| Array method: tolist | 3 elements | 100.3 | 98.5 | 1.02× faster |
| Array method: tobytes | 1,024 elements | 197.4 | 193.6 | 1.02× faster |
| Array method: tobytes | 3 elements | 81.4 | 77.5 | 1.05× faster |
| Arguments: astype copy | 8 × 3, float64 | 110.0 | 100.0 | 1.10× faster |
| Arguments: astype copy | 512 × 3, float64 | 110.0 | 100.0 | 1.10× faster |
| Arguments: asarray copy | 512 × 3, float64 | 100.0 | 90.0 | 1.11× faster |
| Array protocol: reversed | 3 int64 elements | 206.6 | 185.7 | 1.11× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 50,668.0 | 45,318.0 | 1.12× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 112.5 | 100.5 | 1.12× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 56,343.5 | 49,795.0 | 1.13× faster |
| Array method: tolist.rows | 3 × 3 float64 | 156.5 | 137.5 | 1.14× faster |
| Array method: tolist | 1,024 elements | 11,617.5 | 9,982.2 | 1.16× faster |
| Array method: transpose | 3 elements | 170.0 | 146.0 | 1.16× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,000.0 | 1,700.0 | 1.18× faster |
| ceil | 1,024 elements | 406.9 | 344.5 | 1.18× faster |
| Array method: transpose | 1,024 elements | 172.5 | 146.0 | 1.18× faster |
| integer remainder | 1,024 elements, int64 | 1,403.4 | 1,172.2 | 1.20× faster |
| integer mod | 1,024 elements, int64 | 1,407.9 | 1,171.0 | 1.20× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,900.0 | 1.21× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,900.0 | 1.21× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,900.0 | 1.21× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,900.0 | 1.21× faster |
| Arguments: array copy | 8 × 3, float64 | 110.0 | 90.0 | 1.22× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,417.8 | 1,155.1 | 1.23× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,435.3 | 1,169.3 | 1.23× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,700.0 | 1.24× faster |
| integer negative | 1,024 elements, int64 | 406.6 | 327.5 | 1.24× faster |
| Array method: reshape | 1,024 elements | 137.2 | 110.5 | 1.24× faster |
| Output reuse: floor | 512 × 3, float64 | 450.0 | 360.0 | 1.25× faster |
| Array method: ravel | 3 elements | 97.9 | 78.2 | 1.25× faster |
| Array method: ravel | 1,024 elements | 98.0 | 78.2 | 1.25× faster |
| Array method: prod | 1,024 elements | 1,691.5 | 1,337.5 | 1.26× faster |
| integer abs | 1,024 elements, int64 | 414.9 | 324.6 | 1.28× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,800.0 | 4,530.0 | 1.28× faster |
| Output reuse: sqrt | 512 × 3, float64 | 770.0 | 600.0 | 1.28× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 2,100.0 | 1.29× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,830.0 | 4,530.0 | 1.29× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 51,313.0 | 39,868.5 | 1.29× faster |
| integer absolute | 1,024 elements, int64 | 418.7 | 324.7 | 1.29× faster |
| integer add | 1,024 elements, int64 | 478.7 | 370.8 | 1.29× faster |
| integer operator.negative | 1,024 elements, int64 | 414.4 | 319.2 | 1.30× faster |
| left shift | 1,024 elements | 504.3 | 386.4 | 1.31× faster |
| right shift | 1,024 elements | 527.2 | 403.5 | 1.31× faster |
| fromiter | 1,024 elements | 13,600.5 | 10,401.5 | 1.31× faster |
| in-place floor divide | 1,024 elements | 1,700.0 | 1,300.0 | 1.31× faster |
| pow | 3 elements | 274.5 | 209.9 | 1.31× faster |
| power | 3 elements | 274.8 | 210.1 | 1.31× faster |
| Arguments: fromiter count | 512 Python integers | 7,020.0 | 5,360.0 | 1.31× faster |
| float64 | scalar 1,024 | 103.5 | 79.0 | 1.31× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 47,278.5 | 35,704.0 | 1.32× faster |
| true divide | 1,024 elements | 490.1 | 369.8 | 1.33× faster |
| operator.divmod | 1,024 elements | 1,916.7 | 1,446.0 | 1.33× faster |
| float64 | scalar 3 | 104.5 | 78.5 | 1.33× faster |
| integer divmod | 1,024 elements, int64 | 1,898.2 | 1,425.9 | 1.33× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,347.4 | 1,011.5 | 1.33× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 400.0 | 300.0 | 1.33× faster |
| subtract | 3 elements | 248.5 | 185.9 | 1.34× faster |
| add | 3 elements | 249.1 | 186.3 | 1.34× faster |
| remainder | 3 elements | 268.2 | 200.3 | 1.34× faster |
| integer operator.absolute | 1,024 elements, int64 | 424.0 | 316.4 | 1.34× faster |
| mod | 3 elements | 269.1 | 200.3 | 1.34× faster |
| Output reuse: logical not | 512 × 3, float64 | 860.0 | 640.0 | 1.34× faster |
| divide | 1,024 elements | 497.8 | 370.4 | 1.34× faster |
| zeros | 1,024 elements | 229.6 | 170.7 | 1.35× faster |
| multiply | 3 elements | 249.6 | 185.2 | 1.35× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 310.0 | 230.0 | 1.35× faster |
| Output reuse: degrees | 8 × 3, float64 | 270.0 | 200.0 | 1.35× faster |
| frombuffer.writable | 1,024 elements | 163.5 | 121.0 | 1.35× faster |
| integer operator.add | 1,024 elements, int64 | 480.6 | 353.4 | 1.36× faster |
| isnan | 1,024 elements | 424.0 | 311.5 | 1.36× faster |
| trunc | 3 elements | 249.0 | 182.5 | 1.36× faster |
| Output reuse: logical not | 8 × 3, float64 | 260.0 | 190.0 | 1.37× faster |
| isinf | 1,024 elements | 424.5 | 309.5 | 1.37× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,600.0 | 1.38× faster |
| operator.right shift | 1,024 elements | 534.5 | 387.8 | 1.38× faster |
| zeros | 3 elements | 121.8 | 88.1 | 1.38× faster |
| integer floor divide | 1,024 elements, int64 | 1,397.7 | 1,009.2 | 1.38× faster |
| frombuffer.writable | 3 elements | 166.5 | 120.0 | 1.39× faster |
| iterable | 3 elements | 108.5 | 78.0 | 1.39× faster |
| iterable | 1,024 elements | 108.5 | 77.5 | 1.40× faster |
| integer maximum | 1,024 elements, int64 | 517.5 | 368.3 | 1.41× faster |
| empty | 3 elements | 120.3 | 85.6 | 1.41× faster |
| operator.left shift | 1,024 elements | 521.0 | 370.7 | 1.41× faster |
| Output reuse: trunc | 512 × 3, float64 | 450.0 | 320.0 | 1.41× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,920.0 | 11,310.0 | 1.41× faster |
| Arguments: bincount weights | 512 elements | 1,070.0 | 760.0 | 1.41× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,643.2 | 1,166.3 | 1.41× faster |
| nvarray | 3 elements | 121.9 | 86.5 | 1.41× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 1,700.0 | 1.41× faster |
| integer minimum | 1,024 elements, int64 | 521.9 | 368.2 | 1.42× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,635.0 | 11,030.0 | 1.42× faster |
| frombuffer | 3 elements | 166.0 | 117.0 | 1.42× faster |
| Arguments: empty like shape | 8 × 3, float64 | 270.0 | 190.0 | 1.42× faster |
| operator.floordiv | 1,024 elements | 1,414.3 | 993.1 | 1.42× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,710.0 | 10,965.0 | 1.43× faster |
| frombuffer | 1,024 elements | 167.0 | 116.5 | 1.43× faster |
| minimum | 1,024 elements | 492.3 | 343.4 | 1.43× faster |
| nvarray | 1,024 elements | 229.9 | 160.1 | 1.44× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,500.0 | 1.44× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,500.0 | 1.44× faster |
| Array method: reshape | 3 elements | 137.4 | 95.4 | 1.44× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,450.0 | 1,700.0 | 1.44× faster |
| Arguments: fromiter count | 8 Python integers | 490.0 | 340.0 | 1.44× faster |
| Output reuse: divmod | 8 × 3, float64 | 895.0 | 620.0 | 1.44× faster |
| maximum | 1,024 elements | 497.9 | 343.5 | 1.45× faster |
| Output reuse: ceil | 512 × 3, float64 | 450.0 | 310.0 | 1.45× faster |
| integer not equal | 1,024 elements, int64 | 461.2 | 317.7 | 1.45× faster |
| fmax | 1,024 elements | 519.0 | 357.5 | 1.45× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,600.0 | 1,100.0 | 1.45× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,600.0 | 1,100.0 | 1.45× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,800.0 | 2,600.0 | 1.46× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,050.0 | 1,400.0 | 1.46× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,500.0 | 1,700.0 | 1.47× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,500.0 | 1,700.0 | 1.47× faster |
| Output reuse: square | 8 × 3, float64 | 250.0 | 170.0 | 1.47× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,280.7 | 1,549.2 | 1.47× faster |
| square | 3 elements | 246.0 | 166.5 | 1.48× faster |
| fmin | 1,024 elements | 531.5 | 358.5 | 1.48× faster |
| fmin.different | 1,024 elements | 492.5 | 332.0 | 1.48× faster |
| concatenate | 3 elements | 416.5 | 279.5 | 1.49× faster |
| divide | 3 elements | 242.1 | 161.9 | 1.50× faster |
| true divide | 3 elements | 242.1 | 161.8 | 1.50× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 2,000.0 | 1.50× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,900.0 | 2,600.0 | 1.50× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 800.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 300.0 | 200.0 | 1.50× faster |
| in-place power | 3 elements | 300.0 | 200.0 | 1.50× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 995.0 | 660.0 | 1.51× faster |
| floor | 1,024 elements | 404.4 | 267.8 | 1.51× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 440.0 | 290.0 | 1.52× faster |
| Output reuse: rint | 512 × 3, float64 | 440.0 | 290.0 | 1.52× faster |
| floor divide | 3 elements | 272.5 | 179.4 | 1.52× faster |
| empty | 1,024 elements | 141.4 | 92.9 | 1.52× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,200.0 | 2,100.0 | 1.52× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 2,100.0 | 1.52× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,600.0 | 1,700.0 | 1.53× faster |
| where(condition): 1d | 8 elements | 260.0 | 170.0 | 1.53× faster |
| Output reuse: trunc | 8 × 3, float64 | 260.0 | 170.0 | 1.53× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 445.0 | 290.0 | 1.53× faster |
| interp.periodic | 1,024 elements | 25,288.5 | 16,430.5 | 1.54× faster |
| negative | 1,024 elements | 411.0 | 266.4 | 1.54× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,750.0 | 1.54× faster |
| integer less | 1,024 elements, int64 | 433.2 | 280.6 | 1.54× faster |
| 3D vector subtraction | pre-existing rows | 262.9 | 170.1 | 1.55× faster |
| integer greater equal | 1,024 elements, int64 | 435.9 | 282.0 | 1.55× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,250.0 | 2,100.0 | 1.55× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 13,000.0 | 8,400.0 | 1.55× faster |
| 3D vector component-wise multiplication | pre-existing rows | 261.1 | 168.6 | 1.55× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 2,000.0 | 1.55× faster |
| integer equal | 1,024 elements, int64 | 435.9 | 281.1 | 1.55× faster |
| integer less equal | 1,024 elements, int64 | 433.9 | 279.8 | 1.55× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 450.0 | 290.0 | 1.55× faster |
| Output reuse: square | 512 × 3, float64 | 450.0 | 290.0 | 1.55× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,220.0 | 1,430.0 | 1.55× faster |
| integer greater | 1,024 elements, int64 | 435.8 | 280.7 | 1.55× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,650.0 | 1,700.0 | 1.56× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,900.0 | 2,500.0 | 1.56× faster |
| Output reuse: signbit | 512 × 3, float64 | 390.0 | 250.0 | 1.56× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,950.0 | 8,300.0 | 1.56× faster |
| 3D vector addition | pre-existing rows | 262.0 | 167.8 | 1.56× faster |
| 2D vector subtraction | pre-existing rows | 262.5 | 167.9 | 1.56× faster |
| integer operator.not equal | 1,024 elements, int64 | 472.4 | 302.1 | 1.56× faster |
| 2D vector component-wise multiplication | pre-existing rows | 261.3 | 167.0 | 1.56× faster |
| Arguments: transpose axes | 512 × 3, float64 | 360.0 | 230.0 | 1.57× faster |
| fromiter | 3 elements | 381.5 | 243.5 | 1.57× faster |
| abs | 1,024 elements | 416.8 | 266.0 | 1.57× faster |
| around.decimals | 1,024 elements | 2,086.0 | 1,329.5 | 1.57× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,100.0 | 700.0 | 1.57× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 660.0 | 420.0 | 1.57× faster |
| 2D vector addition | pre-existing rows | 261.7 | 166.2 | 1.57× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,795.0 | 2,410.0 | 1.57× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,600.0 | 1,650.0 | 1.58× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,050.0 | 1,300.0 | 1.58× faster |
| var | 3 elements | 4,558.5 | 2,890.5 | 1.58× faster |
| Output reuse: log2 | 8 × 3, float64 | 300.0 | 190.0 | 1.58× faster |
| sqrt | 1,024 elements | 615.6 | 389.4 | 1.58× faster |
| sin out | 8 elements | 285.0 | 180.0 | 1.58× faster |
| var | 1,024 elements | 5,434.5 | 3,431.0 | 1.58× faster |
| absolute | 1,024 elements | 421.1 | 265.8 | 1.58× faster |
| pow | 1,024 elements | 6,822.4 | 4,305.6 | 1.58× faster |
| array | 3 elements | 218.9 | 138.1 | 1.59× faster |
| power | 1,024 elements | 6,837.4 | 4,311.8 | 1.59× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.0 | 1,700.0 | 1.59× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 670.0 | 420.0 | 1.60× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 670.0 | 420.0 | 1.60× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 2,000.0 | 1.60× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,800.0 | 8,000.0 | 1.60× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 400.0 | 250.0 | 1.60× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| round.decimals | 1,024 elements | 2,140.5 | 1,335.0 | 1.60× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,880.0 | 1,170.0 | 1.61× faster |
| Arguments: empty like shape | 512 × 3, float64 | 290.0 | 180.0 | 1.61× faster |
| Output reuse: exp | 8 × 3, float64 | 290.0 | 180.0 | 1.61× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,290.0 | 800.0 | 1.61× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,885.0 | 2,407.8 | 1.61× faster |
| Arguments: take clip | 8 × 3, float64 | 710.0 | 440.0 | 1.61× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,300.0 | 1.62× faster |
| fabs | 3 elements | 251.5 | 155.5 | 1.62× faster |
| trunc | 1,024 elements | 437.5 | 270.5 | 1.62× faster |
| squeeze | 1 × 3 | 248.0 | 153.0 | 1.62× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 13,300.0 | 8,200.0 | 1.62× faster |
| copysign | 3 elements | 276.0 | 170.0 | 1.62× faster |
| prod | 1,024 elements | 2,135.5 | 1,315.0 | 1.62× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 13,000.0 | 8,000.0 | 1.62× faster |
| fmax | 3 elements | 278.0 | 171.0 | 1.63× faster |
| Output reuse: log | 8 × 3, float64 | 310.0 | 190.0 | 1.63× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 2,200.0 | 1.64× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,700.0 | 1,650.0 | 1.64× faster |
| Arguments: transpose axes | 8 × 3, float64 | 360.0 | 220.0 | 1.64× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,600.0 | 8,300.0 | 1.64× faster |
| repeat | 1,024 elements | 1,714.5 | 1,045.0 | 1.64× faster |
| Output reuse: round | 512 × 3, float64 | 870.0 | 530.0 | 1.64× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,300.0 | 8,100.0 | 1.64× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,400.0 | 1.64× faster |
| sqrt out | 512 elements | 460.0 | 280.0 | 1.64× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 13,500.0 | 8,200.0 | 1.65× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 330.0 | 200.0 | 1.65× faster |
| Output reuse: arctan | 8 × 3, float64 | 330.0 | 200.0 | 1.65× faster |
| ndim | 3 elements | 159.5 | 96.5 | 1.65× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,000.0 | 3,000.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 500.0 | 300.0 | 1.67× faster |
| Output reuse: maximum | 512 × 3, float64 | 900.0 | 540.0 | 1.67× faster |
| Array method: copy | 3 elements | 163.1 | 97.7 | 1.67× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,700.0 | 8,200.0 | 1.67× faster |
| empty like | 3 elements | 205.5 | 123.0 | 1.67× faster |
| sinh | 3 elements | 262.5 | 157.0 | 1.67× faster |
| fmin | 3 elements | 287.5 | 171.5 | 1.68× faster |
| integer operator.greater equal | 1,024 elements, int64 | 448.0 | 267.0 | 1.68× faster |
| logical not | 1,024 elements | 667.6 | 397.7 | 1.68× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,250.0 | 1.68× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,250.0 | 1.68× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,250.0 | 1.68× faster |
| integer add | 3 elements, int64 | 248.0 | 147.5 | 1.68× faster |
| integer operator.greater | 1,024 elements, int64 | 445.9 | 265.1 | 1.68× faster |
| ndim | 1,024 elements | 160.0 | 95.0 | 1.68× faster |
| integer operator.less equal | 1,024 elements, int64 | 445.2 | 264.3 | 1.68× faster |
| Output reuse: minimum | 512 × 3, float64 | 910.0 | 540.0 | 1.69× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,700.0 | 1,600.0 | 1.69× faster |
| Output reuse: radians | 8 × 3, float64 | 270.0 | 160.0 | 1.69× faster |
| Output reuse: divide | 512 × 3, float64 | 675.0 | 400.0 | 1.69× faster |
| integer operator.less | 1,024 elements, int64 | 447.9 | 265.1 | 1.69× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,350.0 | 7,900.0 | 1.69× faster |
| integer operator.equal | 1,024 elements, int64 | 444.9 | 263.2 | 1.69× faster |
| rint | 3 elements | 248.5 | 147.0 | 1.69× faster |
| arange | 1,024 elements | 448.9 | 265.3 | 1.69× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,200.0 | 7,800.0 | 1.69× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,300.0 | 1.69× faster |
| Output reuse: expm1 | 8 × 3, float64 | 330.0 | 195.0 | 1.69× faster |
| Array protocol: unpickle | 3 int64 elements | 1,990.6 | 1,172.4 | 1.70× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,250.0 | 7,800.0 | 1.70× faster |
| Array method: flatten | 3 elements | 164.1 | 96.6 | 1.70× faster |
| arcsinh | 3 elements | 262.5 | 154.5 | 1.70× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,550.0 | 1,500.0 | 1.70× faster |
| ones | 1,024 elements | 712.9 | 419.3 | 1.70× faster |
| atleast 1d | 1,024 elements | 228.0 | 134.0 | 1.70× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,450.0 | 7,900.0 | 1.70× faster |
| Output reuse: clip | 512 × 3, float64 | 2,265.0 | 1,330.0 | 1.70× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 1,350.0 | 1.70× faster |
| vecdot | 1,024 elements | 882.0 | 517.0 | 1.71× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,520.0 | 890.0 | 1.71× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,500.0 | 7,900.0 | 1.71× faster |
| atleast 1d | 3 elements | 229.0 | 134.0 | 1.71× faster |
| logical xor | 3 elements | 248.4 | 145.3 | 1.71× faster |
| integer floor divide | 3 elements, int64 | 248.4 | 145.0 | 1.71× faster |
| left shift | 3 elements | 246.2 | 143.7 | 1.71× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 350.0 | 1.71× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 700.0 | 1.71× faster |
| Output reuse: sinh | 8 × 3, float64 | 360.0 | 210.0 | 1.71× faster |
| integer multiply | 3 elements, int64 | 247.4 | 144.1 | 1.72× faster |
| Output reuse: amax | 512 × 3, float64 | 9,320.0 | 5,420.0 | 1.72× faster |
| where(condition): 2d | 8 × 2 | 430.0 | 250.0 | 1.72× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,360.0 | 790.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,500.0 | 1.73× faster |
| integer subtract | 3 elements, int64 | 250.5 | 144.5 | 1.73× faster |
| flip | 3 elements | 349.5 | 201.5 | 1.73× faster |
| flip | 1,024 elements | 349.5 | 201.5 | 1.73× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,950.0 | 1,700.0 | 1.74× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,500.0 | 5,450.0 | 1.74× faster |
| isfinite | 1,024 elements | 411.5 | 236.0 | 1.74× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 750.0 | 430.0 | 1.74× faster |
| right shift | 3 elements | 246.1 | 140.9 | 1.75× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,150.0 | 1,800.0 | 1.75× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,150.0 | 1,800.0 | 1.75× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 700.0 | 400.0 | 1.75× faster |
| Output reuse: arcsin | 8 × 3, float64 | 350.0 | 200.0 | 1.75× faster |
| square | 1,024 elements | 436.0 | 249.0 | 1.75× faster |
| arcsin | 3 elements | 258.0 | 147.0 | 1.76× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,200.0 | 1,250.0 | 1.76× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,200.0 | 1,250.0 | 1.76× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,250.0 | 1.76× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,200.0 | 5,200.0 | 1.77× faster |
| arctan | 3 elements | 262.0 | 148.0 | 1.77× faster |
| Output reuse: tan | 512 × 3, float64 | 4,570.0 | 2,580.0 | 1.77× faster |
| fmin.different | 3 elements | 257.0 | 145.0 | 1.77× faster |
| size | 3 elements | 183.0 | 103.0 | 1.78× faster |
| expm1 | 3 elements | 259.5 | 146.0 | 1.78× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 1,800.0 | 1.78× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 450.0 | 1.78× faster |
| log10 | 3 elements | 254.5 | 143.0 | 1.78× faster |
| add | 1,024 elements | 482.9 | 271.3 | 1.78× faster |
| Arguments: searchsorted right | 512 elements | 660.0 | 370.0 | 1.78× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 910.0 | 510.0 | 1.78× faster |
| rad2deg | 3 elements | 225.8 | 126.5 | 1.78× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,400.0 | 1.79× faster |
| Output reuse: floor | 8 × 3, float64 | 250.0 | 140.0 | 1.79× faster |
| exp | 3 elements | 248.5 | 139.0 | 1.79× faster |
| logical or | 3 elements | 252.0 | 140.8 | 1.79× faster |
| integer power | 3 elements, int64 | 246.9 | 137.9 | 1.79× faster |
| copysign | 1,024 elements | 699.5 | 390.5 | 1.79× faster |
| degrees | 3 elements | 226.6 | 126.5 | 1.79× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,945.0 | 8,900.0 | 1.79× faster |
| log1p | 3 elements | 264.5 | 147.5 | 1.79× faster |
| floor divide | 1,024 elements | 7,498.9 | 4,180.4 | 1.79× faster |
| integer pow | 3 elements, int64 | 247.1 | 137.7 | 1.79× faster |
| integer subtract | 1,024 elements, int64 | 474.0 | 263.7 | 1.80× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 500.0 | 1.80× faster |
| Arguments: bincount weights | 8 elements | 360.0 | 200.0 | 1.80× faster |
| Output reuse: log1p | 8 × 3, float64 | 360.0 | 200.0 | 1.80× faster |
| Output reuse: abs | 512 × 3, float64 | 450.0 | 250.0 | 1.80× faster |
| Output reuse: negative | 512 × 3, float64 | 450.0 | 250.0 | 1.80× faster |
| size | 1,024 elements | 184.5 | 102.5 | 1.80× faster |
| arctan2 | 3 elements | 267.5 | 148.6 | 1.80× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 499.9 | 1.80× faster |
| bitwise and | 3 elements | 247.6 | 137.5 | 1.80× faster |
| subtract | 1,024 elements | 487.0 | 269.7 | 1.81× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,550.0 | 1.81× faster |
| integer not equal | 3 elements, int64 | 249.1 | 137.7 | 1.81× faster |
| integer mod | 3 elements, int64 | 251.3 | 138.7 | 1.81× faster |
| Output reuse: cos | 8 × 3, float64 | 290.0 | 160.0 | 1.81× faster |
| integer greater equal | 3 elements, int64 | 250.1 | 137.8 | 1.81× faster |
| Array method: astype | 3 elements | 202.2 | 111.4 | 1.82× faster |
| integer remainder | 3 elements, int64 | 251.4 | 138.5 | 1.82× faster |
| diagonal | 32 × 32 | 466.0 | 256.5 | 1.82× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,000.0 | 1,650.0 | 1.82× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| Output reuse: floor divide | 8 × 3, float64 | 600.0 | 330.0 | 1.82× faster |
| Output reuse: amin | 512 × 3, float64 | 9,310.0 | 5,120.0 | 1.82× faster |
| integer equal | 3 elements, int64 | 249.2 | 136.9 | 1.82× faster |
| bitwise xor | 3 elements | 248.5 | 136.5 | 1.82× faster |
| bitwise or | 3 elements | 249.6 | 137.1 | 1.82× faster |
| integer less equal | 3 elements, int64 | 249.2 | 136.8 | 1.82× faster |
| Array method: copy | 1,024 elements | 332.2 | 182.2 | 1.82× faster |
| Arguments: take wrap | 8 × 3, float64 | 730.0 | 400.0 | 1.83× faster |
| integer less | 3 elements, int64 | 250.3 | 137.1 | 1.83× faster |
| multiply | 1,024 elements | 492.8 | 269.9 | 1.83× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,100.0 | 1,150.0 | 1.83× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,200.0 | 2,300.0 | 1.83× faster |
| unique | 1,024 elements | 12,295.0 | 6,730.9 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,100.0 | 600.0 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,100.0 | 600.0 | 1.83× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| Output reuse: equal | 512 × 3, float64 | 770.0 | 420.0 | 1.83× faster |
| Output reuse: less | 512 × 3, float64 | 770.0 | 420.0 | 1.83× faster |
| Output reuse: greater equal | 512 × 3, float64 | 770.0 | 420.0 | 1.83× faster |
| 3D vector component-wise division | pre-existing rows | 260.3 | 141.9 | 1.83× faster |
| integer greater | 3 elements, int64 | 252.2 | 137.4 | 1.84× faster |
| not equal | 3 elements | 255.0 | 138.8 | 1.84× faster |
| log | 3 elements | 251.0 | 136.5 | 1.84× faster |
| diagonal | 1 × 3 | 470.5 | 255.5 | 1.84× faster |
| Output reuse: less equal | 512 × 3, float64 | 775.0 | 420.0 | 1.85× faster |
| Output reuse: rint | 8 × 3, float64 | 240.0 | 130.0 | 1.85× faster |
| less | 3 elements | 255.0 | 138.1 | 1.85× faster |
| Array method: flatten | 1,024 elements | 335.8 | 181.8 | 1.85× faster |
| full | 1,024 elements | 671.0 | 363.0 | 1.85× faster |
| bitwise or | 1,024 elements | 473.8 | 256.1 | 1.85× faster |
| bitwise xor | 1,024 elements | 474.0 | 256.0 | 1.85× faster |
| bincount | 3 elements | 268.5 | 145.0 | 1.85× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,000.0 | 2,700.0 | 1.85× faster |
| 2D vector component-wise division | pre-existing rows | 258.1 | 139.2 | 1.85× faster |
| radians | 3 elements | 227.2 | 122.4 | 1.86× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,400.0 | 1.86× faster |
| Output reuse: negative | 8 × 3, float64 | 260.0 | 140.0 | 1.86× faster |
| Output reuse: sign | 8 × 3, float64 | 260.0 | 140.0 | 1.86× faster |
| Output reuse: not equal | 512 × 3, float64 | 780.0 | 420.0 | 1.86× faster |
| Output reuse: greater | 512 × 3, float64 | 780.0 | 420.0 | 1.86× faster |
| greater equal | 3 elements | 257.6 | 138.7 | 1.86× faster |
| greater | 3 elements | 257.0 | 138.3 | 1.86× faster |
| equal | 3 elements | 255.9 | 137.7 | 1.86× faster |
| bitwise and | 1,024 elements | 476.9 | 256.5 | 1.86× faster |
| not equal | 1,024 elements | 588.9 | 316.6 | 1.86× faster |
| unique: return counts | 512 elements | 7,210.0 | 3,870.0 | 1.86× faster |
| less equal | 3 elements | 256.7 | 137.7 | 1.86× faster |
| nanmax | 1,024 elements, finite/NaN | 1,729.5 | 925.5 | 1.87× faster |
| Output reuse: isnan | 512 × 3, float64 | 430.0 | 230.0 | 1.87× faster |
| concatenate | 1,024 elements | 877.0 | 468.5 | 1.87× faster |
| deg2rad | 3 elements | 230.0 | 122.6 | 1.88× faster |
| Output reuse: invert | 512 × 3, int64 | 470.0 | 250.0 | 1.88× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 320.0 | 170.0 | 1.88× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 320.0 | 170.0 | 1.88× faster |
| logical and | 3 elements | 252.4 | 133.9 | 1.88× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,530.0 | 810.0 | 1.89× faster |
| isnan | 3 elements | 256.0 | 135.5 | 1.89× faster |
| integer divmod | 3 elements, int64 | 546.9 | 289.2 | 1.89× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,600.0 | 5,600.0 | 1.89× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,900.0 | 1.89× faster |
| Output reuse: log10 | 8 × 3, float64 | 360.0 | 190.0 | 1.89× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,500.0 | 2,900.0 | 1.90× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 1,950.0 | 1.90× faster |
| Arguments: sort descending | 512 × 3, float64 | 8,350.0 | 4,400.0 | 1.90× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,250.0 | 5,400.0 | 1.90× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,200.0 | 5,900.0 | 1.90× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,400.0 | 6,000.0 | 1.90× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 570.0 | 300.0 | 1.90× faster |
| operator.divmod | 3 elements | 584.6 | 307.5 | 1.90× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,900.0 | 5,200.0 | 1.90× faster |
| Output reuse: sign | 512 × 3, float64 | 990.0 | 520.0 | 1.90× faster |
| log2 | 3 elements | 260.0 | 136.5 | 1.90× faster |
| isfinite | 3 elements | 253.5 | 133.0 | 1.91× faster |
| divmod | 1,024 elements | 7,876.6 | 4,130.7 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| Output reuse: isfinite | 512 × 3, float64 | 420.0 | 220.0 | 1.91× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,700.0 | 5,600.0 | 1.91× faster |
| signbit | 1,024 elements | 402.5 | 210.5 | 1.91× faster |
| hypot | 3 elements | 250.8 | 131.1 | 1.91× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| Arguments: astype dtype | 8 × 3, float64 | 230.0 | 120.0 | 1.92× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,600.0 | 5,000.0 | 1.92× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,600.0 | 5,000.0 | 1.92× faster |
| Output reuse: power | 512 × 3, float64 | 10,130.0 | 5,270.0 | 1.92× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,000.0 | 5,200.0 | 1.92× faster |
| sqrt out | 8 elements | 250.0 | 130.0 | 1.92× faster |
| Output reuse: sqrt | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| Output reuse: ceil | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,550.0 | 6,000.0 | 1.93× faster |
| Output reuse: positive | 8 × 3, float64 | 260.0 | 135.0 | 1.93× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| rint | 1,024 elements | 431.0 | 223.0 | 1.93× faster |
| around.decimals | 3 elements | 1,407.5 | 727.5 | 1.93× faster |
| isscalar | 3 elements | 433.0 | 223.5 | 1.94× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,600.0 | 1.94× faster |
| Output reuse: tan | 8 × 3, float64 | 330.0 | 170.0 | 1.94× faster |
| nanmin | 1,024 elements, finite/NaN | 1,802.5 | 928.5 | 1.94× faster |
| isinf | 3 elements | 258.5 | 133.0 | 1.94× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,800.0 | 1.94× faster |
| integer operator.subtract | 1,024 elements, int64 | 483.6 | 248.6 | 1.95× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 476.8 | 245.0 | 1.95× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 1,900.0 | 1.95× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,300.0 | 5,800.0 | 1.95× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 400.0 | 205.0 | 1.95× faster |
| ceil | 3 elements | 228.0 | 116.8 | 1.95× faster |
| Output reuse: isinf | 512 × 3, float64 | 430.0 | 220.0 | 1.95× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 480.6 | 245.8 | 1.96× faster |
| arange | 3 elements | 261.9 | 133.9 | 1.96× faster |
| logical and | 1,024 elements | 1,007.7 | 514.8 | 1.96× faster |
| signbit | 3 elements | 258.5 | 132.0 | 1.96× faster |
| Output reuse: invert | 8 × 3, int64 | 255.0 | 130.0 | 1.96× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,355.0 | 1,200.0 | 1.96× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,500.0 | 2,800.0 | 1.96× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,500.0 | 2,800.0 | 1.96× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,500.0 | 2,800.0 | 1.96× faster |
| Output reuse: concatenate | 8 × 3, float64 | 550.0 | 280.0 | 1.96× faster |
| round.decimals | 3 elements | 1,426.5 | 725.0 | 1.97× faster |
| isscalar | 1,024 elements | 435.5 | 219.0 | 1.99× faster |
| Array protocol: pickle | 3 int64 elements | 3,179.8 | 1,595.6 | 1.99× faster |
| operator.xor | 1,024 elements | 487.6 | 244.4 | 2.00× faster |
| floor | 3 elements | 232.5 | 116.5 | 2.00× faster |
| squeeze | 1 × 16 × 64 | 240.5 | 120.5 | 2.00× faster |
| integer pow | 1,024 elements, int64 | 1,297.6 | 649.2 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 899.9 | 450.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 600.0 | 300.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,250.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,600.0 | 5,300.0 | 2.00× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 300.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 300.0 | 2.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,250.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 300.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,250.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 300.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,250.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 350.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 8,400.0 | 4,200.0 | 2.00× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 700.0 | 350.0 | 2.00× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,240.0 | 620.0 | 2.00× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 300.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 500.0 | 2.00× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 700.0 | 350.0 | 2.00× faster |
| in-place floor divide | 3 elements | 600.0 | 300.0 | 2.00× faster |
| Output reuse: abs | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: sin | 8 × 3, float64 | 320.0 | 160.0 | 2.00× faster |
| integer power | 1,024 elements, int64 | 1,298.3 | 649.0 | 2.00× faster |
| full like | 1,024 elements | 813.0 | 403.0 | 2.02× faster |
| operator.floordiv | 3 elements | 262.7 | 130.1 | 2.02× faster |
| integer operator.add | 3 elements, int64 | 260.6 | 128.7 | 2.02× faster |
| integer operator.multiply | 3 elements, int64 | 260.0 | 128.2 | 2.03× faster |
| integer multiply | 1,024 elements, int64 | 771.8 | 380.3 | 2.03× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,100.0 | 3,000.0 | 2.03× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,650.0 | 1,300.0 | 2.04× faster |
| integer operator.subtract | 3 elements, int64 | 263.0 | 128.8 | 2.04× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,215.0 | 1,080.0 | 2.05× faster |
| operator.left shift | 3 elements | 261.8 | 127.6 | 2.05× faster |
| integer operator.power | 1,024 elements, int64 | 1,301.2 | 634.1 | 2.05× faster |
| Output reuse: copysign | 512 × 3, float64 | 985.0 | 480.0 | 2.05× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,530.0 | 1,720.0 | 2.05× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,950.0 | 950.0 | 2.05× faster |
| Array method: min | 1,024 elements | 487.3 | 237.2 | 2.05× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,300.0 | 5,000.0 | 2.06× faster |
| linspace: dtype=float64 | 512 samples | 3,240.0 | 1,570.0 | 2.06× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 1,500.0 | 2.07× faster |
| atleast 2d | 3 elements | 396.0 | 191.5 | 2.07× faster |
| sin | 3 elements | 234.6 | 113.3 | 2.07× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 239.4 | 115.6 | 2.07× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 11,500.0 | 5,550.0 | 2.07× faster |
| arccos | 3 elements | 234.6 | 113.2 | 2.07× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,600.0 | 2,700.0 | 2.07× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,600.0 | 2,700.0 | 2.07× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,500.0 | 2,650.0 | 2.08× faster |
| Output reuse: power | 8 × 3, float64 | 550.0 | 265.0 | 2.08× faster |
| atleast 2d | 1,024 elements | 397.5 | 191.5 | 2.08× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| Output reuse: isinf | 8 × 3, float64 | 270.0 | 130.0 | 2.08× faster |
| Output reuse: arccos | 512 × 3, float64 | 5,490.0 | 2,640.0 | 2.08× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,200.0 | 2.08× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,210.0 | 3,940.0 | 2.08× faster |
| Output reuse: divmod | 512 × 3, float64 | 12,780.0 | 6,130.0 | 2.08× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 980.0 | 470.0 | 2.09× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,360.0 | 1,610.0 | 2.09× faster |
| operator.right shift | 3 elements | 262.0 | 125.5 | 2.09× faster |
| Array method: max | 1,024 elements | 493.8 | 236.4 | 2.09× faster |
| copy | 1,024 elements | 498.5 | 238.5 | 2.09× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,250.0 | 4,900.0 | 2.09× faster |
| less | 1,024 elements | 589.1 | 281.6 | 2.09× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11,300.0 | 5,400.0 | 2.09× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,850.0 | 4,700.0 | 2.10× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 6,500.0 | 3,100.0 | 2.10× faster |
| operator.xor | 3 elements | 264.1 | 125.8 | 2.10× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 8,400.0 | 4,000.0 | 2.10× faster |
| Output reuse: add | 512 × 3, float64 | 630.0 | 300.0 | 2.10× faster |
| result type | 1,024 elements | 144.2 | 68.6 | 2.10× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 820.0 | 390.0 | 2.10× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 820.0 | 390.0 | 2.10× faster |
| Output reuse: fmax | 512 × 3, float64 | 820.0 | 390.0 | 2.10× faster |
| Output reuse: fmin | 512 × 3, float64 | 820.0 | 390.0 | 2.10× faster |
| normalize | 1,024 elements | 1,895.6 | 900.7 | 2.10× faster |
| shape | 1,024 elements | 165.5 | 78.5 | 2.11× faster |
| greater equal | 1,024 elements | 589.7 | 279.6 | 2.11× faster |
| result type | 3 elements | 144.5 | 68.5 | 2.11× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,900.0 | 900.0 | 2.11× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,900.0 | 900.0 | 2.11× faster |
| integer operator.multiply | 1,024 elements, int64 | 776.0 | 366.6 | 2.12× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,950.0 | 4,700.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,700.0 | 2.12× faster |
| equal | 1,024 elements | 589.9 | 278.5 | 2.12× faster |
| less equal | 1,024 elements | 592.2 | 279.3 | 2.12× faster |
| shape | 3 elements | 165.5 | 78.0 | 2.12× faster |
| integer operator.bitwise or | 3 elements, int64 | 263.9 | 124.3 | 2.12× faster |
| integer operator.power | 3 elements, int64 | 259.5 | 122.2 | 2.12× faster |
| greater | 1,024 elements | 593.4 | 279.3 | 2.12× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 800.0 | 2.12× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 800.0 | 2.12× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 6,800.0 | 3,200.0 | 2.12× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 850.0 | 400.0 | 2.12× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 850.0 | 400.0 | 2.12× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 850.0 | 400.0 | 2.12× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 850.0 | 400.0 | 2.12× faster |
| Output reuse: arccos | 8 × 3, float64 | 340.0 | 160.0 | 2.12× faster |
| integer operator.bitwise and | 3 elements, int64 | 263.5 | 123.9 | 2.13× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,935.0 | 1,380.0 | 2.13× faster |
| cos | 3 elements | 232.4 | 109.1 | 2.13× faster |
| Output reuse: floor divide | 512 × 3, float64 | 12,525.0 | 5,875.0 | 2.13× faster |
| Output reuse: exp | 512 × 3, float64 | 3,230.0 | 1,510.0 | 2.14× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 1,400.0 | 2.14× faster |
| Output reuse: vecdot | 8 × 3, float64 | 600.0 | 280.0 | 2.14× faster |
| maximum | 3 elements | 252.2 | 117.6 | 2.14× faster |
| tan | 1,024 elements | 3,697.8 | 1,721.7 | 2.15× faster |
| ones like | 1,024 elements | 955.0 | 444.5 | 2.15× faster |
| where(condition): 1d | 512 elements | 1,150.0 | 535.0 | 2.15× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,150.0 | 1,000.0 | 2.15× faster |
| expm1 | 1,024 elements | 2,958.0 | 1,375.0 | 2.15× faster |
| tan | 3 elements | 235.5 | 109.4 | 2.15× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,600.0 | 2,600.0 | 2.15× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 8,400.0 | 3,900.0 | 2.15× faster |
| Output reuse: fabs | 8 × 3, float64 | 280.0 | 130.0 | 2.15× faster |
| copy | 3 elements | 322.0 | 149.5 | 2.15× faster |
| minimum | 3 elements | 253.6 | 117.6 | 2.16× faster |
| integer operator.remainder | 3 elements, int64 | 263.6 | 122.2 | 2.16× faster |
| integer operator.equal | 3 elements, int64 | 266.4 | 123.4 | 2.16× faster |
| integer operator.less | 3 elements, int64 | 266.4 | 123.3 | 2.16× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,250.0 | 1,500.0 | 2.17× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 650.0 | 300.0 | 2.17× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 650.0 | 300.0 | 2.17× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 650.0 | 300.0 | 2.17× faster |
| Output reuse: isnan | 8 × 3, float64 | 260.0 | 120.0 | 2.17× faster |
| Output reuse: isfinite | 8 × 3, float64 | 260.0 | 120.0 | 2.17× faster |
| Output reuse: signbit | 8 × 3, float64 | 260.0 | 120.0 | 2.17× faster |
| bitwise not | 3 elements | 228.4 | 105.3 | 2.17× faster |
| positive | 3 elements | 229.5 | 105.7 | 2.17× faster |
| Output reuse: subtract | 512 × 3, float64 | 630.0 | 290.0 | 2.17× faster |
| bitwise invert | 3 elements | 229.4 | 105.5 | 2.17× faster |
| linalg.norm | 1,024 elements | 1,201.9 | 552.6 | 2.17× faster |
| exp | 1,024 elements | 2,296.5 | 1,054.5 | 2.18× faster |
| integer operator.not equal | 3 elements, int64 | 266.0 | 122.1 | 2.18× faster |
| invert | 3 elements | 228.8 | 105.0 | 2.18× faster |
| integer positive | 3 elements, int64 | 228.1 | 104.6 | 2.18× faster |
| integer negative | 3 elements, int64 | 227.7 | 104.4 | 2.18× faster |
| sign | 3 elements | 235.2 | 107.4 | 2.19× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,010.0 | 460.0 | 2.20× faster |
| integer positive | 1,024 elements, int64 | 412.3 | 187.5 | 2.20× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,000.0 | 2.20× faster |
| integer operator.less equal | 3 elements, int64 | 266.3 | 121.0 | 2.20× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,360.0 | 1,980.0 | 2.20× faster |
| integer operator.greater | 3 elements, int64 | 268.6 | 121.8 | 2.21× faster |
| logical not | 3 elements | 234.8 | 106.4 | 2.21× faster |
| integer abs | 3 elements, int64 | 228.7 | 103.6 | 2.21× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,650.0 | 1,200.0 | 2.21× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,650.0 | 1,200.0 | 2.21× faster |
| integer absolute | 3 elements, int64 | 228.3 | 103.3 | 2.21× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,300.0 | 2,850.0 | 2.21× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,200.0 | 1,900.0 | 2.21× faster |
| Output reuse: multiply | 512 × 3, float64 | 630.0 | 285.0 | 2.21× faster |
| count nonzero | 3 elements | 220.0 | 99.5 | 2.21× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 8,200.0 | 3,700.0 | 2.22× faster |
| bitwise invert | 1,024 elements | 413.9 | 186.7 | 2.22× faster |
| integer operator.greater equal | 3 elements, int64 | 268.8 | 121.1 | 2.22× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,010.0 | 455.0 | 2.22× faster |
| invert | 1,024 elements | 417.0 | 186.7 | 2.23× faster |
| bitwise not | 1,024 elements | 414.7 | 185.6 | 2.23× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 560.0 | 250.0 | 2.24× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 899.9 | 400.0 | 2.25× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,600.0 | 1,600.0 | 2.25× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,600.0 | 1,600.0 | 2.25× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 800.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 800.0 | 2.25× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 900.0 | 400.0 | 2.25× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,200.0 | 2.25× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,185.0 | 2,300.0 | 2.25× faster |
| arctan | 1,024 elements | 3,583.0 | 1,583.5 | 2.26× faster |
| Output reuse: cos | 512 × 3, float64 | 4,165.0 | 1,840.0 | 2.26× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,020.0 | 450.0 | 2.27× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,100.0 | 2.27× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,100.0 | 2.27× faster |
| Arguments: interp period | 512 elements | 10,740.0 | 4,725.0 | 2.27× faster |
| transpose | 16 × 64 | 278.5 | 122.5 | 2.27× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 700.0 | 2.29× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 700.0 | 2.29× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,600.0 | 700.0 | 2.29× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 350.0 | 2.29× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 350.0 | 2.29× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 800.0 | 350.0 | 2.29× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,900.0 | 1,700.0 | 2.29× faster |
| Output reuse: add | 8 × 3, float64 | 390.0 | 170.0 | 2.29× faster |
| Output reuse: subtract | 8 × 3, float64 | 390.0 | 170.0 | 2.29× faster |
| Output reuse: multiply | 8 × 3, float64 | 390.0 | 170.0 | 2.29× faster |
| Output reuse: divide | 8 × 3, float64 | 390.0 | 170.0 | 2.29× faster |
| integer minimum | 3 elements, int64 | 250.4 | 109.0 | 2.30× faster |
| linspace: retstep=True | 512 samples | 3,010.0 | 1,310.0 | 2.30× faster |
| cos | 1,024 elements | 2,829.7 | 1,231.3 | 2.30× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,300.0 | 1,000.0 | 2.30× faster |
| transpose | 1 × 3 | 282.5 | 122.5 | 2.31× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,850.0 | 800.0 | 2.31× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 299.0 | 129.0 | 2.32× faster |
| Arguments: tobytes order | 8 × 3, float64 | 255.0 | 110.0 | 2.32× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,900.0 | 1,250.0 | 2.32× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,300.0 | 5,300.0 | 2.32× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,100.0 | 6,500.0 | 2.32× faster |
| integer maximum | 3 elements, int64 | 250.9 | 107.9 | 2.33× faster |
| indices | 32 × 32 | 2,322.0 | 998.5 | 2.33× faster |
| Array method: all | 1,024 elements | 1,121.1 | 481.3 | 2.33× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,200.0 | 1,800.0 | 2.33× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 700.0 | 300.0 | 2.33× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 630.0 | 270.0 | 2.33× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 4,750.0 | 2.34× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,200.0 | 6,500.0 | 2.34× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,030.0 | 440.0 | 2.34× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,700.0 | 6,700.0 | 2.34× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,250.0 | 6,500.0 | 2.35× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,500.0 | 6,600.0 | 2.35× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,500.0 | 6,600.0 | 2.35× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,000.0 | 1,700.0 | 2.35× faster |
| sqrt | 3 elements | 224.8 | 95.4 | 2.36× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| Output reuse: remainder | 8 × 3, float64 | 590.0 | 250.0 | 2.36× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,475.0 | 5,280.0 | 2.36× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,600.0 | 6,600.0 | 2.36× faster |
| integer operator.positive | 1,024 elements, int64 | 424.1 | 179.2 | 2.37× faster |
| Output reuse: round | 8 × 3, float64 | 640.0 | 270.0 | 2.37× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,200.0 | 6,400.0 | 2.38× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 950.0 | 400.0 | 2.38× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 950.0 | 400.0 | 2.38× faster |
| absolute | 3 elements | 235.6 | 98.9 | 2.38× faster |
| bool | scalar 3 | 184.0 | 77.0 | 2.39× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 11,500.0 | 4,800.0 | 2.40× faster |
| abs | 3 elements | 237.2 | 99.0 | 2.40× faster |
| 3D vector absolute value | pre-existing rows | 236.7 | 98.7 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 600.0 | 250.0 | 2.40× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,000.0 | 2.40× faster |
| linspace: dtype=bool | 512 samples | 3,680.0 | 1,530.0 | 2.41× faster |
| Output reuse: fmax | 8 × 3, float64 | 410.0 | 170.0 | 2.41× faster |
| 2D vector absolute value | pre-existing rows | 236.0 | 97.8 | 2.41× faster |
| bool | scalar 1,024 | 183.5 | 76.0 | 2.41× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,400.0 | 2,650.0 | 2.42× faster |
| column stack | 1,024 elements | 2,251.5 | 932.0 | 2.42× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 5,000.0 | 2.42× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 400.0 | 165.0 | 2.42× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 700.0 | 2.43× faster |
| arcsin | 1,024 elements | 4,214.5 | 1,727.5 | 2.44× faster |
| Output reuse: sum | 512 × 3, float64 | 4,075.0 | 1,670.0 | 2.44× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 450.0 | 2.44× faster |
| Arguments: index range | 512 × 3, float64 | 17,180.0 | 7,000.0 | 2.45× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,100.0 | 2.45× faster |
| where | 1,024 elements | 1,095.8 | 446.4 | 2.45× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,170.0 | 2,510.0 | 2.46× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,750.0 | 6,400.0 | 2.46× faster |
| Output reuse: right shift | 512 × 3, int64 | 665.0 | 270.0 | 2.46× faster |
| negative | 3 elements | 233.5 | 94.8 | 2.46× faster |
| Array method: max | 3 elements | 373.6 | 151.6 | 2.46× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 1,500.0 | 2.47× faster |
| Output reuse: fmin | 8 × 3, float64 | 395.0 | 160.0 | 2.47× faster |
| isclose | 1,024 elements | 10,648.0 | 4,312.0 | 2.47× faster |
| integer operator.negative | 3 elements, int64 | 239.9 | 97.0 | 2.47× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,305.0 | 930.0 | 2.48× faster |
| Output reuse: left shift | 512 × 3, int64 | 670.0 | 270.0 | 2.48× faster |
| integer operator.invert | 1,024 elements, int64 | 427.6 | 172.3 | 2.48× faster |
| Array method: min | 3 elements | 375.7 | 150.9 | 2.49× faster |
| nonzero | 3 elements | 395.5 | 158.5 | 2.50× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 600.0 | 2.50× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,500.0 | 6,200.0 | 2.50× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,500.0 | 6,200.0 | 2.50× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 300.0 | 2.50× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 300.0 | 2.50× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 300.0 | 2.50× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,000.0 | 800.0 | 2.50× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 750.0 | 300.0 | 2.50× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,000.0 | 800.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 500.0 | 200.0 | 2.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 750.0 | 300.0 | 2.50× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| in-place bitwise and | 3 elements | 500.0 | 200.0 | 2.50× faster |
| in-place left shift | 3 elements | 500.0 | 200.0 | 2.50× faster |
| in-place right shift | 3 elements | 500.0 | 200.0 | 2.50× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 400.0 | 160.0 | 2.50× faster |
| integer operator.invert | 3 elements, int64 | 241.2 | 96.3 | 2.50× faster |
| frombuffer.offset | 3 elements | 332.0 | 132.5 | 2.51× faster |
| linspace: dtype=int64 | 512 samples | 4,035.0 | 1,610.0 | 2.51× faster |
| take | 1,024 elements | 2,427.5 | 968.0 | 2.51× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,800.0 | 6,300.0 | 2.51× faster |
| fliplr | 3 elements | 262.5 | 104.5 | 2.51× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,700.0 | 6,250.0 | 2.51× faster |
| integer operator.positive | 3 elements, int64 | 240.2 | 95.6 | 2.51× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 9,300.0 | 3,700.0 | 2.51× faster |
| remainder | 1,024 elements | 7,487.7 | 2,977.9 | 2.51× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,600.0 | 6,200.0 | 2.52× faster |
| arccos | 1,024 elements | 4,453.9 | 1,768.7 | 2.52× faster |
| frombuffer.offset | 1,024 elements | 335.5 | 133.0 | 2.52× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,650.0 | 1,050.0 | 2.52× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,100.0 | 3,600.0 | 2.53× faster |
| 3D vector unary plus | pre-existing rows | 242.1 | 95.6 | 2.53× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 1,500.0 | 2.53× faster |
| mod | 1,024 elements | 7,485.4 | 2,950.3 | 2.54× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,500.0 | 6,100.0 | 2.54× faster |
| unravel index | 3 elements | 552.5 | 217.0 | 2.55× faster |
| sum method: out | 8 × 4 × 3, float64 | 970.0 | 380.0 | 2.55× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| logical or | 1,024 elements | 1,008.5 | 393.7 | 2.56× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,900.0 | 6,200.0 | 2.56× faster |
| 2D vector unary plus | pre-existing rows | 245.2 | 95.6 | 2.56× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 900.0 | 350.0 | 2.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 350.0 | 2.57× faster |
| logical xor | 1,024 elements | 917.6 | 356.8 | 2.57× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,200.0 | 2.58× faster |
| outer | 1,024 elements | 7,138.0 | 2,761.0 | 2.59× faster |
| fliplr | 1,024 elements | 271.5 | 105.0 | 2.59× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,560.0 | 990.0 | 2.59× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 375.0 | 145.0 | 2.59× faster |
| integer operator.absolute | 3 elements, int64 | 241.7 | 93.3 | 2.59× faster |
| Output reuse: maximum | 8 × 3, float64 | 390.0 | 150.0 | 2.60× faster |
| Output reuse: less equal | 8 × 3, float64 | 390.0 | 150.0 | 2.60× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,370.0 | 2,830.0 | 2.60× faster |
| linspace: array endpoints, axis=1 | 512 samples | 11,820.0 | 4,525.0 | 2.61× faster |
| Output reuse: sinh | 512 × 3, float64 | 7,145.0 | 2,730.0 | 2.62× faster |
| Output reuse: sin | 512 × 3, float64 | 4,530.0 | 1,730.0 | 2.62× faster |
| reshape | 1,024 elements | 446.0 | 170.0 | 2.62× faster |
| sinh | 1,024 elements | 4,922.0 | 1,873.5 | 2.63× faster |
| int64 | scalar 3 | 198.0 | 75.0 | 2.64× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,250.0 | 1,230.0 | 2.64× faster |
| int64 | scalar 1,024 | 198.0 | 74.5 | 2.66× faster |
| intp | scalar 1,024 | 198.0 | 74.5 | 2.66× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 799.9 | 300.0 | 2.67× faster |
| variable-count repeat | 8 elements, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| variable-count repeat | 8 elements, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 800.0 | 300.0 | 2.67× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,600.0 | 600.0 | 2.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 600.0 | 2.67× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,400.0 | 2,400.0 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 300.0 | 2.67× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 800.0 | 300.0 | 2.67× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 800.0 | 300.0 | 2.67× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 800.0 | 300.0 | 2.67× faster |
| in-place power | 1,024 elements | 800.0 | 300.0 | 2.67× faster |
| Output reuse: minimum | 8 × 3, float64 | 400.0 | 150.0 | 2.67× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 14,700.0 | 5,500.0 | 2.67× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 506.2 | 189.1 | 2.68× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 507.8 | 189.6 | 2.68× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 15,000.0 | 5,600.0 | 2.68× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,450.0 | 2,400.0 | 2.69× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 511.0 | 190.1 | 2.69× faster |
| Arguments: tobytes order | 512 × 3, float64 | 970.0 | 360.0 | 2.69× faster |
| divmod | 3 elements | 578.3 | 214.5 | 2.70× faster |
| Array method: prod | 3 elements | 438.5 | 162.5 | 2.70× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,500.0 | 2,400.0 | 2.71× faster |
| 2D vector addition | indexed row, tuple as left operand | 507.7 | 187.1 | 2.71× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,000.0 | 4,050.0 | 2.72× faster |
| array equiv | 3 elements | 1,058.0 | 389.5 | 2.72× faster |
| 2D vector addition | indexed row, tuple as right operand | 510.0 | 187.7 | 2.72× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,150.0 | 4,100.0 | 2.72× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 513.2 | 188.7 | 2.72× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,000.0 | 2,200.0 | 2.73× faster |
| 2D vector negation | pre-existing rows | 243.3 | 88.9 | 2.74× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 524.6 | 191.4 | 2.74× faster |
| diag | 32 elements | 968.5 | 352.5 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 550.0 | 200.0 | 2.75× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 800.0 | 2.75× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,100.0 | 400.0 | 2.75× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,200.0 | 800.0 | 2.75× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 400.0 | 2.75× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 400.0 | 2.75× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 529.1 | 192.0 | 2.76× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 527.8 | 191.5 | 2.76× faster |
| array equal | 3 elements | 880.0 | 319.0 | 2.76× faster |
| 3D vector negation | pre-existing rows | 247.7 | 89.6 | 2.76× faster |
| sign | 1,024 elements | 941.8 | 340.6 | 2.77× faster |
| Array method: any | 3 elements | 726.5 | 262.5 | 2.77× faster |
| empty like | 1,024 elements | 333.5 | 120.5 | 2.77× faster |
| column stack | 3 elements | 1,273.0 | 459.5 | 2.77× faster |
| matmul | 1,024 elements | 906.4 | 327.1 | 2.77× faster |
| allclose | 1,024 elements | 11,699.0 | 4,220.0 | 2.77× faster |
| linspace: endpoint=False | 512 samples | 2,800.0 | 1,010.0 | 2.77× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,100.0 | 2,200.0 | 2.77× faster |
| Array method: sum | 1,024 elements | 574.9 | 207.3 | 2.77× faster |
| Arguments: index range | 8 × 3, float64 | 1,250.0 | 450.0 | 2.78× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 509.4 | 183.3 | 2.78× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,704.9 | 612.6 | 2.78× faster |
| intp | scalar 3 | 207.5 | 74.5 | 2.79× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| Output reuse: less | 8 × 3, float64 | 390.0 | 140.0 | 2.79× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,200.0 | 3,300.0 | 2.79× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,200.0 | 3,300.0 | 2.79× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,350.0 | 4,060.0 | 2.80× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 535.2 | 191.3 | 2.80× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 699.9 | 250.0 | 2.80× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,200.0 | 1,500.0 | 2.80× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,500.0 | 1,250.0 | 2.80× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 560.0 | 200.0 | 2.80× faster |
| where(condition): 2d | 512 × 2 | 4,260.0 | 1,520.0 | 2.80× faster |
| array equal | 1,024 elements | 1,291.5 | 460.5 | 2.80× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 504.1 | 179.7 | 2.81× faster |
| integer true divide | 1,024 elements, int64 | 1,769.0 | 630.2 | 2.81× faster |
| integer divide | 1,024 elements, int64 | 1,774.5 | 630.5 | 2.81× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,700.0 | 3,800.0 | 2.82× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,700.0 | 3,800.0 | 2.82× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,070.0 | 380.0 | 2.82× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,900.0 | 2,450.0 | 2.82× faster |
| 3D vector addition | indexed row, tuple as left operand | 533.7 | 189.3 | 2.82× faster |
| sort | 3 elements, non-monotonic | 571.0 | 202.5 | 2.82× faster |
| Output reuse: equal | 8 × 3, float64 | 395.0 | 140.0 | 2.82× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,800.0 | 1,700.0 | 2.82× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,800.0 | 1,700.0 | 2.82× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 850.0 | 2.82× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,290.0 | 4,700.0 | 2.83× faster |
| 3D vector addition | indexed row, tuple as right operand | 532.5 | 188.3 | 2.83× faster |
| Arguments: reshape copy | 512 × 3, float64 | 990.0 | 350.0 | 2.83× faster |
| eye | 2 × 2 | 710.0 | 251.0 | 2.83× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,085.0 | 1,090.0 | 2.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,800.0 | 2,400.0 | 2.83× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 850.0 | 300.0 | 2.83× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 256.5 | 90.5 | 2.83× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,100.0 | 2,150.0 | 2.84× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 525.4 | 185.1 | 2.84× faster |
| eye | 32 × 32 | 1,010.5 | 354.0 | 2.85× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,000.0 | 2,100.0 | 2.86× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,000.0 | 350.0 | 2.86× faster |
| Output reuse: copysign | 8 × 3, float64 | 400.0 | 140.0 | 2.86× faster |
| Output reuse: not equal | 8 × 3, float64 | 400.0 | 140.0 | 2.86× faster |
| Output reuse: greater | 8 × 3, float64 | 400.0 | 140.0 | 2.86× faster |
| Output reuse: greater equal | 8 × 3, float64 | 400.0 | 140.0 | 2.86× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 14,300.0 | 5,000.0 | 2.86× faster |
| Output reuse: clip | 8 × 3, float64 | 1,230.0 | 430.0 | 2.86× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,300.0 | 1,500.0 | 2.87× faster |
| diag | 3 elements | 744.0 | 259.5 | 2.87× faster |
| reshape | 3 elements | 443.0 | 154.5 | 2.87× faster |
| Output reuse: var | 512 × 3, float64 | 13,310.0 | 4,640.0 | 2.87× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 8,900.0 | 3,100.0 | 2.87× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 8,900.0 | 3,100.0 | 2.87× faster |
| unravel index | 1,024 elements | 1,990.0 | 693.0 | 2.87× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,300.0 | 800.0 | 2.88× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,900.0 | 2,400.0 | 2.88× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,900.0 | 2,400.0 | 2.88× faster |
| log2 | 1,024 elements | 3,111.0 | 1,077.5 | 2.89× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,290.0 | 790.0 | 2.90× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,800.0 | 2,000.0 | 2.90× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,800.0 | 2,000.0 | 2.90× faster |
| log | 1,024 elements | 3,141.5 | 1,079.0 | 2.91× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,490.0 | 1,540.0 | 2.92× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,200.0 | 2.92× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 528.8 | 181.2 | 2.92× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,350.0 | 805.0 | 2.92× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 935.0 | 320.0 | 2.92× faster |
| sort | 1,024 elements, non-monotonic, repeated | 11,487.0 | 3,926.5 | 2.93× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,050.0 | 700.0 | 2.93× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 425.0 | 145.0 | 2.93× faster |
| Output reuse: log | 512 × 3, float64 | 4,520.0 | 1,540.0 | 2.94× faster |
| squared distance | 1,024 elements | 1,334.4 | 453.9 | 2.94× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,150.0 | 4,800.0 | 2.95× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,900.0 | 2,000.0 | 2.95× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,500.0 | 2,200.0 | 2.95× faster |
| log1p | 1,024 elements | 4,850.5 | 1,638.0 | 2.96× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,340.0 | 790.0 | 2.96× faster |
| Output reuse: positive | 512 × 3, float64 | 800.0 | 270.0 | 2.96× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,070.0 | 2,385.0 | 2.96× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,285.0 | 770.0 | 2.97× faster |
| Arguments: index tuple | 8 × 3, float64 | 920.0 | 310.0 | 2.97× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,010.0 | 1,350.0 | 2.97× faster |
| Array method: astype | 1,024 elements | 629.6 | 211.9 | 2.97× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,845.0 | 620.0 | 2.98× faster |
| clip | 1,024 elements | 1,939.8 | 650.6 | 2.98× faster |
| array equiv | 1,024 elements | 1,568.5 | 526.0 | 2.98× faster |
| vstack | 1,024 elements | 1,887.5 | 632.0 | 2.99× faster |
| Arguments: var correction | 512 × 3, float64 | 13,420.0 | 4,485.0 | 2.99× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,495.0 | 4,500.0 | 3.00× faster |
| variable-count repeat | 8 elements, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| variable-count repeat | 8 elements, int64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 500.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 500.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,600.0 | 2,200.0 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.0 | 200.0 | 3.00× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 800.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 600.0 | 200.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 600.0 | 200.0 | 3.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 300.0 | 100.0 | 3.00× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,500.0 | 500.0 | 3.00× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,600.1 | 2,200.0 | 3.00× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,415.0 | 4,470.0 | 3.00× faster |
| matmul | 3 elements | 472.9 | 157.3 | 3.01× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,835.0 | 610.0 | 3.01× faster |
| isneginf | 1,024 elements | 1,259.0 | 416.5 | 3.02× faster |
| arctan2 | 1,024 elements | 8,658.2 | 2,862.4 | 3.02× faster |
| Arguments: index tuple | 512 × 3, float64 | 940.0 | 310.0 | 3.03× faster |
| 2D vector subtraction | existing row, tuple as right operand | 420.5 | 138.5 | 3.04× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,660.0 | 545.0 | 3.05× faster |
| 2D vector subtraction | existing row, tuple as left operand | 421.5 | 138.3 | 3.05× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 418.5 | 137.3 | 3.05× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,250.0 | 410.0 | 3.05× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,950.0 | 1,950.0 | 3.05× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 420.7 | 137.4 | 3.06× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 409.8 | 133.3 | 3.07× faster |
| 2D vector addition | existing row, tuple as right operand | 421.5 | 137.0 | 3.08× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 800.0 | 260.0 | 3.08× faster |
| Output reuse: std | 512 × 3, float64 | 13,820.0 | 4,485.0 | 3.08× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,100.0 | 2,300.0 | 3.09× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,500.0 | 2,100.0 | 3.10× faster |
| trace | 32 × 32 | 715.0 | 231.0 | 3.10× faster |
| 2D vector addition | existing row, tuple as left operand | 422.1 | 136.3 | 3.10× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,000.0 | 3.10× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,100.0 | 1,000.0 | 3.10× faster |
| random.rand | 1,024 elements | 3,832.5 | 1,234.0 | 3.11× faster |
| vstack | 3 elements | 1,347.0 | 431.0 | 3.13× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,700.0 | 1,500.0 | 3.13× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,700.0 | 1,500.0 | 3.13× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,900.0 | 2,200.0 | 3.14× faster |
| Arguments: reshape copy | 8 × 3, float64 | 690.0 | 220.0 | 3.14× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,675.0 | 1,490.0 | 3.14× faster |
| random.rand | 3 elements | 415.0 | 132.0 | 3.14× faster |
| Arguments: searchsorted right | 8 elements | 630.0 | 200.0 | 3.15× faster |
| Arguments: take clip | 512 × 3, float64 | 3,720.0 | 1,180.0 | 3.15× faster |
| 3D vector subtraction | existing row, tuple as right operand | 443.8 | 140.3 | 3.16× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 439.5 | 138.8 | 3.17× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 950.0 | 300.0 | 3.17× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,000.0 | 2,200.0 | 3.18× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,560.0 | 490.0 | 3.18× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,900.0 | 1,850.0 | 3.19× faster |
| 3D vector addition | existing row, tuple as left operand | 440.0 | 137.8 | 3.19× faster |
| 3D vector subtraction | existing row, tuple as left operand | 447.5 | 140.1 | 3.19× faster |
| 3D vector addition | existing row, tuple as right operand | 441.8 | 138.0 | 3.20× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 446.7 | 139.4 | 3.20× faster |
| Output reuse: right shift | 8 × 3, int64 | 450.0 | 140.0 | 3.21× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,890.0 | 4,320.0 | 3.22× faster |
| Arguments: std correction | 512 × 3, float64 | 13,935.0 | 4,320.0 | 3.23× faster |
| linalg.det | 32 × 32 | 6,315.2 | 1,957.7 | 3.23× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,945.0 | 1,220.0 | 3.23× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 417.3 | 128.9 | 3.24× faster |
| trace | 1 × 3 | 698.5 | 215.0 | 3.25× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,150.0 | 2,200.0 | 3.25× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 650.0 | 200.0 | 3.25× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,420.0 | 1,360.0 | 3.25× faster |
| operator.matmul | 1,024 elements | 938.5 | 288.0 | 3.26× faster |
| Output reuse: left shift | 8 × 3, int64 | 440.0 | 135.0 | 3.26× faster |
| diff | 1,024 elements | 1,539.0 | 472.0 | 3.26× faster |
| Arguments: std ddof | 512 × 3, float64 | 14,125.0 | 4,330.0 | 3.26× faster |
| determinant | 32 × 32 | 6,369.3 | 1,950.9 | 3.26× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 20,300.0 | 6,200.0 | 3.27× faster |
| count nonzero | 1,024 elements | 587.0 | 179.0 | 3.28× faster |
| Output reuse: hypot | 8 × 3, float64 | 460.0 | 140.0 | 3.29× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 445.8 | 135.6 | 3.29× faster |
| diff | 3 elements | 1,262.0 | 383.5 | 3.29× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,000.0 | 3.30× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,255.0 | 380.0 | 3.30× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,870.0 | 565.0 | 3.31× faster |
| cumprod | 1,024 elements | 4,248.9 | 1,277.0 | 3.33× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,000.0 | 1,200.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 450.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 450.0 | 3.33× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,000.0 | 2,100.0 | 3.33× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,000.0 | 1,800.0 | 3.33× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,000.0 | 6,000.0 | 3.33× faster |
| in-place bitwise or | 3 elements | 500.0 | 150.0 | 3.33× faster |
| random.uniform | 1,024 elements | 4,627.0 | 1,381.5 | 3.35× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 440.3 | 131.3 | 3.35× faster |
| Arguments: unique equal nan | 512 elements | 7,750.0 | 2,310.0 | 3.35× faster |
| positive | 1,024 elements | 633.4 | 188.3 | 3.36× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,750.0 | 520.0 | 3.37× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,350.0 | 400.0 | 3.38× faster |
| rollaxis | 1 × 3 | 510.0 | 150.5 | 3.39× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,400.0 | 1,000.0 | 3.40× faster |
| in-place mod | 1,024 elements | 1,700.0 | 500.0 | 3.40× faster |
| dot | 1,024 elements | 816.9 | 240.2 | 3.40× faster |
| rollaxis | 16 × 64 | 512.0 | 150.5 | 3.40× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,800.0 | 1,700.0 | 3.41× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 441.8 | 129.1 | 3.42× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 700.0 | 3.43× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,800.0 | 1,400.0 | 3.43× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,750.0 | 510.0 | 3.43× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,610.0 | 1,340.0 | 3.44× faster |
| stack | 1,024 elements | 1,810.4 | 524.5 | 3.45× faster |
| inner | 1,024 elements | 947.5 | 274.5 | 3.45× faster |
| identity | 32 × 32 | 1,329.0 | 385.0 | 3.45× faster |
| Output reuse: mean | 512 × 3, float64 | 5,265.0 | 1,525.0 | 3.45× faster |
| take | 3 elements | 618.0 | 179.0 | 3.45× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 13,300.0 | 3,850.0 | 3.45× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,600.0 | 750.0 | 3.47× faster |
| ravel multi index | 3 elements | 641.5 | 185.0 | 3.47× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,900.0 | 1,700.0 | 3.47× faster |
| integer operator.matmul | 3 elements, int64 | 472.5 | 135.9 | 3.48× faster |
| meshgrid | two 32-element vectors | 6,987.0 | 2,004.5 | 3.49× faster |
| Array protocol: iter | 3 int64 elements | 392.5 | 112.2 | 3.50× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 699.9 | 200.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 200.0 | 3.50× faster |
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
| in-place left shift | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| in-place right shift | 1,024 elements | 700.0 | 200.0 | 3.50× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,680.0 | 480.0 | 3.50× faster |
| broadcast arrays | 3 elements | 837.0 | 238.5 | 3.51× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 13,350.0 | 3,800.0 | 3.51× faster |
| sin | 1,024 elements | 4,098.5 | 1,163.2 | 3.52× faster |
| all | 1,024 elements | 1,546.4 | 438.1 | 3.53× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,200.0 | 2,600.0 | 3.54× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,200.0 | 2,600.0 | 3.54× faster |
| broadcast arrays | 1,024 elements | 839.5 | 237.0 | 3.54× faster |
| vecdot | 3 elements | 437.5 | 123.5 | 3.54× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,260.0 | 1,200.0 | 3.55× faster |
| moveaxis | 1 × 3 | 1,676.5 | 471.0 | 3.56× faster |
| Arguments: astype dtype | 512 × 3, float64 | 890.0 | 250.0 | 3.56× faster |
| integer divide | 3 elements, int64 | 573.2 | 160.0 | 3.58× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 860.0 | 240.0 | 3.58× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 860.0 | 240.0 | 3.58× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,400.0 | 2,900.0 | 3.59× faster |
| moveaxis | 16 × 64 | 1,690.5 | 471.0 | 3.59× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,115.0 | 1,980.0 | 3.59× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 900.0 | 250.0 | 3.60× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,724.0 | 5,475.5 | 3.60× faster |
| Output reuse: argmin | 8 × 3, float64 | 650.0 | 180.0 | 3.61× faster |
| Output reuse: argmax | 8 × 3, float64 | 650.0 | 180.0 | 3.61× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,120.0 | 310.0 | 3.61× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,450.0 | 400.0 | 3.62× faster |
| flatnonzero | 3 elements | 764.5 | 210.0 | 3.64× faster |
| Array protocol: iter | 1,024 int64 elements | 19,446.0 | 5,341.0 | 3.64× faster |
| identity | 2 × 2 | 1,036.5 | 283.5 | 3.66× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,280.0 | 350.0 | 3.66× faster |
| distance | 1,024 elements | 1,810.2 | 494.7 | 3.66× faster |
| arcsinh | 1,024 elements | 6,704.5 | 1,832.0 | 3.66× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 9,810.0 | 2,680.0 | 3.66× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,250.0 | 2,800.0 | 3.66× faster |
| where | 3 elements | 489.1 | 133.5 | 3.66× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,750.0 | 750.0 | 3.67× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,100.0 | 300.0 | 3.67× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 810.0 | 220.0 | 3.68× faster |
| Arguments: full like shape | 8 × 3, float64 | 810.0 | 220.0 | 3.68× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,950.0 | 800.0 | 3.69× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,950.0 | 800.0 | 3.69× faster |
| integer true divide | 3 elements, int64 | 590.6 | 160.0 | 3.69× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,800.0 | 1,300.0 | 3.69× faster |
| cross | 1,024 × 3 | 16,662.5 | 4,489.1 | 3.71× faster |
| squared length | 1,024 elements | 853.9 | 230.0 | 3.71× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,300.0 | 350.0 | 3.71× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,610.0 | 430.0 | 3.74× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,250.0 | 600.0 | 3.75× faster |
| in-place bitwise or | 1,024 elements | 750.0 | 200.0 | 3.75× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,290.0 | 610.0 | 3.75× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,535.0 | 1,470.0 | 3.77× faster |
| argmax | 1,024 elements | 1,192.5 | 316.5 | 3.77× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,810.0 | 480.0 | 3.77× faster |
| Arguments: ones like shape | 8 × 3, float64 | 830.0 | 220.0 | 3.77× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 900.0 | 3.78× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 900.0 | 3.78× faster |
| full like | 3 elements | 627.0 | 165.5 | 3.79× faster |
| Output reuse: stack | 8 × 3, float64 | 1,630.0 | 430.0 | 3.79× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,430.0 | 1,680.0 | 3.83× faster |
| full | 3 elements | 483.0 | 126.0 | 3.83× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,650.0 | 430.0 | 3.84× faster |
| degrees | 1,024 elements | 1,196.3 | 310.8 | 3.85× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 770.0 | 200.0 | 3.85× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,580.0 | 410.0 | 3.85× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,350.0 | 350.0 | 3.86× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,700.0 | 700.0 | 3.86× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,710.0 | 1,220.0 | 3.86× faster |
| rad2deg | 1,024 elements | 1,201.8 | 310.7 | 3.87× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,550.0 | 400.0 | 3.88× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 2,500.0 | 3.88× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 900.0 | 3.89× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 900.0 | 3.89× faster |
| interp.unordered | 3 elements | 642.0 | 164.5 | 3.90× faster |
| broadcast shapes | 1,024 elements | 808.0 | 207.0 | 3.90× faster |
| isposinf | 1,024 elements | 1,630.0 | 417.5 | 3.90× faster |
| Array protocol: repr | 1,024 int64 elements | 15,638.0 | 4,004.2 | 3.91× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,880.0 | 480.0 | 3.92× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,750.0 | 700.0 | 3.93× faster |
| integer operator.true divide | 3 elements, int64 | 554.0 | 141.0 | 3.93× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 590.0 | 150.0 | 3.93× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,150.0 | 800.0 | 3.94× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,340.0 | 340.0 | 3.94× faster |
| broadcast shapes | 3 elements | 814.5 | 206.5 | 3.94× faster |
| ptp | 1,024 elements | 1,568.0 | 397.0 | 3.95× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 9,900.0 | 2,500.0 | 3.96× faster |
| stack | 3 elements | 1,329.8 | 334.9 | 3.97× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,155.0 | 540.0 | 3.99× faster |
| searchsorted | 3 elements | 591.0 | 148.0 | 3.99× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 799.9 | 200.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 350.0 | 4.00× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,200.0 | 550.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 800.0 | 200.0 | 4.00× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 800.0 | 200.0 | 4.00× faster |
| unique: return index | 512 elements | 13,120.0 | 3,270.0 | 4.01× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,370.0 | 1,330.0 | 4.04× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,780.0 | 440.0 | 4.05× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,780.0 | 440.0 | 4.05× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,620.0 | 400.0 | 4.05× faster |
| operator.matmul | 3 elements | 487.5 | 120.0 | 4.06× faster |
| around | 1,024 elements | 877.0 | 215.5 | 4.07× faster |
| repeat | 3 elements | 574.0 | 141.0 | 4.07× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,100.0 | 270.0 | 4.07× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,650.0 | 650.0 | 4.08× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,460.0 | 1,330.0 | 4.11× faster |
| sin out | 512 elements | 2,720.0 | 660.0 | 4.12× faster |
| Arguments: take wrap | 512 × 3, float64 | 4,750.0 | 1,150.0 | 4.13× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,150.0 | 520.0 | 4.13× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| Array method: mean | 1,024 elements | 1,558.0 | 376.0 | 4.14× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,500.0 | 600.0 | 4.17× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 13,750.0 | 3,300.0 | 4.17× faster |
| Array method: sum | 3 elements | 375.0 | 89.9 | 4.17× faster |
| cumsum | 1,024 elements | 4,230.5 | 1,010.5 | 4.19× faster |
| interp | 3 elements | 656.0 | 156.5 | 4.19× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 500.0 | 4.20× faster |
| hypot | 1,024 elements | 3,038.4 | 721.0 | 4.21× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,950.0 | 700.0 | 4.21× faster |
| Array method: all | 3 elements | 633.6 | 150.0 | 4.22× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 400.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,700.0 | 400.0 | 4.25× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 400.0 | 4.25× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,700.0 | 400.0 | 4.25× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,700.0 | 400.0 | 4.25× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,550.0 | 600.0 | 4.25× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,220.0 | 520.0 | 4.27× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 350.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,000.0 | 699.9 | 4.29× faster |
| Array protocol: contains | 1,024 int64 elements | 1,119.6 | 259.8 | 4.31× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,330.0 | 770.0 | 4.32× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,300.0 | 300.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,300.0 | 300.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,300.0 | 300.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,300.0 | 300.0 | 4.33× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,600.0 | 600.0 | 4.33× faster |
| ix  | 1,024 elements | 1,496.1 | 343.6 | 4.35× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 13,500.0 | 3,100.0 | 4.35× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,050.0 | 700.0 | 4.36× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,355.0 | 770.0 | 4.36× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,050.0 | 699.9 | 4.36× faster |
| hstack | 1,024 elements | 1,416.5 | 325.0 | 4.36× faster |
| log10 | 1,024 elements | 4,703.0 | 1,077.0 | 4.37× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,750.0 | 400.0 | 4.38× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| expand dims | 1,024 elements | 1,018.5 | 232.5 | 4.38× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| Output reuse: log10 | 512 × 3, float64 | 6,830.0 | 1,540.0 | 4.44× faster |
| 2D vector cross product | pre-existing rows | 313.9 | 70.7 | 4.44× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 31,005.0 | 6,940.0 | 4.47× faster |
| expand dims | 3 elements | 1,039.0 | 232.0 | 4.48× faster |
| round | 1,024 elements | 836.9 | 186.6 | 4.48× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 400.0 | 4.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,800.0 | 400.0 | 4.50× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,210.0 | 490.0 | 4.51× faster |
| broadcast to | 3 elements | 1,505.5 | 333.0 | 4.52× faster |
| broadcast to | 1,024 elements | 1,507.0 | 333.0 | 4.53× faster |
| ix  | 3 elements | 1,502.5 | 331.7 | 4.53× faster |
| nansum | 1,024 elements, finite/NaN | 4,371.5 | 958.0 | 4.56× faster |
| argmax | 3 elements | 662.5 | 145.0 | 4.57× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,600.0 | 350.0 | 4.57× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 31,465.0 | 6,870.0 | 4.58× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,520.0 | 330.0 | 4.61× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,430.0 | 310.0 | 4.61× faster |
| Array method: any | 1,024 elements | 1,222.5 | 264.0 | 4.63× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,560.0 | 550.0 | 4.65× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,560.0 | 550.0 | 4.65× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,920.0 | 2,130.0 | 4.66× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,540.0 | 330.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,940.0 | 2,130.0 | 4.67× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 27,850.0 | 5,960.0 | 4.67× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,450.0 | 310.0 | 4.68× faster |
| argmin | 3 elements | 667.0 | 142.5 | 4.68× faster |
| interp.unordered | 1,024 elements | 50,103.0 | 10,677.0 | 4.69× faster |
| std | 1,024 elements | 5,817.5 | 1,238.5 | 4.70× faster |
| ravel multi index | 1,024 elements | 3,673.0 | 781.0 | 4.70× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,885.0 | 610.0 | 4.73× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,900.0 | 400.0 | 4.75× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,900.0 | 400.0 | 4.75× faster |
| fabs | 1,024 elements | 1,530.5 | 321.5 | 4.76× faster |
| around | 3 elements | 661.0 | 137.5 | 4.81× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,550.0 | 5,895.0 | 4.84× faster |
| split | 3 elements | 3,674.5 | 758.0 | 4.85× faster |
| split | 1,024 elements | 4,257.0 | 876.0 | 4.86× faster |
| argsort | 3 elements, non-monotonic | 768.5 | 158.0 | 4.86× faster |
| array split | 3 elements | 3,227.0 | 662.5 | 4.87× faster |
| array split | 1,024 elements | 3,891.0 | 798.0 | 4.88× faster |
| inner | 3 elements | 518.5 | 106.0 | 4.89× faster |
| Output reuse: amin | 8 × 3, float64 | 1,275.0 | 260.0 | 4.90× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,400.0 | 1,100.0 | 4.91× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,400.0 | 1,100.0 | 4.91× faster |
| nonzero | 1,024 elements | 2,952.5 | 598.5 | 4.93× faster |
| Output reuse: stack | 512 × 3, float64 | 4,490.0 | 910.0 | 4.93× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,170.0 | 5,040.0 | 4.99× faster |
| zeros like | 1,024 elements | 854.9 | 171.1 | 5.00× faster |
| amin | 1,024 elements | 968.4 | 193.7 | 5.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 600.0 | 5.00× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,500.0 | 500.0 | 5.00× faster |
| in-place mod | 3 elements | 500.0 | 100.0 | 5.00× faster |
| in-place bitwise xor | 3 elements | 500.0 | 100.0 | 5.00× faster |
| meshgrid | two 3-element vectors | 6,350.0 | 1,269.0 | 5.00× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,215.0 | 5,030.0 | 5.01× faster |
| amax | 1,024 elements | 968.4 | 193.0 | 5.02× faster |
| Output reuse: amax | 8 × 3, float64 | 1,280.0 | 255.0 | 5.02× faster |
| sum | 1,024 elements | 1,102.5 | 217.5 | 5.07× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,680.0 | 330.0 | 5.09× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,300.0 | 450.0 | 5.11× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,380.0 | 465.0 | 5.12× faster |
| flatnonzero | 1,024 elements | 3,353.5 | 653.0 | 5.14× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,900.0 | 2,700.0 | 5.15× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 13,900.0 | 2,700.0 | 5.15× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,900.0 | 2,700.0 | 5.15× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,900.0 | 2,700.0 | 5.15× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,860.0 | 360.0 | 5.17× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,870.0 | 555.0 | 5.17× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,785.0 | 4,985.0 | 5.17× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 25,845.0 | 4,980.0 | 5.19× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,505.0 | 1,060.0 | 5.19× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| zeros like: dtype=bool | 8 elements | 730.0 | 140.0 | 5.21× faster |
| Array method: mean | 3 elements | 1,324.5 | 254.0 | 5.21× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 14,100.0 | 2,700.0 | 5.22× faster |
| zeros like: dtype=int | 512 elements | 890.0 | 170.0 | 5.24× faster |
| zeros like: dtype=float | 512 elements | 890.0 | 170.0 | 5.24× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,535.0 | 5,060.0 | 5.24× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,100.0 | 400.0 | 5.25× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,150.0 | 600.0 | 5.25× faster |
| Output reuse: prod | 512 × 3, float64 | 5,620.0 | 1,070.0 | 5.25× faster |
| zeros like: dtype=int | 8 elements | 740.0 | 140.0 | 5.29× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,300.0 | 1,000.0 | 5.30× faster |
| array | 1,024 elements | 21,002.5 | 3,945.4 | 5.32× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,510.0 | 845.0 | 5.34× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 26,895.0 | 5,030.0 | 5.35× faster |
| 3D vector dot product | pre-existing rows | 385.2 | 71.8 | 5.36× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,500.0 | 2,700.0 | 5.37× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,150.0 | 400.0 | 5.38× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 14,000.0 | 2,600.0 | 5.38× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,040.0 | 5,010.0 | 5.40× faster |
| dot | 3 elements | 387.0 | 71.7 | 5.40× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,250.0 | 415.0 | 5.42× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,140.0 | 5,000.0 | 5.43× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 14,400.0 | 2,650.0 | 5.43× faster |
| interp | 1,024 elements | 4,788.0 | 880.5 | 5.44× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,230.0 | 410.0 | 5.44× faster |
| 2D vector dot product | pre-existing rows | 384.6 | 70.7 | 5.44× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,000.0 | 1,100.0 | 5.45× faster |
| Output reuse: logical and | 8 × 3, float64 | 930.0 | 170.0 | 5.47× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 14,500.0 | 2,650.0 | 5.47× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,500.0 | 1,000.0 | 5.50× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,200.0 | 400.0 | 5.50× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,750.0 | 500.0 | 5.50× faster |
| Output reuse: radians | 512 × 3, float64 | 1,650.0 | 300.0 | 5.50× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,350.1 | 2,600.0 | 5.52× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,400.0 | 2,600.0 | 5.54× faster |
| argwhere | 1,024 elements | 3,969.4 | 711.1 | 5.58× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,400.0 | 250.0 | 5.60× faster |
| bincount | 1,024 elements | 1,534.5 | 274.0 | 5.60× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,310.0 | 590.0 | 5.61× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,590.0 | 460.0 | 5.63× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,070.0 | 190.0 | 5.63× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 550.0 | 5.64× faster |
| round | 3 elements | 606.6 | 107.5 | 5.64× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 14,700.0 | 2,600.0 | 5.65× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 900.0 | 5.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,400.0 | 600.0 | 5.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,400.0 | 600.0 | 5.67× faster |
| zeros like: dtype=bool | 512 elements | 800.0 | 140.0 | 5.71× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,150.0 | 900.0 | 5.72× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,030.0 | 180.0 | 5.72× faster |
| deg2rad | 1,024 elements | 1,200.2 | 209.4 | 5.73× faster |
| radians | 1,024 elements | 1,200.9 | 209.4 | 5.73× faster |
| Output reuse: logical xor | 8 × 3, float64 | 920.0 | 160.0 | 5.75× faster |
| zeros like: dtype=float | 8 elements | 750.0 | 130.0 | 5.77× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,200.0 | 900.0 | 5.78× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 550.0 | 5.82× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 550.0 | 5.82× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,500.0 | 600.0 | 5.83× faster |
| argmin | 1,024 elements | 1,187.0 | 203.0 | 5.85× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,515.0 | 430.0 | 5.85× faster |
| ones like | 3 elements | 755.5 | 129.0 | 5.86× faster |
| Output reuse: logical or | 8 × 3, float64 | 940.0 | 160.0 | 5.88× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,300.0 | 900.0 | 5.89× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,300.0 | 220.0 | 5.91× faster |
| ones | 3 elements | 529.7 | 89.6 | 5.91× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,800.0 | 300.0 | 6.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 300.0 | 6.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| Output reuse: prod | 8 × 3, float64 | 1,140.0 | 190.0 | 6.00× faster |
| searchsorted | 1,024 elements | 9,604.0 | 1,587.5 | 6.05× faster |
| Output reuse: sum | 8 × 3, float64 | 1,190.0 | 195.0 | 6.10× faster |
| unique: return index, return counts, return inverse | 512 elements | 21,025.0 | 3,440.0 | 6.11× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,200.0 | 850.0 | 6.12× faster |
| random.uniform | 3 elements | 1,082.5 | 175.5 | 6.17× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| unique: return index | 8 elements | 2,730.0 | 440.0 | 6.20× faster |
| Arguments: interp period | 8 elements | 5,850.0 | 940.0 | 6.22× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,500.0 | 400.0 | 6.25× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,500.0 | 400.0 | 6.25× faster |
| diagflat | 32 elements | 2,566.5 | 410.5 | 6.25× faster |
| Arguments: unique options | 512 elements | 20,620.0 | 3,280.0 | 6.29× faster |
| ptp | 3 elements | 1,356.0 | 214.5 | 6.32× faster |
| random.randint | 1,024 elements | 8,160.5 | 1,283.5 | 6.36× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,710.0 | 425.0 | 6.38× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,470.0 | 230.0 | 6.39× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| cumsum | 3 elements | 881.0 | 137.0 | 6.43× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,810.0 | 280.0 | 6.46× faster |
| prod | 3 elements | 889.0 | 137.5 | 6.47× faster |
| mean | 1,024 elements | 1,788.5 | 276.0 | 6.48× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 500.0 | 6.60× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 500.0 | 6.60× faster |
| outer | 3 elements | 1,216.0 | 182.0 | 6.68× faster |
| Output reuse: take | 8 × 3, float64 | 1,010.0 | 150.0 | 6.73× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 400.0 | 6.75× faster |
| isneginf | 3 elements | 851.0 | 126.0 | 6.75× faster |
| linspace: dtype=int64 | 8 samples | 3,180.0 | 470.0 | 6.77× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,015.0 | 150.0 | 6.77× faster |
| hstack | 3 elements | 964.9 | 141.5 | 6.82× faster |
| tile | 1,024 elements | 2,186.5 | 319.5 | 6.84× faster |
| squared length | 3 elements | 423.7 | 61.9 | 6.84× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,890.0 | 420.0 | 6.88× faster |
| zeros like | 3 elements | 671.6 | 96.9 | 6.93× faster |
| 3D vector squared length | pre-existing rows | 429.3 | 61.9 | 6.94× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 13,728.0 | 1,975.0 | 6.95× faster |
| Arguments: index memoryview | 8 × 3, float64 | 975.0 | 140.0 | 6.96× faster |
| 2D vector squared length | pre-existing rows | 422.3 | 60.5 | 6.98× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,400.0 | 200.0 | 7.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| clip | 3 elements | 1,201.3 | 171.3 | 7.01× faster |
| any | 3 elements | 1,173.5 | 166.5 | 7.05× faster |
| Output reuse: all | 8 × 3, float64 | 1,200.0 | 170.0 | 7.06× faster |
| interp.periodic | 3 elements | 5,657.5 | 798.5 | 7.09× faster |
| Output reuse: isneginf | 8 × 3, float64 | 855.0 | 120.0 | 7.12× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,580.0 | 360.0 | 7.17× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,220.0 | 170.0 | 7.18× faster |
| Output reuse: any | 8 × 3, float64 | 1,220.0 | 170.0 | 7.18× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,100.0 | 700.0 | 7.29× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,550.0 | 350.0 | 7.29× faster |
| diagflat | 3 elements | 2,266.5 | 310.0 | 7.31× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,700.0 | 1,600.0 | 7.31× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 500.0 | 7.40× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,110.0 | 150.0 | 7.40× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,450.0 | 1,670.0 | 7.46× faster |
| linspace: dtype=float64 | 8 samples | 2,760.0 | 370.0 | 7.46× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,730.0 | 1,700.0 | 7.49× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,445.0 | 1,660.0 | 7.50× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 200.0 | 7.50× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 200.0 | 7.50× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,250.0 | 700.0 | 7.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 200.0 | 7.50× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,200.0 | 160.0 | 7.50× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,280.0 | 170.0 | 7.53× faster |
| cumprod | 3 elements | 817.6 | 106.0 | 7.71× faster |
| indices | 2 × 2 | 1,539.5 | 198.5 | 7.76× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,630.0 | 210.0 | 7.76× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,500.0 | 450.0 | 7.78× faster |
| amax | 3 elements | 845.3 | 107.5 | 7.86× faster |
| amin | 3 elements | 842.0 | 106.6 | 7.90× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,000.0 | 1,500.0 | 8.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,600.0 | 200.0 | 8.00× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,050.0 | 130.0 | 8.08× faster |
| linspace: dtype=bool | 8 samples | 2,970.0 | 360.0 | 8.25× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,750.0 | 210.0 | 8.33× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,100.0 | 250.0 | 8.40× faster |
| isposinf | 3 elements | 1,074.5 | 127.5 | 8.43× faster |
| Output reuse: take | 512 × 3, float64 | 3,450.0 | 405.0 | 8.52× faster |
| sum | 3 elements | 874.9 | 101.4 | 8.63× faster |
| 3D vector squared distance | pre-existing rows | 663.8 | 76.6 | 8.67× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 300.0 | 8.67× faster |
| squared distance | 3 elements | 666.9 | 76.6 | 8.71× faster |
| roll | 1,024 elements | 3,853.0 | 442.5 | 8.71× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,750.0 | 200.0 | 8.75× faster |
| linspace: endpoint=False | 8 samples | 2,380.0 | 270.0 | 8.81× faster |
| linspace: retstep=True | 8 samples | 2,570.0 | 290.0 | 8.86× faster |
| linspace | 1,024 elements | 3,144.2 | 354.0 | 8.88× faster |
| 2D vector squared distance | pre-existing rows | 669.0 | 73.8 | 9.07× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,400.0 | 700.0 | 9.14× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,200.0 | 240.0 | 9.17× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,200.0 | 240.0 | 9.17× faster |
| 2D vector distance | pre-existing rows | 1,071.8 | 116.7 | 9.18× faster |
| Output reuse: any | 512 × 3, float64 | 4,320.0 | 470.0 | 9.19× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,310.0 | 360.0 | 9.19× faster |
| 3D vector distance | pre-existing rows | 1,082.2 | 117.5 | 9.21× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,700.0 | 400.0 | 9.25× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,500.0 | 700.0 | 9.29× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,550.0 | 700.0 | 9.36× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,890.0 | 840.0 | 9.39× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,600.0 | 700.0 | 9.43× faster |
| distance | 3 elements | 1,088.9 | 115.3 | 9.44× faster |
| nansum | 3 elements, finite/NaN | 2,228.0 | 233.0 | 9.56× faster |
| any | 1,024 elements | 1,616.5 | 166.5 | 9.71× faster |
| Output reuse: all | 512 × 3, float64 | 4,610.0 | 470.0 | 9.81× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 700.0 | 9.86× faster |
| linalg.norm | 3 elements | 772.8 | 78.4 | 9.86× faster |
| 3D vector length (norm) | pre-existing rows | 774.3 | 78.5 | 9.86× faster |
| mean | 3 elements | 1,567.0 | 158.5 | 9.89× faster |
| all | 3 elements | 1,064.6 | 106.5 | 10.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 250.0 | 10.00× faster |
| 2D vector length (norm) | pre-existing rows | 773.1 | 76.9 | 10.05× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,720.0 | 170.0 | 10.12× faster |
| determinant | 3 × 3 | 1,388.9 | 136.0 | 10.21× faster |
| linalg.det | 3 × 3 | 1,403.6 | 136.2 | 10.31× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,855.0 | 180.0 | 10.31× faster |
| random.randint | 3 elements | 2,388.0 | 231.5 | 10.32× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 13,345.0 | 1,290.0 | 10.34× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,530.0 | 140.0 | 10.93× faster |
| Output reuse: mean | 8 × 3, float64 | 2,220.0 | 200.0 | 11.10× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,850.0 | 600.0 | 11.42× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,900.0 | 600.0 | 11.50× faster |
| tile | 3 elements | 1,664.0 | 143.5 | 11.60× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,915.0 | 160.0 | 11.97× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,200.0 | 600.0 | 12.00× faster |
| unique: return counts | 8 elements | 4,800.0 | 390.0 | 12.31× faster |
| Output reuse: var | 8 × 3, float64 | 5,225.0 | 420.0 | 12.44× faster |
| mean method: out | 512 × 4 × 3, float64 | 26,610.0 | 2,130.0 | 12.49× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 26,645.0 | 2,120.0 | 12.57× faster |
| normalize | 3 elements | 1,204.7 | 93.8 | 12.84× faster |
| argwhere | 3 elements | 1,344.9 | 104.6 | 12.86× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,450.0 | 500.0 | 12.90× faster |
| mean function: out | 512 × 4 × 3, float64 | 26,970.0 | 2,090.0 | 12.90× faster |
| nanmin | 3 elements, finite/NaN | 1,625.0 | 125.5 | 12.95× faster |
| nanmax | 3 elements, finite/NaN | 1,611.5 | 123.5 | 13.05× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,065.0 | 2,070.0 | 13.07× faster |
| Output reuse: std | 8 × 3, float64 | 5,510.0 | 420.0 | 13.12× faster |
| roll | 3 elements | 3,545.0 | 269.0 | 13.18× faster |
| 3D vector normalization | pre-existing rows | 1,230.2 | 93.3 | 13.19× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,600.0 | 500.0 | 13.20× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,600.0 | 500.0 | 13.20× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,600.1 | 500.0 | 13.20× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,300.0 | 400.0 | 13.25× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,650.0 | 500.0 | 13.30× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,670.0 | 200.0 | 13.35× faster |
| 2D vector normalization | pre-existing rows | 1,223.2 | 90.7 | 13.49× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,400.0 | 400.0 | 13.50× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,800.0 | 500.0 | 13.60× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,320.0 | 610.0 | 13.64× faster |
| linspace | 3 elements | 2,423.5 | 175.1 | 13.84× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,230.0 | 520.0 | 13.90× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,000.0 | 500.0 | 14.00× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,000.0 | 500.0 | 14.00× faster |
| Array protocol: contains | 3 int64 elements | 874.7 | 60.5 | 14.46× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,850.0 | 400.0 | 14.62× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,950.0 | 400.0 | 14.88× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,620.0 | 1,990.0 | 14.88× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,490.0 | 165.0 | 15.09× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,050.0 | 400.0 | 15.12× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,050.0 | 400.0 | 15.12× faster |
| Arguments: unique equal nan | 8 elements | 4,700.0 | 310.0 | 15.16× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,100.0 | 400.0 | 15.25× faster |
| random.seed | seed value | 1,424.0 | 93.0 | 15.31× faster |
| sum method: out | 512 × 4 × 3, float64 | 24,850.0 | 1,620.0 | 15.34× faster |
| Arguments: unique options | 8 elements | 8,225.0 | 530.0 | 15.52× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,075.0 | 1,610.0 | 15.57× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,285.0 | 1,940.0 | 15.61× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,450.0 | 400.0 | 16.12× faster |
| sum function: out | 512 × 4 × 3, float64 | 25,495.0 | 1,560.0 | 16.34× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 25,700.0 | 1,560.0 | 16.47× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,200.0 | 1,990.0 | 16.68× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,470.0 | 320.0 | 17.09× faster |
| Arguments: var correction | 8 × 3, float64 | 5,310.0 | 310.0 | 17.13× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 33,590.0 | 1,945.0 | 17.27× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,280.0 | 300.0 | 17.60× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,710.0 | 310.0 | 18.42× faster |
| Arguments: std correction | 8 × 3, float64 | 5,630.0 | 300.0 | 18.77× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,620.0 | 290.0 | 19.38× faster |
| Output reuse: ptp | 512 × 3, float64 | 18,050.0 | 830.0 | 21.75× faster |
| std | 3 elements | 4,889.0 | 210.0 | 23.28× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 17,130.0 | 690.0 | 24.83× faster |
| isclose | 3 elements | 8,066.5 | 276.0 | 29.23× faster |
| unique | 3 elements | 6,100.0 | 194.2 | 31.41× faster |
| unique: axis=0, return index | 8 × 2 | 14,035.0 | 410.0 | 34.23× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 19,590.0 | 570.0 | 34.37× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 187,925.0 | 5,270.0 | 35.66× faster |
| unique: axis=0, return counts | 512 × 2 | 136,330.0 | 3,815.0 | 35.74× faster |
| unique: axis=0, return counts | 8 × 2 | 15,885.0 | 440.0 | 36.10× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 153,755.0 | 3,785.0 | 40.62× faster |
| unique: axis=0, return index | 512 × 2 | 145,980.0 | 3,470.0 | 42.07× faster |
| allclose | 3 elements | 9,176.5 | 179.0 | 51.27× faster |
| cross | 3 elements | 9,760.0 | 97.8 | 99.80× faster |
| 3D vector cross product | pre-existing rows | 9,754.5 | 97.3 | 100.25× faster |
| Array protocol: repr | 3 int64 elements | 11,163.0 | 87.2 | 128.02× faster |
| coplanar | 4 points | 12,189.5 | 66.0 | 184.69× faster |
| coplanar | 1,024 points | 743,811.0 | 987.5 | 753.23× faster |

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

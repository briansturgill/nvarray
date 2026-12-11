# nvarray full benchmark (arm64, windows)

**2026-12-11 12:19 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1989/1997**
Median nvarray vs NumPy: **2.45× faster** · Average nvarray vs NumPy: **4.11× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| asarray **NumPy wins** | 3 elements | 78.0 | 84.0 | 1.08× slower |
| asarray **NumPy wins** | 1,024 elements | 78.0 | 84.0 | 1.08× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 78.5 | 82.0 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 78.5 | 82.0 | 1.04× slower |
| Output reuse: invert **NumPy wins** | 512 × 3, int64 | 470.0 | 490.0 | 1.04× slower |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,100.0 | 2,100.0 | same speed |
| Arguments: array copy | 8 × 3, float64 | 110.0 | 110.0 | same speed |
| Arguments: array copy | 512 × 3, float64 | 100.0 | 100.0 | same speed |
| Array protocol: len | 3 int64 elements | 51.1 | 50.7 | 1.01× faster |
| Array protocol: len | 1,024 int64 elements | 51.3 | 50.8 | 1.01× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 55,676.5 | 53,509.0 | 1.04× faster |
| Array method: tolist | 3 elements | 106.7 | 102.3 | 1.04× faster |
| Arguments: asarray copy | 512 × 3, float64 | 105.0 | 100.0 | 1.05× faster |
| fabs | 3 elements | 286.5 | 269.0 | 1.07× faster |
| Array method: tobytes | 1,024 elements | 209.1 | 194.3 | 1.08× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 1,100.0 | 1.09× faster |
| Output reuse: isnan | 512 × 3, float64 | 440.0 | 400.0 | 1.10× faster |
| Output reuse: isinf | 512 × 3, float64 | 440.0 | 400.0 | 1.10× faster |
| Array protocol: reversed | 3 int64 elements | 214.3 | 194.1 | 1.10× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 53,576.0 | 48,267.5 | 1.11× faster |
| Array method: tobytes | 3 elements | 85.7 | 76.2 | 1.12× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,800.0 | 1.17× faster |
| Arguments: asarray copy | 8 × 3, float64 | 105.0 | 90.0 | 1.17× faster |
| Array method: tolist | 1,024 elements | 12,243.0 | 10,489.5 | 1.17× faster |
| Array method: tolist.rows | 3 × 3 float64 | 160.5 | 137.5 | 1.17× faster |
| Array method: transpose | 1,024 elements | 170.0 | 144.0 | 1.18× faster |
| ceil | 1,024 elements | 439.9 | 372.4 | 1.18× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,250.0 | 1,900.0 | 1.18× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 127.0 | 106.0 | 1.20× faster |
| Array method: transpose | 3 elements | 172.0 | 143.5 | 1.20× faster |
| integer add | 1,024 elements, int64 | 499.6 | 415.4 | 1.20× faster |
| hypot | 1,024 elements | 3,052.9 | 2,530.6 | 1.21× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,540.0 | 3,760.0 | 1.21× faster |
| integer minimum | 1,024 elements, int64 | 552.5 | 457.1 | 1.21× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,900.0 | 1.21× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,900.0 | 1.21× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 4,000.0 | 3,300.0 | 1.21× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 4,000.0 | 3,300.0 | 1.21× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,900.0 | 10,600.0 | 1.22× faster |
| Output reuse: right shift | 512 × 3, int64 | 720.0 | 590.0 | 1.22× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,360.0 | 2,750.0 | 1.22× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 2,700.0 | 1.22× faster |
| Arguments: astype copy | 8 × 3, float64 | 110.0 | 90.0 | 1.22× faster |
| invert | 1,024 elements | 435.4 | 355.3 | 1.23× faster |
| integer maximum | 1,024 elements, int64 | 537.3 | 435.4 | 1.23× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,100.0 | 1,700.0 | 1.24× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,461.2 | 1,176.7 | 1.24× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,523.8 | 1,224.7 | 1.24× faster |
| Array method: ravel | 1,024 elements | 98.4 | 78.7 | 1.25× faster |
| true divide | 1,024 elements | 496.4 | 396.4 | 1.25× faster |
| integer mod | 1,024 elements, int64 | 1,489.4 | 1,179.3 | 1.26× faster |
| integer remainder | 1,024 elements, int64 | 1,491.2 | 1,179.3 | 1.26× faster |
| Output reuse: left shift | 512 × 3, int64 | 760.0 | 600.0 | 1.27× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 13,200.0 | 10,400.0 | 1.27× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 1,100.0 | 1.27× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,550.0 | 2,000.0 | 1.27× faster |
| pow | 3 elements | 283.1 | 222.0 | 1.28× faster |
| bitwise not | 1,024 elements | 433.2 | 337.6 | 1.28× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,325.0 | 2,590.0 | 1.28× faster |
| integer absolute | 1,024 elements, int64 | 433.7 | 336.6 | 1.29× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,450.0 | 1,900.0 | 1.29× faster |
| Array method: prod | 1,024 elements | 1,743.5 | 1,346.5 | 1.29× faster |
| right shift | 1,024 elements | 569.0 | 439.3 | 1.30× faster |
| var | 3 elements | 4,871.5 | 3,749.5 | 1.30× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,537.1 | 1,181.3 | 1.30× faster |
| Output reuse: floor | 512 × 3, float64 | 470.0 | 360.0 | 1.31× faster |
| isnan | 1,024 elements | 455.0 | 348.0 | 1.31× faster |
| integer abs | 1,024 elements, int64 | 439.0 | 335.6 | 1.31× faster |
| integer negative | 1,024 elements, int64 | 445.1 | 340.0 | 1.31× faster |
| zeros | 1,024 elements | 246.3 | 188.1 | 1.31× faster |
| Array method: ravel | 3 elements | 98.3 | 74.8 | 1.31× faster |
| unique: return counts | 512 elements | 7,420.0 | 5,645.0 | 1.31× faster |
| power | 3 elements | 286.0 | 217.2 | 1.32× faster |
| fromiter | 1,024 elements | 13,782.0 | 10,460.0 | 1.32× faster |
| bitwise invert | 1,024 elements | 446.0 | 338.3 | 1.32× faster |
| integer operator.invert | 1,024 elements, int64 | 459.1 | 347.8 | 1.32× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,250.0 | 1,700.0 | 1.32× faster |
| Arguments: fromiter count | 512 Python integers | 7,135.0 | 5,385.0 | 1.32× faster |
| integer divmod | 1,024 elements, int64 | 1,935.2 | 1,458.9 | 1.33× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,990.0 | 4,515.0 | 1.33× faster |
| divide | 1,024 elements | 498.9 | 375.9 | 1.33× faster |
| bincount | 1,024 elements | 1,559.0 | 1,173.0 | 1.33× faster |
| integer operator.negative | 1,024 elements, int64 | 444.6 | 333.8 | 1.33× faster |
| integer operator.add | 1,024 elements, int64 | 521.7 | 391.6 | 1.33× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,010.0 | 4,510.0 | 1.33× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 400.0 | 300.0 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 400.0 | 300.0 | 1.33× faster |
| Arguments: astype copy | 512 × 3, float64 | 120.0 | 90.0 | 1.33× faster |
| nvarray | 3 elements | 135.3 | 100.8 | 1.34× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 2,000.0 | 1.35× faster |
| operator.left shift | 1,024 elements | 539.5 | 399.5 | 1.35× faster |
| nvarray | 1,024 elements | 246.1 | 181.7 | 1.35× faster |
| Output reuse: logical not | 512 × 3, float64 | 835.0 | 615.0 | 1.36× faster |
| minimum | 1,024 elements | 505.9 | 372.4 | 1.36× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 48,747.0 | 35,862.5 | 1.36× faster |
| add | 3 elements | 266.1 | 195.1 | 1.36× faster |
| subtract | 3 elements | 266.3 | 194.5 | 1.37× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,700.0 | 2,700.0 | 1.37× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 330.0 | 240.0 | 1.38× faster |
| Array method: reshape | 1,024 elements | 146.6 | 106.4 | 1.38× faster |
| isinf | 1,024 elements | 462.5 | 335.0 | 1.38× faster |
| integer floor divide | 1,024 elements, int64 | 1,417.4 | 1,026.4 | 1.38× faster |
| float64 | scalar 3 | 110.0 | 79.5 | 1.38× faster |
| operator.right shift | 1,024 elements | 565.0 | 406.8 | 1.39× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 2,300.0 | 1.39× faster |
| float64 | scalar 1,024 | 110.0 | 79.0 | 1.39× faster |
| integer operator.absolute | 1,024 elements, int64 | 455.2 | 326.9 | 1.39× faster |
| Output reuse: degrees | 8 × 3, float64 | 280.0 | 200.0 | 1.40× faster |
| Output reuse: sign | 512 × 3, float64 | 1,050.0 | 750.0 | 1.40× faster |
| remainder | 3 elements | 287.7 | 205.0 | 1.40× faster |
| left shift | 1,024 elements | 550.2 | 391.5 | 1.41× faster |
| Output reuse: sqrt | 512 × 3, float64 | 830.0 | 590.0 | 1.41× faster |
| interp.periodic | 1,024 elements | 28,040.5 | 19,892.5 | 1.41× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,400.0 | 1,700.0 | 1.41× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 1,700.0 | 1.41× faster |
| Arguments: bincount weights | 512 elements | 1,075.0 | 760.0 | 1.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,700.0 | 1,200.0 | 1.42× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,700.0 | 1,200.0 | 1.42× faster |
| operator.divmod | 1,024 elements | 2,087.4 | 1,472.6 | 1.42× faster |
| concatenate | 3 elements | 448.5 | 316.0 | 1.42× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,700.0 | 2,600.0 | 1.42× faster |
| Output reuse: trunc | 512 × 3, float64 | 470.0 | 330.0 | 1.42× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,444.2 | 1,013.5 | 1.42× faster |
| iterable | 3 elements | 112.0 | 78.5 | 1.43× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 2,100.0 | 1.43× faster |
| Arguments: empty like shape | 8 × 3, float64 | 300.0 | 210.0 | 1.43× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,300.0 | 2,300.0 | 1.43× faster |
| operator.floordiv | 1,024 elements | 1,520.2 | 1,057.9 | 1.44× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,300.0 | 1,600.0 | 1.44× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,300.0 | 1,600.0 | 1.44× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,500.0 | 1.44× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,500.0 | 1.44× faster |
| integer not equal | 1,024 elements, int64 | 502.3 | 348.4 | 1.44× faster |
| multiply | 3 elements | 280.2 | 194.2 | 1.44× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,600.0 | 1,800.0 | 1.44× faster |
| Arguments: fromiter count | 8 Python integers | 520.0 | 360.0 | 1.44× faster |
| Output reuse: stack | 512 × 3, float64 | 4,530.0 | 3,130.0 | 1.45× faster |
| where(condition): 1d | 8 elements | 290.0 | 200.0 | 1.45× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,740.0 | 10,820.0 | 1.45× faster |
| fmin | 1,024 elements | 537.0 | 368.5 | 1.46× faster |
| iterable | 1,024 elements | 114.0 | 78.0 | 1.46× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,850.0 | 10,835.0 | 1.46× faster |
| zeros | 3 elements | 135.9 | 92.9 | 1.46× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,050.0 | 1,400.0 | 1.46× faster |
| mod | 3 elements | 301.5 | 205.5 | 1.47× faster |
| frombuffer | 1,024 elements | 168.0 | 114.5 | 1.47× faster |
| fmax | 1,024 elements | 540.5 | 368.0 | 1.47× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,500.0 | 1,700.0 | 1.47× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,500.0 | 1,700.0 | 1.47× faster |
| empty | 1,024 elements | 158.1 | 107.2 | 1.47× faster |
| Output reuse: divmod | 8 × 3, float64 | 930.0 | 630.0 | 1.48× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,400.0 | 2,300.0 | 1.48× faster |
| empty | 3 elements | 133.8 | 90.1 | 1.49× faster |
| maximum | 1,024 elements | 528.9 | 355.4 | 1.49× faster |
| fmin.different | 1,024 elements | 509.0 | 341.5 | 1.49× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 16,145.0 | 10,820.0 | 1.49× faster |
| frombuffer | 3 elements | 169.0 | 113.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 2,200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 300.0 | 200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 300.0 | 200.0 | 1.50× faster |
| in-place power | 3 elements | 300.0 | 200.0 | 1.50× faster |
| Output reuse: square | 8 × 3, float64 | 255.0 | 170.0 | 1.50× faster |
| Output reuse: logical not | 8 × 3, float64 | 270.0 | 180.0 | 1.50× faster |
| Output reuse: square | 512 × 3, float64 | 450.0 | 300.0 | 1.50× faster |
| frombuffer.writable | 1,024 elements | 175.5 | 116.5 | 1.51× faster |
| frombuffer.writable | 3 elements | 176.0 | 116.5 | 1.51× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,800.0 | 8,450.0 | 1.51× faster |
| integer greater equal | 1,024 elements, int64 | 468.2 | 308.3 | 1.52× faster |
| array | 3 elements | 235.9 | 155.3 | 1.52× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,800.0 | 8,400.0 | 1.52× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,860.0 | 1,220.0 | 1.52× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,600.0 | 1,700.0 | 1.53× faster |
| interp | 1,024 elements | 4,835.5 | 3,159.5 | 1.53× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,250.0 | 1,470.0 | 1.53× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,450.0 | 2,250.0 | 1.53× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 1,500.0 | 1.53× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,790.0 | 2,470.0 | 1.53× faster |
| divide | 3 elements | 260.9 | 169.9 | 1.54× faster |
| Output reuse: isfinite | 512 × 3, float64 | 430.0 | 280.0 | 1.54× faster |
| integer greater | 1,024 elements, int64 | 460.1 | 299.5 | 1.54× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 14,000.0 | 9,100.0 | 1.54× faster |
| true divide | 3 elements | 260.9 | 169.4 | 1.54× faster |
| in-place floor divide | 1,024 elements | 1,850.0 | 1,200.0 | 1.54× faster |
| add | 1,024 elements | 501.1 | 325.0 | 1.54× faster |
| integer equal | 1,024 elements, int64 | 477.7 | 309.6 | 1.54× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,550.0 | 2,300.0 | 1.54× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,050.0 | 680.0 | 1.54× faster |
| negative | 1,024 elements | 427.3 | 276.7 | 1.54× faster |
| floor | 1,024 elements | 428.9 | 277.6 | 1.55× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 13,300.0 | 8,600.0 | 1.55× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,300.0 | 840.0 | 1.55× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 900.0 | 580.0 | 1.55× faster |
| integer less equal | 1,024 elements, int64 | 469.7 | 302.1 | 1.55× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,800.0 | 1,800.0 | 1.56× faster |
| fromiter | 3 elements | 391.5 | 251.5 | 1.56× faster |
| floor divide | 3 elements | 287.1 | 184.2 | 1.56× faster |
| trunc | 1,024 elements | 455.0 | 290.5 | 1.57× faster |
| abs | 1,024 elements | 428.0 | 273.0 | 1.57× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,700.0 | 8,100.0 | 1.57× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,700.0 | 8,100.0 | 1.57× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 910.0 | 580.0 | 1.57× faster |
| sqrt | 1,024 elements | 629.0 | 400.9 | 1.57× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,400.0 | 1.57× faster |
| trunc | 3 elements | 275.5 | 175.0 | 1.57× faster |
| square | 3 elements | 282.5 | 179.0 | 1.58× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 13,100.0 | 8,300.0 | 1.58× faster |
| Array method: reshape | 3 elements | 146.8 | 93.0 | 1.58× faster |
| around.decimals | 1,024 elements | 2,190.5 | 1,387.5 | 1.58× faster |
| power | 1,024 elements | 6,836.7 | 4,327.2 | 1.58× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 13,750.0 | 8,700.0 | 1.58× faster |
| pow | 1,024 elements | 6,840.3 | 4,327.5 | 1.58× faster |
| absolute | 1,024 elements | 431.6 | 273.0 | 1.58× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,277.8 | 1,440.3 | 1.58× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 950.0 | 600.0 | 1.58× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 950.0 | 600.0 | 1.58× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 950.0 | 600.0 | 1.58× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 950.0 | 600.0 | 1.58× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 950.0 | 600.0 | 1.58× faster |
| Arguments: take clip | 8 × 3, float64 | 730.0 | 460.0 | 1.59× faster |
| Arguments: transpose axes | 512 × 3, float64 | 365.0 | 230.0 | 1.59× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,700.0 | 1.59× faster |
| 3D vector addition | pre-existing rows | 296.3 | 186.4 | 1.59× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,200.0 | 8,300.0 | 1.59× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,200.0 | 8,300.0 | 1.59× faster |
| 2D vector subtraction | pre-existing rows | 280.9 | 176.4 | 1.59× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,400.0 | 8,400.0 | 1.60× faster |
| integer operator.not equal | 1,024 elements, int64 | 505.8 | 316.5 | 1.60× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,400.0 | 1,500.0 | 1.60× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,400.0 | 1,500.0 | 1.60× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 500.0 | 1.60× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 500.0 | 1.60× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 500.0 | 1.60× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,400.0 | 1,500.0 | 1.60× faster |
| Arguments: empty like shape | 512 × 3, float64 | 320.0 | 200.0 | 1.60× faster |
| Output reuse: ceil | 512 × 3, float64 | 480.0 | 300.0 | 1.60× faster |
| Output reuse: signbit | 512 × 3, float64 | 400.0 | 250.0 | 1.60× faster |
| 3D vector component-wise multiplication | pre-existing rows | 284.1 | 177.4 | 1.60× faster |
| 2D vector addition | pre-existing rows | 296.7 | 184.5 | 1.61× faster |
| Arguments: transpose axes | 8 × 3, float64 | 370.0 | 230.0 | 1.61× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 14,200.0 | 8,800.0 | 1.61× faster |
| ndim | 1,024 elements | 159.0 | 98.5 | 1.61× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,200.0 | 2,600.0 | 1.62× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,450.0 | 1,510.0 | 1.62× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,000.0 | 8,000.0 | 1.62× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,900.0 | 1.63× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 1,900.0 | 1.63× faster |
| Output reuse: exp | 8 × 3, float64 | 310.0 | 190.0 | 1.63× faster |
| copysign | 3 elements | 291.5 | 178.5 | 1.63× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 14,050.0 | 8,600.0 | 1.63× faster |
| ndim | 3 elements | 159.5 | 97.5 | 1.64× faster |
| round.decimals | 1,024 elements | 2,215.5 | 1,353.0 | 1.64× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,100.0 | 8,000.0 | 1.64× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,400.0 | 8,150.0 | 1.64× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,100.0 | 3,100.0 | 1.65× faster |
| 3D vector subtraction | pre-existing rows | 294.2 | 178.8 | 1.65× faster |
| vecdot | 1,024 elements | 908.5 | 552.0 | 1.65× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,800.0 | 1,700.0 | 1.65× faster |
| integer less | 1,024 elements, int64 | 486.5 | 293.2 | 1.66× faster |
| Output reuse: round | 512 × 3, float64 | 930.0 | 560.0 | 1.66× faster |
| integer operator.greater | 1,024 elements, int64 | 469.3 | 282.0 | 1.66× faster |
| logical not | 1,024 elements | 688.0 | 413.3 | 1.66× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 1,800.0 | 1.67× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 450.0 | 1.67× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| where(condition): 2d | 8 × 2 | 450.0 | 270.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 500.0 | 300.0 | 1.67× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,250.0 | 750.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 500.0 | 300.0 | 1.67× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 350.0 | 210.0 | 1.67× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,700.0 | 6,400.0 | 1.67× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,863.9 | 2,311.0 | 1.67× faster |
| sin out | 8 elements | 285.0 | 170.0 | 1.68× faster |
| Output reuse: radians | 8 × 3, float64 | 285.0 | 170.0 | 1.68× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 705.0 | 420.0 | 1.68× faster |
| Array method: flatten | 3 elements | 183.4 | 109.2 | 1.68× faster |
| integer operator.equal | 1,024 elements, int64 | 491.4 | 292.4 | 1.68× faster |
| sinh | 3 elements | 276.0 | 164.0 | 1.68× faster |
| Output reuse: log2 | 8 × 3, float64 | 320.0 | 190.0 | 1.68× faster |
| 2D vector component-wise multiplication | pre-existing rows | 295.3 | 175.1 | 1.69× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 11,300.0 | 6,700.0 | 1.69× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,600.0 | 1.69× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,600.0 | 1.69× faster |
| Output reuse: trunc | 8 × 3, float64 | 270.0 | 160.0 | 1.69× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 70,460.0 | 41,746.0 | 1.69× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,300.0 | 6,100.0 | 1.69× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 490.0 | 290.0 | 1.69× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 490.0 | 290.0 | 1.69× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 710.0 | 420.0 | 1.69× faster |
| var | 1,024 elements | 5,732.5 | 3,389.0 | 1.69× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,200.0 | 1,300.0 | 1.69× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,500.0 | 6,200.0 | 1.69× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,050.0 | 1,800.0 | 1.69× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,400.0 | 2,000.0 | 1.70× faster |
| integer operator.greater equal | 1,024 elements, int64 | 472.9 | 277.7 | 1.70× faster |
| sqrt out | 512 elements | 460.0 | 270.0 | 1.70× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,900.0 | 1,700.0 | 1.71× faster |
| Output reuse: maximum | 512 × 3, float64 | 930.0 | 545.0 | 1.71× faster |
| Output reuse: take | 8 × 3, float64 | 1,050.0 | 615.0 | 1.71× faster |
| squeeze | 1 × 3 | 262.0 | 153.0 | 1.71× faster |
| subtract | 1,024 elements | 520.7 | 303.9 | 1.71× faster |
| fmin | 3 elements | 302.5 | 176.5 | 1.71× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,400.0 | 1.71× faster |
| Output reuse: rint | 512 × 3, float64 | 480.0 | 280.0 | 1.71× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 720.0 | 420.0 | 1.71× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,300.0 | 2,500.0 | 1.72× faster |
| fmax | 3 elements | 304.5 | 177.0 | 1.72× faster |
| Arguments: take wrap | 8 × 3, float64 | 740.0 | 430.0 | 1.72× faster |
| multiply | 1,024 elements | 529.0 | 307.3 | 1.72× faster |
| empty like | 3 elements | 226.5 | 131.5 | 1.72× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,415.0 | 820.0 | 1.73× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,500.0 | 5,500.0 | 1.73× faster |
| Output reuse: sinh | 8 × 3, float64 | 380.0 | 220.0 | 1.73× faster |
| integer equal | 3 elements, int64 | 267.6 | 154.7 | 1.73× faster |
| square | 1,024 elements | 472.5 | 273.0 | 1.73× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,300.0 | 1,900.0 | 1.74× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 1,900.0 | 1.74× faster |
| Output reuse: log | 8 × 3, float64 | 330.0 | 190.0 | 1.74× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,685.0 | 17,085.0 | 1.74× faster |
| Output reuse: minimum | 512 × 3, float64 | 940.0 | 540.0 | 1.74× faster |
| flip | 3 elements | 353.5 | 202.5 | 1.75× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 2,000.0 | 1.75× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 2,000.0 | 1.75× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 400.0 | 1.75× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,500.0 | 2,000.0 | 1.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| Output reuse: expm1 | 8 × 3, float64 | 350.0 | 200.0 | 1.75× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 490.0 | 280.0 | 1.75× faster |
| Output reuse: divide | 512 × 3, float64 | 700.0 | 400.0 | 1.75× faster |
| integer floor divide | 3 elements, int64 | 268.0 | 153.1 | 1.75× faster |
| diagonal | 1 × 3 | 478.0 | 273.0 | 1.75× faster |
| integer not equal | 3 elements, int64 | 270.2 | 154.1 | 1.75× faster |
| Output reuse: arctan | 8 × 3, float64 | 360.0 | 205.0 | 1.76× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,100.0 | 2,900.0 | 1.76× faster |
| Output reuse: arcsin | 8 × 3, float64 | 370.0 | 210.0 | 1.76× faster |
| Array method: copy | 3 elements | 179.7 | 101.9 | 1.76× faster |
| not equal | 1,024 elements | 612.5 | 347.1 | 1.76× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,000.0 | 1,700.0 | 1.76× faster |
| flip | 1,024 elements | 359.5 | 203.5 | 1.77× faster |
| arcsinh | 3 elements | 288.0 | 163.0 | 1.77× faster |
| Output reuse: abs | 512 × 3, float64 | 460.0 | 260.0 | 1.77× faster |
| exp | 3 elements | 287.5 | 162.5 | 1.77× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,400.0 | 5,300.0 | 1.77× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,350.0 | 1.78× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 31,980.0 | 17,970.0 | 1.78× faster |
| 3D vector component-wise division | pre-existing rows | 279.3 | 156.9 | 1.78× faster |
| diagonal | 32 × 32 | 487.5 | 273.5 | 1.78× faster |
| isfinite | 1,024 elements | 435.0 | 244.0 | 1.78× faster |
| copysign | 1,024 elements | 719.5 | 403.5 | 1.78× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,400.0 | 1.79× faster |
| arcsin | 3 elements | 279.5 | 156.5 | 1.79× faster |
| rad2deg | 3 elements | 241.4 | 135.0 | 1.79× faster |
| log1p | 3 elements | 300.5 | 168.0 | 1.79× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,400.0 | 1,900.0 | 1.79× faster |
| Arguments: searchsorted right | 512 elements | 680.0 | 380.0 | 1.79× faster |
| expm1 | 3 elements | 274.0 | 153.0 | 1.79× faster |
| integer operator.less equal | 1,024 elements, int64 | 497.4 | 277.7 | 1.79× faster |
| rint | 3 elements | 266.0 | 148.5 | 1.79× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,380.0 | 770.0 | 1.79× faster |
| atleast 1d | 1,024 elements | 239.5 | 133.5 | 1.79× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 500.0 | 1.80× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 990.0 | 550.0 | 1.80× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,000.0 | 5,550.0 | 1.80× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,410.0 | 7,440.0 | 1.80× faster |
| operator.divmod | 3 elements | 600.3 | 332.1 | 1.81× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,350.0 | 1,300.0 | 1.81× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,280.0 | 6,790.0 | 1.81× faster |
| Output reuse: clip | 512 × 3, float64 | 2,460.0 | 1,360.0 | 1.81× faster |
| logical xor | 3 elements | 267.2 | 147.7 | 1.81× faster |
| Arguments: bincount weights | 8 elements | 380.0 | 210.0 | 1.81× faster |
| Output reuse: log1p | 8 × 3, float64 | 380.0 | 210.0 | 1.81× faster |
| atleast 1d | 3 elements | 240.0 | 132.5 | 1.81× faster |
| bitwise and | 1,024 elements | 482.1 | 265.8 | 1.81× faster |
| arctan | 3 elements | 283.0 | 156.0 | 1.81× faster |
| integer operator.less | 1,024 elements, int64 | 506.3 | 279.0 | 1.81× faster |
| degrees | 3 elements | 244.8 | 134.7 | 1.82× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| Array method: astype | 3 elements | 212.2 | 116.4 | 1.82× faster |
| bitwise xor | 3 elements | 272.0 | 148.5 | 1.83× faster |
| fmin.different | 3 elements | 274.0 | 149.5 | 1.83× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,750.0 | 1,500.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 600.0 | 1.83× faster |
| bitwise or | 1,024 elements | 487.1 | 265.6 | 1.83× faster |
| radians | 3 elements | 243.5 | 132.6 | 1.84× faster |
| deg2rad | 3 elements | 254.9 | 138.8 | 1.84× faster |
| equal | 3 elements | 272.5 | 148.3 | 1.84× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,800.0 | 3,700.0 | 1.84× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 16,165.0 | 8,790.0 | 1.84× faster |
| size | 1,024 elements | 188.5 | 102.5 | 1.84× faster |
| Output reuse: negative | 512 × 3, float64 | 460.0 | 250.0 | 1.84× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| arange | 1,024 elements | 511.6 | 276.7 | 1.85× faster |
| bitwise xor | 1,024 elements | 492.7 | 266.2 | 1.85× faster |
| integer pow | 3 elements, int64 | 268.1 | 144.8 | 1.85× faster |
| Arguments: astype dtype | 8 × 3, float64 | 250.0 | 135.0 | 1.85× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,300.0 | 6,100.0 | 1.85× faster |
| Output reuse: floor divide | 8 × 3, float64 | 630.0 | 340.0 | 1.85× faster |
| less | 3 elements | 273.0 | 147.3 | 1.85× faster |
| integer less equal | 3 elements, int64 | 271.0 | 146.2 | 1.85× faster |
| integer less | 3 elements, int64 | 273.5 | 147.4 | 1.86× faster |
| Output reuse: amax | 512 × 3, float64 | 9,800.0 | 5,280.0 | 1.86× faster |
| signbit | 1,024 elements | 413.0 | 222.5 | 1.86× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,600.0 | 1,400.0 | 1.86× faster |
| less equal | 3 elements | 273.8 | 147.3 | 1.86× faster |
| prod | 1,024 elements | 2,432.0 | 1,308.0 | 1.86× faster |
| not equal | 3 elements | 273.8 | 147.1 | 1.86× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,500.0 | 5,100.0 | 1.86× faster |
| greater | 3 elements | 277.1 | 148.7 | 1.86× faster |
| integer add | 3 elements, int64 | 266.8 | 143.1 | 1.86× faster |
| empty like | 1,024 elements | 248.0 | 133.0 | 1.86× faster |
| log2 | 3 elements | 291.0 | 156.0 | 1.87× faster |
| bincount | 3 elements | 280.0 | 150.0 | 1.87× faster |
| log | 3 elements | 289.5 | 155.0 | 1.87× faster |
| Arguments: sort descending | 512 × 3, float64 | 8,245.0 | 4,410.0 | 1.87× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,600.0 | 6,200.0 | 1.87× faster |
| full | 1,024 elements | 705.5 | 377.0 | 1.87× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,630.0 | 870.0 | 1.87× faster |
| greater equal | 3 elements | 274.3 | 146.3 | 1.87× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 750.0 | 400.0 | 1.88× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 825.0 | 440.0 | 1.88× faster |
| Output reuse: tan | 512 × 3, float64 | 4,820.0 | 2,570.0 | 1.88× faster |
| size | 3 elements | 189.5 | 101.0 | 1.88× faster |
| integer mod | 3 elements, int64 | 269.8 | 143.7 | 1.88× faster |
| bitwise or | 3 elements | 267.3 | 142.3 | 1.88× faster |
| log10 | 3 elements | 299.0 | 159.0 | 1.88× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,600.0 | 5,100.0 | 1.88× faster |
| 2D vector component-wise division | pre-existing rows | 290.1 | 154.1 | 1.88× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,300.0 | 6,000.0 | 1.88× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,450.0 | 1,300.0 | 1.88× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,450.0 | 1,300.0 | 1.88× faster |
| arctan2 | 3 elements | 286.7 | 152.1 | 1.88× faster |
| Array protocol: unpickle | 3 int64 elements | 1,993.9 | 1,057.8 | 1.88× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,700.0 | 6,200.0 | 1.89× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,650.0 | 1,400.0 | 1.89× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,600.0 | 1,900.0 | 1.89× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,900.0 | 1.89× faster |
| integer multiply | 3 elements, int64 | 274.6 | 144.9 | 1.90× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,500.0 | 2,900.0 | 1.90× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,850.0 | 1,500.0 | 1.90× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 950.0 | 500.0 | 1.90× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 950.0 | 500.0 | 1.90× faster |
| integer greater equal | 3 elements, int64 | 277.6 | 146.0 | 1.90× faster |
| left shift | 3 elements | 272.2 | 143.1 | 1.90× faster |
| logical or | 3 elements | 294.6 | 154.5 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| isscalar | 3 elements | 441.0 | 231.0 | 1.91× faster |
| hypot | 3 elements | 270.0 | 141.4 | 1.91× faster |
| operator.xor | 1,024 elements | 503.8 | 262.9 | 1.92× faster |
| isnan | 3 elements | 287.5 | 150.0 | 1.92× faster |
| divmod | 1,024 elements | 7,922.6 | 4,131.6 | 1.92× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,550.0 | 5,500.0 | 1.92× faster |
| integer power | 3 elements, int64 | 277.7 | 144.5 | 1.92× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,500.0 | 1,300.0 | 1.92× faster |
| sqrt out | 8 elements | 250.0 | 130.0 | 1.92× faster |
| Output reuse: invert | 8 × 3, int64 | 250.0 | 130.0 | 1.92× faster |
| integer divmod | 3 elements, int64 | 590.5 | 306.7 | 1.93× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,600.0 | 2,900.0 | 1.93× faster |
| Output reuse: power | 512 × 3, float64 | 10,160.0 | 5,260.0 | 1.93× faster |
| integer subtract | 1,024 elements, int64 | 502.2 | 259.9 | 1.93× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 31,135.0 | 16,080.0 | 1.94× faster |
| ones | 1,024 elements | 823.5 | 425.1 | 1.94× faster |
| Output reuse: cos | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,260.0 | 650.0 | 1.94× faster |
| integer greater | 3 elements, int64 | 285.2 | 147.0 | 1.94× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 1,700.0 | 1.94× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 330.0 | 170.0 | 1.94× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 330.0 | 170.0 | 1.94× faster |
| sign | 1,024 elements | 1,014.2 | 522.3 | 1.94× faster |
| isscalar | 1,024 elements | 446.0 | 229.5 | 1.94× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,800.0 | 1.94× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,450.0 | 2,800.0 | 1.95× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,550.0 | 2,850.0 | 1.95× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 1,900.0 | 1.95× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 1,900.0 | 1.95× faster |
| Array method: copy | 1,024 elements | 369.7 | 189.8 | 1.95× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,340.0 | 17,100.0 | 1.95× faster |
| bitwise and | 3 elements | 279.6 | 142.9 | 1.96× faster |
| less equal | 1,024 elements | 603.3 | 308.1 | 1.96× faster |
| greater equal | 1,024 elements | 604.2 | 307.6 | 1.96× faster |
| Array method: flatten | 1,024 elements | 399.6 | 203.4 | 1.96× faster |
| integer multiply | 1,024 elements, int64 | 781.0 | 397.1 | 1.97× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 610.0 | 310.0 | 1.97× faster |
| Output reuse: amin | 512 × 3, float64 | 9,820.0 | 4,990.0 | 1.97× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,150.0 | 1,600.0 | 1.97× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,550.0 | 1,800.0 | 1.97× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 33,665.0 | 17,060.0 | 1.97× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 31,580.0 | 15,995.0 | 1.97× faster |
| logical and | 1,024 elements | 1,033.3 | 522.9 | 1.98× faster |
| integer remainder | 3 elements, int64 | 284.8 | 144.1 | 1.98× faster |
| logical and | 3 elements | 269.8 | 136.5 | 1.98× faster |
| Output reuse: not equal | 512 × 3, float64 | 850.0 | 430.0 | 1.98× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,520.0 | 1,780.0 | 1.98× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 530.0 | 268.0 | 1.98× faster |
| right shift | 3 elements | 283.6 | 142.3 | 1.99× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 600.0 | 300.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 700.0 | 350.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,600.0 | 800.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 900.0 | 450.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 450.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 350.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 350.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 350.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 800.0 | 400.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 8,400.0 | 4,200.0 | 2.00× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 900.0 | 450.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 400.0 | 200.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 450.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 450.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 900.0 | 450.0 | 2.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 300.0 | 2.00× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 800.0 | 400.0 | 2.00× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 800.0 | 400.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 400.0 | 200.0 | 2.00× faster |
| in-place floor divide | 3 elements | 600.0 | 300.0 | 2.00× faster |
| in-place left shift | 1,024 elements | 800.0 | 400.0 | 2.00× faster |
| in-place right shift | 1,024 elements | 800.0 | 400.0 | 2.00× faster |
| Output reuse: abs | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: negative | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: positive | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: signbit | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: left shift | 8 × 3, int64 | 500.0 | 250.0 | 2.00× faster |
| Output reuse: right shift | 8 × 3, int64 | 500.0 | 250.0 | 2.00× faster |
| Output reuse: less | 512 × 3, float64 | 840.0 | 420.0 | 2.00× faster |
| isfinite | 3 elements | 274.5 | 137.0 | 2.00× faster |
| integer pow | 1,024 elements, int64 | 1,327.3 | 661.6 | 2.01× faster |
| ceil | 3 elements | 245.3 | 122.2 | 2.01× faster |
| rint | 1,024 elements | 465.0 | 231.5 | 2.01× faster |
| floor divide | 1,024 elements | 7,484.0 | 3,724.9 | 2.01× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 270.5 | 134.5 | 2.01× faster |
| Output reuse: greater | 512 × 3, float64 | 845.0 | 420.0 | 2.01× faster |
| tan | 3 elements | 247.4 | 122.4 | 2.02× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 8,800.0 | 4,350.0 | 2.02× faster |
| floor | 3 elements | 246.2 | 121.7 | 2.02× faster |
| Output reuse: equal | 512 × 3, float64 | 850.0 | 420.0 | 2.02× faster |
| Output reuse: less equal | 512 × 3, float64 | 850.0 | 420.0 | 2.02× faster |
| Output reuse: greater equal | 512 × 3, float64 | 850.0 | 420.0 | 2.02× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,640.0 | 810.0 | 2.02× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,750.0 | 5,300.0 | 2.03× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,120.0 | 550.0 | 2.04× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,800.0 | 4,800.0 | 2.04× faster |
| nanmax | 1,024 elements, finite/NaN | 1,897.5 | 928.0 | 2.04× faster |
| arange | 3 elements | 286.9 | 140.3 | 2.04× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 430.0 | 210.0 | 2.05× faster |
| less | 1,024 elements | 600.5 | 293.1 | 2.05× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,950.0 | 4,850.0 | 2.05× faster |
| Output reuse: log10 | 8 × 3, float64 | 390.0 | 190.0 | 2.05× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11,300.0 | 5,500.0 | 2.05× faster |
| nanmin | 1,024 elements, finite/NaN | 1,916.5 | 932.5 | 2.06× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,700.0 | 2.06× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,700.0 | 2.06× faster |
| Output reuse: tan | 8 × 3, float64 | 350.0 | 170.0 | 2.06× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 6,800.0 | 3,300.0 | 2.06× faster |
| greater | 1,024 elements | 603.0 | 292.5 | 2.06× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 1,600.0 | 2.06× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 1,600.0 | 2.06× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,600.0 | 2.06× faster |
| repeat | 1,024 elements | 1,724.5 | 836.0 | 2.06× faster |
| signbit | 3 elements | 289.0 | 140.0 | 2.06× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,000.0 | 1,450.0 | 2.07× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,800.0 | 2,800.0 | 2.07× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,800.0 | 2,800.0 | 2.07× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,600.0 | 2,700.0 | 2.07× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,600.0 | 2,700.0 | 2.07× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,350.0 | 2.07× faster |
| Output reuse: sign | 8 × 3, float64 | 280.0 | 135.0 | 2.07× faster |
| integer operator.power | 1,024 elements, int64 | 1,408.4 | 678.9 | 2.07× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| Output reuse: sqrt | 8 × 3, float64 | 270.0 | 130.0 | 2.08× faster |
| Output reuse: rint | 8 × 3, float64 | 270.0 | 130.0 | 2.08× faster |
| Output reuse: isnan | 8 × 3, float64 | 270.0 | 130.0 | 2.08× faster |
| Output reuse: isinf | 8 × 3, float64 | 270.0 | 130.0 | 2.08× faster |
| Output reuse: isfinite | 8 × 3, float64 | 270.0 | 130.0 | 2.08× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,210.0 | 3,950.0 | 2.08× faster |
| integer operator.subtract | 1,024 elements, int64 | 538.7 | 258.8 | 2.08× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,200.0 | 4,900.0 | 2.08× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,250.0 | 600.0 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,200.0 | 2.08× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 7,300.0 | 3,500.0 | 2.09× faster |
| unique | 1,024 elements | 13,107.0 | 6,277.8 | 2.09× faster |
| integer operator.less | 3 elements, int64 | 284.6 | 136.2 | 2.09× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,450.0 | 1,650.0 | 2.09× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 11,500.0 | 5,500.0 | 2.09× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,510.0 | 1,200.0 | 2.09× faster |
| integer subtract | 3 elements, int64 | 289.3 | 138.1 | 2.09× faster |
| Array protocol: pickle | 3 int64 elements | 3,156.8 | 1,506.8 | 2.10× faster |
| integer operator.less equal | 3 elements, int64 | 288.6 | 137.5 | 2.10× faster |
| integer power | 1,024 elements, int64 | 1,386.2 | 660.4 | 2.10× faster |
| atleast 2d | 3 elements | 403.0 | 191.5 | 2.10× faster |
| operator.floordiv | 3 elements | 287.2 | 136.4 | 2.11× faster |
| positive | 3 elements | 244.9 | 116.1 | 2.11× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,800.0 | 1,800.0 | 2.11× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,800.0 | 1,800.0 | 2.11× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,850.0 | 1,350.0 | 2.11× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,900.0 | 900.0 | 2.11× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,900.0 | 900.0 | 2.11× faster |
| Output reuse: power | 8 × 3, float64 | 570.0 | 270.0 | 2.11× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 845.0 | 400.0 | 2.11× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 539.8 | 255.3 | 2.11× faster |
| full like | 1,024 elements | 882.5 | 417.0 | 2.12× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 7,100.0 | 3,350.0 | 2.12× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,400.0 | 1,600.0 | 2.12× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 800.0 | 2.12× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 850.0 | 400.0 | 2.12× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 850.0 | 400.0 | 2.12× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 850.0 | 400.0 | 2.12× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 850.0 | 400.0 | 2.12× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,020.0 | 480.0 | 2.12× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 850.0 | 400.0 | 2.12× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 850.0 | 400.0 | 2.12× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 850.0 | 400.0 | 2.12× faster |
| where(condition): 1d | 512 elements | 1,170.0 | 550.0 | 2.13× faster |
| atleast 2d | 1,024 elements | 411.0 | 192.5 | 2.14× faster |
| arccos | 3 elements | 251.3 | 117.6 | 2.14× faster |
| copy | 1,024 elements | 527.5 | 246.5 | 2.14× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,400.0 | 2.14× faster |
| Output reuse: concatenate | 8 × 3, float64 | 600.0 | 280.0 | 2.14× faster |
| exp | 1,024 elements | 2,293.0 | 1,066.0 | 2.15× faster |
| normalize | 1,024 elements | 1,972.0 | 916.1 | 2.15× faster |
| Output reuse: floor | 8 × 3, float64 | 280.0 | 130.0 | 2.15× faster |
| Output reuse: ceil | 8 × 3, float64 | 280.0 | 130.0 | 2.15× faster |
| Output reuse: divmod | 512 × 3, float64 | 13,515.0 | 6,270.0 | 2.16× faster |
| integer positive | 3 elements, int64 | 250.5 | 116.2 | 2.16× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,450.0 | 1,600.0 | 2.16× faster |
| expm1 | 1,024 elements | 2,968.5 | 1,374.5 | 2.16× faster |
| integer operator.bitwise and | 3 elements, int64 | 298.8 | 138.3 | 2.16× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 2,055.0 | 950.0 | 2.16× faster |
| sin | 3 elements | 254.4 | 117.5 | 2.17× faster |
| equal | 1,024 elements | 632.7 | 292.2 | 2.17× faster |
| integer operator.add | 3 elements, int64 | 282.5 | 130.4 | 2.17× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,250.0 | 1,500.0 | 2.17× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| concatenate | 1,024 elements | 1,036.5 | 477.5 | 2.17× faster |
| cos | 3 elements | 245.8 | 113.2 | 2.17× faster |
| integer operator.bitwise or | 3 elements, int64 | 302.1 | 138.9 | 2.17× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,350.0 | 2,000.0 | 2.17× faster |
| cos | 1,024 elements | 2,847.8 | 1,306.7 | 2.18× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 8,500.0 | 3,900.0 | 2.18× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 850.0 | 390.0 | 2.18× faster |
| minimum | 3 elements | 270.8 | 124.2 | 2.18× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,200.0 | 3,300.0 | 2.18× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,400.0 | 1,100.0 | 2.18× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,400.0 | 1,100.0 | 2.18× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,100.0 | 2.18× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,100.0 | 2.18× faster |
| logical not | 3 elements | 257.9 | 118.2 | 2.18× faster |
| around.decimals | 3 elements | 1,585.0 | 725.5 | 2.18× faster |
| integer operator.equal | 3 elements, int64 | 287.9 | 131.6 | 2.19× faster |
| Arguments: index range | 512 × 3, float64 | 17,140.0 | 7,830.0 | 2.19× faster |
| integer operator.power | 3 elements, int64 | 297.8 | 136.0 | 2.19× faster |
| maximum | 3 elements | 285.4 | 130.3 | 2.19× faster |
| integer operator.greater | 3 elements, int64 | 286.3 | 130.7 | 2.19× faster |
| Output reuse: fabs | 8 × 3, float64 | 285.0 | 130.0 | 2.19× faster |
| Output reuse: arccos | 512 × 3, float64 | 5,790.0 | 2,640.0 | 2.19× faster |
| squeeze | 1 × 16 × 64 | 261.0 | 119.0 | 2.19× faster |
| integer negative | 3 elements, int64 | 253.8 | 115.7 | 2.19× faster |
| linspace: dtype=float64 | 512 samples | 3,490.0 | 1,590.0 | 2.19× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,300.0 | 5,600.0 | 2.20× faster |
| Output reuse: floor divide | 512 × 3, float64 | 12,570.0 | 5,720.0 | 2.20× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,000.0 | 2.20× faster |
| Output reuse: vecdot | 8 × 3, float64 | 660.0 | 300.0 | 2.20× faster |
| integer operator.multiply | 1,024 elements, int64 | 840.3 | 381.6 | 2.20× faster |
| operator.xor | 3 elements | 302.6 | 137.4 | 2.20× faster |
| tan | 1,024 elements | 3,818.2 | 1,730.7 | 2.21× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,060.0 | 480.0 | 2.21× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,580.0 | 1,620.0 | 2.21× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 8,200.0 | 3,700.0 | 2.22× faster |
| copy | 3 elements | 351.5 | 158.5 | 2.22× faster |
| integer maximum | 3 elements, int64 | 267.4 | 120.4 | 2.22× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,000.0 | 1,800.0 | 2.22× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,000.0 | 1,350.0 | 2.22× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 900.0 | 2.22× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,000.0 | 450.0 | 2.22× faster |
| Output reuse: fmin | 512 × 3, float64 | 890.0 | 400.0 | 2.23× faster |
| integer abs | 3 elements, int64 | 243.5 | 109.4 | 2.23× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,360.0 | 1,060.0 | 2.23× faster |
| result type | 1,024 elements | 156.3 | 70.2 | 2.23× faster |
| integer absolute | 3 elements, int64 | 257.2 | 115.3 | 2.23× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,900.0 | 1,300.0 | 2.23× faster |
| Arguments: interp period | 512 elements | 11,100.0 | 4,970.0 | 2.23× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,800.0 | 1,700.0 | 2.24× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,800.0 | 1,700.0 | 2.24× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 1,700.0 | 2.24× faster |
| Array method: all | 1,024 elements | 1,165.9 | 521.0 | 2.24× faster |
| integer operator.positive | 1,024 elements, int64 | 451.3 | 201.5 | 2.24× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,800.0 | 1,250.0 | 2.24× faster |
| Output reuse: multiply | 512 × 3, float64 | 650.0 | 290.0 | 2.24× faster |
| Array method: max | 1,024 elements | 533.8 | 238.1 | 2.24× faster |
| integer operator.not equal | 3 elements, int64 | 296.7 | 132.0 | 2.25× faster |
| 3D vector absolute value | pre-existing rows | 248.5 | 110.5 | 2.25× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,500.0 | 2,000.0 | 2.25× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 800.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 800.0 | 2.25× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 800.0 | 2.25× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,150.0 | 1,400.0 | 2.25× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 585.0 | 260.0 | 2.25× faster |
| Arguments: tobytes order | 8 × 3, float64 | 270.0 | 120.0 | 2.25× faster |
| Output reuse: arccos | 8 × 3, float64 | 360.0 | 160.0 | 2.25× faster |
| arctan | 1,024 elements | 3,595.5 | 1,593.0 | 2.26× faster |
| ones like | 1,024 elements | 1,027.5 | 454.0 | 2.26× faster |
| sign | 3 elements | 259.2 | 114.5 | 2.26× faster |
| Output reuse: exp | 512 × 3, float64 | 3,420.0 | 1,510.0 | 2.26× faster |
| integer operator.remainder | 3 elements, int64 | 306.4 | 135.2 | 2.27× faster |
| bitwise invert | 3 elements | 248.4 | 109.6 | 2.27× faster |
| Output reuse: sin | 8 × 3, float64 | 340.0 | 150.0 | 2.27× faster |
| invert | 3 elements | 248.7 | 109.6 | 2.27× faster |
| round.decimals | 3 elements | 1,589.0 | 700.0 | 2.27× faster |
| split | 3 elements | 4,016.0 | 1,767.5 | 2.27× faster |
| integer operator.greater equal | 3 elements, int64 | 299.3 | 131.7 | 2.27× faster |
| Output reuse: add | 512 × 3, float64 | 660.0 | 290.0 | 2.28× faster |
| Output reuse: subtract | 512 × 3, float64 | 660.0 | 290.0 | 2.28× faster |
| linalg.norm | 1,024 elements | 1,264.9 | 555.4 | 2.28× faster |
| integer positive | 1,024 elements, int64 | 453.4 | 198.8 | 2.28× faster |
| Output reuse: fmax | 512 × 3, float64 | 890.0 | 390.0 | 2.28× faster |
| split | 1,024 elements | 4,492.0 | 1,966.0 | 2.28× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 700.0 | 2.29× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,600.0 | 700.0 | 2.29× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 350.0 | 2.29× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.0 | 350.0 | 2.29× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 800.0 | 350.0 | 2.29× faster |
| integer operator.multiply | 3 elements, int64 | 294.7 | 128.3 | 2.30× faster |
| operator.right shift | 3 elements | 301.2 | 131.0 | 2.30× faster |
| result type | 3 elements | 153.4 | 66.7 | 2.30× faster |
| array split | 3 elements | 3,481.0 | 1,511.5 | 2.30× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| array split | 1,024 elements | 4,399.0 | 1,905.5 | 2.31× faster |
| Output reuse: round | 8 × 3, float64 | 635.0 | 275.0 | 2.31× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 670.0 | 290.0 | 2.31× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,500.0 | 6,700.0 | 2.31× faster |
| unravel index | 3 elements | 565.0 | 244.0 | 2.32× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,550.0 | 1,100.0 | 2.32× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,100.0 | 2,200.0 | 2.32× faster |
| operator.left shift | 3 elements | 308.9 | 133.2 | 2.32× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,090.0 | 470.0 | 2.32× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,450.0 | 6,650.0 | 2.32× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,070.0 | 460.0 | 2.33× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 5,200.0 | 2.33× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 14,900.0 | 6,400.0 | 2.33× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,610.0 | 1,980.0 | 2.33× faster |
| bitwise not | 3 elements | 255.2 | 109.6 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 700.0 | 300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 700.0 | 300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 700.0 | 300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 700.0 | 300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 700.0 | 300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 700.0 | 300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 700.0 | 300.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 700.0 | 300.0 | 2.33× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.0 | 300.0 | 2.33× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,200.0 | 4,800.0 | 2.33× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 700.0 | 300.0 | 2.33× faster |
| Array method: min | 1,024 elements | 553.4 | 236.9 | 2.34× faster |
| Output reuse: add | 8 × 3, float64 | 410.0 | 175.0 | 2.34× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 16,300.0 | 6,950.0 | 2.35× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 11,500.0 | 4,900.0 | 2.35× faster |
| integer minimum | 3 elements, int64 | 284.0 | 121.0 | 2.35× faster |
| transpose | 1 × 3 | 290.0 | 123.5 | 2.35× faster |
| Output reuse: hypot | 8 × 3, float64 | 470.0 | 200.0 | 2.35× faster |
| integer operator.subtract | 3 elements, int64 | 305.1 | 129.7 | 2.35× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,650.0 | 700.0 | 2.36× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| transpose | 16 × 64 | 290.5 | 123.0 | 2.36× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,000.0 | 6,350.0 | 2.36× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 16,300.0 | 6,900.0 | 2.36× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,200.0 | 2,200.0 | 2.36× faster |
| mod | 1,024 elements | 7,484.0 | 3,161.7 | 2.37× faster |
| abs | 3 elements | 248.2 | 104.7 | 2.37× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,480.0 | 2,310.0 | 2.37× faster |
| absolute | 3 elements | 249.1 | 104.9 | 2.37× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,850.0 | 1,200.0 | 2.38× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 950.0 | 400.0 | 2.38× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 950.0 | 400.0 | 2.38× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 950.0 | 400.0 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 950.0 | 400.0 | 2.38× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 950.0 | 400.0 | 2.38× faster |
| 3D vector unary plus | pre-existing rows | 258.7 | 108.8 | 2.38× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,100.0 | 6,350.0 | 2.38× faster |
| sqrt | 3 elements | 252.8 | 106.3 | 2.38× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,100.0 | 1,300.0 | 2.38× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,570.0 | 5,270.0 | 2.39× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 325.0 | 136.0 | 2.39× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,100.0 | 460.0 | 2.39× faster |
| 2D vector absolute value | pre-existing rows | 248.5 | 103.9 | 2.39× faster |
| shape | 3 elements | 189.0 | 79.0 | 2.39× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 2,010.0 | 840.0 | 2.39× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| column stack | 3 elements | 1,818.0 | 756.5 | 2.40× faster |
| Output reuse: cos | 512 × 3, float64 | 4,400.0 | 1,830.0 | 2.40× faster |
| Output reuse: subtract | 8 × 3, float64 | 410.0 | 170.0 | 2.41× faster |
| Output reuse: multiply | 8 × 3, float64 | 410.0 | 170.0 | 2.41× faster |
| Output reuse: divide | 8 × 3, float64 | 410.0 | 170.0 | 2.41× faster |
| negative | 3 elements | 247.7 | 102.7 | 2.41× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,200.0 | 6,300.0 | 2.41× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 400.0 | 165.0 | 2.42× faster |
| shape | 1,024 elements | 190.5 | 78.5 | 2.43× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 700.0 | 2.43× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 700.0 | 2.43× faster |
| arcsin | 1,024 elements | 4,228.5 | 1,736.5 | 2.44× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,900.0 | 1,600.0 | 2.44× faster |
| eye | 32 × 32 | 1,074.5 | 440.5 | 2.44× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,440.0 | 590.0 | 2.44× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,100.0 | 450.0 | 2.44× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,300.0 | 1,350.0 | 2.44× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 9,300.0 | 3,800.0 | 2.45× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,450.0 | 1,400.0 | 2.46× faster |
| indices | 32 × 32 | 2,511.0 | 1,018.5 | 2.47× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,800.0 | 6,400.0 | 2.47× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,600.0 | 1,050.0 | 2.48× faster |
| linspace: retstep=True | 512 samples | 3,295.0 | 1,330.0 | 2.48× faster |
| count nonzero | 3 elements | 234.5 | 94.5 | 2.48× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,585.0 | 3,050.0 | 2.49× faster |
| integer operator.positive | 3 elements, int64 | 271.0 | 108.9 | 2.49× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,200.0 | 6,100.0 | 2.49× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,200.0 | 6,100.0 | 2.49× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,700.0 | 6,300.0 | 2.49× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 16,500.0 | 6,600.0 | 2.50× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,500.0 | 1,400.0 | 2.50× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 400.0 | 2.50× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,000.0 | 800.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 400.0 | 2.50× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,300.0 | 6,100.0 | 2.51× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,300.0 | 6,100.0 | 2.51× faster |
| bool | scalar 3 | 192.0 | 76.5 | 2.51× faster |
| bool | scalar 1,024 | 192.0 | 76.5 | 2.51× faster |
| integer operator.negative | 3 elements, int64 | 258.2 | 102.8 | 2.51× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,600.0 | 6,200.0 | 2.52× faster |
| take | 1,024 elements | 2,451.5 | 973.5 | 2.52× faster |
| Output reuse: remainder | 8 × 3, float64 | 630.0 | 250.0 | 2.52× faster |
| nonzero | 3 elements | 412.5 | 163.5 | 2.52× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,100.0 | 3,600.0 | 2.53× faster |
| remainder | 1,024 elements | 7,538.0 | 2,970.2 | 2.54× faster |
| isclose | 1,024 elements | 10,969.0 | 4,321.5 | 2.54× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,300.0 | 2.54× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,390.0 | 940.0 | 2.54× faster |
| logical xor | 1,024 elements | 939.2 | 368.7 | 2.55× faster |
| linspace: dtype=bool | 512 samples | 3,970.0 | 1,555.0 | 2.55× faster |
| Output reuse: sum | 512 × 3, float64 | 4,290.0 | 1,680.0 | 2.55× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 900.0 | 2.56× faster |
| logical or | 1,024 elements | 1,086.9 | 424.4 | 2.56× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,600.0 | 2.56× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,600.0 | 1,400.0 | 2.57× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 700.0 | 2.57× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,800.0 | 700.0 | 2.57× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,400.0 | 2.57× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,400.0 | 2.57× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,400.0 | 2.57× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 350.0 | 2.57× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 900.0 | 350.0 | 2.57× faster |
| arccos | 1,024 elements | 4,581.8 | 1,779.8 | 2.57× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,500.0 | 2,520.0 | 2.58× faster |
| integer operator.invert | 3 elements, int64 | 263.7 | 102.1 | 2.58× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,010.0 | 390.0 | 2.59× faster |
| where | 1,024 elements | 1,201.5 | 463.2 | 2.59× faster |
| linspace: dtype=int64 | 512 samples | 4,300.0 | 1,650.0 | 2.61× faster |
| Arguments: index range | 8 × 3, float64 | 1,295.0 | 495.0 | 2.62× faster |
| integer divide | 1,024 elements, int64 | 1,746.4 | 665.8 | 2.62× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 14,700.0 | 5,600.0 | 2.62× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,050.0 | 400.0 | 2.62× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,050.0 | 400.0 | 2.62× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 420.0 | 160.0 | 2.62× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 420.0 | 160.0 | 2.62× faster |
| Output reuse: fmax | 8 × 3, float64 | 420.0 | 160.0 | 2.62× faster |
| Output reuse: fmin | 8 × 3, float64 | 420.0 | 160.0 | 2.62× faster |
| integer operator.absolute | 3 elements, int64 | 261.2 | 99.2 | 2.63× faster |
| Array protocol: iter | 1,024 int64 elements | 19,348.0 | 7,347.8 | 2.63× faster |
| frombuffer.offset | 3 elements | 343.0 | 130.0 | 2.64× faster |
| 2D vector unary plus | pre-existing rows | 271.6 | 102.9 | 2.64× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,400.0 | 2.64× faster |
| frombuffer.offset | 1,024 elements | 345.5 | 130.5 | 2.65× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,650.0 | 1,000.0 | 2.65× faster |
| unravel index | 1,024 elements | 2,099.5 | 790.5 | 2.66× faster |
| Array method: min | 3 elements | 401.9 | 150.8 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 800.0 | 300.0 | 2.67× faster |
| in-place power | 1,024 elements | 800.0 | 300.0 | 2.67× faster |
| in-place bitwise and | 1,024 elements | 800.0 | 300.0 | 2.67× faster |
| in-place bitwise or | 1,024 elements | 800.0 | 300.0 | 2.67× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 15,800.0 | 5,900.0 | 2.68× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,942.0 | 7,425.2 | 2.69× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,500.0 | 1,300.0 | 2.69× faster |
| Arguments: tobytes order | 512 × 3, float64 | 970.0 | 360.0 | 2.69× faster |
| diag | 32 elements | 1,002.5 | 372.0 | 2.69× faster |
| sinh | 1,024 elements | 4,949.0 | 1,835.0 | 2.70× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,800.0 | 1,400.0 | 2.71× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,350.0 | 1,600.0 | 2.72× faster |
| Arguments: index tuple | 8 × 3, float64 | 980.0 | 360.0 | 2.72× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 14,200.0 | 5,200.0 | 2.73× faster |
| 3D vector negation | pre-existing rows | 276.5 | 101.2 | 2.73× faster |
| Output reuse: minimum | 8 × 3, float64 | 410.0 | 150.0 | 2.73× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 960.0 | 350.0 | 2.74× faster |
| where(condition): 2d | 512 × 2 | 4,500.0 | 1,640.0 | 2.74× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,100.0 | 400.0 | 2.75× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,400.0 | 1,600.0 | 2.75× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 400.0 | 2.75× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,100.0 | 400.0 | 2.75× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,100.0 | 400.0 | 2.75× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 400.0 | 2.75× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 400.0 | 2.75× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 400.0 | 2.75× faster |
| fliplr | 3 elements | 281.0 | 102.0 | 2.75× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,100.0 | 3,300.0 | 2.76× faster |
| 2D vector negation | pre-existing rows | 263.2 | 95.4 | 2.76× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,890.0 | 685.0 | 2.76× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,160.0 | 420.0 | 2.76× faster |
| fliplr | 1,024 elements | 283.5 | 102.5 | 2.77× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,000.0 | 1,800.0 | 2.78× faster |
| Array method: max | 3 elements | 426.2 | 153.2 | 2.78× faster |
| linalg.det | 32 × 32 | 6,506.5 | 2,337.3 | 2.78× faster |
| Output reuse: sin | 512 × 3, float64 | 4,820.0 | 1,730.0 | 2.79× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,200.0 | 3,300.0 | 2.79× faster |
| sort | 3 elements, non-monotonic | 631.5 | 226.5 | 2.79× faster |
| eye | 2 × 2 | 822.5 | 295.0 | 2.79× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,700.0 | 2,400.0 | 2.79× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,450.0 | 4,100.0 | 2.79× faster |
| Output reuse: maximum | 8 × 3, float64 | 420.0 | 150.0 | 2.80× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,650.0 | 1,300.0 | 2.81× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,750.0 | 2,400.0 | 2.81× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,700.0 | 4,150.0 | 2.82× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 556.9 | 197.3 | 2.82× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,800.0 | 1,700.0 | 2.82× faster |
| variable-count repeat | 512 elements, int64, contiguous | 11,300.0 | 4,000.0 | 2.83× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,854.1 | 655.8 | 2.83× faster |
| 2D vector addition | indexed row, tuple as right operand | 561.8 | 198.3 | 2.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 850.0 | 300.0 | 2.83× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 850.0 | 300.0 | 2.83× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 850.0 | 300.0 | 2.83× faster |
| Output reuse: sinh | 512 × 3, float64 | 7,540.0 | 2,660.0 | 2.83× faster |
| matmul | 1,024 elements | 931.7 | 328.2 | 2.84× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,800.0 | 4,150.0 | 2.84× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,700.0 | 1,300.0 | 2.85× faster |
| divmod | 3 elements | 641.1 | 224.9 | 2.85× faster |
| reshape | 1,024 elements | 472.5 | 165.5 | 2.85× faster |
| array equiv | 3 elements | 1,186.5 | 415.5 | 2.86× faster |
| squared distance | 1,024 elements | 1,395.0 | 488.2 | 2.86× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,015.0 | 355.0 | 2.86× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,300.0 | 2,200.0 | 2.86× faster |
| integer true divide | 1,024 elements, int64 | 1,839.7 | 642.4 | 2.86× faster |
| allclose | 1,024 elements | 12,100.0 | 4,225.0 | 2.86× faster |
| Output reuse: less | 8 × 3, float64 | 430.0 | 150.0 | 2.87× faster |
| Output reuse: less equal | 8 × 3, float64 | 430.0 | 150.0 | 2.87× faster |
| isinf | 3 elements | 388.5 | 135.5 | 2.87× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 8,900.0 | 3,100.0 | 2.87× faster |
| log2 | 1,024 elements | 3,301.5 | 1,149.5 | 2.87× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 800.0 | 2.88× faster |
| array equal | 3 elements | 1,000.0 | 347.0 | 2.88× faster |
| Arguments: index tuple | 512 × 3, float64 | 980.0 | 340.0 | 2.88× faster |
| variable-count repeat | 512 elements, float64, contiguous | 11,250.0 | 3,900.0 | 2.88× faster |
| array equiv | 1,024 elements | 1,652.0 | 571.5 | 2.89× faster |
| log | 1,024 elements | 3,314.5 | 1,146.5 | 2.89× faster |
| Array method: astype | 1,024 elements | 653.8 | 225.7 | 2.90× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,450.0 | 500.0 | 2.90× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 580.0 | 200.0 | 2.90× faster |
| array equal | 1,024 elements | 1,448.0 | 498.5 | 2.90× faster |
| vstack | 3 elements | 1,396.5 | 480.5 | 2.91× faster |
| diag | 3 elements | 778.5 | 267.5 | 2.91× faster |
| intp | scalar 3 | 217.0 | 74.5 | 2.91× faster |
| Arguments: take clip | 512 × 3, float64 | 3,700.0 | 1,270.0 | 2.91× faster |
| sort | 1,024 elements, non-monotonic, repeated | 11,926.5 | 4,093.0 | 2.91× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 554.9 | 190.2 | 2.92× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 8,900.0 | 3,050.0 | 2.92× faster |
| Output reuse: log | 512 × 3, float64 | 4,770.0 | 1,630.0 | 2.93× faster |
| Output reuse: copysign | 8 × 3, float64 | 410.0 | 140.0 | 2.93× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,100.0 | 4,800.0 | 2.94× faster |
| intp | scalar 1,024 | 219.0 | 74.5 | 2.94× faster |
| identity | 32 × 32 | 1,381.5 | 469.5 | 2.94× faster |
| Arguments: unique options | 512 elements | 21,025.0 | 7,140.0 | 2.94× faster |
| Array method: any | 3 elements | 774.5 | 263.0 | 2.94× faster |
| int64 | scalar 1,024 | 219.5 | 74.5 | 2.95× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 271.5 | 92.0 | 2.95× faster |
| Array method: prod | 3 elements | 491.5 | 166.5 | 2.95× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,200.0 | 2,100.0 | 2.95× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,200.0 | 2,100.0 | 2.95× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,800.0 | 2,300.0 | 2.96× faster |
| linspace: endpoint=False | 512 samples | 3,050.0 | 1,030.0 | 2.96× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 12,145.0 | 4,095.0 | 2.97× faster |
| outer | 1,024 elements | 7,800.5 | 2,628.5 | 2.97× faster |
| int64 | scalar 3 | 221.5 | 74.5 | 2.97× faster |
| 3D vector addition | indexed row, tuple as right operand | 584.7 | 196.6 | 2.97× faster |
| unique: return index, return counts, return inverse | 512 elements | 22,550.0 | 7,580.0 | 2.97× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,550.0 | 2,200.0 | 2.98× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,850.0 | 2,300.0 | 2.98× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 564.3 | 189.2 | 2.98× faster |
| Arguments: var correction | 512 × 3, float64 | 13,450.0 | 4,505.0 | 2.99× faster |
| Output reuse: clip | 8 × 3, float64 | 1,315.0 | 440.0 | 2.99× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,385.0 | 4,475.0 | 2.99× faster |
| Array method: sum | 1,024 elements | 630.9 | 210.7 | 2.99× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 586.1 | 195.6 | 3.00× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,555.0 | 4,520.0 | 3.00× faster |
| variable-count repeat | 8 elements, float64, contiguous | 900.0 | 300.0 | 3.00× faster |
| variable-count repeat | 8 elements, int64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 500.0 | 3.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 500.0 | 3.00× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,000.0 | 2,000.0 | 3.00× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,300.0 | 2,100.0 | 3.00× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,300.0 | 2,100.0 | 3.00× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 900.0 | 300.0 | 3.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,200.0 | 400.0 | 3.00× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,500.0 | 500.0 | 3.00× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 900.0 | 300.0 | 3.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 200.0 | 3.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 200.0 | 3.00× faster |
| in-place mod | 3 elements | 600.0 | 200.0 | 3.00× faster |
| in-place bitwise and | 3 elements | 600.0 | 200.0 | 3.00× faster |
| in-place left shift | 3 elements | 600.0 | 200.0 | 3.00× faster |
| Output reuse: greater | 8 × 3, float64 | 420.0 | 140.0 | 3.00× faster |
| Output reuse: greater equal | 8 × 3, float64 | 420.0 | 140.0 | 3.00× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 594.4 | 197.8 | 3.01× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 578.2 | 192.2 | 3.01× faster |
| Output reuse: var | 512 × 3, float64 | 14,065.0 | 4,660.0 | 3.02× faster |
| arctan2 | 1,024 elements | 9,150.4 | 3,030.2 | 3.02× faster |
| 3D vector addition | indexed row, tuple as left operand | 587.1 | 194.4 | 3.02× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,100.0 | 2,350.0 | 3.02× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,800.0 | 2,250.0 | 3.02× faster |
| Arguments: searchsorted right | 8 elements | 665.0 | 220.0 | 3.02× faster |
| log1p | 1,024 elements | 5,127.0 | 1,691.5 | 3.03× faster |
| Output reuse: not equal | 8 × 3, float64 | 425.0 | 140.0 | 3.04× faster |
| Arguments: reshape copy | 8 × 3, float64 | 730.0 | 240.0 | 3.04× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,725.0 | 1,550.0 | 3.05× faster |
| random.rand | 1,024 elements | 3,823.5 | 1,252.5 | 3.05× faster |
| 2D vector addition | indexed row, tuple as left operand | 570.7 | 186.8 | 3.06× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,110.0 | 1,345.0 | 3.06× faster |
| clip | 1,024 elements | 2,021.3 | 660.6 | 3.06× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,900.0 | 1,600.0 | 3.06× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,900.0 | 1,600.0 | 3.06× faster |
| Output reuse: equal | 8 × 3, float64 | 430.0 | 140.0 | 3.07× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,000.0 | 1,300.0 | 3.08× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 590.1 | 191.3 | 3.08× faster |
| isneginf | 1,024 elements | 1,315.5 | 426.0 | 3.09× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,410.0 | 780.0 | 3.09× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,800.0 | 2,200.0 | 3.09× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,350.0 | 760.0 | 3.09× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,500.0 | 2,100.0 | 3.10× faster |
| diff | 1,024 elements | 1,569.5 | 506.5 | 3.10× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,000.0 | 3.10× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,550.0 | 500.0 | 3.10× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,550.0 | 500.0 | 3.10× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,200.0 | 2,000.0 | 3.10× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,900.0 | 1,900.0 | 3.11× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 620.8 | 199.8 | 3.11× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,440.0 | 2,390.0 | 3.11× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 573.8 | 184.3 | 3.11× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 587.7 | 187.9 | 3.13× faster |
| matmul | 3 elements | 521.6 | 166.6 | 3.13× faster |
| reshape | 3 elements | 475.0 | 151.5 | 3.14× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 440.0 | 140.0 | 3.14× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,360.0 | 750.0 | 3.15× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,300.0 | 2,000.0 | 3.15× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 584.7 | 185.6 | 3.15× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,250.0 | 2,300.0 | 3.15× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 492.5 | 155.9 | 3.16× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 950.0 | 300.0 | 3.17× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,810.0 | 570.0 | 3.18× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,620.0 | 510.0 | 3.18× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,685.0 | 530.0 | 3.18× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,590.0 | 500.0 | 3.18× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,940.0 | 610.0 | 3.18× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,940.0 | 610.0 | 3.18× faster |
| vstack | 1,024 elements | 2,096.0 | 656.5 | 3.19× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,600.0 | 500.0 | 3.20× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 500.0 | 3.20× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,600.0 | 500.0 | 3.20× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 500.0 | 3.20× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,600.0 | 500.0 | 3.20× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 500.0 | 3.20× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,600.0 | 500.0 | 3.20× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 500.0 | 3.20× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,600.0 | 500.0 | 3.20× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,200.0 | 2,250.0 | 3.20× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 800.0 | 250.0 | 3.20× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 800.0 | 250.0 | 3.20× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,280.0 | 400.0 | 3.20× faster |
| Output reuse: positive | 512 × 3, float64 | 800.0 | 250.0 | 3.20× faster |
| operator.matmul | 1,024 elements | 929.5 | 290.0 | 3.21× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 619.3 | 193.0 | 3.21× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 461.1 | 143.6 | 3.21× faster |
| cross | 1,024 × 3 | 16,784.0 | 5,216.4 | 3.22× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,770.0 | 550.0 | 3.22× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,450.0 | 1,380.0 | 3.22× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,100.0 | 2,200.0 | 3.23× faster |
| random.rand | 3 elements | 444.0 | 137.5 | 3.23× faster |
| determinant | 32 × 32 | 6,429.2 | 1,988.3 | 3.23× faster |
| Arguments: std correction | 512 × 3, float64 | 14,035.0 | 4,335.0 | 3.24× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,300.0 | 400.0 | 3.25× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,300.0 | 400.0 | 3.25× faster |
| Output reuse: std | 512 × 3, float64 | 14,660.0 | 4,500.0 | 3.26× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,700.0 | 2,050.0 | 3.27× faster |
| positive | 1,024 elements | 653.2 | 199.7 | 3.27× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,200.0 | 2,200.0 | 3.27× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,200.0 | 2,200.0 | 3.27× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,900.0 | 1,800.0 | 3.28× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,950.0 | 1,510.0 | 3.28× faster |
| broadcast arrays | 3 elements | 859.5 | 262.0 | 3.28× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 21,350.0 | 6,500.0 | 3.28× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,300.0 | 700.0 | 3.29× faster |
| Arguments: std ddof | 512 × 3, float64 | 14,265.0 | 4,340.0 | 3.29× faster |
| 3D vector subtraction | existing row, tuple as left operand | 503.0 | 152.8 | 3.29× faster |
| Arguments: std dtype | 512 × 3, float64 | 14,260.0 | 4,330.0 | 3.29× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 470.4 | 142.8 | 3.29× faster |
| trace | 32 × 32 | 768.0 | 233.0 | 3.30× faster |
| diff | 3 elements | 1,308.0 | 396.5 | 3.30× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,650.0 | 500.0 | 3.30× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,650.0 | 500.0 | 3.30× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,450.0 | 740.0 | 3.31× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 467.7 | 140.9 | 3.32× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,500.0 | 450.0 | 3.33× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 300.0 | 3.33× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 508.3 | 152.3 | 3.34× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,700.0 | 2,900.0 | 3.34× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 21,100.0 | 6,300.0 | 3.35× faster |
| 2D vector subtraction | existing row, tuple as left operand | 482.4 | 143.5 | 3.36× faster |
| random.uniform | 1,024 elements | 4,941.5 | 1,469.5 | 3.36× faster |
| repeat | 3 elements | 625.5 | 186.0 | 3.36× faster |
| 3D vector subtraction | existing row, tuple as right operand | 491.8 | 146.1 | 3.37× faster |
| identity | 2 × 2 | 1,085.0 | 321.5 | 3.37× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,700.0 | 800.0 | 3.38× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,790.0 | 530.0 | 3.38× faster |
| trace | 1 × 3 | 741.5 | 219.5 | 3.38× faster |
| unique: return index | 512 elements | 13,420.0 | 3,970.0 | 3.38× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,400.0 | 1,300.0 | 3.38× faster |
| count nonzero | 1,024 elements | 594.0 | 175.5 | 3.38× faster |
| Array protocol: iter | 3 int64 elements | 410.3 | 120.9 | 3.39× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,700.0 | 500.0 | 3.40× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,700.0 | 500.0 | 3.40× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,700.0 | 500.0 | 3.40× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,200.0 | 2,700.0 | 3.41× faster |
| Arguments: astype dtype | 512 × 3, float64 | 920.0 | 270.0 | 3.41× faster |
| integer divide | 3 elements, int64 | 567.2 | 166.4 | 3.41× faster |
| stack | 1,024 elements | 1,909.4 | 559.7 | 3.41× faster |
| Arguments: unique equal nan | 512 elements | 7,850.0 | 2,300.0 | 3.41× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,050.0 | 600.0 | 3.42× faster |
| cumprod | 1,024 elements | 4,382.7 | 1,281.6 | 3.42× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,700.0 | 2,250.0 | 3.42× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 474.9 | 138.1 | 3.44× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,550.0 | 450.0 | 3.44× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,655.0 | 480.0 | 3.45× faster |
| 3D vector addition | existing row, tuple as right operand | 496.3 | 143.9 | 3.45× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,900.0 | 2,000.0 | 3.45× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,900.0 | 2,000.0 | 3.45× faster |
| integer operator.matmul | 3 elements, int64 | 499.4 | 144.7 | 3.45× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,100.0 | 3.45× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,100.0 | 2,055.0 | 3.45× faster |
| 2D vector addition | existing row, tuple as right operand | 492.7 | 142.4 | 3.46× faster |
| 2D vector subtraction | existing row, tuple as right operand | 499.9 | 144.3 | 3.46× faster |
| take | 3 elements | 632.0 | 182.0 | 3.47× faster |
| broadcast arrays | 1,024 elements | 858.5 | 246.5 | 3.48× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 502.5 | 144.2 | 3.48× faster |
| inner | 1,024 elements | 1,019.5 | 292.0 | 3.49× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 501.3 | 143.3 | 3.50× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,150.0 | 900.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,150.0 | 900.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 400.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 700.0 | 200.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 700.0 | 200.0 | 3.50× faster |
| ravel multi index | 3 elements | 696.5 | 198.5 | 3.51× faster |
| moveaxis | 1 × 3 | 1,725.0 | 491.5 | 3.51× faster |
| 2D vector addition | existing row, tuple as left operand | 500.2 | 142.1 | 3.52× faster |
| distance | 1,024 elements | 1,853.5 | 525.6 | 3.53× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 3,900.0 | 1,100.0 | 3.55× faster |
| 3D vector addition | existing row, tuple as left operand | 520.3 | 146.5 | 3.55× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 450.0 | 3.56× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| moveaxis | 16 × 64 | 1,736.0 | 486.0 | 3.57× faster |
| Output reuse: argmin | 8 × 3, float64 | 645.0 | 180.0 | 3.58× faster |
| rollaxis | 1 × 3 | 540.0 | 150.5 | 3.59× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 2,700.0 | 3.59× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 900.0 | 250.0 | 3.60× faster |
| rollaxis | 16 × 64 | 541.0 | 150.0 | 3.61× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 3,030.0 | 840.0 | 3.61× faster |
| Output reuse: stack | 8 × 3, float64 | 1,660.0 | 460.0 | 3.61× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,450.0 | 400.0 | 3.62× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,450.0 | 400.0 | 3.62× faster |
| Arguments: full like shape | 8 × 3, float64 | 890.0 | 245.0 | 3.63× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,910.0 | 1,350.0 | 3.64× faster |
| integer true divide | 3 elements, int64 | 609.4 | 167.5 | 3.64× faster |
| all | 1,024 elements | 1,601.2 | 439.8 | 3.64× faster |
| dot | 1,024 elements | 871.9 | 239.4 | 3.64× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,130.0 | 310.0 | 3.65× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,130.0 | 310.0 | 3.65× faster |
| Output reuse: mean | 512 × 3, float64 | 5,620.0 | 1,540.0 | 3.65× faster |
| arcsinh | 1,024 elements | 6,727.0 | 1,837.5 | 3.66× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| Output reuse: take | 512 × 3, float64 | 3,520.0 | 960.0 | 3.67× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,200.0 | 1,140.0 | 3.68× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 517.5 | 140.1 | 3.69× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,590.0 | 430.0 | 3.70× faster |
| sin | 1,024 elements | 4,346.1 | 1,174.5 | 3.70× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 3,900.0 | 1,050.0 | 3.71× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,790.0 | 480.0 | 3.73× faster |
| Output reuse: prod | 512 × 3, float64 | 4,075.0 | 1,090.0 | 3.74× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 10,500.0 | 2,800.0 | 3.75× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,500.0 | 400.0 | 3.75× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 750.0 | 200.0 | 3.75× faster |
| Arguments: ones like shape | 8 × 3, float64 | 900.0 | 240.0 | 3.75× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,490.0 | 1,190.0 | 3.77× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,700.0 | 450.0 | 3.78× faster |
| Output reuse: argmax | 8 × 3, float64 | 680.0 | 180.0 | 3.78× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,700.0 | 1,240.0 | 3.79× faster |
| Array protocol: repr | 1,024 int64 elements | 15,935.0 | 4,195.7 | 3.80× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,900.0 | 500.0 | 3.80× faster |
| in-place mod | 1,024 elements | 1,900.0 | 500.0 | 3.80× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 875.0 | 230.0 | 3.80× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,050.0 | 800.0 | 3.81× faster |
| where | 3 elements | 535.6 | 140.3 | 3.82× faster |
| argmax | 1,024 elements | 1,216.0 | 318.0 | 3.82× faster |
| squared length | 1,024 elements | 877.0 | 229.3 | 3.82× faster |
| Arguments: take wrap | 512 × 3, float64 | 4,750.0 | 1,240.0 | 3.83× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,300.0 | 600.0 | 3.83× faster |
| vecdot | 3 elements | 468.0 | 122.0 | 3.84× faster |
| interp.unordered | 3 elements | 683.0 | 178.0 | 3.84× faster |
| stack | 3 elements | 1,412.5 | 367.6 | 3.84× faster |
| meshgrid | two 32-element vectors | 7,247.5 | 1,882.0 | 3.85× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,700.0 | 700.0 | 3.86× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,550.0 | 400.0 | 3.88× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,550.0 | 400.0 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,625.0 | 1,450.0 | 3.88× faster |
| full like | 3 elements | 689.5 | 177.5 | 3.88× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,400.0 | 360.0 | 3.89× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,345.0 | 2,660.0 | 3.89× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 585.0 | 150.0 | 3.90× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 3,020.0 | 770.0 | 3.92× faster |
| around | 1,024 elements | 886.0 | 225.0 | 3.94× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,340.0 | 1,350.0 | 3.96× faster |
| integer operator.true divide | 3 elements, int64 | 613.3 | 155.0 | 3.96× faster |
| full | 3 elements | 542.0 | 136.0 | 3.99× faster |
| searchsorted | 3 elements | 618.5 | 155.0 | 3.99× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 450.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 800.0 | 200.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 800.0 | 200.0 | 4.00× faster |
| in-place bitwise xor | 3 elements | 600.0 | 150.0 | 4.00× faster |
| in-place bitwise xor | 1,024 elements | 800.0 | 200.0 | 4.00× faster |
| in-place right shift | 3 elements | 600.0 | 150.0 | 4.00× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,160.0 | 290.0 | 4.00× faster |
| cumsum | 1,024 elements | 4,319.5 | 1,075.0 | 4.02× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,805.0 | 1,680.0 | 4.05× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,100.0 | 1,500.0 | 4.07× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,750.0 | 430.0 | 4.07× faster |
| round | 1,024 elements | 838.1 | 205.8 | 4.07× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,500.0 | 1,350.0 | 4.07× faster |
| isposinf | 1,024 elements | 1,746.0 | 427.5 | 4.08× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,920.0 | 470.0 | 4.09× faster |
| operator.matmul | 3 elements | 499.5 | 122.0 | 4.09× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,650.0 | 400.0 | 4.12× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,300.0 | 800.0 | 4.12× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| sin out | 512 elements | 2,725.0 | 660.0 | 4.13× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,365.0 | 330.0 | 4.14× faster |
| column stack | 1,024 elements | 3,849.5 | 929.5 | 4.14× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,990.0 | 480.0 | 4.15× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 830.0 | 200.0 | 4.15× faster |
| zeros like: dtype=bool | 8 elements | 790.0 | 190.0 | 4.16× faster |
| interp | 3 elements | 670.5 | 161.0 | 4.16× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,750.0 | 900.0 | 4.17× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 13,800.0 | 3,300.0 | 4.18× faster |
| broadcast shapes | 1,024 elements | 855.5 | 204.5 | 4.18× faster |
| broadcast to | 3 elements | 1,521.5 | 362.5 | 4.20× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,270.0 | 540.0 | 4.20× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,240.0 | 530.0 | 4.23× faster |
| broadcast shapes | 3 elements | 862.5 | 204.0 | 4.23× faster |
| broadcast to | 1,024 elements | 1,527.5 | 360.5 | 4.24× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 400.0 | 4.25× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,700.0 | 400.0 | 4.25× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,700.0 | 400.0 | 4.25× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,700.0 | 400.0 | 4.25× faster |
| Array method: all | 3 elements | 690.8 | 162.4 | 4.25× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,420.0 | 800.0 | 4.28× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 700.0 | 4.29× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,860.0 | 430.0 | 4.33× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,600.0 | 600.0 | 4.33× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,520.0 | 350.0 | 4.34× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,225.0 | 510.0 | 4.36× faster |
| hstack | 1,024 elements | 1,525.1 | 349.1 | 4.37× faster |
| log10 | 1,024 elements | 4,993.0 | 1,142.5 | 4.37× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 13,600.0 | 3,100.0 | 4.39× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,845.0 | 420.0 | 4.39× faster |
| nansum | 1,024 elements, finite/NaN | 4,512.0 | 1,025.0 | 4.40× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,650.0 | 600.0 | 4.42× faster |
| Array method: mean | 1,024 elements | 1,653.0 | 372.0 | 4.44× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,000.0 | 450.0 | 4.44× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 400.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 400.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 400.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 400.0 | 4.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 400.0 | 4.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 400.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,700.0 | 600.0 | 4.50× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,700.0 | 600.0 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 900.0 | 200.0 | 4.50× faster |
| ix  | 1,024 elements | 1,541.1 | 342.0 | 4.51× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,685.0 | 370.0 | 4.55× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,650.0 | 800.0 | 4.56× faster |
| Array method: sum | 3 elements | 419.9 | 92.0 | 4.56× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 350.0 | 4.57× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 700.0 | 4.57× faster |
| interp.unordered | 1,024 elements | 49,504.0 | 10,803.0 | 4.58× faster |
| ptp | 1,024 elements | 1,799.5 | 392.5 | 4.58× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,500.0 | 545.0 | 4.59× faster |
| expand dims | 3 elements | 1,063.0 | 231.5 | 4.59× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,305.0 | 500.0 | 4.61× faster |
| fabs | 1,024 elements | 1,632.0 | 353.5 | 4.62× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,850.0 | 400.0 | 4.62× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,700.0 | 800.0 | 4.62× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,970.0 | 640.0 | 4.64× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,200.0 | 1,550.0 | 4.65× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,510.0 | 755.0 | 4.65× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,535.0 | 330.0 | 4.65× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,500.0 | 750.0 | 4.67× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,410.0 | 730.0 | 4.67× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,340.0 | 500.0 | 4.68× faster |
| ravel multi index | 1,024 elements | 3,912.0 | 831.5 | 4.70× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 29,480.0 | 6,260.0 | 4.71× faster |
| ix  | 3 elements | 1,620.9 | 342.9 | 4.73× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,705.0 | 360.0 | 4.74× faster |
| flatnonzero | 3 elements | 1,016.5 | 214.5 | 4.74× faster |
| Array protocol: contains | 1,024 int64 elements | 1,231.1 | 259.4 | 4.75× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 400.0 | 4.75× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 400.0 | 4.75× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 400.0 | 4.75× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 400.0 | 4.75× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 400.0 | 4.75× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 400.0 | 4.75× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 400.0 | 4.75× faster |
| Output reuse: amin | 8 × 3, float64 | 1,290.0 | 270.0 | 4.78× faster |
| argmax | 3 elements | 689.0 | 144.0 | 4.78× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,400.0 | 500.0 | 4.80× faster |
| Output reuse: amax | 8 × 3, float64 | 1,300.0 | 270.0 | 4.81× faster |
| expand dims | 1,024 elements | 1,112.5 | 231.0 | 4.82× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,600.0 | 330.0 | 4.85× faster |
| around | 3 elements | 691.5 | 142.5 | 4.85× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,400.0 | 700.0 | 4.86× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,720.0 | 560.0 | 4.86× faster |
| Array method: any | 1,024 elements | 1,277.5 | 263.0 | 4.86× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,565.0 | 5,880.0 | 4.86× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 25,950.0 | 5,340.0 | 4.86× faster |
| inner | 3 elements | 554.5 | 114.0 | 4.86× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,730.0 | 560.0 | 4.88× faster |
| Output reuse: nanmin | 512 × 3, float64 | 10,040.0 | 2,050.0 | 4.90× faster |
| zeros like | 1,024 elements | 923.9 | 188.4 | 4.90× faster |
| argmin | 3 elements | 695.5 | 141.5 | 4.92× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 14,800.0 | 3,000.0 | 4.93× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 26,550.0 | 5,380.0 | 4.93× faster |
| argsort | 3 elements, non-monotonic | 844.5 | 170.5 | 4.95× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 13,900.0 | 2,800.0 | 4.96× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 13,900.0 | 2,800.0 | 4.96× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,950.0 | 2,800.0 | 4.98× faster |
| nonzero | 1,024 elements | 4,151.5 | 833.0 | 4.98× faster |
| degrees | 1,024 elements | 1,222.8 | 245.3 | 4.98× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,175.0 | 5,050.0 | 4.99× faster |
| sum | 1,024 elements | 1,202.0 | 241.1 | 4.99× faster |
| rad2deg | 1,024 elements | 1,222.6 | 245.1 | 4.99× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| zeros like: dtype=float | 512 elements | 950.0 | 190.0 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,000.0 | 400.0 | 5.00× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 15,100.0 | 3,000.0 | 5.03× faster |
| 2D vector cross product | pre-existing rows | 353.7 | 70.0 | 5.05× faster |
| meshgrid | two 3-element vectors | 6,648.0 | 1,311.0 | 5.07× faster |
| amax | 1,024 elements | 1,010.1 | 198.2 | 5.10× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 14,900.0 | 2,900.0 | 5.14× faster |
| Output reuse: nanmax | 512 × 3, float64 | 10,560.0 | 2,055.0 | 5.14× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,805.0 | 5,010.0 | 5.15× faster |
| std | 1,024 elements | 6,479.0 | 1,256.0 | 5.16× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 15,000.0 | 2,900.0 | 5.17× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 14,500.0 | 2,800.0 | 5.18× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,500.0 | 2,800.0 | 5.18× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,700.0 | 1,100.0 | 5.18× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,630.0 | 1,080.0 | 5.21× faster |
| zeros like: dtype=int | 512 elements | 940.0 | 180.0 | 5.22× faster |
| radians | 1,024 elements | 1,218.5 | 233.3 | 5.22× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 26,825.0 | 5,130.0 | 5.23× faster |
| amin | 1,024 elements | 1,025.5 | 196.1 | 5.23× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 650.0 | 5.23× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 15,200.0 | 2,900.0 | 5.24× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,675.0 | 5,080.0 | 5.25× faster |
| array | 1,024 elements | 22,125.0 | 4,198.0 | 5.27× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,800.0 | 1,100.0 | 5.27× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 15,400.0 | 2,900.0 | 5.31× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,600.0 | 300.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,025.0 | 5,040.0 | 5.36× faster |
| Arguments: interp period | 8 elements | 6,215.0 | 1,155.0 | 5.38× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,400.0 | 1,000.0 | 5.40× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,400.0 | 1,000.0 | 5.40× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,700.0 | 500.0 | 5.40× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,700.0 | 500.0 | 5.40× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,330.0 | 430.0 | 5.42× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,740.0 | 320.0 | 5.44× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,660.0 | 5,080.0 | 5.44× faster |
| deg2rad | 1,024 elements | 1,220.5 | 223.2 | 5.47× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 15,900.0 | 2,900.0 | 5.48× faster |
| flatnonzero | 1,024 elements | 3,404.0 | 619.5 | 5.49× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,500.0 | 1,000.0 | 5.50× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| Output reuse: logical and | 8 × 3, float64 | 990.0 | 180.0 | 5.50× faster |
| round | 3 elements | 627.2 | 112.4 | 5.58× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,350.0 | 600.0 | 5.58× faster |
| 3D vector dot product | pre-existing rows | 417.8 | 74.7 | 5.59× faster |
| argwhere | 1,024 elements | 4,049.3 | 723.8 | 5.59× faster |
| Array method: mean | 3 elements | 1,405.0 | 250.5 | 5.61× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 550.0 | 5.64× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,100.0 | 900.0 | 5.67× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,400.0 | 600.0 | 5.67× faster |
| zeros like: dtype=float | 8 elements | 795.0 | 140.0 | 5.68× faster |
| 2D vector dot product | pre-existing rows | 418.4 | 73.2 | 5.72× faster |
| zeros like: dtype=bool | 512 elements | 860.0 | 150.0 | 5.73× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,300.0 | 400.0 | 5.75× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,995.0 | 520.0 | 5.76× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,370.0 | 410.0 | 5.78× faster |
| zeros like: dtype=int | 8 elements | 810.0 | 140.0 | 5.79× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,800.0 | 1,000.0 | 5.80× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,105.0 | 190.0 | 5.82× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 600.0 | 5.83× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,500.0 | 600.0 | 5.83× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,750.0 | 470.0 | 5.85× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,350.0 | 400.0 | 5.88× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,650.0 | 450.0 | 5.89× faster |
| dot | 3 elements | 420.5 | 70.8 | 5.94× faster |
| Output reuse: sum | 8 × 3, float64 | 1,190.0 | 200.0 | 5.95× faster |
| searchsorted | 1,024 elements | 9,548.5 | 1,599.5 | 5.97× faster |
| argmin | 1,024 elements | 1,218.5 | 204.0 | 5.97× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,400.0 | 400.0 | 6.00× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 850.0 | 6.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,700.0 | 450.0 | 6.00× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,000.0 | 1,000.0 | 6.00× faster |
| in-place bitwise or | 3 elements | 600.0 | 100.0 | 6.00× faster |
| Output reuse: radians | 512 × 3, float64 | 1,750.0 | 290.0 | 6.03× faster |
| cumsum | 3 elements | 896.0 | 147.0 | 6.10× faster |
| ones | 3 elements | 602.3 | 98.5 | 6.11× faster |
| hstack | 3 elements | 1,044.4 | 170.8 | 6.11× faster |
| unique: return index | 8 elements | 2,875.0 | 470.0 | 6.12× faster |
| Output reuse: logical or | 8 × 3, float64 | 980.0 | 160.0 | 6.13× faster |
| Output reuse: prod | 8 × 3, float64 | 1,170.0 | 190.0 | 6.16× faster |
| outer | 3 elements | 1,295.0 | 209.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,550.0 | 250.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,565.0 | 250.0 | 6.26× faster |
| ones like | 3 elements | 851.5 | 136.0 | 6.26× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,830.0 | 290.0 | 6.31× faster |
| unique with inverse indices | 512 elements, int64, reversed | 25,900.0 | 4,100.0 | 6.32× faster |
| random.randint | 1,024 elements | 8,748.0 | 1,378.0 | 6.35× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,080.0 | 170.0 | 6.35× faster |
| diagflat | 32 elements | 2,719.5 | 424.5 | 6.41× faster |
| interp.periodic | 3 elements | 6,868.5 | 1,047.0 | 6.56× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,050.0 | 160.0 | 6.56× faster |
| random.uniform | 3 elements | 1,252.0 | 189.0 | 6.62× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,000.0 | 300.0 | 6.67× faster |
| ptp | 3 elements | 1,496.5 | 223.5 | 6.70× faster |
| tile | 1,024 elements | 2,272.0 | 336.0 | 6.76× faster |
| linspace: dtype=int64 | 8 samples | 3,425.0 | 500.0 | 6.85× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,675.0 | 390.0 | 6.86× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 13,803.0 | 2,009.5 | 6.87× faster |
| Output reuse: any | 8 × 3, float64 | 1,260.0 | 180.0 | 7.00× faster |
| Output reuse: isneginf | 8 × 3, float64 | 910.0 | 130.0 | 7.00× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,120.0 | 160.0 | 7.00× faster |
| prod | 3 elements | 938.0 | 134.0 | 7.00× faster |
| isneginf | 3 elements | 925.0 | 132.0 | 7.01× faster |
| any | 3 elements | 1,176.5 | 167.5 | 7.02× faster |
| Output reuse: all | 8 × 3, float64 | 1,280.0 | 180.0 | 7.11× faster |
| mean | 1,024 elements | 2,040.5 | 285.5 | 7.15× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,600.0 | 500.0 | 7.20× faster |
| zeros like | 3 elements | 746.2 | 103.4 | 7.22× faster |
| clip | 3 elements | 1,264.0 | 173.5 | 7.29× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,855.0 | 390.0 | 7.32× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,320.0 | 180.0 | 7.33× faster |
| 3D vector squared length | pre-existing rows | 450.5 | 61.2 | 7.36× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 500.0 | 7.40× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,700.0 | 500.0 | 7.40× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,520.0 | 1,690.0 | 7.41× faster |
| diagflat | 3 elements | 2,399.5 | 322.5 | 7.44× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,785.0 | 1,710.0 | 7.48× faster |
| linspace: dtype=float64 | 8 samples | 3,000.0 | 400.0 | 7.50× faster |
| indices | 2 × 2 | 1,618.0 | 215.0 | 7.53× faster |
| squared length | 3 elements | 464.6 | 61.5 | 7.55× faster |
| 2D vector squared length | pre-existing rows | 455.2 | 59.8 | 7.61× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,550.0 | 1,630.0 | 7.70× faster |
| linspace: dtype=bool | 8 samples | 3,170.0 | 410.0 | 7.73× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,010.0 | 130.0 | 7.77× faster |
| cumprod | 3 elements | 874.3 | 112.3 | 7.79× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,450.0 | 700.0 | 7.79× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,060.0 | 135.0 | 7.85× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,500.0 | 700.0 | 7.86× faster |
| amax | 3 elements | 890.2 | 109.4 | 8.14× faster |
| amin | 3 elements | 919.6 | 109.7 | 8.38× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,110.0 | 250.0 | 8.44× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,800.0 | 800.0 | 8.50× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,800.0 | 800.0 | 8.50× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,360.0 | 160.0 | 8.50× faster |
| isposinf | 3 elements | 1,200.0 | 140.0 | 8.57× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 300.0 | 8.67× faster |
| sum | 3 elements | 958.9 | 110.6 | 8.67× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,130.0 | 130.0 | 8.69× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,000.0 | 800.0 | 8.75× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,795.0 | 205.0 | 8.76× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,100.0 | 800.0 | 8.88× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,100.0 | 800.0 | 8.88× faster |
| roll | 1,024 elements | 4,027.0 | 449.5 | 8.96× faster |
| Output reuse: any | 512 × 3, float64 | 4,570.0 | 510.0 | 8.96× faster |
| linspace: endpoint=False | 8 samples | 2,600.0 | 290.0 | 8.97× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,810.0 | 200.0 | 9.05× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,250.0 | 800.0 | 9.06× faster |
| linspace: retstep=True | 8 samples | 2,810.0 | 310.0 | 9.06× faster |
| linspace | 1,024 elements | 3,372.0 | 371.0 | 9.09× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,275.0 | 140.0 | 9.11× faster |
| 3D vector squared distance | pre-existing rows | 724.9 | 78.4 | 9.25× faster |
| tile | 3 elements | 1,738.5 | 187.0 | 9.30× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 300.0 | 9.33× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,500.0 | 800.0 | 9.38× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,500.0 | 800.0 | 9.38× faster |
| nansum | 3 elements, finite/NaN | 2,338.0 | 245.0 | 9.54× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,140.0 | 840.0 | 9.69× faster |
| any | 1,024 elements | 1,640.5 | 169.0 | 9.71× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,850.0 | 190.0 | 9.74× faster |
| 3D vector distance | pre-existing rows | 1,135.8 | 114.5 | 9.92× faster |
| distance | 3 elements | 1,136.9 | 113.6 | 10.01× faster |
| mean | 3 elements | 1,673.5 | 166.5 | 10.05× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,335.0 | 230.0 | 10.15× faster |
| linalg.norm | 3 elements | 833.7 | 82.0 | 10.17× faster |
| 2D vector squared distance | pre-existing rows | 724.3 | 71.2 | 10.17× faster |
| squared distance | 3 elements | 759.5 | 74.5 | 10.19× faster |
| random.randint | 3 elements | 2,582.0 | 253.0 | 10.21× faster |
| all | 3 elements | 1,114.6 | 109.0 | 10.23× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,355.0 | 230.0 | 10.24× faster |
| 2D vector distance | pre-existing rows | 1,146.0 | 111.7 | 10.26× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,900.0 | 185.0 | 10.27× faster |
| Output reuse: all | 512 × 3, float64 | 4,900.0 | 470.0 | 10.43× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,300.0 | 600.0 | 10.50× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 14,125.0 | 1,310.0 | 10.78× faster |
| 3D vector length (norm) | pre-existing rows | 864.0 | 77.9 | 11.09× faster |
| determinant | 3 × 3 | 1,587.8 | 142.6 | 11.13× faster |
| 2D vector length (norm) | pre-existing rows | 858.1 | 76.6 | 11.20× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,800.0 | 600.0 | 11.33× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,850.0 | 600.0 | 11.42× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,400.0 | 550.0 | 11.64× faster |
| Output reuse: mean | 8 × 3, float64 | 2,330.0 | 200.0 | 11.65× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,650.0 | 140.0 | 11.79× faster |
| unique: return counts | 8 elements | 4,975.0 | 420.0 | 11.85× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,000.0 | 500.0 | 12.00× faster |
| mean method: out | 512 × 4 × 3, float64 | 26,675.0 | 2,210.0 | 12.07× faster |
| linalg.det | 3 × 3 | 1,643.2 | 135.7 | 12.11× faster |
| Arguments: unique equal nan | 8 elements | 4,870.0 | 400.0 | 12.18× faster |
| unique: return index, return counts, return inverse | 8 elements | 9,060.0 | 740.0 | 12.24× faster |
| Arguments: unique options | 8 elements | 8,600.0 | 700.0 | 12.29× faster |
| Output reuse: var | 8 × 3, float64 | 5,455.0 | 440.0 | 12.40× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,200.0 | 500.0 | 12.40× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 26,730.0 | 2,145.0 | 12.46× faster |
| argwhere | 3 elements | 1,410.3 | 112.0 | 12.59× faster |
| 3D vector normalization | pre-existing rows | 1,325.0 | 104.6 | 12.67× faster |
| normalize | 3 elements | 1,272.0 | 99.3 | 12.81× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,710.0 | 210.0 | 12.90× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,135.0 | 2,100.0 | 12.92× faster |
| mean function: out | 512 × 4 × 3, float64 | 28,555.0 | 2,200.0 | 12.98× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,200.0 | 550.0 | 13.09× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,700.0 | 500.0 | 13.40× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,700.0 | 500.0 | 13.40× faster |
| Output reuse: std | 8 × 3, float64 | 5,765.0 | 430.0 | 13.41× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,020.0 | 150.0 | 13.47× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,800.0 | 500.0 | 13.60× faster |
| nanmin | 3 elements, finite/NaN | 1,774.5 | 130.0 | 13.65× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,520.0 | 550.0 | 13.67× faster |
| roll | 3 elements | 3,752.5 | 272.0 | 13.80× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,900.0 | 500.0 | 13.80× faster |
| nanmax | 3 elements, finite/NaN | 1,716.5 | 123.5 | 13.90× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 7,000.0 | 500.0 | 14.00× faster |
| 2D vector normalization | pre-existing rows | 1,372.6 | 96.7 | 14.19× faster |
| linspace | 3 elements | 2,632.3 | 183.9 | 14.31× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,800.0 | 400.0 | 14.50× faster |
| random.seed | seed value | 1,503.0 | 98.5 | 15.26× faster |
| sum method: out | 512 × 4 × 3, float64 | 26,175.0 | 1,710.0 | 15.31× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 26,435.0 | 1,720.0 | 15.37× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,150.0 | 400.0 | 15.37× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,200.0 | 400.0 | 15.50× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,685.0 | 170.0 | 15.79× faster |
| Arguments: var correction | 8 × 3, float64 | 5,565.0 | 350.0 | 15.90× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 27,195.0 | 1,685.0 | 16.14× faster |
| sum function: out | 512 × 4 × 3, float64 | 25,695.0 | 1,580.0 | 16.26× faster |
| Array protocol: contains | 3 int64 elements | 974.9 | 59.6 | 16.36× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,600.0 | 400.0 | 16.50× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,695.0 | 345.0 | 16.51× faster |
| Arguments: std correction | 8 × 3, float64 | 5,890.0 | 330.0 | 17.85× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,590.0 | 310.0 | 18.03× faster |
| Arguments: std ddof | 8 × 3, float64 | 6,000.0 | 320.0 | 18.75× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,885.0 | 310.0 | 18.98× faster |
| unique | 3 elements | 4,200.0 | 213.8 | 19.64× faster |
| Output reuse: ptp | 512 × 3, float64 | 19,070.0 | 840.0 | 22.70× faster |
| std | 3 elements | 5,280.0 | 227.5 | 23.21× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 194,040.0 | 8,240.0 | 23.55× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 17,790.0 | 730.0 | 24.37× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 21,245.0 | 765.0 | 27.77× faster |
| unique: axis=0, return index | 8 × 2 | 15,315.0 | 530.0 | 28.90× faster |
| isclose | 3 elements | 8,310.0 | 279.0 | 29.78× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 164,375.0 | 5,410.0 | 30.38× faster |
| unique: axis=0, return counts | 8 × 2 | 16,380.0 | 500.0 | 32.76× faster |
| unique: axis=0, return counts | 512 × 2 | 143,640.0 | 3,950.0 | 36.36× faster |
| unique: axis=0, return index | 512 × 2 | 150,280.0 | 3,725.0 | 40.34× faster |
| allclose | 3 elements | 9,446.0 | 181.5 | 52.04× faster |
| 3D vector cross product | pre-existing rows | 10,125.0 | 109.3 | 92.63× faster |
| cross | 3 elements | 10,799.0 | 109.3 | 98.80× faster |
| Array protocol: repr | 3 int64 elements | 11,889.0 | 85.9 | 138.41× faster |
| coplanar | 4 points | 13,329.0 | 70.5 | 189.06× faster |
| coplanar | 1,024 points | 824,251.5 | 991.5 | 831.32× faster |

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

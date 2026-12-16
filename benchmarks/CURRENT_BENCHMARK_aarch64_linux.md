# nvarray full benchmark (aarch64, linux)

**2026-12-16 04:06 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1992/1997**
Median nvarray vs NumPy: **2.55× faster** · Average nvarray vs NumPy: **4.12× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| ascontiguousarray **NumPy wins** | 1,024 elements | 65.5 | 68.5 | 1.05× slower |
| asarray **NumPy wins** | 3 elements | 65.5 | 68.0 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 67.0 | 69.0 | 1.03× slower |
| asarray **NumPy wins** | 1,024 elements | 67.0 | 68.5 | 1.02× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 56.0 | 56.1 | 1.00× slower |
| Array method: tolist | 3 elements | 127.3 | 125.8 | 1.01× faster |
| Array method: tobytes | 1,024 elements | 210.1 | 203.2 | 1.03× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 87,340.6 | 83,945.6 | 1.04× faster |
| Array protocol: len | 1,024 int64 elements | 55.9 | 53.5 | 1.04× faster |
| Array method: tolist | 1,024 elements | 15,747.1 | 14,963.6 | 1.05× faster |
| Array method: tobytes | 3 elements | 96.5 | 89.7 | 1.08× faster |
| Arguments: asarray copy | 8 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 78,165.0 | 71,983.0 | 1.09× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 72,023.5 | 66,266.9 | 1.09× faster |
| Array protocol: reversed | 3 int64 elements | 269.4 | 245.6 | 1.10× faster |
| Array method: reshape | 1,024 elements | 164.6 | 148.7 | 1.11× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,191.4 | 51,376.3 | 1.13× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,224.8 | 1,074.4 | 1.14× faster |
| Array method: tolist.rows | 3 × 3 float64 | 223.0 | 194.0 | 1.15× faster |
| Arguments: array copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Arguments: array copy | 512 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Array method: transpose | 3 elements | 186.5 | 160.0 | 1.17× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,463.4 | 1,230.4 | 1.19× faster |
| Output reuse: square | 512 × 3, float64 | 465.0 | 390.0 | 1.19× faster |
| Array method: transpose | 1,024 elements | 190.0 | 159.0 | 1.19× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 13,395.1 | 11,115.1 | 1.21× faster |
| zeros | 1,024 elements | 202.0 | 166.6 | 1.21× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 500.0 | 400.0 | 1.25× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,050.0 | 10,340.0 | 1.26× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,200.1 | 10,400.1 | 1.27× faster |
| Array method: reshape | 3 elements | 164.7 | 128.7 | 1.28× faster |
| Array method: ravel | 3 elements | 111.9 | 87.1 | 1.28× faster |
| Array method: ravel | 1,024 elements | 111.8 | 87.0 | 1.29× faster |
| Output reuse: sqrt | 512 × 3, float64 | 790.0 | 610.0 | 1.30× faster |
| minimum | 1,024 elements | 434.3 | 331.8 | 1.31× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,310.0 | 990.0 | 1.32× faster |
| nvarray | 3 elements | 128.4 | 96.7 | 1.33× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| diagonal | 32 × 32 | 504.0 | 378.0 | 1.33× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,450.0 | 5,520.0 | 1.35× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 690.0 | 510.0 | 1.35× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,500.0 | 7,000.5 | 1.36× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,403.9 | 1,032.8 | 1.36× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 550.0 | 400.0 | 1.38× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 550.0 | 400.0 | 1.38× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 650.0 | 1.38× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 650.0 | 1.38× faster |
| divide | 1,024 elements | 473.6 | 340.8 | 1.39× faster |
| nvarray | 1,024 elements | 202.9 | 145.9 | 1.39× faster |
| zeros | 3 elements | 128.1 | 92.1 | 1.39× faster |
| square | 1,024 elements | 394.5 | 283.5 | 1.39× faster |
| true divide | 1,024 elements | 481.1 | 345.6 | 1.39× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 780.0 | 560.0 | 1.39× faster |
| empty | 1,024 elements | 163.5 | 117.3 | 1.39× faster |
| random.seed | seed value | 1,334.0 | 953.5 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 1,000.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 700.0 | 500.0 | 1.40× faster |
| Arguments: bincount weights | 8 elements | 380.0 | 270.0 | 1.41× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,350.0 | 6,600.0 | 1.42× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 780.0 | 550.0 | 1.42× faster |
| Output reuse: divmod | 8 × 3, float64 | 810.0 | 570.0 | 1.42× faster |
| count nonzero | 1,024 elements | 515.0 | 362.0 | 1.42× faster |
| logical xor | 1,024 elements | 897.2 | 628.7 | 1.43× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,000.0 | 700.0 | 1.43× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,000.0 | 700.0 | 1.43× faster |
| empty | 3 elements | 124.0 | 86.7 | 1.43× faster |
| float64 | scalar 3 | 123.0 | 86.0 | 1.43× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 780.0 | 545.0 | 1.43× faster |
| integer floor divide | 1,024 elements, int64 | 1,188.6 | 829.7 | 1.43× faster |
| atleast 1d | 3 elements | 205.0 | 142.5 | 1.44× faster |
| bitwise xor | 1,024 elements | 462.2 | 321.1 | 1.44× faster |
| maximum | 1,024 elements | 478.7 | 331.3 | 1.44× faster |
| add | 1,024 elements | 436.8 | 302.1 | 1.45× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 800.0 | 550.0 | 1.45× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 800.0 | 550.0 | 1.45× faster |
| add | 3 elements | 243.5 | 167.0 | 1.46× faster |
| flip | 3 elements | 346.5 | 237.5 | 1.46× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,050.0 | 1,400.0 | 1.46× faster |
| Array method: astype | 1,024 elements | 451.8 | 308.4 | 1.46× faster |
| Output reuse: multiply | 512 × 3, float64 | 630.0 | 430.0 | 1.47× faster |
| multiply | 1,024 elements | 463.2 | 316.0 | 1.47× faster |
| operator.floordiv | 1,024 elements | 1,212.6 | 825.6 | 1.47× faster |
| bitwise or | 1,024 elements | 475.3 | 323.4 | 1.47× faster |
| Arguments: astype dtype | 512 × 3, float64 | 560.0 | 380.0 | 1.47× faster |
| integer less | 1,024 elements, int64 | 404.6 | 274.2 | 1.48× faster |
| Output reuse: degrees | 8 × 3, float64 | 310.0 | 210.0 | 1.48× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 680.0 | 460.0 | 1.48× faster |
| radians | 3 elements | 215.2 | 145.3 | 1.48× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,640.0 | 2,450.1 | 1.49× faster |
| greater | 1,024 elements | 402.0 | 270.5 | 1.49× faster |
| integer divmod | 1,024 elements, int64 | 1,974.6 | 1,328.0 | 1.49× faster |
| Output reuse: round | 512 × 3, float64 | 925.0 | 620.0 | 1.49× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 910.1 | 610.0 | 1.49× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,225.0 | 1,490.0 | 1.49× faster |
| atleast 1d | 1,024 elements | 205.0 | 137.0 | 1.50× faster |
| operator.xor | 1,024 elements | 488.1 | 326.1 | 1.50× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,340.1 | 4,900.0 | 1.50× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| where(condition): 1d | 8 elements | 300.0 | 200.0 | 1.50× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,400.0 | 1,600.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,050.0 | 700.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 400.0 | 1.50× faster |
| in-place power | 3 elements | 600.0 | 400.0 | 1.50× faster |
| integer operator.less | 1,024 elements, int64 | 422.1 | 281.2 | 1.50× faster |
| Output reuse: hypot | 512 × 3, float64 | 5,260.1 | 3,495.0 | 1.51× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,753.7 | 1,827.6 | 1.51× faster |
| Arguments: transpose axes | 512 × 3, float64 | 430.0 | 285.0 | 1.51× faster |
| sqrt | 1,024 elements | 604.4 | 400.5 | 1.51× faster |
| float64 | scalar 1,024 | 123.5 | 81.5 | 1.52× faster |
| Output reuse: isfinite | 512 × 3, float64 | 440.0 | 290.0 | 1.52× faster |
| flip | 1,024 elements | 352.0 | 230.5 | 1.53× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 850.5 | 1.53× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,300.0 | 850.0 | 1.53× faster |
| isinf | 1,024 elements | 369.5 | 241.5 | 1.53× faster |
| isnan | 1,024 elements | 375.0 | 245.0 | 1.53× faster |
| less | 1,024 elements | 405.2 | 264.4 | 1.53× faster |
| integer subtract | 1,024 elements, int64 | 461.4 | 300.8 | 1.53× faster |
| Output reuse: add | 512 × 3, float64 | 630.0 | 410.0 | 1.54× faster |
| integer greater | 1,024 elements, int64 | 396.6 | 258.1 | 1.54× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,260.1 | 820.0 | 1.54× faster |
| power | 3 elements | 272.2 | 177.1 | 1.54× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,110.0 | 3,970.0 | 1.54× faster |
| random.rand | 1,024 elements | 3,804.0 | 2,471.5 | 1.54× faster |
| pow | 3 elements | 269.6 | 175.0 | 1.54× faster |
| Arguments: empty like shape | 8 × 3, float64 | 340.0 | 220.0 | 1.55× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,120.1 | 3,950.0 | 1.55× faster |
| equal | 1,024 elements | 421.0 | 271.7 | 1.55× faster |
| mod | 3 elements | 252.3 | 162.8 | 1.55× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,800.0 | 1.56× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,800.0 | 1.56× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 700.0 | 450.0 | 1.56× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 450.0 | 1.56× faster |
| integer greater equal | 1,024 elements, int64 | 400.9 | 257.7 | 1.56× faster |
| integer less equal | 1,024 elements, int64 | 402.7 | 258.8 | 1.56× faster |
| deg2rad | 3 elements | 215.2 | 138.3 | 1.56× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 9,500.0 | 6,100.0 | 1.56× faster |
| greater equal | 1,024 elements | 402.8 | 258.2 | 1.56× faster |
| Array method: copy | 3 elements | 167.8 | 107.5 | 1.56× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 2,050.0 | 1.56× faster |
| Output reuse: subtract | 512 × 3, float64 | 640.0 | 410.0 | 1.56× faster |
| var | 1,024 elements | 5,830.0 | 3,731.5 | 1.56× faster |
| operator.divmod | 1,024 elements | 2,123.4 | 1,356.2 | 1.57× faster |
| power | 1,024 elements | 7,219.9 | 4,611.2 | 1.57× faster |
| remainder | 3 elements | 268.6 | 171.5 | 1.57× faster |
| sqrt out | 512 elements | 470.0 | 300.0 | 1.57× faster |
| Array method: flatten | 3 elements | 171.8 | 109.5 | 1.57× faster |
| arctan | 1,024 elements | 3,454.0 | 2,200.5 | 1.57× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,400.0 | 1.57× faster |
| integer equal | 1,024 elements, int64 | 411.0 | 261.1 | 1.57× faster |
| Output reuse: radians | 8 × 3, float64 | 315.0 | 200.0 | 1.58× faster |
| Arguments: bincount weights | 512 elements | 930.0 | 590.0 | 1.58× faster |
| Array method: all | 1,024 elements | 771.5 | 488.9 | 1.58× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,000.0 | 7,600.0 | 1.58× faster |
| Output reuse: arctan | 512 × 3, float64 | 4,960.0 | 3,140.0 | 1.58× faster |
| degrees | 3 elements | 217.5 | 137.6 | 1.58× faster |
| var | 3 elements | 5,037.5 | 3,185.5 | 1.58× faster |
| iterable | 3 elements | 111.5 | 70.5 | 1.58× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 600.0 | 1.58× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 600.0 | 1.58× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 600.0 | 1.58× faster |
| rad2deg | 3 elements | 219.2 | 138.0 | 1.59× faster |
| Output reuse: isnan | 512 × 3, float64 | 445.0 | 280.0 | 1.59× faster |
| indices | 32 × 32 | 2,375.5 | 1,494.5 | 1.59× faster |
| subtract | 3 elements | 255.1 | 160.4 | 1.59× faster |
| integer operator.greater | 1,024 elements, int64 | 417.0 | 261.5 | 1.59× faster |
| Array protocol: unpickle | 3 int64 elements | 2,507.5 | 1,572.4 | 1.59× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 15,500.0 | 9,700.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| Output reuse: signbit | 512 × 3, float64 | 400.0 | 250.0 | 1.60× faster |
| bincount | 3 elements | 241.0 | 150.5 | 1.60× faster |
| integer operator.less equal | 1,024 elements, int64 | 443.8 | 276.8 | 1.60× faster |
| Array method: copy | 1,024 elements | 320.9 | 199.8 | 1.61× faster |
| Arguments: transpose axes | 8 × 3, float64 | 450.0 | 280.0 | 1.61× faster |
| Output reuse: isinf | 512 × 3, float64 | 450.0 | 280.0 | 1.61× faster |
| floor divide | 1,024 elements | 4,850.2 | 3,009.8 | 1.61× faster |
| bitwise and | 1,024 elements | 494.2 | 306.5 | 1.61× faster |
| integer multiply | 1,024 elements, int64 | 603.3 | 373.5 | 1.62× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,050.0 | 650.0 | 1.62× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,050.0 | 650.0 | 1.62× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,050.0 | 650.0 | 1.62× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,700.0 | 2,900.0 | 1.62× faster |
| iterable | 1,024 elements | 113.5 | 70.0 | 1.62× faster |
| integer operator.subtract | 1,024 elements, int64 | 487.7 | 300.2 | 1.62× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 800.0 | 1.62× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| array | 3 elements | 234.2 | 143.9 | 1.63× faster |
| Output reuse: divide | 512 × 3, float64 | 700.0 | 430.0 | 1.63× faster |
| less equal | 1,024 elements | 431.1 | 264.5 | 1.63× faster |
| sin out | 8 elements | 310.0 | 190.0 | 1.63× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 550.5 | 1.63× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,600.0 | 2,200.0 | 1.64× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,600.0 | 2,200.0 | 1.64× faster |
| Output reuse: arctan | 8 × 3, float64 | 360.0 | 220.0 | 1.64× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,750.0 | 2,900.0 | 1.64× faster |
| Array method: flatten | 1,024 elements | 327.6 | 199.9 | 1.64× faster |
| pow | 1,024 elements | 7,321.5 | 4,457.0 | 1.64× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,150.0 | 700.0 | 1.64× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,150.0 | 700.0 | 1.64× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,700.0 | 5,900.0 | 1.64× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,700.0 | 5,900.0 | 1.64× faster |
| integer operator.greater equal | 1,024 elements, int64 | 435.5 | 264.3 | 1.65× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 11,700.5 | 7,100.0 | 1.65× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 380.0 | 230.0 | 1.65× faster |
| integer minimum | 1,024 elements, int64 | 425.4 | 257.2 | 1.65× faster |
| where(condition): 2d | 8 × 2 | 480.0 | 290.0 | 1.66× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,800.0 | 5,900.0 | 1.66× faster |
| 3D vector component-wise multiplication | pre-existing rows | 267.4 | 160.8 | 1.66× faster |
| multiply | 3 elements | 255.8 | 153.6 | 1.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,000.0 | 600.0 | 1.67× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 900.0 | 1.67× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,850.5 | 5,900.0 | 1.67× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 217.1 | 129.8 | 1.67× faster |
| Arguments: empty like shape | 512 × 3, float64 | 360.0 | 215.0 | 1.67× faster |
| integer operator.not equal | 1,024 elements, int64 | 464.0 | 277.0 | 1.68× faster |
| Output reuse: abs | 512 × 3, float64 | 470.0 | 280.0 | 1.68× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 493.0 | 293.7 | 1.68× faster |
| around.decimals | 1,024 elements | 2,112.0 | 1,257.0 | 1.68× faster |
| integer not equal | 1,024 elements, int64 | 457.4 | 272.0 | 1.68× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,700.0 | 2,200.0 | 1.68× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 370.0 | 220.0 | 1.68× faster |
| 3D vector addition | pre-existing rows | 268.1 | 159.4 | 1.68× faster |
| integer operator.equal | 1,024 elements, int64 | 446.8 | 265.0 | 1.69× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,970.0 | 4,130.0 | 1.69× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 650.0 | 1.69× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 650.0 | 1.69× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 650.0 | 1.69× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,555.1 | 9,170.1 | 1.70× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 850.0 | 500.0 | 1.70× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 850.0 | 500.0 | 1.70× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,700.0 | 1,000.0 | 1.70× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,700.0 | 1,000.0 | 1.70× faster |
| floor divide | 3 elements | 259.1 | 152.3 | 1.70× faster |
| Output reuse: rint | 512 × 3, float64 | 460.0 | 270.0 | 1.70× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,200.5 | 5,400.0 | 1.70× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 2,050.0 | 1.71× faster |
| integer operator.multiply | 1,024 elements, int64 | 636.8 | 372.9 | 1.71× faster |
| Output reuse: maximum | 512 × 3, float64 | 890.0 | 520.0 | 1.71× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,400.0 | 1.71× faster |
| arcsin | 1,024 elements | 4,091.5 | 2,386.5 | 1.71× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,350.0 | 1,950.0 | 1.72× faster |
| integer maximum | 1,024 elements, int64 | 425.8 | 247.3 | 1.72× faster |
| isfinite | 1,024 elements | 356.5 | 207.0 | 1.72× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 500.0 | 290.0 | 1.72× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 500.0 | 290.0 | 1.72× faster |
| 2D vector addition | pre-existing rows | 265.2 | 153.8 | 1.72× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 535.8 | 310.4 | 1.73× faster |
| Arguments: fromiter count | 8 Python integers | 570.0 | 330.0 | 1.73× faster |
| Output reuse: arcsin | 8 × 3, float64 | 380.0 | 220.0 | 1.73× faster |
| Output reuse: minimum | 512 × 3, float64 | 900.0 | 520.0 | 1.73× faster |
| fmin | 1,024 elements | 467.0 | 269.0 | 1.74× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 1,900.0 | 1.74× faster |
| 2D vector component-wise multiplication | pre-existing rows | 266.3 | 153.2 | 1.74× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,050.0 | 5,200.0 | 1.74× faster |
| Output reuse: trunc | 512 × 3, float64 | 470.0 | 270.0 | 1.74× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,950.0 | 1,120.0 | 1.74× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,400.0 | 800.0 | 1.75× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,050.0 | 600.0 | 1.75× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,050.0 | 600.0 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,100.5 | 5,200.0 | 1.75× faster |
| round.decimals | 1,024 elements | 2,190.0 | 1,251.0 | 1.75× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,200.0 | 3,540.1 | 1.75× faster |
| Array method: min | 1,024 elements | 446.1 | 254.6 | 1.75× faster |
| fabs | 3 elements | 238.5 | 136.0 | 1.75× faster |
| fmax | 1,024 elements | 471.0 | 268.5 | 1.75× faster |
| arcsinh | 1,024 elements | 7,088.6 | 4,039.0 | 1.76× faster |
| 2D vector subtraction | pre-existing rows | 279.5 | 159.0 | 1.76× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,535.5 | 2,576.7 | 1.76× faster |
| integer add | 1,024 elements, int64 | 458.7 | 260.5 | 1.76× faster |
| not equal | 1,024 elements | 464.5 | 263.2 | 1.76× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,520.1 | 5,950.1 | 1.77× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 12,300.0 | 6,950.0 | 1.77× faster |
| logical or | 1,024 elements | 751.0 | 424.1 | 1.77× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 390.0 | 220.0 | 1.77× faster |
| Output reuse: log1p | 8 × 3, float64 | 390.0 | 220.0 | 1.77× faster |
| logical and | 1,024 elements | 757.2 | 427.0 | 1.77× faster |
| trunc | 3 elements | 239.5 | 135.0 | 1.77× faster |
| integer add | 3 elements, int64 | 242.4 | 136.6 | 1.77× faster |
| signbit | 1,024 elements | 339.0 | 191.0 | 1.77× faster |
| Output reuse: exp | 8 × 3, float64 | 355.0 | 200.0 | 1.77× faster |
| take | 1,024 elements | 1,394.5 | 785.5 | 1.78× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 450.0 | 1.78× faster |
| Output reuse: clip | 512 × 3, float64 | 1,835.0 | 1,030.0 | 1.78× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 410.0 | 230.0 | 1.78× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 500.0 | 280.0 | 1.79× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 590.0 | 330.0 | 1.79× faster |
| frombuffer.writable | 1,024 elements | 186.0 | 104.0 | 1.79× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 610.0 | 340.0 | 1.79× faster |
| true divide | 3 elements | 237.8 | 132.5 | 1.79× faster |
| frombuffer.writable | 3 elements | 185.0 | 103.0 | 1.80× faster |
| unique: return counts | 512 elements | 7,245.0 | 4,030.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 900.0 | 500.0 | 1.80× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,500.0 | 1.80× faster |
| Output reuse: log | 8 × 3, float64 | 360.1 | 200.0 | 1.80× faster |
| arctan2 | 3 elements | 257.0 | 142.3 | 1.81× faster |
| operator.divmod | 3 elements | 584.8 | 323.8 | 1.81× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 470.0 | 260.0 | 1.81× faster |
| Output reuse: floor | 512 × 3, float64 | 470.0 | 260.0 | 1.81× faster |
| Output reuse: ceil | 512 × 3, float64 | 470.0 | 260.0 | 1.81× faster |
| 3D vector subtraction | pre-existing rows | 279.8 | 154.7 | 1.81× faster |
| Arguments: tobytes order | 8 × 3, float64 | 290.0 | 160.0 | 1.81× faster |
| sqrt out | 8 elements | 290.1 | 160.0 | 1.81× faster |
| divide | 3 elements | 237.9 | 131.2 | 1.81× faster |
| Output reuse: negative | 512 × 3, float64 | 490.0 | 270.0 | 1.81× faster |
| integer pow | 1,024 elements, int64 | 1,483.3 | 816.9 | 1.82× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| integer power | 1,024 elements, int64 | 1,504.1 | 821.0 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| in-place bitwise and | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| in-place bitwise or | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| in-place bitwise xor | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| Arguments: take clip | 512 × 3, float64 | 1,870.0 | 1,020.0 | 1.83× faster |
| Output reuse: vecdot | 8 × 3, float64 | 550.0 | 300.0 | 1.83× faster |
| arcsinh | 3 elements | 251.5 | 137.0 | 1.84× faster |
| rint | 1,024 elements | 385.0 | 209.5 | 1.84× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 1,900.0 | 1.84× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 1,900.0 | 1.84× faster |
| ndim | 1,024 elements | 159.5 | 86.5 | 1.84× faster |
| integer divmod | 3 elements, int64 | 542.5 | 294.1 | 1.84× faster |
| logical not | 1,024 elements | 675.9 | 366.2 | 1.85× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 650.0 | 1.85× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,300.0 | 1.85× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,330.0 | 720.0 | 1.85× faster |
| integer subtract | 3 elements, int64 | 238.5 | 128.9 | 1.85× faster |
| Output reuse: greater equal | 512 × 3, float64 | 620.0 | 335.0 | 1.85× faster |
| Output reuse: expm1 | 8 × 3, float64 | 380.0 | 205.0 | 1.85× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 700.0 | 1.86× faster |
| integer multiply | 3 elements, int64 | 241.6 | 130.0 | 1.86× faster |
| fmax | 3 elements | 276.0 | 148.5 | 1.86× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 10,050.0 | 5,400.0 | 1.86× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,620.0 | 870.0 | 1.86× faster |
| Output reuse: tan | 512 × 3, float64 | 5,810.0 | 3,120.0 | 1.86× faster |
| concatenate | 1,024 elements | 696.5 | 374.0 | 1.86× faster |
| sinh | 3 elements | 251.5 | 135.0 | 1.86× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,050.0 | 1,100.0 | 1.86× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 625.0 | 335.0 | 1.87× faster |
| fmin | 3 elements | 277.5 | 148.5 | 1.87× faster |
| log1p | 3 elements | 243.0 | 130.0 | 1.87× faster |
| integer divide | 1,024 elements, int64 | 1,193.6 | 638.5 | 1.87× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 10,100.0 | 5,400.0 | 1.87× faster |
| Array method: max | 1,024 elements | 440.4 | 235.1 | 1.87× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 750.0 | 400.0 | 1.88× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 800.0 | 1.88× faster |
| Output reuse: sign | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: square | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 6,450.0 | 1.88× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,940.1 | 4,230.0 | 1.88× faster |
| logical xor | 3 elements | 247.8 | 132.0 | 1.88× faster |
| empty like | 3 elements | 206.5 | 110.0 | 1.88× faster |
| Array method: astype | 3 elements | 230.1 | 122.3 | 1.88× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,390.0 | 1,270.0 | 1.88× faster |
| integer negative | 1,024 elements, int64 | 361.4 | 192.0 | 1.88× faster |
| ndim | 3 elements | 160.0 | 85.0 | 1.88× faster |
| fmin.different | 1,024 elements | 450.0 | 238.5 | 1.89× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 2,700.0 | 1.89× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,200.0 | 5,400.0 | 1.89× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,200.0 | 5,400.0 | 1.89× faster |
| trunc | 1,024 elements | 397.5 | 210.0 | 1.89× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 500.0 | 1.90× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 500.0 | 1.90× faster |
| in-place power | 1,024 elements | 950.0 | 500.0 | 1.90× faster |
| Output reuse: sign | 512 × 3, float64 | 950.1 | 500.0 | 1.90× faster |
| subtract | 1,024 elements | 449.8 | 236.4 | 1.90× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,200.0 | 2,200.0 | 1.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 840.0 | 440.0 | 1.91× faster |
| Output reuse: greater | 512 × 3, float64 | 630.0 | 330.0 | 1.91× faster |
| Output reuse: fmin | 512 × 3, float64 | 880.0 | 460.0 | 1.91× faster |
| Output reuse: exp | 512 × 3, float64 | 4,600.0 | 2,400.1 | 1.92× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,250.0 | 1.92× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,200.0 | 2,700.0 | 1.93× faster |
| Arguments: astype dtype | 8 × 3, float64 | 270.0 | 140.0 | 1.93× faster |
| atleast 2d | 1,024 elements | 374.5 | 194.0 | 1.93× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,500.0 | 1.93× faster |
| Output reuse: floor | 8 × 3, float64 | 290.0 | 150.0 | 1.93× faster |
| Output reuse: rint | 8 × 3, float64 | 290.0 | 150.0 | 1.93× faster |
| Output reuse: fmax | 512 × 3, float64 | 890.0 | 460.0 | 1.93× faster |
| integer operator.add | 1,024 elements, int64 | 503.1 | 259.9 | 1.94× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,220.0 | 630.0 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| Output reuse: logical not | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| rint | 3 elements | 238.5 | 123.0 | 1.94× faster |
| random.uniform | 1,024 elements | 4,822.0 | 2,486.5 | 1.94× faster |
| Output reuse: equal | 512 × 3, float64 | 640.0 | 330.0 | 1.94× faster |
| Output reuse: less | 512 × 3, float64 | 640.0 | 330.0 | 1.94× faster |
| Output reuse: less equal | 512 × 3, float64 | 640.0 | 330.0 | 1.94× faster |
| abs | 1,024 elements | 387.9 | 200.0 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,300.0 | 1,700.0 | 1.94× faster |
| bitwise or | 3 elements | 242.5 | 124.8 | 1.94× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 371.5 | 191.0 | 1.95× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 915.1 | 470.0 | 1.95× faster |
| Output reuse: log2 | 8 × 3, float64 | 370.0 | 190.0 | 1.95× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,100.5 | 5,700.0 | 1.95× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,287.3 | 661.0 | 1.95× faster |
| left shift | 3 elements | 244.7 | 125.4 | 1.95× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,100.0 | 2,100.0 | 1.95× faster |
| fromiter | 3 elements | 434.0 | 222.0 | 1.95× faster |
| bitwise xor | 3 elements | 240.8 | 123.0 | 1.96× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,350.0 | 1,200.0 | 1.96× faster |
| integer true divide | 1,024 elements, int64 | 1,260.1 | 643.3 | 1.96× faster |
| log10 | 3 elements | 246.0 | 125.5 | 1.96× faster |
| diagonal | 1 × 3 | 504.0 | 257.0 | 1.96× faster |
| logical or | 3 elements | 252.7 | 128.8 | 1.96× faster |
| hypot | 3 elements | 243.6 | 124.1 | 1.96× faster |
| integer operator.negative | 1,024 elements, int64 | 377.3 | 192.1 | 1.96× faster |
| right shift | 3 elements | 249.7 | 126.8 | 1.97× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,000.0 | 6,600.0 | 1.97× faster |
| square | 3 elements | 235.5 | 119.5 | 1.97× faster |
| minimum | 3 elements | 246.8 | 125.2 | 1.97× faster |
| integer power | 3 elements, int64 | 253.4 | 128.5 | 1.97× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 10,850.0 | 5,500.0 | 1.97× faster |
| integer operator.power | 1,024 elements, int64 | 1,613.3 | 816.1 | 1.98× faster |
| exp | 1,024 elements | 3,224.0 | 1,628.5 | 1.98× faster |
| integer operator.subtract | 3 elements, int64 | 265.4 | 134.0 | 1.98× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,900.0 | 5,500.0 | 1.98× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,100.0 | 5,600.0 | 1.98× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 5,600.0 | 1.98× faster |
| where(condition): 1d | 512 elements | 1,130.1 | 570.0 | 1.98× faster |
| Array protocol: pickle | 3 int64 elements | 3,904.2 | 1,965.1 | 1.99× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 16,200.0 | 8,150.0 | 1.99× faster |
| log1p | 1,024 elements | 5,018.5 | 2,523.0 | 1.99× faster |
| absolute | 1,024 elements | 387.4 | 194.6 | 1.99× faster |
| integer pow | 3 elements, int64 | 243.7 | 122.4 | 1.99× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,330.0 | 3,680.1 | 1.99× faster |
| maximum | 3 elements | 250.8 | 125.9 | 1.99× faster |
| integer operator.power | 3 elements, int64 | 263.8 | 132.3 | 1.99× faster |
| arcsin | 3 elements | 244.5 | 122.5 | 2.00× faster |
| bitwise and | 3 elements | 244.8 | 122.5 | 2.00× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,800.0 | 5,400.0 | 2.00× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,800.0 | 5,400.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 550.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 550.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 550.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,400.0 | 700.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 550.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 550.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 550.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 800.0 | 400.0 | 2.00× faster |
| in-place floor divide | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place mod | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise and | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise or | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise xor | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place left shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place right shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| Output reuse: abs | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: negative | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: positive | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: sqrt | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: cos | 8 × 3, float64 | 380.0 | 190.0 | 2.00× faster |
| Output reuse: sinh | 8 × 3, float64 | 440.0 | 220.0 | 2.00× faster |
| Output reuse: trunc | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: isnan | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: power | 512 × 3, float64 | 10,675.0 | 5,330.1 | 2.00× faster |
| expm1 | 3 elements | 242.5 | 121.0 | 2.00× faster |
| signbit | 3 elements | 238.5 | 119.0 | 2.00× faster |
| copysign | 3 elements | 283.0 | 141.0 | 2.01× faster |
| exp | 3 elements | 237.5 | 118.0 | 2.01× faster |
| integer operator.add | 3 elements, int64 | 277.5 | 137.5 | 2.02× faster |
| copy | 1,024 elements | 464.5 | 230.0 | 2.02× faster |
| isinf | 3 elements | 239.5 | 118.5 | 2.02× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 890.0 | 440.0 | 2.02× faster |
| floor | 1,024 elements | 379.0 | 187.2 | 2.02× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,700.0 | 10,200.0 | 2.03× faster |
| log | 3 elements | 241.5 | 119.0 | 2.03× faster |
| integer remainder | 3 elements, int64 | 238.6 | 117.5 | 2.03× faster |
| atleast 2d | 3 elements | 398.5 | 196.0 | 2.03× faster |
| log2 | 3 elements | 241.0 | 118.5 | 2.03× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,505.0 | 740.0 | 2.03× faster |
| Output reuse: isinf | 8 × 3, float64 | 295.0 | 145.0 | 2.03× faster |
| squeeze | 1 × 16 × 64 | 234.0 | 115.0 | 2.03× faster |
| logical and | 3 elements | 255.6 | 125.6 | 2.04× faster |
| logical not | 3 elements | 219.5 | 107.8 | 2.04× faster |
| arctan | 3 elements | 242.5 | 119.0 | 2.04× faster |
| Output reuse: floor divide | 8 × 3, float64 | 530.0 | 260.0 | 2.04× faster |
| integer operator.multiply | 3 elements, int64 | 265.1 | 130.0 | 2.04× faster |
| Output reuse: remainder | 8 × 3, float64 | 510.0 | 250.0 | 2.04× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,450.0 | 1,200.0 | 2.04× faster |
| sign | 1,024 elements | 703.7 | 344.2 | 2.04× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 410.0 | 200.0 | 2.05× faster |
| Output reuse: tan | 8 × 3, float64 | 390.0 | 190.0 | 2.05× faster |
| isfinite | 3 elements | 244.5 | 119.0 | 2.05× faster |
| isnan | 3 elements | 245.0 | 119.0 | 2.06× faster |
| integer mod | 3 elements, int64 | 241.3 | 117.2 | 2.06× faster |
| integer less | 3 elements, int64 | 245.8 | 119.2 | 2.06× faster |
| operator.right shift | 3 elements | 272.0 | 131.9 | 2.06× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,300.0 | 1,600.0 | 2.06× faster |
| less | 3 elements | 249.2 | 120.8 | 2.06× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,095.0 | 530.0 | 2.07× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,100.0 | 1,500.0 | 2.07× faster |
| sin | 3 elements | 220.6 | 106.5 | 2.07× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 1,400.0 | 2.07× faster |
| tan | 3 elements | 219.8 | 106.1 | 2.07× faster |
| integer less equal | 3 elements, int64 | 243.3 | 117.2 | 2.08× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| fmin.different | 3 elements | 242.5 | 116.5 | 2.08× faster |
| 3D vector component-wise division | pre-existing rows | 271.7 | 130.5 | 2.08× faster |
| tan | 1,024 elements | 4,360.9 | 2,094.2 | 2.08× faster |
| integer equal | 3 elements, int64 | 246.0 | 118.1 | 2.08× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,250.0 | 600.0 | 2.08× faster |
| cos | 3 elements | 221.9 | 106.5 | 2.08× faster |
| integer floor divide | 3 elements, int64 | 254.8 | 122.2 | 2.09× faster |
| sqrt | 3 elements | 210.1 | 100.6 | 2.09× faster |
| ceil | 1,024 elements | 371.6 | 177.9 | 2.09× faster |
| negative | 1,024 elements | 396.6 | 189.8 | 2.09× faster |
| concatenate | 3 elements | 396.0 | 189.5 | 2.09× faster |
| arccos | 3 elements | 222.0 | 106.2 | 2.09× faster |
| expm1 | 1,024 elements | 3,887.5 | 1,859.5 | 2.09× faster |
| right shift | 1,024 elements | 539.8 | 258.2 | 2.09× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| Output reuse: not equal | 512 × 3, float64 | 690.0 | 330.0 | 2.09× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,050.0 | 500.0 | 2.10× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,050.0 | 500.0 | 2.10× faster |
| integer greater equal | 3 elements, int64 | 245.6 | 116.9 | 2.10× faster |
| left shift | 1,024 elements | 512.2 | 243.5 | 2.10× faster |
| operator.floordiv | 3 elements | 260.0 | 123.6 | 2.10× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,101.0 | 5,750.5 | 2.10× faster |
| Output reuse: arccos | 8 × 3, float64 | 400.0 | 190.0 | 2.11× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 400.0 | 190.0 | 2.11× faster |
| Output reuse: ceil | 8 × 3, float64 | 295.0 | 140.0 | 2.11× faster |
| Output reuse: signbit | 8 × 3, float64 | 295.0 | 140.0 | 2.11× faster |
| Output reuse: invert | 8 × 3, int64 | 295.0 | 140.0 | 2.11× faster |
| Output reuse: sin | 8 × 3, float64 | 390.0 | 185.0 | 2.11× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 13,500.0 | 6,400.0 | 2.11× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,750.5 | 3,200.0 | 2.11× faster |
| integer greater | 3 elements, int64 | 243.7 | 115.5 | 2.11× faster |
| 2D vector component-wise division | pre-existing rows | 270.9 | 128.1 | 2.11× faster |
| integer minimum | 3 elements, int64 | 237.6 | 112.3 | 2.12× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,700.0 | 2.12× faster |
| not equal | 3 elements | 259.9 | 122.7 | 2.12× faster |
| integer positive | 3 elements, int64 | 226.1 | 106.7 | 2.12× faster |
| integer not equal | 3 elements, int64 | 249.2 | 117.6 | 2.12× faster |
| equal | 3 elements | 247.1 | 116.5 | 2.12× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,000.0 | 4,700.0 | 2.13× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,065.0 | 500.0 | 2.13× faster |
| bitwise invert | 3 elements | 217.8 | 102.2 | 2.13× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 11,300.0 | 5,300.0 | 2.13× faster |
| greater equal | 3 elements | 261.3 | 122.4 | 2.13× faster |
| operator.xor | 3 elements | 262.8 | 123.0 | 2.14× faster |
| Output reuse: isfinite | 8 × 3, float64 | 300.0 | 140.0 | 2.14× faster |
| operator.left shift | 3 elements | 268.2 | 125.1 | 2.14× faster |
| column stack | 1,024 elements | 1,688.5 | 787.0 | 2.15× faster |
| integer operator.remainder | 3 elements, int64 | 263.5 | 122.7 | 2.15× faster |
| Output reuse: power | 8 × 3, float64 | 580.0 | 270.0 | 2.15× faster |
| positive | 3 elements | 229.1 | 106.6 | 2.15× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 10,750.5 | 5,000.0 | 2.15× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,800.0 | 1,300.0 | 2.15× faster |
| Output reuse: log10 | 8 × 3, float64 | 410.0 | 190.0 | 2.16× faster |
| bitwise not | 3 elements | 216.7 | 100.4 | 2.16× faster |
| less equal | 3 elements | 251.6 | 116.5 | 2.16× faster |
| greater | 3 elements | 261.3 | 120.9 | 2.16× faster |
| integer maximum | 3 elements, int64 | 240.0 | 111.0 | 2.16× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,300.0 | 600.0 | 2.17× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,300.0 | 600.0 | 2.17× faster |
| frombuffer | 3 elements | 221.0 | 102.0 | 2.17× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,750.0 | 2.17× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,950.0 | 5,500.0 | 2.17× faster |
| Output reuse: expm1 | 512 × 3, float64 | 5,830.1 | 2,680.0 | 2.18× faster |
| Output reuse: invert | 512 × 3, int64 | 610.0 | 280.0 | 2.18× faster |
| empty like | 1,024 elements | 237.5 | 109.0 | 2.18× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,855.0 | 1,310.0 | 2.18× faster |
| size | 1,024 elements | 199.5 | 91.5 | 2.18× faster |
| sign | 3 elements | 219.2 | 100.5 | 2.18× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,200.0 | 550.0 | 2.18× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,100.0 | 2.18× faster |
| isscalar | 1,024 elements | 534.0 | 244.5 | 2.18× faster |
| size | 3 elements | 200.0 | 91.5 | 2.19× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,510.0 | 690.0 | 2.19× faster |
| copy | 3 elements | 311.0 | 142.0 | 2.19× faster |
| integer operator.bitwise or | 3 elements, int64 | 272.1 | 124.0 | 2.19× faster |
| isscalar | 3 elements | 530.5 | 241.5 | 2.20× faster |
| integer negative | 3 elements, int64 | 218.2 | 99.3 | 2.20× faster |
| frombuffer | 1,024 elements | 222.0 | 101.0 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,100.0 | 500.0 | 2.20× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,100.0 | 5,500.0 | 2.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| in-place left shift | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| in-place right shift | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,900.0 | 5,400.5 | 2.20× faster |
| operator.left shift | 1,024 elements | 523.2 | 236.7 | 2.21× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,400.0 | 4,700.0 | 2.21× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,400.0 | 4,700.0 | 2.21× faster |
| Output reuse: fabs | 8 × 3, float64 | 310.0 | 140.0 | 2.21× faster |
| integer absolute | 3 elements, int64 | 227.3 | 102.6 | 2.22× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,200.0 | 5,500.0 | 2.22× faster |
| Output reuse: hypot | 8 × 3, float64 | 490.1 | 220.0 | 2.23× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| invert | 3 elements | 226.1 | 101.3 | 2.23× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 13,300.5 | 5,950.5 | 2.24× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,250.0 | 2.24× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,250.0 | 2.24× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,250.0 | 2.24× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 11,650.0 | 5,200.0 | 2.24× faster |
| integer operator.bitwise and | 3 elements, int64 | 299.1 | 133.4 | 2.24× faster |
| integer abs | 3 elements, int64 | 217.0 | 96.7 | 2.24× faster |
| integer operator.less equal | 3 elements, int64 | 280.8 | 125.1 | 2.24× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,900.0 | 5,300.0 | 2.25× faster |
| integer operator.less | 3 elements, int64 | 265.8 | 118.2 | 2.25× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| integer operator.greater equal | 3 elements, int64 | 268.4 | 119.2 | 2.25× faster |
| integer operator.not equal | 3 elements, int64 | 267.1 | 118.6 | 2.25× faster |
| Output reuse: fmax | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| Output reuse: fmin | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,020.0 | 450.0 | 2.27× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 21,100.0 | 9,300.0 | 2.27× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,950.0 | 1,300.0 | 2.27× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,500.0 | 1,100.0 | 2.27× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,650.0 | 1,600.0 | 2.28× faster |
| integer positive | 1,024 elements, int64 | 458.0 | 199.9 | 2.29× faster |
| integer operator.greater | 3 elements, int64 | 277.8 | 121.2 | 2.29× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,750.5 | 1,200.0 | 2.29× faster |
| integer absolute | 1,024 elements, int64 | 456.6 | 199.2 | 2.29× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,100.5 | 4,400.0 | 2.30× faster |
| Array method: prod | 3 elements | 434.5 | 189.0 | 2.30× faster |
| copysign | 1,024 elements | 725.5 | 315.5 | 2.30× faster |
| integer operator.positive | 3 elements, int64 | 238.5 | 103.7 | 2.30× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,150.0 | 500.0 | 2.30× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,900.0 | 3,000.0 | 2.30× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,000.0 | 2.30× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,670.0 | 1,160.0 | 2.30× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,200.0 | 5,300.0 | 2.30× faster |
| interp.periodic | 1,024 elements | 25,664.7 | 11,138.1 | 2.30× faster |
| Output reuse: cos | 512 × 3, float64 | 5,510.1 | 2,390.0 | 2.31× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,000.0 | 1,300.0 | 2.31× faster |
| operator.right shift | 1,024 elements | 586.9 | 254.1 | 2.31× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,250.0 | 2.32× faster |
| abs | 3 elements | 219.7 | 94.4 | 2.33× faster |
| integer operator.equal | 3 elements, int64 | 288.4 | 123.9 | 2.33× faster |
| negative | 3 elements | 218.6 | 93.9 | 2.33× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 900.0 | 2.33× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 900.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,600.1 | 4,970.0 | 2.33× faster |
| arange | 3 elements | 272.5 | 116.7 | 2.34× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 19,300.0 | 8,250.0 | 2.34× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,400.0 | 5,300.0 | 2.34× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,030.0 | 440.0 | 2.34× faster |
| searchsorted | 1,024 elements | 10,088.1 | 4,305.0 | 2.34× faster |
| Output reuse: round | 8 × 3, float64 | 750.0 | 320.0 | 2.34× faster |
| integer operator.invert | 1,024 elements, int64 | 448.2 | 191.1 | 2.35× faster |
| absolute | 3 elements | 231.4 | 98.6 | 2.35× faster |
| 3D vector absolute value | pre-existing rows | 221.3 | 93.8 | 2.36× faster |
| divmod | 1,024 elements | 5,177.5 | 2,189.8 | 2.36× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,900.0 | 800.0 | 2.38× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 950.0 | 400.0 | 2.38× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 950.0 | 400.0 | 2.38× faster |
| integer abs | 1,024 elements, int64 | 473.4 | 199.2 | 2.38× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,420.1 | 2,700.0 | 2.38× faster |
| arccos | 1,024 elements | 4,358.9 | 1,830.2 | 2.38× faster |
| result type | 1,024 elements | 165.3 | 69.2 | 2.39× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,150.0 | 900.0 | 2.39× faster |
| Output reuse: copysign | 8 × 3, float64 | 430.0 | 180.0 | 2.39× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,150.5 | 900.0 | 2.39× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,800.0 | 4,100.0 | 2.39× faster |
| result type | 3 elements | 165.2 | 69.1 | 2.39× faster |
| invert | 1,024 elements | 448.7 | 187.5 | 2.39× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 455.0 | 190.0 | 2.39× faster |
| integer operator.negative | 3 elements, int64 | 238.1 | 99.4 | 2.40× faster |
| integer operator.positive | 1,024 elements, int64 | 479.4 | 200.1 | 2.40× faster |
| hypot | 1,024 elements | 4,284.7 | 1,785.4 | 2.40× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,250.0 | 2.40× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,500.0 | 2.40× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,665.1 | 3,190.0 | 2.40× faster |
| bitwise invert | 1,024 elements | 448.0 | 186.1 | 2.41× faster |
| integer operator.invert | 3 elements, int64 | 237.3 | 98.5 | 2.41× faster |
| 3D vector unary plus | pre-existing rows | 251.4 | 104.3 | 2.41× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,555.0 | 645.0 | 2.41× faster |
| Output reuse: log | 512 × 3, float64 | 5,280.0 | 2,190.0 | 2.41× faster |
| 2D vector absolute value | pre-existing rows | 227.1 | 94.1 | 2.41× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,200.0 | 5,050.0 | 2.42× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,800.0 | 4,050.0 | 2.42× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,900.0 | 4,500.0 | 2.42× faster |
| bitwise not | 1,024 elements | 449.9 | 185.7 | 2.42× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,150.0 | 1,300.0 | 2.42× faster |
| Array method: min | 3 elements | 351.0 | 144.8 | 2.42× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,700.0 | 4,000.0 | 2.43× faster |
| Array method: max | 3 elements | 359.5 | 148.2 | 2.43× faster |
| floor | 3 elements | 218.7 | 90.1 | 2.43× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,400.0 | 1,400.0 | 2.43× faster |
| integer operator.absolute | 1,024 elements, int64 | 458.3 | 188.7 | 2.43× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,500.0 | 4,300.0 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| Output reuse: add | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| Output reuse: subtract | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,100.0 | 2,900.0 | 2.45× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 19,100.0 | 7,800.0 | 2.45× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,100.0 | 2.45× faster |
| ceil | 3 elements | 221.4 | 90.2 | 2.45× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,950.0 | 1,200.0 | 2.46× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,950.0 | 1,200.0 | 2.46× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,500.0 | 2.47× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,110.0 | 450.0 | 2.47× faster |
| 2D vector unary plus | pre-existing rows | 248.0 | 99.9 | 2.48× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,450.5 | 3,800.0 | 2.49× faster |
| reshape | 1,024 elements | 515.5 | 207.0 | 2.49× faster |
| vstack | 1,024 elements | 1,631.0 | 653.5 | 2.50× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,000.0 | 4,000.5 | 2.50× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,500.0 | 1,400.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,750.0 | 1,100.0 | 2.50× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 11,000.0 | 4,400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 450.0 | 180.0 | 2.50× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,750.5 | 1,100.0 | 2.50× faster |
| vstack | 3 elements | 1,291.0 | 514.0 | 2.51× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,800.0 | 3,900.0 | 2.51× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,400.0 | 1,350.0 | 2.52× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,100.0 | 4,400.0 | 2.52× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,100.0 | 4,400.0 | 2.52× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,590.0 | 630.0 | 2.52× faster |
| Output reuse: maximum | 8 × 3, float64 | 430.0 | 170.0 | 2.53× faster |
| Output reuse: minimum | 8 × 3, float64 | 430.0 | 170.0 | 2.53× faster |
| integer operator.absolute | 3 elements, int64 | 243.2 | 96.0 | 2.53× faster |
| repeat | 1,024 elements | 1,909.0 | 752.5 | 2.54× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| Arguments: tobytes order | 512 × 3, float64 | 840.0 | 330.0 | 2.55× faster |
| bool | scalar 1,024 | 183.5 | 72.0 | 2.55× faster |
| Arguments: reshape copy | 8 × 3, float64 | 765.0 | 300.0 | 2.55× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,155.0 | 845.0 | 2.55× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,285.1 | 2,070.0 | 2.55× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,450.5 | 1,350.0 | 2.56× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,300.5 | 900.0 | 2.56× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 11,001.0 | 4,300.0 | 2.56× faster |
| variable-count repeat | 512 elements, float64, reversed | 10,500.0 | 4,100.0 | 2.56× faster |
| unravel index | 1,024 elements | 1,810.0 | 705.0 | 2.57× faster |
| unravel index | 3 elements | 508.5 | 198.0 | 2.57× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,700.0 | 1,050.0 | 2.57× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 700.0 | 2.57× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 700.0 | 2.57× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 700.0 | 2.57× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,600.5 | 1,400.0 | 2.57× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,400.0 | 3,650.0 | 2.58× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 1,200.0 | 2.58× faster |
| where(condition): 2d | 512 × 2 | 4,135.1 | 1,600.0 | 2.58× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 750.0 | 290.0 | 2.59× faster |
| array equiv | 1,024 elements | 1,257.0 | 486.0 | 2.59× faster |
| Output reuse: multiply | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| Output reuse: divide | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,115.0 | 430.0 | 2.59× faster |
| array equal | 1,024 elements | 1,078.0 | 415.5 | 2.59× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| bool | scalar 3 | 186.0 | 71.5 | 2.60× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,250.0 | 480.0 | 2.60× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,960.0 | 1,520.0 | 2.61× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,650.0 | 1,400.0 | 2.61× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,200.0 | 3,900.0 | 2.62× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,200.0 | 3,900.0 | 2.62× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,300.0 | 2.62× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,910.0 | 730.0 | 2.62× faster |
| shape | 3 elements | 182.0 | 69.5 | 2.62× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,100.0 | 420.0 | 2.62× faster |
| variable-count repeat | 512 elements, int64, reversed | 10,500.0 | 4,000.0 | 2.62× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| log | 1,024 elements | 3,723.0 | 1,416.0 | 2.63× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,160.0 | 820.0 | 2.63× faster |
| round.decimals | 3 elements | 1,596.5 | 605.5 | 2.64× faster |
| shape | 1,024 elements | 182.0 | 69.0 | 2.64× faster |
| Output reuse: sum | 512 × 3, float64 | 4,775.0 | 1,810.0 | 2.64× faster |
| around.decimals | 3 elements | 1,600.5 | 606.5 | 2.64× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,300.0 | 1,250.0 | 2.64× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,300.0 | 1,250.0 | 2.64× faster |
| cos | 1,024 elements | 4,269.9 | 1,615.8 | 2.64× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,850.0 | 700.0 | 2.64× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,850.0 | 700.0 | 2.64× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,110.0 | 420.0 | 2.64× faster |
| Output reuse: right shift | 512 × 3, int64 | 780.0 | 295.0 | 2.64× faster |
| nonzero | 3 elements | 412.5 | 156.0 | 2.64× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,500.0 | 1,700.0 | 2.65× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,800.0 | 3,700.0 | 2.65× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,960.0 | 740.0 | 2.65× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,650.0 | 1,000.0 | 2.65× faster |
| full | 1,024 elements | 719.5 | 271.5 | 2.65× faster |
| column stack | 3 elements | 1,126.5 | 425.0 | 2.65× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,500.1 | 940.0 | 2.66× faster |
| 3D vector negation | pre-existing rows | 252.3 | 94.8 | 2.66× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,200.0 | 1,200.0 | 2.67× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,120.0 | 420.0 | 2.67× faster |
| 2D vector negation | pre-existing rows | 250.2 | 93.8 | 2.67× faster |
| log2 | 1,024 elements | 3,662.5 | 1,373.0 | 2.67× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,300.0 | 4,600.0 | 2.67× faster |
| diag | 32 elements | 992.0 | 370.5 | 2.68× faster |
| vector norm: ord=0, axis=0 | 512 elements | 1,960.0 | 730.0 | 2.68× faster |
| Arguments: index range | 512 × 3, float64 | 17,105.1 | 6,370.0 | 2.69× faster |
| Output reuse: greater equal | 8 × 3, float64 | 430.0 | 160.0 | 2.69× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,210.0 | 450.0 | 2.69× faster |
| Output reuse: left shift | 512 × 3, int64 | 780.0 | 290.0 | 2.69× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 1,150.5 | 2.69× faster |
| Output reuse: concatenate | 8 × 3, float64 | 890.0 | 330.0 | 2.70× faster |
| sin out | 512 elements | 2,240.0 | 830.0 | 2.70× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| ones | 1,024 elements | 770.7 | 284.8 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,900.0 | 700.0 | 2.71× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,250.0 | 2.72× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,250.0 | 2.72× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,250.0 | 4,500.0 | 2.72× faster |
| Arguments: unique equal nan | 512 elements | 7,100.0 | 2,605.0 | 2.73× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,100.5 | 2.73× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,500.0 | 1,650.0 | 2.73× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,000.0 | 2,200.0 | 2.73× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,200.0 | 4,100.0 | 2.73× faster |
| Output reuse: sin | 512 × 3, float64 | 5,850.0 | 2,140.0 | 2.73× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 282.0 | 103.0 | 2.74× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,150.5 | 1,150.0 | 2.74× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,750.0 | 1,000.0 | 2.75× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,100.0 | 4,400.0 | 2.75× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| Output reuse: not equal | 8 × 3, float64 | 440.0 | 160.0 | 2.75× faster |
| Output reuse: less | 8 × 3, float64 | 440.0 | 160.0 | 2.75× faster |
| Output reuse: less equal | 8 × 3, float64 | 440.0 | 160.0 | 2.75× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,100.5 | 4,400.0 | 2.75× faster |
| Output reuse: sinh | 512 × 3, float64 | 9,750.1 | 3,545.0 | 2.75× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,300.0 | 4,100.0 | 2.76× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 855.0 | 310.0 | 2.76× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,790.0 | 1,010.0 | 2.76× faster |
| sin | 1,024 elements | 3,940.7 | 1,426.2 | 2.76× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 11,900.0 | 4,300.0 | 2.77× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,380.0 | 860.0 | 2.77× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 1,300.0 | 2.77× faster |
| sinh | 1,024 elements | 6,761.0 | 2,435.5 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,000.0 | 1,800.0 | 2.78× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,000.0 | 1,800.0 | 2.78× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,950.0 | 700.0 | 2.79× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,950.5 | 700.0 | 2.79× faster |
| arctan2 | 1,024 elements | 8,381.9 | 3,006.6 | 2.79× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,000.0 | 4,300.0 | 2.79× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,400.0 | 500.0 | 2.80× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,400.0 | 500.0 | 2.80× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,400.0 | 500.0 | 2.80× faster |
| divmod | 3 elements | 552.3 | 196.7 | 2.81× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,500.0 | 1,600.0 | 2.81× faster |
| Output reuse: greater | 8 × 3, float64 | 450.0 | 160.0 | 2.81× faster |
| Output reuse: logical not | 512 × 3, float64 | 930.0 | 330.0 | 2.82× faster |
| stack | 1,024 elements | 1,756.7 | 622.9 | 2.82× faster |
| outer | 1,024 elements | 6,458.0 | 2,285.0 | 2.83× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,400.0 | 5,800.0 | 2.83× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 11,900.0 | 4,200.0 | 2.83× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,550.0 | 900.0 | 2.83× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,550.0 | 1,250.0 | 2.84× faster |
| full like | 1,024 elements | 855.0 | 301.0 | 2.84× faster |
| Array method: sum | 1,024 elements | 502.3 | 176.8 | 2.84× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,700.0 | 1,300.0 | 2.85× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,850.0 | 1,000.0 | 2.85× faster |
| reshape | 3 elements | 532.5 | 186.5 | 2.86× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,000.0 | 2,100.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,050.0 | 2.86× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,300.0 | 2,200.0 | 2.86× faster |
| eye | 32 × 32 | 1,018.5 | 355.5 | 2.86× faster |
| diag | 3 elements | 794.5 | 276.5 | 2.87× faster |
| Output reuse: std | 512 × 3, float64 | 14,750.1 | 5,130.1 | 2.88× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,250.0 | 780.0 | 2.88× faster |
| Array protocol: iter | 3 int64 elements | 453.5 | 157.2 | 2.88× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,700.0 | 4,400.0 | 2.89× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,600.0 | 900.0 | 2.89× faster |
| Output reuse: positive | 512 × 3, float64 | 810.0 | 280.0 | 2.89× faster |
| Array method: any | 3 elements | 720.0 | 248.5 | 2.90× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 1,000.0 | 2.90× faster |
| all | 1,024 elements | 1,312.9 | 450.7 | 2.91× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,750.0 | 600.0 | 2.92× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 395.1 | 135.3 | 2.92× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,000.0 | 2,050.0 | 2.93× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| intp | scalar 1,024 | 217.0 | 74.0 | 2.93× faster |
| count nonzero | 3 elements | 223.0 | 76.0 | 2.93× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,700.0 | 1,600.0 | 2.94× faster |
| Output reuse: clip | 8 × 3, float64 | 1,410.0 | 480.0 | 2.94× faster |
| nanmax | 1,024 elements, finite/NaN | 1,895.0 | 643.5 | 2.94× faster |
| transpose | 1 × 3 | 314.5 | 106.5 | 2.95× faster |
| transpose | 16 × 64 | 315.0 | 106.5 | 2.96× faster |
| Output reuse: stack | 8 × 3, float64 | 1,690.1 | 570.0 | 2.97× faster |
| nanmin | 1,024 elements, finite/NaN | 1,823.0 | 612.5 | 2.98× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,850.0 | 2,300.0 | 2.98× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,000.0 | 2,000.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,900.0 | 1,300.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 900.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 3,900.0 | 1,300.0 | 3.00× faster |
| Arguments: take clip | 8 × 3, float64 | 810.0 | 270.0 | 3.00× faster |
| Output reuse: equal | 8 × 3, float64 | 450.0 | 150.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,950.5 | 650.0 | 3.00× faster |
| Arguments: interp period | 512 elements | 9,590.1 | 3,180.1 | 3.02× faster |
| eye | 2 × 2 | 749.5 | 248.5 | 3.02× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,800.0 | 2,250.0 | 3.02× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,200.0 | 5,000.0 | 3.04× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,200.0 | 5,000.0 | 3.04× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,400.0 | 2,100.0 | 3.05× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,830.0 | 600.0 | 3.05× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,050.0 | 1,000.0 | 3.05× faster |
| normalize | 1,024 elements | 1,954.6 | 637.1 | 3.07× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,750.0 | 2,200.0 | 3.07× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,450.0 | 2,100.0 | 3.07× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,000.0 | 1,300.0 | 3.08× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 502.5 | 163.3 | 3.08× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,850.0 | 600.0 | 3.08× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,200.0 | 3.08× faster |
| positive | 1,024 elements | 606.8 | 196.7 | 3.08× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 1,100.0 | 3.09× faster |
| int64 | scalar 3 | 216.5 | 70.0 | 3.09× faster |
| intp | scalar 3 | 216.5 | 70.0 | 3.09× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 1,000.0 | 3.10× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.5 | 1,000.0 | 3.10× faster |
| isneginf | 1,024 elements | 1,094.5 | 352.5 | 3.10× faster |
| sort | 3 elements, non-monotonic | 578.0 | 186.0 | 3.11× faster |
| Arguments: index range | 8 × 3, float64 | 1,430.0 | 460.0 | 3.11× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| array equiv | 3 elements | 1,150.0 | 369.5 | 3.11× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,750.0 | 1,200.0 | 3.12× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,000.0 | 4,800.0 | 3.12× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 610.0 | 195.0 | 3.13× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 496.1 | 158.5 | 3.13× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,200.0 | 2,300.0 | 3.13× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,200.5 | 2,300.0 | 3.13× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,900.0 | 2,200.0 | 3.14× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,135.1 | 680.0 | 3.14× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,100.0 | 4,800.0 | 3.15× faster |
| Arguments: std dtype | 512 × 3, float64 | 14,820.1 | 4,710.1 | 3.15× faster |
| int64 | scalar 1,024 | 222.0 | 70.5 | 3.15× faster |
| Arguments: std ddof | 512 × 3, float64 | 14,925.1 | 4,725.0 | 3.16× faster |
| Arguments: std correction | 512 × 3, float64 | 14,850.1 | 4,690.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| in-place floor divide | 1,024 elements | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.5 | 600.0 | 3.17× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,300.0 | 2,300.0 | 3.17× faster |
| arange | 1,024 elements | 657.1 | 206.9 | 3.18× faster |
| stack | 3 elements | 1,316.7 | 414.1 | 3.18× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 14,950.0 | 4,700.0 | 3.18× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 510.1 | 160.3 | 3.18× faster |
| random.randint | 1,024 elements | 8,792.1 | 2,762.5 | 3.18× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,000.0 | 4,700.0 | 3.19× faster |
| Arguments: take wrap | 8 × 3, float64 | 830.0 | 260.0 | 3.19× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,310.0 | 410.0 | 3.20× faster |
| 2D vector addition | indexed row, tuple as left operand | 511.7 | 160.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,400.0 | 2,000.0 | 3.20× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,400.0 | 2,000.0 | 3.20× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 14,750.5 | 4,600.0 | 3.21× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,100.0 | 1,900.0 | 3.21× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,100.0 | 1,900.0 | 3.21× faster |
| ix  | 1,024 elements | 1,749.8 | 544.9 | 3.21× faster |
| matmul | 3 elements | 456.9 | 142.2 | 3.21× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,750.5 | 2,100.0 | 3.21× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,060.0 | 640.0 | 3.22× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 900.0 | 3.22× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 900.0 | 3.22× faster |
| integer remainder | 1,024 elements, int64 | 1,623.4 | 503.6 | 3.22× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,450.0 | 2,000.0 | 3.23× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,450.0 | 2,000.0 | 3.23× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,450.5 | 2,000.0 | 3.23× faster |
| trace | 1 × 3 | 780.0 | 241.0 | 3.24× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,910.0 | 590.0 | 3.24× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,880.0 | 580.0 | 3.24× faster |
| linspace: dtype=float64 | 512 samples | 3,250.0 | 1,000.1 | 3.25× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,250.0 | 1,000.0 | 3.25× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,500.0 | 2,000.0 | 3.25× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,600.0 | 4,800.0 | 3.25× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,250.5 | 1,000.0 | 3.25× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,150.0 | 660.0 | 3.26× faster |
| random.rand | 3 elements | 417.0 | 128.0 | 3.26× faster |
| Output reuse: mean | 512 × 3, float64 | 5,900.1 | 1,810.0 | 3.26× faster |
| ix  | 3 elements | 1,657.5 | 508.2 | 3.26× faster |
| array equal | 3 elements | 851.5 | 260.5 | 3.27× faster |
| 3D vector addition | indexed row, tuple as left operand | 523.3 | 160.0 | 3.27× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,200.0 | 2,200.0 | 3.27× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,050.0 | 320.0 | 3.28× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,215.0 | 370.0 | 3.28× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,900.0 | 2,100.0 | 3.29× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 850.0 | 3.29× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,250.0 | 2,200.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,250.0 | 680.0 | 3.31× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,060.1 | 320.0 | 3.31× faster |
| Array method: prod | 1,024 elements | 1,658.5 | 500.5 | 3.31× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,300.0 | 1,900.0 | 3.32× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,890.0 | 570.0 | 3.32× faster |
| integer mod | 1,024 elements, int64 | 1,615.2 | 485.5 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,000.0 | 1,200.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,000.0 | 2,100.0 | 3.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,000.0 | 600.0 | 3.33× faster |
| Output reuse: right shift | 8 × 3, int64 | 500.0 | 150.0 | 3.33× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 509.4 | 152.7 | 3.34× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,035.0 | 610.0 | 3.34× faster |
| Array protocol: repr | 1,024 int64 elements | 18,421.1 | 5,517.4 | 3.34× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,350.0 | 1,000.0 | 3.35× faster |
| cumprod | 1,024 elements | 4,394.7 | 1,310.3 | 3.35× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,700.0 | 1,400.0 | 3.36× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,700.0 | 1,400.0 | 3.36× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,455.0 | 2,220.1 | 3.36× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,700.0 | 1,100.0 | 3.36× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,700.0 | 1,100.0 | 3.36× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,700.0 | 1,100.0 | 3.36× faster |
| Array method: sum | 3 elements | 351.8 | 104.5 | 3.37× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,400.0 | 1,900.0 | 3.37× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,700.0 | 800.0 | 3.38× faster |
| mod | 1,024 elements | 4,893.6 | 1,447.0 | 3.38× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 522.1 | 154.1 | 3.39× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,400.0 | 1,000.0 | 3.40× faster |
| Output reuse: left shift | 8 × 3, int64 | 510.0 | 150.0 | 3.40× faster |
| fliplr | 1,024 elements | 275.5 | 81.0 | 3.40× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,560.1 | 2,220.0 | 3.41× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,729.8 | 507.2 | 3.41× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 990.0 | 290.0 | 3.41× faster |
| fliplr | 3 elements | 278.5 | 81.5 | 3.42× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 529.7 | 154.5 | 3.43× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 504.9 | 147.2 | 3.43× faster |
| Arguments: ones like shape | 8 × 3, float64 | 860.0 | 250.0 | 3.44× faster |
| Arguments: full like shape | 8 × 3, float64 | 860.1 | 250.0 | 3.44× faster |
| 2D vector addition | indexed row, tuple as right operand | 513.9 | 149.3 | 3.44× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 529.6 | 153.7 | 3.45× faster |
| trace | 32 × 32 | 809.0 | 234.5 | 3.45× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 550.0 | 3.45× faster |
| argmax | 1,024 elements | 1,044.0 | 302.0 | 3.46× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,300.0 | 950.0 | 3.47× faster |
| 2D vector addition | existing row, tuple as left operand | 432.7 | 123.7 | 3.50× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 800.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,350.0 | 2,100.0 | 3.50× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,800.0 | 800.0 | 3.50× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 840.0 | 240.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,100.5 | 600.0 | 3.50× faster |
| integer true divide | 3 elements, int64 | 509.0 | 145.1 | 3.51× faster |
| Array method: any | 1,024 elements | 866.5 | 246.5 | 3.52× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,110.1 | 600.0 | 3.52× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,900.0 | 1,100.0 | 3.55× faster |
| log10 | 1,024 elements | 5,273.5 | 1,486.0 | 3.55× faster |
| flatnonzero | 3 elements | 767.5 | 216.0 | 3.55× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,000.0 | 4,500.0 | 3.56× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,200.0 | 900.0 | 3.56× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,730.1 | 1,330.0 | 3.56× faster |
| Arguments: fromiter count | 512 Python integers | 6,975.0 | 1,960.0 | 3.56× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,720.0 | 1,325.0 | 3.56× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,850.0 | 800.0 | 3.56× faster |
| frombuffer.offset | 1,024 elements | 412.5 | 115.0 | 3.59× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 538.5 | 150.1 | 3.59× faster |
| integer operator.matmul | 3 elements, int64 | 481.5 | 134.2 | 3.59× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,100.0 | 1,700.0 | 3.59× faster |
| linspace: dtype=int64 | 512 samples | 3,950.0 | 1,100.0 | 3.59× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 539.6 | 149.9 | 3.60× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,125.0 | 590.0 | 3.60× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,130.0 | 590.0 | 3.61× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,250.0 | 900.0 | 3.61× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,800.0 | 1,050.0 | 3.62× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,050.0 | 290.0 | 3.62× faster |
| meshgrid | two 32-element vectors | 7,982.1 | 2,202.0 | 3.62× faster |
| nonzero | 1,024 elements | 2,343.0 | 644.5 | 3.64× faster |
| Output reuse: argmax | 8 × 3, float64 | 800.0 | 220.0 | 3.64× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,710.0 | 470.0 | 3.64× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,570.0 | 1,530.0 | 3.64× faster |
| 2D vector subtraction | existing row, tuple as left operand | 430.0 | 117.8 | 3.65× faster |
| moveaxis | 16 × 64 | 2,025.5 | 554.5 | 3.65× faster |
| integer divide | 3 elements, int64 | 507.9 | 138.8 | 3.66× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 550.6 | 150.3 | 3.66× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,200.0 | 3.67× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,200.0 | 3.67× faster |
| Arguments: searchsorted right | 512 elements | 770.0 | 210.0 | 3.67× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.5 | 900.0 | 3.67× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 551.8 | 150.4 | 3.67× faster |
| diff | 1,024 elements | 1,699.0 | 462.0 | 3.68× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,050.0 | 1,100.0 | 3.68× faster |
| Output reuse: nanmax | 512 × 3, float64 | 8,970.1 | 2,430.0 | 3.69× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 422.7 | 114.5 | 3.69× faster |
| ones like | 1,024 elements | 1,034.5 | 280.0 | 3.69× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,030.0 | 1,360.0 | 3.70× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,000.0 | 3.70× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,850.0 | 500.0 | 3.70× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,740.0 | 470.0 | 3.70× faster |
| broadcast arrays | 1,024 elements | 929.5 | 251.0 | 3.70× faster |
| linspace: retstep=True | 512 samples | 3,075.0 | 830.0 | 3.70× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 436.6 | 117.8 | 3.71× faster |
| remainder | 1,024 elements | 5,130.6 | 1,383.5 | 3.71× faster |
| ravel multi index | 3 elements | 608.5 | 164.0 | 3.71× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,900.0 | 1,050.0 | 3.71× faster |
| Output reuse: argmin | 8 × 3, float64 | 780.0 | 210.0 | 3.71× faster |
| moveaxis | 1 × 3 | 2,053.0 | 552.5 | 3.72× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,080.0 | 1,360.0 | 3.74× faster |
| Output reuse: var | 512 × 3, float64 | 14,120.1 | 3,775.0 | 3.74× faster |
| 3D vector addition | existing row, tuple as left operand | 462.2 | 123.5 | 3.74× faster |
| fromiter | 1,024 elements | 13,457.1 | 3,594.5 | 3.74× faster |
| linspace: dtype=bool | 512 samples | 3,560.0 | 950.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,750.0 | 1,000.0 | 3.75× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 800.0 | 3.75× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,350.0 | 360.0 | 3.75× faster |
| broadcast arrays | 3 elements | 955.5 | 254.5 | 3.75× faster |
| deg2rad | 1,024 elements | 1,192.8 | 317.6 | 3.76× faster |
| identity | 32 × 32 | 1,376.5 | 366.5 | 3.76× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,400.0 | 1,700.0 | 3.76× faster |
| hstack | 1,024 elements | 1,338.5 | 355.2 | 3.77× faster |
| linalg.norm | 1,024 elements | 1,193.3 | 316.4 | 3.77× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 900.0 | 3.78× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,360.1 | 360.0 | 3.78× faster |
| frombuffer.offset | 3 elements | 431.0 | 114.0 | 3.78× faster |
| flatnonzero | 1,024 elements | 2,714.5 | 716.5 | 3.79× faster |
| 3D vector addition | indexed row, tuple as right operand | 562.8 | 148.4 | 3.79× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,500.0 | 1,450.0 | 3.79× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 439.3 | 115.8 | 3.79× faster |
| 2D vector subtraction | existing row, tuple as right operand | 432.8 | 114.0 | 3.80× faster |
| integer operator.true divide | 3 elements, int64 | 533.8 | 140.5 | 3.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 800.0 | 210.0 | 3.81× faster |
| 3D vector subtraction | existing row, tuple as left operand | 457.5 | 119.9 | 3.82× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,200.0 | 1,100.0 | 3.82× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 1,150.5 | 3.82× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,450.0 | 900.0 | 3.83× faster |
| in-place mod | 1,024 elements | 2,300.0 | 600.0 | 3.83× faster |
| Arguments: searchsorted right | 8 elements | 730.0 | 190.0 | 3.84× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,850.0 | 1,000.0 | 3.85× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,850.0 | 1,000.0 | 3.85× faster |
| 2D vector addition | existing row, tuple as right operand | 435.3 | 112.9 | 3.86× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 700.0 | 3.86× faster |
| broadcast shapes | 3 elements | 907.0 | 235.0 | 3.86× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 423.3 | 109.6 | 3.86× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.5 | 800.0 | 3.88× faster |
| broadcast shapes | 1,024 elements | 907.5 | 234.0 | 3.88× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 850.0 | 3.88× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 1,000.0 | 3.90× faster |
| Output reuse: radians | 512 × 3, float64 | 1,680.0 | 430.0 | 3.91× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,100.0 | 3.91× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,100.0 | 3.91× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,565.0 | 400.0 | 3.91× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 1,150.0 | 3.91× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,700.0 | 1,200.0 | 3.92× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 460.1 | 117.2 | 3.93× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 450.3 | 114.7 | 3.93× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,500.0 | 1,400.0 | 3.93× faster |
| 3D vector subtraction | existing row, tuple as right operand | 454.0 | 115.1 | 3.94× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,550.0 | 900.0 | 3.94× faster |
| vecdot | 3 elements | 436.5 | 110.5 | 3.95× faster |
| squared distance | 1,024 elements | 1,319.1 | 333.6 | 3.95× faster |
| where | 1,024 elements | 1,119.2 | 282.9 | 3.96× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,290.0 | 325.0 | 3.97× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 454.7 | 114.3 | 3.98× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 438.4 | 110.2 | 3.98× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,400.0 | 600.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 750.0 | 4.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,000.0 | 1,000.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,800.0 | 700.0 | 4.00× faster |
| matmul | 1,024 elements | 884.5 | 220.9 | 4.00× faster |
| Output reuse: amax | 512 × 3, float64 | 8,505.1 | 2,120.0 | 4.01× faster |
| where | 3 elements | 532.7 | 132.6 | 4.02× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,690.0 | 420.0 | 4.02× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,250.5 | 1,300.0 | 4.04× faster |
| radians | 1,024 elements | 1,243.7 | 306.0 | 4.06× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,300.0 | 1,300.0 | 4.08× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,300.0 | 1,300.0 | 4.08× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,700.0 | 1,150.0 | 4.09× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 12,300.0 | 3,000.0 | 4.10× faster |
| isposinf | 1,024 elements | 1,450.0 | 353.5 | 4.10× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,505.0 | 610.0 | 4.11× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| rollaxis | 1 × 3 | 508.5 | 123.5 | 4.12× faster |
| rollaxis | 16 × 64 | 510.0 | 123.5 | 4.13× faster |
| 3D vector addition | existing row, tuple as right operand | 468.3 | 113.4 | 4.13× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 12,400.0 | 3,000.0 | 4.13× faster |
| identity | 2 × 2 | 1,112.0 | 269.0 | 4.13× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 28,840.2 | 6,975.0 | 4.13× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,970.0 | 960.0 | 4.14× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 700.0 | 4.14× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,500.0 | 600.0 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 600.0 | 4.17× faster |
| Arguments: var ddof | 512 × 3, float64 | 14,430.1 | 3,460.0 | 4.17× faster |
| Arguments: var dtype | 512 × 3, float64 | 14,265.1 | 3,420.0 | 4.17× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,210.1 | 290.0 | 4.17× faster |
| ptp | 1,024 elements | 1,559.0 | 373.5 | 4.17× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,840.0 | 680.0 | 4.18× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,600.0 | 1,100.0 | 4.18× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,600.0 | 1,100.0 | 4.18× faster |
| Arguments: var correction | 512 × 3, float64 | 14,370.1 | 3,435.0 | 4.18× faster |
| take | 3 elements | 695.0 | 165.5 | 4.20× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,100.0 | 500.0 | 4.20× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 12,600.0 | 3,000.0 | 4.20× faster |
| Array method: all | 3 elements | 638.6 | 151.8 | 4.21× faster |
| zeros like: dtype=bool | 8 elements | 800.0 | 190.0 | 4.21× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 9,700.0 | 2,300.0 | 4.22× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,800.0 | 900.0 | 4.22× faster |
| round | 1,024 elements | 842.6 | 199.3 | 4.23× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 29,260.2 | 6,915.1 | 4.23× faster |
| Output reuse: stack | 512 × 3, float64 | 4,740.1 | 1,120.0 | 4.23× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,365.1 | 1,030.0 | 4.24× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,050.1 | 1,660.0 | 4.25× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 800.0 | 4.25× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,100.0 | 1,200.0 | 4.25× faster |
| Output reuse: prod | 512 × 3, float64 | 4,300.1 | 1,010.0 | 4.26× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,800.0 | 3,000.0 | 4.27× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,000.0 | 700.0 | 4.29× faster |
| squeeze | 1 × 3 | 303.5 | 70.5 | 4.30× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,290.0 | 530.0 | 4.32× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,900.0 | 900.0 | 4.33× faster |
| Arguments: array split axis | 512 × 3, float64 | 4,170.0 | 960.1 | 4.34× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,825.0 | 420.0 | 4.35× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 850.0 | 4.35× faster |
| zeros like: dtype=float | 8 elements | 785.1 | 180.0 | 4.36× faster |
| operator.matmul | 3 elements | 475.5 | 109.0 | 4.36× faster |
| linspace: endpoint=False | 512 samples | 2,850.1 | 650.0 | 4.38× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,950.0 | 900.0 | 4.39× faster |
| unique: return index | 512 elements | 8,700.0 | 1,980.0 | 4.39× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,670.0 | 380.0 | 4.39× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,200.0 | 500.0 | 4.40× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,200.0 | 500.0 | 4.40× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,200.0 | 500.0 | 4.40× faster |
| around | 1,024 elements | 917.0 | 208.0 | 4.41× faster |
| cumsum | 1,024 elements | 4,456.0 | 1,010.5 | 4.41× faster |
| zeros like: dtype=int | 8 elements | 795.0 | 180.0 | 4.42× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,990.0 | 450.0 | 4.42× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| Array protocol: reversed | 1,024 int64 elements | 22,361.1 | 5,026.3 | 4.45× faster |
| expand dims | 1,024 elements | 1,188.5 | 266.0 | 4.47× faster |
| expand dims | 3 elements | 1,194.5 | 266.5 | 4.48× faster |
| degrees | 1,024 elements | 1,184.9 | 264.3 | 4.48× faster |
| Output reuse: take | 512 × 3, float64 | 2,020.1 | 450.0 | 4.49× faster |
| 2D vector cross product | pre-existing rows | 337.6 | 75.2 | 4.49× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 600.0 | 4.50× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,700.0 | 600.0 | 4.50× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,700.0 | 600.0 | 4.50× faster |
| full | 3 elements | 476.5 | 105.5 | 4.52× faster |
| full like | 3 elements | 621.5 | 137.5 | 4.52× faster |
| dot | 3 elements | 347.3 | 76.8 | 4.52× faster |
| zeros like: dtype=bool | 512 elements | 860.0 | 190.0 | 4.53× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,480.1 | 325.0 | 4.55× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 26,325.2 | 5,775.1 | 4.56× faster |
| clip | 1,024 elements | 1,652.0 | 361.7 | 4.57× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,900.0 | 850.0 | 4.59× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,705.0 | 1,020.0 | 4.61× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 800.0 | 4.62× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 1,100.0 | 4.64× faster |
| argwhere | 1,024 elements | 3,633.0 | 779.4 | 4.66× faster |
| zeros like: dtype=float | 512 elements | 980.0 | 210.0 | 4.67× faster |
| Array protocol: iter | 1,024 int64 elements | 23,173.1 | 4,960.9 | 4.67× faster |
| 3D vector dot product | pre-existing rows | 349.0 | 74.5 | 4.68× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,220.0 | 1,110.0 | 4.70× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 26,995.2 | 5,740.0 | 4.70× faster |
| interp.unordered | 3 elements | 551.0 | 117.0 | 4.71× faster |
| rad2deg | 1,024 elements | 1,178.5 | 250.1 | 4.71× faster |
| diff | 3 elements | 1,766.0 | 373.5 | 4.73× faster |
| broadcast to | 1,024 elements | 1,645.0 | 347.5 | 4.73× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,850.0 | 390.0 | 4.74× faster |
| 2D vector dot product | pre-existing rows | 349.3 | 73.5 | 4.75× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,950.5 | 2,300.0 | 4.76× faster |
| array split | 1,024 elements | 4,532.0 | 949.0 | 4.78× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,000.0 | 2,300.0 | 4.78× faster |
| meshgrid | two 3-element vectors | 7,481.0 | 1,564.0 | 4.78× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,695.0 | 980.0 | 4.79× faster |
| vecdot | 1,024 elements | 872.0 | 182.0 | 4.79× faster |
| interp | 3 elements | 580.5 | 121.0 | 4.80× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,680.0 | 350.0 | 4.80× faster |
| operator.matmul | 1,024 elements | 941.0 | 195.5 | 4.81× faster |
| interp | 1,024 elements | 3,526.0 | 732.5 | 4.81× faster |
| zeros like: dtype=int | 512 elements | 965.0 | 200.0 | 4.83× faster |
| broadcast to | 3 elements | 1,670.5 | 346.0 | 4.83× faster |
| bincount | 1,024 elements | 1,316.5 | 272.5 | 4.83× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 9,500.0 | 1,950.0 | 4.87× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,900.0 | 800.0 | 4.88× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,900.0 | 800.0 | 4.88× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,440.0 | 500.1 | 4.88× faster |
| distance | 1,024 elements | 1,768.2 | 362.0 | 4.88× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,300.0 | 470.1 | 4.89× faster |
| array split | 3 elements | 3,845.5 | 784.5 | 4.90× faster |
| array | 1,024 elements | 18,484.1 | 3,770.7 | 4.90× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,900.0 | 1,200.0 | 4.92× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,365.0 | 480.0 | 4.93× faster |
| split | 1,024 elements | 4,976.0 | 1,005.0 | 4.95× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,090.0 | 220.0 | 4.95× faster |
| repeat | 3 elements | 649.5 | 131.0 | 4.96× faster |
| amin | 1,024 elements | 1,069.6 | 215.3 | 4.97× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,000.0 | 1,800.0 | 5.00× faster |
| inner | 3 elements | 458.0 | 91.5 | 5.01× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,955.0 | 390.0 | 5.01× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,940.0 | 985.0 | 5.02× faster |
| dot | 1,024 elements | 782.9 | 156.0 | 5.02× faster |
| split | 3 elements | 4,402.5 | 870.5 | 5.06× faster |
| inner | 1,024 elements | 896.0 | 177.0 | 5.06× faster |
| Array method: mean | 1,024 elements | 1,569.0 | 309.5 | 5.07× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,780.0 | 350.0 | 5.09× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,270.0 | 640.0 | 5.11× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 3,015.0 | 590.0 | 5.11× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,100.0 | 800.0 | 5.12× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,420.1 | 1,445.0 | 5.14× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,600.0 | 700.0 | 5.14× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,805.0 | 350.0 | 5.16× faster |
| prod | 1,024 elements | 2,295.5 | 442.0 | 5.19× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,915.0 | 1,330.0 | 5.20× faster |
| 2D vector squared length | pre-existing rows | 381.1 | 72.4 | 5.26× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,530.0 | 290.0 | 5.28× faster |
| amax | 1,024 elements | 1,042.9 | 196.9 | 5.30× faster |
| std | 1,024 elements | 6,012.0 | 1,123.5 | 5.35× faster |
| Output reuse: logical and | 8 × 3, float64 | 990.0 | 185.0 | 5.35× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,750.0 | 700.0 | 5.36× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,690.0 | 500.1 | 5.38× faster |
| squared length | 1,024 elements | 841.5 | 156.3 | 5.38× faster |
| hstack | 3 elements | 892.4 | 165.6 | 5.39× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 725.5 | 132.5 | 5.48× faster |
| determinant | 32 × 32 | 6,526.6 | 1,181.0 | 5.53× faster |
| squared length | 3 elements | 385.5 | 69.6 | 5.54× faster |
| linalg.det | 32 × 32 | 6,911.4 | 1,243.0 | 5.56× faster |
| 3D vector squared length | pre-existing rows | 390.8 | 70.2 | 5.57× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,340.0 | 240.0 | 5.58× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,695.1 | 480.0 | 5.61× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,500.0 | 800.0 | 5.62× faster |
| Output reuse: amin | 512 × 3, float64 | 8,510.1 | 1,500.0 | 5.67× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,550.0 | 800.0 | 5.69× faster |
| Output reuse: sum | 8 × 3, float64 | 1,310.0 | 230.0 | 5.70× faster |
| Output reuse: logical xor | 8 × 3, float64 | 970.0 | 170.0 | 5.71× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,000.0 | 700.0 | 5.71× faster |
| argmin | 1,024 elements | 1,095.0 | 191.5 | 5.72× faster |
| Output reuse: prod | 8 × 3, float64 | 1,260.1 | 220.0 | 5.73× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,600.0 | 800.0 | 5.75× faster |
| Output reuse: amax | 8 × 3, float64 | 1,385.0 | 240.0 | 5.77× faster |
| Output reuse: logical or | 8 × 3, float64 | 990.0 | 170.0 | 5.82× faster |
| unique: return index, return counts, return inverse | 512 elements | 17,020.1 | 2,920.0 | 5.83× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,055.0 | 180.0 | 5.86× faster |
| Array protocol: contains | 1,024 int64 elements | 1,199.1 | 204.2 | 5.87× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,700.0 | 800.0 | 5.88× faster |
| Array method: mean | 3 elements | 1,431.5 | 243.0 | 5.89× faster |
| Arguments: unique options | 512 elements | 16,635.1 | 2,820.1 | 5.90× faster |
| ones | 3 elements | 545.8 | 92.5 | 5.90× faster |
| ravel multi index | 1,024 elements | 3,746.5 | 634.5 | 5.90× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,835.0 | 480.0 | 5.91× faster |
| isclose | 1,024 elements | 10,561.1 | 1,780.5 | 5.93× faster |
| Output reuse: take | 8 × 3, float64 | 1,070.0 | 180.0 | 5.94× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| Output reuse: isneginf | 8 × 3, float64 | 840.0 | 140.0 | 6.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.5 | 500.0 | 6.00× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,100.1 | 1,680.1 | 6.01× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,255.0 | 1,700.0 | 6.03× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,910.0 | 480.1 | 6.06× faster |
| Output reuse: any | 8 × 3, float64 | 1,335.0 | 220.0 | 6.07× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,675.0 | 440.0 | 6.08× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,740.0 | 450.0 | 6.09× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,040.1 | 170.0 | 6.12× faster |
| diagflat | 32 elements | 2,582.0 | 421.0 | 6.13× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,730.0 | 280.0 | 6.18× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,350.0 | 2,160.0 | 6.18× faster |
| Output reuse: amin | 8 × 3, float64 | 1,400.0 | 225.0 | 6.22× faster |
| around | 3 elements | 734.5 | 118.0 | 6.22× faster |
| Output reuse: all | 8 × 3, float64 | 1,310.0 | 210.0 | 6.24× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,300.0 | 1,800.0 | 6.28× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,965.1 | 1,740.0 | 6.30× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,650.2 | 4,060.0 | 6.32× faster |
| zeros like | 1,024 elements | 960.2 | 151.5 | 6.34× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,970.0 | 310.0 | 6.35× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,345.0 | 210.0 | 6.40× faster |
| random.uniform | 3 elements | 1,076.5 | 168.0 | 6.41× faster |
| sum | 1,024 elements | 1,112.5 | 173.1 | 6.43× faster |
| linspace | 1,024 elements | 3,167.5 | 491.7 | 6.44× faster |
| unique: return index | 8 elements | 2,840.0 | 440.0 | 6.45× faster |
| argmin | 3 elements | 819.5 | 124.5 | 6.58× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,465.1 | 4,020.0 | 6.58× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 11,900.0 | 1,800.0 | 6.61× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,260.0 | 190.0 | 6.63× faster |
| searchsorted | 3 elements | 631.5 | 95.0 | 6.65× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 27,270.1 | 4,080.0 | 6.68× faster |
| linspace: dtype=float64 | 8 samples | 2,880.0 | 430.0 | 6.70× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,670.1 | 3,825.0 | 6.71× faster |
| linspace: dtype=int64 | 8 samples | 3,300.0 | 490.0 | 6.73× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,750.0 | 1,000.0 | 6.75× faster |
| allclose | 1,024 elements | 12,365.6 | 1,821.0 | 6.79× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,800.0 | 1,000.0 | 6.80× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,800.0 | 1,000.0 | 6.80× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,800.0 | 1,000.0 | 6.80× faster |
| round | 3 elements | 659.0 | 96.8 | 6.81× faster |
| argmax | 3 elements | 829.0 | 119.0 | 6.97× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,045.1 | 150.0 | 6.97× faster |
| ones like | 3 elements | 787.5 | 113.0 | 6.97× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,750.0 | 250.0 | 7.00× faster |
| argsort | 3 elements, non-monotonic | 918.5 | 130.5 | 7.04× faster |
| zeros like | 3 elements | 676.9 | 96.1 | 7.04× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,350.0 | 190.0 | 7.11× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,150.0 | 1,000.0 | 7.15× faster |
| linspace: retstep=True | 8 samples | 2,655.1 | 370.0 | 7.18× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,200.0 | 1,700.0 | 7.18× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,275.1 | 1,710.1 | 7.18× faster |
| linspace: dtype=bool | 8 samples | 3,090.0 | 430.0 | 7.19× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,200.0 | 1,000.0 | 7.20× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,200.0 | 1,000.0 | 7.20× faster |
| linspace: endpoint=False | 8 samples | 2,450.0 | 340.0 | 7.21× faster |
| tile | 1,024 elements | 2,286.0 | 317.0 | 7.21× faster |
| Arguments: interp period | 8 elements | 5,830.1 | 800.0 | 7.29× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,300.0 | 1,000.0 | 7.30× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,295.0 | 450.0 | 7.32× faster |
| diagflat | 3 elements | 2,318.0 | 314.5 | 7.37× faster |
| outer | 3 elements | 1,142.5 | 155.0 | 7.37× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,900.0 | 1,600.0 | 7.44× faster |
| isneginf | 3 elements | 863.0 | 116.0 | 7.44× faster |
| ptp | 3 elements | 1,377.0 | 184.0 | 7.48× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,360.0 | 180.0 | 7.56× faster |
| any | 3 elements | 1,186.0 | 155.0 | 7.65× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,765.0 | 230.0 | 7.67× faster |
| interp.unordered | 1,024 elements | 40,330.8 | 5,214.5 | 7.73× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 26,510.1 | 3,420.0 | 7.75× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,125.1 | 3,490.0 | 7.77× faster |
| cumsum | 3 elements | 1,016.0 | 130.5 | 7.79× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,480.2 | 3,470.0 | 7.92× faster |
| 3D vector squared distance | pre-existing rows | 605.3 | 76.3 | 7.93× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,400.0 | 800.0 | 8.00× faster |
| squared distance | 3 elements | 610.5 | 76.3 | 8.00× faster |
| nansum | 1,024 elements, finite/NaN | 4,391.0 | 548.5 | 8.01× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,590.2 | 3,440.0 | 8.02× faster |
| cumprod | 3 elements | 942.9 | 117.1 | 8.05× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,450.0 | 800.0 | 8.06× faster |
| 2D vector squared distance | pre-existing rows | 609.7 | 75.5 | 8.08× faster |
| prod | 3 elements | 1,004.5 | 121.5 | 8.27× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,840.0 | 220.0 | 8.36× faster |
| amin | 3 elements | 945.1 | 112.7 | 8.39× faster |
| amax | 3 elements | 923.3 | 109.3 | 8.45× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,950.0 | 700.0 | 8.50× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,800.0 | 800.0 | 8.50× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,800.0 | 800.0 | 8.50× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,400.0 | 750.0 | 8.53× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,400.0 | 750.0 | 8.53× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,850.0 | 800.0 | 8.56× faster |
| sum | 3 elements | 939.6 | 109.6 | 8.57× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,900.0 | 800.0 | 8.62× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,830.0 | 210.0 | 8.71× faster |
| isposinf | 3 elements | 1,027.0 | 117.0 | 8.78× faster |
| any | 1,024 elements | 1,367.0 | 155.5 | 8.79× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,050.0 | 800.0 | 8.81× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,895.0 | 215.0 | 8.81× faster |
| mean | 1,024 elements | 1,888.0 | 213.5 | 8.84× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,300.0 | 700.0 | 9.00× faster |
| clip | 3 elements | 1,310.5 | 145.5 | 9.01× faster |
| indices | 2 × 2 | 1,700.0 | 188.5 | 9.02× faster |
| cross | 1,024 × 3 | 16,236.1 | 1,798.7 | 9.03× faster |
| Output reuse: any | 512 × 3, float64 | 4,890.1 | 540.0 | 9.06× faster |
| 3D vector length (norm) | pre-existing rows | 750.6 | 82.8 | 9.07× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,460.1 | 270.0 | 9.11× faster |
| 2D vector length (norm) | pre-existing rows | 748.1 | 81.9 | 9.13× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,475.0 | 270.0 | 9.17× faster |
| roll | 1,024 elements | 4,553.0 | 483.5 | 9.42× faster |
| interp.periodic | 3 elements | 5,593.0 | 593.0 | 9.43× faster |
| fabs | 1,024 elements | 2,181.5 | 230.0 | 9.48× faster |
| linalg.norm | 3 elements | 745.4 | 78.5 | 9.50× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,650.0 | 170.0 | 9.71× faster |
| Output reuse: mean | 8 × 3, float64 | 2,340.0 | 240.0 | 9.75× faster |
| all | 3 elements | 1,128.8 | 114.9 | 9.82× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,400.0 | 650.0 | 9.85× faster |
| 3D vector distance | pre-existing rows | 1,039.2 | 104.0 | 9.99× faster |
| 2D vector distance | pre-existing rows | 1,044.6 | 104.1 | 10.03× faster |
| Output reuse: all | 512 × 3, float64 | 5,030.0 | 500.0 | 10.06× faster |
| distance | 3 elements | 1,042.0 | 103.5 | 10.07× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,395.0 | 830.0 | 10.11× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 20,057.1 | 1,978.0 | 10.14× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,200.0 | 600.0 | 10.33× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,010.0 | 190.0 | 10.58× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,350.0 | 600.0 | 10.58× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,400.0 | 600.0 | 10.67× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,070.0 | 280.0 | 10.96× faster |
| determinant | 3 × 3 | 1,528.4 | 137.3 | 11.13× faster |
| mean | 3 elements | 1,662.5 | 148.5 | 11.20× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,800.5 | 600.0 | 11.33× faster |
| sort | 1,024 elements, non-monotonic, repeated | 19,367.6 | 1,697.5 | 11.41× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,850.0 | 600.0 | 11.42× faster |
| nansum | 3 elements, finite/NaN | 2,377.0 | 205.5 | 11.57× faster |
| linalg.det | 3 × 3 | 1,514.9 | 129.9 | 11.66× faster |
| Output reuse: std | 8 × 3, float64 | 5,470.1 | 460.0 | 11.89× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,745.1 | 230.0 | 11.94× faster |
| Output reuse: var | 8 × 3, float64 | 5,215.0 | 430.0 | 12.13× faster |
| linspace | 3 elements | 2,496.5 | 200.7 | 12.44× faster |
| 2D vector normalization | pre-existing rows | 1,205.5 | 96.3 | 12.52× faster |
| normalize | 3 elements | 1,221.1 | 97.2 | 12.56× faster |
| unique: return counts | 8 elements | 5,100.1 | 405.0 | 12.59× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 28,145.2 | 2,170.0 | 12.97× faster |
| random.randint | 3 elements | 2,704.0 | 207.5 | 13.03× faster |
| argwhere | 3 elements | 1,538.8 | 117.9 | 13.05× faster |
| Arguments: unique equal nan | 8 elements | 4,970.0 | 380.0 | 13.08× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 28,940.2 | 2,140.0 | 13.52× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,830.0 | 570.1 | 13.73× faster |
| 3D vector normalization | pre-existing rows | 1,309.4 | 94.9 | 13.80× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,720.1 | 620.0 | 14.06× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,550.2 | 1,950.0 | 14.13× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 30,665.2 | 2,170.0 | 14.13× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,430.2 | 1,940.0 | 14.14× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 30,980.2 | 2,130.1 | 14.54× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,390.0 | 370.0 | 14.57× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,970.2 | 1,920.0 | 14.57× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,945.2 | 1,910.0 | 14.63× faster |
| tile | 3 elements | 1,985.0 | 132.0 | 15.04× faster |
| nanmin | 3 elements, finite/NaN | 1,692.5 | 111.5 | 15.18× faster |
| nanmax | 3 elements, finite/NaN | 1,714.5 | 112.5 | 15.24× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,655.1 | 370.0 | 15.28× faster |
| Array protocol: contains | 3 int64 elements | 1,062.7 | 69.5 | 15.29× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 24,900.0 | 1,600.0 | 15.56× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 25,300.0 | 1,600.0 | 15.81× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 25,300.0 | 1,600.0 | 15.81× faster |
| Arguments: var correction | 8 × 3, float64 | 5,600.0 | 350.0 | 16.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 24,901.0 | 1,550.0 | 16.07× faster |
| Arguments: unique options | 8 elements | 9,370.1 | 580.1 | 16.15× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,580.0 | 340.0 | 16.41× faster |
| Output reuse: concatenate | 512 × 3, float64 | 24,850.2 | 1,490.0 | 16.68× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,340.0 | 320.0 | 16.69× faster |
| roll | 3 elements | 5,015.0 | 298.0 | 16.83× faster |
| Arguments: std correction | 8 × 3, float64 | 5,860.1 | 340.0 | 17.24× faster |
| unique | 1,024 elements | 8,232.3 | 477.1 | 17.25× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,860.2 | 1,450.0 | 17.83× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 24,885.2 | 1,390.0 | 17.90× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,970.1 | 1,440.0 | 18.03× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,710.2 | 1,420.0 | 18.81× faster |
| sum function: out | 512 × 4 × 3, float64 | 27,230.1 | 1,420.0 | 19.18× faster |
| Output reuse: ptp | 512 × 3, float64 | 17,190.1 | 860.0 | 19.99× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 24,600.0 | 1,100.0 | 22.36× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 24,700.0 | 1,100.0 | 22.45× faster |
| unique | 3 elements | 5,200.0 | 221.9 | 23.43× faster |
| std | 3 elements | 5,513.5 | 211.5 | 26.07× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 19,505.2 | 680.0 | 28.68× faster |
| unique: axis=0, return counts | 512 × 2 | 140,515.9 | 4,500.1 | 31.23× faster |
| unique: axis=0, return index | 8 × 2 | 15,950.1 | 510.0 | 31.27× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 23,220.2 | 735.0 | 31.59× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 154,706.0 | 4,565.1 | 33.89× faster |
| unique: axis=0, return index | 512 × 2 | 139,320.9 | 4,090.1 | 34.06× faster |
| unique: axis=0, return counts | 8 × 2 | 19,005.1 | 550.0 | 34.55× faster |
| isclose | 3 elements | 8,698.6 | 247.5 | 35.15× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 188,261.2 | 5,080.0 | 37.06× faster |
| allclose | 3 elements | 9,591.1 | 142.5 | 67.31× faster |
| 3D vector cross product | pre-existing rows | 11,037.1 | 97.0 | 113.78× faster |
| Array protocol: repr | 3 int64 elements | 12,949.1 | 113.1 | 114.49× faster |
| cross | 3 elements | 11,059.1 | 95.2 | 116.17× faster |
| coplanar | 4 points | 14,473.6 | 55.5 | 260.79× faster |
| coplanar | 1,024 points | 689,827.1 | 981.5 | 702.83× faster |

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

# nvarray full benchmark (aarch64, linux)

**2026-12-07 00:20 MST** · **3410 benchmark measurements** · **1705 NumPy comparisons**

nvarray faster than NumPy: **1694/1705**
Median nvarray vs NumPy: **2.09× faster** · Average nvarray vs NumPy: **2.88× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| true divide **NumPy wins** | 1,024 elements | 486.0 | 1,352.7 | 2.78× slower |
| asarray **NumPy wins** | 3 elements | 70.0 | 76.0 | 1.09× slower |
| zeros **NumPy wins** | 1,024 elements | 207.4 | 223.3 | 1.08× slower |
| Array method: tolist.rows.int **NumPy wins** | 1,024 × 3 int64 | 77,184.8 | 79,778.8 | 1.03× slower |
| empty **NumPy wins** | 3 elements | 130.5 | 134.8 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 75.0 | 77.0 | 1.03× slower |
| empty **NumPy wins** | 1,024 elements | 160.3 | 163.1 | 1.02× slower |
| zeros **NumPy wins** | 3 elements | 138.7 | 140.1 | 1.01× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 75.0 | 75.5 | 1.01× slower |
| Array method: reshape **NumPy wins** | 3 elements | 181.1 | 181.7 | 1.00× slower |
| asarray | 1,024 elements | 76.0 | 76.0 | same speed |
| Array method: reshape | 1,024 elements | 178.2 | 173.7 | 1.03× faster |
| Array method: tolist | 3 elements | 135.6 | 131.7 | 1.03× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 92,711.3 | 88,707.3 | 1.05× faster |
| Array method: tobytes | 1,024 elements | 220.0 | 208.9 | 1.05× faster |
| Array method: tolist | 1,024 elements | 16,900.6 | 15,875.1 | 1.06× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,304.5 | 1,205.1 | 1.08× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 76,877.8 | 70,876.8 | 1.08× faster |
| Array method: tolist.rows | 3 × 3 float64 | 230.5 | 210.0 | 1.10× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 151.0 | 135.5 | 1.11× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 61,939.7 | 54,998.7 | 1.13× faster |
| power | 1,024 elements | 7,169.2 | 6,334.4 | 1.13× faster |
| nvarray | 3 elements | 136.7 | 120.3 | 1.14× faster |
| pow | 1,024 elements | 7,200.0 | 6,319.7 | 1.14× faster |
| Array method: tobytes | 3 elements | 99.8 | 87.5 | 1.14× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,509.8 | 1,322.8 | 1.14× faster |
| nvarray | 1,024 elements | 227.6 | 199.0 | 1.14× faster |
| abs | 1,024 elements | 396.2 | 339.6 | 1.17× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 700.0 | 600.0 | 1.17× faster |
| subtract | 1,024 elements | 456.5 | 386.4 | 1.18× faster |
| divide | 1,024 elements | 477.8 | 404.4 | 1.18× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,300.0 | 1,100.0 | 1.18× faster |
| sqrt | 1,024 elements | 595.5 | 503.1 | 1.18× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,500.0 | 4,600.0 | 1.20× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 500.0 | 1.20× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 500.0 | 1.20× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 500.0 | 1.20× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 500.0 | 1.20× faster |
| integer negative | 1,024 elements, int64 | 375.6 | 312.3 | 1.20× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,895.1 | 11,510.0 | 1.21× faster |
| add | 1,024 elements | 451.2 | 373.1 | 1.21× faster |
| sin out | 512 elements | 2,360.0 | 1,940.1 | 1.22× faster |
| Array method: prod | 1,024 elements | 1,758.5 | 1,440.5 | 1.22× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 14,055.0 | 11,470.0 | 1.23× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 14,160.0 | 11,540.1 | 1.23× faster |
| absolute | 1,024 elements | 386.7 | 315.1 | 1.23× faster |
| multiply | 1,024 elements | 450.6 | 364.7 | 1.24× faster |
| tan | 1,024 elements | 4,628.2 | 3,732.2 | 1.24× faster |
| transpose | 1 × 3 | 329.0 | 265.0 | 1.24× faster |
| integer floor divide | 1,024 elements, int64 | 1,259.7 | 1,014.0 | 1.24× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 750.0 | 600.0 | 1.25× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,000.0 | 799.9 | 1.25× faster |
| in-place power | 1,024 elements | 1,000.0 | 799.9 | 1.25× faster |
| Array method: ravel | 3 elements | 120.1 | 96.0 | 1.25× faster |
| transpose | 16 × 64 | 329.5 | 263.0 | 1.25× faster |
| negative | 1,024 elements | 393.3 | 312.2 | 1.26× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,330.0 | 1,055.0 | 1.26× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,900.0 | 1.26× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,900.0 | 1.26× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 10,300.0 | 8,150.0 | 1.26× faster |
| operator.floordiv | 1,024 elements | 1,285.8 | 1,014.9 | 1.27× faster |
| arange | 1,024 elements | 656.4 | 517.3 | 1.27× faster |
| sign | 1,024 elements | 735.6 | 578.1 | 1.27× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,800.0 | 2,200.0 | 1.27× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 550.0 | 1.27× faster |
| in-place mod | 1,024 elements | 2,300.0 | 1,800.0 | 1.28× faster |
| integer power | 1,024 elements, int64 | 1,566.4 | 1,225.6 | 1.28× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,417.6 | 1,107.7 | 1.28× faster |
| interp | 1,024 elements | 3,475.5 | 2,702.5 | 1.29× faster |
| unique: return counts | 512 elements | 7,830.1 | 6,080.0 | 1.29× faster |
| Array method: ravel | 1,024 elements | 120.3 | 93.4 | 1.29× faster |
| integer operator.power | 1,024 elements, int64 | 1,593.2 | 1,233.8 | 1.29× faster |
| integer multiply | 1,024 elements, int64 | 639.9 | 493.7 | 1.30× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 10,000.0 | 7,700.0 | 1.30× faster |
| isfinite | 1,024 elements | 382.5 | 294.5 | 1.30× faster |
| integer pow | 1,024 elements, int64 | 1,580.5 | 1,216.1 | 1.30× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,300.0 | 1,000.0 | 1.30× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,300.0 | 1,000.0 | 1.30× faster |
| Array method: transpose | 3 elements | 217.0 | 166.5 | 1.30× faster |
| Array method: transpose | 1,024 elements | 216.0 | 165.5 | 1.31× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,350.0 | 1,800.0 | 1.31× faster |
| 2D multiply with masked broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 7,200.0 | 5,500.0 | 1.31× faster |
| hypot | 1,024 elements | 4,464.4 | 3,401.1 | 1.31× faster |
| integer operator.multiply | 1,024 elements, int64 | 658.4 | 500.5 | 1.32× faster |
| random.rand | 1,024 elements | 4,148.5 | 3,153.0 | 1.32× faster |
| 2D power with masked broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 13,800.0 | 10,400.0 | 1.33× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,170.0 | 880.0 | 1.33× faster |
| isnan | 1,024 elements | 393.0 | 295.5 | 1.33× faster |
| 2D power with masked broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,300.0 | 10,000.0 | 1.33× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,200.0 | 900.5 | 1.33× faster |
| 2D logical xor with masked broadcast output | 512 × 3, int64/float64, contiguous | 8,400.0 | 6,300.0 | 1.33× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 450.0 | 1.33× faster |
| minimum | 1,024 elements | 452.0 | 338.0 | 1.34× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,950.0 | 2,200.0 | 1.34× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,550.0 | 1,900.0 | 1.34× faster |
| isinf | 1,024 elements | 393.0 | 292.0 | 1.35× faster |
| concatenate | 1,024 elements | 725.5 | 539.0 | 1.35× faster |
| Array method: copy | 3 elements | 184.7 | 137.2 | 1.35× faster |
| maximum | 1,024 elements | 455.9 | 337.5 | 1.35× faster |
| squeeze | 1 × 16 × 64 | 246.5 | 182.0 | 1.35× faster |
| Array method: copy | 1,024 elements | 341.6 | 251.7 | 1.36× faster |
| remainder | 3 elements | 264.0 | 193.9 | 1.36× faster |
| 2D power with masked broadcast output | 512 × 3, float64/int64, contiguous | 13,350.0 | 9,800.0 | 1.36× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 2,200.0 | 1.36× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,000.0 | 2,200.0 | 1.36× faster |
| 2D add with masked broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 7,500.0 | 5,500.0 | 1.36× faster |
| 2D power with masked broadcast output | 512 × 3, int64/int64, contiguous | 8,900.0 | 6,500.0 | 1.37× faster |
| unique | 1,024 elements | 8,593.7 | 6,269.6 | 1.37× faster |
| power | 3 elements | 272.2 | 198.2 | 1.37× faster |
| where(condition): 1d | 8 elements | 330.0 | 240.0 | 1.38× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D subtract with masked broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 7,100.0 | 5,150.0 | 1.38× faster |
| logical xor | 1,024 elements | 893.2 | 647.5 | 1.38× faster |
| integer equal | 1,024 elements, int64 | 421.2 | 305.0 | 1.38× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 900.0 | 650.0 | 1.38× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 650.0 | 1.38× faster |
| pow | 3 elements | 271.5 | 195.7 | 1.39× faster |
| 2D logical and with masked broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,800.0 | 4,900.0 | 1.39× faster |
| greater | 1,024 elements | 421.9 | 303.5 | 1.39× faster |
| imag | 3 elements | 226.0 | 162.5 | 1.39× faster |
| integer less | 1,024 elements, int64 | 420.9 | 302.6 | 1.39× faster |
| mod | 3 elements | 264.5 | 190.1 | 1.39× faster |
| 2D logical xor with masked broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,700.0 | 4,800.0 | 1.40× faster |
| 2D power with masked broadcast output | 512 × 3, int64/float64, contiguous | 14,100.0 | 10,100.0 | 1.40× faster |
| unique: return index | 512 elements | 9,815.0 | 7,025.0 | 1.40× faster |
| integer less equal | 1,024 elements, int64 | 416.2 | 297.7 | 1.40× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,400.0 | 1,000.0 | 1.40× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,400.0 | 1,000.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 500.0 | 1.40× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,700.0 | 8,350.0 | 1.40× faster |
| integer greater equal | 1,024 elements, int64 | 417.8 | 298.0 | 1.40× faster |
| integer operator.negative | 1,024 elements, int64 | 438.5 | 312.6 | 1.40× faster |
| array | 3 elements | 230.3 | 164.1 | 1.40× faster |
| random.seed | seed value | 1,455.5 | 1,037.0 | 1.40× faster |
| radians | 3 elements | 225.6 | 160.4 | 1.41× faster |
| integer minimum | 1,024 elements, int64 | 453.2 | 321.1 | 1.41× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 1,700.0 | 1.41× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,300.0 | 920.1 | 1.41× faster |
| divmod | 1,024 elements | 5,492.0 | 3,885.2 | 1.41× faster |
| equal | 1,024 elements | 420.6 | 297.5 | 1.41× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 850.0 | 600.0 | 1.42× faster |
| count nonzero | 1,024 elements | 538.0 | 379.5 | 1.42× faster |
| array split | 1,024 elements | 4,689.5 | 3,307.5 | 1.42× faster |
| 2D add with masked broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 7,100.0 | 5,000.0 | 1.42× faster |
| less equal | 1,024 elements | 424.7 | 298.7 | 1.42× faster |
| 2D logical or with masked broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,700.0 | 4,700.0 | 1.43× faster |
| greater equal | 1,024 elements | 423.7 | 296.8 | 1.43× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 2,100.5 | 1.43× faster |
| 2D power with masked broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 9,000.0 | 6,300.0 | 1.43× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,000.0 | 700.0 | 1.43× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,150.0 | 2,900.0 | 1.43× faster |
| integer operator.equal | 1,024 elements, int64 | 432.0 | 301.1 | 1.43× faster |
| less | 1,024 elements | 427.7 | 298.1 | 1.43× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 2,300.0 | 1.43× faster |
| linalg.det | 32 × 32 | 6,615.1 | 4,609.1 | 1.44× faster |
| Array method: astype | 1,024 elements | 488.9 | 340.6 | 1.44× faster |
| arctan | 1,024 elements | 3,664.0 | 2,551.0 | 1.44× faster |
| concatenate | 3 elements | 424.5 | 295.5 | 1.44× faster |
| degrees | 3 elements | 226.6 | 157.6 | 1.44× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 30,835.1 | 21,430.0 | 1.44× faster |
| imag | 1,024 elements | 326.0 | 226.5 | 1.44× faster |
| integer operator.greater equal | 1,024 elements, int64 | 436.9 | 303.2 | 1.44× faster |
| operator.divmod | 1,024 elements | 2,034.6 | 1,410.2 | 1.44× faster |
| 2D logical xor with masked broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,100.0 | 6,300.0 | 1.44× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,300.0 | 900.0 | 1.44× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,300.0 | 900.0 | 1.44× faster |
| determinant | 32 × 32 | 6,617.0 | 4,580.9 | 1.44× faster |
| fromiter | 1,024 elements | 14,494.0 | 10,024.0 | 1.45× faster |
| deg2rad | 3 elements | 230.7 | 159.5 | 1.45× faster |
| rad2deg | 3 elements | 228.7 | 157.8 | 1.45× faster |
| integer greater | 1,024 elements, int64 | 431.4 | 297.6 | 1.45× faster |
| integer operator.less | 1,024 elements, int64 | 434.9 | 299.8 | 1.45× faster |
| 2D multiply with masked broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 7,550.0 | 5,200.0 | 1.45× faster |
| 2D logical xor with masked broadcast output | 512 × 3, float64/int64, contiguous | 9,150.5 | 6,300.0 | 1.45× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 31,130.1 | 21,405.1 | 1.45× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 1,100.0 | 1.45× faster |
| sqrt out | 512 elements | 510.0 | 350.0 | 1.46× faster |
| 2D less with masked broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 7,300.0 | 5,000.0 | 1.46× faster |
| 2D logical xor with masked broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,200.0 | 6,300.0 | 1.46× faster |
| integer operator.greater | 1,024 elements, int64 | 440.4 | 301.2 | 1.46× faster |
| 2D logical or with masked broadcast output | 512 × 3, float64/int64, contiguous | 8,150.0 | 5,550.5 | 1.47× faster |
| integer maximum | 1,024 elements, int64 | 469.7 | 319.7 | 1.47× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 2,450.0 | 1.47× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,000.0 | 3,400.0 | 1.47× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,000.0 | 3,400.0 | 1.47× faster |
| 2D mod with masked broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 7,500.5 | 5,100.0 | 1.47× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,300.0 | 3,600.0 | 1.47× faster |
| 2D logical or with masked broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,250.0 | 5,600.0 | 1.47× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 31,900.1 | 21,580.1 | 1.48× faster |
| 2D less equal with masked broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 7,400.0 | 5,000.0 | 1.48× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 2,500.0 | 1.48× faster |
| integer abs | 1,024 elements, int64 | 455.9 | 307.9 | 1.48× faster |
| integer operator.less equal | 1,024 elements, int64 | 448.1 | 302.4 | 1.48× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,900.5 | 8,700.0 | 1.48× faster |
| bitwise not | 1,024 elements | 479.0 | 322.7 | 1.48× faster |
| integer divmod | 1,024 elements, int64 | 2,031.5 | 1,368.3 | 1.48× faster |
| bitwise invert | 1,024 elements | 476.0 | 320.6 | 1.48× faster |
| multiply | 3 elements | 257.9 | 173.6 | 1.49× faster |
| subtract | 3 elements | 258.2 | 173.8 | 1.49× faster |
| where(condition): 2d | 8 × 2 | 520.0 | 350.0 | 1.49× faster |
| integer remainder | 1,024 elements, int64 | 1,706.5 | 1,146.0 | 1.49× faster |
| 2D logical and with masked broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,200.0 | 5,500.0 | 1.49× faster |
| 2D logical or with masked broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,200.0 | 5,500.0 | 1.49× faster |
| integer subtract | 1,024 elements, int64 | 489.6 | 327.5 | 1.49× faster |
| var | 1,024 elements | 5,940.0 | 3,968.0 | 1.50× faster |
| squeeze | 1 × 3 | 243.5 | 162.5 | 1.50× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,732.6 | 1,155.4 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,500.0 | 1,000.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 900.0 | 600.0 | 1.50× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 2,400.0 | 1.50× faster |
| 2D multiply with masked broadcast output | 512 × 3, int64/float64, contiguous | 7,500.0 | 5,000.0 | 1.50× faster |
| 2D greater equal with masked broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 7,800.0 | 5,200.0 | 1.50× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,110.0 | 740.0 | 1.50× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,900.0 | 2,600.0 | 1.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 2,200.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 1,000.0 | 1.50× faster |
| in-place power | 3 elements | 600.0 | 400.0 | 1.50× faster |
| 2D logical and with masked broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 799.9 | 1.50× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,450.5 | 2,300.0 | 1.50× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 32,510.2 | 21,595.1 | 1.51× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,110.0 | 4,055.0 | 1.51× faster |
| float64 | scalar 1,024 | 129.0 | 85.5 | 1.51× faster |
| 2D logical and with masked broadcast output | 512 × 3, float64/int64, contiguous | 8,150.5 | 5,400.0 | 1.51× faster |
| 2D logical and with masked broadcast output | 512 × 3, int64/float64, contiguous | 8,000.0 | 5,300.0 | 1.51× faster |
| 2D divide with masked broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 7,100.0 | 4,700.0 | 1.51× faster |
| 2D true divide with masked broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 7,100.0 | 4,700.0 | 1.51× faster |
| integer operator.absolute | 1,024 elements, int64 | 472.4 | 312.2 | 1.51× faster |
| not equal | 1,024 elements | 460.1 | 302.9 | 1.52× faster |
| invert | 1,024 elements | 471.4 | 310.3 | 1.52× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,125.0 | 4,030.0 | 1.52× faster |
| split | 1,024 elements | 5,349.5 | 3,519.5 | 1.52× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,800.0 | 2,500.0 | 1.52× faster |
| 2D subtract with masked broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 7,600.0 | 5,000.0 | 1.52× faster |
| 2D remainder with masked broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 7,600.0 | 5,000.0 | 1.52× faster |
| float64 | scalar 3 | 130.0 | 85.5 | 1.52× faster |
| integer mod | 1,024 elements, int64 | 1,762.9 | 1,159.3 | 1.52× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 531.2 | 349.1 | 1.52× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 2,300.0 | 1.52× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,500.0 | 2,300.0 | 1.52× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 2,035.0 | 1,335.0 | 1.52× faster |
| unique with inverse indices | 512 elements, float64, reversed | 13,050.0 | 8,550.0 | 1.53× faster |
| bincount | 3 elements | 260.5 | 170.5 | 1.53× faster |
| flip | 1,024 elements | 374.5 | 245.0 | 1.53× faster |
| 2D add with masked broadcast output | 512 × 3, int64/float64, contiguous | 7,500.0 | 4,900.0 | 1.53× faster |
| 2D divide with masked broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 7,500.0 | 4,900.0 | 1.53× faster |
| 2D multiply with masked broadcast output | 512 × 3, float64/int64, contiguous | 7,200.5 | 4,700.0 | 1.53× faster |
| left shift | 1,024 elements | 539.8 | 352.3 | 1.53× faster |
| bitwise or | 1,024 elements | 518.2 | 338.2 | 1.53× faster |
| integer operator.invert | 1,024 elements, int64 | 483.4 | 314.9 | 1.54× faster |
| atleast 1d | 1,024 elements | 215.0 | 140.0 | 1.54× faster |
| integer operator.subtract | 1,024 elements, int64 | 509.4 | 330.7 | 1.54× faster |
| 2D true divide with masked broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 7,550.5 | 4,900.5 | 1.54× faster |
| integer true divide | 1,024 elements, int64 | 1,289.4 | 836.0 | 1.54× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,100.0 | 3,300.0 | 1.55× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,100.0 | 3,300.0 | 1.55× faster |
| 2D greater with masked broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 8,300.0 | 5,350.0 | 1.55× faster |
| 2D logical or with masked broadcast output | 512 × 3, int64/float64, contiguous | 8,850.0 | 5,700.0 | 1.55× faster |
| 2D subtract with masked broadcast output | 512 × 3, float64/int64, contiguous | 7,300.0 | 4,700.0 | 1.55× faster |
| iterable | 3 elements | 116.5 | 75.0 | 1.55× faster |
| bitwise xor | 1,024 elements | 529.0 | 340.1 | 1.56× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,400.0 | 900.0 | 1.56× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,400.0 | 900.0 | 1.56× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,400.0 | 899.9 | 1.56× faster |
| around.decimals | 1,024 elements | 2,252.5 | 1,447.0 | 1.56× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,300.0 | 3,400.0 | 1.56× faster |
| fmin | 1,024 elements | 482.5 | 309.5 | 1.56× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,900.0 | 2,500.0 | 1.56× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,900.0 | 2,500.0 | 1.56× faster |
| floor divide | 1,024 elements | 5,090.4 | 3,259.3 | 1.56× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 5,000.0 | 3,200.0 | 1.56× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 5,000.0 | 3,200.0 | 1.56× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,600.0 | 2,300.0 | 1.57× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,600.0 | 2,300.0 | 1.57× faster |
| fmax | 1,024 elements | 484.5 | 309.5 | 1.57× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 248.0 | 158.4 | 1.57× faster |
| 2D logical and with masked broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,300.0 | 5,300.0 | 1.57× faster |
| divide | 3 elements | 250.4 | 159.8 | 1.57× faster |
| var | 3 elements | 5,069.5 | 3,230.5 | 1.57× faster |
| 2D logical xor with masked broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,800.0 | 7,500.0 | 1.57× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 540.3 | 343.4 | 1.57× faster |
| true divide | 3 elements | 253.6 | 161.0 | 1.58× faster |
| sort | 1,024 elements, non-monotonic, repeated | 19,584.6 | 12,415.0 | 1.58× faster |
| array split | 3 elements | 4,090.0 | 2,592.5 | 1.58× faster |
| sum method: axis=(0,2), dtype=float64, out, where mask | 8 × 4 × 3, float64 | 1,625.0 | 1,030.0 | 1.58× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,700.5 | 8,050.0 | 1.58× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,900.0 | 1.58× faster |
| bitwise and | 1,024 elements | 541.0 | 342.1 | 1.58× faster |
| integer not equal | 1,024 elements, int64 | 467.9 | 295.8 | 1.58× faster |
| integer divide | 1,024 elements, int64 | 1,293.5 | 817.0 | 1.58× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,800.0 | 2,400.0 | 1.58× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 950.0 | 600.0 | 1.58× faster |
| flip | 3 elements | 380.0 | 240.0 | 1.58× faster |
| 2D add with masked broadcast output | 512 × 3, float64/int64, contiguous | 7,300.0 | 4,600.0 | 1.59× faster |
| trunc | 1,024 elements | 409.5 | 258.0 | 1.59× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 10,000.0 | 6,300.0 | 1.59× faster |
| iterable | 1,024 elements | 117.5 | 74.0 | 1.59× faster |
| 2D vector subtraction | pre-existing rows | 279.7 | 175.9 | 1.59× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,360.0 | 855.0 | 1.59× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,500.0 | 2,200.0 | 1.59× faster |
| square | 1,024 elements | 406.5 | 255.5 | 1.59× faster |
| integer operator.not equal | 1,024 elements, int64 | 478.1 | 300.5 | 1.59× faster |
| floor divide | 3 elements | 268.1 | 168.5 | 1.59× faster |
| right shift | 1,024 elements | 596.2 | 374.6 | 1.59× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,300.0 | 2,700.0 | 1.59× faster |
| 3D vector subtraction | pre-existing rows | 281.4 | 176.6 | 1.59× faster |
| 2D subtract with masked broadcast output | 512 × 3, int64/float64, contiguous | 7,500.0 | 4,700.0 | 1.60× faster |
| 2D logical and with masked broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 750.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 800.0 | 500.0 | 1.60× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 4,000.0 | 2,500.0 | 1.60× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 750.0 | 1.60× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 1,000.0 | 1.60× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D vector component-wise multiplication | pre-existing rows | 279.4 | 174.6 | 1.60× faster |
| 3D vector component-wise multiplication | pre-existing rows | 280.4 | 175.2 | 1.60× faster |
| 3D vector addition | pre-existing rows | 281.9 | 175.9 | 1.60× faster |
| fmin.different | 1,024 elements | 447.5 | 279.0 | 1.60× faster |
| 2D floor divide with masked broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 7,700.0 | 4,800.0 | 1.60× faster |
| 2D remainder with masked broadcast output | 512 × 3, int64/int64, contiguous | 7,700.0 | 4,800.0 | 1.60× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,050.0 | 1,900.0 | 1.61× faster |
| random.uniform | 1,024 elements | 5,114.5 | 3,176.5 | 1.61× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,450.0 | 900.0 | 1.61× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 15,650.0 | 9,700.0 | 1.61× faster |
| 2D mod with masked broadcast output | 512 × 3, int64/int64, contiguous | 7,750.0 | 4,800.0 | 1.61× faster |
| 2D vector addition | pre-existing rows | 282.8 | 174.8 | 1.62× faster |
| atleast 1d | 3 elements | 225.0 | 139.0 | 1.62× faster |
| logical and | 1,024 elements | 786.4 | 485.6 | 1.62× faster |
| arange | 3 elements | 282.2 | 174.1 | 1.62× faster |
| logical or | 3 elements | 248.8 | 153.4 | 1.62× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 32,385.1 | 19,945.1 | 1.62× faster |
| 2D add with masked broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 7,000.0 | 4,300.0 | 1.63× faster |
| 2D multiply with masked broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 7,000.0 | 4,300.0 | 1.63× faster |
| operator.xor | 1,024 elements | 559.0 | 343.2 | 1.63× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,900.0 | 1.63× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 2,200.0 | 1.64× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 2,200.0 | 1.64× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,600.0 | 2,200.0 | 1.64× faster |
| 2D divide with masked broadcast output | 512 × 3, float64/int64, contiguous | 7,200.0 | 4,400.0 | 1.64× faster |
| split | 3 elements | 4,592.5 | 2,803.5 | 1.64× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,900.0 | 3,600.0 | 1.64× faster |
| ceil | 1,024 elements | 387.4 | 236.3 | 1.64× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 32,670.1 | 19,895.1 | 1.64× faster |
| integer absolute | 1,024 elements, int64 | 504.6 | 307.1 | 1.64× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,150.5 | 700.0 | 1.64× faster |
| log1p | 1,024 elements | 5,310.0 | 3,225.5 | 1.65× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 850.0 | 1.65× faster |
| vecdot | 3 elements | 436.0 | 264.5 | 1.65× faster |
| round.decimals | 1,024 elements | 2,376.5 | 1,441.5 | 1.65× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,800.0 | 2,300.0 | 1.65× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,800.0 | 2,300.0 | 1.65× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,800.0 | 2,300.0 | 1.65× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,400.0 | 7,500.0 | 1.65× faster |
| 2D subtract with masked broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,800.0 | 4,100.0 | 1.66× faster |
| 2D true divide with masked broadcast output | 512 × 3, float64/int64, contiguous | 7,300.0 | 4,400.0 | 1.66× faster |
| 2D divide with masked broadcast output | 512 × 3, int64/int64, contiguous | 7,650.0 | 4,600.0 | 1.66× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 11,150.0 | 6,700.0 | 1.66× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,565.1 | 940.0 | 1.67× faster |
| fromiter | 3 elements | 455.5 | 273.5 | 1.67× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,800.0 | 1.67× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 2,100.0 | 1.67× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,620.0 | 970.0 | 1.67× faster |
| cumsum | 1,024 elements | 4,769.5 | 2,855.5 | 1.67× faster |
| 2D logical and with masked broadcast output | 512 × 3, int64/int64, contiguous | 7,600.0 | 4,550.0 | 1.67× faster |
| operator.left shift | 1,024 elements | 591.9 | 353.9 | 1.67× faster |
| 2D true divide with masked broadcast output | 512 × 3, int64/int64, contiguous | 7,700.0 | 4,600.0 | 1.67× faster |
| 2D less equal with masked broadcast output | 512 × 3, int64/int64, contiguous | 7,700.0 | 4,600.0 | 1.67× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 12,400.0 | 7,400.0 | 1.68× faster |
| arcsinh | 1,024 elements | 7,231.5 | 4,315.5 | 1.68× faster |
| empty like | 1,024 elements | 244.0 | 145.5 | 1.68× faster |
| floor | 1,024 elements | 395.7 | 235.6 | 1.68× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,750.0 | 6,400.0 | 1.68× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,200.0 | 2,500.0 | 1.68× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 2,200.0 | 1.68× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 2,200.0 | 1.68× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 6,600.0 | 1.68× faster |
| take | 1,024 elements | 1,420.0 | 842.0 | 1.69× faster |
| indices | 32 × 32 | 2,517.0 | 1,490.5 | 1.69× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,800.0 | 5,800.0 | 1.69× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 650.0 | 1.69× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,300.0 | 1.69× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,200.0 | 1,300.0 | 1.69× faster |
| rint | 1,024 elements | 419.0 | 247.5 | 1.69× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 11,200.0 | 6,600.0 | 1.70× faster |
| logical or | 1,024 elements | 787.1 | 463.6 | 1.70× faster |
| operator.right shift | 1,024 elements | 620.7 | 365.3 | 1.70× faster |
| fabs | 3 elements | 249.0 | 146.5 | 1.70× faster |
| log | 1,024 elements | 3,797.0 | 2,226.0 | 1.71× faster |
| 2D not equal with masked broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,400.0 | 5,500.0 | 1.71× faster |
| Array method: all | 1,024 elements | 830.9 | 485.7 | 1.71× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,700.0 | 6,250.0 | 1.71× faster |
| integer add | 1,024 elements, int64 | 489.1 | 285.5 | 1.71× faster |
| log2 | 1,024 elements | 3,912.5 | 2,283.0 | 1.71× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,800.0 | 1,050.0 | 1.71× faster |
| 2D logical or with masked broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical or with masked broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical xor with masked broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 700.0 | 1.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,100.0 | 1.71× faster |
| vecdot | 1,024 elements | 893.0 | 520.5 | 1.72× faster |
| remainder | 1,024 elements | 5,131.8 | 2,989.9 | 1.72× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,500.0 | 6,700.0 | 1.72× faster |
| 2D divide with masked broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 7,900.0 | 4,600.0 | 1.72× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,500.0 | 3,200.0 | 1.72× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,300.0 | 2,500.0 | 1.72× faster |
| logical xor | 3 elements | 257.9 | 149.9 | 1.72× faster |
| mod | 1,024 elements | 5,105.3 | 2,966.4 | 1.72× faster |
| integer operator.add | 1,024 elements, int64 | 502.0 | 291.0 | 1.73× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,800.0 | 2,200.0 | 1.73× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,800.0 | 2,200.0 | 1.73× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 20,760.6 | 11,990.5 | 1.73× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 11,100.5 | 6,400.0 | 1.73× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 1,900.0 | 1.74× faster |
| conjugate | 3 elements | 251.0 | 144.5 | 1.74× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,000.0 | 2,300.0 | 1.74× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,000.0 | 2,300.0 | 1.74× faster |
| 2D not equal with masked broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 7,400.0 | 4,250.0 | 1.74× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,500.0 | 6,600.0 | 1.74× faster |
| 2D divide with masked broadcast output | 512 × 3, int64/float64, contiguous | 7,500.0 | 4,300.0 | 1.74× faster |
| 2D true divide with masked broadcast output | 512 × 3, int64/float64, contiguous | 7,500.0 | 4,300.0 | 1.74× faster |
| sin where | 512 elements | 3,060.0 | 1,750.0 | 1.75× faster |
| arcsinh | 3 elements | 265.0 | 151.5 | 1.75× faster |
| 2D less with masked broadcast output | 512 × 3, int64/int64, contiguous | 7,700.0 | 4,400.0 | 1.75× faster |
| 2D less with masked broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,450.0 | 5,400.0 | 1.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 2,000.0 | 1.75× faster |
| frombuffer.writable | 3 elements | 196.0 | 112.0 | 1.75× faster |
| operator.divmod | 3 elements | 607.1 | 346.2 | 1.75× faster |
| empty like | 3 elements | 219.5 | 125.0 | 1.76× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 1,650.0 | 1.76× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,200.0 | 1,250.0 | 1.76× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,050.0 | 2,300.0 | 1.76× faster |
| frombuffer.writable | 1,024 elements | 197.5 | 112.0 | 1.76× faster |
| 2D not equal with masked broadcast output | 512 × 3, int64/float64, contiguous | 9,700.0 | 5,500.0 | 1.76× faster |
| integer divmod | 3 elements, int64 | 583.9 | 330.9 | 1.76× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 1,700.0 | 1.76× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,700.0 | 1.76× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 1,700.0 | 1.76× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,200.0 | 680.0 | 1.76× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 1,700.0 | 1.76× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 31,260.1 | 17,700.1 | 1.77× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,100.0 | 6,850.0 | 1.77× faster |
| arcsin | 1,024 elements | 4,305.5 | 2,436.5 | 1.77× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,050.0 | 6,800.0 | 1.77× faster |
| integer less | 3 elements, int64 | 254.5 | 143.6 | 1.77× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,700.0 | 6,600.0 | 1.77× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,700.0 | 6,600.0 | 1.77× faster |
| 2D floor divide with masked broadcast output | 512 × 3, int64/int64, contiguous | 7,800.0 | 4,400.0 | 1.77× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,500.0 | 3,100.0 | 1.77× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,500.0 | 3,100.0 | 1.77× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,900.0 | 6,700.0 | 1.78× faster |
| integer power | 3 elements, int64 | 253.8 | 142.6 | 1.78× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,100.0 | 2,300.0 | 1.78× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,950.0 | 6,700.0 | 1.78× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 31,615.1 | 17,715.1 | 1.78× faster |
| integer pow | 3 elements, int64 | 256.0 | 143.4 | 1.79× faster |
| 2D greater with masked broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,000.0 | 5,600.0 | 1.79× faster |
| 2D not equal with masked broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,000.0 | 5,600.0 | 1.79× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,400.0 | 1.79× faster |
| sin out where | 512 elements | 2,970.0 | 1,660.0 | 1.79× faster |
| fmax | 3 elements | 284.5 | 159.0 | 1.79× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 1,900.0 | 1.79× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 1,900.0 | 1.79× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,550.5 | 3,100.0 | 1.79× faster |
| where(condition): 1d | 512 elements | 1,200.0 | 670.0 | 1.79× faster |
| 2D greater with masked broadcast output | 512 × 3, int64/int64, contiguous | 8,600.5 | 4,800.0 | 1.79× faster |
| arctan2 | 3 elements | 293.0 | 163.3 | 1.79× faster |
| 2D greater with masked broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,700.0 | 5,400.0 | 1.80× faster |
| integer floor divide | 3 elements, int64 | 254.9 | 141.7 | 1.80× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D greater equal with masked broadcast output | 512 × 3, int64/int64, contiguous | 8,100.0 | 4,500.0 | 1.80× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,800.0 | 1,000.0 | 1.80× faster |
| in-place floor divide | 3 elements | 900.0 | 500.0 | 1.80× faster |
| in-place mod | 3 elements | 900.0 | 500.0 | 1.80× faster |
| logical and | 3 elements | 257.5 | 143.0 | 1.80× faster |
| 3D vector component-wise division | pre-existing rows | 276.8 | 153.6 | 1.80× faster |
| integer equal | 3 elements, int64 | 254.1 | 141.0 | 1.80× faster |
| 2D greater equal with masked broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,100.0 | 5,600.0 | 1.80× faster |
| 2D vector component-wise division | pre-existing rows | 274.7 | 152.2 | 1.80× faster |
| bitwise and | 3 elements | 257.8 | 142.8 | 1.81× faster |
| bitwise or | 3 elements | 255.3 | 141.4 | 1.81× faster |
| fmin | 3 elements | 284.5 | 157.5 | 1.81× faster |
| 2D equal with masked broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,400.0 | 5,200.0 | 1.81× faster |
| tan | 3 elements | 231.8 | 128.2 | 1.81× faster |
| 2D greater equal with masked broadcast output | 512 × 3, int64/float64, contiguous | 9,950.0 | 5,500.0 | 1.81× faster |
| prod | 1,024 elements | 2,431.5 | 1,344.0 | 1.81× faster |
| integer less equal | 3 elements, int64 | 255.7 | 141.3 | 1.81× faster |
| minimum | 3 elements | 259.2 | 143.0 | 1.81× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,900.0 | 2,700.0 | 1.81× faster |
| 2D true divide with masked broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 8,350.0 | 4,600.0 | 1.82× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,450.0 | 1,900.0 | 1.82× faster |
| sin out | 8 elements | 345.0 | 190.0 | 1.82× faster |
| copysign | 3 elements | 272.5 | 150.0 | 1.82× faster |
| exp | 1,024 elements | 3,393.5 | 1,867.5 | 1.82× faster |
| Array method: astype | 3 elements | 235.8 | 129.7 | 1.82× faster |
| sinh | 3 elements | 265.5 | 146.0 | 1.82× faster |
| cos | 3 elements | 230.8 | 126.9 | 1.82× faster |
| square | 3 elements | 253.0 | 139.0 | 1.82× faster |
| logical not | 1,024 elements | 706.6 | 388.2 | 1.82× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,650.5 | 6,400.0 | 1.82× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,300.0 | 6,200.0 | 1.82× faster |
| sqrt out | 8 elements | 310.0 | 170.0 | 1.82× faster |
| bitwise invert | 3 elements | 227.5 | 124.7 | 1.82× faster |
| arccos | 3 elements | 234.2 | 128.3 | 1.83× faster |
| 2D multiply with masked broadcast output | 512 × 3, int64/int64, contiguous | 7,500.0 | 4,100.0 | 1.83× faster |
| sum method: where mask | 8 × 4 × 3, float64 | 1,630.0 | 890.0 | 1.83× faster |
| less | 3 elements | 260.4 | 142.1 | 1.83× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,100.0 | 600.0 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,100.0 | 600.0 | 1.83× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,500.0 | 3,000.0 | 1.83× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 12,100.0 | 6,600.0 | 1.83× faster |
| 2D remainder with masked broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D less equal with masked broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical or with masked broadcast output | 512 × 3, int64/int64, contiguous | 7,700.0 | 4,200.0 | 1.83× faster |
| 2D logical xor with masked broadcast output | 512 × 3, int64/int64, contiguous | 7,700.0 | 4,200.0 | 1.83× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 6,600.0 | 1.83× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,200.0 | 1.83× faster |
| in-place bitwise and | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| in-place bitwise or | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| in-place bitwise xor | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| in-place left shift | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| in-place right shift | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| moveaxis | 1 × 3 | 2,128.5 | 1,160.0 | 1.83× faster |
| logical not | 3 elements | 229.1 | 124.7 | 1.84× faster |
| atleast 2d | 1,024 elements | 403.5 | 219.5 | 1.84× faster |
| arcsin | 3 elements | 258.5 | 140.5 | 1.84× faster |
| log10 | 3 elements | 253.0 | 137.5 | 1.84× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,600.0 | 6,300.0 | 1.84× faster |
| less equal | 3 elements | 262.1 | 142.2 | 1.84× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| interp.periodic | 1,024 elements | 26,363.1 | 14,273.5 | 1.85× faster |
| greater | 3 elements | 262.1 | 141.8 | 1.85× faster |
| maximum | 3 elements | 260.7 | 141.0 | 1.85× faster |
| integer greater | 3 elements, int64 | 257.4 | 139.2 | 1.85× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 2,000.0 | 1.85× faster |
| sin | 3 elements | 232.6 | 125.7 | 1.85× faster |
| 2D greater with masked broadcast output | 512 × 3, int64/float64, contiguous | 10,000.0 | 5,400.0 | 1.85× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,150.0 | 1,700.0 | 1.85× faster |
| 2D add with masked broadcast output | 512 × 3, int64/int64, contiguous | 7,600.0 | 4,100.0 | 1.85× faster |
| bincount | 1,024 elements | 1,330.0 | 717.5 | 1.85× faster |
| equal | 3 elements | 263.1 | 141.9 | 1.85× faster |
| hypot | 3 elements | 259.7 | 139.9 | 1.86× faster |
| integer positive | 3 elements, int64 | 225.0 | 121.2 | 1.86× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 700.0 | 1.86× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,300.0 | 700.0 | 1.86× faster |
| 2D equal with masked broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 7,900.0 | 4,250.0 | 1.86× faster |
| moveaxis | 16 × 64 | 2,102.0 | 1,130.0 | 1.86× faster |
| bitwise not | 3 elements | 225.3 | 121.0 | 1.86× faster |
| integer greater equal | 3 elements, int64 | 262.4 | 140.9 | 1.86× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,304.4 | 700.3 | 1.86× faster |
| integer remainder | 3 elements, int64 | 255.8 | 137.3 | 1.86× faster |
| right shift | 3 elements | 267.9 | 143.7 | 1.86× faster |
| column stack | 1,024 elements | 1,755.0 | 941.0 | 1.87× faster |
| 2D less with masked broadcast output | 512 × 3, float64/int64, contiguous | 9,700.0 | 5,200.0 | 1.87× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,600.0 | 3,000.0 | 1.87× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,600.0 | 3,000.0 | 1.87× faster |
| rint | 3 elements | 253.0 | 135.5 | 1.87× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,550.0 | 1,900.0 | 1.87× faster |
| integer negative | 3 elements, int64 | 225.0 | 120.4 | 1.87× faster |
| integer absolute | 3 elements, int64 | 220.8 | 118.1 | 1.87× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 394.5 | 210.5 | 1.87× faster |
| 2D logical or with masked broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D logical xor with masked broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D logical xor with masked broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 12,000.0 | 6,400.0 | 1.88× faster |
| integer multiply | 3 elements, int64 | 254.7 | 135.8 | 1.88× faster |
| integer maximum | 3 elements, int64 | 249.9 | 133.2 | 1.88× faster |
| integer mod | 3 elements, int64 | 259.1 | 138.0 | 1.88× faster |
| 2D equal with masked broadcast output | 512 × 3, int64/int64, contiguous | 7,700.0 | 4,100.0 | 1.88× faster |
| 2D equal with masked broadcast output | 512 × 3, int64/float64, contiguous | 9,600.0 | 5,100.0 | 1.88× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,200.5 | 1,700.0 | 1.88× faster |
| bitwise xor | 3 elements | 266.5 | 141.5 | 1.88× faster |
| greater equal | 3 elements | 266.7 | 141.6 | 1.88× faster |
| integer not equal | 3 elements, int64 | 269.4 | 142.9 | 1.89× faster |
| signbit | 3 elements | 247.0 | 131.0 | 1.89× faster |
| integer subtract | 3 elements, int64 | 260.2 | 138.0 | 1.89× faster |
| integer operator.greater | 3 elements, int64 | 272.5 | 144.5 | 1.89× faster |
| 2D less with masked broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,000.0 | 5,300.0 | 1.89× faster |
| 2D equal with masked broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,000.0 | 5,300.0 | 1.89× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,400.0 | 1,800.0 | 1.89× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,400.0 | 1,800.0 | 1.89× faster |
| expm1 | 3 elements | 255.0 | 135.0 | 1.89× faster |
| trunc | 3 elements | 255.0 | 135.0 | 1.89× faster |
| 2D greater equal with masked broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 10,400.0 | 5,500.0 | 1.89× faster |
| positive | 3 elements | 229.6 | 121.2 | 1.89× faster |
| 2D less equal with masked broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,050.0 | 5,300.0 | 1.90× faster |
| left shift | 3 elements | 269.4 | 141.8 | 1.90× faster |
| integer operator.power | 3 elements, int64 | 275.1 | 144.7 | 1.90× faster |
| 2D not equal with masked broadcast output | 512 × 3, int64/int64, contiguous | 7,800.0 | 4,100.0 | 1.90× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,000.0 | 2,100.0 | 1.90× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,050.0 | 1,600.0 | 1.91× faster |
| invert | 3 elements | 228.3 | 119.6 | 1.91× faster |
| ndim | 3 elements | 168.0 | 88.0 | 1.91× faster |
| integer operator.less | 3 elements, int64 | 278.5 | 145.8 | 1.91× faster |
| ndim | 1,024 elements | 168.5 | 88.0 | 1.91× faster |
| not equal | 3 elements | 271.6 | 141.8 | 1.92× faster |
| 2D mod with masked broadcast output | 8 × 3, int64/int64, contiguous | 1,150.0 | 600.0 | 1.92× faster |
| 2D mod with masked broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,150.0 | 600.0 | 1.92× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,150.0 | 600.0 | 1.92× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,150.5 | 600.0 | 1.92× faster |
| integer operator.equal | 3 elements, int64 | 278.3 | 145.1 | 1.92× faster |
| 2D not equal with masked broadcast output | 512 × 3, float64/int64, contiguous | 9,400.0 | 4,900.0 | 1.92× faster |
| diagonal | 1 × 3 | 537.5 | 280.0 | 1.92× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,950.0 | 8,300.0 | 1.92× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 1,300.0 | 1.92× faster |
| integer add | 3 elements, int64 | 261.4 | 135.9 | 1.92× faster |
| log2 | 3 elements | 253.0 | 131.5 | 1.92× faster |
| integer abs | 3 elements, int64 | 229.0 | 118.8 | 1.93× faster |
| 2D power with masked broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,350.0 | 700.0 | 1.93× faster |
| arctan | 3 elements | 256.5 | 133.0 | 1.93× faster |
| sqrt | 3 elements | 225.3 | 116.7 | 1.93× faster |
| integer operator.not equal | 3 elements, int64 | 282.0 | 145.9 | 1.93× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,400.0 | 6,400.0 | 1.94× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,100.0 | 1,600.0 | 1.94× faster |
| log | 3 elements | 257.0 | 132.5 | 1.94× faster |
| normalize | 1,024 elements | 1,990.5 | 1,025.9 | 1.94× faster |
| 2D less equal with masked broadcast output | 512 × 3, int64/float64, contiguous | 9,800.0 | 5,050.5 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,300.0 | 1,700.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,300.0 | 1,700.0 | 1.94× faster |
| 2D less with masked broadcast output | 512 × 3, int64/float64, contiguous | 9,900.0 | 5,100.0 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,300.5 | 1,700.0 | 1.94× faster |
| floor | 3 elements | 230.7 | 118.8 | 1.94× faster |
| 2D less equal with masked broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 10,100.0 | 5,200.0 | 1.94× faster |
| sign | 3 elements | 234.2 | 120.5 | 1.94× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,350.0 | 6,350.0 | 1.94× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 30,420.1 | 15,635.0 | 1.95× faster |
| operator.floordiv | 3 elements | 280.5 | 144.1 | 1.95× faster |
| integer operator.bitwise or | 3 elements, int64 | 279.2 | 143.3 | 1.95× faster |
| diagonal | 32 × 32 | 549.5 | 282.0 | 1.95× faster |
| signbit | 1,024 elements | 420.0 | 215.5 | 1.95× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 6,000.0 | 1.95× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,300.0 | 6,300.0 | 1.95× faster |
| linalg.norm | 1,024 elements | 1,250.2 | 640.3 | 1.95× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,700.0 | 6,500.0 | 1.95× faster |
| isfinite | 3 elements | 256.5 | 131.0 | 1.96× faster |
| integer operator.bitwise and | 3 elements, int64 | 282.5 | 144.0 | 1.96× faster |
| integer operator.remainder | 3 elements, int64 | 273.9 | 139.6 | 1.96× faster |
| integer operator.less equal | 3 elements, int64 | 285.0 | 145.2 | 1.96× faster |
| integer operator.absolute | 3 elements, int64 | 235.4 | 119.7 | 1.97× faster |
| iscomplexobj | 3 elements | 207.5 | 105.5 | 1.97× faster |
| log1p | 3 elements | 269.5 | 137.0 | 1.97× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,400.0 | 6,300.0 | 1.97× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,800.0 | 6,500.0 | 1.97× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,350.0 | 1,700.0 | 1.97× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,350.0 | 1,700.0 | 1.97× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,350.0 | 1,700.0 | 1.97× faster |
| operator.left shift | 3 elements | 294.7 | 149.1 | 1.98× faster |
| integer positive | 1,024 elements, int64 | 461.6 | 233.5 | 1.98× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,850.5 | 6,500.0 | 1.98× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,735.1 | 15,530.1 | 1.98× faster |
| negative | 3 elements | 231.2 | 116.8 | 1.98× faster |
| 2D greater with masked broadcast output | 512 × 3, float64/int64, contiguous | 9,700.0 | 4,900.0 | 1.98× faster |
| 2D greater equal with masked broadcast output | 512 × 3, float64/int64, contiguous | 9,900.0 | 5,000.0 | 1.98× faster |
| iscomplexobj | 1,024 elements | 209.0 | 105.5 | 1.98× faster |
| atleast 2d | 3 elements | 407.5 | 205.5 | 1.98× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,700.0 | 6,400.5 | 1.98× faster |
| rollaxis | 16 × 64 | 528.0 | 266.0 | 1.98× faster |
| ceil | 3 elements | 233.9 | 117.8 | 1.99× faster |
| exp | 3 elements | 255.5 | 128.5 | 1.99× faster |
| isnan | 3 elements | 257.5 | 129.5 | 1.99× faster |
| rollaxis | 1 × 3 | 529.0 | 265.5 | 1.99× faster |
| integer minimum | 3 elements, int64 | 259.3 | 129.9 | 2.00× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,200.0 | 2,100.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D add with masked broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D add with masked broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D subtract with masked broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D subtract with masked broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D subtract with masked broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D multiply with masked broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D multiply with masked broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D multiply with masked broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D multiply with masked broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D divide with masked broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D divide with masked broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D divide with masked broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D true divide with masked broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D floor divide with masked broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D floor divide with masked broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D remainder with masked broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D power with masked broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D power with masked broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D power with masked broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D power with masked broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D less with masked broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D less with masked broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D greater with masked broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D greater equal with masked broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D equal with masked broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D not equal with masked broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D not equal with masked broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D logical xor with masked broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,100.0 | 6,550.0 | 2.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,100.0 | 550.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,600.0 | 1,300.0 | 2.00× faster |
| in-place bitwise and | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise xor | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place right shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| 2D power with masked broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 699.9 | 2.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,100.5 | 550.0 | 2.00× faster |
| copy | 1,024 elements | 547.5 | 273.5 | 2.00× faster |
| 2D vector unary plus | pre-existing rows | 246.7 | 123.2 | 2.00× faster |
| fmin.different | 3 elements | 253.5 | 126.5 | 2.00× faster |
| 3D vector unary plus | pre-existing rows | 246.9 | 123.0 | 2.01× faster |
| 3D vector absolute value | pre-existing rows | 230.2 | 114.6 | 2.01× faster |
| integer operator.invert | 3 elements, int64 | 246.1 | 122.4 | 2.01× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,290.0 | 640.0 | 2.02× faster |
| 2D vector absolute value | pre-existing rows | 230.5 | 114.2 | 2.02× faster |
| 2D mod with masked broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 10,500.0 | 5,200.0 | 2.02× faster |
| absolute | 3 elements | 231.3 | 114.5 | 2.02× faster |
| 2D equal with masked broadcast output | 512 × 3, float64/int64, contiguous | 9,400.0 | 4,650.0 | 2.02× faster |
| isinf | 3 elements | 269.0 | 133.0 | 2.02× faster |
| integer operator.positive | 1,024 elements, int64 | 477.1 | 235.6 | 2.03× faster |
| integer operator.positive | 3 elements, int64 | 249.2 | 123.0 | 2.03× faster |
| 2D subtract with masked broadcast output | 512 × 3, int64/int64, contiguous | 7,700.0 | 3,800.0 | 2.03× faster |
| abs | 3 elements | 233.0 | 114.9 | 2.03× faster |
| integer operator.greater equal | 3 elements, int64 | 281.3 | 138.4 | 2.03× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,050.0 | 1,500.0 | 2.03× faster |
| 2D floor divide with masked broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 11,400.0 | 5,600.0 | 2.04× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,100.0 | 2,500.0 | 2.04× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,700.0 | 2,300.0 | 2.04× faster |
| integer operator.multiply | 3 elements, int64 | 280.2 | 137.1 | 2.04× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,600.0 | 2,250.0 | 2.04× faster |
| full | 1,024 elements | 772.0 | 377.5 | 2.05× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,250.0 | 1,100.0 | 2.05× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 22,000.0 | 10,750.5 | 2.05× faster |
| integer operator.add | 3 elements, int64 | 280.8 | 137.0 | 2.05× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 12,300.0 | 6,000.5 | 2.05× faster |
| operator.right shift | 3 elements | 294.4 | 143.5 | 2.05× faster |
| 2D remainder with masked broadcast output | 512 × 3, float64/int64, contiguous | 10,700.0 | 5,200.0 | 2.06× faster |
| 2D remainder with masked broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 10,500.0 | 5,100.0 | 2.06× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 2,085.0 | 1,010.0 | 2.06× faster |
| unravel index | 3 elements | 546.0 | 264.0 | 2.07× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,350.5 | 5,000.0 | 2.07× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,900.0 | 1,400.0 | 2.07× faster |
| expm1 | 1,024 elements | 4,065.5 | 1,962.5 | 2.07× faster |
| 2D remainder with masked broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 11,000.0 | 5,300.0 | 2.08× faster |
| 2D mod with masked broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 11,000.0 | 5,300.0 | 2.08× faster |
| frombuffer | 3 elements | 233.0 | 112.0 | 2.08× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,000.0 | 2,400.0 | 2.08× faster |
| 2D subtract with masked broadcast output | 8 × 3, float64/int64, contiguous | 1,250.0 | 600.0 | 2.08× faster |
| 2D multiply with masked broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,250.0 | 600.0 | 2.08× faster |
| 2D true divide with masked broadcast output | 8 × 3, float64/int64, contiguous | 1,250.0 | 600.0 | 2.08× faster |
| 2D mod with masked broadcast output | 8 × 3, float64/int64, contiguous | 1,250.0 | 600.0 | 2.08× faster |
| 2D mod with masked broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,250.0 | 600.0 | 2.08× faster |
| 2D equal with masked broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,250.0 | 600.0 | 2.08× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,300.0 | 1,100.0 | 2.09× faster |
| copy | 3 elements | 326.5 | 156.0 | 2.09× faster |
| unique: return index, return counts, return inverse | 512 elements | 18,130.1 | 8,660.0 | 2.09× faster |
| 2D mod with masked broadcast output | 512 × 3, float64/int64, contiguous | 10,700.0 | 5,100.0 | 2.10× faster |
| integer operator.negative | 3 elements, int64 | 256.9 | 122.4 | 2.10× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,100.0 | 1,000.0 | 2.10× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,050.0 | 500.0 | 2.10× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,050.0 | 500.0 | 2.10× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,100.0 | 4,800.0 | 2.10× faster |
| 2D floor divide with masked broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,000.0 | 5,700.0 | 2.11× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,850.0 | 6,100.0 | 2.11× faster |
| integer operator.subtract | 3 elements, int64 | 289.9 | 137.5 | 2.11× faster |
| 2D less equal with masked broadcast output | 512 × 3, float64/int64, contiguous | 9,700.0 | 4,600.0 | 2.11× faster |
| repeat | 1,024 elements | 1,976.0 | 936.5 | 2.11× faster |
| in-place floor divide | 1,024 elements | 1,900.0 | 900.0 | 2.11× faster |
| 3D vector negation | pre-existing rows | 249.5 | 118.0 | 2.11× faster |
| frombuffer | 1,024 elements | 235.0 | 111.0 | 2.12× faster |
| operator.xor | 3 elements | 303.6 | 143.4 | 2.12× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 14,400.0 | 6,800.0 | 2.12× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,600.0 | 1,700.0 | 2.12× faster |
| isscalar | 3 elements | 528.5 | 249.5 | 2.12× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,400.5 | 4,900.0 | 2.12× faster |
| 2D logical or with masked broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 800.0 | 2.12× faster |
| 2D logical or with masked broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 800.0 | 2.12× faster |
| in-place bitwise or | 3 elements | 850.0 | 400.0 | 2.12× faster |
| in-place left shift | 3 elements | 850.0 | 400.0 | 2.12× faster |
| 2D logical and with masked broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 799.9 | 2.13× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,000.0 | 4,700.0 | 2.13× faster |
| 2D floor divide with masked broadcast output | 512 × 3, int64/float64, contiguous | 11,600.5 | 5,450.0 | 2.13× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 11,300.0 | 5,300.0 | 2.13× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 11,300.0 | 5,300.0 | 2.13× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,200.0 | 2,900.0 | 2.14× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 7,700.0 | 3,600.0 | 2.14× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,700.0 | 5,000.0 | 2.14× faster |
| 2D logical and with masked broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 22,300.0 | 10,400.0 | 2.14× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,100.0 | 4,700.0 | 2.15× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,400.0 | 650.0 | 2.15× faster |
| 2D mod with masked broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,400.0 | 650.0 | 2.15× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D remainder with masked broadcast output | 512 × 3, int64/float64, contiguous | 11,000.0 | 5,100.0 | 2.16× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,600.0 | 4,900.0 | 2.16× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,300.0 | 600.0 | 2.17× faster |
| 2D add with masked broadcast output | 8 × 3, float64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D add with masked broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D add with masked broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D subtract with masked broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D subtract with masked broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D divide with masked broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D divide with masked broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D divide with masked broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D true divide with masked broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D true divide with masked broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D true divide with masked broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D floor divide with masked broadcast output | 8 × 3, float64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D floor divide with masked broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D floor divide with masked broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D floor divide with masked broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D remainder with masked broadcast output | 8 × 3, float64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D remainder with masked broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D remainder with masked broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D mod with masked broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D mod with masked broadcast output | 512 × 3, int64/float64, contiguous | 11,050.0 | 5,100.0 | 2.17× faster |
| 2D less with masked broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D less with masked broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D less equal with masked broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D less equal with masked broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D greater with masked broadcast output | 8 × 3, float64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D greater with masked broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D greater with masked broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D greater with masked broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D greater with masked broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D greater equal with masked broadcast output | 8 × 3, float64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D greater equal with masked broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D greater equal with masked broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D greater equal with masked broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D greater equal with masked broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D not equal with masked broadcast output | 8 × 3, float64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D not equal with masked broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D not equal with masked broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D not equal with masked broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D floor divide with masked broadcast output | 512 × 3, float64/int64, contiguous | 11,500.0 | 5,300.0 | 2.17× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,800.0 | 2,200.0 | 2.18× faster |
| 2D add with masked broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 550.0 | 2.18× faster |
| 2D less with masked broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 550.0 | 2.18× faster |
| 2D less with masked broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 550.0 | 2.18× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 12,000.0 | 5,500.0 | 2.18× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,900.1 | 870.0 | 2.18× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,500.0 | 1,600.0 | 2.19× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,300.0 | 4,700.0 | 2.19× faster |
| 2D multiply with masked broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D vector negation | pre-existing rows | 255.3 | 115.8 | 2.20× faster |
| vstack | 1,024 elements | 1,704.0 | 769.5 | 2.21× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,910.0 | 860.0 | 2.22× faster |
| size | 3 elements | 209.0 | 94.0 | 2.22× faster |
| copysign | 1,024 elements | 742.5 | 333.5 | 2.23× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,900.0 | 2,200.0 | 2.23× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,270.0 | 1,010.0 | 2.25× faster |
| size | 1,024 elements | 212.5 | 94.5 | 2.25× faster |
| 2D remainder with masked broadcast output | 8 × 3, int64/float64, contiguous | 1,350.0 | 600.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| real | 1,024 elements | 166.5 | 74.0 | 2.25× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 14,200.0 | 6,300.0 | 2.25× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,940.0 | 860.0 | 2.26× faster |
| 2D logical xor with masked broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 750.0 | 2.27× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 4,100.0 | 1,800.0 | 2.28× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 4,100.0 | 1,800.0 | 2.28× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 20,300.0 | 8,900.0 | 2.28× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,800.0 | 2,100.0 | 2.29× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,400.0 | 1,050.0 | 2.29× faster |
| 2D logical or with masked broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,200.0 | 1,400.0 | 2.29× faster |
| isscalar | 1,024 elements | 583.5 | 254.0 | 2.30× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,150.0 | 500.0 | 2.30× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,150.0 | 500.0 | 2.30× faster |
| diag | 32 elements | 1,021.0 | 442.5 | 2.31× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 1,300.0 | 2.31× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 2,025.0 | 870.0 | 2.33× faster |
| 2D true divide with masked broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D less equal with masked broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D equal with masked broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D logical and with masked broadcast output | 8 × 3, float64/int64, contiguous | 1,750.0 | 750.0 | 2.33× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,400.0 | 600.0 | 2.33× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,800.0 | 2,050.0 | 2.34× faster |
| Array method: max | 1,024 elements | 484.3 | 206.5 | 2.35× faster |
| ones | 1,024 elements | 817.7 | 348.4 | 2.35× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,350.0 | 1,000.0 | 2.35× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,400.1 | 1,020.0 | 2.35× faster |
| iscomplex | 1,024 elements | 455.5 | 193.5 | 2.35× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,950.0 | 5,500.0 | 2.35× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,000.0 | 5,500.0 | 2.36× faster |
| 2D less equal with masked broadcast output | 8 × 3, float64/int64, contiguous | 1,300.0 | 550.0 | 2.36× faster |
| add | 3 elements | 415.4 | 175.2 | 2.37× faster |
| log10 | 1,024 elements | 5,539.5 | 2,336.0 | 2.37× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 402.0 | 169.5 | 2.37× faster |
| arccos | 1,024 elements | 4,717.5 | 1,988.7 | 2.37× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,850.0 | 1,200.0 | 2.38× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 799.9 | 2.38× faster |
| Array method: min | 1,024 elements | 492.9 | 207.4 | 2.38× faster |
| iscomplex | 3 elements | 433.0 | 182.0 | 2.38× faster |
| unravel index | 1,024 elements | 1,942.0 | 816.0 | 2.38× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,000.0 | 2,100.0 | 2.38× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,500.0 | 1,050.0 | 2.38× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 20,001.0 | 8,400.0 | 2.38× faster |
| real | 3 elements | 174.0 | 73.0 | 2.38× faster |
| sort | 3 elements, non-monotonic | 596.0 | 250.0 | 2.38× faster |
| column stack | 3 elements | 1,193.5 | 500.5 | 2.38× faster |
| diag | 3 elements | 796.5 | 332.5 | 2.40× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 4,200.0 | 1,750.0 | 2.40× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D less equal with masked broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D equal with masked broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D equal with masked broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 500.0 | 2.40× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,090.0 | 870.0 | 2.40× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,100.0 | 5,450.0 | 2.40× faster |
| result type | 3 elements | 173.4 | 72.1 | 2.40× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,750.0 | 5,300.0 | 2.41× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,250.5 | 5,500.5 | 2.41× faster |
| result type | 1,024 elements | 173.7 | 72.1 | 2.41× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,900.0 | 7,000.0 | 2.41× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,800.0 | 5,300.0 | 2.42× faster |
| sin where | 8 elements | 640.0 | 265.0 | 2.42× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,900.5 | 1,200.0 | 2.42× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,850.5 | 5,300.0 | 2.42× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,850.0 | 2,000.0 | 2.43× faster |
| full like | 1,024 elements | 855.0 | 352.5 | 2.43× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D logical and with masked broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| searchsorted | 1,024 elements | 9,716.5 | 3,998.5 | 2.43× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,360.0 | 970.0 | 2.43× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 3,050.0 | 1,250.0 | 2.44× faster |
| around.decimals | 3 elements | 1,672.5 | 685.0 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,200.0 | 900.0 | 2.44× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,700.0 | 1,100.0 | 2.45× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,915.0 | 780.0 | 2.46× faster |
| nonzero | 3 elements | 433.0 | 175.5 | 2.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 4,200.0 | 1,700.0 | 2.47× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 3,140.0 | 1,270.0 | 2.47× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,530.0 | 1,020.0 | 2.48× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,600.0 | 1,450.0 | 2.48× faster |
| eye | 32 × 32 | 1,023.0 | 411.0 | 2.49× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,490.0 | 1,000.0 | 2.49× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 999.9 | 2.50× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.5 | 800.0 | 2.50× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,400.0 | 5,350.0 | 2.50× faster |
| conjugate | 1,024 elements | 662.5 | 264.5 | 2.50× faster |
| diff | 1,024 elements | 1,689.0 | 674.0 | 2.51× faster |
| where(condition): 2d | 512 × 2 | 4,375.0 | 1,740.0 | 2.51× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,300.0 | 2,500.0 | 2.52× faster |
| eye | 2 × 2 | 756.5 | 297.5 | 2.54× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| cos | 1,024 elements | 4,464.1 | 1,749.7 | 2.55× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,605.0 | 1,020.0 | 2.55× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,400.0 | 2,500.0 | 2.56× faster |
| sqrt where | 8 elements | 640.0 | 250.0 | 2.56× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,845.0 | 720.0 | 2.56× faster |
| sum function: axis=(0,2), dtype=float64, out, where mask | 8 × 4 × 3, float64 | 2,515.0 | 975.0 | 2.58× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 8,000.0 | 3,100.0 | 2.58× faster |
| divmod | 3 elements | 581.4 | 224.3 | 2.59× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 999.9 | 2.60× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,200.0 | 4,300.0 | 2.60× faster |
| bool | scalar 1,024 | 197.0 | 75.5 | 2.61× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,350.0 | 900.0 | 2.61× faster |
| sinh | 1,024 elements | 6,793.5 | 2,601.0 | 2.61× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,400.0 | 2,450.0 | 2.61× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,800.0 | 2,600.0 | 2.62× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,550.0 | 2,500.0 | 2.62× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,100.0 | 800.5 | 2.62× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,200.0 | 1,600.0 | 2.62× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,050.0 | 400.0 | 2.62× faster |
| shape | 1,024 elements | 193.0 | 73.5 | 2.63× faster |
| bool | scalar 3 | 197.0 | 75.0 | 2.63× faster |
| broadcast shapes | 1,024 elements | 930.5 | 354.0 | 2.63× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,500.0 | 950.0 | 2.63× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,500.0 | 950.0 | 2.63× faster |
| Array method: prod | 3 elements | 466.0 | 177.0 | 2.63× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,800.0 | 4,100.0 | 2.63× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,100.0 | 2.64× faster |
| stack | 3 elements | 1,383.7 | 524.3 | 2.64× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,650.0 | 1,000.0 | 2.65× faster |
| round.decimals | 3 elements | 1,777.5 | 670.0 | 2.65× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,885.0 | 710.0 | 2.65× faster |
| random.rand | 3 elements | 466.0 | 175.5 | 2.66× faster |
| array equiv | 1,024 elements | 1,389.5 | 522.0 | 2.66× faster |
| broadcast shapes | 3 elements | 945.0 | 355.0 | 2.66× faster |
| shape | 3 elements | 193.0 | 72.5 | 2.66× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,200.0 | 4,200.5 | 2.67× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,400.0 | 2,400.0 | 2.67× faster |
| stack | 1,024 elements | 1,867.8 | 698.6 | 2.67× faster |
| sin | 1,024 elements | 4,148.9 | 1,550.7 | 2.68× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,170.0 | 810.0 | 2.68× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 311.0 | 116.0 | 2.68× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,300.0 | 1,600.0 | 2.69× faster |
| arctan2 | 1,024 elements | 8,882.6 | 3,298.3 | 2.69× faster |
| squared distance | 1,024 elements | 1,334.2 | 494.6 | 2.70× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,750.0 | 2,500.0 | 2.70× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,890.0 | 700.0 | 2.70× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,300.0 | 2,700.0 | 2.70× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,300.0 | 2,700.0 | 2.70× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,300.0 | 2,700.0 | 2.70× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,500.0 | 2,400.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 699.9 | 2.71× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,145.0 | 790.0 | 2.72× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,260.0 | 830.0 | 2.72× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 7,900.0 | 2,900.0 | 2.72× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,900.0 | 4,000.0 | 2.72× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,485.0 | 910.0 | 2.73× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,050.0 | 750.0 | 2.73× faster |
| array equal | 1,024 elements | 1,156.5 | 423.0 | 2.73× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 16,000.0 | 5,850.0 | 2.74× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,600.0 | 5,700.0 | 2.74× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,400.0 | 2,700.0 | 2.74× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,400.0 | 2,700.0 | 2.74× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,150.0 | 2,600.0 | 2.75× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| positive | 1,024 elements | 640.4 | 232.5 | 2.75× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,900.0 | 2,500.0 | 2.76× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,900.0 | 2,500.0 | 2.76× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,900.0 | 2,500.0 | 2.76× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,500.0 | 2,350.0 | 2.77× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,800.0 | 5,700.0 | 2.77× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,800.5 | 5,700.0 | 2.77× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,050.0 | 1,100.0 | 2.77× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 16,100.0 | 5,800.0 | 2.78× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,950.0 | 2,500.0 | 2.78× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,400.0 | 2,300.0 | 2.78× faster |
| mean function: out | 512 × 4 × 3, float64 | 30,445.1 | 10,930.0 | 2.79× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,950.0 | 700.0 | 2.79× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,700.0 | 2,400.0 | 2.79× faster |
| tile | 1,024 elements | 2,363.5 | 846.0 | 2.79× faster |
| nonzero | 1,024 elements | 2,412.5 | 863.5 | 2.79× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,950.0 | 5,700.0 | 2.80× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,200.0 | 1,500.0 | 2.80× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D equal with masked broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 16,100.5 | 5,750.0 | 2.80× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 999.9 | 2.80× faster |
| mean method: out | 512 × 4 × 3, float64 | 30,765.1 | 10,980.0 | 2.80× faster |
| outer | 1,024 elements | 6,808.5 | 2,426.0 | 2.81× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,600.0 | 2,700.0 | 2.81× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,600.0 | 2,700.0 | 2.81× faster |
| random.randint | 1,024 elements | 10,125.0 | 3,597.0 | 2.81× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 16,350.0 | 5,800.0 | 2.82× faster |
| all | 1,024 elements | 1,385.5 | 491.4 | 2.82× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 517.6 | 183.4 | 2.82× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,500.0 | 2,300.0 | 2.83× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 30,155.1 | 10,670.0 | 2.83× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,800.0 | 2,400.0 | 2.83× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,100.0 | 2,500.0 | 2.84× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 7,100.0 | 2,500.0 | 2.84× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,850.0 | 1,000.0 | 2.85× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 30,270.1 | 10,620.1 | 2.85× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,700.0 | 2,700.0 | 2.85× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,850.0 | 2,400.0 | 2.85× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 699.9 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 699.9 | 2.86× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,300.0 | 1,500.5 | 2.87× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,600.0 | 2,300.0 | 2.87× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,900.0 | 2,400.0 | 2.88× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,900.0 | 2,400.0 | 2.88× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,900.0 | 2,400.0 | 2.88× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,200.0 | 2,500.0 | 2.88× faster |
| vstack | 3 elements | 1,589.0 | 551.0 | 2.88× faster |
| isneginf | 1,024 elements | 1,179.0 | 408.5 | 2.89× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,600.0 | 900.0 | 2.89× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,600.0 | 900.0 | 2.89× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,500.0 | 2,250.0 | 2.89× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 17,500.0 | 6,050.5 | 2.89× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,950.0 | 2,400.0 | 2.90× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,250.0 | 2,500.0 | 2.90× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,400.0 | 2,550.0 | 2.90× faster |
| 2D vector addition | indexed row, tuple as left operand | 528.7 | 181.5 | 2.91× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,555.0 | 1,220.0 | 2.91× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,000.0 | 2,400.0 | 2.92× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,925.0 | 660.0 | 2.92× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,300.0 | 2,500.0 | 2.92× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,300.0 | 2,500.0 | 2.92× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 532.1 | 182.1 | 2.92× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 528.1 | 180.7 | 2.92× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| sum function: where mask | 8 × 4 × 3, float64 | 2,530.1 | 865.0 | 2.92× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,050.0 | 700.0 | 2.93× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,050.0 | 700.0 | 2.93× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,050.0 | 700.0 | 2.93× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,050.5 | 700.0 | 2.93× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,050.5 | 700.0 | 2.93× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,650.0 | 2,600.0 | 2.94× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,950.0 | 1,000.0 | 2.95× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,400.0 | 2,500.0 | 2.96× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,220.0 | 750.0 | 2.96× faster |
| 2D vector addition | indexed row, tuple as right operand | 534.0 | 179.9 | 2.97× faster |
| sin out where | 8 elements | 595.0 | 200.0 | 2.97× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,860.0 | 960.0 | 2.98× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,900.5 | 2,650.0 | 2.98× faster |
| meshgrid | two 32-element vectors | 8,309.0 | 2,786.0 | 2.98× faster |
| count nonzero | 3 elements | 235.0 | 78.5 | 2.99× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 540.9 | 180.4 | 3.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,500.0 | 2,500.0 | 3.00× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,950.0 | 2,650.0 | 3.00× faster |
| sqrt out where | 8 elements | 570.0 | 190.0 | 3.00× faster |
| diff | 3 elements | 1,458.0 | 486.0 | 3.00× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 540.9 | 180.1 | 3.00× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 537.9 | 179.1 | 3.00× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,950.0 | 2,300.0 | 3.02× faster |
| flatnonzero | 1,024 elements | 2,795.5 | 919.5 | 3.04× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,300.0 | 2,400.0 | 3.04× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,500.0 | 1,150.0 | 3.04× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 556.5 | 182.8 | 3.04× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 525.8 | 172.7 | 3.04× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 554.5 | 181.2 | 3.06× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 3,030.0 | 990.0 | 3.06× faster |
| 3D vector addition | indexed row, tuple as right operand | 552.1 | 180.3 | 3.06× faster |
| 3D vector addition | indexed row, tuple as left operand | 552.6 | 180.4 | 3.06× faster |
| ix  | 3 elements | 1,746.2 | 569.7 | 3.07× faster |
| Array method: sum | 1,024 elements | 544.0 | 177.4 | 3.07× faster |
| intp | scalar 1,024 | 227.0 | 74.0 | 3.07× faster |
| int64 | scalar 1,024 | 225.5 | 73.5 | 3.07× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 555.2 | 180.8 | 3.07× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,150.0 | 700.0 | 3.07× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 556.1 | 180.7 | 3.08× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,700.0 | 2,500.0 | 3.08× faster |
| 2D vector subtraction | existing row, tuple as left operand | 445.1 | 144.5 | 3.08× faster |
| intp | scalar 3 | 226.5 | 73.5 | 3.08× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,400.0 | 2,400.0 | 3.08× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,400.0 | 1,100.0 | 3.09× faster |
| nanmin | 1,024 elements, finite/NaN | 1,940.5 | 626.5 | 3.10× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,600.0 | 2,450.5 | 3.10× faster |
| int64 | scalar 3 | 228.0 | 73.5 | 3.10× faster |
| where | 1,024 elements | 1,110.3 | 357.5 | 3.11× faster |
| ix  | 1,024 elements | 1,763.3 | 565.9 | 3.12× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,800.0 | 2,500.0 | 3.12× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 440.7 | 140.7 | 3.13× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 550.2 | 175.4 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 700.0 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,200.0 | 700.0 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,200.0 | 700.0 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,200.0 | 700.0 | 3.14× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,200.0 | 700.0 | 3.14× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,200.0 | 700.0 | 3.14× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,200.0 | 700.0 | 3.14× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| linspace: dtype=float64 | 512 samples | 3,495.0 | 1,110.0 | 3.15× faster |
| 2D vector subtraction | existing row, tuple as right operand | 447.8 | 142.1 | 3.15× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,050.0 | 650.0 | 3.15× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,050.0 | 650.0 | 3.15× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 448.9 | 142.3 | 3.15× faster |
| where | 3 elements | 511.2 | 161.5 | 3.17× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,840.0 | 890.1 | 3.19× faster |
| 2D vector addition | existing row, tuple as left operand | 449.0 | 140.7 | 3.19× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,200.0 | 1,000.0 | 3.20× faster |
| nanmax | 1,024 elements, finite/NaN | 2,022.0 | 631.5 | 3.20× faster |
| sqrt where | 512 elements | 2,050.0 | 640.0 | 3.20× faster |
| hstack | 1,024 elements | 1,325.7 | 412.3 | 3.22× faster |
| identity | 32 × 32 | 1,469.5 | 456.5 | 3.22× faster |
| 2D vector addition | existing row, tuple as right operand | 454.6 | 141.2 | 3.22× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 456.2 | 141.6 | 3.22× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 900.0 | 3.22× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 900.0 | 3.22× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,900.0 | 900.0 | 3.22× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 457.1 | 141.8 | 3.22× faster |
| 3D vector subtraction | existing row, tuple as left operand | 466.0 | 144.4 | 3.23× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,550.0 | 1,100.0 | 3.23× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,100.0 | 650.0 | 3.23× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,100.0 | 650.0 | 3.23× faster |
| reshape | 3 elements | 596.0 | 183.5 | 3.25× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,950.0 | 600.0 | 3.25× faster |
| 3D vector addition | existing row, tuple as right operand | 468.7 | 143.9 | 3.26× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,600.0 | 1,100.0 | 3.27× faster |
| ravel multi index | 3 elements | 685.0 | 209.0 | 3.28× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,300.0 | 700.0 | 3.29× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 474.8 | 144.3 | 3.29× faster |
| array equiv | 3 elements | 1,173.5 | 356.5 | 3.29× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 444.0 | 134.8 | 3.29× faster |
| linspace: dtype=int64 | 512 samples | 4,185.0 | 1,270.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| Array method: any | 3 elements | 746.0 | 225.0 | 3.32× faster |
| 3D vector subtraction | existing row, tuple as right operand | 478.0 | 144.1 | 3.32× faster |
| 3D vector addition | existing row, tuple as left operand | 470.6 | 141.5 | 3.33× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 14,180.1 | 4,255.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 900.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 472.8 | 141.7 | 3.34× faster |
| reshape | 1,024 elements | 554.5 | 166.0 | 3.34× faster |
| fliplr | 1,024 elements | 290.0 | 86.5 | 3.35× faster |
| Array method: sum | 3 elements | 375.2 | 111.2 | 3.37× faster |
| degrees | 1,024 elements | 1,247.4 | 369.1 | 3.38× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 650.0 | 3.38× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,200.0 | 650.0 | 3.38× faster |
| matmul | 3 elements | 482.6 | 142.4 | 3.39× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 465.3 | 136.9 | 3.40× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,400.0 | 1,000.0 | 3.40× faster |
| integer divide | 3 elements, int64 | 548.1 | 161.2 | 3.40× faster |
| ones like | 1,024 elements | 1,111.0 | 326.5 | 3.40× faster |
| Array method: max | 3 elements | 375.5 | 110.1 | 3.41× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,050.0 | 600.0 | 3.42× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,050.0 | 600.0 | 3.42× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,050.5 | 600.0 | 3.42× faster |
| identity | 2 × 2 | 1,130.0 | 330.5 | 3.42× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,600.0 | 1,050.0 | 3.43× faster |
| integer true divide | 3 elements, int64 | 555.4 | 161.7 | 3.43× faster |
| fliplr | 3 elements | 295.5 | 86.0 | 3.44× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,800.0 | 1,100.0 | 3.45× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,800.0 | 1,100.0 | 3.45× faster |
| radians | 1,024 elements | 1,253.5 | 362.0 | 3.46× faster |
| Array method: min | 3 elements | 376.1 | 108.3 | 3.47× faster |
| linspace | 1,024 elements | 3,375.7 | 971.5 | 3.47× faster |
| frombuffer.offset | 3 elements | 438.0 | 126.0 | 3.48× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| trace | 1 × 3 | 813.5 | 232.0 | 3.51× faster |
| rad2deg | 1,024 elements | 1,258.1 | 358.7 | 3.51× faster |
| argmax | 1,024 elements | 1,124.0 | 318.0 | 3.53× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,900.0 | 1,100.0 | 3.55× faster |
| sqrt out where | 512 elements | 1,950.1 | 550.0 | 3.55× faster |
| flatnonzero | 3 elements | 812.0 | 229.0 | 3.55× faster |
| broadcast to | 1,024 elements | 1,724.5 | 486.0 | 3.55× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,200.0 | 900.0 | 3.56× faster |
| frombuffer.offset | 1,024 elements | 451.0 | 126.0 | 3.58× faster |
| broadcast arrays | 1,024 elements | 979.0 | 273.5 | 3.58× faster |
| deg2rad | 1,024 elements | 1,265.6 | 353.5 | 3.58× faster |
| linspace: retstep=True | 512 samples | 3,295.0 | 920.0 | 3.58× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,950.5 | 1,100.0 | 3.59× faster |
| array equal | 3 elements | 916.5 | 255.0 | 3.59× faster |
| integer operator.true divide | 3 elements, int64 | 569.6 | 158.3 | 3.60× faster |
| zeros like: dtype=bool | 512 elements | 900.0 | 250.0 | 3.60× faster |
| distance | 1,024 elements | 1,870.4 | 516.7 | 3.62× faster |
| linspace: dtype=bool | 512 samples | 3,815.0 | 1,050.0 | 3.63× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,000.0 | 1,100.0 | 3.64× faster |
| integer operator.matmul | 3 elements, int64 | 480.3 | 132.0 | 3.64× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,950.0 | 3,550.0 | 3.65× faster |
| zeros like: dtype=bool | 8 elements | 840.0 | 230.0 | 3.65× faster |
| sum method: axis=(0,2), dtype=float64, out, where mask | 512 × 4 × 3, float64 | 54,000.2 | 14,750.1 | 3.66× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| broadcast to | 3 elements | 1,780.5 | 481.5 | 3.70× faster |
| isposinf | 1,024 elements | 1,531.0 | 414.0 | 3.70× faster |
| broadcast arrays | 3 elements | 1,019.5 | 274.5 | 3.71× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,600.0 | 700.0 | 3.71× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,100.0 | 1,100.0 | 3.73× faster |
| zeros like: dtype=float | 512 elements | 1,020.0 | 270.0 | 3.78× faster |
| sum function: axis=(0,2), dtype=float64, out, where mask | 512 × 4 × 3, float64 | 55,690.2 | 14,690.1 | 3.79× faster |
| expand dims | 1,024 elements | 1,280.0 | 337.5 | 3.79× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,800.0 | 1,000.0 | 3.80× faster |
| zeros like: dtype=int | 8 elements | 840.0 | 220.0 | 3.82× faster |
| round | 1,024 elements | 876.6 | 229.4 | 3.82× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,850.0 | 999.9 | 3.85× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,900.0 | 1,000.0 | 3.90× faster |
| meshgrid | two 3-element vectors | 7,877.5 | 2,016.0 | 3.91× faster |
| around | 1,024 elements | 981.5 | 250.5 | 3.92× faster |
| zeros like: dtype=int | 512 elements | 1,025.0 | 260.0 | 3.94× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,950.0 | 1,000.0 | 3.95× faster |
| full like | 3 elements | 651.0 | 164.5 | 3.96× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,600.0 | 650.0 | 4.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,000.0 | 1,000.0 | 4.00× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,000.0 | 1,000.0 | 4.00× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,200.0 | 800.0 | 4.00× faster |
| matmul | 1,024 elements | 928.9 | 231.6 | 4.01× faster |
| take | 3 elements | 727.5 | 181.0 | 4.02× faster |
| full | 3 elements | 513.5 | 127.5 | 4.03× faster |
| coplanar | 1,024 points | 777,747.8 | 192,536.7 | 4.04× faster |
| zeros like: dtype=float | 8 elements | 850.0 | 210.0 | 4.05× faster |
| interp | 3 elements | 573.0 | 140.0 | 4.09× faster |
| linspace: endpoint=False | 512 samples | 3,030.0 | 740.0 | 4.09× faster |
| Array method: any | 1,024 elements | 917.5 | 224.0 | 4.10× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,100.0 | 1,000.0 | 4.10× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,100.0 | 1,000.0 | 4.10× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 800.0 | 4.12× faster |
| expand dims | 3 elements | 1,408.0 | 340.5 | 4.14× faster |
| clip | 1,024 elements | 1,713.3 | 410.9 | 4.17× faster |
| ones | 3 elements | 582.1 | 139.1 | 4.18× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 27,870.1 | 6,625.0 | 4.21× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| repeat | 3 elements | 679.5 | 160.5 | 4.23× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 800.0 | 4.25× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,850.0 | 900.0 | 4.28× faster |
| argwhere | 1,024 elements | 3,631.8 | 839.5 | 4.33× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,600.0 | 600.0 | 4.33× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,900.0 | 900.0 | 4.33× faster |
| interp.unordered | 3 elements | 618.0 | 141.0 | 4.38× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,950.0 | 900.0 | 4.39× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,810.1 | 6,495.1 | 4.44× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,000.0 | 900.0 | 4.44× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,800.0 | 850.0 | 4.47× faster |
| ptp | 1,024 elements | 1,624.5 | 356.5 | 4.56× faster |
| 2D vector cross product | pre-existing rows | 352.3 | 77.0 | 4.58× faster |
| hstack | 3 elements | 949.4 | 203.8 | 4.66× faster |
| operator.matmul | 3 elements | 459.0 | 97.0 | 4.73× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,800.0 | 800.0 | 4.75× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,400.0 | 500.0 | 4.80× faster |
| dot | 3 elements | 374.7 | 77.4 | 4.84× faster |
| 2D vector dot product | pre-existing rows | 371.6 | 76.2 | 4.88× faster |
| zeros like | 1,024 elements | 962.7 | 197.3 | 4.88× faster |
| sum function: out | 512 × 4 × 3, float64 | 28,860.1 | 5,900.0 | 4.89× faster |
| 3D vector dot product | pre-existing rows | 379.7 | 77.6 | 4.89× faster |
| operator.matmul | 1,024 elements | 918.0 | 184.5 | 4.98× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,000.0 | 800.0 | 5.00× faster |
| dot | 1,024 elements | 828.5 | 165.0 | 5.02× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 29,065.1 | 5,760.0 | 5.05× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,100.0 | 800.0 | 5.12× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,080.0 | 210.0 | 5.14× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 29,150.1 | 5,620.0 | 5.19× faster |
| sum function: where mask | 512 × 4 × 3, float64 | 53,450.2 | 10,275.1 | 5.20× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 11,040.0 | 2,100.0 | 5.26× faster |
| sum method: where mask | 512 × 4 × 3, float64 | 53,485.2 | 10,120.0 | 5.29× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,760.0 | 2,030.0 | 5.30× faster |
| squared length | 1,024 elements | 872.3 | 163.3 | 5.34× faster |
| sum method: out | 512 × 4 × 3, float64 | 31,925.1 | 5,970.0 | 5.35× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,870.0 | 2,020.0 | 5.38× faster |
| std | 1,024 elements | 6,323.0 | 1,167.0 | 5.42× faster |
| unique: return index | 8 elements | 2,960.0 | 545.0 | 5.43× faster |
| trace | 32 × 32 | 1,365.0 | 249.5 | 5.47× faster |
| array | 1,024 elements | 19,442.1 | 3,535.5 | 5.50× faster |
| argsort | 3 elements, non-monotonic | 1,026.5 | 186.0 | 5.52× faster |
| diagflat | 32 elements | 2,747.0 | 497.0 | 5.53× faster |
| 2D vector squared length | pre-existing rows | 403.5 | 73.0 | 5.53× faster |
| Array method: mean | 1,024 elements | 1,694.0 | 305.0 | 5.55× faster |
| squared length | 3 elements | 407.2 | 73.0 | 5.58× faster |
| 3D vector squared length | pre-existing rows | 411.7 | 73.8 | 5.58× faster |
| inner | 1,024 elements | 1,049.5 | 188.0 | 5.58× faster |
| Array method: all | 3 elements | 648.5 | 115.4 | 5.62× faster |
| indices | 2 × 2 | 1,748.5 | 309.0 | 5.66× faster |
| ravel multi index | 1,024 elements | 4,087.5 | 718.0 | 5.69× faster |
| amax | 1,024 elements | 1,068.9 | 186.1 | 5.74× faster |
| linspace: dtype=int64 | 8 samples | 3,505.0 | 610.0 | 5.75× faster |
| outer | 3 elements | 1,157.0 | 201.0 | 5.76× faster |
| amin | 1,024 elements | 1,096.5 | 190.0 | 5.77× faster |
| mean method: axis=(0,2), dtype=float64, out, where mask | 8 × 4 × 3, float64 | 6,850.0 | 1,160.0 | 5.91× faster |
| searchsorted | 3 elements | 693.5 | 116.5 | 5.95× faster |
| around | 3 elements | 777.0 | 130.0 | 5.98× faster |
| mean method: where mask | 512 × 4 × 3, float64 | 89,050.3 | 14,880.1 | 5.98× faster |
| mean function: where mask | 512 × 4 × 3, float64 | 89,425.3 | 14,910.1 | 6.00× faster |
| isclose | 1,024 elements | 11,174.0 | 1,859.5 | 6.01× faster |
| round | 3 elements | 714.2 | 118.4 | 6.03× faster |
| zeros like | 3 elements | 713.1 | 116.9 | 6.10× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,130.0 | 185.0 | 6.11× faster |
| linspace: dtype=float64 | 8 samples | 3,025.0 | 490.0 | 6.17× faster |
| Array method: mean | 3 elements | 1,507.5 | 243.0 | 6.20× faster |
| random.uniform | 3 elements | 1,382.5 | 220.0 | 6.28× faster |
| argmin | 1,024 elements | 1,105.0 | 175.0 | 6.31× faster |
| ones like | 3 elements | 811.5 | 128.5 | 6.32× faster |
| diagflat | 3 elements | 2,456.5 | 386.0 | 6.36× faster |
| mean function: axis=(0,2), dtype=float64, out, where mask | 8 × 4 × 3, float64 | 7,305.0 | 1,130.0 | 6.46× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,360.0 | 210.0 | 6.48× faster |
| linspace: dtype=bool | 8 samples | 3,255.1 | 500.0 | 6.51× faster |
| mean method: where mask | 8 × 4 × 3, float64 | 7,300.0 | 1,115.0 | 6.55× faster |
| inner | 3 elements | 740.5 | 112.5 | 6.58× faster |
| linspace: retstep=True | 8 samples | 2,780.0 | 420.0 | 6.62× faster |
| fabs | 1,024 elements | 2,302.0 | 340.5 | 6.76× faster |
| linspace: endpoint=False | 8 samples | 2,620.1 | 380.0 | 6.90× faster |
| isneginf | 3 elements | 927.0 | 132.0 | 7.02× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,350.0 | 190.0 | 7.11× faster |
| mean function: where mask | 8 × 4 × 3, float64 | 7,825.1 | 1,090.0 | 7.18× faster |
| allclose | 1,024 elements | 12,463.5 | 1,730.5 | 7.20× faster |
| sum | 1,024 elements | 1,192.0 | 161.9 | 7.36× faster |
| cumsum | 3 elements | 1,138.5 | 154.5 | 7.37× faster |
| mean method: axis=(0,2), dtype=float64, out, where mask | 512 × 4 × 3, float64 | 111,770.4 | 14,965.1 | 7.47× faster |
| argmax | 3 elements | 812.5 | 107.5 | 7.56× faster |
| argmin | 3 elements | 812.5 | 106.5 | 7.63× faster |
| mean function: axis=(0,2), dtype=float64, out, where mask | 512 × 4 × 3, float64 | 118,985.5 | 14,860.1 | 8.01× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,600.0 | 800.0 | 8.25× faster |
| isposinf | 3 elements | 1,103.0 | 132.5 | 8.32× faster |
| interp.periodic | 3 elements | 5,948.5 | 712.5 | 8.35× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,700.0 | 800.0 | 8.38× faster |
| 2D vector squared distance | pre-existing rows | 653.0 | 77.0 | 8.48× faster |
| squared distance | 3 elements | 649.4 | 75.9 | 8.56× faster |
| 3D vector squared distance | pre-existing rows | 655.0 | 75.9 | 8.63× faster |
| any | 3 elements | 1,288.0 | 149.0 | 8.64× faster |
| cross | 1,024 × 3 | 17,056.6 | 1,963.3 | 8.69× faster |
| interp.unordered | 1,024 elements | 48,382.2 | 5,534.0 | 8.74× faster |
| ptp | 3 elements | 1,508.5 | 171.5 | 8.80× faster |
| nansum | 1,024 elements, finite/NaN | 5,333.0 | 600.5 | 8.88× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 7,200.0 | 800.0 | 9.00× faster |
| roll | 1,024 elements | 4,812.5 | 530.0 | 9.08× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 9,020.0 | 980.1 | 9.20× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,445.0 | 260.0 | 9.40× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,445.0 | 260.0 | 9.40× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 7,550.0 | 800.0 | 9.44× faster |
| 3D vector length (norm) | pre-existing rows | 787.7 | 83.1 | 9.48× faster |
| 2D vector length (norm) | pre-existing rows | 786.6 | 82.6 | 9.52× faster |
| unique: axis=0, return counts | 512 × 2 | 144,680.6 | 15,065.1 | 9.60× faster |
| linalg.norm | 3 elements | 794.7 | 82.6 | 9.62× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,740.1 | 180.0 | 9.67× faster |
| any | 1,024 elements | 1,431.0 | 147.5 | 9.70× faster |
| prod | 3 elements | 1,034.5 | 106.0 | 9.76× faster |
| mean | 1,024 elements | 2,070.5 | 211.0 | 9.81× faster |
| normalize | 3 elements | 1,222.2 | 123.9 | 9.86× faster |
| 3D vector distance | pre-existing rows | 1,085.6 | 109.6 | 9.91× faster |
| 3D vector normalization | pre-existing rows | 1,244.3 | 125.6 | 9.91× faster |
| argwhere | 3 elements | 1,669.4 | 168.5 | 9.91× faster |
| unique: axis=0, return index | 512 × 2 | 149,290.6 | 15,030.0 | 9.93× faster |
| 2D vector distance | pre-existing rows | 1,092.5 | 109.2 | 10.00× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 155,705.6 | 15,430.1 | 10.09× faster |
| distance | 3 elements | 1,109.1 | 109.2 | 10.16× faster |
| clip | 3 elements | 1,376.1 | 134.3 | 10.25× faster |
| unique with inverse indices | 8 elements, float64, reversed | 7,450.0 | 700.0 | 10.64× faster |
| sum | 3 elements | 997.2 | 93.6 | 10.65× faster |
| amax | 3 elements | 993.1 | 93.2 | 10.66× faster |
| random.randint | 3 elements | 2,829.5 | 264.5 | 10.70× faster |
| linalg.det | 3 × 3 | 1,584.1 | 147.0 | 10.78× faster |
| amin | 3 elements | 982.0 | 90.9 | 10.80× faster |
| unique: return counts | 8 elements | 5,445.0 | 500.0 | 10.89× faster |
| 2D vector normalization | pre-existing rows | 1,254.2 | 114.0 | 11.00× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,100.0 | 190.0 | 11.05× faster |
| linspace | 3 elements | 2,558.5 | 231.2 | 11.07× faster |
| determinant | 3 × 3 | 1,587.9 | 142.6 | 11.14× faster |
| all | 3 elements | 1,181.8 | 96.4 | 12.26× faster |
| mean | 3 elements | 1,759.5 | 142.0 | 12.39× faster |
| unique: return index, return counts, return inverse | 8 elements | 9,730.1 | 760.0 | 12.80× faster |
| linspace: array endpoints, axis=1 | 8 samples | 8,350.0 | 645.0 | 12.95× faster |
| tile | 3 elements | 2,114.0 | 157.5 | 13.42× faster |
| nansum | 3 elements, finite/NaN | 2,507.0 | 180.5 | 13.89× faster |
| roll | 3 elements | 4,577.0 | 323.5 | 14.15× faster |
| nanmax | 3 elements, finite/NaN | 1,797.0 | 101.5 | 17.70× faster |
| nanmin | 3 elements, finite/NaN | 1,863.5 | 99.0 | 18.82× faster |
| unique | 3 elements | 5,200.0 | 263.7 | 19.72× faster |
| unique: axis=0, return index | 8 × 2 | 17,330.1 | 720.0 | 24.07× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 23,545.1 | 960.0 | 24.53× faster |
| unique: axis=0, return counts | 8 × 2 | 19,555.1 | 730.0 | 26.79× faster |
| coplanar | 4 points | 15,139.1 | 520.5 | 29.09× faster |
| isclose | 3 elements | 9,014.0 | 278.5 | 32.37× faster |
| std | 3 elements | 5,702.0 | 168.0 | 33.94× faster |
| allclose | 3 elements | 10,648.0 | 153.0 | 69.59× faster |
| 3D vector cross product | pre-existing rows | 11,460.5 | 117.0 | 97.95× faster |
| cross | 3 elements | 11,547.5 | 117.4 | 98.36× faster |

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

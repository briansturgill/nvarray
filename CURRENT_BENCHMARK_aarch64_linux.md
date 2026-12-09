# nvarray full benchmark (aarch64, linux)

**2026-12-08 21:41 MST** · **3378 benchmark measurements** · **1689 NumPy comparisons**

nvarray faster than NumPy: **1683/1689**
Median nvarray vs NumPy: **2.06× faster** · Average nvarray vs NumPy: **2.91× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| asarray **NumPy wins** | 3 elements | 65.5 | 70.5 | 1.08× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 71.0 | 73.0 | 1.03× slower |
| asarray **NumPy wins** | 1,024 elements | 70.0 | 71.5 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 70.5 | 71.5 | 1.01× slower |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 1,000.0 | same speed |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 1,000.0 | same speed |
| zeros | 1,024 elements | 215.3 | 214.6 | 1.00× faster |
| empty | 3 elements | 137.7 | 135.9 | 1.01× faster |
| empty | 1,024 elements | 167.9 | 164.5 | 1.02× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 87,603.1 | 85,017.6 | 1.03× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,231.7 | 1,194.7 | 1.03× faster |
| Array method: tolist | 3 elements | 132.6 | 125.0 | 1.06× faster |
| Array method: tolist | 1,024 elements | 16,271.1 | 15,244.6 | 1.07× faster |
| Array method: tobytes | 1,024 elements | 222.6 | 207.8 | 1.07× faster |
| Array method: reshape | 1,024 elements | 186.6 | 174.1 | 1.07× faster |
| zeros | 3 elements | 142.5 | 132.8 | 1.07× faster |
| Array method: reshape | 3 elements | 176.5 | 163.3 | 1.08× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 146.0 | 133.5 | 1.09× faster |
| Array method: tolist.rows | 3 × 3 float64 | 232.5 | 212.5 | 1.09× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 74,351.9 | 66,957.4 | 1.11× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 900.5 | 1.11× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 900.0 | 1.11× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 900.0 | 1.11× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 900.0 | 1.11× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 900.0 | 1.11× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 900.0 | 1.11× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 78,560.6 | 70,603.4 | 1.11× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 59,324.8 | 52,711.3 | 1.13× faster |
| power | 1,024 elements | 6,815.2 | 5,998.0 | 1.14× faster |
| pow | 1,024 elements | 6,826.1 | 5,999.5 | 1.14× faster |
| sin out | 512 elements | 2,260.0 | 1,980.0 | 1.14× faster |
| nvarray | 1,024 elements | 236.1 | 205.5 | 1.15× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 13,400.1 | 11,535.0 | 1.16× faster |
| Array method: tobytes | 3 elements | 96.8 | 83.0 | 1.17× faster |
| Array method: transpose | 1,024 elements | 188.0 | 160.5 | 1.17× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,489.6 | 1,254.3 | 1.19× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,840.1 | 11,625.1 | 1.19× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,600.0 | 4,700.0 | 1.19× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 500.0 | 1.20× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 500.0 | 1.20× faster |
| round.decimals | 1,024 elements | 2,179.5 | 1,798.0 | 1.21× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,900.1 | 11,420.0 | 1.22× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| nvarray | 3 elements | 143.1 | 116.7 | 1.23× faster |
| integer pow | 1,024 elements, int64 | 1,522.7 | 1,224.2 | 1.24× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 999.9 | 800.0 | 1.25× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 11,900.0 | 9,500.0 | 1.25× faster |
| arange | 1,024 elements | 660.0 | 526.0 | 1.25× faster |
| transpose | 16 × 64 | 312.0 | 248.5 | 1.26× faster |
| Array method: transpose | 3 elements | 196.5 | 156.5 | 1.26× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 9,700.0 | 7,700.0 | 1.26× faster |
| transpose | 1 × 3 | 312.5 | 247.5 | 1.26× faster |
| abs | 1,024 elements | 390.7 | 308.3 | 1.27× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 27,170.1 | 21,400.1 | 1.27× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,800.0 | 2,200.0 | 1.27× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,100.0 | 9,500.0 | 1.27× faster |
| true divide | 1,024 elements | 478.7 | 375.8 | 1.27× faster |
| integer floor divide | 1,024 elements, int64 | 1,269.9 | 995.0 | 1.28× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,150.0 | 900.0 | 1.28× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,150.0 | 900.0 | 1.28× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,800.0 | 1.28× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,800.0 | 1.28× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,800.0 | 1.28× faster |
| sign | 1,024 elements | 743.2 | 578.9 | 1.28× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| in-place power | 1,024 elements | 900.0 | 700.0 | 1.29× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,550.2 | 21,405.2 | 1.29× faster |
| add | 1,024 elements | 453.8 | 352.4 | 1.29× faster |
| sqrt | 1,024 elements | 600.5 | 465.9 | 1.29× faster |
| integer divmod | 1,024 elements, int64 | 2,058.0 | 1,592.4 | 1.29× faster |
| interp | 1,024 elements | 3,332.5 | 2,578.5 | 1.29× faster |
| operator.floordiv | 1,024 elements | 1,238.4 | 957.5 | 1.29× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 850.0 | 1.29× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 850.0 | 1.29× faster |
| in-place mod | 1,024 elements | 2,200.0 | 1,700.0 | 1.29× faster |
| Array method: ravel | 1,024 elements | 111.5 | 85.9 | 1.30× faster |
| random.rand | 1,024 elements | 3,866.5 | 2,972.5 | 1.30× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 9,500.0 | 7,300.0 | 1.30× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,600.0 | 4,300.0 | 1.30× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,430.1 | 20,250.1 | 1.31× faster |
| Array method: ravel | 3 elements | 112.0 | 85.8 | 1.31× faster |
| divide | 1,024 elements | 487.6 | 373.4 | 1.31× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 26,565.1 | 20,270.1 | 1.31× faster |
| unique: return index | 512 elements | 8,765.0 | 6,680.0 | 1.31× faster |
| integer power | 1,024 elements, int64 | 1,530.7 | 1,162.0 | 1.32× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,120.0 | 850.0 | 1.32× faster |
| integer operator.power | 1,024 elements, int64 | 1,540.5 | 1,169.0 | 1.32× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 2,200.0 | 1.32× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,125.1 | 20,500.1 | 1.32× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,330.0 | 1,005.0 | 1.32× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 11,700.0 | 8,800.0 | 1.33× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 11,700.0 | 8,800.0 | 1.33× faster |
| subtract | 1,024 elements | 475.6 | 357.3 | 1.33× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 2,100.0 | 1.33× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,600.0 | 7,200.0 | 1.33× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 900.0 | 1.33× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 900.0 | 1.33× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 450.0 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 450.0 | 1.33× faster |
| integer negative | 1,024 elements, int64 | 408.4 | 305.8 | 1.34× faster |
| negative | 1,024 elements | 412.5 | 308.7 | 1.34× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,180.1 | 20,340.1 | 1.34× faster |
| multiply | 1,024 elements | 464.5 | 347.5 | 1.34× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,150.0 | 860.0 | 1.34× faster |
| Array method: copy | 1,024 elements | 335.3 | 250.6 | 1.34× faster |
| absolute | 1,024 elements | 412.0 | 306.0 | 1.35× faster |
| unique: return counts | 512 elements | 7,820.1 | 5,770.0 | 1.36× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 700.0 | 1.36× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 700.0 | 1.36× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,382.8 | 1,016.6 | 1.36× faster |
| concatenate | 3 elements | 394.5 | 290.0 | 1.36× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,450.0 | 1,800.0 | 1.36× faster |
| squeeze | 1 × 16 × 64 | 233.0 | 171.0 | 1.36× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,740.1 | 20,310.1 | 1.37× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,300.0 | 950.0 | 1.37× faster |
| integer multiply | 1,024 elements, int64 | 635.2 | 463.7 | 1.37× faster |
| sqrt out | 512 elements | 480.0 | 350.0 | 1.37× faster |
| integer operator.negative | 1,024 elements, int64 | 419.0 | 305.1 | 1.37× faster |
| hypot | 1,024 elements | 4,368.5 | 3,179.8 | 1.37× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 799.9 | 1.38× faster |
| integer greater | 1,024 elements, int64 | 421.1 | 306.0 | 1.38× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,500.0 | 6,900.0 | 1.38× faster |
| unique | 1,024 elements | 8,274.6 | 5,994.9 | 1.38× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 2,100.0 | 1.38× faster |
| isinf | 1,024 elements | 398.0 | 288.0 | 1.38× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 650.0 | 1.38× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 650.0 | 1.38× faster |
| isfinite | 1,024 elements | 384.0 | 277.0 | 1.39× faster |
| maximum | 1,024 elements | 450.7 | 324.3 | 1.39× faster |
| minimum | 1,024 elements | 454.0 | 326.3 | 1.39× faster |
| Array method: copy | 3 elements | 178.6 | 127.6 | 1.40× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,400.0 | 1,000.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 499.9 | 1.40× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 28,570.2 | 20,350.1 | 1.40× faster |
| count nonzero | 1,024 elements | 507.5 | 360.5 | 1.41× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 850.0 | 1.41× faster |
| logical xor | 1,024 elements | 920.9 | 651.7 | 1.41× faster |
| integer less | 1,024 elements, int64 | 425.6 | 300.8 | 1.41× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 850.0 | 600.0 | 1.42× faster |
| less equal | 1,024 elements | 425.3 | 300.0 | 1.42× faster |
| isnan | 1,024 elements | 394.0 | 276.0 | 1.43× faster |
| fromiter | 1,024 elements | 13,518.1 | 9,466.5 | 1.43× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,000.0 | 700.0 | 1.43× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,000.0 | 700.0 | 1.43× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 2,300.0 | 1.43× faster |
| where(condition): 1d | 8 elements | 330.0 | 230.0 | 1.43× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 2,300.0 | 1.43× faster |
| operator.divmod | 1,024 elements | 1,971.6 | 1,374.1 | 1.43× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,150.0 | 800.0 | 1.44× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,150.0 | 800.0 | 1.44× faster |
| array split | 1,024 elements | 4,423.5 | 3,069.5 | 1.44× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 900.0 | 1.44× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,300.0 | 900.0 | 1.44× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,300.0 | 900.0 | 1.44× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,300.0 | 900.0 | 1.44× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,300.0 | 900.0 | 1.44× faster |
| random.seed | seed value | 1,376.0 | 951.5 | 1.45× faster |
| integer maximum | 1,024 elements, int64 | 458.8 | 317.0 | 1.45× faster |
| divmod | 1,024 elements | 5,530.1 | 3,816.5 | 1.45× faster |
| integer minimum | 1,024 elements, int64 | 469.2 | 323.7 | 1.45× faster |
| flip | 1,024 elements | 343.0 | 236.5 | 1.45× faster |
| iscomplex | 1,024 elements | 439.5 | 302.5 | 1.45× faster |
| bitwise and | 1,024 elements | 487.7 | 335.4 | 1.45× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 800.0 | 550.0 | 1.45× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 2,200.0 | 1.45× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,200.0 | 2,200.0 | 1.45× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,100.0 | 8,300.0 | 1.46× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 750.0 | 1.47× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 750.0 | 1.47× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,700.0 | 1.47× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,700.0 | 1.47× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,500.0 | 1,700.0 | 1.47× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,000.0 | 3,400.0 | 1.47× faster |
| linalg.det | 32 × 32 | 6,581.2 | 4,471.8 | 1.47× faster |
| integer greater equal | 1,024 elements, int64 | 442.5 | 300.2 | 1.47× faster |
| Array method: astype | 1,024 elements | 478.2 | 324.0 | 1.48× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 2,100.0 | 1.48× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 2,300.0 | 1.48× faster |
| remainder | 3 elements | 279.3 | 188.2 | 1.48× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 2,150.5 | 1.49× faster |
| equal | 1,024 elements | 429.4 | 288.2 | 1.49× faster |
| arctan | 1,024 elements | 3,494.0 | 2,343.0 | 1.49× faster |
| less | 1,024 elements | 430.5 | 287.4 | 1.50× faster |
| integer mod | 1,024 elements, int64 | 1,643.6 | 1,096.5 | 1.50× faster |
| integer operator.multiply | 1,024 elements, int64 | 704.1 | 469.5 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 900.0 | 600.0 | 1.50× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,750.0 | 2,500.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,100.0 | 3,400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 400.0 | 1.50× faster |
| in-place power | 3 elements | 600.0 | 400.0 | 1.50× faster |
| atleast 1d | 1,024 elements | 202.5 | 135.0 | 1.50× faster |
| imag | 1,024 elements | 325.0 | 216.5 | 1.50× faster |
| indices | 32 × 32 | 2,486.0 | 1,653.5 | 1.50× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,250.0 | 830.0 | 1.51× faster |
| array | 3 elements | 238.6 | 158.4 | 1.51× faster |
| determinant | 32 × 32 | 6,582.0 | 4,348.2 | 1.51× faster |
| integer subtract | 1,024 elements, int64 | 496.2 | 327.5 | 1.52× faster |
| where(condition): 2d | 8 × 2 | 500.0 | 330.0 | 1.52× faster |
| integer less equal | 1,024 elements, int64 | 437.6 | 288.8 | 1.52× faster |
| greater | 1,024 elements | 432.6 | 285.5 | 1.52× faster |
| split | 1,024 elements | 4,920.5 | 3,244.5 | 1.52× faster |
| squeeze | 1 × 3 | 233.0 | 153.5 | 1.52× faster |
| integer remainder | 1,024 elements, int64 | 1,737.2 | 1,144.4 | 1.52× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,300.0 | 8,100.0 | 1.52× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,100.0 | 2,700.0 | 1.52× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,250.0 | 7,400.0 | 1.52× faster |
| power | 3 elements | 274.6 | 180.6 | 1.52× faster |
| pow | 3 elements | 276.8 | 182.0 | 1.52× faster |
| flip | 3 elements | 351.5 | 231.0 | 1.52× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,500.0 | 2,300.0 | 1.52× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 1,050.0 | 1.52× faster |
| invert | 1,024 elements | 472.9 | 309.9 | 1.53× faster |
| concatenate | 1,024 elements | 753.5 | 493.5 | 1.53× faster |
| greater equal | 1,024 elements | 435.3 | 285.0 | 1.53× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,300.0 | 850.0 | 1.53× faster |
| float64 | scalar 3 | 124.0 | 81.0 | 1.53× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,676.7 | 1,095.0 | 1.53× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,750.5 | 3,100.0 | 1.53× faster |
| float64 | scalar 1,024 | 123.5 | 80.5 | 1.53× faster |
| integer operator.greater equal | 1,024 elements, int64 | 481.2 | 313.5 | 1.53× faster |
| degrees | 3 elements | 235.9 | 153.4 | 1.54× faster |
| vecdot | 3 elements | 410.5 | 266.5 | 1.54× faster |
| not equal | 1,024 elements | 462.5 | 299.8 | 1.54× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,945.1 | 3,850.0 | 1.54× faster |
| integer operator.equal | 1,024 elements, int64 | 466.8 | 302.1 | 1.55× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,400.0 | 2,200.0 | 1.55× faster |
| integer operator.greater | 1,024 elements, int64 | 446.9 | 289.0 | 1.55× faster |
| integer equal | 1,024 elements, int64 | 442.5 | 286.1 | 1.55× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,925.1 | 3,830.0 | 1.55× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 16,400.0 | 10,600.0 | 1.55× faster |
| integer absolute | 1,024 elements, int64 | 470.8 | 304.2 | 1.55× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,800.0 | 3,100.0 | 1.55× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,800.0 | 3,100.0 | 1.55× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,800.0 | 3,100.0 | 1.55× faster |
| deg2rad | 3 elements | 248.4 | 160.3 | 1.55× faster |
| bitwise not | 1,024 elements | 466.7 | 300.6 | 1.55× faster |
| integer operator.less equal | 1,024 elements, int64 | 467.4 | 300.9 | 1.55× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 700.0 | 450.5 | 1.55× faster |
| rad2deg | 3 elements | 236.9 | 152.3 | 1.56× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,200.0 | 7,200.0 | 1.56× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,800.0 | 1.56× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,800.0 | 1.56× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,400.0 | 900.0 | 1.56× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 900.0 | 1.56× faster |
| bitwise invert | 1,024 elements | 468.6 | 301.1 | 1.56× faster |
| bitwise xor | 1,024 elements | 518.6 | 333.2 | 1.56× faster |
| bitwise or | 1,024 elements | 501.4 | 322.1 | 1.56× faster |
| integer operator.less | 1,024 elements, int64 | 449.9 | 288.4 | 1.56× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,900.0 | 2,500.0 | 1.56× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,600.0 | 1.56× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 5,000.0 | 3,200.0 | 1.56× faster |
| integer operator.invert | 1,024 elements, int64 | 495.0 | 316.7 | 1.56× faster |
| integer abs | 1,024 elements, int64 | 469.5 | 300.2 | 1.56× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,600.0 | 2,300.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 2,300.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,600.0 | 2,300.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 2,300.0 | 1.57× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,700.0 | 3,000.0 | 1.57× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 231.4 | 147.7 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| iterable | 1,024 elements | 112.5 | 71.5 | 1.57× faster |
| atleast 1d | 3 elements | 215.0 | 136.5 | 1.58× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,100.0 | 2,600.0 | 1.58× faster |
| right shift | 1,024 elements | 581.4 | 368.6 | 1.58× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 2,110.0 | 1,330.0 | 1.59× faster |
| add | 3 elements | 263.0 | 165.7 | 1.59× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,700.0 | 1.59× faster |
| integer operator.absolute | 1,024 elements, int64 | 478.7 | 301.3 | 1.59× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,100.5 | 7,600.0 | 1.59× faster |
| integer operator.subtract | 1,024 elements, int64 | 505.6 | 317.0 | 1.59× faster |
| empty like | 1,024 elements | 236.5 | 148.0 | 1.60× faster |
| left shift | 1,024 elements | 564.9 | 353.4 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 799.9 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,200.5 | 2,000.0 | 1.60× faster |
| sort | 1,024 elements, non-monotonic, repeated | 18,941.1 | 11,826.1 | 1.60× faster |
| iterable | 3 elements | 113.0 | 70.5 | 1.60× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,300.0 | 5,800.0 | 1.60× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,300.0 | 5,800.0 | 1.60× faster |
| array split | 3 elements | 3,840.0 | 2,392.0 | 1.61× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,700.0 | 2,300.0 | 1.61× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 9,500.0 | 5,900.0 | 1.61× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,800.0 | 1.61× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,900.0 | 1,800.0 | 1.61× faster |
| subtract | 3 elements | 276.7 | 171.6 | 1.61× faster |
| fmin | 1,024 elements | 475.0 | 294.5 | 1.61× faster |
| var | 1,024 elements | 5,697.5 | 3,528.0 | 1.61× faster |
| integer not equal | 1,024 elements, int64 | 460.6 | 284.9 | 1.62× faster |
| fmax | 1,024 elements | 483.5 | 299.0 | 1.62× faster |
| multiply | 3 elements | 274.9 | 170.0 | 1.62× faster |
| floor divide | 1,024 elements | 5,134.1 | 3,172.0 | 1.62× faster |
| mod | 3 elements | 291.2 | 179.9 | 1.62× faster |
| random.uniform | 1,024 elements | 4,890.0 | 3,020.5 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,400.0 | 2,100.0 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,400.0 | 2,100.0 | 1.62× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,400.0 | 5,800.0 | 1.62× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,400.0 | 5,800.0 | 1.62× faster |
| radians | 3 elements | 246.0 | 151.6 | 1.62× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,600.0 | 1.62× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 800.0 | 1.62× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,300.0 | 800.0 | 1.62× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| operator.xor | 1,024 elements | 548.9 | 336.7 | 1.63× faster |
| around.decimals | 1,024 elements | 2,202.0 | 1,349.5 | 1.63× faster |
| var | 3 elements | 4,888.5 | 2,994.5 | 1.63× faster |
| floor divide | 3 elements | 278.0 | 170.0 | 1.64× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 532.8 | 325.8 | 1.64× faster |
| take | 1,024 elements | 1,317.5 | 805.5 | 1.64× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 900.0 | 550.0 | 1.64× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 2,200.0 | 1.64× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,600.0 | 2,200.0 | 1.64× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,200.0 | 1.64× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,150.0 | 700.0 | 1.64× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,150.0 | 700.0 | 1.64× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,150.0 | 700.0 | 1.64× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,150.0 | 700.0 | 1.64× faster |
| Array method: prod | 1,024 elements | 2,229.5 | 1,355.0 | 1.65× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,400.0 | 850.0 | 1.65× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,400.0 | 850.0 | 1.65× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,700.0 | 1.65× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,700.0 | 1.65× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,700.0 | 1.65× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,700.0 | 1.65× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,700.0 | 1.65× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,700.0 | 1.65× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 850.0 | 1.65× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 532.7 | 323.0 | 1.65× faster |
| log1p | 1,024 elements | 5,016.5 | 3,033.5 | 1.65× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,100.5 | 5,500.0 | 1.65× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 11,750.5 | 7,100.0 | 1.66× faster |
| floor | 1,024 elements | 408.0 | 246.5 | 1.66× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,750.0 | 1.66× faster |
| split | 3 elements | 4,388.5 | 2,644.5 | 1.66× faster |
| arcsin | 1,024 elements | 4,164.0 | 2,502.0 | 1.66× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,800.0 | 1.67× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,800.0 | 1.67× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 6,300.0 | 1.67× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 6,300.0 | 1.67× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,350.0 | 810.0 | 1.67× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 900.0 | 1.67× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 11,700.0 | 7,000.0 | 1.67× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,200.0 | 5,500.0 | 1.67× faster |
| 2D vector subtraction | pre-existing rows | 291.1 | 173.8 | 1.67× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,850.0 | 1,700.0 | 1.68× faster |
| logical xor | 3 elements | 261.9 | 156.2 | 1.68× faster |
| fmin.different | 1,024 elements | 444.5 | 265.0 | 1.68× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,200.0 | 3,100.0 | 1.68× faster |
| 2D vector component-wise multiplication | pre-existing rows | 290.9 | 173.2 | 1.68× faster |
| frombuffer.writable | 3 elements | 186.5 | 111.0 | 1.68× faster |
| arcsinh | 1,024 elements | 6,906.5 | 4,096.0 | 1.69× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 5,750.0 | 1.69× faster |
| fabs | 3 elements | 232.0 | 137.5 | 1.69× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,600.0 | 1.69× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,600.0 | 1.69× faster |
| square | 1,024 elements | 421.5 | 249.5 | 1.69× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,300.0 | 5,500.0 | 1.69× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| bincount | 3 elements | 259.0 | 153.0 | 1.69× faster |
| frombuffer.writable | 1,024 elements | 185.0 | 109.0 | 1.70× faster |
| integer operator.not equal | 1,024 elements, int64 | 489.7 | 288.5 | 1.70× faster |
| operator.left shift | 1,024 elements | 573.5 | 337.6 | 1.70× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,550.0 | 1,500.0 | 1.70× faster |
| sin out | 8 elements | 340.0 | 200.0 | 1.70× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 2,000.0 | 1.70× faster |
| in-place mod | 3 elements | 850.0 | 500.0 | 1.70× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,700.0 | 1.71× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,700.0 | 1.71× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 1,700.0 | 1.71× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,050.0 | 1,200.0 | 1.71× faster |
| conjugate | 3 elements | 235.5 | 137.5 | 1.71× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,300.0 | 6,000.0 | 1.72× faster |
| log | 1,024 elements | 3,657.0 | 2,130.0 | 1.72× faster |
| logical and | 1,024 elements | 773.7 | 450.1 | 1.72× faster |
| logical or | 1,024 elements | 770.1 | 447.6 | 1.72× faster |
| operator.right shift | 1,024 elements | 605.0 | 351.5 | 1.72× faster |
| empty like | 3 elements | 206.0 | 119.5 | 1.72× faster |
| fromiter | 3 elements | 445.0 | 257.5 | 1.73× faster |
| trunc | 1,024 elements | 434.5 | 251.0 | 1.73× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,680.0 | 970.0 | 1.73× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,600.0 | 6,100.0 | 1.74× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,530.0 | 880.0 | 1.74× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,000.0 | 2,300.0 | 1.74× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,000.0 | 2,300.0 | 1.74× faster |
| mod | 1,024 elements | 5,143.9 | 2,955.2 | 1.74× faster |
| prod | 1,024 elements | 2,228.5 | 1,278.5 | 1.74× faster |
| integer floor divide | 3 elements, int64 | 255.8 | 146.6 | 1.74× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,300.5 | 5,900.0 | 1.75× faster |
| arctan2 | 3 elements | 279.7 | 159.9 | 1.75× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 2,000.0 | 1.75× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,050.0 | 600.0 | 1.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 2,000.0 | 1.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 2,000.0 | 1.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,850.5 | 2,200.0 | 1.75× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 30,420.2 | 17,380.1 | 1.75× faster |
| log2 | 1,024 elements | 3,739.0 | 2,133.5 | 1.75× faster |
| vecdot | 1,024 elements | 904.5 | 516.0 | 1.75× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,700.0 | 6,100.0 | 1.75× faster |
| divide | 3 elements | 256.4 | 145.6 | 1.76× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,700.0 | 2,100.0 | 1.76× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 2,100.0 | 1.76× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,700.0 | 2,100.0 | 1.76× faster |
| 3D vector addition | pre-existing rows | 289.4 | 164.2 | 1.76× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,700.0 | 1.76× faster |
| sqrt out | 8 elements | 300.0 | 170.0 | 1.76× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,650.0 | 1,500.0 | 1.77× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,300.0 | 3,000.0 | 1.77× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,200.0 | 8,600.0 | 1.77× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,600.0 | 2,600.0 | 1.77× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 11,500.0 | 6,500.0 | 1.77× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 19,755.6 | 11,150.6 | 1.77× faster |
| true divide | 3 elements | 257.3 | 145.2 | 1.77× faster |
| 2D vector addition | pre-existing rows | 290.1 | 163.7 | 1.77× faster |
| ceil | 1,024 elements | 401.4 | 226.5 | 1.77× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 2,200.0 | 1.77× faster |
| 3D vector subtraction | pre-existing rows | 291.0 | 163.9 | 1.78× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 9,500.0 | 5,350.0 | 1.78× faster |
| integer add | 1,024 elements, int64 | 482.4 | 271.6 | 1.78× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 29,205.2 | 16,440.1 | 1.78× faster |
| fmin | 3 elements | 266.5 | 150.0 | 1.78× faster |
| 3D vector component-wise multiplication | pre-existing rows | 294.6 | 165.8 | 1.78× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 9,600.0 | 5,400.0 | 1.78× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,400.0 | 1,350.0 | 1.78× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 450.0 | 1.78× faster |
| Array method: all | 1,024 elements | 817.3 | 459.2 | 1.78× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,850.0 | 1,600.0 | 1.78× faster |
| rint | 1,024 elements | 418.0 | 234.5 | 1.78× faster |
| arcsinh | 3 elements | 257.0 | 144.0 | 1.78× faster |
| copysign | 3 elements | 258.0 | 144.5 | 1.79× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,400.0 | 1.79× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,700.0 | 950.0 | 1.79× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,100.0 | 6,200.0 | 1.79× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,100.0 | 6,200.0 | 1.79× faster |
| logical not | 1,024 elements | 693.7 | 387.1 | 1.79× faster |
| integer divide | 1,024 elements, int64 | 1,246.9 | 695.7 | 1.79× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,200.0 | 2,900.0 | 1.79× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,301.0 | 6,300.0 | 1.79× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 5,400.0 | 1.80× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,150.5 | 6,200.0 | 1.80× faster |
| integer equal | 3 elements, int64 | 259.6 | 144.3 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 900.0 | 500.0 | 1.80× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,600.0 | 2,000.0 | 1.80× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| in-place floor divide | 3 elements | 900.0 | 500.0 | 1.80× faster |
| sinh | 3 elements | 253.0 | 140.5 | 1.80× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,750.5 | 5,950.0 | 1.81× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,350.0 | 1,300.0 | 1.81× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 2,100.0 | 1.81× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,800.0 | 2,100.0 | 1.81× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,400.0 | 6,300.0 | 1.81× faster |
| logical or | 3 elements | 267.3 | 147.7 | 1.81× faster |
| remainder | 1,024 elements | 5,102.6 | 2,817.3 | 1.81× faster |
| copy | 1,024 elements | 490.0 | 270.5 | 1.81× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 1,600.0 | 1.81× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,600.0 | 1.81× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 1,600.0 | 1.81× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,650.0 | 1.82× faster |
| right shift | 3 elements | 265.2 | 145.8 | 1.82× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,100.0 | 6,100.0 | 1.82× faster |
| square | 3 elements | 237.5 | 130.5 | 1.82× faster |
| fmax | 3 elements | 268.5 | 147.5 | 1.82× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 2,800.0 | 1.82× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,700.0 | 1.82× faster |
| rint | 3 elements | 232.5 | 127.5 | 1.82× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,300.0 | 2,900.0 | 1.83× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,700.0 | 6,400.0 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,100.0 | 600.0 | 1.83× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,300.0 | 1,800.0 | 1.83× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| in-place bitwise or | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| in-place left shift | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| in-place right shift | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| less equal | 3 elements | 268.3 | 146.3 | 1.83× faster |
| hypot | 3 elements | 271.7 | 148.1 | 1.83× faster |
| arcsin | 3 elements | 240.5 | 131.0 | 1.84× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,120.0 | 610.0 | 1.84× faster |
| where(condition): 1d | 512 elements | 1,160.0 | 630.0 | 1.84× faster |
| arctan | 3 elements | 236.0 | 128.0 | 1.84× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,900.0 | 5,900.0 | 1.85× faster |
| exp | 1,024 elements | 3,180.0 | 1,719.0 | 1.85× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,100.0 | 6,000.0 | 1.85× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,300.0 | 6,100.0 | 1.85× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 700.0 | 1.86× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 10,700.0 | 5,750.0 | 1.86× faster |
| diagonal | 1 × 3 | 505.5 | 271.0 | 1.87× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,500.0 | 1.87× faster |
| expm1 | 3 elements | 240.0 | 128.5 | 1.87× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,400.0 | 6,100.0 | 1.87× faster |
| log10 | 3 elements | 246.0 | 131.5 | 1.87× faster |
| maximum | 3 elements | 265.7 | 142.0 | 1.87× faster |
| bincount | 1,024 elements | 1,272.0 | 679.0 | 1.87× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,600.0 | 1.88× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,600.0 | 1.88× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,600.0 | 1.88× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,600.0 | 1.88× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,600.0 | 1.88× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,600.0 | 1.88× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,600.0 | 1.88× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,600.0 | 1.88× faster |
| trunc | 3 elements | 240.0 | 128.0 | 1.88× faster |
| interp.periodic | 1,024 elements | 25,038.7 | 13,351.6 | 1.88× faster |
| bitwise or | 3 elements | 262.4 | 139.8 | 1.88× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 10,700.5 | 5,700.0 | 1.88× faster |
| integer pow | 3 elements, int64 | 257.8 | 137.2 | 1.88× faster |
| signbit | 1,024 elements | 376.0 | 200.0 | 1.88× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 1,700.0 | 1.88× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 1,700.0 | 1.88× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,200.0 | 1,700.0 | 1.88× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,450.0 | 1,300.0 | 1.88× faster |
| invert | 3 elements | 232.6 | 123.4 | 1.88× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 377.0 | 200.0 | 1.88× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,700.0 | 900.0 | 1.89× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,800.0 | 1.89× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,700.0 | 900.0 | 1.89× faster |
| diagonal | 32 × 32 | 502.5 | 266.0 | 1.89× faster |
| log | 3 elements | 239.0 | 126.5 | 1.89× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,300.0 | 2,800.0 | 1.89× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,300.0 | 2,800.0 | 1.89× faster |
| integer greater | 3 elements, int64 | 260.6 | 137.6 | 1.89× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,900.0 | 1.89× faster |
| integer less equal | 3 elements, int64 | 273.2 | 144.1 | 1.90× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,100.0 | 580.0 | 1.90× faster |
| equal | 3 elements | 264.8 | 139.6 | 1.90× faster |
| integer operator.add | 1,024 elements, int64 | 514.5 | 271.2 | 1.90× faster |
| Array method: astype | 3 elements | 238.1 | 125.4 | 1.90× faster |
| frombuffer | 3 elements | 220.5 | 116.0 | 1.90× faster |
| log2 | 3 elements | 240.5 | 126.5 | 1.90× faster |
| exp | 3 elements | 236.0 | 124.0 | 1.90× faster |
| integer less | 3 elements, int64 | 263.0 | 138.1 | 1.90× faster |
| ndim | 1,024 elements | 161.0 | 84.5 | 1.91× faster |
| integer not equal | 3 elements, int64 | 263.1 | 137.9 | 1.91× faster |
| moveaxis | 16 × 64 | 2,044.5 | 1,071.0 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| ndim | 3 elements | 160.5 | 84.0 | 1.91× faster |
| log1p | 3 elements | 250.5 | 131.0 | 1.91× faster |
| isfinite | 3 elements | 243.0 | 127.0 | 1.91× faster |
| minimum | 3 elements | 264.3 | 138.0 | 1.92× faster |
| integer positive | 1,024 elements, int64 | 463.9 | 242.1 | 1.92× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,150.0 | 600.0 | 1.92× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,150.0 | 600.0 | 1.92× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,150.0 | 600.0 | 1.92× faster |
| left shift | 3 elements | 265.3 | 138.4 | 1.92× faster |
| tan | 3 elements | 252.1 | 131.4 | 1.92× faster |
| cos | 3 elements | 238.1 | 124.1 | 1.92× faster |
| bitwise and | 3 elements | 265.1 | 138.1 | 1.92× faster |
| frombuffer | 1,024 elements | 222.0 | 115.5 | 1.92× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 1,300.0 | 1.92× faster |
| bitwise xor | 3 elements | 265.7 | 138.1 | 1.92× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,350.0 | 1.93× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,350.0 | 1.93× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| size | 1,024 elements | 195.0 | 101.0 | 1.93× faster |
| signbit | 3 elements | 238.5 | 123.5 | 1.93× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 1,500.0 | 1.93× faster |
| arccos | 3 elements | 242.0 | 125.1 | 1.93× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,100.0 | 1,600.0 | 1.94× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,284.1 | 662.5 | 1.94× faster |
| not equal | 3 elements | 266.9 | 137.7 | 1.94× faster |
| greater equal | 3 elements | 267.5 | 137.9 | 1.94× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,700.0 | 1.94× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 12,250.0 | 6,300.5 | 1.94× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,800.0 | 1.94× faster |
| iscomplexobj | 1,024 elements | 198.5 | 102.0 | 1.95× faster |
| normalize | 1,024 elements | 1,891.2 | 971.5 | 1.95× faster |
| greater | 3 elements | 269.4 | 138.3 | 1.95× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,900.0 | 2,000.0 | 1.95× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,900.0 | 2,000.0 | 1.95× faster |
| integer greater equal | 3 elements, int64 | 284.2 | 145.6 | 1.95× faster |
| imag | 3 elements | 229.5 | 117.5 | 1.95× faster |
| sin | 3 elements | 253.4 | 129.7 | 1.95× faster |
| logical not | 3 elements | 236.9 | 121.1 | 1.96× faster |
| arange | 3 elements | 313.9 | 160.4 | 1.96× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,600.0 | 2,350.0 | 1.96× faster |
| atleast 2d | 1,024 elements | 380.5 | 194.0 | 1.96× faster |
| less | 3 elements | 274.1 | 139.7 | 1.96× faster |
| integer divmod | 3 elements, int64 | 618.3 | 314.6 | 1.97× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,800.0 | 6,000.0 | 1.97× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,900.0 | 6,050.0 | 1.97× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,200.0 | 6,200.0 | 1.97× faster |
| isnan | 3 elements | 244.0 | 124.0 | 1.97× faster |
| integer positive | 3 elements, int64 | 231.8 | 117.7 | 1.97× faster |
| logical and | 3 elements | 277.5 | 140.8 | 1.97× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,900.0 | 3,500.0 | 1.97× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,690.1 | 15,040.1 | 1.97× faster |
| integer remainder | 3 elements, int64 | 262.2 | 132.8 | 1.97× faster |
| 3D vector component-wise division | pre-existing rows | 298.9 | 151.3 | 1.98× faster |
| integer subtract | 3 elements, int64 | 258.8 | 130.9 | 1.98× faster |
| fmin.different | 3 elements | 240.5 | 121.5 | 1.98× faster |
| integer power | 3 elements, int64 | 272.0 | 137.4 | 1.98× faster |
| bitwise not | 3 elements | 231.9 | 117.1 | 1.98× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 5,600.5 | 1.98× faster |
| integer negative | 3 elements, int64 | 233.8 | 117.9 | 1.98× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,100.0 | 6,100.0 | 1.98× faster |
| iscomplexobj | 3 elements | 201.5 | 101.5 | 1.99× faster |
| integer mod | 3 elements, int64 | 263.0 | 132.4 | 1.99× faster |
| bitwise invert | 3 elements | 233.0 | 117.1 | 1.99× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,700.0 | 10,400.0 | 1.99× faster |
| integer true divide | 1,024 elements, int64 | 1,315.1 | 660.4 | 1.99× faster |
| moveaxis | 1 × 3 | 2,114.0 | 1,061.0 | 1.99× faster |
| column stack | 1,024 elements | 1,733.0 | 869.0 | 1.99× faster |
| positive | 3 elements | 237.3 | 118.7 | 2.00× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,400.5 | 2.00× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,200.0 | 600.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,600.0 | 2,300.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,800.0 | 5,900.0 | 2.00× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,000.0 | 6,000.0 | 2.00× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,200.0 | 6,100.0 | 2.00× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,200.0 | 6,100.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 550.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,400.0 | 6,200.0 | 2.00× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,340.0 | 670.0 | 2.00× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,800.0 | 900.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 550.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 550.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| in-place floor divide | 1,024 elements | 1,800.0 | 900.0 | 2.00× faster |
| in-place bitwise and | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise or | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise xor | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place right shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| rollaxis | 1 × 3 | 500.0 | 250.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.5 | 550.0 | 2.00× faster |
| unravel index | 1,024 elements | 1,837.0 | 917.0 | 2.00× faster |
| copy | 3 elements | 297.0 | 148.0 | 2.01× faster |
| atleast 2d | 3 elements | 394.5 | 196.5 | 2.01× faster |
| integer operator.power | 3 elements, int64 | 283.1 | 140.2 | 2.02× faster |
| sign | 3 elements | 238.3 | 117.9 | 2.02× faster |
| integer minimum | 3 elements, int64 | 259.5 | 128.3 | 2.02× faster |
| integer operator.greater | 3 elements, int64 | 286.4 | 141.5 | 2.02× faster |
| rollaxis | 16 × 64 | 501.5 | 247.0 | 2.03× faster |
| integer abs | 3 elements, int64 | 244.1 | 120.1 | 2.03× faster |
| isinf | 3 elements | 258.5 | 127.0 | 2.04× faster |
| integer operator.less equal | 3 elements, int64 | 300.8 | 147.7 | 2.04× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,590.2 | 14,990.0 | 2.04× faster |
| ceil | 3 elements | 236.5 | 115.6 | 2.05× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,400.0 | 2,150.0 | 2.05× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,300.0 | 2,100.0 | 2.05× faster |
| integer operator.negative | 3 elements, int64 | 252.7 | 123.4 | 2.05× faster |
| integer operator.invert | 3 elements, int64 | 253.7 | 123.8 | 2.05× faster |
| tan | 1,024 elements | 4,415.1 | 2,154.1 | 2.05× faster |
| integer add | 3 elements, int64 | 270.6 | 131.9 | 2.05× faster |
| integer maximum | 3 elements, int64 | 262.1 | 127.7 | 2.05× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,900.0 | 2.05× faster |
| integer operator.less | 3 elements, int64 | 289.3 | 140.9 | 2.05× faster |
| 2D vector component-wise division | pre-existing rows | 296.9 | 144.5 | 2.05× faster |
| integer multiply | 3 elements, int64 | 268.6 | 130.6 | 2.06× faster |
| integer operator.not equal | 3 elements, int64 | 288.6 | 140.2 | 2.06× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,500.0 | 1,700.0 | 2.06× faster |
| sqrt | 3 elements | 230.0 | 111.7 | 2.06× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,100.0 | 1,500.0 | 2.07× faster |
| integer operator.equal | 3 elements, int64 | 288.6 | 139.6 | 2.07× faster |
| operator.divmod | 3 elements | 645.4 | 312.1 | 2.07× faster |
| size | 3 elements | 197.5 | 95.5 | 2.07× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.5 | 1,400.0 | 2.07× faster |
| operator.floordiv | 3 elements | 293.0 | 141.4 | 2.07× faster |
| absolute | 3 elements | 241.6 | 116.0 | 2.08× faster |
| integer operator.greater equal | 3 elements, int64 | 308.3 | 148.0 | 2.08× faster |
| integer absolute | 3 elements, int64 | 237.4 | 113.9 | 2.08× faster |
| expm1 | 1,024 elements | 3,893.5 | 1,862.5 | 2.09× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 13,600.0 | 6,500.0 | 2.09× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,150.5 | 5,800.0 | 2.09× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,150.0 | 1,500.0 | 2.10× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,050.0 | 500.0 | 2.10× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,050.0 | 500.0 | 2.10× faster |
| integer operator.bitwise or | 3 elements, int64 | 294.5 | 139.9 | 2.11× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 12,000.0 | 5,700.0 | 2.11× faster |
| operator.right shift | 3 elements | 295.6 | 140.4 | 2.11× faster |
| unique: return index, return counts, return inverse | 512 elements | 17,290.1 | 8,210.0 | 2.11× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,900.0 | 2,800.0 | 2.11× faster |
| integer operator.remainder | 3 elements, int64 | 285.3 | 134.9 | 2.11× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,700.0 | 2.12× faster |
| unravel index | 3 elements | 530.0 | 249.5 | 2.12× faster |
| operator.xor | 3 elements | 305.7 | 143.9 | 2.12× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,600.0 | 2.12× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,600.0 | 2.12× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,600.0 | 2.12× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,600.0 | 2.12× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,600.0 | 2.12× faster |
| in-place left shift | 3 elements | 850.0 | 400.0 | 2.12× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,000.0 | 4,700.0 | 2.13× faster |
| linalg.norm | 1,024 elements | 1,268.7 | 595.5 | 2.13× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 32,105.1 | 15,060.1 | 2.13× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,200.0 | 1,500.0 | 2.13× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,500.0 | 2,100.0 | 2.14× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,500.0 | 2,100.0 | 2.14× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,100.0 | 4,700.0 | 2.15× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,800.5 | 4,550.0 | 2.15× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,700.0 | 4,500.0 | 2.16× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,700.0 | 4,500.0 | 2.16× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,450.0 | 1,600.0 | 2.16× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,450.0 | 1,600.0 | 2.16× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 2,070.0 | 960.0 | 2.16× faster |
| integer operator.subtract | 3 elements, int64 | 290.4 | 134.5 | 2.16× faster |
| 3D vector absolute value | pre-existing rows | 237.6 | 110.0 | 2.16× faster |
| operator.left shift | 3 elements | 300.4 | 139.0 | 2.16× faster |
| integer operator.positive | 3 elements, int64 | 255.4 | 118.1 | 2.16× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,300.0 | 600.0 | 2.17× faster |
| floor | 3 elements | 248.3 | 114.6 | 2.17× faster |
| integer operator.positive | 1,024 elements, int64 | 489.2 | 225.4 | 2.17× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,000.0 | 4,600.0 | 2.17× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,000.0 | 4,600.0 | 2.17× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,700.0 | 2.18× faster |
| integer operator.add | 3 elements, int64 | 289.3 | 132.9 | 2.18× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 30,940.2 | 14,210.1 | 2.18× faster |
| integer operator.absolute | 3 elements, int64 | 252.6 | 115.9 | 2.18× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,200.0 | 550.0 | 2.18× faster |
| 2D vector absolute value | pre-existing rows | 238.7 | 109.4 | 2.18× faster |
| isscalar | 1,024 elements | 533.5 | 244.0 | 2.19× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,600.0 | 2.19× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,500.0 | 1,600.0 | 2.19× faster |
| isscalar | 3 elements | 535.0 | 244.5 | 2.19× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| in-place bitwise and | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| in-place bitwise xor | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,100.0 | 499.9 | 2.20× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,700.0 | 4,400.5 | 2.20× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 19,300.0 | 8,750.0 | 2.21× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 21,100.0 | 9,500.0 | 2.22× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,000.0 | 900.0 | 2.22× faster |
| integer operator.bitwise and | 3 elements, int64 | 311.9 | 140.0 | 2.23× faster |
| copysign | 1,024 elements | 731.0 | 327.5 | 2.23× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 13,400.0 | 6,000.0 | 2.23× faster |
| log10 | 1,024 elements | 5,307.5 | 2,373.5 | 2.24× faster |
| negative | 3 elements | 251.8 | 112.4 | 2.24× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,500.0 | 2,000.0 | 2.25× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 5,200.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| integer operator.multiply | 3 elements, int64 | 315.3 | 140.0 | 2.25× faster |
| 2D vector unary plus | pre-existing rows | 266.1 | 118.0 | 2.26× faster |
| real | 1,024 elements | 166.0 | 73.5 | 2.26× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,745.0 | 770.0 | 2.27× faster |
| abs | 3 elements | 250.2 | 110.3 | 2.27× faster |
| 3D vector unary plus | pre-existing rows | 267.4 | 117.7 | 2.27× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 1,100.0 | 2.27× faster |
| real | 3 elements | 165.0 | 72.5 | 2.28× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,650.0 | 1,600.0 | 2.28× faster |
| 2D vector negation | pre-existing rows | 256.5 | 112.4 | 2.28× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,900.0 | 1,700.0 | 2.29× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,900.5 | 1,700.0 | 2.29× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,890.0 | 820.0 | 2.30× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,330.0 | 1,010.0 | 2.31× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 19,000.0 | 8,200.0 | 2.32× faster |
| diag | 32 elements | 963.5 | 414.5 | 2.32× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,920.1 | 825.0 | 2.33× faster |
| 3D vector negation | pre-existing rows | 264.2 | 113.4 | 2.33× faster |
| sort | 3 elements, non-monotonic | 561.0 | 240.5 | 2.33× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 900.0 | 2.33× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,100.0 | 900.0 | 2.33× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,800.0 | 1,200.0 | 2.33× faster |
| arccos | 1,024 elements | 4,344.1 | 1,850.5 | 2.35× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,150.0 | 2.35× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.5 | 1,150.0 | 2.35× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,700.0 | 2,000.0 | 2.35× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,340.0 | 995.0 | 2.35× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 4,000.0 | 1,700.0 | 2.35× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 4,000.0 | 1,700.0 | 2.35× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,400.0 | 2.36× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,455.0 | 1,035.0 | 2.37× faster |
| vstack | 1,024 elements | 1,713.0 | 721.0 | 2.38× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,400.0 | 5,200.0 | 2.38× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,150.0 | 900.0 | 2.39× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,200.0 | 5,100.0 | 2.39× faster |
| searchsorted | 1,024 elements | 9,188.1 | 3,840.5 | 2.39× faster |
| repeat | 1,024 elements | 1,867.5 | 780.5 | 2.39× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,500.5 | 2.40× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,200.0 | 500.0 | 2.40× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,200.0 | 500.0 | 2.40× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,500.0 | 5,200.0 | 2.40× faster |
| diag | 3 elements | 743.0 | 308.5 | 2.41× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,050.5 | 5,000.0 | 2.41× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,880.0 | 780.0 | 2.41× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,100.0 | 5,000.0 | 2.42× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,600.0 | 1,900.0 | 2.42× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,600.0 | 1,900.0 | 2.42× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,510.0 | 1,030.0 | 2.44× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,550.5 | 5,150.0 | 2.44× faster |
| full | 1,024 elements | 745.0 | 305.5 | 2.44× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,100.0 | 6,600.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 900.5 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| Array method: min | 1,024 elements | 506.7 | 206.9 | 2.45× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,100.0 | 2.45× faster |
| nonzero | 3 elements | 415.5 | 169.0 | 2.46× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,300.0 | 5,000.0 | 2.46× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,500.0 | 2.47× faster |
| iscomplex | 3 elements | 408.5 | 165.5 | 2.47× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,600.0 | 5,100.0 | 2.47× faster |
| eye | 32 × 32 | 1,012.5 | 408.5 | 2.48× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,200.0 | 2,900.0 | 2.48× faster |
| result type | 1,024 elements | 176.8 | 71.2 | 2.48× faster |
| column stack | 3 elements | 1,131.0 | 455.0 | 2.49× faster |
| vstack | 3 elements | 1,274.5 | 512.5 | 2.49× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 2,065.0 | 830.0 | 2.49× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,070.0 | 830.0 | 2.49× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,420.0 | 970.0 | 2.49× faster |
| where(condition): 2d | 512 × 2 | 4,120.0 | 1,650.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 999.9 | 400.0 | 2.50× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,500.0 | 999.9 | 2.50× faster |
| eye | 2 × 2 | 751.5 | 300.0 | 2.50× faster |
| full like | 1,024 elements | 895.0 | 356.5 | 2.51× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 423.8 | 168.3 | 2.52× faster |
| variable-count repeat | 512 elements, int64, reversed | 10,600.0 | 4,200.0 | 2.52× faster |
| Array method: max | 1,024 elements | 502.8 | 199.2 | 2.52× faster |
| outer | 1,024 elements | 6,488.0 | 2,565.0 | 2.53× faster |
| variable-count repeat | 512 elements, float64, reversed | 10,650.0 | 4,200.0 | 2.54× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,100.0 | 2,400.0 | 2.54× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,300.0 | 6,400.0 | 2.55× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,200.0 | 4,000.0 | 2.55× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,900.0 | 2,700.0 | 2.56× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,150.0 | 2,400.0 | 2.56× faster |
| round.decimals | 3 elements | 1,576.0 | 613.0 | 2.57× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,300.0 | 4,000.0 | 2.58× faster |
| conjugate | 1,024 elements | 662.0 | 256.5 | 2.58× faster |
| around.decimals | 3 elements | 1,577.5 | 610.0 | 2.59× faster |
| cos | 1,024 elements | 4,376.1 | 1,691.9 | 2.59× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 850.0 | 2.59× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,995.1 | 770.0 | 2.59× faster |
| random.rand | 3 elements | 431.0 | 166.0 | 2.60× faster |
| bool | scalar 1,024 | 187.0 | 72.0 | 2.60× faster |
| bool | scalar 3 | 186.0 | 71.5 | 2.60× faster |
| result type | 3 elements | 186.4 | 71.5 | 2.61× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,000.0 | 2,300.0 | 2.61× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,000.5 | 2,300.0 | 2.61× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,350.0 | 900.0 | 2.61× faster |
| shape | 1,024 elements | 183.0 | 70.0 | 2.61× faster |
| diff | 1,024 elements | 1,665.5 | 636.5 | 2.62× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| shape | 3 elements | 182.5 | 69.5 | 2.63× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,650.0 | 1,000.0 | 2.65× faster |
| broadcast shapes | 3 elements | 911.0 | 343.0 | 2.66× faster |
| sinh | 1,024 elements | 6,478.0 | 2,434.0 | 2.66× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 300.0 | 112.5 | 2.67× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,150.0 | 800.0 | 2.69× faster |
| Array method: prod | 3 elements | 433.5 | 161.0 | 2.69× faster |
| sin | 1,024 elements | 3,974.9 | 1,474.1 | 2.70× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| stack | 1,024 elements | 1,822.5 | 674.5 | 2.70× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,300.0 | 850.0 | 2.71× faster |
| broadcast shapes | 1,024 elements | 916.0 | 337.5 | 2.71× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| positive | 1,024 elements | 632.3 | 232.9 | 2.71× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.5 | 700.0 | 2.71× faster |
| ones | 1,024 elements | 872.9 | 320.5 | 2.72× faster |
| array equiv | 1,024 elements | 1,322.5 | 483.0 | 2.74× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,600.0 | 2,400.0 | 2.75× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,345.0 | 850.0 | 2.76× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,235.1 | 810.0 | 2.76× faster |
| arctan2 | 1,024 elements | 8,419.3 | 3,045.9 | 2.76× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.5 | 650.0 | 2.77× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,250.0 | 5,500.0 | 2.77× faster |
| divmod | 3 elements | 620.5 | 223.3 | 2.78× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,600.5 | 5,600.0 | 2.79× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,950.5 | 700.0 | 2.79× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,050.0 | 5,400.0 | 2.79× faster |
| nonzero | 1,024 elements | 2,305.5 | 825.0 | 2.79× faster |
| stack | 3 elements | 1,338.3 | 478.4 | 2.80× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,400.0 | 5,500.0 | 2.80× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,400.0 | 5,500.0 | 2.80× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,000.0 | 2,500.0 | 2.80× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,355.0 | 840.0 | 2.80× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,600.0 | 2,350.5 | 2.81× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,750.0 | 2,400.0 | 2.81× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,200.0 | 5,400.0 | 2.81× faster |
| array equal | 1,024 elements | 1,123.5 | 398.5 | 2.82× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 14,950.0 | 5,300.0 | 2.82× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,950.0 | 1,400.0 | 2.82× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 850.0 | 2.82× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,300.0 | 5,400.0 | 2.83× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,100.0 | 2,500.0 | 2.84× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,250.0 | 2,200.0 | 2.84× faster |
| squared distance | 1,024 elements | 1,312.5 | 460.4 | 2.85× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,000.0 | 1,400.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,000.0 | 700.0 | 2.86× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,230.0 | 780.0 | 2.86× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,300.0 | 2,200.0 | 2.86× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,300.0 | 2,200.0 | 2.86× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,300.0 | 2,200.0 | 2.86× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,600.0 | 2,300.0 | 2.87× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,600.0 | 2,300.0 | 2.87× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,650.0 | 2,300.0 | 2.89× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,650.0 | 2,300.0 | 2.89× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,800.0 | 2,350.0 | 2.89× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,700.0 | 2,300.0 | 2.91× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,700.0 | 2,300.0 | 2.91× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 3,060.0 | 1,050.0 | 2.91× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,000.0 | 2,400.0 | 2.92× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,000.0 | 2,400.0 | 2.92× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 29,015.1 | 9,940.0 | 2.92× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 650.5 | 2.92× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,900.0 | 650.0 | 2.92× faster |
| count nonzero | 3 elements | 224.0 | 76.5 | 2.93× faster |
| random.randint | 1,024 elements | 8,821.5 | 3,006.0 | 2.93× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,750.5 | 2,300.0 | 2.94× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,430.1 | 9,340.0 | 2.94× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,050.5 | 2,400.0 | 2.94× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,350.5 | 800.0 | 2.94× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,500.0 | 850.0 | 2.94× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 2,005.0 | 680.0 | 2.95× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,800.0 | 2,300.0 | 2.96× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,800.0 | 2,300.0 | 2.96× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,800.0 | 2,300.0 | 2.96× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,100.0 | 2,400.0 | 2.96× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,100.0 | 2,400.0 | 2.96× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,100.0 | 2,400.0 | 2.96× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,400.0 | 2,500.0 | 2.96× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,400.0 | 2,500.0 | 2.96× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,400.6 | 2,500.0 | 2.96× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,000.0 | 1,350.0 | 2.96× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,865.1 | 9,365.0 | 2.98× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,965.1 | 660.0 | 2.98× faster |
| intp | scalar 1,024 | 212.5 | 71.0 | 2.99× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,950.0 | 650.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 800.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,400.0 | 800.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 800.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,300.0 | 2,100.0 | 3.00× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,300.0 | 2,100.0 | 3.00× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,200.0 | 2,400.0 | 3.00× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,600.0 | 2,200.0 | 3.00× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,500.0 | 2,500.0 | 3.00× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,500.0 | 2,500.0 | 3.00× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,300.5 | 2,100.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,800.5 | 600.0 | 3.00× faster |
| nanmin | 1,024 elements, finite/NaN | 1,803.0 | 600.0 | 3.01× faster |
| isneginf | 1,024 elements | 1,184.5 | 394.0 | 3.01× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,100.0 | 2,350.0 | 3.02× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,300.0 | 760.0 | 3.03× faster |
| mean function: out | 512 × 4 × 3, float64 | 28,215.1 | 9,320.0 | 3.03× faster |
| int64 | scalar 3 | 214.0 | 70.5 | 3.04× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,350.0 | 3.04× faster |
| intp | scalar 3 | 216.0 | 71.0 | 3.04× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,000.0 | 2,300.0 | 3.04× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,350.0 | 1,100.0 | 3.05× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,700.0 | 2,200.0 | 3.05× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,400.0 | 2,100.0 | 3.05× faster |
| int64 | scalar 1,024 | 215.0 | 70.5 | 3.05× faster |
| flatnonzero | 1,024 elements | 2,679.0 | 878.0 | 3.05× faster |
| nanmax | 1,024 elements, finite/NaN | 1,825.5 | 597.5 | 3.06× faster |
| array equiv | 3 elements | 1,034.0 | 338.0 | 3.06× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,050.0 | 2,300.0 | 3.07× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,400.0 | 3.07× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 650.5 | 3.07× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,400.0 | 2,400.0 | 3.08× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,100.0 | 2,300.0 | 3.09× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D vector addition | indexed row, tuple as left operand | 554.7 | 179.3 | 3.09× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 1,000.0 | 3.10× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,600.0 | 2,450.0 | 3.10× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 3,115.0 | 1,000.0 | 3.12× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,500.0 | 2,400.0 | 3.12× faster |
| identity | 32 × 32 | 1,380.5 | 441.5 | 3.13× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,200.0 | 2,300.0 | 3.13× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,200.0 | 2,300.0 | 3.13× faster |
| diff | 3 elements | 1,373.0 | 437.5 | 3.14× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,400.0 | 1,400.0 | 3.14× faster |
| ix  | 3 elements | 1,705.2 | 541.9 | 3.15× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,920.0 | 610.0 | 3.15× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,300.0 | 3.15× faster |
| ix  | 1,024 elements | 1,715.6 | 542.6 | 3.16× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| meshgrid | two 32-element vectors | 7,952.1 | 2,510.0 | 3.17× faster |
| all | 1,024 elements | 1,406.8 | 439.9 | 3.20× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 537.1 | 167.2 | 3.21× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,900.0 | 900.0 | 3.22× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 650.0 | 3.23× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,300.0 | 3.23× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,300.0 | 3.23× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,100.0 | 650.0 | 3.23× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 545.6 | 168.6 | 3.24× faster |
| reshape | 1,024 elements | 509.5 | 157.0 | 3.25× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 800.0 | 3.25× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,150.0 | 2,200.0 | 3.25× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,950.0 | 600.0 | 3.25× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,950.0 | 600.0 | 3.25× faster |
| 3D vector addition | indexed row, tuple as left operand | 570.5 | 175.1 | 3.26× faster |
| linspace: dtype=float64 | 512 samples | 3,440.0 | 1,050.0 | 3.28× faster |
| ravel multi index | 3 elements | 651.5 | 197.5 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 999.9 | 3.30× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 557.0 | 168.6 | 3.30× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 1,300.0 | 3.31× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,650.0 | 1,100.0 | 3.32× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| reshape | 3 elements | 526.5 | 157.5 | 3.34× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,350.0 | 1,000.0 | 3.35× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,350.0 | 1,000.0 | 3.35× faster |
| ones like | 1,024 elements | 1,067.0 | 318.5 | 3.35× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,810.0 | 540.0 | 3.35× faster |
| 2D vector addition | indexed row, tuple as right operand | 561.5 | 167.5 | 3.35× faster |
| degrees | 1,024 elements | 1,209.2 | 360.4 | 3.36× faster |
| broadcast arrays | 3 elements | 908.0 | 270.5 | 3.36× faster |
| where | 1,024 elements | 1,112.3 | 330.9 | 3.36× faster |
| trace | 32 × 32 | 759.0 | 225.5 | 3.37× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 573.2 | 170.0 | 3.37× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,765.1 | 820.0 | 3.37× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,480.0 | 730.0 | 3.40× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,605.1 | 4,000.1 | 3.40× faster |
| flatnonzero | 3 elements | 745.0 | 219.0 | 3.40× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 574.8 | 168.8 | 3.41× faster |
| rad2deg | 1,024 elements | 1,260.7 | 369.6 | 3.41× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 579.2 | 169.6 | 3.42× faster |
| matmul | 3 elements | 488.6 | 142.9 | 3.42× faster |
| fliplr | 1,024 elements | 277.0 | 81.0 | 3.42× faster |
| trace | 1 × 3 | 742.5 | 217.0 | 3.42× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 1,050.0 | 3.43× faster |
| fliplr | 3 elements | 279.5 | 81.5 | 3.43× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 571.9 | 166.1 | 3.44× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 899.9 | 3.44× faster |
| hstack | 1,024 elements | 1,361.7 | 395.2 | 3.45× faster |
| linspace: dtype=int64 | 512 samples | 4,160.0 | 1,200.0 | 3.47× faster |
| Array method: sum | 1,024 elements | 585.6 | 168.7 | 3.47× faster |
| where | 3 elements | 549.2 | 158.1 | 3.47× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 576.3 | 165.9 | 3.47× faster |
| Array method: any | 3 elements | 709.5 | 203.5 | 3.49× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 570.7 | 163.5 | 3.49× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 465.1 | 133.1 | 3.49× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,100.0 | 600.0 | 3.50× faster |
| identity | 2 × 2 | 1,121.0 | 318.5 | 3.52× faster |
| radians | 1,024 elements | 1,205.5 | 342.5 | 3.52× faster |
| broadcast arrays | 1,024 elements | 915.5 | 260.0 | 3.52× faster |
| broadcast to | 3 elements | 1,640.5 | 464.0 | 3.54× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,390.0 | 955.0 | 3.55× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,200.0 | 900.0 | 3.56× faster |
| linspace | 1,024 elements | 3,263.8 | 917.4 | 3.56× faster |
| argmax | 1,024 elements | 1,082.0 | 303.5 | 3.57× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 477.7 | 133.6 | 3.58× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,150.0 | 600.0 | 3.58× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 581.0 | 162.0 | 3.59× faster |
| frombuffer.offset | 1,024 elements | 425.0 | 118.5 | 3.59× faster |
| 3D vector addition | indexed row, tuple as right operand | 600.3 | 166.9 | 3.60× faster |
| full like | 3 elements | 613.5 | 170.5 | 3.60× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D vector subtraction | existing row, tuple as left operand | 480.9 | 133.5 | 3.60× faster |
| integer divide | 3 elements, int64 | 548.4 | 152.2 | 3.60× faster |
| broadcast to | 1,024 elements | 1,638.5 | 454.5 | 3.61× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,930.0 | 810.0 | 3.62× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 605.7 | 167.2 | 3.62× faster |
| frombuffer.offset | 3 elements | 424.5 | 117.0 | 3.63× faster |
| distance | 1,024 elements | 1,881.7 | 515.9 | 3.65× faster |
| 3D vector subtraction | existing row, tuple as left operand | 489.9 | 134.1 | 3.65× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 481.2 | 131.6 | 3.66× faster |
| 2D vector subtraction | existing row, tuple as right operand | 479.5 | 130.9 | 3.66× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 491.2 | 133.9 | 3.67× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 471.8 | 128.5 | 3.67× faster |
| zeros like: dtype=bool | 512 elements | 885.0 | 240.0 | 3.69× faster |
| integer true divide | 3 elements, int64 | 561.0 | 152.0 | 3.69× faster |
| 3D vector addition | existing row, tuple as left operand | 496.1 | 134.2 | 3.70× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,365.0 | 910.0 | 3.70× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D vector addition | existing row, tuple as right operand | 484.2 | 130.6 | 3.71× faster |
| deg2rad | 1,024 elements | 1,266.7 | 341.4 | 3.71× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,510.1 | 3,370.0 | 3.71× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 1,050.5 | 3.71× faster |
| 2D vector addition | existing row, tuple as left operand | 498.3 | 134.2 | 3.71× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,600.0 | 700.0 | 3.71× faster |
| expand dims | 1,024 elements | 1,183.0 | 318.5 | 3.71× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 496.4 | 133.5 | 3.72× faster |
| meshgrid | two 3-element vectors | 7,303.1 | 1,948.0 | 3.75× faster |
| 3D vector subtraction | existing row, tuple as right operand | 493.0 | 131.3 | 3.75× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 488.0 | 129.6 | 3.77× faster |
| expand dims | 3 elements | 1,194.0 | 317.0 | 3.77× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 630.7 | 167.4 | 3.77× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 498.1 | 132.2 | 3.77× faster |
| integer operator.true divide | 3 elements, int64 | 573.0 | 151.6 | 3.78× faster |
| 3D vector addition | existing row, tuple as right operand | 504.1 | 132.1 | 3.82× faster |
| linspace: dtype=bool | 512 samples | 3,780.0 | 990.0 | 3.82× faster |
| take | 3 elements | 678.5 | 177.5 | 3.82× faster |
| Array method: sum | 3 elements | 419.4 | 109.5 | 3.83× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,415.0 | 625.0 | 3.86× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,100.0 | 800.0 | 3.88× faster |
| linspace: retstep=True | 512 samples | 3,380.0 | 870.0 | 3.89× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| isposinf | 1,024 elements | 1,505.5 | 387.0 | 3.89× faster |
| around | 1,024 elements | 926.0 | 238.0 | 3.89× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 1,000.0 | 3.90× faster |
| full | 3 elements | 471.0 | 120.0 | 3.92× faster |
| Array method: min | 3 elements | 409.6 | 104.1 | 3.93× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,150.0 | 800.0 | 3.94× faster |
| Array method: max | 3 elements | 419.8 | 106.1 | 3.96× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 950.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| coplanar | 1,024 points | 722,039.8 | 180,281.9 | 4.01× faster |
| array equal | 3 elements | 1,070.5 | 267.0 | 4.01× faster |
| round | 1,024 elements | 872.1 | 216.9 | 4.02× faster |
| zeros like: dtype=bool | 8 elements | 850.0 | 210.0 | 4.05× faster |
| zeros like: dtype=int | 512 elements | 1,020.0 | 250.0 | 4.08× faster |
| repeat | 3 elements | 643.0 | 157.0 | 4.10× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| zeros like: dtype=float | 8 elements | 830.0 | 200.0 | 4.15× faster |
| integer operator.matmul | 3 elements, int64 | 516.5 | 124.4 | 4.15× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| matmul | 1,024 elements | 961.1 | 230.3 | 4.17× faster |
| zeros like: dtype=int | 8 elements | 840.0 | 200.0 | 4.20× faster |
| zeros like: dtype=float | 512 elements | 1,010.0 | 240.0 | 4.21× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,805.0 | 665.0 | 4.22× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 900.0 | 4.22× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 26,390.2 | 6,240.0 | 4.23× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 850.0 | 4.24× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,550.0 | 600.0 | 4.25× faster |
| cumsum | 1,024 elements | 4,485.5 | 1,047.5 | 4.28× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,610.1 | 6,615.1 | 4.32× faster |
| Array method: any | 1,024 elements | 878.0 | 202.5 | 4.34× faster |
| interp.unordered | 3 elements | 592.0 | 135.5 | 4.37× faster |
| array | 1,024 elements | 18,526.1 | 4,211.3 | 4.40× faster |
| linspace: endpoint=False | 512 samples | 3,180.0 | 720.0 | 4.42× faster |
| interp | 3 elements | 587.5 | 133.0 | 4.42× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| ones | 3 elements | 631.3 | 142.1 | 4.44× faster |
| argwhere | 1,024 elements | 3,557.9 | 799.7 | 4.45× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,250.5 | 500.0 | 4.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,100.5 | 900.0 | 4.56× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| operator.matmul | 3 elements | 439.0 | 95.5 | 4.60× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 26,020.1 | 5,640.0 | 4.61× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,200.0 | 900.0 | 4.67× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,200.0 | 900.0 | 4.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,200.0 | 900.0 | 4.67× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,750.0 | 800.0 | 4.69× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,810.0 | 595.0 | 4.72× faster |
| operator.matmul | 1,024 elements | 873.0 | 184.0 | 4.74× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,800.0 | 800.0 | 4.75× faster |
| ptp | 1,024 elements | 1,641.5 | 340.5 | 4.82× faster |
| hstack | 3 elements | 935.1 | 192.0 | 4.87× faster |
| sum method: out | 512 × 4 × 3, float64 | 27,355.2 | 5,540.0 | 4.94× faster |
| clip | 1,024 elements | 1,789.4 | 360.0 | 4.97× faster |
| 2D vector dot product | pre-existing rows | 374.8 | 75.0 | 5.00× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 28,095.2 | 5,580.0 | 5.03× faster |
| sum function: out | 512 × 4 × 3, float64 | 27,945.1 | 5,500.0 | 5.08× faster |
| dot | 3 elements | 371.2 | 72.1 | 5.15× faster |
| argsort | 3 elements, non-monotonic | 926.5 | 179.5 | 5.16× faster |
| squared length | 1,024 elements | 842.6 | 163.1 | 5.17× faster |
| dot | 1,024 elements | 811.6 | 156.2 | 5.20× faster |
| zeros like | 1,024 elements | 1,011.3 | 194.5 | 5.20× faster |
| 2D vector cross product | pre-existing rows | 400.6 | 76.7 | 5.22× faster |
| inner | 1,024 elements | 927.5 | 177.5 | 5.23× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,100.0 | 210.0 | 5.24× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,455.1 | 1,980.0 | 5.28× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,750.0 | 2,020.0 | 5.32× faster |
| 3D vector dot product | pre-existing rows | 385.2 | 72.1 | 5.34× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,770.0 | 2,015.0 | 5.34× faster |
| inner | 3 elements | 489.0 | 91.0 | 5.37× faster |
| Array method: mean | 1,024 elements | 1,592.5 | 289.0 | 5.51× faster |
| ravel multi index | 1,024 elements | 3,806.5 | 685.0 | 5.56× faster |
| std | 1,024 elements | 6,098.0 | 1,094.5 | 5.57× faster |
| unique: return index | 8 elements | 2,950.0 | 520.0 | 5.67× faster |
| random.uniform | 3 elements | 1,166.0 | 202.5 | 5.76× faster |
| indices | 2 × 2 | 1,684.0 | 292.0 | 5.77× faster |
| diagflat | 32 elements | 2,655.5 | 456.5 | 5.82× faster |
| around | 3 elements | 733.0 | 126.0 | 5.82× faster |
| squared length | 3 elements | 409.0 | 70.0 | 5.84× faster |
| outer | 3 elements | 1,134.0 | 194.0 | 5.85× faster |
| 2D vector squared length | pre-existing rows | 406.2 | 69.4 | 5.85× faster |
| Array method: all | 3 elements | 683.1 | 116.2 | 5.88× faster |
| isclose | 1,024 elements | 10,535.6 | 1,775.5 | 5.93× faster |
| searchsorted | 3 elements | 668.0 | 111.0 | 6.02× faster |
| amin | 1,024 elements | 1,119.6 | 185.2 | 6.05× faster |
| zeros like | 3 elements | 732.2 | 120.7 | 6.07× faster |
| round | 3 elements | 698.6 | 114.6 | 6.10× faster |
| 3D vector squared length | pre-existing rows | 428.5 | 70.2 | 6.10× faster |
| linspace: dtype=int64 | 8 samples | 3,495.0 | 570.0 | 6.13× faster |
| Array method: mean | 3 elements | 1,391.0 | 226.0 | 6.15× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,115.0 | 180.0 | 6.19× faster |
| ones like | 3 elements | 782.5 | 126.0 | 6.21× faster |
| isneginf | 3 elements | 820.5 | 132.0 | 6.22× faster |
| amax | 1,024 elements | 1,101.0 | 176.6 | 6.23× faster |
| argmin | 1,024 elements | 1,078.0 | 171.0 | 6.30× faster |
| tile | 1,024 elements | 2,296.5 | 358.5 | 6.41× faster |
| diagflat | 3 elements | 2,337.5 | 359.5 | 6.50× faster |
| fabs | 1,024 elements | 2,175.0 | 333.5 | 6.52× faster |
| linspace: dtype=float64 | 8 samples | 3,025.1 | 460.0 | 6.58× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,320.0 | 200.0 | 6.60× faster |
| linspace: dtype=bool | 8 samples | 3,250.0 | 475.0 | 6.84× faster |
| linspace: retstep=True | 8 samples | 2,930.0 | 410.0 | 7.15× faster |
| cumsum | 3 elements | 1,014.0 | 141.5 | 7.17× faster |
| allclose | 1,024 elements | 11,846.6 | 1,639.5 | 7.23× faster |
| linspace: endpoint=False | 8 samples | 2,750.0 | 380.0 | 7.24× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,425.0 | 190.0 | 7.50× faster |
| argmin | 3 elements | 803.5 | 107.0 | 7.51× faster |
| sum | 1,024 elements | 1,150.7 | 151.3 | 7.61× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,250.0 | 800.0 | 7.81× faster |
| isposinf | 3 elements | 1,029.0 | 129.0 | 7.98× faster |
| interp.unordered | 1,024 elements | 43,246.8 | 5,297.0 | 8.16× faster |
| interp.periodic | 3 elements | 5,805.5 | 695.5 | 8.35× faster |
| ptp | 3 elements | 1,381.5 | 165.0 | 8.37× faster |
| nansum | 1,024 elements, finite/NaN | 4,442.5 | 530.5 | 8.37× faster |
| cross | 1,024 × 3 | 16,294.1 | 1,942.3 | 8.39× faster |
| any | 3 elements | 1,202.0 | 140.0 | 8.59× faster |
| roll | 1,024 elements | 4,547.5 | 511.0 | 8.90× faster |
| 2D vector squared distance | pre-existing rows | 656.6 | 73.3 | 8.96× faster |
| 3D vector squared distance | pre-existing rows | 662.5 | 73.4 | 9.03× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 7,250.0 | 799.9 | 9.06× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,350.0 | 700.0 | 9.07× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,400.0 | 700.0 | 9.14× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,665.1 | 945.0 | 9.17× faster |
| squared distance | 3 elements | 699.3 | 75.8 | 9.23× faster |
| prod | 3 elements | 963.0 | 102.5 | 9.40× faster |
| unique: axis=0, return index | 512 × 2 | 140,770.7 | 14,860.1 | 9.47× faster |
| unique: axis=0, return counts | 512 × 2 | 136,370.7 | 14,195.0 | 9.61× faster |
| mean | 1,024 elements | 1,933.5 | 199.0 | 9.72× faster |
| 3D vector length (norm) | pre-existing rows | 771.3 | 79.2 | 9.74× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 148,435.7 | 15,200.0 | 9.77× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,450.0 | 250.0 | 9.80× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,450.0 | 250.0 | 9.80× faster |
| 2D vector length (norm) | pre-existing rows | 771.5 | 78.6 | 9.82× faster |
| linalg.norm | 3 elements | 768.3 | 78.0 | 9.85× faster |
| 3D vector distance | pre-existing rows | 1,080.1 | 109.1 | 9.90× faster |
| unique with inverse indices | 8 elements, float64, reversed | 7,000.0 | 700.0 | 10.00× faster |
| distance | 3 elements | 1,099.7 | 108.9 | 10.10× faster |
| argwhere | 3 elements | 1,610.0 | 158.6 | 10.15× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,750.0 | 170.0 | 10.29× faster |
| 2D vector distance | pre-existing rows | 1,085.6 | 104.1 | 10.43× faster |
| 3D vector normalization | pre-existing rows | 1,234.8 | 118.0 | 10.46× faster |
| argmax | 3 elements | 1,114.0 | 105.5 | 10.56× faster |
| clip | 3 elements | 1,397.5 | 130.9 | 10.68× faster |
| 2D vector normalization | pre-existing rows | 1,244.1 | 116.2 | 10.71× faster |
| amax | 3 elements | 945.0 | 88.0 | 10.74× faster |
| determinant | 3 × 3 | 1,517.2 | 141.2 | 10.75× faster |
| normalize | 3 elements | 1,209.0 | 112.0 | 10.79× faster |
| amin | 3 elements | 937.7 | 86.6 | 10.83× faster |
| unique: return counts | 8 elements | 5,370.1 | 480.0 | 11.19× faster |
| sum | 3 elements | 991.5 | 88.6 | 11.19× faster |
| random.randint | 3 elements | 2,751.5 | 243.5 | 11.30× faster |
| linspace | 3 elements | 2,600.1 | 225.5 | 11.53× faster |
| linalg.det | 3 × 3 | 1,562.8 | 134.9 | 11.58× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,110.0 | 180.0 | 11.72× faster |
| all | 3 elements | 1,151.9 | 92.7 | 12.43× faster |
| mean | 3 elements | 1,677.5 | 134.5 | 12.47× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,995.1 | 720.1 | 12.49× faster |
| any | 1,024 elements | 1,757.5 | 140.0 | 12.55× faster |
| linspace: array endpoints, axis=1 | 8 samples | 8,135.1 | 620.0 | 13.12× faster |
| roll | 3 elements | 4,280.5 | 320.5 | 13.36× faster |
| tile | 3 elements | 1,989.5 | 148.5 | 13.40× faster |
| nansum | 3 elements, finite/NaN | 2,421.5 | 169.0 | 14.33× faster |
| nanmax | 3 elements, finite/NaN | 1,663.0 | 93.0 | 17.88× faster |
| nanmin | 3 elements, finite/NaN | 1,701.0 | 92.5 | 18.39× faster |
| unique: axis=0, return index | 8 × 2 | 16,600.1 | 680.0 | 24.41× faster |
| unique | 3 elements | 6,200.0 | 253.0 | 24.51× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 22,615.1 | 890.0 | 25.41× faster |
| unique: axis=0, return counts | 8 × 2 | 19,605.1 | 730.0 | 26.86× faster |
| coplanar | 4 points | 13,800.1 | 500.0 | 27.60× faster |
| std | 3 elements | 5,231.5 | 167.0 | 31.33× faster |
| isclose | 3 elements | 8,398.6 | 258.5 | 32.49× faster |
| allclose | 3 elements | 9,589.1 | 145.0 | 66.13× faster |
| 3D vector cross product | pre-existing rows | 11,249.1 | 114.5 | 98.25× faster |
| cross | 3 elements | 11,952.1 | 120.2 | 99.44× faster |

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

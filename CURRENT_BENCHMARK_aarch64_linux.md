# nvarray full benchmark (aarch64, linux)

**2026-12-07 13:09 MST** · **3410 benchmark measurements** · **1705 NumPy comparisons**

nvarray faster than NumPy: **1699/1705**
Median nvarray vs NumPy: **2.15× faster** · Average nvarray vs NumPy: **2.98× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| asarray **NumPy wins** | 1,024 elements | 70.5 | 78.0 | 1.11× slower |
| asarray **NumPy wins** | 3 elements | 67.0 | 72.0 | 1.07× slower |
| Array method: tolist.rows **NumPy wins** | 1,024 × 3 float64 | 86,918.5 | 89,075.0 | 1.02× slower |
| Array method: tolist **NumPy wins** | 3 elements | 129.0 | 130.6 | 1.01× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 72.0 | 72.5 | 1.01× slower |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 500.0 | 500.0 | same speed |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 73,203.0 | 70,161.5 | 1.04× faster |
| Array method: tolist | 1,024 elements | 16,413.0 | 15,553.5 | 1.06× faster |
| Array method: tobytes | 1,024 elements | 212.4 | 198.4 | 1.07× faster |
| ascontiguousarray | 1,024 elements | 79.5 | 74.0 | 1.07× faster |
| zeros | 3 elements | 129.7 | 120.5 | 1.08× faster |
| Array method: reshape | 3 elements | 175.3 | 162.2 | 1.08× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 71,539.5 | 65,990.0 | 1.08× faster |
| empty | 1,024 elements | 152.0 | 139.9 | 1.09× faster |
| power | 1,024 elements | 6,823.8 | 6,265.5 | 1.09× faster |
| Array method: reshape | 1,024 elements | 176.9 | 162.2 | 1.09× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,289.4 | 1,181.8 | 1.09× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,394.5 | 1,277.7 | 1.09× faster |
| Array method: tolist.rows | 3 × 3 float64 | 231.0 | 211.5 | 1.09× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,100.0 | 1,000.0 | 1.10× faster |
| zeros | 1,024 elements | 207.9 | 187.7 | 1.11× faster |
| Array method: transpose | 1,024 elements | 190.0 | 169.5 | 1.12× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 59,304.5 | 52,895.0 | 1.12× faster |
| empty | 3 elements | 130.9 | 115.9 | 1.13× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 149.5 | 132.0 | 1.13× faster |
| true divide | 1,024 elements | 475.2 | 418.2 | 1.14× faster |
| Array method: tobytes | 3 elements | 96.3 | 84.6 | 1.14× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 600.0 | 1.17× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 600.0 | 1.17× faster |
| pow | 1,024 elements | 6,970.9 | 5,969.7 | 1.17× faster |
| nvarray | 1,024 elements | 203.5 | 173.9 | 1.17× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,500.0 | 4,650.0 | 1.18× faster |
| divide | 1,024 elements | 474.8 | 393.7 | 1.21× faster |
| transpose | 16 × 64 | 311.0 | 256.0 | 1.21× faster |
| sin out | 512 elements | 2,360.0 | 1,940.0 | 1.22× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,955.0 | 11,470.0 | 1.22× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,925.0 | 11,410.0 | 1.22× faster |
| transpose | 1 × 3 | 312.0 | 255.0 | 1.22× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 14,135.0 | 11,420.0 | 1.24× faster |
| integer power | 1,024 elements, int64 | 1,499.6 | 1,209.4 | 1.24× faster |
| unique: return counts | 512 elements | 7,540.0 | 6,050.0 | 1.25× faster |
| Array method: transpose | 3 elements | 196.0 | 157.0 | 1.25× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| in-place power | 3 elements | 500.0 | 400.0 | 1.25× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 10,200.0 | 8,100.0 | 1.26× faster |
| Array method: prod | 1,024 elements | 1,693.0 | 1,340.5 | 1.26× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,900.0 | 1.26× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 27,035.0 | 21,370.0 | 1.27× faster |
| multiply | 1,024 elements | 428.2 | 338.0 | 1.27× faster |
| sign | 1,024 elements | 708.6 | 559.3 | 1.27× faster |
| Array method: ravel | 1,024 elements | 114.1 | 89.7 | 1.27× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,800.0 | 2,200.0 | 1.27× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,400.0 | 1,100.0 | 1.27× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,800.0 | 1.28× faster |
| abs | 1,024 elements | 411.2 | 321.1 | 1.28× faster |
| sqrt | 1,024 elements | 609.0 | 475.0 | 1.28× faster |
| in-place power | 1,024 elements | 900.0 | 700.0 | 1.29× faster |
| 2D multiply with masked broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 7,100.0 | 5,500.0 | 1.29× faster |
| operator.floordiv | 1,024 elements | 1,305.7 | 1,009.0 | 1.29× faster |
| unique: return index | 512 elements | 9,020.0 | 6,965.0 | 1.30× faster |
| absolute | 1,024 elements | 396.1 | 305.2 | 1.30× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 10,000.0 | 7,700.0 | 1.30× faster |
| integer pow | 1,024 elements, int64 | 1,572.5 | 1,210.0 | 1.30× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,300.0 | 1,000.0 | 1.30× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,350.0 | 1,800.0 | 1.31× faster |
| arange | 1,024 elements | 630.5 | 481.7 | 1.31× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 27,965.0 | 21,350.0 | 1.31× faster |
| integer operator.power | 1,024 elements, int64 | 1,504.3 | 1,146.2 | 1.31× faster |
| interp | 1,024 elements | 3,368.0 | 2,561.0 | 1.32× faster |
| random.rand | 1,024 elements | 3,951.5 | 3,004.5 | 1.32× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,900.0 | 2,200.0 | 1.32× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,310.0 | 990.0 | 1.32× faster |
| 2D power with masked broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,250.0 | 10,000.0 | 1.32× faster |
| integer floor divide | 1,024 elements, int64 | 1,258.0 | 949.2 | 1.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 800.0 | 600.0 | 1.33× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 800.0 | 600.0 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 800.0 | 600.0 | 1.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 800.0 | 599.9 | 1.33× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,345.9 | 1,007.5 | 1.34× faster |
| negative | 1,024 elements | 379.3 | 283.5 | 1.34× faster |
| 2D logical xor with masked broadcast output | 512 × 3, float64/int64, contiguous | 8,300.0 | 6,200.0 | 1.34× faster |
| 2D logical xor with masked broadcast output | 512 × 3, int64/float64, contiguous | 8,300.0 | 6,200.0 | 1.34× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 28,825.0 | 21,530.0 | 1.34× faster |
| unique | 1,024 elements | 8,294.7 | 6,176.2 | 1.34× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,130.0 | 840.0 | 1.35× faster |
| 2D power with masked broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,000.0 | 10,400.0 | 1.35× faster |
| squeeze | 1 × 16 × 64 | 233.5 | 172.5 | 1.35× faster |
| integer multiply | 1,024 elements, int64 | 619.9 | 457.8 | 1.35× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 950.0 | 700.0 | 1.36× faster |
| determinant | 32 × 32 | 6,411.7 | 4,719.0 | 1.36× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 29,200.0 | 21,485.0 | 1.36× faster |
| atleast 1d | 1,024 elements | 204.0 | 150.0 | 1.36× faster |
| minimum | 1,024 elements | 445.6 | 327.0 | 1.36× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,000.0 | 2,200.0 | 1.36× faster |
| 2D add with masked broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 7,500.0 | 5,500.0 | 1.36× faster |
| integer maximum | 1,024 elements, int64 | 438.8 | 321.6 | 1.36× faster |
| 2D logical and with masked broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,700.0 | 4,900.0 | 1.37× faster |
| integer negative | 1,024 elements, int64 | 408.2 | 298.1 | 1.37× faster |
| 2D power with masked broadcast output | 512 × 3, float64/int64, contiguous | 13,300.0 | 9,700.0 | 1.37× faster |
| 2D power with masked broadcast output | 512 × 3, int64/float64, contiguous | 13,850.0 | 10,100.0 | 1.37× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 550.0 | 400.0 | 1.38× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 550.0 | 400.0 | 1.38× faster |
| in-place mod | 1,024 elements | 2,200.0 | 1,600.0 | 1.38× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 799.9 | 1.38× faster |
| Array method: ravel | 3 elements | 118.2 | 85.9 | 1.38× faster |
| add | 1,024 elements | 461.1 | 333.9 | 1.38× faster |
| 2D power with masked broadcast output | 512 × 3, int64/int64, contiguous | 8,900.0 | 6,400.0 | 1.39× faster |
| where(condition): 1d | 8 elements | 320.0 | 230.0 | 1.39× faster |
| nvarray | 3 elements | 136.5 | 98.1 | 1.39× faster |
| 2D subtract with masked broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 7,100.0 | 5,100.0 | 1.39× faster |
| hypot | 1,024 elements | 4,460.5 | 3,199.4 | 1.39× faster |
| 2D logical xor with masked broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,700.0 | 4,800.0 | 1.40× faster |
| 2D power with masked broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 8,800.0 | 6,300.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 1,000.0 | 1.40× faster |
| count nonzero | 1,024 elements | 506.5 | 361.5 | 1.40× faster |
| subtract | 1,024 elements | 474.2 | 337.0 | 1.41× faster |
| Array method: copy | 1,024 elements | 335.8 | 238.3 | 1.41× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 1,700.0 | 1.41× faster |
| maximum | 1,024 elements | 443.2 | 313.9 | 1.41× faster |
| fromiter | 1,024 elements | 13,735.5 | 9,700.5 | 1.42× faster |
| integer minimum | 1,024 elements, int64 | 440.1 | 310.7 | 1.42× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 850.0 | 600.0 | 1.42× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 850.0 | 600.0 | 1.42× faster |
| isfinite | 1,024 elements | 413.0 | 290.5 | 1.42× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,200.0 | 2,950.0 | 1.42× faster |
| integer operator.multiply | 1,024 elements, int64 | 671.4 | 471.5 | 1.42× faster |
| 2D logical or with masked broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,700.0 | 4,700.0 | 1.43× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,000.0 | 700.0 | 1.43× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,000.0 | 700.0 | 1.43× faster |
| logical xor | 1,024 elements | 857.1 | 599.9 | 1.43× faster |
| integer operator.negative | 1,024 elements, int64 | 405.1 | 283.2 | 1.43× faster |
| 2D add with masked broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 7,100.0 | 4,950.0 | 1.43× faster |
| isnan | 1,024 elements | 406.0 | 283.0 | 1.43× faster |
| bitwise not | 1,024 elements | 444.3 | 308.9 | 1.44× faster |
| linalg.det | 32 × 32 | 6,592.1 | 4,582.0 | 1.44× faster |
| equal | 1,024 elements | 418.6 | 290.6 | 1.44× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,300.0 | 900.0 | 1.44× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,300.0 | 900.0 | 1.44× faster |
| isinf | 1,024 elements | 413.5 | 286.0 | 1.45× faster |
| array split | 1,024 elements | 4,493.0 | 3,104.5 | 1.45× faster |
| integer divmod | 1,024 elements, int64 | 1,925.5 | 1,329.4 | 1.45× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 2,000.0 | 1.45× faster |
| imag | 1,024 elements | 337.0 | 232.0 | 1.45× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 800.0 | 550.0 | 1.45× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 1,100.0 | 1.45× faster |
| sqrt out | 512 elements | 510.0 | 350.0 | 1.46× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,950.0 | 8,200.0 | 1.46× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,500.0 | 2,400.0 | 1.46× faster |
| 2D logical xor with masked broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,100.0 | 6,200.0 | 1.47× faster |
| 2D logical xor with masked broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,100.0 | 6,200.0 | 1.47× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,660.1 | 1,129.8 | 1.47× faster |
| integer greater equal | 1,024 elements, int64 | 398.5 | 271.0 | 1.47× faster |
| concatenate | 3 elements | 411.0 | 279.5 | 1.47× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,000.0 | 3,400.0 | 1.47× faster |
| 2D multiply with masked broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 7,500.0 | 5,100.0 | 1.47× faster |
| integer abs | 1,024 elements, int64 | 447.2 | 303.8 | 1.47× faster |
| 2D logical or with masked broadcast output | 512 × 3, float64/int64, contiguous | 8,100.0 | 5,500.0 | 1.47× faster |
| 2D logical or with masked broadcast output | 512 × 3, int64/float64, contiguous | 8,100.0 | 5,500.0 | 1.47× faster |
| 2D logical or with masked broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,100.0 | 5,500.0 | 1.47× faster |
| flip | 3 elements | 352.5 | 239.0 | 1.47× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 2,100.0 | 1.48× faster |
| arctan | 1,024 elements | 3,487.5 | 2,359.0 | 1.48× faster |
| 2D multiply with masked broadcast output | 512 × 3, int64/float64, contiguous | 7,400.0 | 5,000.0 | 1.48× faster |
| right shift | 1,024 elements | 559.1 | 377.4 | 1.48× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,900.0 | 3,300.0 | 1.48× faster |
| integer less equal | 1,024 elements, int64 | 418.6 | 281.5 | 1.49× faster |
| atleast 1d | 3 elements | 209.0 | 140.5 | 1.49× faster |
| integer equal | 1,024 elements, int64 | 422.5 | 283.9 | 1.49× faster |
| 2D less with masked broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 7,300.0 | 4,900.0 | 1.49× faster |
| Array method: astype | 1,024 elements | 467.3 | 313.6 | 1.49× faster |
| 2D logical or with masked broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,200.0 | 5,500.0 | 1.49× faster |
| divmod | 1,024 elements | 5,466.2 | 3,653.0 | 1.50× faster |
| integer not equal | 1,024 elements, int64 | 428.8 | 286.5 | 1.50× faster |
| flip | 1,024 elements | 354.0 | 236.5 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 900.0 | 600.0 | 1.50× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 2,400.0 | 1.50× faster |
| 2D divide with masked broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 7,050.0 | 4,700.0 | 1.50× faster |
| 2D divide with masked broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 7,500.0 | 5,000.0 | 1.50× faster |
| 2D remainder with masked broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 7,500.0 | 5,000.0 | 1.50× faster |
| 2D mod with masked broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 7,500.0 | 5,000.0 | 1.50× faster |
| 2D logical and with masked broadcast output | 512 × 3, float64/int64, contiguous | 8,100.0 | 5,400.0 | 1.50× faster |
| 2D logical and with masked broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,100.0 | 5,400.0 | 1.50× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,550.0 | 1,700.0 | 1.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 2,200.0 | 1.50× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 2,200.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 400.0 | 1.50× faster |
| split | 1,024 elements | 4,974.5 | 3,313.5 | 1.50× faster |
| squeeze | 1 × 3 | 231.5 | 154.0 | 1.50× faster |
| operator.divmod | 1,024 elements | 2,018.9 | 1,340.9 | 1.51× faster |
| integer remainder | 1,024 elements, int64 | 1,641.1 | 1,089.0 | 1.51× faster |
| random.seed | seed value | 1,486.5 | 986.0 | 1.51× faster |
| 2D less equal with masked broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 7,400.0 | 4,900.0 | 1.51× faster |
| 2D true divide with masked broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 7,100.0 | 4,700.0 | 1.51× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,050.0 | 7,300.0 | 1.51× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,450.0 | 3,600.0 | 1.51× faster |
| invert | 1,024 elements | 444.8 | 293.6 | 1.51× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,000.0 | 3,300.0 | 1.52× faster |
| float64 | scalar 3 | 123.0 | 81.0 | 1.52× faster |
| integer absolute | 1,024 elements, int64 | 448.7 | 295.3 | 1.52× faster |
| greater | 1,024 elements | 406.7 | 267.6 | 1.52× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,800.0 | 2,500.0 | 1.52× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,800.0 | 2,500.0 | 1.52× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,800.0 | 2,500.0 | 1.52× faster |
| 2D subtract with masked broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 7,600.0 | 5,000.0 | 1.52× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,800.0 | 2,500.0 | 1.52× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,800.0 | 2,500.0 | 1.52× faster |
| integer mod | 1,024 elements, int64 | 1,646.5 | 1,082.9 | 1.52× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 2,300.0 | 1.52× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,500.0 | 2,300.0 | 1.52× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,280.0 | 840.0 | 1.52× faster |
| greater equal | 1,024 elements | 416.3 | 273.1 | 1.52× faster |
| add | 3 elements | 244.1 | 160.0 | 1.53× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,180.0 | 4,050.0 | 1.53× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,180.0 | 4,050.0 | 1.53× faster |
| degrees | 3 elements | 219.1 | 143.5 | 1.53× faster |
| Array method: copy | 3 elements | 181.4 | 118.7 | 1.53× faster |
| 2D logical and with masked broadcast output | 512 × 3, int64/float64, contiguous | 8,100.0 | 5,300.0 | 1.53× faster |
| integer divide | 1,024 elements, int64 | 1,208.0 | 790.3 | 1.53× faster |
| 2D greater equal with masked broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 7,800.0 | 5,100.0 | 1.53× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,300.0 | 850.0 | 1.53× faster |
| 2D add with masked broadcast output | 512 × 3, int64/float64, contiguous | 7,500.0 | 4,900.0 | 1.53× faster |
| 2D true divide with masked broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 7,500.0 | 4,900.0 | 1.53× faster |
| 2D subtract with masked broadcast output | 512 × 3, float64/int64, contiguous | 7,200.0 | 4,700.0 | 1.53× faster |
| float64 | scalar 1,024 | 123.5 | 80.5 | 1.53× faster |
| integer greater | 1,024 elements, int64 | 412.7 | 268.7 | 1.54× faster |
| bitwise xor | 1,024 elements | 513.2 | 334.1 | 1.54× faster |
| integer operator.subtract | 1,024 elements, int64 | 492.1 | 320.2 | 1.54× faster |
| integer operator.less | 1,024 elements, int64 | 440.0 | 286.1 | 1.54× faster |
| deg2rad | 3 elements | 215.2 | 139.9 | 1.54× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 650.0 | 1.54× faster |
| integer operator.less equal | 1,024 elements, int64 | 419.9 | 272.9 | 1.54× faster |
| integer operator.greater equal | 1,024 elements, int64 | 419.5 | 272.3 | 1.54× faster |
| integer operator.absolute | 1,024 elements, int64 | 456.3 | 296.1 | 1.54× faster |
| integer less | 1,024 elements, int64 | 414.5 | 268.5 | 1.54× faster |
| left shift | 1,024 elements | 509.8 | 330.2 | 1.54× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 2,200.0 | 1.55× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,400.0 | 2,200.0 | 1.55× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,100.0 | 3,300.0 | 1.55× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,550.0 | 1.55× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,070.0 | 690.0 | 1.55× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,400.0 | 900.0 | 1.56× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,600.0 | 3,600.0 | 1.56× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,400.0 | 899.9 | 1.56× faster |
| integer subtract | 1,024 elements, int64 | 463.5 | 297.5 | 1.56× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,300.0 | 3,400.0 | 1.56× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 15,600.0 | 10,000.0 | 1.56× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 5,000.0 | 3,200.0 | 1.56× faster |
| less equal | 1,024 elements | 425.3 | 271.8 | 1.56× faster |
| 2D add with masked broadcast output | 512 × 3, float64/int64, contiguous | 7,200.0 | 4,600.0 | 1.57× faster |
| 2D multiply with masked broadcast output | 512 × 3, float64/int64, contiguous | 7,200.0 | 4,600.0 | 1.57× faster |
| 2D logical and with masked broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,300.0 | 5,300.0 | 1.57× faster |
| 2D logical and with masked broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical or with masked broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| bitwise and | 1,024 elements | 489.6 | 311.2 | 1.57× faster |
| mod | 3 elements | 262.7 | 166.9 | 1.57× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,200.0 | 7,100.0 | 1.58× faster |
| remainder | 3 elements | 251.2 | 159.1 | 1.58× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,900.0 | 1.58× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,900.0 | 1.58× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 1,900.0 | 1.58× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,800.0 | 2,400.0 | 1.58× faster |
| 2D mod with masked broadcast output | 512 × 3, int64/int64, contiguous | 7,600.0 | 4,800.0 | 1.58× faster |
| sort | 1,024 elements, non-monotonic, repeated | 18,653.0 | 11,778.0 | 1.58× faster |
| integer operator.greater | 1,024 elements, int64 | 435.1 | 274.3 | 1.59× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 5,000.0 | 3,150.0 | 1.59× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,700.0 | 8,000.0 | 1.59× faster |
| 2D greater with masked broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 8,100.0 | 5,100.0 | 1.59× faster |
| array split | 3 elements | 3,870.5 | 2,436.0 | 1.59× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,500.0 | 2,200.0 | 1.59× faster |
| array | 3 elements | 220.4 | 138.5 | 1.59× faster |
| multiply | 3 elements | 255.9 | 160.5 | 1.59× faster |
| iterable | 1,024 elements | 112.5 | 70.5 | 1.60× faster |
| var | 1,024 elements | 5,651.5 | 3,539.5 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 799.9 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 1,000.0 | 1.60× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 800.0 | 500.0 | 1.60× faster |
| in-place floor divide | 3 elements | 800.0 | 500.0 | 1.60× faster |
| in-place mod | 3 elements | 800.0 | 500.0 | 1.60× faster |
| random.uniform | 1,024 elements | 4,926.5 | 3,075.0 | 1.60× faster |
| 2D remainder with masked broadcast output | 512 × 3, int64/int64, contiguous | 7,700.0 | 4,800.0 | 1.60× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,700.0 | 2,300.0 | 1.61× faster |
| power | 3 elements | 271.2 | 168.3 | 1.61× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 2,040.0 | 1,265.0 | 1.61× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 10,000.0 | 6,200.0 | 1.61× faster |
| bitwise invert | 1,024 elements | 483.7 | 299.6 | 1.61× faster |
| concatenate | 1,024 elements | 799.0 | 494.5 | 1.62× faster |
| less | 1,024 elements | 431.3 | 266.6 | 1.62× faster |
| integer true divide | 1,024 elements, int64 | 1,251.9 | 772.8 | 1.62× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,580.0 | 975.0 | 1.62× faster |
| var | 3 elements | 4,805.5 | 2,964.5 | 1.62× faster |
| operator.left shift | 1,024 elements | 540.5 | 333.3 | 1.62× faster |
| operator.right shift | 1,024 elements | 562.5 | 346.5 | 1.62× faster |
| iterable | 3 elements | 113.0 | 69.5 | 1.63× faster |
| subtract | 3 elements | 261.5 | 160.8 | 1.63× faster |
| radians | 3 elements | 227.4 | 139.6 | 1.63× faster |
| floor divide | 1,024 elements | 5,112.3 | 3,137.0 | 1.63× faster |
| 2D subtract with masked broadcast output | 512 × 3, int64/float64, contiguous | 7,500.0 | 4,600.0 | 1.63× faster |
| integer operator.invert | 1,024 elements, int64 | 461.5 | 282.8 | 1.63× faster |
| bincount | 3 elements | 254.0 | 155.5 | 1.63× faster |
| around.decimals | 1,024 elements | 2,244.0 | 1,373.0 | 1.63× faster |
| fmin | 1,024 elements | 487.5 | 298.0 | 1.64× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 32,465.0 | 19,840.0 | 1.64× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,600.0 | 2,200.0 | 1.64× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,600.0 | 2,200.0 | 1.64× faster |
| 2D divide with masked broadcast output | 512 × 3, float64/int64, contiguous | 7,200.0 | 4,400.0 | 1.64× faster |
| square | 1,024 elements | 459.0 | 280.5 | 1.64× faster |
| pow | 3 elements | 291.6 | 178.0 | 1.64× faster |
| 2D floor divide with masked broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 7,700.0 | 4,700.0 | 1.64× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 32,515.0 | 19,840.0 | 1.64× faster |
| fromiter | 3 elements | 436.0 | 266.0 | 1.64× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,150.0 | 700.0 | 1.64× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,150.0 | 700.0 | 1.64× faster |
| take | 1,024 elements | 1,317.5 | 801.5 | 1.64× faster |
| fabs | 3 elements | 245.0 | 149.0 | 1.64× faster |
| split | 3 elements | 4,386.0 | 2,666.5 | 1.64× faster |
| where(condition): 2d | 8 × 2 | 510.0 | 310.0 | 1.65× faster |
| 2D greater with masked broadcast output | 512 × 3, int64/int64, contiguous | 7,900.0 | 4,800.0 | 1.65× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,400.0 | 850.0 | 1.65× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,400.0 | 850.0 | 1.65× faster |
| not equal | 1,024 elements | 441.0 | 267.5 | 1.65× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 12,200.0 | 7,400.0 | 1.65× faster |
| sin out | 8 elements | 330.0 | 200.0 | 1.65× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,800.0 | 2,300.0 | 1.65× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 504.9 | 305.5 | 1.65× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,400.0 | 7,500.0 | 1.65× faster |
| 2D true divide with masked broadcast output | 512 × 3, float64/int64, contiguous | 7,200.0 | 4,350.0 | 1.66× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 520.5 | 314.0 | 1.66× faster |
| bitwise or | 1,024 elements | 543.8 | 328.0 | 1.66× faster |
| integer operator.equal | 1,024 elements, int64 | 475.8 | 286.9 | 1.66× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,650.0 | 2,200.0 | 1.66× faster |
| operator.xor | 1,024 elements | 549.0 | 330.5 | 1.66× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 231.9 | 139.4 | 1.66× faster |
| empty like | 1,024 elements | 244.0 | 146.5 | 1.67× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,000.0 | 600.0 | 1.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,500.0 | 2,700.0 | 1.67× faster |
| 2D add with masked broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 7,000.0 | 4,200.0 | 1.67× faster |
| 2D multiply with masked broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 7,000.0 | 4,200.0 | 1.67× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 6,650.0 | 1.67× faster |
| rad2deg | 3 elements | 228.5 | 136.5 | 1.67× faster |
| 2D subtract with masked broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,700.0 | 4,000.0 | 1.68× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,200.0 | 2,500.0 | 1.68× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 6,600.0 | 1.68× faster |
| log1p | 1,024 elements | 5,026.0 | 2,983.0 | 1.68× faster |
| vecdot | 1,024 elements | 860.5 | 510.5 | 1.69× faster |
| cumsum | 1,024 elements | 4,660.0 | 2,764.0 | 1.69× faster |
| vecdot | 3 elements | 407.0 | 241.0 | 1.69× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,800.0 | 2,250.0 | 1.69× faster |
| 2D true divide with masked broadcast output | 512 × 3, int64/int64, contiguous | 7,600.0 | 4,500.0 | 1.69× faster |
| 2D less equal with masked broadcast output | 512 × 3, int64/int64, contiguous | 7,600.0 | 4,500.0 | 1.69× faster |
| 2D logical and with masked broadcast output | 512 × 3, int64/int64, contiguous | 7,600.0 | 4,500.0 | 1.69× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,800.0 | 5,800.0 | 1.69× faster |
| arcsinh | 1,024 elements | 6,912.0 | 4,086.0 | 1.69× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,200.0 | 1,300.0 | 1.69× faster |
| logical not | 1,024 elements | 673.1 | 397.1 | 1.70× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,900.0 | 2,300.0 | 1.70× faster |
| integer operator.not equal | 1,024 elements, int64 | 480.7 | 283.4 | 1.70× faster |
| round.decimals | 1,024 elements | 2,324.5 | 1,367.5 | 1.70× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D divide with masked broadcast output | 512 × 3, int64/int64, contiguous | 7,650.0 | 4,500.0 | 1.70× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,650.0 | 970.0 | 1.70× faster |
| conjugate | 3 elements | 256.5 | 150.5 | 1.70× faster |
| unique with inverse indices | 512 elements, float64, reversed | 14,600.0 | 8,550.0 | 1.71× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,600.0 | 6,200.0 | 1.71× faster |
| sum method: axis=(0,2), dtype=float64, out, where mask | 8 × 4 × 3, float64 | 1,625.0 | 950.0 | 1.71× faster |
| 2D divide with masked broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 7,700.0 | 4,500.0 | 1.71× faster |
| 2D true divide with masked broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 7,700.0 | 4,500.0 | 1.71× faster |
| divide | 3 elements | 250.0 | 146.0 | 1.71× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D logical and with masked broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical or with masked broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical xor with masked broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,200.0 | 700.0 | 1.71× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 700.0 | 1.71× faster |
| indices | 32 × 32 | 2,458.5 | 1,432.0 | 1.72× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 30,430.0 | 17,705.0 | 1.72× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 11,000.0 | 6,400.0 | 1.72× faster |
| log2 | 1,024 elements | 3,682.5 | 2,140.0 | 1.72× faster |
| 2D true divide with masked broadcast output | 512 × 3, int64/float64, contiguous | 7,400.0 | 4,300.0 | 1.72× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 2,150.0 | 1.72× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D not equal with masked broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,300.0 | 5,400.0 | 1.72× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,600.0 | 3,250.0 | 1.72× faster |
| logical and | 1,024 elements | 795.6 | 461.4 | 1.72× faster |
| isnan | 3 elements | 245.0 | 142.0 | 1.73× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,800.0 | 2,200.0 | 1.73× faster |
| 2D less with masked broadcast output | 512 × 3, int64/int64, contiguous | 7,600.0 | 4,400.0 | 1.73× faster |
| empty like | 3 elements | 207.0 | 119.5 | 1.73× faster |
| frombuffer.writable | 3 elements | 185.5 | 107.0 | 1.73× faster |
| mod | 1,024 elements | 5,166.2 | 2,974.5 | 1.74× faster |
| logical or | 1,024 elements | 750.2 | 431.5 | 1.74× faster |
| 2D less with masked broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,400.0 | 5,400.0 | 1.74× faster |
| fmax | 1,024 elements | 513.0 | 294.5 | 1.74× faster |
| Array method: all | 1,024 elements | 810.3 | 464.9 | 1.74× faster |
| frombuffer.writable | 1,024 elements | 186.5 | 107.0 | 1.74× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 19,718.5 | 11,300.0 | 1.75× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 11,100.0 | 6,350.0 | 1.75× faster |
| remainder | 1,024 elements | 4,867.6 | 2,783.7 | 1.75× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,400.0 | 800.0 | 1.75× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,400.0 | 800.0 | 1.75× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,200.0 | 2,400.0 | 1.75× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D vector subtraction | pre-existing rows | 270.8 | 154.5 | 1.75× faster |
| sin where | 512 elements | 3,050.0 | 1,740.0 | 1.75× faster |
| 2D greater with masked broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,600.0 | 5,450.0 | 1.76× faster |
| 2D divide with masked broadcast output | 512 × 3, int64/float64, contiguous | 7,400.0 | 4,200.0 | 1.76× faster |
| 2D equal with masked broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 7,400.0 | 4,200.0 | 1.76× faster |
| 2D not equal with masked broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 7,400.0 | 4,200.0 | 1.76× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 2,100.0 | 1.76× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 31,245.0 | 17,715.0 | 1.76× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,700.0 | 1.76× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 1,700.0 | 1.76× faster |
| 3D vector addition | pre-existing rows | 284.8 | 161.2 | 1.77× faster |
| 2D not equal with masked broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,900.0 | 5,600.0 | 1.77× faster |
| prod | 1,024 elements | 2,300.0 | 1,301.0 | 1.77× faster |
| fmin.different | 1,024 elements | 471.0 | 266.0 | 1.77× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,900.0 | 2,200.0 | 1.77× faster |
| rint | 1,024 elements | 429.0 | 242.0 | 1.77× faster |
| arcsinh | 3 elements | 256.5 | 144.5 | 1.78× faster |
| ceil | 1,024 elements | 395.0 | 222.5 | 1.78× faster |
| 2D greater equal with masked broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,600.0 | 5,400.0 | 1.78× faster |
| 2D not equal with masked broadcast output | 512 × 3, int64/float64, contiguous | 9,600.0 | 5,400.0 | 1.78× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 450.0 | 1.78× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 6,800.0 | 1.78× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,600.0 | 6,500.0 | 1.78× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,600.0 | 6,500.0 | 1.78× faster |
| 2D greater with masked broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,000.0 | 5,600.0 | 1.79× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,400.0 | 1.79× faster |
| sin out where | 512 elements | 2,970.0 | 1,660.0 | 1.79× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 1,900.0 | 1.79× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 1,900.0 | 1.79× faster |
| fmax | 3 elements | 268.5 | 150.0 | 1.79× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 11,100.0 | 6,200.0 | 1.79× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,550.0 | 3,100.0 | 1.79× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 2,950.0 | 1.80× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,500.0 | 6,400.0 | 1.80× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,600.0 | 6,450.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,800.0 | 1,000.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 900.0 | 500.0 | 1.80× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,400.0 | 3,000.0 | 1.80× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 2,000.0 | 1.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,800.0 | 999.9 | 1.80× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,800.0 | 6,550.0 | 1.80× faster |
| log | 1,024 elements | 3,871.0 | 2,147.5 | 1.80× faster |
| copy | 1,024 elements | 513.0 | 284.5 | 1.80× faster |
| 2D greater equal with masked broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,100.0 | 5,600.0 | 1.80× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 2,050.0 | 1.80× faster |
| 2D multiply with masked broadcast output | 512 × 3, int64/int64, contiguous | 7,400.0 | 4,100.0 | 1.80× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,233.2 | 681.9 | 1.81× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,800.0 | 2,100.0 | 1.81× faster |
| 2D logical xor with masked broadcast output | 512 × 3, int64/int64, contiguous | 7,600.0 | 4,200.0 | 1.81× faster |
| floor divide | 3 elements | 264.1 | 145.9 | 1.81× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 1,600.0 | 1.81× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,600.0 | 6,400.0 | 1.81× faster |
| 2D floor divide with masked broadcast output | 512 × 3, int64/int64, contiguous | 7,800.0 | 4,300.0 | 1.81× faster |
| 2D logical or with masked broadcast output | 512 × 3, int64/int64, contiguous | 7,800.0 | 4,300.0 | 1.81× faster |
| isfinite | 3 elements | 250.5 | 138.0 | 1.82× faster |
| 2D vector component-wise multiplication | pre-existing rows | 279.2 | 153.8 | 1.82× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,900.0 | 6,550.0 | 1.82× faster |
| copysign | 3 elements | 263.5 | 145.0 | 1.82× faster |
| rint | 3 elements | 234.5 | 129.0 | 1.82× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,000.0 | 2,200.0 | 1.82× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,000.0 | 2,200.0 | 1.82× faster |
| 3D vector subtraction | pre-existing rows | 279.5 | 153.7 | 1.82× faster |
| sinh | 3 elements | 255.5 | 140.5 | 1.82× faster |
| 2D vector addition | pre-existing rows | 279.6 | 153.6 | 1.82× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,850.0 | 6,500.0 | 1.82× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,700.0 | 1.82× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,200.0 | 2,300.0 | 1.83× faster |
| arcsin | 1,024 elements | 4,143.5 | 2,266.5 | 1.83× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,900.0 | 6,500.0 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,100.0 | 600.0 | 1.83× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 1,800.0 | 1.83× faster |
| 2D add with masked broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D subtract with masked broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D multiply with masked broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with masked broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with masked broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D less with masked broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with masked broadcast output | 512 × 3, int64/float64, contiguous | 9,900.0 | 5,400.0 | 1.83× faster |
| 2D greater equal with masked broadcast output | 512 × 3, int64/float64, contiguous | 9,900.0 | 5,400.0 | 1.83× faster |
| 2D equal with masked broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,350.0 | 5,100.0 | 1.83× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,200.0 | 1.83× faster |
| in-place bitwise and | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| in-place bitwise or | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| in-place right shift | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| 2D less equal with masked broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,450.0 | 5,150.0 | 1.83× faster |
| fmin | 3 elements | 272.5 | 148.5 | 1.84× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,600.0 | 3,050.0 | 1.84× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,400.0 | 6,750.0 | 1.84× faster |
| floor | 1,024 elements | 390.3 | 212.3 | 1.84× faster |
| 3D vector component-wise multiplication | pre-existing rows | 283.0 | 153.7 | 1.84× faster |
| 2D logical xor with masked broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 650.0 | 1.85× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 12,000.0 | 6,500.0 | 1.85× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| true divide | 3 elements | 255.9 | 138.6 | 1.85× faster |
| trunc | 1,024 elements | 454.5 | 246.0 | 1.85× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 5,000.0 | 2,700.0 | 1.85× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,350.0 | 1.85× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,300.0 | 6,100.0 | 1.85× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,300.0 | 6,100.0 | 1.85× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,150.0 | 1,700.0 | 1.85× faster |
| 2D add with masked broadcast output | 512 × 3, int64/int64, contiguous | 7,600.0 | 4,100.0 | 1.85× faster |
| 2D equal with masked broadcast output | 512 × 3, int64/int64, contiguous | 7,600.0 | 4,100.0 | 1.85× faster |
| 2D not equal with masked broadcast output | 512 × 3, int64/int64, contiguous | 7,600.0 | 4,100.0 | 1.85× faster |
| 2D power with masked broadcast output | 8 × 3, float64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D power with masked broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D power with masked broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D power with masked broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 700.0 | 1.86× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,170.0 | 630.0 | 1.86× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,300.0 | 700.0 | 1.86× faster |
| arange | 3 elements | 274.0 | 147.4 | 1.86× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,350.0 | 1,800.0 | 1.86× faster |
| where(condition): 1d | 512 elements | 1,210.0 | 650.0 | 1.86× faster |
| 2D less with masked broadcast output | 512 × 3, float64/int64, contiguous | 9,700.0 | 5,200.0 | 1.87× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,600.0 | 3,000.0 | 1.87× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,600.0 | 3,000.0 | 1.87× faster |
| 2D equal with masked broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,900.0 | 5,300.0 | 1.87× faster |
| integer add | 1,024 elements, int64 | 481.2 | 257.5 | 1.87× faster |
| arctan2 | 3 elements | 274.6 | 146.6 | 1.87× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,500.0 | 800.0 | 1.88× faster |
| imag | 3 elements | 211.0 | 112.5 | 1.88× faster |
| log1p | 3 elements | 246.0 | 131.0 | 1.88× faster |
| exp | 1,024 elements | 3,237.0 | 1,723.0 | 1.88× faster |
| normalize | 1,024 elements | 1,874.8 | 997.7 | 1.88× faster |
| trunc | 3 elements | 242.5 | 129.0 | 1.88× faster |
| 2D equal with masked broadcast output | 512 × 3, int64/float64, contiguous | 9,600.0 | 5,100.0 | 1.88× faster |
| sqrt out | 8 elements | 320.0 | 170.0 | 1.88× faster |
| bincount | 1,024 elements | 1,280.0 | 680.0 | 1.88× faster |
| interp.periodic | 1,024 elements | 24,898.5 | 13,199.5 | 1.89× faster |
| log10 | 3 elements | 249.0 | 132.0 | 1.89× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,700.0 | 6,200.0 | 1.89× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 368.0 | 195.0 | 1.89× faster |
| ndim | 3 elements | 169.0 | 89.5 | 1.89× faster |
| arctan | 3 elements | 241.0 | 127.5 | 1.89× faster |
| ndim | 1,024 elements | 169.5 | 89.5 | 1.89× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,900.0 | 1.89× faster |
| signbit | 3 elements | 236.5 | 124.5 | 1.90× faster |
| integer divmod | 3 elements, int64 | 575.6 | 302.2 | 1.90× faster |
| 2D less equal with masked broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,000.0 | 5,250.0 | 1.90× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,050.0 | 1,600.0 | 1.91× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,050.0 | 1,600.0 | 1.91× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,200.0 | 2,200.0 | 1.91× faster |
| bitwise xor | 3 elements | 244.7 | 128.1 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,150.0 | 1.91× faster |
| expm1 | 3 elements | 247.0 | 129.0 | 1.91× faster |
| 2D greater equal with masked broadcast output | 8 × 3, int64/int64, contiguous | 1,150.0 | 600.0 | 1.92× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,150.0 | 600.0 | 1.92× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,150.0 | 600.0 | 1.92× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,150.0 | 600.0 | 1.92× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,150.0 | 600.0 | 1.92× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,150.0 | 600.0 | 1.92× faster |
| 2D not equal with masked broadcast output | 512 × 3, float64/int64, contiguous | 9,400.0 | 4,900.0 | 1.92× faster |
| logical or | 3 elements | 247.3 | 128.9 | 1.92× faster |
| integer operator.add | 1,024 elements, int64 | 504.6 | 262.9 | 1.92× faster |
| operator.divmod | 3 elements | 584.7 | 304.2 | 1.92× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D less with masked broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,200.0 | 5,300.0 | 1.92× faster |
| sum method: where mask | 8 × 4 × 3, float64 | 1,540.0 | 800.0 | 1.93× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,729.9 | 15,440.0 | 1.93× faster |
| signbit | 1,024 elements | 401.5 | 208.5 | 1.93× faster |
| moveaxis | 16 × 64 | 2,025.0 | 1,050.0 | 1.93× faster |
| log2 | 3 elements | 244.0 | 126.5 | 1.93× faster |
| isinf | 3 elements | 248.0 | 128.5 | 1.93× faster |
| square | 3 elements | 254.0 | 131.5 | 1.93× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,300.0 | 1,700.0 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,300.0 | 1,700.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,300.0 | 1,700.0 | 1.94× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,300.0 | 1,700.0 | 1.94× faster |
| linalg.norm | 1,024 elements | 1,265.5 | 650.5 | 1.95× faster |
| arcsin | 3 elements | 252.0 | 129.5 | 1.95× faster |
| cos | 3 elements | 226.2 | 116.0 | 1.95× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 6,000.0 | 1.95× faster |
| integer floor divide | 3 elements, int64 | 250.2 | 128.3 | 1.95× faster |
| moveaxis | 1 × 3 | 2,070.5 | 1,060.5 | 1.95× faster |
| integer less | 3 elements, int64 | 242.6 | 124.2 | 1.95× faster |
| logical xor | 3 elements | 255.0 | 130.2 | 1.96× faster |
| 2D less with masked broadcast output | 512 × 3, int64/float64, contiguous | 9,800.0 | 5,000.0 | 1.96× faster |
| diagonal | 32 × 32 | 532.5 | 271.5 | 1.96× faster |
| bitwise or | 3 elements | 246.4 | 125.4 | 1.96× faster |
| exp | 3 elements | 243.0 | 123.5 | 1.97× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,350.0 | 1,700.0 | 1.97× faster |
| integer negative | 3 elements, int64 | 214.9 | 109.0 | 1.97× faster |
| iscomplexobj | 1,024 elements | 195.5 | 99.0 | 1.97× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 16,000.0 | 8,100.0 | 1.98× faster |
| rollaxis | 1 × 3 | 503.5 | 254.5 | 1.98× faster |
| 2D greater with masked broadcast output | 512 × 3, float64/int64, contiguous | 9,700.0 | 4,900.0 | 1.98× faster |
| 2D greater equal with masked broadcast output | 512 × 3, float64/int64, contiguous | 9,700.0 | 4,900.0 | 1.98× faster |
| fmin.different | 3 elements | 240.0 | 121.0 | 1.98× faster |
| integer equal | 3 elements, int64 | 256.1 | 128.9 | 1.99× faster |
| Array method: astype | 3 elements | 227.3 | 114.4 | 1.99× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,740.0 | 15,470.0 | 1.99× faster |
| left shift | 3 elements | 255.1 | 128.3 | 1.99× faster |
| sin | 3 elements | 224.2 | 112.5 | 1.99× faster |
| column stack | 1,024 elements | 1,789.5 | 897.0 | 1.99× faster |
| right shift | 3 elements | 243.7 | 122.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,200.0 | 600.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,900.0 | 2,450.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,500.0 | 6,250.0 | 2.00× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,600.0 | 6,300.0 | 2.00× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,400.0 | 5,200.0 | 2.00× faster |
| 2D add with masked broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 550.0 | 2.00× faster |
| 2D add with masked broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D add with masked broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D subtract with masked broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D subtract with masked broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D subtract with masked broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D multiply with masked broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D multiply with masked broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D divide with masked broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D divide with masked broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D divide with masked broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D divide with masked broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D true divide with masked broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D true divide with masked broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D true divide with masked broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D floor divide with masked broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D remainder with masked broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D mod with masked broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D mod with masked broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D power with masked broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D power with masked broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D less with masked broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D less equal with masked broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 550.0 | 2.00× faster |
| 2D less equal with masked broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D greater with masked broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D greater with masked broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 550.0 | 2.00× faster |
| 2D greater with masked broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D greater with masked broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 550.0 | 2.00× faster |
| 2D greater equal with masked broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D greater equal with masked broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D equal with masked broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D not equal with masked broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D logical and with masked broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D logical and with masked broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D logical or with masked broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D logical xor with masked broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 750.0 | 2.00× faster |
| 2D logical xor with masked broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,300.0 | 650.0 | 2.00× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 900.0 | 450.0 | 2.00× faster |
| in-place floor divide | 1,024 elements | 1,800.0 | 900.0 | 2.00× faster |
| in-place bitwise and | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise or | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise xor | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place left shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place right shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| 2D add with masked broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 599.9 | 2.00× faster |
| 2D not equal with masked broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 599.9 | 2.00× faster |
| integer less equal | 3 elements, int64 | 242.6 | 121.1 | 2.00× faster |
| integer greater equal | 3 elements, int64 | 244.4 | 121.8 | 2.01× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,650.0 | 6,300.0 | 2.01× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,250.0 | 6,100.0 | 2.01× faster |
| iscomplexobj | 3 elements | 197.0 | 98.0 | 2.01× faster |
| integer greater | 3 elements, int64 | 255.7 | 127.2 | 2.01× faster |
| tan | 3 elements | 222.4 | 110.6 | 2.01× faster |
| diagonal | 1 × 3 | 525.5 | 261.0 | 2.01× faster |
| rollaxis | 16 × 64 | 515.5 | 256.0 | 2.01× faster |
| integer pow | 3 elements, int64 | 245.4 | 121.8 | 2.01× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,100.0 | 6,500.0 | 2.02× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,500.0 | 6,200.0 | 2.02× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 21,800.0 | 10,800.0 | 2.02× faster |
| integer not equal | 3 elements, int64 | 259.3 | 128.3 | 2.02× faster |
| tan | 1,024 elements | 4,588.3 | 2,267.8 | 2.02× faster |
| 2D subtract with masked broadcast output | 512 × 3, int64/int64, contiguous | 7,700.0 | 3,800.0 | 2.03× faster |
| integer positive | 3 elements, int64 | 226.5 | 111.7 | 2.03× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 7,300.0 | 3,600.0 | 2.03× faster |
| 3D vector component-wise division | pre-existing rows | 274.3 | 135.2 | 2.03× faster |
| equal | 3 elements | 247.4 | 121.8 | 2.03× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,050.0 | 1,500.0 | 2.03× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 11,300.0 | 5,550.0 | 2.04× faster |
| minimum | 3 elements | 246.9 | 121.2 | 2.04× faster |
| 2D remainder with masked broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 10,500.0 | 5,150.0 | 2.04× faster |
| 2D mod with masked broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 10,500.0 | 5,150.0 | 2.04× faster |
| bitwise invert | 3 elements | 225.6 | 110.6 | 2.04× faster |
| invert | 3 elements | 214.0 | 104.9 | 2.04× faster |
| 2D equal with masked broadcast output | 512 × 3, float64/int64, contiguous | 9,400.0 | 4,600.0 | 2.04× faster |
| copy | 3 elements | 326.0 | 159.5 | 2.04× faster |
| integer operator.equal | 3 elements, int64 | 269.4 | 131.7 | 2.05× faster |
| integer mod | 3 elements, int64 | 240.8 | 117.7 | 2.05× faster |
| bitwise not | 3 elements | 216.1 | 105.6 | 2.05× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,310.0 | 640.0 | 2.05× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,700.0 | 6,200.0 | 2.05× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,100.0 | 2,000.0 | 2.05× faster |
| 2D floor divide with masked broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 11,499.5 | 5,600.0 | 2.05× faster |
| less | 3 elements | 252.7 | 123.0 | 2.05× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,950.0 | 6,300.0 | 2.06× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,850.0 | 900.0 | 2.06× faster |
| 2D remainder with masked broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,900.0 | 5,300.0 | 2.06× faster |
| 2D mod with masked broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,900.0 | 5,300.0 | 2.06× faster |
| greater equal | 3 elements | 250.9 | 121.7 | 2.06× faster |
| integer remainder | 3 elements, int64 | 242.7 | 117.7 | 2.06× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,300.0 | 1,600.0 | 2.06× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,300.0 | 1,600.0 | 2.06× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 1,600.0 | 2.06× faster |
| logical and | 3 elements | 256.3 | 124.1 | 2.07× faster |
| positive | 3 elements | 229.5 | 111.1 | 2.07× faster |
| atleast 2d | 3 elements | 405.0 | 196.0 | 2.07× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,100.0 | 1,500.0 | 2.07× faster |
| logical not | 3 elements | 224.9 | 108.8 | 2.07× faster |
| frombuffer | 3 elements | 221.5 | 107.0 | 2.07× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D logical or with masked broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,450.0 | 700.0 | 2.07× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,900.0 | 1,400.0 | 2.07× faster |
| integer power | 3 elements, int64 | 253.0 | 122.0 | 2.07× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,300.0 | 2.08× faster |
| integer add | 3 elements, int64 | 242.9 | 116.9 | 2.08× faster |
| 2D mod with masked broadcast output | 512 × 3, float64/int64, contiguous | 10,600.0 | 5,100.0 | 2.08× faster |
| 2D multiply with masked broadcast output | 8 × 3, int64/float64, contiguous | 1,250.0 | 600.0 | 2.08× faster |
| 2D divide with masked broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,250.0 | 600.0 | 2.08× faster |
| 2D less equal with masked broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,250.0 | 600.0 | 2.08× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,500.0 | 1,200.0 | 2.08× faster |
| unique: return index, return counts, return inverse | 512 elements | 17,835.0 | 8,560.0 | 2.08× faster |
| integer multiply | 3 elements, int64 | 243.6 | 116.9 | 2.08× faster |
| frombuffer | 1,024 elements | 222.0 | 106.5 | 2.08× faster |
| expm1 | 1,024 elements | 3,896.0 | 1,867.5 | 2.09× faster |
| 2D floor divide with masked broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 11,900.0 | 5,700.0 | 2.09× faster |
| repeat | 1,024 elements | 1,871.0 | 896.0 | 2.09× faster |
| less equal | 3 elements | 255.3 | 122.2 | 2.09× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,600.0 | 2,200.0 | 2.09× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,600.0 | 2,200.0 | 2.09× faster |
| integer operator.less equal | 3 elements, int64 | 275.6 | 131.7 | 2.09× faster |
| integer absolute | 3 elements, int64 | 226.3 | 107.9 | 2.10× faster |
| 2D remainder with masked broadcast output | 512 × 3, float64/int64, contiguous | 10,700.0 | 5,100.0 | 2.10× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,800.0 | 6,100.0 | 2.10× faster |
| hypot | 3 elements | 252.2 | 120.1 | 2.10× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,100.0 | 1,000.0 | 2.10× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,050.0 | 500.0 | 2.10× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,050.0 | 500.0 | 2.10× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 14,300.0 | 6,800.0 | 2.10× faster |
| arccos | 3 elements | 231.7 | 110.0 | 2.11× faster |
| greater | 3 elements | 257.4 | 121.8 | 2.11× faster |
| integer positive | 1,024 elements, int64 | 465.5 | 219.8 | 2.12× faster |
| atleast 2d | 1,024 elements | 419.5 | 198.0 | 2.12× faster |
| bitwise and | 3 elements | 257.9 | 121.6 | 2.12× faster |
| operator.floordiv | 3 elements | 279.0 | 131.5 | 2.12× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,400.0 | 1,600.0 | 2.12× faster |
| integer operator.less | 3 elements, int64 | 280.5 | 131.8 | 2.13× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,900.0 | 2,300.0 | 2.13× faster |
| 2D less equal with masked broadcast output | 512 × 3, float64/int64, contiguous | 9,800.0 | 4,600.0 | 2.13× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 11,300.0 | 5,300.0 | 2.13× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 1,500.0 | 2.13× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 12,800.0 | 6,000.0 | 2.13× faster |
| floor | 3 elements | 228.3 | 107.0 | 2.13× faster |
| sign | 3 elements | 221.5 | 103.8 | 2.13× faster |
| isscalar | 3 elements | 531.0 | 248.5 | 2.14× faster |
| integer operator.greater | 3 elements, int64 | 273.3 | 127.9 | 2.14× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,200.0 | 2,900.0 | 2.14× faster |
| not equal | 3 elements | 265.5 | 124.0 | 2.14× faster |
| 2D logical xor with masked broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D logical xor with masked broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,000.0 | 1,400.0 | 2.14× faster |
| isscalar | 1,024 elements | 527.0 | 245.5 | 2.15× faster |
| integer operator.not equal | 3 elements, int64 | 287.1 | 133.4 | 2.15× faster |
| integer operator.greater equal | 3 elements, int64 | 282.5 | 131.2 | 2.15× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D remainder with masked broadcast output | 512 × 3, int64/float64, contiguous | 10,900.0 | 5,050.0 | 2.16× faster |
| operator.left shift | 3 elements | 279.0 | 129.2 | 2.16× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,400.0 | 4,800.0 | 2.17× faster |
| 2D add with masked broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D subtract with masked broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D multiply with masked broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D divide with masked broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D true divide with masked broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D true divide with masked broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D floor divide with masked broadcast output | 8 × 3, float64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D floor divide with masked broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D floor divide with masked broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D floor divide with masked broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D remainder with masked broadcast output | 8 × 3, float64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D remainder with masked broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D remainder with masked broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D remainder with masked broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D mod with masked broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D mod with masked broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D mod with masked broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D less with masked broadcast output | 8 × 3, float64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D less with masked broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D greater with masked broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D greater equal with masked broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D greater equal with masked broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D equal with masked broadcast output | 8 × 3, float64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D equal with masked broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D not equal with masked broadcast output | 8 × 3, float64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D not equal with masked broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D not equal with masked broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D not equal with masked broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| unravel index | 3 elements | 535.5 | 247.0 | 2.17× faster |
| log | 3 elements | 275.5 | 127.0 | 2.17× faster |
| integer operator.negative | 3 elements, int64 | 233.5 | 107.6 | 2.17× faster |
| operator.right shift | 3 elements | 278.5 | 128.1 | 2.17× faster |
| 2D mod with masked broadcast output | 512 × 3, int64/float64, contiguous | 10,900.0 | 5,000.0 | 2.18× faster |
| integer operator.power | 3 elements, int64 | 274.7 | 126.0 | 2.18× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,800.0 | 2,200.0 | 2.18× faster |
| size | 3 elements | 209.5 | 96.0 | 2.18× faster |
| integer operator.bitwise or | 3 elements, int64 | 280.4 | 128.4 | 2.18× faster |
| maximum | 3 elements | 263.7 | 120.6 | 2.19× faster |
| 2D vector absolute value | pre-existing rows | 228.1 | 104.3 | 2.19× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,500.0 | 1,600.0 | 2.19× faster |
| integer subtract | 3 elements, int64 | 254.2 | 115.9 | 2.19× faster |
| size | 1,024 elements | 198.5 | 90.5 | 2.19× faster |
| sqrt | 3 elements | 224.8 | 102.4 | 2.20× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,100.0 | 4,600.0 | 2.20× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,100.0 | 4,600.0 | 2.20× faster |
| integer operator.bitwise and | 3 elements, int64 | 282.9 | 128.8 | 2.20× faster |
| 2D floor divide with masked broadcast output | 512 × 3, float64/int64, contiguous | 11,650.0 | 5,300.0 | 2.20× faster |
| absolute | 3 elements | 250.1 | 113.7 | 2.20× faster |
| 2D subtract with masked broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D multiply with masked broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D floor divide with masked broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D less equal with masked broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| in-place bitwise xor | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| in-place left shift | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| integer minimum | 3 elements, int64 | 241.9 | 109.9 | 2.20× faster |
| integer abs | 3 elements, int64 | 226.2 | 102.6 | 2.20× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,750.0 | 2,150.0 | 2.21× faster |
| ceil | 3 elements | 239.7 | 108.4 | 2.21× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,400.0 | 4,700.0 | 2.21× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,200.0 | 4,600.0 | 2.22× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,200.0 | 4,600.0 | 2.22× faster |
| 2D vector unary plus | pre-existing rows | 236.3 | 106.4 | 2.22× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 900.0 | 2.22× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,000.0 | 450.0 | 2.22× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,800.0 | 2,150.0 | 2.23× faster |
| abs | 3 elements | 240.3 | 107.6 | 2.23× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,500.0 | 4,700.0 | 2.23× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 2,080.0 | 930.0 | 2.24× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 14,100.0 | 6,300.0 | 2.24× faster |
| 2D floor divide with masked broadcast output | 512 × 3, int64/float64, contiguous | 11,650.0 | 5,200.0 | 2.24× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 22,200.0 | 9,900.0 | 2.24× faster |
| iscomplex | 1,024 elements | 441.0 | 196.5 | 2.24× faster |
| 2D greater equal with masked broadcast output | 512 × 3, int64/int64, contiguous | 10,100.0 | 4,500.0 | 2.24× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 20,350.0 | 9,050.0 | 2.25× faster |
| integer operator.positive | 1,024 elements, int64 | 485.1 | 215.7 | 2.25× faster |
| operator.xor | 3 elements | 295.1 | 131.2 | 2.25× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,350.0 | 600.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 12,300.0 | 5,450.0 | 2.26× faster |
| copysign | 1,024 elements | 759.0 | 336.0 | 2.26× faster |
| integer operator.remainder | 3 elements, int64 | 269.4 | 119.0 | 2.26× faster |
| integer operator.subtract | 3 elements, int64 | 265.0 | 116.9 | 2.27× faster |
| real | 1,024 elements | 156.5 | 69.0 | 2.27× faster |
| 3D vector unary plus | pre-existing rows | 239.1 | 105.4 | 2.27× faster |
| 2D vector component-wise division | pre-existing rows | 304.9 | 134.3 | 2.27× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,800.0 | 2,100.0 | 2.29× faster |
| 2D logical and with masked broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D logical or with masked broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D logical or with masked broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 700.0 | 2.29× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,200.0 | 1,400.0 | 2.29× faster |
| real | 3 elements | 157.0 | 68.5 | 2.29× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| negative | 3 elements | 231.4 | 100.5 | 2.30× faster |
| result type | 3 elements | 166.2 | 72.0 | 2.31× faster |
| integer maximum | 3 elements, int64 | 253.6 | 109.8 | 2.31× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,920.0 | 830.0 | 2.31× faster |
| integer operator.multiply | 3 elements, int64 | 270.4 | 116.6 | 2.32× faster |
| 3D vector absolute value | pre-existing rows | 231.7 | 99.8 | 2.32× faster |
| integer operator.absolute | 3 elements, int64 | 235.2 | 101.3 | 2.32× faster |
| full | 1,024 elements | 757.0 | 325.0 | 2.33× faster |
| vstack | 1,024 elements | 1,772.0 | 760.0 | 2.33× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D equal with masked broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| arccos | 1,024 elements | 4,521.4 | 1,935.3 | 2.34× faster |
| integer operator.positive | 3 elements, int64 | 246.4 | 105.3 | 2.34× faster |
| sort | 3 elements, non-monotonic | 579.0 | 246.5 | 2.35× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,700.0 | 5,400.0 | 2.35× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,930.0 | 820.0 | 2.35× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,100.0 | 5,550.0 | 2.36× faster |
| column stack | 3 elements | 1,135.5 | 481.0 | 2.36× faster |
| 2D true divide with masked broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 550.0 | 2.36× faster |
| 2D less equal with masked broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 550.0 | 2.36× faster |
| 2D equal with masked broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 550.0 | 2.36× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 20,100.0 | 8,500.0 | 2.36× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,870.0 | 790.0 | 2.37× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,250.0 | 950.0 | 2.37× faster |
| integer operator.add | 3 elements, int64 | 276.5 | 116.7 | 2.37× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,850.0 | 1,200.0 | 2.38× faster |
| unravel index | 1,024 elements | 1,880.5 | 790.0 | 2.38× faster |
| log10 | 1,024 elements | 5,311.5 | 2,230.0 | 2.38× faster |
| integer operator.invert | 3 elements, int64 | 248.7 | 104.0 | 2.39× faster |
| ones | 1,024 elements | 779.1 | 325.3 | 2.40× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,800.0 | 2,000.0 | 2.40× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,800.0 | 2,000.0 | 2.40× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,200.0 | 5,500.0 | 2.40× faster |
| 2D less with masked broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D less equal with masked broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D equal with masked broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,290.0 | 950.0 | 2.41× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,290.0 | 950.0 | 2.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 4,100.0 | 1,700.0 | 2.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 4,100.0 | 1,700.0 | 2.41× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 950.0 | 2.42× faster |
| searchsorted | 1,024 elements | 9,177.0 | 3,786.0 | 2.42× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,110.0 | 870.0 | 2.43× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D logical and with masked broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| random.rand | 3 elements | 456.0 | 187.5 | 2.43× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,650.0 | 5,200.0 | 2.43× faster |
| diag | 32 elements | 987.0 | 405.5 | 2.43× faster |
| eye | 32 × 32 | 1,034.5 | 424.0 | 2.44× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,700.0 | 5,200.0 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,200.0 | 900.0 | 2.44× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,450.0 | 1,000.0 | 2.45× faster |
| 2D less equal with masked broadcast output | 512 × 3, int64/float64, contiguous | 12,500.0 | 5,100.0 | 2.45× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,950.0 | 1,200.0 | 2.46× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,050.0 | 5,300.0 | 2.46× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 17,000.0 | 6,900.0 | 2.46× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,450.0 | 1,400.0 | 2.46× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,450.0 | 1,400.0 | 2.46× faster |
| iscomplex | 3 elements | 408.5 | 165.5 | 2.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 4,200.0 | 1,700.0 | 2.47× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,100.0 | 5,300.0 | 2.47× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,390.0 | 965.0 | 2.48× faster |
| nonzero | 3 elements | 410.0 | 165.5 | 2.48× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,250.0 | 900.0 | 2.50× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,000.0 | 5,200.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 3D vector negation | pre-existing rows | 250.7 | 100.1 | 2.50× faster |
| diag | 3 elements | 766.0 | 305.5 | 2.51× faster |
| where(condition): 2d | 512 × 2 | 4,290.0 | 1,710.0 | 2.51× faster |
| full like | 1,024 elements | 907.0 | 360.5 | 2.52× faster |
| Array method: prod | 3 elements | 428.5 | 169.5 | 2.53× faster |
| result type | 1,024 elements | 173.7 | 68.7 | 2.53× faster |
| 2D vector negation | pre-existing rows | 252.4 | 99.7 | 2.53× faster |
| conjugate | 1,024 elements | 715.5 | 281.5 | 2.54× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,600.0 | 1,020.0 | 2.55× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| variable-count repeat | 512 elements, float64, reversed | 10,500.0 | 4,100.0 | 2.56× faster |
| vstack | 3 elements | 1,402.5 | 547.0 | 2.56× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 1,400.0 | 2.57× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 7,500.0 | 2,900.0 | 2.59× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,380.0 | 920.0 | 2.59× faster |
| bool | scalar 3 | 185.0 | 71.5 | 2.59× faster |
| around.decimals | 3 elements | 1,625.5 | 628.0 | 2.59× faster |
| round.decimals | 3 elements | 1,634.0 | 630.0 | 2.59× faster |
| bool | scalar 1,024 | 184.5 | 71.0 | 2.60× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D less with masked broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D greater with masked broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D greater equal with masked broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,600.0 | 1,000.0 | 2.60× faster |
| Array method: min | 1,024 elements | 515.0 | 197.6 | 2.61× faster |
| eye | 2 × 2 | 822.5 | 315.5 | 2.61× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 2,060.0 | 790.0 | 2.61× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,700.0 | 4,100.0 | 2.61× faster |
| shape | 3 elements | 182.0 | 69.5 | 2.62× faster |
| sin where | 8 elements | 655.0 | 250.0 | 2.62× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| shape | 1,024 elements | 182.5 | 69.5 | 2.63× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,100.0 | 2.64× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,100.0 | 4,200.0 | 2.64× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,350.0 | 2,400.0 | 2.65× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 3,130.0 | 1,180.0 | 2.65× faster |
| mean method: out | 512 × 4 × 3, float64 | 29,080.0 | 10,920.0 | 2.66× faster |
| sinh | 1,024 elements | 6,506.0 | 2,440.0 | 2.67× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,400.0 | 2,400.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| sum function: axis=(0,2), dtype=float64, out, where mask | 8 × 4 × 3, float64 | 2,470.0 | 925.0 | 2.67× faster |
| diff | 1,024 elements | 1,693.0 | 634.0 | 2.67× faster |
| cos | 1,024 elements | 4,447.4 | 1,662.7 | 2.67× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,595.0 | 970.0 | 2.68× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 396.6 | 148.1 | 2.68× faster |
| array equiv | 1,024 elements | 1,509.5 | 563.0 | 2.68× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,945.0 | 725.0 | 2.68× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 320.0 | 119.0 | 2.69× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,250.0 | 3,800.0 | 2.70× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,485.0 | 920.0 | 2.70× faster |
| mean function: out | 512 × 4 × 3, float64 | 29,455.0 | 10,900.0 | 2.70× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 4,599.5 | 1,700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 699.9 | 2.71× faster |
| broadcast shapes | 1,024 elements | 912.5 | 336.0 | 2.72× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 3,045.0 | 1,120.0 | 2.72× faster |
| arctan2 | 1,024 elements | 8,477.0 | 3,114.1 | 2.72× faster |
| sqrt where | 8 elements | 640.0 | 235.0 | 2.72× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,100.0 | 1,500.0 | 2.73× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,050.0 | 750.0 | 2.73× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 29,055.0 | 10,620.0 | 2.74× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,300.0 | 2,300.0 | 2.74× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| broadcast shapes | 3 elements | 923.0 | 335.5 | 2.75× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 29,315.0 | 10,650.0 | 2.75× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 1,050.0 | 2.76× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,800.0 | 650.0 | 2.77× faster |
| Array method: max | 1,024 elements | 574.6 | 207.0 | 2.78× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,950.0 | 699.9 | 2.79× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 17,300.0 | 6,200.0 | 2.79× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,200.0 | 1,500.0 | 2.80× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,200.0 | 1,500.0 | 2.80× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,700.0 | 5,600.0 | 2.80× faster |
| outer | 1,024 elements | 7,092.5 | 2,525.5 | 2.81× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,600.0 | 2,700.0 | 2.81× faster |
| sum method: axis=(0,2), dtype=float64, out, where mask | 512 × 4 × 3, float64 | 53,305.0 | 18,930.0 | 2.82× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,890.0 | 670.0 | 2.82× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,880.0 | 665.0 | 2.83× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,900.0 | 5,600.0 | 2.84× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,100.0 | 2,500.0 | 2.84× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 699.9 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 699.9 | 2.86× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 16,300.0 | 5,700.0 | 2.86× faster |
| nonzero | 1,024 elements | 2,355.5 | 821.0 | 2.87× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,800.0 | 5,500.0 | 2.87× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,900.0 | 2,400.0 | 2.88× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,445.0 | 850.0 | 2.88× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,200.0 | 2,500.0 | 2.88× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,200.0 | 2,500.0 | 2.88× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,850.0 | 5,500.0 | 2.88× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 16,150.0 | 5,600.0 | 2.88× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,600.0 | 900.0 | 2.89× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,170.0 | 750.0 | 2.89× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 999.9 | 2.90× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 999.9 | 2.90× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 16,100.0 | 5,550.0 | 2.90× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 16,250.0 | 5,600.0 | 2.90× faster |
| stack | 1,024 elements | 1,900.6 | 654.3 | 2.90× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,300.0 | 2,500.0 | 2.92× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,300.0 | 2,500.0 | 2.92× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,050.0 | 700.0 | 2.93× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,050.0 | 700.0 | 2.93× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,050.0 | 699.9 | 2.93× faster |
| squared distance | 1,024 elements | 1,259.1 | 428.3 | 2.94× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,150.0 | 730.0 | 2.95× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 950.0 | 2.95× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,270.0 | 770.0 | 2.95× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,950.0 | 1,000.0 | 2.95× faster |
| sin out where | 8 elements | 590.0 | 200.0 | 2.95× faster |
| random.randint | 1,024 elements | 9,394.5 | 3,183.0 | 2.95× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,500.0 | 2,200.0 | 2.95× faster |
| sin | 1,024 elements | 4,290.4 | 1,451.6 | 2.96× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,800.0 | 2,300.0 | 2.96× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,800.0 | 2,300.0 | 2.96× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,800.0 | 2,300.0 | 2.96× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,800.0 | 2,300.0 | 2.96× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,550.0 | 2,200.0 | 2.98× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,550.0 | 2,200.0 | 2.98× faster |
| count nonzero | 3 elements | 223.5 | 75.0 | 2.98× faster |
| diff | 3 elements | 1,365.5 | 458.0 | 2.98× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,200.0 | 1,400.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,600.0 | 2,200.0 | 3.00× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,900.0 | 2,300.0 | 3.00× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,600.0 | 2,200.0 | 3.00× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,200.0 | 2,400.0 | 3.00× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,900.0 | 2,300.0 | 3.00× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,100.0 | 699.9 | 3.00× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,950.0 | 2,300.0 | 3.02× faster |
| all | 1,024 elements | 1,336.6 | 441.9 | 3.02× faster |
| int64 | scalar 1,024 | 213.5 | 70.5 | 3.03× faster |
| positive | 1,024 elements | 648.3 | 213.7 | 3.03× faster |
| intp | scalar 1,024 | 214.0 | 70.5 | 3.04× faster |
| divmod | 3 elements | 558.2 | 183.7 | 3.04× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,600.0 | 2,500.0 | 3.04× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,600.0 | 2,500.0 | 3.04× faster |
| flatnonzero | 1,024 elements | 2,660.0 | 875.0 | 3.04× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 7,300.0 | 2,400.0 | 3.04× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,300.0 | 2,400.0 | 3.04× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,000.0 | 2,300.0 | 3.04× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,000.0 | 2,300.0 | 3.04× faster |
| sqrt out where | 8 elements | 580.0 | 190.0 | 3.05× faster |
| nanmin | 1,024 elements, finite/NaN | 1,819.0 | 595.5 | 3.05× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,750.0 | 900.0 | 3.06× faster |
| sum function: where mask | 8 × 4 × 3, float64 | 2,480.0 | 810.0 | 3.06× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,750.0 | 2,200.0 | 3.07× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,400.0 | 2,400.0 | 3.08× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,100.0 | 2,300.0 | 3.09× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,800.0 | 2,200.0 | 3.09× faster |
| intp | scalar 3 | 216.5 | 70.0 | 3.09× faster |
| stack | 3 elements | 1,313.0 | 424.3 | 3.09× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,500.0 | 2,100.0 | 3.10× faster |
| nanmax | 1,024 elements, finite/NaN | 1,847.0 | 596.5 | 3.10× faster |
| int64 | scalar 3 | 219.0 | 70.5 | 3.11× faster |
| meshgrid | two 32-element vectors | 7,858.0 | 2,524.0 | 3.11× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,800.0 | 2,500.0 | 3.12× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,200.0 | 2,300.0 | 3.13× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,900.0 | 2,200.0 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 700.0 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,200.0 | 700.0 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,600.0 | 2,100.0 | 3.14× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,600.0 | 2,100.0 | 3.14× faster |
| identity | 32 × 32 | 1,427.5 | 453.5 | 3.15× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,590.0 | 1,140.0 | 3.15× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,050.0 | 650.0 | 3.15× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,050.0 | 650.0 | 3.15× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,950.0 | 2,200.0 | 3.16× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,800.0 | 1,200.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,250.0 | 710.0 | 3.17× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,495.0 | 1,100.0 | 3.18× faster |
| array equal | 1,024 elements | 1,323.5 | 416.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| isneginf | 1,024 elements | 1,295.5 | 406.5 | 3.19× faster |
| ix  | 3 elements | 1,682.5 | 526.8 | 3.19× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,350.0 | 2,300.0 | 3.20× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,350.0 | 2,300.0 | 3.20× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,200.0 | 1,000.0 | 3.20× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 3,010.0 | 940.0 | 3.20× faster |
| ravel multi index | 3 elements | 637.5 | 199.0 | 3.20× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,700.0 | 2,400.0 | 3.21× faster |
| 2D vector addition | indexed row, tuple as left operand | 528.7 | 164.6 | 3.21× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,400.0 | 2,300.0 | 3.22× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,400.0 | 2,300.0 | 3.22× faster |
| where | 1,024 elements | 1,059.4 | 329.0 | 3.22× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 900.0 | 3.22× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 900.0 | 3.22× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,900.0 | 900.0 | 3.22× faster |
| 3D vector addition | indexed row, tuple as right operand | 534.4 | 165.7 | 3.23× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,905.0 | 900.0 | 3.23× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,100.0 | 650.0 | 3.23× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,100.0 | 650.0 | 3.23× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,100.0 | 650.0 | 3.23× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 650.0 | 3.23× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,100.0 | 650.0 | 3.23× faster |
| reshape | 3 elements | 540.5 | 167.0 | 3.24× faster |
| linspace: dtype=float64 | 512 samples | 3,530.0 | 1,090.0 | 3.24× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 530.2 | 163.5 | 3.24× faster |
| reshape | 1,024 elements | 542.0 | 167.0 | 3.25× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,800.0 | 2,400.0 | 3.25× faster |
| sqrt where | 512 elements | 2,050.0 | 630.0 | 3.25× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,500.0 | 2,300.0 | 3.26× faster |
| array equiv | 3 elements | 1,141.0 | 349.5 | 3.26× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,550.0 | 2,300.0 | 3.28× faster |
| ones like | 1,024 elements | 1,084.0 | 330.0 | 3.28× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,900.0 | 2,400.0 | 3.29× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| Array method: sum | 1,024 elements | 583.9 | 176.9 | 3.30× faster |
| fliplr | 1,024 elements | 276.0 | 83.5 | 3.31× faster |
| flatnonzero | 3 elements | 744.5 | 225.0 | 3.31× faster |
| 2D vector subtraction | existing row, tuple as right operand | 430.9 | 130.2 | 3.31× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 513.2 | 155.0 | 3.31× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,800.0 | 2,350.0 | 3.32× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 539.4 | 162.5 | 3.32× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,500.0 | 1,050.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,500.0 | 1,050.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,500.0 | 1,050.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,000.0 | 600.0 | 3.33× faster |
| hstack | 1,024 elements | 1,275.3 | 382.5 | 3.33× faster |
| 3D vector addition | indexed row, tuple as left operand | 525.4 | 157.2 | 3.34× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 553.5 | 165.5 | 3.34× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,700.0 | 2,300.0 | 3.35× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,700.0 | 1,100.0 | 3.36× faster |
| identity | 2 × 2 | 1,141.0 | 337.5 | 3.38× faster |
| ix  | 1,024 elements | 1,677.8 | 496.1 | 3.38× faster |
| 2D vector addition | indexed row, tuple as right operand | 528.4 | 156.2 | 3.38× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,200.0 | 650.0 | 3.38× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,200.0 | 650.0 | 3.38× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| fliplr | 3 elements | 282.5 | 83.0 | 3.40× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 535.2 | 157.0 | 3.41× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,500.0 | 2,200.0 | 3.41× faster |
| Array method: any | 3 elements | 715.0 | 209.5 | 3.41× faster |
| trace | 32 × 32 | 777.0 | 227.5 | 3.42× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,050.0 | 600.0 | 3.42× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,050.0 | 600.0 | 3.42× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,050.0 | 600.0 | 3.42× faster |
| linspace: dtype=int64 | 512 samples | 4,020.0 | 1,175.0 | 3.42× faster |
| frombuffer.offset | 3 elements | 414.5 | 120.5 | 3.44× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| 2D vector addition | existing row, tuple as left operand | 448.9 | 130.3 | 3.45× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,450.0 | 1,000.0 | 3.45× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 446.7 | 128.9 | 3.47× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 528.7 | 152.4 | 3.47× faster |
| 3D vector subtraction | existing row, tuple as right operand | 449.9 | 129.4 | 3.48× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 539.5 | 155.1 | 3.48× faster |
| trace | 1 × 3 | 741.0 | 213.0 | 3.48× faster |
| frombuffer.offset | 1,024 elements | 420.0 | 120.5 | 3.49× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 548.5 | 157.1 | 3.49× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 545.6 | 156.2 | 3.49× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,700.0 | 2,200.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,100.0 | 600.0 | 3.50× faster |
| 2D vector subtraction | existing row, tuple as left operand | 448.8 | 128.1 | 3.50× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,840.0 | 810.0 | 3.51× faster |
| matmul | 3 elements | 477.2 | 135.0 | 3.53× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 422.3 | 119.4 | 3.54× faster |
| degrees | 1,024 elements | 1,261.7 | 356.4 | 3.54× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 558.4 | 157.6 | 3.54× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,900.0 | 1,100.0 | 3.55× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 558.9 | 157.5 | 3.55× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,200.0 | 900.0 | 3.56× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 439.1 | 123.4 | 3.56× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 444.1 | 124.7 | 3.56× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 437.2 | 122.6 | 3.57× faster |
| where | 3 elements | 510.1 | 142.7 | 3.57× faster |
| argmax | 1,024 elements | 1,078.0 | 301.0 | 3.58× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,150.0 | 600.0 | 3.58× faster |
| 3D vector addition | existing row, tuple as left operand | 469.5 | 130.8 | 3.59× faster |
| deg2rad | 1,024 elements | 1,192.2 | 332.1 | 3.59× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,950.0 | 1,100.0 | 3.59× faster |
| linspace | 1,024 elements | 3,421.8 | 952.3 | 3.59× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 547.1 | 152.1 | 3.60× faster |
| distance | 1,024 elements | 1,738.0 | 481.8 | 3.61× faster |
| sqrt out where | 512 elements | 1,985.0 | 550.0 | 3.61× faster |
| broadcast arrays | 3 elements | 930.0 | 257.0 | 3.62× faster |
| broadcast arrays | 1,024 elements | 943.0 | 260.0 | 3.63× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,000.0 | 1,100.0 | 3.64× faster |
| rad2deg | 1,024 elements | 1,202.2 | 330.6 | 3.64× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 477.1 | 130.6 | 3.65× faster |
| broadcast to | 3 elements | 1,781.5 | 486.5 | 3.66× faster |
| expand dims | 1,024 elements | 1,174.5 | 320.5 | 3.66× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| expand dims | 3 elements | 1,186.5 | 323.0 | 3.67× faster |
| broadcast to | 1,024 elements | 1,777.0 | 483.5 | 3.68× faster |
| meshgrid | two 3-element vectors | 7,219.5 | 1,955.0 | 3.69× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,700.0 | 1,000.0 | 3.70× faster |
| 3D vector subtraction | existing row, tuple as left operand | 465.3 | 125.7 | 3.70× faster |
| linspace: dtype=bool | 512 samples | 3,890.0 | 1,050.0 | 3.70× faster |
| linspace: array endpoints, axis=1 | 512 samples | 13,045.0 | 3,500.0 | 3.73× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 449.9 | 120.2 | 3.74× faster |
| radians | 1,024 elements | 1,192.8 | 318.5 | 3.75× faster |
| array equal | 3 elements | 930.5 | 248.0 | 3.75× faster |
| full like | 3 elements | 633.0 | 168.5 | 3.76× faster |
| integer operator.matmul | 3 elements, int64 | 471.1 | 125.3 | 3.76× faster |
| sum function: axis=(0,2), dtype=float64, out, where mask | 512 × 4 × 3, float64 | 55,260.0 | 14,625.0 | 3.78× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,800.0 | 1,000.0 | 3.80× faster |
| 3D vector addition | existing row, tuple as right operand | 469.4 | 123.3 | 3.81× faster |
| 2D vector addition | existing row, tuple as right operand | 470.1 | 123.4 | 3.81× faster |
| zeros like: dtype=int | 512 elements | 1,030.0 | 270.0 | 3.81× faster |
| zeros like: dtype=bool | 512 elements | 920.0 | 240.0 | 3.83× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 15,970.0 | 4,160.0 | 3.84× faster |
| integer operator.true divide | 3 elements, int64 | 534.8 | 139.0 | 3.85× faster |
| Array method: min | 3 elements | 415.7 | 108.0 | 3.85× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 476.1 | 123.5 | 3.86× faster |
| Array method: sum | 3 elements | 428.6 | 110.7 | 3.87× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,300.0 | 850.0 | 3.88× faster |
| take | 3 elements | 671.0 | 172.0 | 3.90× faster |
| matmul | 1,024 elements | 886.9 | 225.0 | 3.94× faster |
| round | 1,024 elements | 877.9 | 222.5 | 3.95× faster |
| integer divide | 3 elements, int64 | 539.0 | 136.6 | 3.95× faster |
| zeros like: dtype=bool | 8 elements | 830.0 | 210.0 | 3.95× faster |
| integer true divide | 3 elements, int64 | 538.0 | 136.1 | 3.95× faster |
| zeros like: dtype=float | 512 elements | 1,030.0 | 260.0 | 3.96× faster |
| linspace: retstep=True | 512 samples | 3,330.0 | 835.0 | 3.99× faster |
| around | 1,024 elements | 935.5 | 234.5 | 3.99× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,800.0 | 950.0 | 4.00× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,000.0 | 1,000.0 | 4.00× faster |
| zeros like: dtype=float | 8 elements | 850.0 | 210.0 | 4.05× faster |
| coplanar | 1,024 points | 723,057.5 | 178,283.5 | 4.06× faster |
| Array method: max | 3 elements | 424.1 | 104.4 | 4.06× faster |
| isposinf | 1,024 elements | 1,652.0 | 405.5 | 4.07× faster |
| Array method: any | 1,024 elements | 875.5 | 214.5 | 4.08× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,300.0 | 800.0 | 4.12× faster |
| full | 3 elements | 507.0 | 122.5 | 4.14× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,150.0 | 1,000.0 | 4.15× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,800.0 | 900.0 | 4.22× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,800.0 | 900.0 | 4.22× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| repeat | 3 elements | 644.0 | 152.5 | 4.22× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 27,844.9 | 6,560.0 | 4.24× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,400.0 | 800.0 | 4.25× faster |
| interp | 3 elements | 572.5 | 134.0 | 4.27× faster |
| zeros like: dtype=int | 8 elements | 855.0 | 200.0 | 4.28× faster |
| interp.unordered | 3 elements | 583.5 | 135.5 | 4.31× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,600.0 | 600.0 | 4.33× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,600.0 | 600.0 | 4.33× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,900.0 | 900.0 | 4.33× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,900.0 | 900.0 | 4.33× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,900.0 | 900.0 | 4.33× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,350.0 | 1,000.0 | 4.35× faster |
| linspace: endpoint=False | 512 samples | 3,005.0 | 675.0 | 4.45× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,250.0 | 500.0 | 4.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,050.0 | 900.0 | 4.50× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,150.0 | 700.0 | 4.50× faster |
| ones | 3 elements | 568.1 | 125.6 | 4.52× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,100.0 | 900.0 | 4.56× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,100.0 | 900.0 | 4.56× faster |
| clip | 1,024 elements | 1,666.7 | 358.3 | 4.65× faster |
| argwhere | 1,024 elements | 3,677.4 | 789.8 | 4.66× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,715.0 | 6,140.0 | 4.68× faster |
| operator.matmul | 3 elements | 435.5 | 91.5 | 4.76× faster |
| dot | 1,024 elements | 792.5 | 165.3 | 4.79× faster |
| sum function: out | 512 × 4 × 3, float64 | 28,079.9 | 5,850.0 | 4.80× faster |
| sum method: out | 512 × 4 × 3, float64 | 27,120.0 | 5,615.0 | 4.83× faster |
| 2D vector cross product | pre-existing rows | 348.3 | 72.1 | 4.83× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 27,345.0 | 5,645.0 | 4.84× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,900.0 | 800.0 | 4.88× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,900.0 | 800.0 | 4.88× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,950.0 | 800.0 | 4.94× faster |
| ptp | 1,024 elements | 1,709.5 | 346.0 | 4.94× faster |
| dot | 3 elements | 360.1 | 72.8 | 4.95× faster |
| operator.matmul | 1,024 elements | 874.5 | 175.5 | 4.98× faster |
| 3D vector dot product | pre-existing rows | 371.1 | 73.9 | 5.02× faster |
| 2D vector dot product | pre-existing rows | 367.3 | 72.7 | 5.05× faster |
| inner | 1,024 elements | 918.0 | 180.0 | 5.10× faster |
| sum method: where mask | 512 × 4 × 3, float64 | 50,120.0 | 9,655.0 | 5.19× faster |
| array | 1,024 elements | 18,482.0 | 3,517.2 | 5.25× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,105.0 | 210.0 | 5.26× faster |
| hstack | 3 elements | 913.8 | 172.8 | 5.29× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 29,545.0 | 5,580.0 | 5.29× faster |
| squared length | 1,024 elements | 825.2 | 155.3 | 5.31× faster |
| argsort | 3 elements, non-monotonic | 954.0 | 179.5 | 5.31× faster |
| ravel multi index | 1,024 elements | 3,779.5 | 708.5 | 5.33× faster |
| std | 1,024 elements | 6,075.0 | 1,136.0 | 5.35× faster |
| zeros like | 1,024 elements | 1,010.5 | 187.4 | 5.39× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,995.0 | 2,030.0 | 5.42× faster |
| sum function: where mask | 512 × 4 × 3, float64 | 54,480.0 | 10,050.0 | 5.42× faster |
| squared length | 3 elements | 398.3 | 73.4 | 5.43× faster |
| 2D vector squared length | pre-existing rows | 392.8 | 72.1 | 5.45× faster |
| Array method: mean | 1,024 elements | 1,596.0 | 292.5 | 5.46× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,785.0 | 1,970.0 | 5.47× faster |
| inner | 3 elements | 501.5 | 91.5 | 5.48× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,800.0 | 1,970.0 | 5.48× faster |
| 3D vector squared length | pre-existing rows | 385.6 | 69.8 | 5.52× faster |
| diagflat | 32 elements | 2,611.0 | 468.5 | 5.57× faster |
| indices | 2 × 2 | 1,686.0 | 294.0 | 5.73× faster |
| mean method: axis=(0,2), dtype=float64, out, where mask | 512 × 4 × 3, float64 | 85,525.0 | 14,815.0 | 5.77× faster |
| searchsorted | 3 elements | 660.5 | 113.5 | 5.82× faster |
| around | 3 elements | 731.0 | 125.0 | 5.85× faster |
| random.uniform | 3 elements | 1,205.5 | 204.0 | 5.91× faster |
| isclose | 1,024 elements | 10,708.5 | 1,806.5 | 5.93× faster |
| mean method: where mask | 512 × 4 × 3, float64 | 88,030.0 | 14,845.0 | 5.93× faster |
| amin | 1,024 elements | 1,027.8 | 172.3 | 5.97× faster |
| outer | 3 elements | 1,217.5 | 204.0 | 5.97× faster |
| mean function: where mask | 512 × 4 × 3, float64 | 88,129.9 | 14,750.0 | 5.97× faster |
| amax | 1,024 elements | 1,032.2 | 172.4 | 5.99× faster |
| unique: return index | 8 elements | 2,945.0 | 490.0 | 6.01× faster |
| mean function: axis=(0,2), dtype=float64, out, where mask | 512 × 4 × 3, float64 | 89,055.0 | 14,770.0 | 6.03× faster |
| Array method: all | 3 elements | 672.1 | 109.9 | 6.12× faster |
| linspace: dtype=float64 | 8 samples | 2,890.0 | 470.0 | 6.15× faster |
| interp.unordered | 1,024 elements | 42,633.5 | 6,926.0 | 6.16× faster |
| Array method: mean | 3 elements | 1,423.5 | 228.5 | 6.23× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,140.0 | 180.0 | 6.33× faster |
| mean method: axis=(0,2), dtype=float64, out, where mask | 8 × 4 × 3, float64 | 6,890.0 | 1,080.0 | 6.38× faster |
| linspace: dtype=int64 | 8 samples | 3,330.0 | 520.0 | 6.40× faster |
| tile | 1,024 elements | 2,269.5 | 352.5 | 6.44× faster |
| round | 3 elements | 708.4 | 108.2 | 6.55× faster |
| argmin | 1,024 elements | 1,087.0 | 166.0 | 6.55× faster |
| zeros like | 3 elements | 704.2 | 106.5 | 6.61× faster |
| diagflat | 3 elements | 2,351.5 | 352.5 | 6.67× faster |
| linspace: dtype=bool | 8 samples | 3,285.0 | 490.0 | 6.70× faster |
| ones like | 3 elements | 840.0 | 125.0 | 6.72× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,360.0 | 200.0 | 6.80× faster |
| fabs | 1,024 elements | 2,371.5 | 343.5 | 6.90× faster |
| isneginf | 3 elements | 881.0 | 127.0 | 6.94× faster |
| mean method: where mask | 8 × 4 × 3, float64 | 7,290.0 | 1,050.0 | 6.94× faster |
| cumsum | 3 elements | 1,052.5 | 150.0 | 7.02× faster |
| mean function: axis=(0,2), dtype=float64, out, where mask | 8 × 4 × 3, float64 | 7,335.0 | 1,040.0 | 7.05× faster |
| sum | 1,024 elements | 1,128.9 | 158.7 | 7.11× faster |
| allclose | 1,024 elements | 11,922.0 | 1,645.0 | 7.25× faster |
| linspace: endpoint=False | 8 samples | 2,450.0 | 335.0 | 7.31× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,390.0 | 190.0 | 7.32× faster |
| linspace: retstep=True | 8 samples | 2,880.0 | 390.0 | 7.38× faster |
| mean function: where mask | 8 × 4 × 3, float64 | 7,835.0 | 1,010.0 | 7.76× faster |
| argmin | 3 elements | 803.0 | 101.5 | 7.91× faster |
| argmax | 3 elements | 812.5 | 102.5 | 7.93× faster |
| 2D vector squared distance | pre-existing rows | 610.1 | 76.2 | 8.01× faster |
| 3D vector squared distance | pre-existing rows | 610.8 | 75.7 | 8.07× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,700.1 | 800.0 | 8.38× faster |
| isposinf | 3 elements | 1,093.5 | 130.0 | 8.41× faster |
| interp.periodic | 3 elements | 5,752.5 | 679.5 | 8.47× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,480.0 | 290.0 | 8.55× faster |
| nansum | 1,024 elements, finite/NaN | 4,637.0 | 538.0 | 8.62× faster |
| ptp | 3 elements | 1,406.5 | 163.0 | 8.63× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,950.0 | 800.0 | 8.69× faster |
| cross | 1,024 × 3 | 17,060.0 | 1,936.9 | 8.81× faster |
| roll | 1,024 elements | 4,722.5 | 534.0 | 8.84× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,200.0 | 700.0 | 8.86× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,300.0 | 700.0 | 9.00× faster |
| squared distance | 3 elements | 648.7 | 71.9 | 9.02× faster |
| mean | 1,024 elements | 1,975.5 | 215.5 | 9.17× faster |
| prod | 3 elements | 950.0 | 101.0 | 9.41× faster |
| unique: axis=0, return counts | 512 × 2 | 133,449.9 | 14,180.0 | 9.41× faster |
| linalg.norm | 3 elements | 757.4 | 80.1 | 9.46× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,700.0 | 700.0 | 9.57× faster |
| 3D vector length (norm) | pre-existing rows | 758.0 | 79.1 | 9.58× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,500.0 | 260.0 | 9.62× faster |
| any | 3 elements | 1,329.0 | 138.0 | 9.63× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,760.0 | 180.0 | 9.78× faster |
| unique: axis=0, return index | 512 × 2 | 146,410.0 | 14,880.0 | 9.84× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 9,015.0 | 915.0 | 9.85× faster |
| 2D vector length (norm) | pre-existing rows | 797.6 | 79.1 | 10.08× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 147,464.9 | 14,410.0 | 10.23× faster |
| 2D vector distance | pre-existing rows | 1,100.3 | 106.9 | 10.29× faster |
| amax | 3 elements | 924.3 | 87.9 | 10.52× faster |
| argwhere | 3 elements | 1,564.2 | 148.5 | 10.53× faster |
| 3D vector distance | pre-existing rows | 1,087.4 | 102.0 | 10.66× faster |
| sum | 3 elements | 998.8 | 93.3 | 10.71× faster |
| amin | 3 elements | 915.7 | 85.5 | 10.71× faster |
| any | 1,024 elements | 1,496.0 | 139.5 | 10.72× faster |
| distance | 3 elements | 1,103.1 | 101.8 | 10.84× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,140.0 | 190.0 | 11.26× faster |
| clip | 3 elements | 1,339.7 | 116.3 | 11.52× faster |
| normalize | 3 elements | 1,175.1 | 100.9 | 11.65× faster |
| unique: return counts | 8 elements | 5,320.0 | 455.0 | 11.69× faster |
| 3D vector normalization | pre-existing rows | 1,189.1 | 101.2 | 11.75× faster |
| random.randint | 3 elements | 2,904.5 | 244.0 | 11.90× faster |
| linalg.det | 3 × 3 | 1,476.6 | 124.0 | 11.91× faster |
| 2D vector normalization | pre-existing rows | 1,198.3 | 100.3 | 11.95× faster |
| linspace | 3 elements | 2,617.4 | 210.6 | 12.43× faster |
| determinant | 3 × 3 | 1,548.9 | 124.6 | 12.43× faster |
| mean | 3 elements | 1,750.5 | 135.0 | 12.97× faster |
| tile | 3 elements | 2,012.0 | 155.0 | 12.98× faster |
| all | 3 elements | 1,161.0 | 89.4 | 12.99× faster |
| unique: return index, return counts, return inverse | 8 elements | 9,170.0 | 680.0 | 13.49× faster |
| linspace: array endpoints, axis=1 | 8 samples | 8,430.0 | 605.0 | 13.93× faster |
| nansum | 3 elements, finite/NaN | 2,408.0 | 165.0 | 14.59× faster |
| roll | 3 elements | 4,785.5 | 308.0 | 15.54× faster |
| nanmax | 3 elements, finite/NaN | 1,639.5 | 93.5 | 17.53× faster |
| nanmin | 3 elements, finite/NaN | 1,665.0 | 92.0 | 18.10× faster |
| unique | 3 elements | 5,000.0 | 232.8 | 21.48× faster |
| unique: axis=0, return index | 8 × 2 | 17,110.0 | 660.0 | 25.92× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 22,015.0 | 810.0 | 27.18× faster |
| unique: axis=0, return counts | 8 × 2 | 19,100.0 | 670.0 | 28.51× faster |
| coplanar | 4 points | 14,522.0 | 493.5 | 29.43× faster |
| isclose | 3 elements | 8,481.0 | 269.0 | 31.53× faster |
| std | 3 elements | 5,203.0 | 159.0 | 32.72× faster |
| allclose | 3 elements | 9,633.5 | 147.5 | 65.31× faster |
| cross | 3 elements | 10,984.0 | 102.8 | 106.85× faster |
| 3D vector cross product | pre-existing rows | 11,751.0 | 103.4 | 113.65× faster |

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

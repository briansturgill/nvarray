# nvarray full benchmark (aarch64, linux)

**2026-12-16 00:33 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1972/1997**
Median nvarray vs NumPy: **2.14× faster** · Average nvarray vs NumPy: **3.70× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| 2D less equal with broadcast output **NumPy wins** | 8 × 3, int64/float64, reversed inputs, strided output | 1,400.0 | 4,800.0 | 3.43× slower |
| Output reuse: log1p **NumPy wins** | 512 × 3, float64 | 6,576.8 | 21,197.9 | 3.22× slower |
| sum function: dtype=bool **NumPy wins** | 8 × 4 × 3, float64 | 1,755.0 | 3,820.0 | 2.18× slower |
| Output reuse: arctan **NumPy wins** | 512 × 3, float64 | 4,807.9 | 8,182.7 | 1.70× slower |
| Output reuse: trunc **NumPy wins** | 512 × 3, float64 | 494.1 | 820.2 | 1.66× slower |
| Output reuse: arcsinh **NumPy wins** | 512 × 3, float64 | 9,808.4 | 14,196.2 | 1.45× slower |
| 2D log10 finite-domain **NumPy wins** | 48 × 64, float64, reversed | 16,800.0 | 22,750.0 | 1.35× slower |
| Output reuse: expm1 **NumPy wins** | 512 × 3, float64 | 4,980.8 | 6,502.7 | 1.31× slower |
| Output reuse: exp **NumPy wins** | 512 × 3, float64 | 4,580.5 | 5,978.9 | 1.31× slower |
| Output reuse: arcsin **NumPy wins** | 512 × 3, float64 | 6,161.7 | 7,905.9 | 1.28× slower |
| 2D negative-stride slice assignment **NumPy wins** | 8 × 12, float64, reversed | 700.0 | 750.5 | 1.07× slower |
| Arguments: asarray copy **NumPy wins** | 512 × 3, float64 | 148.3 | 158.1 | 1.07× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 57.9 | 60.4 | 1.04× slower |
| asarray **NumPy wins** | 1,024 elements | 57.4 | 59.4 | 1.03× slower |
| asarray **NumPy wins** | 3 elements | 57.4 | 58.9 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 57.9 | 59.4 | 1.03× slower |
| Array method: tobytes **NumPy wins** | 1,024 elements | 198.1 | 199.9 | 1.01× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 51.6 | 51.7 | 1.00× slower |
| Array method: tolist **NumPy wins** | 3 elements | 118.3 | 118.4 | 1.00× slower |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 1,100.0 | same speed |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 800.0 | 800.0 | same speed |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 800.0 | 800.0 | same speed |
| in-place power | 3 elements | 692.0 | 692.0 | same speed |
| Arguments: array copy | 512 × 3, float64 | 158.1 | 158.1 | same speed |
| Output reuse: sqrt | 512 × 3, float64 | 691.8 | 691.8 | same speed |
| Array method: tolist.rows | 1,024 × 3 float64 | 81,410.0 | 78,626.8 | 1.04× faster |
| Array protocol: len | 1,024 int64 elements | 53.5 | 51.3 | 1.04× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 69,977.3 | 66,035.1 | 1.06× faster |
| Output reuse: sinh | 512 × 3, float64 | 9,012.8 | 8,489.1 | 1.06× faster |
| Array protocol: reversed | 3 int64 elements | 258.2 | 241.2 | 1.07× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 1,100.0 | 1.09× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 1,100.0 | 1.09× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 1,100.0 | 1.09× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,200.0 | 1,100.0 | 1.09× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,037.1 | 949.2 | 1.09× faster |
| Array method: tobytes | 3 elements | 90.2 | 82.4 | 1.09× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 1,000.0 | 1.10× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 1,000.0 | 1.10× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 1,000.0 | 1.10× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 1,000.0 | 1.10× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 999.9 | 1.10× faster |
| Arguments: array copy | 8 × 3, float64 | 153.2 | 138.4 | 1.11× faster |
| Arguments: asarray copy | 8 × 3, float64 | 153.2 | 138.4 | 1.11× faster |
| Array method: transpose | 1,024 elements | 183.8 | 164.5 | 1.12× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 900.0 | 800.0 | 1.12× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 1,050.0 | 1.14× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,200.0 | 1,050.0 | 1.14× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 612.7 | 533.7 | 1.15× faster |
| sqrt out | 512 elements | 425.0 | 370.0 | 1.15× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,150.0 | 1,000.0 | 1.15× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 950.0 | 1.16× faster |
| Array method: tolist.rows | 3 × 3 float64 | 196.7 | 169.5 | 1.16× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 2,300.0 | 1.17× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 2,300.0 | 1.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,000.0 | 850.0 | 1.18× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 8,600.0 | 7,300.0 | 1.18× faster |
| atleast 1d | 3 elements | 174.2 | 147.5 | 1.18× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,300.0 | 1,100.0 | 1.18× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,300.0 | 1,100.0 | 1.18× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 950.0 | 800.0 | 1.19× faster |
| Arguments: astype copy | 512 × 3, float64 | 187.8 | 158.1 | 1.19× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 1,000.0 | 1.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,400.0 | 7,000.0 | 1.20× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 1,000.0 | 1.20× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 1,000.0 | 1.20× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,200.0 | 1,000.0 | 1.20× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 1,000.0 | 1.20× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,200.0 | 999.9 | 1.20× faster |
| Output reuse: sign | 512 × 3, float64 | 830.2 | 691.7 | 1.20× faster |
| arange | 1,024 elements | 530.5 | 441.2 | 1.20× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,258.2 | 1,044.0 | 1.21× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 150.1 | 124.4 | 1.21× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,150.0 | 950.0 | 1.21× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 850.0 | 700.0 | 1.21× faster |
| Arguments: astype copy | 8 × 3, float64 | 168.0 | 138.3 | 1.21× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 2,300.0 | 1.22× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 2,300.0 | 1.22× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 900.0 | 1.22× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 900.0 | 1.22× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 900.0 | 1.22× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 899.9 | 1.22× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 899.9 | 1.22× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,003.1 | 820.2 | 1.22× faster |
| Array method: transpose | 3 elements | 192.8 | 157.6 | 1.22× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 1,300.0 | 1.23× faster |
| Arguments: fromiter count | 512 Python integers | 6,917.7 | 5,618.2 | 1.23× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 59,151.6 | 47,994.8 | 1.23× faster |
| Array method: reshape | 1,024 elements | 160.0 | 129.5 | 1.24× faster |
| in-place mod | 1,024 elements | 2,076.0 | 1,680.0 | 1.24× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 73,404.2 | 59,292.3 | 1.24× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,300.0 | 1,050.0 | 1.24× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,000.0 | 800.0 | 1.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,000.0 | 800.0 | 1.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,000.0 | 800.0 | 1.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,000.0 | 800.0 | 1.25× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,250.0 | 1,000.0 | 1.25× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 1,000.0 | 800.0 | 1.25× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 1,000.0 | 800.0 | 1.25× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 1,000.0 | 800.0 | 1.25× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 869.6 | 691.8 | 1.26× faster |
| Output reuse: arctan | 8 × 3, float64 | 336.0 | 266.9 | 1.26× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 950.0 | 1.26× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 950.0 | 1.26× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 950.0 | 1.26× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 2,600.0 | 1.27× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 1,100.0 | 1.27× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 1,100.0 | 1.27× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 1,100.0 | 1.27× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,400.0 | 1,100.0 | 1.27× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 1,100.0 | 1.27× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,200.0 | 2,500.0 | 1.28× faster |
| Array method: ravel | 3 elements | 107.3 | 83.5 | 1.29× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 900.0 | 700.0 | 1.29× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 900.0 | 700.0 | 1.29× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 900.0 | 700.0 | 1.29× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| in-place bitwise and | 3 elements | 890.0 | 692.0 | 1.29× faster |
| in-place bitwise xor | 3 elements | 890.0 | 692.0 | 1.29× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,350.5 | 1,050.0 | 1.29× faster |
| zeros | 1,024 elements | 183.5 | 142.6 | 1.29× faster |
| Array method: ravel | 1,024 elements | 107.1 | 83.2 | 1.29× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 9,800.0 | 7,600.5 | 1.29× faster |
| Array method: tolist | 1,024 elements | 16,578.0 | 12,850.6 | 1.29× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 2,400.0 | 1.29× faster |
| concatenate | 3 elements | 378.1 | 292.5 | 1.29× faster |
| in-place power | 1,024 elements | 1,087.0 | 840.0 | 1.29× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 850.0 | 1.29× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 1,100.0 | 850.0 | 1.29× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,050.0 | 2,350.0 | 1.30× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 1,000.0 | 1.30× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 1,000.0 | 1.30× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 1,000.0 | 1.30× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 1,000.0 | 1.30× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,300.0 | 1,000.0 | 1.30× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 1,000.0 | 1.30× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 1,000.0 | 1.30× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 1,000.0 | 1.30× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,300.0 | 1,000.0 | 1.30× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 1,000.0 | 1.30× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,300.0 | 1,000.0 | 1.30× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 1,000.0 | 1.30× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 2,300.0 | 1.30× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 2,300.0 | 1.30× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,400.0 | 2,600.0 | 1.31× faster |
| Output reuse: isinf | 512 × 3, float64 | 415.1 | 316.3 | 1.31× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,116.7 | 850.0 | 1.31× faster |
| Output reuse: degrees | 8 × 3, float64 | 286.6 | 217.4 | 1.32× faster |
| Output reuse: exp | 8 × 3, float64 | 326.2 | 247.0 | 1.32× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,126.5 | 849.8 | 1.33× faster |
| operator.divmod | 1,024 elements | 1,815.5 | 1,363.8 | 1.33× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 900.0 | 1.33× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 900.0 | 1.33× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,200.0 | 2,400.0 | 1.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 900.0 | 1.33× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 800.0 | 600.0 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 800.0 | 600.0 | 1.33× faster |
| Output reuse: logical not | 8 × 3, float64 | 276.7 | 207.5 | 1.33× faster |
| maximum | 1,024 elements | 420.2 | 314.7 | 1.34× faster |
| nvarray | 3 elements | 120.9 | 90.2 | 1.34× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 8,200.5 | 6,100.0 | 1.34× faster |
| multiply | 1,024 elements | 419.4 | 311.6 | 1.35× faster |
| Output reuse: arcsin | 8 × 3, float64 | 345.9 | 256.9 | 1.35× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,100.0 | 2,300.0 | 1.35× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,350.0 | 1,000.0 | 1.35× faster |
| true divide | 1,024 elements | 422.6 | 313.0 | 1.35× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 12,480.1 | 9,230.1 | 1.35× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,300.0 | 1,700.0 | 1.35× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,300.0 | 1,700.0 | 1.35× faster |
| in-place mod | 3 elements | 939.0 | 692.0 | 1.36× faster |
| in-place left shift | 3 elements | 939.0 | 692.0 | 1.36× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 8,300.0 | 6,100.0 | 1.36× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,162.5 | 854.0 | 1.36× faster |
| minimum | 1,024 elements | 425.6 | 312.6 | 1.36× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 1,100.0 | 1.36× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 1,100.0 | 1.36× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 1,100.0 | 1.36× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 1,100.0 | 1.36× faster |
| empty | 3 elements | 112.9 | 82.7 | 1.37× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,550.5 | 2,600.0 | 1.37× faster |
| divide | 1,024 elements | 445.2 | 325.9 | 1.37× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 10,250.5 | 7,500.0 | 1.37× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 12,610.1 | 9,220.1 | 1.37× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,300.0 | 950.0 | 1.37× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 950.0 | 1.37× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 950.0 | 1.37× faster |
| subtract | 1,024 elements | 406.2 | 296.6 | 1.37× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,100.0 | 800.0 | 1.38× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 2,400.0 | 1.38× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,650.0 | 1,200.0 | 1.38× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 326.2 | 237.2 | 1.38× faster |
| in-place floor divide | 3 elements | 1,087.0 | 790.1 | 1.38× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 10,900.0 | 7,900.0 | 1.38× faster |
| Arguments: fromiter count | 8 Python integers | 518.8 | 375.5 | 1.38× faster |
| add | 1,024 elements | 423.0 | 305.2 | 1.39× faster |
| float64 | scalar 3 | 111.3 | 80.2 | 1.39× faster |
| divmod | 1,024 elements | 4,846.1 | 3,491.2 | 1.39× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,250.0 | 900.0 | 1.39× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,250.0 | 900.0 | 1.39× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,250.0 | 900.0 | 1.39× faster |
| empty | 1,024 elements | 140.0 | 100.7 | 1.39× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 4,600.0 | 3,300.0 | 1.39× faster |
| Output reuse: radians | 8 × 3, float64 | 296.5 | 212.5 | 1.40× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,175.0 | 840.0 | 1.40× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,400.0 | 1,000.0 | 1.40× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,400.0 | 1,000.0 | 1.40× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 1,000.0 | 1.40× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,400.0 | 1,000.0 | 1.40× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 1,000.0 | 1.40× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 1,000.0 | 1.40× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,400.0 | 1,000.0 | 1.40× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,400.0 | 1,000.0 | 1.40× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,400.0 | 1,000.0 | 1.40× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,500.0 | 1.40× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,400.0 | 999.9 | 1.40× faster |
| Output reuse: divmod | 8 × 3, float64 | 721.4 | 513.9 | 1.40× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,327.8 | 5,208.0 | 1.41× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 2,200.0 | 1.41× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,700.0 | 1.41× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 850.0 | 1.41× faster |
| hypot | 1,024 elements | 3,998.0 | 2,825.9 | 1.41× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,700.0 | 1,900.0 | 1.42× faster |
| Output reuse: square | 8 × 3, float64 | 266.9 | 187.7 | 1.42× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 12,645.2 | 8,885.1 | 1.42× faster |
| flip | 3 elements | 343.9 | 241.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,000.0 | 700.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,000.0 | 700.0 | 1.43× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,000.0 | 2,800.0 | 1.43× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| Output reuse: isfinite | 512 × 3, float64 | 395.3 | 276.7 | 1.43× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 699.9 | 1.43× faster |
| sqrt | 1,024 elements | 518.9 | 361.8 | 1.43× faster |
| zeros | 3 elements | 122.1 | 85.0 | 1.44× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,150.0 | 800.0 | 1.44× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,150.0 | 800.0 | 1.44× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,300.0 | 1,600.0 | 1.44× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 4,900.5 | 3,400.0 | 1.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,300.0 | 900.0 | 1.44× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 900.0 | 1.44× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,800.0 | 1.44× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 900.0 | 1.44× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,300.0 | 900.0 | 1.44× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,900.0 | 2,700.0 | 1.44× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,300.0 | 900.0 | 1.44× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,300.0 | 900.0 | 1.44× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,300.0 | 900.0 | 1.44× faster |
| sign | 1,024 elements | 669.8 | 462.8 | 1.45× faster |
| Output reuse: floor | 8 × 3, float64 | 271.8 | 187.8 | 1.45× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,450.0 | 1.45× faster |
| Array method: reshape | 3 elements | 156.3 | 107.8 | 1.45× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,450.0 | 1,000.0 | 1.45× faster |
| random.seed | seed value | 1,166.9 | 804.7 | 1.45× faster |
| frombuffer.writable | 1,024 elements | 173.9 | 119.9 | 1.45× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 13,800.0 | 9,500.5 | 1.45× faster |
| bincount | 3 elements | 226.6 | 155.9 | 1.45× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,200.0 | 2,200.0 | 1.45× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 2,200.0 | 1.45× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 1,100.0 | 1.45× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,650.0 | 1.45× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,500.0 | 2,400.0 | 1.46× faster |
| Output reuse: multiply | 512 × 3, float64 | 563.3 | 385.4 | 1.46× faster |
| nvarray | 1,024 elements | 183.0 | 125.2 | 1.46× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 9,800.0 | 6,700.0 | 1.46× faster |
| squeeze | 1 × 3 | 236.0 | 161.3 | 1.46× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,658.3 | 1,814.7 | 1.46× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,100.0 | 750.0 | 1.47× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,500.0 | 1.47× faster |
| integer floor divide | 1,024 elements, int64 | 1,093.7 | 744.4 | 1.47× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 711.6 | 484.3 | 1.47× faster |
| Array method: prod | 1,024 elements | 1,684.2 | 1,145.1 | 1.47× faster |
| Output reuse: signbit | 8 × 3, float64 | 276.7 | 187.8 | 1.47× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 950.0 | 1.47× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,400.0 | 950.0 | 1.47× faster |
| Array method: flatten | 3 elements | 152.1 | 103.1 | 1.48× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,621.9 | 2,450.9 | 1.48× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 2,300.0 | 1.48× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,550.0 | 2,400.0 | 1.48× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,700.0 | 2,500.0 | 1.48× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,300.0 | 2,900.0 | 1.48× faster |
| Arguments: transpose axes | 512 × 3, float64 | 454.5 | 306.4 | 1.48× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,550.0 | 1.48× faster |
| Output reuse: subtract | 512 × 3, float64 | 573.2 | 385.4 | 1.49× faster |
| Output reuse: signbit | 512 × 3, float64 | 375.5 | 252.0 | 1.49× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 464.5 | 311.3 | 1.49× faster |
| Output reuse: remainder | 512 × 3, float64 | 6,631.1 | 4,437.2 | 1.49× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 805.4 | 538.6 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 900.0 | 600.5 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,200.0 | 800.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,200.0 | 800.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,200.0 | 800.0 | 1.50× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,600.0 | 2,400.0 | 1.50× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,900.0 | 2,600.0 | 1.50× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,350.0 | 900.0 | 1.50× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,500.0 | 1,000.0 | 1.50× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,500.0 | 1,000.0 | 1.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,200.0 | 800.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,350.0 | 900.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,200.0 | 800.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,000.0 | 2,000.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,200.0 | 800.0 | 1.50× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,800.0 | 1,200.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,050.0 | 700.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 900.0 | 600.0 | 1.50× faster |
| Output reuse: log1p | 8 × 3, float64 | 355.8 | 237.2 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 799.9 | 1.50× faster |
| Output reuse: greater equal | 512 × 3, float64 | 533.7 | 355.7 | 1.50× faster |
| iterable | 1,024 elements | 98.0 | 65.3 | 1.50× faster |
| flip | 1,024 elements | 366.2 | 243.5 | 1.50× faster |
| operator.floordiv | 1,024 elements | 1,108.0 | 734.2 | 1.51× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 10,000.0 | 6,600.0 | 1.52× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 5,000.0 | 3,300.0 | 1.52× faster |
| Output reuse: isnan | 512 × 3, float64 | 479.3 | 316.3 | 1.52× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 464.5 | 306.4 | 1.52× faster |
| remainder | 1,024 elements | 4,219.9 | 2,782.2 | 1.52× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 820.2 | 538.6 | 1.52× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,747.4 | 1,803.5 | 1.52× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,200.0 | 2,100.0 | 1.52× faster |
| concatenate | 1,024 elements | 659.2 | 432.0 | 1.53× faster |
| sin out | 8 elements | 290.0 | 190.0 | 1.53× faster |
| Output reuse: rint | 512 × 3, float64 | 415.1 | 271.8 | 1.53× faster |
| array | 3 elements | 205.2 | 134.2 | 1.53× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,200.0 | 3,400.0 | 1.53× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,700.0 | 1.53× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,600.0 | 1,700.0 | 1.53× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,700.0 | 1.53× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 4,600.0 | 3,000.0 | 1.53× faster |
| integer mod | 1,024 elements, int64 | 1,523.9 | 993.2 | 1.53× faster |
| integer operator.not equal | 1,024 elements, int64 | 396.3 | 258.2 | 1.53× faster |
| Output reuse: floor | 512 × 3, float64 | 425.0 | 276.7 | 1.54× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,000.0 | 1,950.0 | 1.54× faster |
| count nonzero | 1,024 elements | 473.6 | 307.8 | 1.54× faster |
| random.rand | 1,024 elements | 3,241.1 | 2,102.4 | 1.54× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,700.0 | 2,400.0 | 1.54× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,250.0 | 5,350.0 | 1.54× faster |
| Output reuse: equal | 512 × 3, float64 | 533.7 | 345.8 | 1.54× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,700.0 | 1,100.0 | 1.55× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,700.0 | 1,100.0 | 1.55× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,700.0 | 1,100.0 | 1.55× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,700.0 | 1,100.0 | 1.55× faster |
| Output reuse: log | 8 × 3, float64 | 336.0 | 217.4 | 1.55× faster |
| Output reuse: log2 | 8 × 3, float64 | 336.0 | 217.4 | 1.55× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,090.0 | 705.0 | 1.55× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 405.2 | 261.9 | 1.55× faster |
| var | 1,024 elements | 5,349.4 | 3,453.1 | 1.55× faster |
| fabs | 3 elements | 216.3 | 139.5 | 1.55× faster |
| vecdot | 1,024 elements | 755.2 | 486.9 | 1.55× faster |
| Arguments: bincount weights | 512 elements | 820.2 | 528.7 | 1.55× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,700.0 | 5,600.0 | 1.55× faster |
| Output reuse: ceil | 512 × 3, float64 | 429.9 | 276.7 | 1.55× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,400.0 | 900.5 | 1.55× faster |
| var | 3 elements | 4,631.9 | 2,978.1 | 1.56× faster |
| Output reuse: isnan | 8 × 3, float64 | 276.7 | 177.9 | 1.56× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,400.0 | 900.0 | 1.56× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 900.0 | 1.56× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 900.0 | 1.56× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,800.0 | 1,800.0 | 1.56× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,400.0 | 900.0 | 1.56× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,400.0 | 900.0 | 1.56× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,400.0 | 900.0 | 1.56× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,400.0 | 900.0 | 1.56× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,400.0 | 900.0 | 1.56× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,400.0 | 900.0 | 1.56× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,400.0 | 900.0 | 1.56× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,400.0 | 900.0 | 1.56× faster |
| in-place bitwise or | 1,024 elements | 1,383.0 | 889.0 | 1.56× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,400.0 | 899.9 | 1.56× faster |
| arctan | 1,024 elements | 3,307.1 | 2,123.9 | 1.56× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,050.0 | 2,600.0 | 1.56× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,860.1 | 3,760.0 | 1.56× faster |
| Array method: all | 1,024 elements | 733.8 | 470.0 | 1.56× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,250.0 | 800.0 | 1.56× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,500.0 | 1,600.0 | 1.56× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,250.0 | 800.0 | 1.56× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,250.0 | 800.0 | 1.56× faster |
| Arguments: astype dtype | 8 × 3, float64 | 247.1 | 158.1 | 1.56× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,250.5 | 800.0 | 1.56× faster |
| integer equal | 1,024 elements, int64 | 373.8 | 239.1 | 1.56× faster |
| where(condition): 2d | 8 × 2 | 430.0 | 275.0 | 1.56× faster |
| integer less | 1,024 elements, int64 | 376.0 | 240.4 | 1.56× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,890.0 | 3,760.0 | 1.57× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,350.0 | 1,500.0 | 1.57× faster |
| integer divmod | 1,024 elements, int64 | 1,874.9 | 1,193.3 | 1.57× faster |
| Output reuse: greater | 512 × 3, float64 | 543.5 | 345.9 | 1.57× faster |
| Output reuse: abs | 512 × 3, float64 | 434.8 | 276.7 | 1.57× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 2,100.0 | 1.57× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,300.0 | 2,100.0 | 1.57× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 700.0 | 1.57× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 700.0 | 1.57× faster |
| equal | 1,024 elements | 382.8 | 243.6 | 1.57× faster |
| Output reuse: trunc | 8 × 3, float64 | 326.1 | 207.5 | 1.57× faster |
| power | 3 elements | 244.4 | 155.5 | 1.57× faster |
| integer less equal | 1,024 elements, int64 | 379.9 | 241.7 | 1.57× faster |
| where(condition): 1d | 8 elements | 330.1 | 210.0 | 1.57× faster |
| radians | 3 elements | 210.3 | 133.7 | 1.57× faster |
| unique | 1,024 elements | 7,907.1 | 5,024.9 | 1.57× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,600.0 | 6,100.0 | 1.57× faster |
| float64 | scalar 1,024 | 128.7 | 81.7 | 1.58× faster |
| rad2deg | 3 elements | 210.0 | 133.3 | 1.58× faster |
| less | 1,024 elements | 395.1 | 250.7 | 1.58× faster |
| mod | 3 elements | 244.8 | 155.1 | 1.58× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 3,000.0 | 1,900.0 | 1.58× faster |
| floor divide | 1,024 elements | 4,442.7 | 2,812.5 | 1.58× faster |
| integer remainder | 1,024 elements, int64 | 1,623.0 | 1,027.0 | 1.58× faster |
| greater equal | 1,024 elements | 398.3 | 252.0 | 1.58× faster |
| remainder | 3 elements | 234.7 | 148.4 | 1.58× faster |
| pow | 3 elements | 255.2 | 161.3 | 1.58× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,800.0 | 2,400.0 | 1.58× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 950.0 | 600.0 | 1.58× faster |
| less equal | 1,024 elements | 387.6 | 244.5 | 1.59× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,600.0 | 2,900.0 | 1.59× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,700.0 | 1,700.0 | 1.59× faster |
| mod | 1,024 elements | 4,425.0 | 2,784.8 | 1.59× faster |
| Array method: copy | 3 elements | 159.4 | 100.2 | 1.59× faster |
| Arguments: take clip | 8 × 3, float64 | 691.7 | 434.8 | 1.59× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 345.9 | 217.4 | 1.59× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,550.5 | 6,000.0 | 1.59× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,350.0 | 2,100.0 | 1.60× faster |
| Output reuse: minimum | 512 × 3, float64 | 741.2 | 464.4 | 1.60× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,900.0 | 6,200.0 | 1.60× faster |
| multiply | 3 elements | 234.3 | 146.6 | 1.60× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,200.0 | 2,000.0 | 1.60× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,600.0 | 1,000.0 | 1.60× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,600.0 | 1,000.0 | 1.60× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 750.0 | 1.60× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 1,500.0 | 1.60× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,673.3 | 1,670.1 | 1.60× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,100.0 | 6,300.5 | 1.60× faster |
| Output reuse: left shift | 8 × 3, int64 | 459.5 | 286.6 | 1.60× faster |
| Output reuse: round | 512 × 3, float64 | 840.0 | 523.8 | 1.60× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,041.2 | 4,387.8 | 1.60× faster |
| Output reuse: negative | 512 × 3, float64 | 444.7 | 276.7 | 1.61× faster |
| Output reuse: maximum | 512 × 3, float64 | 731.3 | 454.6 | 1.61× faster |
| isinf | 1,024 elements | 340.0 | 211.3 | 1.61× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,450.0 | 900.5 | 1.61× faster |
| integer greater equal | 1,024 elements, int64 | 384.9 | 238.7 | 1.61× faster |
| subtract | 3 elements | 225.8 | 139.9 | 1.61× faster |
| greater | 1,024 elements | 396.2 | 245.3 | 1.62× faster |
| iterable | 3 elements | 111.3 | 68.8 | 1.62× faster |
| frombuffer | 1,024 elements | 190.8 | 117.9 | 1.62× faster |
| log2 | 1,024 elements | 3,240.3 | 2,002.2 | 1.62× faster |
| Output reuse: expm1 | 8 × 3, float64 | 336.0 | 207.6 | 1.62× faster |
| isnan | 1,024 elements | 332.0 | 204.9 | 1.62× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,057.4 | 652.3 | 1.62× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,549.8 | 954.1 | 1.62× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 1,600.0 | 1.62× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,300.0 | 800.0 | 1.62× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 800.0 | 1.62× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,300.0 | 800.0 | 1.62× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,300.0 | 800.0 | 1.62× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,300.0 | 800.0 | 1.62× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,300.0 | 800.0 | 1.62× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,300.0 | 800.0 | 1.62× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,300.0 | 800.0 | 1.62× faster |
| Array method: flatten | 1,024 elements | 301.3 | 185.4 | 1.63× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,900.5 | 2,400.0 | 1.63× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,059.9 | 3,113.0 | 1.63× faster |
| in-place right shift | 1,024 elements | 1,285.0 | 790.0 | 1.63× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,600.0 | 5,900.0 | 1.63× faster |
| Array protocol: unpickle | 3 int64 elements | 2,461.5 | 1,512.3 | 1.63× faster |
| frombuffer | 3 elements | 192.3 | 117.9 | 1.63× faster |
| bitwise xor | 1,024 elements | 443.9 | 271.9 | 1.63× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 9,650.0 | 5,900.0 | 1.64× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 10,800.0 | 6,600.1 | 1.64× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,650.0 | 1.64× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 10,800.0 | 6,600.0 | 1.64× faster |
| bitwise or | 1,024 elements | 445.3 | 271.9 | 1.64× faster |
| integer greater | 1,024 elements, int64 | 375.8 | 229.2 | 1.64× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,600.0 | 2,800.0 | 1.64× faster |
| Output reuse: negative | 8 × 3, float64 | 276.7 | 168.0 | 1.65× faster |
| Output reuse: sqrt | 8 × 3, float64 | 276.7 | 168.0 | 1.65× faster |
| Output reuse: isinf | 8 × 3, float64 | 276.7 | 168.0 | 1.65× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,800.0 | 1,700.0 | 1.65× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,700.0 | 1.65× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,700.0 | 1.65× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,700.0 | 1.65× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,800.0 | 1,700.0 | 1.65× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,600.0 | 3,400.0 | 1.65× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,800.0 | 1,700.0 | 1.65× faster |
| atleast 1d | 1,024 elements | 205.4 | 124.7 | 1.65× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,200.0 | 7,400.0 | 1.65× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 928.9 | 563.3 | 1.65× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,400.0 | 5,700.0 | 1.65× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,400.5 | 5,700.0 | 1.65× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,300.0 | 2,000.0 | 1.65× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,300.0 | 2,000.0 | 1.65× faster |
| fmax | 3 elements | 249.9 | 151.4 | 1.65× faster |
| fromiter | 3 elements | 2,243.1 | 1,357.7 | 1.65× faster |
| Output reuse: take | 8 × 3, float64 | 948.7 | 573.2 | 1.66× faster |
| Array method: copy | 1,024 elements | 304.9 | 184.1 | 1.66× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,650.0 | 1,600.0 | 1.66× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,650.0 | 1,600.0 | 1.66× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,650.0 | 2,200.0 | 1.66× faster |
| Output reuse: right shift | 8 × 3, int64 | 459.5 | 276.7 | 1.66× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 9,800.0 | 5,900.0 | 1.66× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 509.0 | 306.4 | 1.66× faster |
| logical xor | 1,024 elements | 844.3 | 508.2 | 1.66× faster |
| Arguments: astype dtype | 512 × 3, float64 | 583.0 | 350.8 | 1.66× faster |
| in-place bitwise or | 3 elements | 988.0 | 593.0 | 1.67× faster |
| Output reuse: square | 512 × 3, float64 | 494.1 | 296.5 | 1.67× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,750.0 | 2,250.0 | 1.67× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 900.0 | 1.67× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,500.0 | 3,300.0 | 1.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,500.0 | 900.0 | 1.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,500.0 | 900.0 | 1.67× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,500.0 | 900.0 | 1.67× faster |
| Output reuse: not equal | 512 × 3, float64 | 593.0 | 355.8 | 1.67× faster |
| integer operator.less equal | 1,024 elements, int64 | 407.0 | 243.9 | 1.67× faster |
| bitwise and | 1,024 elements | 453.8 | 271.7 | 1.67× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,863.3 | 4,106.2 | 1.67× faster |
| copysign | 3 elements | 248.4 | 148.5 | 1.67× faster |
| deg2rad | 3 elements | 214.7 | 128.3 | 1.67× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,850.0 | 1,700.0 | 1.68× faster |
| Output reuse: concatenate | 8 × 3, float64 | 513.9 | 306.4 | 1.68× faster |
| Output reuse: invert | 512 × 3, int64 | 513.9 | 306.4 | 1.68× faster |
| signbit | 1,024 elements | 324.1 | 193.0 | 1.68× faster |
| around.decimals | 1,024 elements | 2,192.1 | 1,304.7 | 1.68× faster |
| Arguments: bincount weights | 8 elements | 415.0 | 247.0 | 1.68× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,700.0 | 2,200.0 | 1.68× faster |
| integer not equal | 1,024 elements, int64 | 403.8 | 239.8 | 1.68× faster |
| take | 1,024 elements | 1,366.8 | 811.6 | 1.68× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,200.0 | 1,900.0 | 1.68× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,200.5 | 1,900.0 | 1.68× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,450.0 | 6,200.0 | 1.69× faster |
| Output reuse: log | 512 × 3, float64 | 5,247.5 | 3,113.0 | 1.69× faster |
| operator.left shift | 1,024 elements | 519.4 | 308.1 | 1.69× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,600.0 | 1.69× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,350.0 | 800.0 | 1.69× faster |
| Output reuse: ceil | 8 × 3, float64 | 266.9 | 158.1 | 1.69× faster |
| integer operator.greater equal | 1,024 elements, int64 | 407.3 | 241.0 | 1.69× faster |
| Output reuse: abs | 8 × 3, float64 | 276.7 | 163.1 | 1.70× faster |
| Arguments: empty like shape | 8 × 3, float64 | 360.7 | 212.5 | 1.70× faster |
| Arguments: transpose axes | 8 × 3, float64 | 454.6 | 266.8 | 1.70× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 454.6 | 266.8 | 1.70× faster |
| 2D vector component-wise multiplication | pre-existing rows | 248.2 | 145.5 | 1.71× faster |
| fmin | 1,024 elements | 465.2 | 272.7 | 1.71× faster |
| Output reuse: sign | 8 × 3, float64 | 286.6 | 168.0 | 1.71× faster |
| Arguments: empty like shape | 512 × 3, float64 | 405.2 | 237.2 | 1.71× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,300.0 | 3,100.0 | 1.71× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 8,300.0 | 4,850.5 | 1.71× faster |
| not equal | 1,024 elements | 419.8 | 245.1 | 1.71× faster |
| in-place bitwise and | 1,024 elements | 1,186.0 | 692.0 | 1.71× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,200.0 | 700.0 | 1.71× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,000.5 | 7,000.0 | 1.71× faster |
| in-place left shift | 1,024 elements | 1,185.0 | 691.0 | 1.71× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,200.5 | 700.0 | 1.71× faster |
| pow | 1,024 elements | 6,348.5 | 3,699.3 | 1.72× faster |
| power | 1,024 elements | 6,368.7 | 3,710.4 | 1.72× faster |
| Output reuse: add | 512 × 3, float64 | 662.1 | 385.4 | 1.72× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,500.5 | 3,200.0 | 1.72× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 543.6 | 316.2 | 1.72× faster |
| operator.xor | 1,024 elements | 467.7 | 271.3 | 1.72× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 494.1 | 286.6 | 1.72× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 10,000.0 | 5,800.0 | 1.72× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 375.5 | 217.4 | 1.73× faster |
| Array method: astype | 1,024 elements | 443.0 | 256.4 | 1.73× faster |
| integer operator.less | 1,024 elements, int64 | 428.9 | 248.0 | 1.73× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 459.6 | 265.7 | 1.73× faster |
| degrees | 3 elements | 219.2 | 126.7 | 1.73× faster |
| integer multiply | 1,024 elements, int64 | 583.5 | 336.7 | 1.73× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,300.0 | 750.0 | 1.73× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,300.0 | 750.0 | 1.73× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,600.0 | 1,500.0 | 1.73× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,600.0 | 1,500.0 | 1.73× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,950.0 | 1,700.0 | 1.74× faster |
| right shift | 1,024 elements | 507.6 | 292.5 | 1.74× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,300.0 | 1,900.0 | 1.74× faster |
| add | 3 elements | 242.5 | 139.6 | 1.74× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,650.0 | 2,100.0 | 1.74× faster |
| integer subtract | 1,024 elements, int64 | 454.6 | 261.0 | 1.74× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 810.3 | 464.5 | 1.74× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,100.0 | 2,350.0 | 1.74× faster |
| log1p | 1,024 elements | 4,533.4 | 2,598.0 | 1.74× faster |
| round.decimals | 1,024 elements | 2,272.9 | 1,302.2 | 1.75× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,600.0 | 5,500.0 | 1.75× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 14,868.1 | 8,508.7 | 1.75× faster |
| integer operator.multiply | 1,024 elements, int64 | 609.7 | 348.6 | 1.75× faster |
| Output reuse: rint | 8 × 3, float64 | 276.7 | 158.2 | 1.75× faster |
| log | 1,024 elements | 3,634.7 | 2,077.9 | 1.75× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,850.0 | 2,200.0 | 1.75× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,850.0 | 2,200.0 | 1.75× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,400.0 | 800.0 | 1.75× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,500.0 | 2,000.0 | 1.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,400.0 | 800.0 | 1.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,400.0 | 800.0 | 1.75× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,600.0 | 3,200.0 | 1.75× faster |
| Output reuse: positive | 8 × 3, float64 | 276.7 | 158.1 | 1.75× faster |
| Output reuse: isfinite | 8 × 3, float64 | 276.7 | 158.1 | 1.75× faster |
| Output reuse: invert | 8 × 3, int64 | 276.7 | 158.1 | 1.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,400.0 | 799.9 | 1.75× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,400.0 | 799.9 | 1.75× faster |
| Output reuse: cos | 8 × 3, float64 | 345.9 | 197.6 | 1.75× faster |
| Output reuse: tan | 8 × 3, float64 | 345.9 | 197.6 | 1.75× faster |
| 3D vector subtraction | pre-existing rows | 266.7 | 152.2 | 1.75× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,970.8 | 2,836.2 | 1.75× faster |
| Arguments: take clip | 512 × 3, float64 | 1,872.7 | 1,067.3 | 1.75× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,400.0 | 5,350.0 | 1.76× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,258.1 | 1,284.7 | 1.76× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 790.6 | 449.6 | 1.76× faster |
| 3D vector component-wise multiplication | pre-existing rows | 253.4 | 144.0 | 1.76× faster |
| 2D vector addition | pre-existing rows | 255.6 | 145.2 | 1.76× faster |
| integer operator.greater | 1,024 elements, int64 | 422.3 | 239.8 | 1.76× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,000.0 | 1,700.0 | 1.76× faster |
| prod | 1,024 elements | 1,934.9 | 1,095.6 | 1.77× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,100.8 | 2,316.4 | 1.77× faster |
| floor divide | 3 elements | 243.4 | 137.3 | 1.77× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 385.4 | 217.4 | 1.77× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,600.0 | 4,850.5 | 1.77× faster |
| Arguments: tobytes order | 8 × 3, float64 | 271.8 | 153.2 | 1.77× faster |
| Output reuse: less | 512 × 3, float64 | 543.6 | 306.4 | 1.77× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,750.0 | 1,550.0 | 1.77× faster |
| Output reuse: less equal | 512 × 3, float64 | 543.6 | 306.3 | 1.77× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,466.3 | 4,200.0 | 1.78× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,600.0 | 900.0 | 1.78× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,800.0 | 2,700.0 | 1.78× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,600.0 | 900.0 | 1.78× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,450.0 | 2,500.0 | 1.78× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 8,550.0 | 4,800.5 | 1.78× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,100.0 | 2,300.0 | 1.78× faster |
| integer maximum | 1,024 elements, int64 | 415.6 | 232.8 | 1.79× faster |
| squeeze | 1 × 16 × 64 | 210.3 | 117.8 | 1.79× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,900.0 | 1.79× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,400.0 | 1,900.0 | 1.79× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 8,600.0 | 4,800.0 | 1.79× faster |
| integer minimum | 1,024 elements, int64 | 416.7 | 232.5 | 1.79× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,050.0 | 1,700.0 | 1.79× faster |
| integer operator.equal | 1,024 elements, int64 | 424.0 | 236.1 | 1.80× faster |
| fmin.different | 1,024 elements | 437.9 | 243.5 | 1.80× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,600.0 | 2,000.0 | 1.80× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,800.0 | 1,000.0 | 1.80× faster |
| Output reuse: arccos | 8 × 3, float64 | 355.8 | 197.6 | 1.80× faster |
| operator.right shift | 1,024 elements | 535.7 | 296.8 | 1.80× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 193.2 | 106.9 | 1.81× faster |
| square | 3 elements | 251.4 | 139.1 | 1.81× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,850.0 | 6,000.0 | 1.81× faster |
| 2D vector subtraction | pre-existing rows | 256.3 | 141.7 | 1.81× faster |
| indices | 32 × 32 | 2,310.5 | 1,277.2 | 1.81× faster |
| trunc | 1,024 elements | 415.2 | 229.1 | 1.81× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,450.0 | 800.0 | 1.81× faster |
| Output reuse: fabs | 8 × 3, float64 | 286.6 | 158.1 | 1.81× faster |
| trunc | 3 elements | 253.9 | 140.0 | 1.81× faster |
| rint | 1,024 elements | 375.6 | 207.1 | 1.81× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,900.0 | 2,700.0 | 1.81× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,000.0 | 1,650.0 | 1.82× faster |
| arcsinh | 1,024 elements | 6,230.8 | 3,419.0 | 1.82× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,100.0 | 1,700.0 | 1.82× faster |
| fmin.different | 3 elements | 215.8 | 118.3 | 1.82× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 1,150.0 | 1.83× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 415.1 | 227.3 | 1.83× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,700.0 | 6,400.0 | 1.83× faster |
| floor | 1,024 elements | 366.2 | 200.2 | 1.83× faster |
| arctan2 | 3 elements | 246.7 | 134.8 | 1.83× faster |
| integer power | 1,024 elements, int64 | 1,323.2 | 722.3 | 1.83× faster |
| in-place right shift | 3 elements | 1,087.0 | 593.0 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,850.0 | 2,100.0 | 1.83× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| log1p | 3 elements | 230.6 | 125.7 | 1.83× faster |
| diagonal | 32 × 32 | 511.2 | 278.6 | 1.83× faster |
| ceil | 1,024 elements | 367.2 | 200.1 | 1.84× faster |
| Output reuse: sin | 8 × 3, float64 | 345.9 | 187.8 | 1.84× faster |
| atleast 2d | 1,024 elements | 387.5 | 209.8 | 1.85× faster |
| fmax | 1,024 elements | 476.0 | 257.3 | 1.85× faster |
| 3D vector addition | pre-existing rows | 267.7 | 144.6 | 1.85× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,150.0 | 1,700.0 | 1.85× faster |
| ndim | 1,024 elements | 163.3 | 88.1 | 1.85× faster |
| logical xor | 3 elements | 237.1 | 127.9 | 1.85× faster |
| divide | 3 elements | 228.5 | 123.2 | 1.85× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,900.0 | 2,100.0 | 1.86× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,300.0 | 700.0 | 1.86× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,300.0 | 700.0 | 1.86× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,510.0 | 810.0 | 1.86× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,850.5 | 2,600.0 | 1.87× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,500.0 | 1.87× faster |
| integer operator.subtract | 1,024 elements, int64 | 497.2 | 265.8 | 1.87× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 859.7 | 459.5 | 1.87× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 27,630.2 | 14,765.1 | 1.87× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,550.0 | 5,100.5 | 1.87× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,300.0 | 5,500.0 | 1.87× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,000.0 | 1,600.0 | 1.88× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,000.0 | 1,600.0 | 1.88× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,000.0 | 1,600.0 | 1.88× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,000.0 | 1,600.0 | 1.88× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 800.0 | 1.88× faster |
| Output reuse: vecdot | 8 × 3, float64 | 593.0 | 316.2 | 1.88× faster |
| ndim | 3 elements | 164.3 | 87.6 | 1.88× faster |
| atleast 2d | 3 elements | 391.4 | 208.3 | 1.88× faster |
| arange | 3 elements | 244.8 | 130.2 | 1.88× faster |
| size | 1,024 elements | 172.2 | 91.5 | 1.88× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 1,700.0 | 1.88× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,200.0 | 1,700.0 | 1.88× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,200.0 | 1,700.0 | 1.88× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,200.0 | 1,700.0 | 1.88× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,700.0 | 1.88× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,200.0 | 1,700.0 | 1.88× faster |
| Output reuse: divide | 512 × 3, float64 | 726.4 | 385.4 | 1.88× faster |
| integer negative | 1,024 elements, int64 | 350.8 | 186.1 | 1.89× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,700.0 | 900.0 | 1.89× faster |
| integer operator.negative | 1,024 elements, int64 | 367.2 | 194.3 | 1.89× faster |
| tan | 1,024 elements | 3,950.6 | 2,089.7 | 1.89× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 10,500.0 | 5,550.0 | 1.89× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,650.0 | 1,400.0 | 1.89× faster |
| arcsin | 3 elements | 238.0 | 125.7 | 1.89× faster |
| Output reuse: clip | 512 × 3, float64 | 1,853.0 | 978.4 | 1.89× faster |
| arcsin | 1,024 elements | 3,934.1 | 2,074.9 | 1.90× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,050.0 | 5,300.0 | 1.90× faster |
| isinf | 3 elements | 221.7 | 116.8 | 1.90× faster |
| Output reuse: logical not | 512 × 3, float64 | 958.6 | 504.0 | 1.90× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,000.0 | 2,100.0 | 1.90× faster |
| exp | 1,024 elements | 3,137.9 | 1,646.9 | 1.91× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 1,100.0 | 1.91× faster |
| integer add | 1,024 elements, int64 | 434.2 | 227.2 | 1.91× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,600.0 | 4,500.0 | 1.91× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 515.1 | 269.5 | 1.91× faster |
| operator.divmod | 3 elements | 542.9 | 283.8 | 1.91× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,100.0 | 5,800.0 | 1.91× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,150.0 | 600.0 | 1.92× faster |
| frombuffer.writable | 3 elements | 195.7 | 102.1 | 1.92× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,400.0 | 4,900.0 | 1.92× faster |
| Array method: astype | 3 elements | 211.5 | 110.1 | 1.92× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,650.0 | 1,900.0 | 1.92× faster |
| left shift | 1,024 elements | 555.6 | 289.2 | 1.92× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| square | 1,024 elements | 379.1 | 197.0 | 1.92× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,450.0 | 1.93× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,200.0 | 5,800.0 | 1.93× faster |
| integer operator.power | 1,024 elements, int64 | 1,308.9 | 676.9 | 1.93× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,450.5 | 750.0 | 1.93× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,550.0 | 1.94× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,100.0 | 1,600.0 | 1.94× faster |
| fmin | 3 elements | 289.0 | 148.9 | 1.94× faster |
| logical or | 3 elements | 242.6 | 124.8 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 1,800.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 1,800.0 | 1.94× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,700.0 | 1,900.0 | 1.95× faster |
| empty like | 3 elements | 188.0 | 96.5 | 1.95× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,000.0 | 2,050.5 | 1.95× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,200.0 | 2,150.0 | 1.95× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,300.0 | 2,200.0 | 1.95× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,300.0 | 2,200.0 | 1.95× faster |
| Array method: min | 1,024 elements | 439.8 | 224.6 | 1.96× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,900.0 | 2,500.0 | 1.96× faster |
| where(condition): 1d | 512 elements | 1,000.0 | 510.0 | 1.96× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,300.0 | 2,700.0 | 1.96× faster |
| Output reuse: take | 512 × 3, float64 | 1,862.8 | 948.7 | 1.96× faster |
| rint | 3 elements | 243.3 | 123.9 | 1.96× faster |
| integer divmod | 3 elements, int64 | 547.7 | 278.7 | 1.97× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,150.0 | 1,600.0 | 1.97× faster |
| Arguments: stack dtype | 512 × 3, float64 | 1,946.9 | 988.2 | 1.97× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,350.0 | 1,700.0 | 1.97× faster |
| logical and | 1,024 elements | 739.4 | 374.9 | 1.97× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 26,780.3 | 13,570.1 | 1.97× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,381.7 | 1,205.7 | 1.98× faster |
| minimum | 3 elements | 238.9 | 120.9 | 1.98× faster |
| Array protocol: pickle | 3 int64 elements | 3,692.2 | 1,863.9 | 1.98× faster |
| unique: return counts | 512 elements | 6,540.1 | 3,300.0 | 1.98× faster |
| integer less | 3 elements, int64 | 229.5 | 115.4 | 1.99× faster |
| hypot | 3 elements | 238.5 | 119.6 | 1.99× faster |
| maximum | 3 elements | 236.2 | 118.2 | 2.00× faster |
| normalize | 1,024 elements | 1,648.4 | 824.6 | 2.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,400.0 | 2,200.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 900.0 | 2.00× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,000.0 | 5,000.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,200.0 | 1,600.0 | 2.00× faster |
| sqrt out | 8 elements | 320.0 | 160.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,600.0 | 800.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,600.0 | 800.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,400.0 | 700.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,400.0 | 700.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| in-place floor divide | 1,024 elements | 2,174.0 | 1,087.0 | 2.00× faster |
| in-place bitwise xor | 1,024 elements | 1,384.0 | 692.0 | 2.00× faster |
| Output reuse: log10 | 8 × 3, float64 | 434.8 | 217.4 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,200.5 | 1,600.0 | 2.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.5 | 900.0 | 2.00× faster |
| integer floor divide | 3 elements, int64 | 226.8 | 113.1 | 2.01× faster |
| sinh | 3 elements | 272.2 | 135.6 | 2.01× faster |
| integer greater equal | 3 elements, int64 | 228.7 | 113.7 | 2.01× faster |
| Array method: max | 1,024 elements | 443.7 | 220.5 | 2.01× faster |
| integer operator.add | 1,024 elements, int64 | 465.1 | 231.1 | 2.01× faster |
| negative | 1,024 elements | 366.7 | 182.2 | 2.01× faster |
| interp.periodic | 1,024 elements | 21,734.7 | 10,798.5 | 2.01× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 344.4 | 171.0 | 2.01× faster |
| random.uniform | 1,024 elements | 4,517.5 | 2,242.6 | 2.01× faster |
| integer not equal | 3 elements, int64 | 228.8 | 113.5 | 2.02× faster |
| integer pow | 3 elements, int64 | 241.6 | 119.8 | 2.02× faster |
| integer pow | 1,024 elements, int64 | 1,413.7 | 700.9 | 2.02× faster |
| expm1 | 1,024 elements | 3,567.9 | 1,767.1 | 2.02× faster |
| integer less equal | 3 elements, int64 | 229.8 | 113.8 | 2.02× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 10,300.0 | 5,100.0 | 2.02× faster |
| absolute | 1,024 elements | 370.2 | 183.1 | 2.02× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,610.8 | 795.5 | 2.02× faster |
| floor | 3 elements | 211.0 | 104.2 | 2.02× faster |
| integer greater | 3 elements, int64 | 230.2 | 113.6 | 2.03× faster |
| ceil | 3 elements | 213.0 | 105.0 | 2.03× faster |
| abs | 1,024 elements | 375.9 | 185.2 | 2.03× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,600.0 | 6,200.0 | 2.03× faster |
| integer operator.greater | 3 elements, int64 | 246.1 | 121.0 | 2.03× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,000.5 | 5,900.0 | 2.03× faster |
| equal | 3 elements | 247.0 | 121.3 | 2.04× faster |
| integer power | 3 elements, int64 | 238.1 | 116.9 | 2.04× faster |
| not equal | 3 elements | 238.1 | 116.8 | 2.04× faster |
| diagonal | 1 × 3 | 511.7 | 250.9 | 2.04× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 2,000.1 | 980.0 | 2.04× faster |
| logical or | 1,024 elements | 728.3 | 356.8 | 2.04× faster |
| bitwise and | 3 elements | 233.1 | 114.1 | 2.04× faster |
| logical and | 3 elements | 239.3 | 117.1 | 2.04× faster |
| Output reuse: sinh | 8 × 3, float64 | 464.5 | 227.3 | 2.04× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 30,165.3 | 14,745.1 | 2.05× faster |
| bitwise or | 3 elements | 231.8 | 113.3 | 2.05× faster |
| bincount | 1,024 elements | 1,163.4 | 568.1 | 2.05× faster |
| bitwise xor | 3 elements | 230.9 | 112.7 | 2.05× faster |
| left shift | 3 elements | 233.7 | 114.0 | 2.05× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 12,300.0 | 6,000.0 | 2.05× faster |
| isscalar | 1,024 elements | 501.8 | 244.5 | 2.05× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,900.0 | 2.05× faster |
| Output reuse: multiply | 8 × 3, float64 | 385.5 | 187.8 | 2.05× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 945.0 | 460.0 | 2.05× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 10,900.5 | 5,300.0 | 2.06× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 13,800.0 | 6,700.0 | 2.06× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,650.0 | 2.06× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 1,550.0 | 2.06× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,200.0 | 1,550.0 | 2.06× faster |
| true divide | 3 elements | 217.9 | 105.5 | 2.07× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 10,950.0 | 5,300.5 | 2.07× faster |
| column stack | 1,024 elements | 1,638.5 | 792.3 | 2.07× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,900.0 | 1,400.0 | 2.07× faster |
| Arguments: take wrap | 8 × 3, float64 | 840.0 | 405.2 | 2.07× faster |
| arccos | 3 elements | 215.9 | 104.1 | 2.07× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 10,600.0 | 5,100.0 | 2.08× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,600.0 | 5,100.0 | 2.08× faster |
| Output reuse: add | 8 × 3, float64 | 390.4 | 187.8 | 2.08× faster |
| integer true divide | 1,024 elements, int64 | 1,150.7 | 552.5 | 2.08× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,500.0 | 6,000.0 | 2.08× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 30,630.2 | 14,700.2 | 2.08× faster |
| expm1 | 3 elements | 258.8 | 124.2 | 2.08× faster |
| isscalar | 3 elements | 513.2 | 245.9 | 2.09× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 1,100.0 | 2.09× faster |
| cos | 3 elements | 215.6 | 103.1 | 2.09× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,300.5 | 1,100.0 | 2.09× faster |
| integer mod | 3 elements, int64 | 226.1 | 108.1 | 2.09× faster |
| integer divide | 1,024 elements, int64 | 1,158.6 | 553.5 | 2.09× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 11,100.0 | 5,300.0 | 2.09× faster |
| integer add | 3 elements, int64 | 225.6 | 107.7 | 2.09× faster |
| sin | 3 elements | 215.8 | 103.0 | 2.10× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,400.0 | 2,100.0 | 2.10× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 1,050.0 | 2.10× faster |
| Output reuse: floor divide | 8 × 3, float64 | 538.6 | 257.0 | 2.10× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 642.4 | 306.4 | 2.10× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,200.0 | 2,000.0 | 2.10× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,150.0 | 1,500.0 | 2.10× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 1,000.0 | 2.10× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 1,000.0 | 2.10× faster |
| integer multiply | 3 elements, int64 | 227.0 | 108.0 | 2.10× faster |
| 2D vector component-wise division | pre-existing rows | 239.7 | 113.9 | 2.10× faster |
| Output reuse: divide | 8 × 3, float64 | 395.3 | 187.8 | 2.10× faster |
| arctan | 3 elements | 257.3 | 122.2 | 2.11× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 900.5 | 2.11× faster |
| greater equal | 3 elements | 247.1 | 117.1 | 2.11× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 900.0 | 2.11× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 900.0 | 2.11× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 900.0 | 2.11× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 900.0 | 2.11× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 900.0 | 2.11× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 900.0 | 2.11× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 900.0 | 2.11× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 900.0 | 2.11× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 900.0 | 2.11× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 900.0 | 2.11× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 900.0 | 2.11× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 900.0 | 2.11× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,225.0 | 580.0 | 2.11× faster |
| greater | 3 elements | 243.7 | 115.3 | 2.11× faster |
| Output reuse: copysign | 512 × 3, float64 | 919.1 | 434.8 | 2.11× faster |
| integer minimum | 3 elements, int64 | 223.7 | 105.8 | 2.11× faster |
| 3D vector component-wise division | pre-existing rows | 249.2 | 117.7 | 2.12× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,154.4 | 545.2 | 2.12× faster |
| less | 3 elements | 247.1 | 116.7 | 2.12× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,700.0 | 2.12× faster |
| log10 | 3 elements | 273.7 | 129.2 | 2.12× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,900.0 | 4,200.0 | 2.12× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,400.0 | 1,600.0 | 2.12× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,400.0 | 1,600.0 | 2.12× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,400.0 | 1,600.0 | 2.12× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,600.0 | 2.12× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,400.0 | 1,600.0 | 2.12× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,200.0 | 1,500.0 | 2.13× faster |
| sum method: out | 8 × 4 × 3, float64 | 875.1 | 410.0 | 2.13× faster |
| Output reuse: hypot | 8 × 3, float64 | 464.5 | 217.5 | 2.14× faster |
| integer operator.subtract | 3 elements, int64 | 255.0 | 119.4 | 2.14× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,450.0 | 2.14× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,100.0 | 1,450.0 | 2.14× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,100.0 | 1,450.0 | 2.14× faster |
| bitwise invert | 3 elements | 204.7 | 95.6 | 2.14× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,500.0 | 700.0 | 2.14× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 14,800.0 | 6,900.0 | 2.14× faster |
| Output reuse: fmax | 512 × 3, float64 | 859.8 | 400.2 | 2.15× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 4,300.0 | 2,000.0 | 2.15× faster |
| isfinite | 1,024 elements | 378.1 | 175.7 | 2.15× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,950.5 | 2,300.0 | 2.15× faster |
| Output reuse: fmax | 8 × 3, float64 | 405.2 | 187.7 | 2.16× faster |
| sign | 3 elements | 214.2 | 99.2 | 2.16× faster |
| integer positive | 3 elements, int64 | 204.7 | 94.8 | 2.16× faster |
| Output reuse: remainder | 8 × 3, float64 | 533.6 | 247.1 | 2.16× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,700.0 | 1,250.0 | 2.16× faster |
| Output reuse: tan | 512 × 3, float64 | 5,766.4 | 2,668.3 | 2.16× faster |
| integer equal | 3 elements, int64 | 246.9 | 114.2 | 2.16× faster |
| Output reuse: fmin | 512 × 3, float64 | 854.8 | 395.3 | 2.16× faster |
| integer negative | 3 elements, int64 | 205.4 | 94.9 | 2.16× faster |
| invert | 3 elements | 208.2 | 96.1 | 2.17× faster |
| variable-count repeat | 512 elements, float64, contiguous | 9,100.0 | 4,200.0 | 2.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,950.0 | 900.0 | 2.17× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,950.0 | 900.0 | 2.17× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,950.0 | 900.0 | 2.17× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,300.0 | 600.0 | 2.17× faster |
| integer subtract | 3 elements, int64 | 231.2 | 106.7 | 2.17× faster |
| integer operator.equal | 3 elements, int64 | 251.5 | 115.9 | 2.17× faster |
| logical not | 1,024 elements | 654.2 | 301.3 | 2.17× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 19,550.0 | 9,000.0 | 2.17× faster |
| operator.floordiv | 3 elements | 240.5 | 110.7 | 2.17× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 859.8 | 395.3 | 2.18× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,700.0 | 2.18× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 10,900.0 | 5,000.0 | 2.18× faster |
| less equal | 3 elements | 248.6 | 114.0 | 2.18× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 960.0 | 440.0 | 2.18× faster |
| size | 3 elements | 194.5 | 89.1 | 2.18× faster |
| bitwise not | 3 elements | 208.1 | 95.3 | 2.18× faster |
| integer remainder | 3 elements, int64 | 246.9 | 112.9 | 2.19× faster |
| integer maximum | 3 elements, int64 | 227.9 | 104.2 | 2.19× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 1,000.0 | 2.20× faster |
| linalg.norm | 1,024 elements | 1,143.0 | 519.4 | 2.20× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,800.0 | 4,900.0 | 2.20× faster |
| positive | 3 elements | 212.4 | 96.3 | 2.21× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 21,400.0 | 9,700.0 | 2.21× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,200.0 | 1,450.0 | 2.21× faster |
| logical not | 3 elements | 213.9 | 96.9 | 2.21× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,650.0 | 1,200.0 | 2.21× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,650.5 | 1,200.0 | 2.21× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.5 | 1,400.0 | 2.21× faster |
| integer abs | 3 elements, int64 | 205.2 | 92.5 | 2.22× faster |
| copy | 1,024 elements | 477.0 | 214.8 | 2.22× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 900.0 | 2.22× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 900.0 | 2.22× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,000.0 | 900.0 | 2.22× faster |
| isnan | 3 elements | 221.2 | 99.5 | 2.22× faster |
| integer absolute | 3 elements, int64 | 205.9 | 92.6 | 2.22× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,900.0 | 4,000.0 | 2.23× faster |
| log2 | 3 elements | 230.1 | 103.4 | 2.23× faster |
| empty like | 1,024 elements | 213.8 | 96.0 | 2.23× faster |
| integer operator.bitwise and | 3 elements, int64 | 251.3 | 112.8 | 2.23× faster |
| operator.left shift | 3 elements | 249.3 | 111.7 | 2.23× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 4,250.0 | 1,900.0 | 2.24× faster |
| integer absolute | 1,024 elements, int64 | 411.2 | 183.8 | 2.24× faster |
| Output reuse: less equal | 8 × 3, float64 | 464.4 | 207.5 | 2.24× faster |
| tan | 3 elements | 231.9 | 103.5 | 2.24× faster |
| integer operator.power | 3 elements, int64 | 254.6 | 113.6 | 2.24× faster |
| integer abs | 1,024 elements, int64 | 410.8 | 183.0 | 2.24× faster |
| sqrt | 3 elements | 207.7 | 92.5 | 2.25× faster |
| operator.xor | 3 elements | 247.9 | 110.2 | 2.25× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 400.2 | 177.9 | 2.25× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 800.0 | 2.25× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 800.0 | 2.25× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,150.0 | 1,400.0 | 2.25× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,150.0 | 1,400.0 | 2.25× faster |
| integer positive | 1,024 elements, int64 | 413.7 | 183.7 | 2.25× faster |
| Output reuse: stack | 512 × 3, float64 | 4,743.6 | 2,105.0 | 2.25× faster |
| integer operator.bitwise or | 3 elements, int64 | 254.1 | 112.6 | 2.26× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,100.0 | 2,700.0 | 2.26× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 983.4 | 434.8 | 2.26× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 4,300.0 | 1,900.0 | 2.26× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,300.0 | 1,900.0 | 2.26× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,300.0 | 1,900.0 | 2.26× faster |
| Output reuse: right shift | 512 × 3, int64 | 805.4 | 355.8 | 2.26× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 12,000.0 | 5,300.0 | 2.26× faster |
| copysign | 1,024 elements | 705.7 | 311.3 | 2.27× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,950.0 | 1,300.0 | 2.27× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 1,100.0 | 2.27× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 1,100.0 | 2.27× faster |
| Output reuse: maximum | 8 × 3, float64 | 405.1 | 177.9 | 2.28× faster |
| Output reuse: minimum | 8 × 3, float64 | 405.2 | 177.9 | 2.28× faster |
| Output reuse: fmin | 8 × 3, float64 | 405.2 | 177.9 | 2.28× faster |
| right shift | 3 elements | 250.8 | 110.0 | 2.28× faster |
| integer operator.greater equal | 3 elements, int64 | 260.8 | 114.3 | 2.28× faster |
| integer operator.less | 3 elements, int64 | 260.6 | 114.2 | 2.28× faster |
| log | 3 elements | 275.6 | 120.7 | 2.28× faster |
| Output reuse: round | 8 × 3, float64 | 677.0 | 296.4 | 2.28× faster |
| sin out | 512 elements | 1,945.0 | 850.0 | 2.29× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,700.0 | 3,800.0 | 2.29× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,900.0 | 1,700.0 | 2.29× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,300.0 | 999.9 | 2.30× faster |
| operator.right shift | 3 elements | 271.0 | 117.4 | 2.31× faster |
| Output reuse: left shift | 512 × 3, int64 | 810.3 | 350.8 | 2.31× faster |
| vstack | 1,024 elements | 1,552.4 | 672.0 | 2.31× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,850.0 | 800.0 | 2.31× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,850.0 | 800.0 | 2.31× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,850.0 | 800.0 | 2.31× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,850.0 | 799.9 | 2.31× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,200.0 | 950.0 | 2.32× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,200.0 | 950.0 | 2.32× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 11,350.0 | 4,900.0 | 2.32× faster |
| integer operator.not equal | 3 elements, int64 | 235.2 | 101.5 | 2.32× faster |
| integer operator.multiply | 3 elements, int64 | 251.2 | 108.3 | 2.32× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 21,000.0 | 9,050.0 | 2.32× faster |
| integer operator.less equal | 3 elements, int64 | 276.7 | 119.2 | 2.32× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,250.0 | 1,400.0 | 2.32× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,265.0 | 543.5 | 2.33× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,950.0 | 4,700.0 | 2.33× faster |
| arcsinh | 3 elements | 274.6 | 117.8 | 2.33× faster |
| absolute | 3 elements | 214.7 | 92.1 | 2.33× faster |
| abs | 3 elements | 214.2 | 91.8 | 2.33× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 900.0 | 2.33× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,100.0 | 900.0 | 2.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,100.0 | 900.0 | 2.33× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 415.1 | 177.9 | 2.33× faster |
| 3D vector absolute value | pre-existing rows | 212.9 | 91.2 | 2.33× faster |
| integer operator.add | 3 elements, int64 | 252.7 | 107.9 | 2.34× faster |
| bitwise not | 1,024 elements | 425.8 | 181.6 | 2.34× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,067.3 | 454.6 | 2.35× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,700.0 | 1,150.0 | 2.35× faster |
| bitwise invert | 1,024 elements | 426.1 | 181.4 | 2.35× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,350.0 | 1,000.0 | 2.35× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,350.5 | 1,000.0 | 2.35× faster |
| Output reuse: equal | 8 × 3, float64 | 395.3 | 168.0 | 2.35× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 16,500.0 | 7,000.0 | 2.36× faster |
| invert | 1,024 elements | 428.8 | 181.8 | 2.36× faster |
| negative | 3 elements | 214.2 | 90.7 | 2.36× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,541.7 | 652.3 | 2.36× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D vector absolute value | pre-existing rows | 212.3 | 89.8 | 2.36× faster |
| shape | 1,024 elements | 166.3 | 70.3 | 2.37× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 970.0 | 410.0 | 2.37× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,550.0 | 1,500.0 | 2.37× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,250.0 | 950.0 | 2.37× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,250.0 | 950.0 | 2.37× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,900.0 | 800.0 | 2.38× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 2,850.0 | 1,200.0 | 2.38× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,400.0 | 6,900.0 | 2.38× faster |
| integer operator.remainder | 3 elements, int64 | 256.9 | 107.8 | 2.38× faster |
| column stack | 3 elements | 1,114.4 | 467.6 | 2.38× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,850.0 | 2,450.0 | 2.39× faster |
| integer operator.positive | 1,024 elements, int64 | 424.5 | 177.7 | 2.39× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,850.0 | 3,700.0 | 2.39× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 662.1 | 276.7 | 2.39× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,350.5 | 1,400.0 | 2.39× faster |
| integer operator.negative | 3 elements, int64 | 224.6 | 93.8 | 2.39× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,100.0 | 3,800.0 | 2.39× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 1,000.0 | 2.40× faster |
| Output reuse: less | 8 × 3, float64 | 405.1 | 168.0 | 2.41× faster |
| Output reuse: greater equal | 8 × 3, float64 | 405.2 | 168.0 | 2.41× faster |
| result type | 1,024 elements | 160.3 | 66.4 | 2.41× faster |
| vector norm: ord=0, axis=0 | 512 elements | 1,765.0 | 730.0 | 2.42× faster |
| 3D vector unary plus | pre-existing rows | 231.0 | 95.5 | 2.42× faster |
| Output reuse: subtract | 8 × 3, float64 | 454.6 | 187.8 | 2.42× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 950.0 | 2.42× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,300.0 | 950.0 | 2.42× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,300.0 | 950.0 | 2.42× faster |
| unravel index | 3 elements | 511.4 | 210.6 | 2.43× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,700.0 | 4,400.0 | 2.43× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,600.0 | 2,300.0 | 2.43× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,950.0 | 800.0 | 2.44× faster |
| Array method: min | 3 elements | 343.6 | 140.9 | 2.44× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,800.0 | 3,600.0 | 2.44× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,200.0 | 900.0 | 2.44× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,200.0 | 900.0 | 2.44× faster |
| Output reuse: copysign | 8 × 3, float64 | 434.8 | 177.8 | 2.45× faster |
| integer operator.absolute | 1,024 elements, int64 | 436.0 | 178.1 | 2.45× faster |
| exp | 3 elements | 255.8 | 104.4 | 2.45× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,502.1 | 612.7 | 2.45× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D vector unary plus | pre-existing rows | 233.3 | 95.0 | 2.46× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,900.0 | 2,400.0 | 2.46× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.5 | 1,300.0 | 2.46× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,542.9 | 1,437.9 | 2.46× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 7,400.0 | 3,000.0 | 2.47× faster |
| Array method: max | 3 elements | 346.7 | 140.4 | 2.47× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,344.0 | 543.5 | 2.47× faster |
| integer operator.absolute | 3 elements, int64 | 226.8 | 91.7 | 2.47× faster |
| Output reuse: power | 8 × 3, float64 | 612.7 | 247.1 | 2.48× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,200.0 | 2,500.0 | 2.48× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,450.0 | 2.48× faster |
| integer operator.invert | 3 elements, int64 | 231.9 | 93.2 | 2.49× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,250.0 | 900.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,250.0 | 900.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,250.0 | 900.0 | 2.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| Arguments: ones like shape | 512 × 3, float64 | 988.3 | 395.3 | 2.50× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,250.5 | 900.0 | 2.50× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 469.4 | 187.7 | 2.50× faster |
| copy | 3 elements | 317.7 | 126.7 | 2.51× faster |
| shape | 3 elements | 175.2 | 69.8 | 2.51× faster |
| signbit | 3 elements | 251.9 | 100.0 | 2.52× faster |
| repeat | 1,024 elements | 1,750.3 | 694.3 | 2.52× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,400.0 | 950.0 | 2.53× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 11,250.5 | 4,450.0 | 2.53× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,300.5 | 1,700.0 | 2.53× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 11,900.0 | 4,700.0 | 2.53× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,500.0 | 2.53× faster |
| integer operator.invert | 1,024 elements, int64 | 453.7 | 178.9 | 2.54× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,600.0 | 2,600.0 | 2.54× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,300.0 | 1,300.0 | 2.54× faster |
| variable-count repeat | 512 elements, float64, reversed | 9,400.0 | 3,700.0 | 2.54× faster |
| variable-count repeat | 512 elements, int64, reversed | 9,400.5 | 3,700.0 | 2.54× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,600.0 | 2,200.0 | 2.55× faster |
| nonzero | 3 elements | 422.1 | 165.8 | 2.55× faster |
| Arguments: full like shape | 512 × 3, float64 | 983.3 | 385.4 | 2.55× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,300.0 | 900.0 | 2.56× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,300.0 | 900.0 | 2.56× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,300.0 | 899.9 | 2.56× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,400.0 | 2.57× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,617.0 | 1,403.3 | 2.58× faster |
| 3D vector negation | pre-existing rows | 232.4 | 90.0 | 2.58× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,100.0 | 1,200.0 | 2.58× faster |
| vstack | 3 elements | 1,272.3 | 492.4 | 2.58× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,400.0 | 1,700.0 | 2.59× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,200.0 | 850.0 | 2.59× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,600.5 | 2,550.0 | 2.59× faster |
| Arguments: reshape copy | 8 × 3, float64 | 691.7 | 266.9 | 2.59× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,487.3 | 573.2 | 2.59× faster |
| 2D vector negation | pre-existing rows | 231.2 | 89.1 | 2.59× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,950.0 | 750.0 | 2.60× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,900.0 | 1,500.0 | 2.60× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,175.0 | 835.0 | 2.60× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,350.0 | 900.0 | 2.61× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,350.0 | 900.0 | 2.61× faster |
| array equiv | 1,024 elements | 1,268.3 | 485.5 | 2.61× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 11,000.0 | 4,200.0 | 2.62× faster |
| cos | 1,024 elements | 4,201.2 | 1,603.2 | 2.62× faster |
| round.decimals | 3 elements | 1,634.2 | 623.3 | 2.62× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| Arguments: index tuple | 8 × 3, float64 | 909.2 | 345.9 | 2.63× faster |
| arccos | 1,024 elements | 4,288.0 | 1,630.8 | 2.63× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,482.4 | 563.3 | 2.63× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 10,569.3 | 4,012.3 | 2.63× faster |
| diag | 3 elements | 754.7 | 286.0 | 2.64× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,050.5 | 5,700.0 | 2.64× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,400.0 | 2.64× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,500.0 | 1,700.0 | 2.65× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,650.5 | 1,000.0 | 2.65× faster |
| Output reuse: cos | 512 × 3, float64 | 5,474.9 | 2,060.5 | 2.66× faster |
| arctan2 | 1,024 elements | 7,757.8 | 2,909.7 | 2.67× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 11,100.0 | 4,150.0 | 2.67× faster |
| Arguments: tobytes order | 512 × 3, float64 | 820.3 | 306.4 | 2.68× faster |
| isfinite | 3 elements | 265.2 | 99.0 | 2.68× faster |
| integer operator.positive | 3 elements, int64 | 253.7 | 94.7 | 2.68× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 14,500.0 | 5,400.0 | 2.69× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,450.0 | 2,400.0 | 2.69× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,650.5 | 2,100.0 | 2.69× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 1,300.0 | 2.69× faster |
| searchsorted | 1,024 elements | 8,606.1 | 3,195.8 | 2.69× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,372.3 | 2,732.5 | 2.70× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,650.0 | 610.0 | 2.70× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,500.0 | 2,400.0 | 2.71× faster |
| fromiter | 1,024 elements | 29,959.1 | 11,054.2 | 2.71× faster |
| array equiv | 3 elements | 996.6 | 367.2 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 14,700.5 | 5,400.0 | 2.72× faster |
| around.decimals | 3 elements | 1,663.4 | 610.0 | 2.73× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 1,100.0 | 2.73× faster |
| squared distance | 1,024 elements | 1,045.9 | 383.3 | 2.73× faster |
| Array method: prod | 3 elements | 484.1 | 177.4 | 2.73× faster |
| stack | 1,024 elements | 1,665.8 | 610.2 | 2.73× faster |
| unravel index | 1,024 elements | 1,792.2 | 656.5 | 2.73× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,600.0 | 2,050.0 | 2.73× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,050.0 | 750.0 | 2.73× faster |
| Array method: any | 3 elements | 735.8 | 268.6 | 2.74× faster |
| diag | 32 elements | 968.4 | 352.3 | 2.75× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,384.1 | 2,322.4 | 2.75× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,850.0 | 1,400.0 | 2.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 800.0 | 2.75× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,200.0 | 800.0 | 2.75× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,365.1 | 860.0 | 2.75× faster |
| array equal | 1,024 elements | 1,066.9 | 387.0 | 2.76× faster |
| outer | 1,024 elements | 6,223.3 | 2,257.0 | 2.76× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,800.0 | 2,100.0 | 2.76× faster |
| sin | 1,024 elements | 3,888.6 | 1,407.4 | 2.76× faster |
| Arguments: unique equal nan | 512 elements | 6,230.9 | 2,253.2 | 2.77× faster |
| bool | scalar 1,024 | 200.4 | 72.2 | 2.78× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 1,860.0 | 670.0 | 2.78× faster |
| sort | 3 elements, non-monotonic | 524.2 | 188.3 | 2.78× faster |
| sinh | 1,024 elements | 6,072.4 | 2,178.4 | 2.79× faster |
| full | 1,024 elements | 655.7 | 235.1 | 2.79× faster |
| Output reuse: greater | 8 × 3, float64 | 469.4 | 168.0 | 2.79× faster |
| Output reuse: positive | 512 × 3, float64 | 746.1 | 266.9 | 2.80× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 8,400.0 | 3,000.0 | 2.80× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,800.0 | 1,000.0 | 2.80× faster |
| Arguments: interp period | 512 elements | 8,815.2 | 3,147.6 | 2.80× faster |
| result type | 3 elements | 161.7 | 57.6 | 2.81× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,900.0 | 2,100.0 | 2.81× faster |
| bool | scalar 3 | 200.4 | 71.3 | 2.81× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,250.0 | 800.0 | 2.81× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 1,600.0 | 2.81× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,500.0 | 1,600.0 | 2.81× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,350.0 | 2.81× faster |
| reshape | 1,024 elements | 502.8 | 178.6 | 2.82× faster |
| divmod | 3 elements | 531.5 | 188.7 | 2.82× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,100.0 | 1,100.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 1,100.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 1,100.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 1,100.0 | 2.82× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 1,100.0 | 2.82× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 1,100.0 | 2.82× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,720.0 | 610.0 | 2.82× faster |
| log10 | 1,024 elements | 5,196.5 | 1,842.4 | 2.82× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 11,000.0 | 3,900.0 | 2.82× faster |
| Output reuse: not equal | 8 × 3, float64 | 474.3 | 168.0 | 2.82× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,610.0 | 570.0 | 2.82× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,585.0 | 560.0 | 2.83× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,175.0 | 415.0 | 2.83× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,950.0 | 2,100.0 | 2.83× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,400.0 | 1,200.0 | 2.83× faster |
| eye | 2 × 2 | 681.4 | 240.0 | 2.84× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,700.0 | 1,300.0 | 2.85× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 1,300.0 | 2.85× faster |
| transpose | 16 × 64 | 319.7 | 112.3 | 2.85× faster |
| Output reuse: stack | 8 × 3, float64 | 1,492.2 | 523.8 | 2.85× faster |
| frombuffer.offset | 3 elements | 420.2 | 147.2 | 2.85× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,000.5 | 6,300.0 | 2.86× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,150.0 | 1,100.0 | 2.86× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,150.0 | 1,100.0 | 2.86× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,150.0 | 1,100.0 | 2.86× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,750.0 | 4,800.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,300.0 | 800.0 | 2.88× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,300.0 | 800.0 | 2.88× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,300.0 | 800.0 | 2.88× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,300.0 | 800.0 | 2.88× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,300.0 | 800.0 | 2.88× faster |
| Output reuse: clip | 8 × 3, float64 | 1,255.1 | 434.8 | 2.89× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,050.5 | 1,050.0 | 2.91× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.0 | 1,100.0 | 2.91× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 1,100.0 | 2.91× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 1,100.0 | 2.91× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,200.0 | 1,100.0 | 2.91× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,200.0 | 1,100.0 | 2.91× faster |
| count nonzero | 3 elements | 226.1 | 77.7 | 2.91× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,500.0 | 3,600.0 | 2.92× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,550.0 | 1,900.0 | 2.92× faster |
| diff | 1,024 elements | 1,568.7 | 536.9 | 2.92× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,050.0 | 700.0 | 2.93× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,600.0 | 4,300.0 | 2.93× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,700.0 | 1,600.0 | 2.94× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,600.5 | 1,900.0 | 2.95× faster |
| frombuffer.offset | 1,024 elements | 423.6 | 143.7 | 2.95× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 14,750.0 | 5,000.0 | 2.95× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,225.4 | 415.1 | 2.95× faster |
| random.randint | 1,024 elements | 7,937.4 | 2,685.1 | 2.96× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,800.0 | 2,300.0 | 2.96× faster |
| where(condition): 2d | 512 × 2 | 4,115.0 | 1,390.0 | 2.96× faster |
| Output reuse: power | 512 × 3, float64 | 12,066.5 | 4,071.5 | 2.96× faster |
| reshape | 3 elements | 520.6 | 175.2 | 2.97× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,950.0 | 2,000.0 | 2.97× faster |
| ones | 1,024 elements | 702.5 | 234.4 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,400.0 | 800.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 800.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,900.0 | 1,300.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,900.0 | 1,300.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,600.0 | 2,200.0 | 3.00× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,750.0 | 5,250.0 | 3.00× faster |
| Arguments: index range | 8 × 3, float64 | 1,245.2 | 415.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.5 | 1,000.0 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,000.5 | 1,000.0 | 3.00× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 373.9 | 124.2 | 3.01× faster |
| Array protocol: reversed | 1,024 int64 elements | 21,366.2 | 7,085.1 | 3.02× faster |
| Array protocol: iter | 3 int64 elements | 444.8 | 147.3 | 3.02× faster |
| Arguments: index range | 512 × 3, float64 | 16,815.0 | 5,563.9 | 3.02× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,600.0 | 4,500.0 | 3.02× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,650.0 | 2,200.0 | 3.02× faster |
| Array method: sum | 1,024 elements | 478.6 | 157.8 | 3.03× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 8,500.0 | 2,800.0 | 3.04× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,315.0 | 760.0 | 3.05× faster |
| fliplr | 1,024 elements | 265.7 | 87.1 | 3.05× faster |
| eye | 32 × 32 | 988.7 | 324.1 | 3.05× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,800.0 | 1,900.0 | 3.05× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 325.1 | 106.0 | 3.07× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,245.0 | 730.0 | 3.08× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| random.rand | 3 elements | 387.5 | 125.9 | 3.08× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,695.0 | 550.0 | 3.08× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 1,200.0 | 3.08× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,097.0 | 355.7 | 3.08× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 1,100.0 | 3.09× faster |
| Output reuse: argmax | 512 × 3, float64 | 1,818.4 | 588.0 | 3.09× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,350.0 | 2,050.0 | 3.10× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,000.0 | 3.10× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,000.0 | 3.10× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,900.0 | 1,900.5 | 3.10× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,900.0 | 1,900.0 | 3.11× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,150.0 | 2,300.0 | 3.11× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,600.0 | 1,800.0 | 3.11× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,800.0 | 900.0 | 3.11× faster |
| matmul | 3 elements | 425.7 | 136.5 | 3.12× faster |
| transpose | 1 × 3 | 298.4 | 95.5 | 3.12× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,500.0 | 800.0 | 3.12× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,650.0 | 5,000.0 | 3.13× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 10,350.5 | 3,300.0 | 3.14× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,200.0 | 700.0 | 3.14× faster |
| Arguments: ones like shape | 8 × 3, float64 | 761.0 | 242.1 | 3.14× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,450.0 | 2,050.0 | 3.15× faster |
| full like | 1,024 elements | 808.1 | 255.3 | 3.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,850.5 | 900.0 | 3.17× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 10,300.0 | 3,250.0 | 3.17× faster |
| Output reuse: sin | 512 × 3, float64 | 5,810.9 | 1,828.3 | 3.18× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,962.9 | 1,245.2 | 3.18× faster |
| all | 1,024 elements | 1,172.9 | 368.5 | 3.18× faster |
| fliplr | 3 elements | 278.1 | 87.1 | 3.19× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,400.0 | 2,000.0 | 3.20× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 1,400.0 | 3.21× faster |
| stack | 3 elements | 1,209.4 | 375.9 | 3.22× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,550.0 | 1,100.0 | 3.23× faster |
| Array protocol: iter | 1,024 int64 elements | 22,050.2 | 6,820.1 | 3.23× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 10,550.5 | 3,250.0 | 3.25× faster |
| broadcast arrays | 3 elements | 892.2 | 274.6 | 3.25× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,900.0 | 1,200.0 | 3.25× faster |
| array equal | 3 elements | 885.8 | 272.2 | 3.25× faster |
| Array protocol: repr | 1,024 int64 elements | 16,851.6 | 5,167.4 | 3.26× faster |
| positive | 1,024 elements | 610.7 | 187.1 | 3.26× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,200.0 | 2,200.0 | 3.27× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,325.0 | 710.0 | 3.27× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 475.3 | 145.1 | 3.28× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,300.0 | 700.0 | 3.29× faster |
| trace | 1 × 3 | 779.4 | 236.5 | 3.30× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 1,825.0 | 550.0 | 3.32× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 721.4 | 217.4 | 3.32× faster |
| cumprod | 1,024 elements | 3,632.5 | 1,092.4 | 3.33× faster |
| intp | scalar 1,024 | 235.6 | 70.8 | 3.33× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,000.0 | 900.0 | 3.33× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 493.3 | 146.8 | 3.36× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 490.3 | 145.5 | 3.37× faster |
| flatnonzero | 3 elements | 765.5 | 227.1 | 3.37× faster |
| trace | 32 × 32 | 754.7 | 223.7 | 3.37× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,025.1 | 600.0 | 3.38× faster |
| Output reuse: argmax | 8 × 3, float64 | 701.6 | 207.5 | 3.38× faster |
| Output reuse: argmin | 8 × 3, float64 | 701.7 | 207.5 | 3.38× faster |
| nanmax | 1,024 elements, finite/NaN | 1,750.8 | 515.1 | 3.40× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,750.0 | 1,100.0 | 3.41× faster |
| diff | 3 elements | 1,331.2 | 390.4 | 3.41× faster |
| broadcast arrays | 1,024 elements | 908.6 | 266.2 | 3.41× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,100.0 | 1,200.0 | 3.42× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,855.0 | 540.0 | 3.44× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 510.4 | 148.1 | 3.45× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,900.0 | 2,000.0 | 3.45× faster |
| nanmin | 1,024 elements, finite/NaN | 1,780.0 | 515.1 | 3.46× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 508.1 | 146.5 | 3.47× faster |
| 2D vector addition | indexed row, tuple as right operand | 496.0 | 142.8 | 3.47× faster |
| Array method: any | 1,024 elements | 917.7 | 264.1 | 3.47× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 510.5 | 146.9 | 3.48× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,129.7 | 612.7 | 3.48× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 508.1 | 146.1 | 3.48× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,000.0 | 1,150.0 | 3.48× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 508.9 | 146.0 | 3.49× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 622.6 | 177.9 | 3.50× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 510.0 | 145.5 | 3.51× faster |
| moveaxis | 1 × 3 | 1,963.1 | 558.7 | 3.51× faster |
| moveaxis | 16 × 64 | 1,899.8 | 539.9 | 3.52× faster |
| 3D vector addition | indexed row, tuple as left operand | 509.7 | 144.7 | 3.52× faster |
| Arguments: searchsorted right | 8 elements | 765.8 | 217.4 | 3.52× faster |
| matmul | 1,024 elements | 751.7 | 213.3 | 3.52× faster |
| Arguments: searchsorted right | 512 elements | 820.2 | 232.2 | 3.53× faster |
| Arguments: std dtype | 512 × 3, float64 | 16,335.7 | 4,620.0 | 3.54× faster |
| 3D vector addition | indexed row, tuple as right operand | 509.2 | 143.7 | 3.54× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,174.2 | 612.8 | 3.55× faster |
| ix  | 1,024 elements | 1,558.8 | 439.1 | 3.55× faster |
| 2D vector addition | indexed row, tuple as left operand | 506.8 | 142.7 | 3.55× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,530.0 | 710.0 | 3.56× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 488.3 | 136.7 | 3.57× faster |
| Output reuse: radians | 512 × 3, float64 | 1,447.8 | 405.2 | 3.57× faster |
| where | 3 elements | 447.0 | 125.1 | 3.57× faster |
| int64 | scalar 3 | 237.0 | 66.3 | 3.57× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,085.2 | 583.1 | 3.58× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 1,860.0 | 520.0 | 3.58× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,300.0 | 1,200.0 | 3.58× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,505.1 | 420.0 | 3.58× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 501.3 | 139.7 | 3.59× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,600.0 | 1,000.0 | 3.60× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,174.1 | 602.8 | 3.61× faster |
| linspace: dtype=float64 | 512 samples | 3,220.1 | 890.0 | 3.62× faster |
| Output reuse: sum | 512 × 3, float64 | 5,766.4 | 1,591.1 | 3.62× faster |
| deg2rad | 1,024 elements | 1,033.0 | 284.4 | 3.63× faster |
| Output reuse: log10 | 512 × 3, float64 | 11,918.3 | 3,281.0 | 3.63× faster |
| broadcast shapes | 1,024 elements | 857.1 | 235.6 | 3.64× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,550.0 | 700.0 | 3.64× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 510.5 | 140.1 | 3.64× faster |
| isneginf | 1,024 elements | 1,102.1 | 302.4 | 3.64× faster |
| integer operator.matmul | 3 elements, int64 | 481.4 | 131.9 | 3.65× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,020.3 | 1,373.6 | 3.65× faster |
| Arguments: full like shape | 8 × 3, float64 | 869.6 | 237.2 | 3.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,400.0 | 1,200.0 | 3.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,400.0 | 1,200.0 | 3.67× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,600.0 | 1,800.0 | 3.67× faster |
| distance | 1,024 elements | 1,551.5 | 423.0 | 3.67× faster |
| 2D vector subtraction | existing row, tuple as left operand | 401.3 | 109.3 | 3.67× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,691.1 | 1,003.0 | 3.68× faster |
| radians | 1,024 elements | 1,060.0 | 287.4 | 3.69× faster |
| argmax | 1,024 elements | 1,008.0 | 273.2 | 3.69× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,550.0 | 420.0 | 3.69× faster |
| vecdot | 3 elements | 393.9 | 106.4 | 3.70× faster |
| ix  | 3 elements | 1,547.5 | 418.0 | 3.70× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,250.0 | 3,300.0 | 3.71× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 412.1 | 110.7 | 3.72× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,100.0 | 1,100.0 | 3.73× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,800.0 | 750.0 | 3.73× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 889.4 | 237.1 | 3.75× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 411.2 | 109.5 | 3.76× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,670.1 | 444.7 | 3.76× faster |
| identity | 2 × 2 | 1,095.1 | 291.5 | 3.76× faster |
| meshgrid | two 32-element vectors | 7,516.4 | 1,993.3 | 3.77× faster |
| nonzero | 1,024 elements | 2,064.6 | 545.8 | 3.78× faster |
| broadcast shapes | 3 elements | 885.8 | 234.1 | 3.78× faster |
| 2D vector addition | existing row, tuple as right operand | 408.5 | 107.3 | 3.81× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,534.2 | 1,452.7 | 3.81× faster |
| where | 1,024 elements | 1,015.6 | 266.3 | 3.81× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 412.2 | 107.8 | 3.82× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,455.0 | 380.0 | 3.83× faster |
| 2D vector subtraction | existing row, tuple as right operand | 415.6 | 108.3 | 3.84× faster |
| rollaxis | 16 × 64 | 507.2 | 132.1 | 3.84× faster |
| Arguments: std ddof | 512 × 3, float64 | 16,592.6 | 4,318.6 | 3.84× faster |
| integer divide | 3 elements, int64 | 489.7 | 127.4 | 3.84× faster |
| 2D vector addition | existing row, tuple as left operand | 415.4 | 107.8 | 3.85× faster |
| integer true divide | 3 elements, int64 | 492.4 | 127.5 | 3.86× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 424.9 | 109.9 | 3.87× faster |
| hstack | 1,024 elements | 1,284.0 | 331.8 | 3.87× faster |
| 3D vector subtraction | existing row, tuple as left operand | 427.4 | 110.4 | 3.87× faster |
| Output reuse: std | 512 × 3, float64 | 16,222.1 | 4,180.3 | 3.88× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 404.7 | 104.1 | 3.89× faster |
| ones like | 1,024 elements | 925.4 | 238.0 | 3.89× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| Array method: sum | 3 elements | 346.6 | 89.0 | 3.89× faster |
| 3D vector addition | existing row, tuple as left operand | 427.6 | 109.7 | 3.90× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,900.5 | 1,000.0 | 3.90× faster |
| identity | 32 × 32 | 1,323.7 | 338.5 | 3.91× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 427.8 | 109.1 | 3.92× faster |
| intp | scalar 3 | 237.5 | 60.4 | 3.93× faster |
| linspace: dtype=int64 | 512 samples | 3,905.0 | 990.0 | 3.94× faster |
| zeros like: dtype=bool | 512 elements | 750.0 | 190.0 | 3.95× faster |
| ravel multi index | 3 elements | 664.0 | 168.0 | 3.95× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 429.9 | 108.7 | 3.95× faster |
| int64 | scalar 1,024 | 237.0 | 59.9 | 3.96× faster |
| broadcast to | 3 elements | 1,514.3 | 382.5 | 3.96× faster |
| linspace: dtype=bool | 512 samples | 3,425.0 | 860.0 | 3.98× faster |
| 3D vector subtraction | existing row, tuple as right operand | 432.7 | 108.6 | 3.98× faster |
| expand dims | 1,024 elements | 1,142.1 | 286.5 | 3.99× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,709.0 | 1,180.9 | 3.99× faster |
| 3D vector addition | existing row, tuple as right operand | 429.9 | 107.6 | 4.00× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 750.0 | 4.00× faster |
| Output reuse: logical xor | 8 × 3, float64 | 869.7 | 217.4 | 4.00× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,591.0 | 395.3 | 4.02× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,000.6 | 1,240.3 | 4.03× faster |
| take | 3 elements | 700.7 | 173.7 | 4.03× faster |
| linspace: retstep=True | 512 samples | 2,990.0 | 740.0 | 4.04× faster |
| Array method: all | 3 elements | 578.0 | 143.0 | 4.04× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,900.0 | 1,200.0 | 4.08× faster |
| Arguments: std correction | 512 × 3, float64 | 16,404.9 | 4,017.3 | 4.08× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,500.0 | 1,100.0 | 4.09× faster |
| broadcast to | 1,024 elements | 1,552.9 | 379.1 | 4.10× faster |
| flatnonzero | 1,024 elements | 2,442.1 | 595.8 | 4.10× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,100.0 | 1,000.0 | 4.10× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,415.1 | 345.0 | 4.10× faster |
| zeros like: dtype=float | 8 elements | 830.0 | 200.0 | 4.15× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 434.3 | 104.5 | 4.16× faster |
| expand dims | 3 elements | 1,155.0 | 277.6 | 4.16× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,363.8 | 326.1 | 4.18× faster |
| integer operator.true divide | 3 elements, int64 | 513.3 | 122.7 | 4.18× faster |
| degrees | 1,024 elements | 1,014.5 | 242.3 | 4.19× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,383.5 | 326.1 | 4.24× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 29,065.2 | 6,830.1 | 4.26× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,556.5 | 365.7 | 4.26× faster |
| unique with inverse indices | 512 elements, int64, reversed | 9,800.0 | 2,300.0 | 4.26× faster |
| linspace: endpoint=False | 512 samples | 2,855.0 | 670.0 | 4.26× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 9,850.0 | 2,300.0 | 4.28× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 28,765.3 | 6,700.1 | 4.29× faster |
| unique: return index | 512 elements | 7,310.1 | 1,695.1 | 4.31× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,279.8 | 296.5 | 4.32× faster |
| Output reuse: prod | 512 × 3, float64 | 4,224.7 | 978.4 | 4.32× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,452.7 | 336.0 | 4.32× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,733.6 | 1,092.0 | 4.33× faster |
| rad2deg | 1,024 elements | 1,061.9 | 244.2 | 4.35× faster |
| Output reuse: mean | 512 × 3, float64 | 6,932.5 | 1,591.1 | 4.36× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,654.6 | 1,067.3 | 4.36× faster |
| cumsum | 1,024 elements | 3,810.9 | 869.5 | 4.38× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,670.0 | 380.0 | 4.39× faster |
| inner | 1,024 elements | 781.4 | 177.4 | 4.40× faster |
| full like | 3 elements | 572.6 | 129.2 | 4.43× faster |
| Output reuse: nanmax | 512 × 3, float64 | 8,765.8 | 1,966.6 | 4.46× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,140.0 | 480.0 | 4.46× faster |
| interp | 1,024 elements | 3,074.6 | 688.7 | 4.46× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,888.7 | 869.6 | 4.47× faster |
| interp | 3 elements | 519.3 | 116.0 | 4.48× faster |
| round | 1,024 elements | 805.0 | 179.1 | 4.49× faster |
| ptp | 1,024 elements | 1,516.2 | 337.0 | 4.50× faster |
| Arguments: var ddof | 512 × 3, float64 | 16,162.8 | 3,592.2 | 4.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,500.0 | 1,000.0 | 4.50× faster |
| rollaxis | 1 × 3 | 515.1 | 114.3 | 4.51× faster |
| interp.unordered | 3 elements | 536.6 | 118.9 | 4.51× faster |
| array split | 1,024 elements | 4,309.2 | 952.1 | 4.53× faster |
| split | 3 elements | 4,145.9 | 916.0 | 4.53× faster |
| isposinf | 1,024 elements | 1,356.9 | 297.9 | 4.55× faster |
| zeros like: dtype=bool | 8 elements | 820.0 | 180.0 | 4.56× faster |
| 2D vector cross product | pre-existing rows | 322.2 | 70.5 | 4.57× faster |
| Output reuse: var | 512 × 3, float64 | 16,098.6 | 3,503.4 | 4.60× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,805.0 | 610.0 | 4.60× faster |
| array split | 3 elements | 3,667.4 | 797.2 | 4.60× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 27,110.2 | 5,890.0 | 4.60× faster |
| Arguments: var dtype | 512 × 3, float64 | 16,019.4 | 3,478.6 | 4.61× faster |
| split | 1,024 elements | 4,768.9 | 1,034.3 | 4.61× faster |
| zeros like: dtype=float | 512 elements | 1,015.0 | 220.0 | 4.61× faster |
| Arguments: var correction | 512 × 3, float64 | 14,329.6 | 3,103.1 | 4.62× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 25,620.3 | 5,540.0 | 4.62× faster |
| full | 3 elements | 439.9 | 95.0 | 4.63× faster |
| Output reuse: amax | 512 × 3, float64 | 7,940.5 | 1,709.7 | 4.64× faster |
| dot | 3 elements | 342.4 | 73.5 | 4.66× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,100.0 | 1,300.0 | 4.69× faster |
| meshgrid | two 3-element vectors | 6,852.8 | 1,458.8 | 4.70× faster |
| Output reuse: logical and | 8 × 3, float64 | 933.9 | 197.6 | 4.73× faster |
| around | 1,024 elements | 949.9 | 200.7 | 4.73× faster |
| squared length | 1,024 elements | 693.9 | 146.2 | 4.75× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,200.0 | 1,300.0 | 4.77× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,462.6 | 306.4 | 4.77× faster |
| 3D vector dot product | pre-existing rows | 345.7 | 72.2 | 4.79× faster |
| 2D vector dot product | pre-existing rows | 343.2 | 71.5 | 4.80× faster |
| operator.matmul | 3 elements | 411.2 | 85.6 | 4.80× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,250.5 | 1,300.0 | 4.81× faster |
| Output reuse: isneginf | 8 × 3, float64 | 760.9 | 158.1 | 4.81× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 6,858.4 | 1,423.0 | 4.82× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,330.0 | 690.0 | 4.83× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,640.5 | 336.1 | 4.88× faster |
| zeros like: dtype=int | 8 elements | 830.0 | 170.0 | 4.88× faster |
| clip | 1,024 elements | 1,615.7 | 328.6 | 4.92× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,450.0 | 700.0 | 4.93× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,437.3 | 899.3 | 4.93× faster |
| array | 1,024 elements | 17,173.7 | 3,480.3 | 4.93× faster |
| Output reuse: logical or | 8 × 3, float64 | 879.5 | 177.9 | 4.94× faster |
| inner | 3 elements | 457.8 | 92.2 | 4.97× faster |
| operator.matmul | 1,024 elements | 768.0 | 152.9 | 5.02× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,600.0 | 1,300.0 | 5.08× faster |
| argwhere | 1,024 elements | 3,101.7 | 610.2 | 5.08× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,674.4 | 919.0 | 5.09× faster |
| Output reuse: sum | 8 × 3, float64 | 1,156.3 | 227.3 | 5.09× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,335.0 | 455.0 | 5.13× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,698.0 | 523.8 | 5.15× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,640.0 | 510.0 | 5.18× faster |
| Output reuse: prod | 8 × 3, float64 | 1,126.6 | 217.4 | 5.18× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,500.0 | 1,250.0 | 5.20× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,295.0 | 440.0 | 5.22× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,455.0 | 470.1 | 5.22× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,655.3 | 316.2 | 5.23× faster |
| vector norm: ord=1, axis=0 | 8 elements | 950.0 | 180.0 | 5.28× faster |
| amax | 1,024 elements | 950.8 | 180.1 | 5.28× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,060.0 | 200.0 | 5.30× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,335.0 | 440.0 | 5.31× faster |
| diagflat | 32 elements | 2,546.0 | 479.0 | 5.32× faster |
| zeros like: dtype=int | 512 elements | 1,010.0 | 190.0 | 5.32× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,168.5 | 958.6 | 5.39× faster |
| Arguments: index memoryview | 8 × 3, float64 | 914.2 | 168.0 | 5.44× faster |
| Array method: mean | 1,024 elements | 1,752.6 | 321.6 | 5.45× faster |
| Output reuse: amax | 8 × 3, float64 | 1,215.5 | 222.3 | 5.47× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,245.2 | 227.3 | 5.48× faster |
| squared length | 3 elements | 359.1 | 65.2 | 5.51× faster |
| Output reuse: any | 8 × 3, float64 | 1,146.3 | 207.5 | 5.52× faster |
| argmin | 1,024 elements | 1,025.8 | 185.6 | 5.53× faster |
| Output reuse: isposinf | 8 × 3, float64 | 929.0 | 168.0 | 5.53× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,275.1 | 590.0 | 5.55× faster |
| Output reuse: amin | 8 × 3, float64 | 1,210.6 | 217.4 | 5.57× faster |
| amin | 1,024 elements | 991.2 | 178.0 | 5.57× faster |
| linspace: dtype=float64 | 8 samples | 2,565.0 | 460.0 | 5.58× faster |
| linspace: dtype=int64 | 8 samples | 3,135.1 | 560.0 | 5.60× faster |
| Output reuse: all | 8 × 3, float64 | 1,166.1 | 207.5 | 5.62× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,200.0 | 1,100.0 | 5.64× faster |
| hstack | 3 elements | 863.4 | 152.8 | 5.65× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,300.0 | 230.0 | 5.65× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,325.0 | 410.0 | 5.67× faster |
| Array method: mean | 3 elements | 1,458.8 | 257.2 | 5.67× faster |
| linalg.det | 32 × 32 | 5,610.0 | 988.3 | 5.68× faster |
| repeat | 3 elements | 664.1 | 116.8 | 5.69× faster |
| determinant | 32 × 32 | 5,601.8 | 984.7 | 5.69× faster |
| ones | 3 elements | 508.3 | 88.6 | 5.74× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,600.0 | 1,150.0 | 5.74× faster |
| dot | 1,024 elements | 766.7 | 133.5 | 5.74× faster |
| std | 1,024 elements | 5,795.3 | 1,009.0 | 5.74× faster |
| 3D vector squared length | pre-existing rows | 387.2 | 67.4 | 5.74× faster |
| argmin | 3 elements | 704.2 | 122.2 | 5.76× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,534.9 | 439.8 | 5.76× faster |
| 2D vector squared length | pre-existing rows | 388.4 | 66.8 | 5.81× faster |
| Output reuse: nanmin | 512 × 3, float64 | 8,602.6 | 1,472.5 | 5.84× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,900.0 | 1,000.0 | 5.90× faster |
| Arguments: unique options | 512 elements | 14,596.4 | 2,465.7 | 5.92× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,111.8 | 187.7 | 5.92× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,950.5 | 1,000.0 | 5.95× faster |
| unique: return index, return counts, return inverse | 512 elements | 15,525.2 | 2,605.0 | 5.96× faster |
| Output reuse: amin | 512 × 3, float64 | 8,750.9 | 1,423.1 | 6.15× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,300.0 | 210.0 | 6.19× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,600.0 | 900.0 | 6.22× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,075.9 | 1,136.5 | 6.23× faster |
| unique with inverse indices | 512 elements, float64, reversed | 10,600.5 | 1,700.0 | 6.24× faster |
| Array protocol: contains | 1,024 int64 elements | 1,118.9 | 178.4 | 6.27× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,900.0 | 1,100.0 | 6.27× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,900.5 | 1,100.0 | 6.27× faster |
| argsort | 3 elements, non-monotonic | 820.6 | 129.8 | 6.32× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,907.2 | 301.4 | 6.33× faster |
| ravel multi index | 1,024 elements | 3,665.2 | 578.7 | 6.33× faster |
| ptp | 3 elements | 1,264.4 | 197.9 | 6.39× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 9,475.1 | 1,480.0 | 6.40× faster |
| diagflat | 3 elements | 2,276.8 | 355.3 | 6.41× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,800.0 | 900.0 | 6.44× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 9,860.1 | 1,530.0 | 6.44× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 5,203.1 | 800.5 | 6.50× faster |
| linspace: dtype=bool | 8 samples | 2,665.0 | 410.0 | 6.50× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 10,450.0 | 1,600.0 | 6.53× faster |
| around | 3 elements | 765.1 | 116.9 | 6.54× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,200.0 | 1,100.0 | 6.55× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 12,415.1 | 1,890.0 | 6.57× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,700.0 | 410.0 | 6.59× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,694.8 | 256.9 | 6.60× faster |
| linspace: retstep=True | 8 samples | 2,310.0 | 350.0 | 6.60× faster |
| zeros like | 1,024 elements | 853.3 | 129.0 | 6.61× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 9,885.0 | 1,490.1 | 6.63× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,516.9 | 227.3 | 6.67× faster |
| isclose | 1,024 elements | 10,113.4 | 1,490.5 | 6.79× faster |
| searchsorted | 3 elements | 642.3 | 94.5 | 6.80× faster |
| sum | 1,024 elements | 1,077.0 | 157.8 | 6.83× faster |
| Output reuse: nansum | 512 × 3, float64 | 7,896.1 | 1,151.3 | 6.86× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,500.0 | 800.0 | 6.88× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,531.8 | 222.4 | 6.89× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,200.0 | 900.0 | 6.89× faster |
| linspace: endpoint=False | 8 samples | 2,140.0 | 310.0 | 6.90× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,600.0 | 1,100.0 | 6.91× faster |
| ones like | 3 elements | 700.7 | 100.9 | 6.94× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,300.0 | 900.0 | 7.00× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 7,700.5 | 1,100.0 | 7.00× faster |
| outer | 3 elements | 1,167.4 | 165.8 | 7.04× faster |
| linspace | 1,024 elements | 2,863.8 | 406.2 | 7.05× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,605.9 | 227.3 | 7.07× faster |
| argmax | 3 elements | 775.9 | 108.9 | 7.12× faster |
| unique: return index | 8 elements | 2,865.0 | 400.0 | 7.16× faster |
| linspace: array endpoints, axis=1 | 512 samples | 11,820.1 | 1,650.0 | 7.16× faster |
| random.uniform | 3 elements | 1,060.4 | 147.7 | 7.18× faster |
| any | 1,024 elements | 1,295.0 | 179.1 | 7.23× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,800.0 | 800.0 | 7.25× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,433.0 | 197.6 | 7.25× faster |
| zeros like | 3 elements | 640.3 | 88.0 | 7.28× faster |
| round | 3 elements | 665.6 | 90.1 | 7.39× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,610.8 | 217.4 | 7.41× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,910.2 | 3,485.0 | 7.43× faster |
| tile | 1,024 elements | 2,123.4 | 283.6 | 7.49× faster |
| any | 3 elements | 1,147.1 | 152.9 | 7.50× faster |
| prod | 3 elements | 947.2 | 126.2 | 7.51× faster |
| cumsum | 3 elements | 1,018.4 | 133.6 | 7.62× faster |
| Output reuse: any | 512 × 3, float64 | 4,279.1 | 543.5 | 7.87× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,300.0 | 800.0 | 7.88× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,300.0 | 800.0 | 7.88× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,300.0 | 800.0 | 7.88× faster |
| interp.unordered | 1,024 elements | 35,820.8 | 4,537.8 | 7.89× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,600.2 | 3,480.0 | 7.93× faster |
| allclose | 1,024 elements | 11,206.1 | 1,393.0 | 8.04× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,110.2 | 3,315.0 | 8.18× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,400.0 | 900.0 | 8.22× faster |
| Arguments: interp period | 8 elements | 5,702.2 | 691.8 | 8.24× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,330.0 | 280.0 | 8.32× faster |
| nansum | 1,024 elements, finite/NaN | 4,081.1 | 488.4 | 8.36× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,340.0 | 280.0 | 8.36× faster |
| mean | 1,024 elements | 1,829.0 | 217.7 | 8.40× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,830.2 | 3,070.0 | 8.41× faster |
| 2D vector squared distance | pre-existing rows | 599.5 | 71.2 | 8.42× faster |
| sum | 3 elements | 853.8 | 101.4 | 8.42× faster |
| squared distance | 3 elements | 590.4 | 69.9 | 8.45× faster |
| amax | 3 elements | 854.2 | 101.1 | 8.45× faster |
| amin | 3 elements | 852.5 | 100.2 | 8.51× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 25,030.2 | 2,940.0 | 8.51× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,900.0 | 800.0 | 8.62× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,470.0 | 170.0 | 8.65× faster |
| 3D vector squared distance | pre-existing rows | 624.4 | 71.3 | 8.76× faster |
| isposinf | 3 elements | 1,016.4 | 115.8 | 8.78× faster |
| clip | 3 elements | 1,232.4 | 138.4 | 8.90× faster |
| fabs | 1,024 elements | 1,809.7 | 202.4 | 8.94× faster |
| isneginf | 3 elements | 876.9 | 98.0 | 8.95× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,570.2 | 2,955.0 | 8.99× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 27,335.2 | 3,000.1 | 9.11× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,725.2 | 3,035.0 | 9.14× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,140.1 | 890.0 | 9.15× faster |
| cumprod | 3 elements | 927.8 | 100.6 | 9.22× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,917.2 | 207.5 | 9.24× faster |
| indices | 2 × 2 | 1,625.1 | 175.2 | 9.28× faster |
| interp.periodic | 3 elements | 5,281.6 | 568.8 | 9.29× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 16,601.8 | 1,776.4 | 9.35× faster |
| linalg.norm | 3 elements | 701.0 | 73.8 | 9.50× faster |
| 2D vector length (norm) | pre-existing rows | 727.0 | 76.3 | 9.53× faster |
| cross | 1,024 × 3 | 14,999.8 | 1,565.2 | 9.58× faster |
| 3D vector length (norm) | pre-existing rows | 729.3 | 76.1 | 9.58× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,015.0 | 210.0 | 9.60× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,618.8 | 271.8 | 9.64× faster |
| all | 3 elements | 1,037.0 | 107.4 | 9.66× faster |
| distance | 3 elements | 961.2 | 98.1 | 9.80× faster |
| roll | 1,024 elements | 4,292.9 | 436.0 | 9.85× faster |
| Output reuse: mean | 8 × 3, float64 | 2,391.6 | 237.2 | 10.08× faster |
| 3D vector distance | pre-existing rows | 1,005.2 | 97.8 | 10.28× faster |
| mean | 3 elements | 1,639.5 | 152.9 | 10.72× faster |
| sort | 1,024 elements, non-monotonic, repeated | 15,788.2 | 1,465.2 | 10.78× faster |
| 2D vector distance | pre-existing rows | 1,007.6 | 93.3 | 10.80× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,357.0 | 217.4 | 10.84× faster |
| Output reuse: all | 512 × 3, float64 | 4,694.2 | 425.0 | 11.05× faster |
| nansum | 3 elements, finite/NaN | 2,196.7 | 196.5 | 11.18× faster |
| determinant | 3 × 3 | 1,367.9 | 121.0 | 11.30× faster |
| linalg.det | 3 × 3 | 1,365.9 | 120.7 | 11.32× faster |
| Output reuse: var | 8 × 3, float64 | 4,526.2 | 395.3 | 11.45× faster |
| Output reuse: std | 8 × 3, float64 | 5,129.0 | 424.9 | 12.07× faster |
| linspace | 3 elements | 2,229.0 | 183.0 | 12.18× faster |
| mean method: out | 512 × 4 × 3, float64 | 25,885.2 | 2,125.0 | 12.18× faster |
| normalize | 3 elements | 1,057.4 | 86.3 | 12.25× faster |
| random.randint | 3 elements | 2,432.9 | 192.3 | 12.65× faster |
| 3D vector normalization | pre-existing rows | 1,134.1 | 88.7 | 12.79× faster |
| argwhere | 3 elements | 1,370.5 | 106.7 | 12.84× faster |
| 2D vector normalization | pre-existing rows | 1,137.8 | 88.1 | 12.91× faster |
| Arguments: var correction | 8 × 3, float64 | 4,822.7 | 370.6 | 13.01× faster |
| unique: return counts | 8 elements | 4,835.0 | 370.0 | 13.07× faster |
| Arguments: unique equal nan | 8 elements | 4,694.1 | 345.9 | 13.57× faster |
| roll | 3 elements | 3,955.4 | 290.5 | 13.62× faster |
| tile | 3 elements | 1,903.7 | 139.1 | 13.69× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,920.0 | 560.0 | 14.14× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 25,895.3 | 1,820.0 | 14.23× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,305.0 | 510.1 | 14.32× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 23,945.2 | 1,655.0 | 14.47× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 25,840.2 | 1,780.0 | 14.52× faster |
| mean function: out | 512 × 4 × 3, float64 | 26,515.2 | 1,790.0 | 14.81× faster |
| Arguments: var ddof | 8 × 3, float64 | 4,985.6 | 336.0 | 14.84× faster |
| nanmax | 3 elements, finite/NaN | 1,660.7 | 108.4 | 15.32× faster |
| Array protocol: contains | 3 int64 elements | 969.0 | 63.1 | 15.36× faster |
| nanmin | 3 elements, finite/NaN | 1,651.8 | 105.9 | 15.60× faster |
| Arguments: unique options | 8 elements | 8,246.9 | 504.1 | 16.36× faster |
| sum method: out | 512 × 4 × 3, float64 | 23,540.2 | 1,410.0 | 16.70× faster |
| Arguments: std correction | 8 × 3, float64 | 5,633.0 | 336.0 | 16.76× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,667.6 | 336.0 | 16.87× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,549.0 | 326.1 | 17.02× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,218.0 | 291.5 | 17.90× faster |
| sum function: out | 512 × 4 × 3, float64 | 24,390.2 | 1,360.0 | 17.93× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 24,825.2 | 1,370.0 | 18.12× faster |
| Output reuse: ptp | 512 × 3, float64 | 15,525.3 | 830.1 | 18.70× faster |
| unique | 3 elements | 4,268.0 | 202.1 | 21.12× faster |
| std | 3 elements | 5,028.2 | 216.7 | 23.20× faster |
| 3D vector cross product | pre-existing rows | 10,519.1 | 360.6 | 29.17× faster |
| isclose | 3 elements | 8,198.3 | 266.7 | 30.74× faster |
| unique: axis=0, return index | 8 × 2 | 14,725.1 | 470.0 | 31.33× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 18,811.2 | 592.9 | 31.73× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 20,780.2 | 620.0 | 33.52× faster |
| unique: axis=0, return counts | 512 × 2 | 132,291.1 | 3,745.0 | 35.32× faster |
| unique: axis=0, return counts | 8 × 2 | 16,790.1 | 470.0 | 35.72× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 145,861.3 | 3,980.1 | 36.65× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 187,455.2 | 5,005.5 | 37.45× faster |
| unique: axis=0, return index | 512 × 2 | 137,881.2 | 3,390.1 | 40.67× faster |
| allclose | 3 elements | 9,219.2 | 145.5 | 63.36× faster |
| cross | 3 elements | 10,098.7 | 88.7 | 113.85× faster |
| Array protocol: repr | 3 int64 elements | 12,358.1 | 103.7 | 119.17× faster |
| coplanar | 4 points | 12,175.5 | 46.1 | 264.11× faster |
| coplanar | 1,024 points | 703,903.8 | 861.2 | 817.35× faster |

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

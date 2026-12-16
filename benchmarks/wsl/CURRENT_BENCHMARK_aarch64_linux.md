# nvarray full benchmark (aarch64, linux)

**2026-12-16 08:01 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1991/1997**
Median nvarray vs NumPy: **2.42× faster** · Average nvarray vs NumPy: **4.04× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, reversed | 1,162.8 | 1,217.1 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 57.3 | 59.8 | 1.04× slower |
| asarray **NumPy wins** | 3 elements | 57.3 | 58.8 | 1.03× slower |
| asarray **NumPy wins** | 1,024 elements | 57.3 | 58.8 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 57.8 | 59.3 | 1.03× slower |
| Array protocol: len | 1,024 int64 elements | 47.2 | 47.2 | same speed |
| Array protocol: len | 3 int64 elements | 47.6 | 47.0 | 1.01× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 76,438.7 | 73,642.8 | 1.04× faster |
| Array method: tolist | 3 elements | 114.6 | 109.9 | 1.04× faster |
| Array method: tobytes | 1,024 elements | 187.0 | 178.5 | 1.05× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 60,523.7 | 56,902.9 | 1.06× faster |
| Array method: tolist | 1,024 elements | 14,790.0 | 13,819.2 | 1.07× faster |
| Arguments: asarray copy | 512 × 3, float64 | 149.3 | 139.4 | 1.07× faster |
| Arguments: array copy | 8 × 3, float64 | 149.4 | 139.4 | 1.07× faster |
| Arguments: array copy | 512 × 3, float64 | 149.4 | 139.4 | 1.07× faster |
| Array method: transpose | 3 elements | 156.5 | 144.5 | 1.08× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 72,385.3 | 65,737.3 | 1.10× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 50,753.8 | 45,285.5 | 1.12× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| Array method: transpose | 1,024 elements | 161.5 | 142.5 | 1.13× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,030.5 | 907.9 | 1.14× faster |
| Array method: tolist.rows | 3 × 3 float64 | 187.9 | 165.5 | 1.14× faster |
| Array method: reshape | 1,024 elements | 144.4 | 125.7 | 1.15× faster |
| Array method: tobytes | 3 elements | 85.9 | 74.5 | 1.15× faster |
| Array protocol: reversed | 3 int64 elements | 230.3 | 199.7 | 1.15× faster |
| Arguments: asarray copy | 8 × 3, float64 | 149.4 | 129.5 | 1.15× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 680.0 | 583.0 | 1.17× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 680.0 | 582.9 | 1.17× faster |
| in-place power | 3 elements | 697.0 | 597.0 | 1.17× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 123.1 | 101.7 | 1.21× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,099.0 | 900.0 | 1.22× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,069.0 | 874.0 | 1.22× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,012.5 | 810.0 | 1.25× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 799.0 | 1.25× faster |
| Array method: ravel | 3 elements | 97.7 | 77.9 | 1.25× faster |
| Array method: ravel | 1,024 elements | 98.2 | 77.6 | 1.27× faster |
| bincount | 3 elements | 205.2 | 161.9 | 1.27× faster |
| Arguments: astype copy | 8 × 3, float64 | 164.3 | 129.5 | 1.27× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,300.0 | 999.9 | 1.30× faster |
| Output reuse: sqrt | 512 × 3, float64 | 706.9 | 542.7 | 1.30× faster |
| Arguments: astype copy | 512 × 3, float64 | 169.3 | 129.5 | 1.31× faster |
| zeros | 1,024 elements | 176.3 | 134.6 | 1.31× faster |
| Array method: reshape | 3 elements | 144.4 | 110.0 | 1.31× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 8,197.5 | 6,198.0 | 1.32× faster |
| take | 1,024 elements | 1,222.1 | 922.5 | 1.32× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 777.0 | 583.0 | 1.33× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 777.0 | 583.0 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 777.0 | 583.0 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 777.0 | 583.0 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 777.0 | 583.0 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 777.0 | 583.0 | 1.33× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,397.0 | 6,298.0 | 1.33× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,165.5 | 874.0 | 1.33× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 777.5 | 583.0 | 1.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,013.0 | 759.5 | 1.33× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,166.0 | 874.0 | 1.33× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 749.5 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 778.0 | 583.0 | 1.33× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 949.5 | 699.5 | 1.36× faster |
| iterable | 1,024 elements | 98.1 | 71.7 | 1.37× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,406.9 | 1,756.0 | 1.37× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,069.0 | 777.0 | 1.38× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,069.0 | 777.0 | 1.38× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,100.0 | 799.5 | 1.38× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,099.5 | 799.0 | 1.38× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 799.0 | 1.38× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 799.0 | 1.38× faster |
| in-place bitwise or | 1,024 elements | 1,096.0 | 796.0 | 1.38× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,249.5 | 899.0 | 1.39× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,360.0 | 972.0 | 1.40× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,360.0 | 972.0 | 1.40× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,418.0 | 1,013.0 | 1.40× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 10,822.3 | 7,679.6 | 1.41× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,166.0 | 826.0 | 1.41× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,166.0 | 825.5 | 1.41× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 10,841.8 | 7,635.8 | 1.42× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 999.0 | 700.0 | 1.43× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 999.0 | 700.0 | 1.43× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 11,016.6 | 7,718.4 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,012.0 | 709.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,012.0 | 709.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,012.0 | 709.0 | 1.43× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 999.5 | 700.0 | 1.43× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 971.0 | 680.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,012.5 | 709.0 | 1.43× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,013.0 | 709.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,013.0 | 709.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,013.0 | 709.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,013.0 | 709.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,013.0 | 709.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,013.0 | 708.0 | 1.43× faster |
| Arguments: sort descending | 512 × 3, float64 | 5,904.7 | 4,122.4 | 1.43× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,234.5 | 1,554.5 | 1.44× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,149.5 | 799.0 | 1.44× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,299.0 | 900.0 | 1.44× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,263.0 | 874.0 | 1.45× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 899.0 | 1.45× faster |
| random.seed | seed value | 1,176.2 | 809.4 | 1.45× faster |
| fabs | 3 elements | 201.7 | 138.5 | 1.46× faster |
| Arguments: bincount weights | 8 elements | 348.5 | 239.0 | 1.46× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 627.3 | 428.2 | 1.46× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,099.0 | 749.5 | 1.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,114.0 | 759.5 | 1.47× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 749.5 | 1.47× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 749.5 | 1.47× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 749.5 | 1.47× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 749.5 | 1.47× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 749.5 | 1.47× faster |
| nvarray | 1,024 elements | 176.4 | 120.1 | 1.47× faster |
| Output reuse: isfinite | 512 × 3, float64 | 398.3 | 268.9 | 1.48× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,299.0 | 2,899.0 | 1.48× faster |
| sqrt | 1,024 elements | 493.5 | 332.6 | 1.48× faster |
| random.rand | 1,024 elements | 3,173.7 | 2,125.1 | 1.49× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,166.0 | 778.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,166.0 | 778.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,199.0 | 800.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,199.0 | 800.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,199.0 | 800.0 | 1.50× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,199.0 | 800.0 | 1.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,518.5 | 1,013.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 874.0 | 583.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 874.0 | 583.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 874.0 | 583.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 874.0 | 583.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 874.0 | 583.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 874.0 | 583.0 | 1.50× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 874.0 | 583.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 874.0 | 583.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 874.0 | 583.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 874.0 | 583.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,165.0 | 777.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,165.5 | 777.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,165.5 | 777.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,165.5 | 777.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,165.5 | 777.0 | 1.50× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 874.5 | 583.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 874.5 | 583.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 874.5 | 583.0 | 1.50× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,038.0 | 2,025.0 | 1.50× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,199.0 | 799.0 | 1.50× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,199.0 | 799.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,166.0 | 777.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,166.0 | 777.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,166.0 | 777.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,166.0 | 777.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,166.0 | 777.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,166.0 | 777.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,166.0 | 777.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,166.0 | 777.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,166.0 | 777.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,166.0 | 777.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,166.0 | 777.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,166.0 | 777.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,166.0 | 777.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,166.0 | 777.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,166.0 | 777.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,166.0 | 777.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,166.0 | 777.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,166.0 | 777.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,166.0 | 777.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,166.0 | 777.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,166.0 | 777.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,166.0 | 777.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,166.0 | 777.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,166.0 | 777.0 | 1.50× faster |
| in-place mod | 3 elements | 896.0 | 597.0 | 1.50× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 875.0 | 583.0 | 1.50× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,261.8 | 2,839.5 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 799.5 | 1.50× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,200.0 | 799.5 | 1.50× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,457.5 | 971.0 | 1.50× faster |
| in-place bitwise or | 3 elements | 896.5 | 597.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 799.0 | 1.50× faster |
| in-place bitwise and | 3 elements | 897.0 | 597.0 | 1.50× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,398.0 | 2,899.0 | 1.52× faster |
| Output reuse: isnan | 512 × 3, float64 | 408.3 | 268.8 | 1.52× faster |
| Output reuse: isinf | 512 × 3, float64 | 408.3 | 268.8 | 1.52× faster |
| Output reuse: floor divide | 512 × 3, float64 | 6,074.0 | 3,993.0 | 1.52× faster |
| float64 | scalar 1,024 | 106.2 | 69.8 | 1.52× faster |
| nvarray | 3 elements | 117.5 | 77.1 | 1.52× faster |
| zeros | 3 elements | 115.5 | 75.7 | 1.53× faster |
| Output reuse: radians | 8 × 3, float64 | 288.8 | 189.2 | 1.53× faster |
| Output reuse: subtract | 512 × 3, float64 | 562.6 | 368.4 | 1.53× faster |
| float64 | scalar 3 | 106.2 | 69.3 | 1.53× faster |
| greater | 1,024 elements | 356.4 | 232.4 | 1.53× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,149.5 | 749.5 | 1.53× faster |
| vector norm: ord=3, axis=0 | 512 elements | 4,808.9 | 3,128.2 | 1.54× faster |
| Output reuse: add | 512 × 3, float64 | 567.6 | 368.5 | 1.54× faster |
| Output reuse: signbit | 512 × 3, float64 | 368.4 | 239.0 | 1.54× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,722.0 | 1,114.0 | 1.55× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,139.0 | 2,026.0 | 1.55× faster |
| multiply | 1,024 elements | 396.9 | 255.7 | 1.55× faster |
| log10 | 3 elements | 210.7 | 135.5 | 1.55× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,400.0 | 900.0 | 1.56× faster |
| Output reuse: arcsin | 512 × 3, float64 | 5,297.4 | 3,405.4 | 1.56× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,360.0 | 874.0 | 1.56× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,360.0 | 874.0 | 1.56× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,249.5 | 800.0 | 1.56× faster |
| empty | 1,024 elements | 141.6 | 90.6 | 1.56× faster |
| empty | 3 elements | 117.2 | 74.9 | 1.56× faster |
| Output reuse: multiply | 512 × 3, float64 | 577.5 | 368.5 | 1.57× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,099.0 | 700.0 | 1.57× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,099.5 | 700.0 | 1.57× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,099.5 | 700.0 | 1.57× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,099.5 | 700.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,099.5 | 700.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,099.5 | 700.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,099.5 | 700.0 | 1.57× faster |
| in-place power | 1,024 elements | 1,095.0 | 697.0 | 1.57× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,099.0 | 699.5 | 1.57× faster |
| sqrt out | 512 elements | 439.8 | 279.9 | 1.57× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,137.0 | 1,360.0 | 1.57× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 328.6 | 209.1 | 1.57× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,137.5 | 1,360.0 | 1.57× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,069.0 | 680.0 | 1.57× faster |
| iterable | 3 elements | 95.6 | 60.8 | 1.57× faster |
| in-place bitwise xor | 1,024 elements | 1,096.0 | 697.0 | 1.57× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 699.5 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,099.5 | 699.0 | 1.57× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 699.0 | 1.57× faster |
| sin out | 8 elements | 299.9 | 189.9 | 1.58× faster |
| arctan | 1,024 elements | 2,969.0 | 1,879.0 | 1.58× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 12,796.0 | 8,097.5 | 1.58× faster |
| fmin | 1,024 elements | 420.1 | 265.6 | 1.58× faster |
| in-place right shift | 3 elements | 946.0 | 597.0 | 1.58× faster |
| array | 3 elements | 190.9 | 120.2 | 1.59× faster |
| arcsin | 1,024 elements | 3,690.8 | 2,320.9 | 1.59× faster |
| Output reuse: abs | 512 × 3, float64 | 428.1 | 268.9 | 1.59× faster |
| Output reuse: square | 512 × 3, float64 | 428.1 | 268.8 | 1.59× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 4,799.1 | 3,011.6 | 1.59× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,554.5 | 972.0 | 1.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,166.0 | 729.0 | 1.60× faster |
| Arguments: empty like shape | 8 × 3, float64 | 318.6 | 199.1 | 1.60× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,199.5 | 749.5 | 1.60× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,166.0 | 728.5 | 1.60× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,166.0 | 728.5 | 1.60× faster |
| Output reuse: degrees | 8 × 3, float64 | 288.8 | 179.3 | 1.61× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,040.0 | 1,263.0 | 1.62× faster |
| Output reuse: trunc | 512 × 3, float64 | 418.2 | 258.9 | 1.62× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,098.0 | 4,998.0 | 1.62× faster |
| isnan | 1,024 elements | 310.8 | 191.8 | 1.62× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,263.0 | 778.0 | 1.62× faster |
| isinf | 1,024 elements | 309.8 | 190.8 | 1.62× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,299.0 | 800.0 | 1.62× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,299.0 | 800.0 | 1.62× faster |
| Array method: copy | 1,024 elements | 277.8 | 171.0 | 1.62× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,263.0 | 777.0 | 1.63× faster |
| fmax | 3 elements | 229.8 | 141.0 | 1.63× faster |
| integer subtract | 1,024 elements, int64 | 419.7 | 257.0 | 1.63× faster |
| integer less | 1,024 elements, int64 | 351.8 | 215.2 | 1.63× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,197.0 | 4,999.0 | 1.64× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,149.5 | 700.0 | 1.64× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,149.5 | 700.0 | 1.64× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,149.5 | 700.0 | 1.64× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,299.5 | 1,399.0 | 1.64× faster |
| Array protocol: unpickle | 3 int64 elements | 2,139.3 | 1,301.3 | 1.64× faster |
| radians | 3 elements | 189.9 | 115.4 | 1.65× faster |
| deg2rad | 3 elements | 189.0 | 114.8 | 1.65× faster |
| trunc | 3 elements | 204.2 | 124.0 | 1.65× faster |
| Arguments: bincount weights | 512 elements | 836.4 | 507.9 | 1.65× faster |
| Arguments: empty like shape | 512 × 3, float64 | 328.6 | 199.1 | 1.65× faster |
| Output reuse: arctan | 8 × 3, float64 | 328.6 | 199.1 | 1.65× faster |
| integer equal | 1,024 elements, int64 | 357.1 | 216.2 | 1.65× faster |
| Output reuse: rint | 512 × 3, float64 | 428.1 | 258.9 | 1.65× faster |
| less | 1,024 elements | 360.8 | 218.1 | 1.65× faster |
| floor divide | 1,024 elements | 4,180.9 | 2,527.2 | 1.65× faster |
| Array method: all | 1,024 elements | 676.6 | 408.8 | 1.66× faster |
| fmax | 1,024 elements | 396.2 | 239.2 | 1.66× faster |
| copy | 1,024 elements | 404.0 | 243.6 | 1.66× faster |
| Arguments: argsort descending | 512 × 3, float64 | 6,945.3 | 4,187.0 | 1.66× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 8,297.0 | 4,998.5 | 1.66× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 8,297.0 | 4,998.0 | 1.66× faster |
| Array method: copy | 3 elements | 151.4 | 91.2 | 1.66× faster |
| exp | 3 elements | 204.2 | 123.0 | 1.66× faster |
| integer greater | 1,024 elements, int64 | 357.6 | 215.2 | 1.66× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,457.0 | 875.0 | 1.67× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 697.0 | 418.5 | 1.67× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 697.0 | 418.5 | 1.67× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 697.0 | 418.5 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 971.0 | 583.0 | 1.67× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,499.0 | 1,500.0 | 1.67× faster |
| integer greater equal | 1,024 elements, int64 | 360.6 | 216.4 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 971.5 | 582.9 | 1.67× faster |
| in-place bitwise xor | 3 elements | 995.0 | 597.0 | 1.67× faster |
| in-place left shift | 3 elements | 995.0 | 597.0 | 1.67× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 348.5 | 209.1 | 1.67× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 10,997.0 | 6,598.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 972.0 | 583.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 972.0 | 583.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 972.0 | 583.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 972.0 | 583.0 | 1.67× faster |
| in-place floor divide | 3 elements | 995.5 | 597.0 | 1.67× faster |
| integer operator.multiply | 1,024 elements, int64 | 569.8 | 341.1 | 1.67× faster |
| less equal | 1,024 elements | 360.0 | 215.1 | 1.67× faster |
| greater equal | 1,024 elements | 356.4 | 212.6 | 1.68× faster |
| Output reuse: minimum | 512 × 3, float64 | 751.8 | 448.3 | 1.68× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 8,397.5 | 4,999.0 | 1.68× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 8,397.5 | 4,999.0 | 1.68× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 418.2 | 248.9 | 1.68× faster |
| Output reuse: maximum | 512 × 3, float64 | 746.8 | 443.4 | 1.68× faster |
| Array method: flatten | 3 elements | 154.6 | 91.6 | 1.69× faster |
| Output reuse: negative | 512 × 3, float64 | 438.2 | 258.9 | 1.69× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 649.5 | 1.69× faster |
| mod | 3 elements | 222.9 | 131.6 | 1.69× faster |
| remainder | 3 elements | 223.1 | 131.6 | 1.70× faster |
| equal | 1,024 elements | 355.7 | 209.6 | 1.70× faster |
| squeeze | 1 × 16 × 64 | 206.2 | 121.5 | 1.70× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,722.0 | 1,013.0 | 1.70× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,497.0 | 4,998.5 | 1.70× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 507.8 | 298.7 | 1.70× faster |
| Output reuse: divide | 512 × 3, float64 | 627.3 | 368.5 | 1.70× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,299.0 | 1,349.5 | 1.70× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,199.0 | 700.0 | 1.71× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,199.0 | 700.0 | 1.71× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,199.0 | 700.0 | 1.71× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,199.0 | 700.0 | 1.71× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,199.0 | 700.0 | 1.71× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,199.0 | 700.0 | 1.71× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,199.0 | 700.0 | 1.71× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,199.0 | 700.0 | 1.71× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,199.0 | 700.0 | 1.71× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,199.0 | 700.0 | 1.71× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,199.0 | 700.0 | 1.71× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,199.0 | 700.0 | 1.71× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,165.0 | 680.0 | 1.71× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,199.5 | 700.0 | 1.71× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,199.5 | 700.0 | 1.71× faster |
| Output reuse: log1p | 8 × 3, float64 | 358.4 | 209.1 | 1.71× faster |
| Output reuse: divmod | 8 × 3, float64 | 716.9 | 418.2 | 1.71× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| in-place bitwise and | 1,024 elements | 1,195.0 | 697.0 | 1.71× faster |
| in-place left shift | 1,024 elements | 1,195.0 | 697.0 | 1.71× faster |
| in-place right shift | 1,024 elements | 1,195.0 | 697.0 | 1.71× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,166.0 | 680.0 | 1.71× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,166.0 | 680.0 | 1.71× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,166.0 | 680.0 | 1.71× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,166.0 | 680.0 | 1.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,166.0 | 680.0 | 1.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,166.0 | 680.0 | 1.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,166.0 | 680.0 | 1.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,166.0 | 680.0 | 1.71× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,166.0 | 680.0 | 1.71× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 699.0 | 1.72× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 699.0 | 1.72× faster |
| Output reuse: floor | 512 × 3, float64 | 428.2 | 249.0 | 1.72× faster |
| Output reuse: ceil | 512 × 3, float64 | 428.2 | 249.0 | 1.72× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,597.0 | 4,999.0 | 1.72× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,088.1 | 631.5 | 1.72× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 8,097.5 | 4,699.0 | 1.72× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,097.0 | 4,698.0 | 1.72× faster |
| Array method: flatten | 1,024 elements | 293.5 | 170.2 | 1.72× faster |
| isfinite | 1,024 elements | 300.4 | 173.9 | 1.73× faster |
| arcsinh | 1,024 elements | 5,873.6 | 3,399.8 | 1.73× faster |
| Output reuse: invert | 512 × 3, int64 | 517.8 | 298.9 | 1.73× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,599.5 | 1,500.0 | 1.73× faster |
| integer operator.less | 1,024 elements, int64 | 377.9 | 217.3 | 1.74× faster |
| integer operator.equal | 1,024 elements, int64 | 376.8 | 216.5 | 1.74× faster |
| Arguments: tobytes order | 8 × 3, float64 | 268.8 | 154.3 | 1.74× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 436.2 | 250.2 | 1.74× faster |
| fmin | 3 elements | 235.7 | 135.1 | 1.74× faster |
| sinh | 3 elements | 222.7 | 127.5 | 1.75× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 436.2 | 249.7 | 1.75× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,360.0 | 778.0 | 1.75× faster |
| integer operator.greater equal | 1,024 elements, int64 | 376.4 | 215.3 | 1.75× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,399.0 | 800.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,040.0 | 1,166.0 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,040.0 | 1,166.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,040.5 | 1,166.0 | 1.75× faster |
| Output reuse: sign | 8 × 3, float64 | 278.8 | 159.3 | 1.75× faster |
| Output reuse: square | 8 × 3, float64 | 278.8 | 159.3 | 1.75× faster |
| Output reuse: logical not | 8 × 3, float64 | 278.8 | 159.3 | 1.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,360.0 | 777.0 | 1.75× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,360.0 | 777.0 | 1.75× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,360.0 | 777.0 | 1.75× faster |
| sqrt out | 8 elements | 279.9 | 159.9 | 1.75× faster |
| operator.xor | 1,024 elements | 426.6 | 243.7 | 1.75× faster |
| trunc | 1,024 elements | 370.6 | 211.7 | 1.75× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,418.0 | 810.0 | 1.75× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,418.0 | 810.0 | 1.75× faster |
| signbit | 1,024 elements | 282.0 | 160.9 | 1.75× faster |
| bitwise and | 1,024 elements | 424.8 | 242.3 | 1.75× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,085.3 | 617.4 | 1.76× faster |
| integer operator.subtract | 1,024 elements, int64 | 457.4 | 259.8 | 1.76× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,138.0 | 1,214.0 | 1.76× faster |
| Output reuse: concatenate | 8 × 3, float64 | 517.7 | 293.8 | 1.76× faster |
| integer operator.less equal | 1,024 elements, int64 | 376.6 | 213.5 | 1.76× faster |
| fromiter | 3 elements | 439.6 | 249.2 | 1.76× faster |
| bitwise or | 1,024 elements | 426.7 | 241.6 | 1.77× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 527.7 | 298.7 | 1.77× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 8,961.6 | 5,068.3 | 1.77× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,299.5 | 1,299.5 | 1.77× faster |
| Output reuse: clip | 512 × 3, float64 | 1,553.4 | 876.7 | 1.77× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,595.0 | 2,025.0 | 1.78× faster |
| arcsinh | 3 elements | 215.7 | 121.5 | 1.78× faster |
| rint | 1,024 elements | 324.9 | 182.4 | 1.78× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,265.5 | 709.0 | 1.78× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,249.5 | 700.0 | 1.78× faster |
| Arguments: astype dtype | 8 × 3, float64 | 248.9 | 139.4 | 1.79× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,499.5 | 1,399.0 | 1.79× faster |
| bitwise xor | 1,024 elements | 433.5 | 242.2 | 1.79× faster |
| true divide | 3 elements | 211.2 | 117.9 | 1.79× faster |
| indices | 32 × 32 | 2,053.9 | 1,146.3 | 1.79× faster |
| Arguments: fromiter count | 8 Python integers | 517.8 | 288.8 | 1.79× faster |
| integer not equal | 1,024 elements, int64 | 386.1 | 215.2 | 1.79× faster |
| Output reuse: less | 512 × 3, float64 | 527.8 | 293.9 | 1.80× faster |
| concatenate | 1,024 elements | 610.2 | 339.7 | 1.80× faster |
| not equal | 1,024 elements | 390.4 | 217.3 | 1.80× faster |
| Output reuse: greater | 512 × 3, float64 | 537.7 | 298.9 | 1.80× faster |
| Output reuse: less equal | 512 × 3, float64 | 537.7 | 298.8 | 1.80× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,646.0 | 2,026.0 | 1.80× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 358.5 | 199.2 | 1.80× faster |
| Output reuse: floor | 8 × 3, float64 | 268.9 | 149.4 | 1.80× faster |
| Output reuse: ceil | 8 × 3, float64 | 268.9 | 149.4 | 1.80× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,311.5 | 728.5 | 1.80× faster |
| divide | 3 elements | 209.2 | 116.2 | 1.80× faster |
| rad2deg | 3 elements | 190.5 | 105.8 | 1.80× faster |
| Output reuse: rint | 8 × 3, float64 | 268.9 | 149.3 | 1.80× faster |
| Output reuse: fmin | 512 × 3, float64 | 736.9 | 408.4 | 1.80× faster |
| degrees | 3 elements | 190.2 | 105.3 | 1.81× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 557.6 | 308.7 | 1.81× faster |
| concatenate | 3 elements | 325.8 | 180.3 | 1.81× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,283.0 | 1,263.0 | 1.81× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,626.1 | 2,004.5 | 1.81× faster |
| integer maximum | 1,024 elements, int64 | 395.6 | 218.6 | 1.81× faster |
| where(condition): 1d | 8 elements | 281.7 | 155.4 | 1.81× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,817.0 | 1,554.0 | 1.81× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,817.5 | 1,554.0 | 1.81× faster |
| Output reuse: expm1 | 8 × 3, float64 | 343.5 | 189.1 | 1.82× faster |
| integer minimum | 1,024 elements, int64 | 385.7 | 212.3 | 1.82× faster |
| Output reuse: vecdot | 8 × 3, float64 | 497.9 | 273.8 | 1.82× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,272.6 | 699.5 | 1.82× faster |
| fmin.different | 1,024 elements | 380.8 | 209.3 | 1.82× faster |
| integer add | 3 elements, int64 | 211.9 | 116.4 | 1.82× faster |
| divide | 1,024 elements | 410.8 | 224.7 | 1.83× faster |
| empty like | 3 elements | 175.8 | 96.1 | 1.83× faster |
| Arguments: take clip | 512 × 3, float64 | 1,623.1 | 886.2 | 1.83× faster |
| subtract | 1,024 elements | 399.3 | 218.0 | 1.83× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,099.0 | 600.0 | 1.83× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,069.0 | 583.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,069.0 | 583.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,069.0 | 583.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,069.0 | 583.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,069.0 | 583.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,069.0 | 583.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,069.0 | 583.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,069.0 | 583.0 | 1.83× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,069.0 | 583.0 | 1.83× faster |
| log | 3 elements | 208.2 | 113.1 | 1.84× faster |
| Output reuse: cos | 8 × 3, float64 | 348.5 | 189.2 | 1.84× faster |
| Output reuse: arcsin | 8 × 3, float64 | 348.5 | 189.2 | 1.84× faster |
| Output reuse: greater equal | 512 × 3, float64 | 532.7 | 289.0 | 1.84× faster |
| true divide | 1,024 elements | 416.1 | 225.7 | 1.84× faster |
| Output reuse: arctan | 512 × 3, float64 | 4,978.7 | 2,698.4 | 1.85× faster |
| integer multiply | 1,024 elements, int64 | 601.1 | 325.6 | 1.85× faster |
| ndim | 3 elements | 137.0 | 74.2 | 1.85× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,166.0 | 631.5 | 1.85× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,399.0 | 1,299.0 | 1.85× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,399.0 | 1,299.0 | 1.85× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 649.5 | 1.85× faster |
| Output reuse: sign | 512 × 3, float64 | 846.4 | 458.1 | 1.85× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 607.4 | 328.6 | 1.85× faster |
| Output reuse: fmax | 512 × 3, float64 | 736.8 | 398.5 | 1.85× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 368.4 | 199.2 | 1.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,262.0 | 680.5 | 1.85× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,262.5 | 680.0 | 1.86× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,262.5 | 680.0 | 1.86× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,316.5 | 709.0 | 1.86× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,316.9 | 709.0 | 1.86× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,599.0 | 1,399.0 | 1.86× faster |
| ndim | 1,024 elements | 137.0 | 73.7 | 1.86× faster |
| Output reuse: equal | 512 × 3, float64 | 537.7 | 288.9 | 1.86× faster |
| integer less equal | 1,024 elements, int64 | 400.1 | 214.8 | 1.86× faster |
| fmin.different | 3 elements | 203.3 | 109.1 | 1.86× faster |
| integer operator.not equal | 1,024 elements, int64 | 402.7 | 216.0 | 1.86× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,799.0 | 1,500.0 | 1.87× faster |
| Output reuse: abs | 8 × 3, float64 | 278.8 | 149.4 | 1.87× faster |
| Output reuse: negative | 8 × 3, float64 | 278.8 | 149.4 | 1.87× faster |
| Output reuse: positive | 8 × 3, float64 | 278.8 | 149.4 | 1.87× faster |
| Output reuse: sqrt | 8 × 3, float64 | 278.8 | 149.4 | 1.87× faster |
| Output reuse: trunc | 8 × 3, float64 | 278.8 | 149.4 | 1.87× faster |
| Output reuse: isfinite | 8 × 3, float64 | 278.8 | 149.4 | 1.87× faster |
| Output reuse: invert | 8 × 3, int64 | 278.8 | 149.4 | 1.87× faster |
| Output reuse: isnan | 8 × 3, float64 | 278.8 | 149.3 | 1.87× faster |
| Output reuse: isinf | 8 × 3, float64 | 278.8 | 149.3 | 1.87× faster |
| Output reuse: signbit | 8 × 3, float64 | 278.8 | 149.3 | 1.87× faster |
| size | 1,024 elements | 169.9 | 90.7 | 1.87× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,999.0 | 1,600.0 | 1.87× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 746.8 | 398.3 | 1.87× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 746.8 | 398.3 | 1.87× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,999.0 | 1,599.0 | 1.88× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,999.0 | 1,599.0 | 1.88× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 317.5 | 169.0 | 1.88× faster |
| add | 1,024 elements | 372.5 | 198.2 | 1.88× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,698.0 | 2,499.0 | 1.88× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,698.0 | 2,499.0 | 1.88× faster |
| frombuffer.writable | 1,024 elements | 159.0 | 84.2 | 1.89× faster |
| rint | 3 elements | 203.3 | 107.6 | 1.89× faster |
| Output reuse: log | 8 × 3, float64 | 338.6 | 179.2 | 1.89× faster |
| Output reuse: exp | 8 × 3, float64 | 338.6 | 179.2 | 1.89× faster |
| integer subtract | 3 elements, int64 | 211.2 | 111.7 | 1.89× faster |
| logical xor | 3 elements | 213.2 | 112.7 | 1.89× faster |
| Output reuse: tan | 8 × 3, float64 | 358.4 | 189.2 | 1.89× faster |
| Output reuse: arccos | 8 × 3, float64 | 358.5 | 189.2 | 1.89× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,599.0 | 1,899.0 | 1.90× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 192.1 | 101.3 | 1.90× faster |
| floor divide | 3 elements | 222.1 | 117.0 | 1.90× faster |
| Output reuse: log10 | 8 × 3, float64 | 378.3 | 199.1 | 1.90× faster |
| unique: return counts | 512 elements | 6,158.0 | 3,239.0 | 1.90× faster |
| Arguments: transpose axes | 8 × 3, float64 | 398.3 | 209.1 | 1.90× faster |
| integer multiply | 3 elements, int64 | 214.8 | 112.4 | 1.91× faster |
| random.uniform | 1,024 elements | 4,203.9 | 2,197.4 | 1.91× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 13,196.0 | 6,897.0 | 1.91× faster |
| Array method: astype | 3 elements | 196.1 | 102.4 | 1.92× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,234.0 | 1,166.0 | 1.92× faster |
| frombuffer.writable | 3 elements | 158.5 | 82.7 | 1.92× faster |
| Output reuse: log2 | 8 × 3, float64 | 343.6 | 179.2 | 1.92× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,234.5 | 1,165.0 | 1.92× faster |
| logical or | 1,024 elements | 663.2 | 345.6 | 1.92× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,499.0 | 1,300.0 | 1.92× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,499.0 | 1,300.0 | 1.92× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,499.0 | 1,299.0 | 1.92× faster |
| minimum | 1,024 elements | 399.0 | 207.3 | 1.92× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,777.8 | 922.9 | 1.93× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,699.0 | 1,400.0 | 1.93× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,699.0 | 1,400.0 | 1.93× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,699.0 | 1,400.0 | 1.93× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 806.5 | 418.2 | 1.93× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,623.0 | 1,360.0 | 1.93× faster |
| square | 1,024 elements | 337.2 | 174.8 | 1.93× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,699.0 | 1,399.0 | 1.93× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,699.0 | 1,399.0 | 1.93× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,799.0 | 1,449.5 | 1.93× faster |
| Output reuse: fabs | 8 × 3, float64 | 288.8 | 149.4 | 1.93× faster |
| arctan2 | 3 elements | 226.3 | 116.9 | 1.94× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,299.0 | 1,699.0 | 1.94× faster |
| Output reuse: sin | 8 × 3, float64 | 348.5 | 179.3 | 1.94× faster |
| expm1 | 3 elements | 213.2 | 109.6 | 1.95× faster |
| integer operator.greater | 1,024 elements, int64 | 420.9 | 216.0 | 1.95× faster |
| copysign | 3 elements | 221.8 | 113.6 | 1.95× faster |
| where | 3 elements | 439.3 | 224.8 | 1.95× faster |
| empty like | 1,024 elements | 191.8 | 98.1 | 1.96× faster |
| logical or | 3 elements | 217.9 | 111.4 | 1.96× faster |
| Output reuse: floor divide | 8 × 3, float64 | 468.0 | 238.9 | 1.96× faster |
| right shift | 3 elements | 211.4 | 107.9 | 1.96× faster |
| where(condition): 1d | 512 elements | 971.5 | 495.5 | 1.96× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 507.8 | 258.9 | 1.96× faster |
| logical and | 1,024 elements | 681.1 | 347.2 | 1.96× faster |
| expm1 | 1,024 elements | 3,283.8 | 1,671.8 | 1.96× faster |
| log1p | 1,024 elements | 4,244.2 | 2,158.5 | 1.97× faster |
| log1p | 3 elements | 220.7 | 112.1 | 1.97× faster |
| integer divmod | 3 elements, int64 | 491.0 | 248.9 | 1.97× faster |
| Output reuse: tan | 512 × 3, float64 | 5,441.7 | 2,758.2 | 1.97× faster |
| Arguments: transpose axes | 512 × 3, float64 | 393.3 | 199.2 | 1.97× faster |
| Array method: max | 1,024 elements | 394.3 | 199.7 | 1.97× faster |
| maximum | 1,024 elements | 402.1 | 203.6 | 1.97× faster |
| Arguments: stack dtype | 512 × 3, float64 | 1,966.7 | 995.7 | 1.98× faster |
| integer true divide | 1,024 elements, int64 | 1,063.2 | 537.7 | 1.98× faster |
| exp | 1,024 elements | 3,001.3 | 1,514.4 | 1.98× faster |
| Output reuse: log1p | 512 × 3, float64 | 6,238.4 | 3,146.6 | 1.98× faster |
| integer divide | 1,024 elements, int64 | 1,062.9 | 536.0 | 1.98× faster |
| arctan | 3 elements | 213.7 | 107.1 | 2.00× faster |
| integer negative | 1,024 elements, int64 | 349.8 | 175.1 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,165.0 | 583.0 | 2.00× faster |
| Output reuse: not equal | 512 × 3, float64 | 587.5 | 293.9 | 2.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,199.0 | 1,100.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,165.5 | 583.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,599.0 | 1,300.0 | 2.00× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,599.0 | 1,300.0 | 2.00× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 378.3 | 189.2 | 2.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,199.0 | 1,099.5 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,699.0 | 1,349.5 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,299.0 | 649.5 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,299.0 | 649.5 | 2.00× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,720.0 | 1,360.0 | 2.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,360.0 | 680.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,263.0 | 631.5 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,166.0 | 583.0 | 2.00× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,166.0 | 583.0 | 2.00× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,166.0 | 583.0 | 2.00× faster |
| Output reuse: remainder | 8 × 3, float64 | 458.0 | 229.0 | 2.00× faster |
| Output reuse: sinh | 8 × 3, float64 | 398.3 | 199.1 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,600.0 | 1,299.5 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,599.0 | 1,299.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,599.0 | 1,299.0 | 2.00× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,599.0 | 1,299.0 | 2.00× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,599.0 | 1,299.0 | 2.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,999.0 | 999.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 1,943.0 | 971.0 | 2.00× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,749.0 | 874.0 | 2.00× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 18,044.0 | 8,997.0 | 2.01× faster |
| log2 | 3 elements | 217.2 | 108.1 | 2.01× faster |
| negative | 1,024 elements | 332.3 | 165.2 | 2.01× faster |
| copy | 3 elements | 258.5 | 128.5 | 2.01× faster |
| abs | 1,024 elements | 328.2 | 162.9 | 2.01× faster |
| 3D vector component-wise division | pre-existing rows | 227.3 | 112.7 | 2.02× faster |
| integer pow | 3 elements, int64 | 217.4 | 107.7 | 2.02× faster |
| integer power | 3 elements, int64 | 217.3 | 107.3 | 2.03× faster |
| left shift | 3 elements | 213.6 | 105.3 | 2.03× faster |
| 2D vector component-wise division | pre-existing rows | 225.6 | 111.1 | 2.03× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 11,796.0 | 5,798.0 | 2.03× faster |
| integer floor divide | 3 elements, int64 | 215.9 | 106.1 | 2.03× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 791.6 | 388.3 | 2.04× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 10,597.0 | 5,198.0 | 2.04× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,649.5 | 1,299.5 | 2.04× faster |
| operator.divmod | 3 elements | 507.8 | 248.8 | 2.04× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,397.0 | 4,599.0 | 2.04× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,397.0 | 4,598.0 | 2.04× faster |
| absolute | 1,024 elements | 333.9 | 163.1 | 2.05× faster |
| where(condition): 2d | 8 × 2 | 417.8 | 204.0 | 2.05× faster |
| column stack | 1,024 elements | 1,454.1 | 709.4 | 2.05× faster |
| Output reuse: fmin | 8 × 3, float64 | 388.3 | 189.1 | 2.05× faster |
| Array protocol: pickle | 3 int64 elements | 3,323.4 | 1,617.8 | 2.05× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 368.4 | 179.2 | 2.06× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,119.2 | 544.2 | 2.06× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,278.0 | 3,038.0 | 2.07× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,099.0 | 1,499.5 | 2.07× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,799.5 | 1,349.5 | 2.07× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,699.0 | 1,300.0 | 2.08× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,699.0 | 1,300.0 | 2.08× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,699.0 | 1,300.0 | 2.08× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,699.0 | 1,300.0 | 2.08× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,699.0 | 1,300.0 | 2.08× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,699.0 | 1,300.0 | 2.08× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,699.0 | 1,300.0 | 2.08× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,699.0 | 1,300.0 | 2.08× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,699.0 | 1,300.0 | 2.08× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,699.5 | 1,300.0 | 2.08× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,623.0 | 1,263.0 | 2.08× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,699.0 | 1,299.0 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,699.0 | 1,299.0 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,699.0 | 1,299.0 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,699.0 | 1,299.0 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,699.0 | 1,299.0 | 2.08× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,699.0 | 1,299.0 | 2.08× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,699.0 | 1,299.0 | 2.08× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,699.0 | 1,299.0 | 2.08× faster |
| Arguments: astype dtype | 512 × 3, float64 | 517.8 | 249.0 | 2.08× faster |
| Output reuse: power | 512 × 3, float64 | 8,603.2 | 4,132.3 | 2.08× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,429.0 | 1,166.0 | 2.08× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,499.0 | 1,199.0 | 2.08× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,299.0 | 1,100.0 | 2.09× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,234.5 | 1,069.0 | 2.09× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,235.0 | 1,069.0 | 2.09× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,299.0 | 1,099.0 | 2.09× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,299.0 | 1,099.0 | 2.09× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,978.7 | 2,379.9 | 2.09× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,235.0 | 1,068.0 | 2.09× faster |
| hypot | 3 elements | 219.1 | 104.5 | 2.10× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,294.5 | 617.3 | 2.10× faster |
| logical not | 1,024 elements | 593.4 | 282.8 | 2.10× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,099.0 | 1,000.0 | 2.10× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,099.5 | 1,000.0 | 2.10× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 1,000.0 | 2.10× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,099.0 | 999.5 | 2.10× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,099.0 | 999.0 | 2.10× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,099.0 | 999.0 | 2.10× faster |
| bitwise xor | 3 elements | 211.9 | 100.8 | 2.10× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 398.3 | 189.1 | 2.11× faster |
| Output reuse: exp | 512 × 3, float64 | 4,520.7 | 2,145.8 | 2.11× faster |
| bitwise and | 3 elements | 212.6 | 100.8 | 2.11× faster |
| signbit | 3 elements | 199.8 | 94.6 | 2.11× faster |
| floor | 1,024 elements | 326.1 | 154.3 | 2.11× faster |
| sin | 3 elements | 195.4 | 92.4 | 2.11× faster |
| Array method: astype | 1,024 elements | 403.6 | 190.6 | 2.12× faster |
| right shift | 1,024 elements | 486.0 | 229.3 | 2.12× faster |
| bitwise or | 3 elements | 212.8 | 100.3 | 2.12× faster |
| maximum | 3 elements | 217.4 | 102.4 | 2.12× faster |
| isscalar | 1,024 elements | 453.0 | 213.3 | 2.12× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,399.0 | 1,599.5 | 2.13× faster |
| integer maximum | 3 elements, int64 | 217.0 | 102.1 | 2.13× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,651.5 | 777.0 | 2.13× faster |
| isnan | 3 elements | 203.2 | 95.6 | 2.13× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,399.0 | 1,599.0 | 2.13× faster |
| minimum | 3 elements | 218.9 | 102.9 | 2.13× faster |
| logical and | 3 elements | 219.8 | 103.3 | 2.13× faster |
| square | 3 elements | 205.7 | 96.6 | 2.13× faster |
| cos | 3 elements | 193.3 | 90.6 | 2.13× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,199.0 | 1,499.0 | 2.13× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,197.0 | 4,299.0 | 2.14× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,197.0 | 4,299.0 | 2.14× faster |
| isinf | 3 elements | 204.7 | 95.6 | 2.14× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,457.0 | 680.0 | 2.14× faster |
| integer mod | 3 elements, int64 | 218.4 | 101.8 | 2.15× faster |
| Arguments: round decimals | 512 × 3, float64 | 1,882.0 | 876.2 | 2.15× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,149.5 | 1,000.0 | 2.15× faster |
| operator.right shift | 1,024 elements | 506.0 | 235.1 | 2.15× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,799.0 | 1,300.0 | 2.15× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,799.0 | 1,300.0 | 2.15× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,799.0 | 1,300.0 | 2.15× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,799.0 | 1,300.0 | 2.15× faster |
| greater equal | 3 elements | 212.3 | 98.5 | 2.16× faster |
| arccos | 3 elements | 194.3 | 90.1 | 2.16× faster |
| integer remainder | 3 elements, int64 | 219.9 | 101.9 | 2.16× faster |
| integer operator.add | 3 elements, int64 | 246.3 | 114.0 | 2.16× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 398.3 | 184.2 | 2.16× faster |
| sign | 1,024 elements | 615.7 | 284.5 | 2.16× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,599.0 | 1,200.0 | 2.17× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,599.0 | 1,200.0 | 2.17× faster |
| isfinite | 3 elements | 206.2 | 95.2 | 2.17× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,294.5 | 597.5 | 2.17× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,633.0 | 1,215.0 | 2.17× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,526.0 | 1,165.0 | 2.17× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 8,897.0 | 4,099.0 | 2.17× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 8,897.0 | 4,098.0 | 2.17× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,129.7 | 519.9 | 2.17× faster |
| not equal | 3 elements | 216.9 | 99.6 | 2.18× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,331.0 | 1,069.0 | 2.18× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,399.0 | 1,099.5 | 2.18× faster |
| invert | 3 elements | 186.6 | 85.5 | 2.18× faster |
| integer operator.multiply | 3 elements, int64 | 245.0 | 112.2 | 2.18× faster |
| arcsin | 3 elements | 242.6 | 111.1 | 2.18× faster |
| integer greater | 3 elements, int64 | 218.5 | 100.0 | 2.19× faster |
| less | 3 elements | 219.6 | 100.5 | 2.19× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,700.0 | 778.0 | 2.19× faster |
| Output reuse: left shift | 512 × 3, int64 | 697.0 | 318.8 | 2.19× faster |
| operator.floordiv | 3 elements | 223.4 | 102.1 | 2.19× faster |
| isscalar | 3 elements | 468.0 | 213.8 | 2.19× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,234.0 | 1,020.0 | 2.19× faster |
| integer less equal | 3 elements, int64 | 218.9 | 99.9 | 2.19× faster |
| equal | 3 elements | 217.7 | 99.2 | 2.19× faster |
| integer equal | 3 elements, int64 | 219.8 | 100.0 | 2.20× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,199.0 | 1,000.0 | 2.20× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,199.0 | 1,000.0 | 2.20× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,199.0 | 999.0 | 2.20× faster |
| left shift | 1,024 elements | 460.7 | 209.1 | 2.20× faster |
| sign | 3 elements | 191.1 | 86.7 | 2.20× faster |
| less equal | 3 elements | 220.4 | 99.9 | 2.21× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11,696.0 | 5,299.0 | 2.21× faster |
| integer operator.subtract | 3 elements, int64 | 244.0 | 110.5 | 2.21× faster |
| bitwise invert | 3 elements | 188.7 | 85.4 | 2.21× faster |
| integer greater equal | 3 elements, int64 | 220.1 | 99.6 | 2.21× faster |
| bitwise not | 3 elements | 188.6 | 85.3 | 2.21× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,139.0 | 1,418.0 | 2.21× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,011.5 | 1,360.0 | 2.21× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,012.0 | 1,360.0 | 2.21× faster |
| greater | 3 elements | 218.3 | 98.5 | 2.22× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 18,294.0 | 8,247.5 | 2.22× faster |
| integer positive | 1,024 elements, int64 | 383.2 | 172.7 | 2.22× faster |
| Output reuse: fmax | 8 × 3, float64 | 398.3 | 179.2 | 2.22× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,999.0 | 899.0 | 2.22× faster |
| integer not equal | 3 elements, int64 | 222.0 | 99.7 | 2.23× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,449.5 | 1,100.0 | 2.23× faster |
| integer positive | 3 elements, int64 | 197.1 | 88.5 | 2.23× faster |
| positive | 3 elements | 191.4 | 85.7 | 2.23× faster |
| atleast 1d | 3 elements | 171.4 | 76.7 | 2.23× faster |
| integer operator.add | 1,024 elements, int64 | 457.3 | 204.5 | 2.24× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,798.0 | 1,249.0 | 2.24× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,115.2 | 497.8 | 2.24× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,499.3 | 1,115.2 | 2.24× faster |
| integer negative | 3 elements, int64 | 198.0 | 88.3 | 2.24× faster |
| in-place floor divide | 1,024 elements | 1,792.0 | 797.0 | 2.25× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,799.0 | 800.0 | 2.25× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,699.0 | 1,200.0 | 2.25× faster |
| Output reuse: hypot | 8 × 3, float64 | 448.1 | 199.2 | 2.25× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,645.0 | 1,620.0 | 2.25× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 800.0 | 2.25× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,734.0 | 1,215.0 | 2.25× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 799.9 | 2.25× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,380.0 | 2,835.0 | 2.25× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,148.5 | 1,399.0 | 2.25× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,646.0 | 1,620.0 | 2.25× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,823.0 | 810.0 | 2.25× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,799.5 | 799.5 | 2.25× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,749.0 | 777.0 | 2.25× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,699.0 | 1,199.0 | 2.25× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 799.5 | 2.25× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,799.5 | 799.0 | 2.25× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,800.0 | 799.0 | 2.25× faster |
| integer operator.power | 3 elements, int64 | 234.9 | 104.2 | 2.25× faster |
| Output reuse: right shift | 512 × 3, int64 | 697.1 | 308.8 | 2.26× faster |
| atleast 1d | 1,024 elements | 174.4 | 77.2 | 2.26× faster |
| operator.left shift | 1,024 elements | 475.0 | 210.1 | 2.26× faster |
| integer abs | 1,024 elements, int64 | 386.9 | 171.0 | 2.26× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,429.0 | 1,069.0 | 2.27× faster |
| Arguments: reshape copy | 512 × 3, float64 | 906.2 | 398.3 | 2.28× faster |
| Output reuse: copysign | 8 × 3, float64 | 408.2 | 179.2 | 2.28× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 1,991.5 | 874.0 | 2.28× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 16,695.0 | 7,297.5 | 2.29× faster |
| integer absolute | 1,024 elements, int64 | 391.3 | 171.0 | 2.29× faster |
| Arguments: tobytes order | 512 × 3, float64 | 707.0 | 308.7 | 2.29× faster |
| operator.left shift | 3 elements | 235.2 | 102.6 | 2.29× faster |
| Output reuse: subtract | 8 × 3, float64 | 388.3 | 169.2 | 2.29× faster |
| vstack | 1,024 elements | 1,397.8 | 608.7 | 2.30× faster |
| integer abs | 3 elements, int64 | 197.4 | 85.9 | 2.30× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,299.0 | 1,000.0 | 2.30× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,299.0 | 1,000.0 | 2.30× faster |
| integer operator.negative | 1,024 elements, int64 | 366.7 | 159.5 | 2.30× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,235.0 | 972.0 | 2.30× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,299.0 | 999.5 | 2.30× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,299.0 | 999.5 | 2.30× faster |
| integer absolute | 3 elements, int64 | 198.8 | 86.4 | 2.30× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,299.0 | 999.0 | 2.30× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,299.0 | 999.0 | 2.30× faster |
| atleast 2d | 1,024 elements | 322.3 | 140.0 | 2.30× faster |
| Output reuse: power | 8 × 3, float64 | 527.7 | 229.0 | 2.30× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,999.0 | 1,300.0 | 2.31× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,999.0 | 1,300.0 | 2.31× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 2,914.0 | 1,263.0 | 2.31× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 2,914.5 | 1,263.0 | 2.31× faster |
| sqrt | 3 elements | 189.8 | 82.2 | 2.31× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 9,697.0 | 4,199.0 | 2.31× faster |
| result type | 3 elements | 144.3 | 62.4 | 2.31× faster |
| Output reuse: divide | 8 × 3, float64 | 393.3 | 169.3 | 2.32× faster |
| integer add | 1,024 elements, int64 | 429.0 | 184.2 | 2.33× faster |
| result type | 1,024 elements | 145.0 | 62.2 | 2.33× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,799.0 | 1,200.0 | 2.33× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,799.0 | 1,200.0 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,360.0 | 583.0 | 2.33× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 9,394.9 | 4,025.1 | 2.33× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,040.0 | 874.0 | 2.33× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,799.0 | 1,199.0 | 2.33× faster |
| atleast 2d | 3 elements | 325.8 | 139.5 | 2.34× faster |
| operator.xor | 3 elements | 233.0 | 99.7 | 2.34× faster |
| log | 1,024 elements | 3,111.9 | 1,331.5 | 2.34× faster |
| integer operator.greater equal | 3 elements, int64 | 231.7 | 99.1 | 2.34× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,049.0 | 1,300.0 | 2.35× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,048.5 | 1,299.0 | 2.35× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,697.5 | 3,699.0 | 2.35× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,698.0 | 3,699.0 | 2.35× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,697.0 | 3,698.0 | 2.35× faster |
| Output reuse: add | 8 × 3, float64 | 398.3 | 169.3 | 2.35× faster |
| Output reuse: maximum | 8 × 3, float64 | 398.3 | 169.3 | 2.35× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,999.0 | 849.5 | 2.35× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,999.0 | 849.5 | 2.35× faster |
| integer operator.remainder | 3 elements, int64 | 235.9 | 100.2 | 2.35× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,298.0 | 1,400.0 | 2.36× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,341.0 | 1,417.0 | 2.36× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,197.0 | 3,899.0 | 2.36× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 9,197.0 | 3,899.0 | 2.36× faster |
| integer operator.bitwise and | 3 elements, int64 | 241.2 | 102.2 | 2.36× faster |
| copysign | 1,024 elements | 648.4 | 274.6 | 2.36× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,599.0 | 1,100.0 | 2.36× faster |
| Array method: min | 1,024 elements | 460.4 | 194.8 | 2.36× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,599.0 | 1,099.5 | 2.36× faster |
| integer minimum | 3 elements, int64 | 232.4 | 98.3 | 2.36× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,633.0 | 1,113.5 | 2.36× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,599.0 | 1,099.0 | 2.36× faster |
| integer operator.bitwise or | 3 elements, int64 | 243.0 | 102.6 | 2.37× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,199.0 | 1,349.5 | 2.37× faster |
| negative | 3 elements | 192.3 | 81.1 | 2.37× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,297.5 | 3,499.0 | 2.37× faster |
| integer operator.less | 3 elements, int64 | 237.8 | 100.2 | 2.37× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,899.0 | 800.0 | 2.37× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,899.0 | 800.0 | 2.37× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,899.0 | 800.0 | 2.37× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,899.0 | 800.0 | 2.37× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,899.0 | 800.0 | 2.37× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,899.0 | 800.0 | 2.37× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,899.0 | 800.0 | 2.37× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,899.0 | 800.0 | 2.37× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,899.0 | 800.0 | 2.37× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,899.0 | 800.0 | 2.37× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,899.0 | 800.0 | 2.37× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,899.0 | 800.0 | 2.37× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,899.0 | 799.9 | 2.37× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,899.5 | 800.0 | 2.37× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,899.5 | 800.0 | 2.37× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,845.0 | 777.0 | 2.37× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,845.0 | 777.0 | 2.37× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,899.5 | 799.9 | 2.37× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| Output reuse: arccos | 512 × 3, float64 | 5,486.5 | 2,310.1 | 2.38× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,899.0 | 799.5 | 2.38× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,899.0 | 799.5 | 2.38× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,899.0 | 799.5 | 2.38× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,899.0 | 799.5 | 2.38× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,924.0 | 810.0 | 2.38× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,924.0 | 810.0 | 2.38× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,924.0 | 810.0 | 2.38× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,924.0 | 810.0 | 2.38× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,924.0 | 810.0 | 2.38× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,924.0 | 810.0 | 2.38× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,924.0 | 810.0 | 2.38× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,924.0 | 810.0 | 2.38× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,924.0 | 810.0 | 2.38× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,924.0 | 810.0 | 2.38× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,924.0 | 810.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,924.0 | 810.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,924.0 | 810.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,924.0 | 810.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,924.0 | 810.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,924.0 | 810.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,924.0 | 810.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,924.0 | 810.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,899.0 | 799.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,899.0 | 799.0 | 2.38× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,899.0 | 799.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 799.0 | 2.38× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,797.0 | 3,698.5 | 2.38× faster |
| arccos | 1,024 elements | 3,779.1 | 1,587.9 | 2.38× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,300.1 | 966.4 | 2.38× faster |
| logical not | 3 elements | 192.9 | 81.0 | 2.38× faster |
| integer operator.greater | 3 elements, int64 | 240.3 | 100.9 | 2.38× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,098.0 | 1,300.0 | 2.38× faster |
| Array method: prod | 3 elements | 377.8 | 158.5 | 2.38× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,099.0 | 1,300.0 | 2.38× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,099.0 | 1,300.0 | 2.38× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 9,297.0 | 3,899.0 | 2.38× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,099.0 | 1,299.5 | 2.38× faster |
| ceil | 1,024 elements | 362.9 | 152.0 | 2.39× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 16,495.0 | 6,898.0 | 2.39× faster |
| tan | 3 elements | 216.5 | 90.5 | 2.39× faster |
| Output reuse: copysign | 512 × 3, float64 | 906.1 | 378.6 | 2.39× faster |
| unravel index | 3 elements | 432.1 | 180.4 | 2.40× faster |
| integer operator.less equal | 3 elements, int64 | 239.8 | 100.0 | 2.40× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,331.0 | 972.0 | 2.40× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,399.0 | 1,000.0 | 2.40× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,399.0 | 1,000.0 | 2.40× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,399.0 | 1,000.0 | 2.40× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,397.0 | 3,499.0 | 2.40× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,598.0 | 1,499.0 | 2.40× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,399.0 | 999.0 | 2.40× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,430.3 | 1,424.7 | 2.41× faster |
| integer operator.equal | 3 elements, int64 | 239.0 | 99.2 | 2.41× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 9,397.0 | 3,898.5 | 2.41× faster |
| abs | 3 elements | 193.6 | 80.3 | 2.41× faster |
| Output reuse: multiply | 8 × 3, float64 | 408.2 | 169.3 | 2.41× faster |
| integer operator.not equal | 3 elements, int64 | 241.2 | 100.0 | 2.41× faster |
| 2D vector absolute value | pre-existing rows | 198.6 | 82.3 | 2.41× faster |
| diagonal | 1 × 3 | 458.3 | 189.8 | 2.41× faster |
| hypot | 1,024 elements | 3,588.6 | 1,483.0 | 2.42× faster |
| absolute | 3 elements | 194.6 | 80.4 | 2.42× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,299.0 | 949.5 | 2.42× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,299.0 | 949.5 | 2.42× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,149.0 | 1,299.0 | 2.42× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 9,697.0 | 3,999.0 | 2.42× faster |
| pow | 3 elements | 232.1 | 95.7 | 2.43× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,697.0 | 3,998.0 | 2.43× faster |
| power | 3 elements | 231.5 | 95.4 | 2.43× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,497.0 | 3,499.0 | 2.43× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,303.0 | 1,360.0 | 2.43× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,303.0 | 1,360.0 | 2.43× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,399.0 | 1,399.0 | 2.43× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,399.0 | 1,399.0 | 2.43× faster |
| 3D vector absolute value | pre-existing rows | 200.4 | 82.3 | 2.43× faster |
| ceil | 3 elements | 191.5 | 78.6 | 2.44× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,949.5 | 800.0 | 2.44× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,949.5 | 800.0 | 2.44× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,949.5 | 800.0 | 2.44× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,949.5 | 799.5 | 2.44× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,148.5 | 1,699.5 | 2.44× faster |
| divmod | 1,024 elements | 4,379.4 | 1,793.9 | 2.44× faster |
| log2 | 1,024 elements | 3,292.3 | 1,347.0 | 2.44× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,342.0 | 1,367.0 | 2.44× faster |
| invert | 1,024 elements | 381.9 | 156.1 | 2.45× faster |
| bitwise not | 1,024 elements | 381.7 | 155.9 | 2.45× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,510.7 | 1,842.2 | 2.45× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,380.0 | 971.0 | 2.45× faster |
| bitwise invert | 1,024 elements | 382.5 | 155.9 | 2.45× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,699.0 | 1,100.0 | 2.45× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,699.0 | 1,100.0 | 2.45× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,699.0 | 1,100.0 | 2.45× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,699.5 | 1,100.0 | 2.45× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,734.0 | 1,114.0 | 2.45× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,734.0 | 1,114.0 | 2.45× faster |
| column stack | 3 elements | 1,008.7 | 411.0 | 2.45× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,699.0 | 1,099.5 | 2.45× faster |
| reshape | 1,024 elements | 451.3 | 183.8 | 2.46× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,699.0 | 1,099.0 | 2.46× faster |
| integer floor divide | 1,024 elements, int64 | 1,042.1 | 424.0 | 2.46× faster |
| arange | 3 elements | 236.2 | 96.1 | 2.46× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,199.0 | 1,300.0 | 2.46× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,199.0 | 1,300.0 | 2.46× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,199.0 | 1,300.0 | 2.46× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,109.0 | 1,263.0 | 2.46× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,109.0 | 1,263.0 | 2.46× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,241.0 | 1,316.5 | 2.46× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,597.0 | 3,898.0 | 2.46× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,597.0 | 3,898.0 | 2.46× faster |
| size | 3 elements | 193.8 | 78.7 | 2.46× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,199.0 | 1,299.0 | 2.46× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,199.0 | 1,299.0 | 2.46× faster |
| pow | 1,024 elements | 6,113.9 | 2,479.4 | 2.47× faster |
| frombuffer | 1,024 elements | 187.9 | 76.2 | 2.47× faster |
| variable-count repeat | 512 elements, float64, reversed | 9,367.5 | 3,797.5 | 2.47× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,198.0 | 1,700.0 | 2.47× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,040.0 | 826.0 | 2.47× faster |
| Output reuse: cos | 512 × 3, float64 | 5,287.4 | 2,140.8 | 2.47× faster |
| power | 1,024 elements | 6,116.6 | 2,473.5 | 2.47× faster |
| Output reuse: log | 512 × 3, float64 | 4,510.7 | 1,822.2 | 2.48× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,633.0 | 1,063.5 | 2.48× faster |
| integer operator.negative | 3 elements, int64 | 207.9 | 83.9 | 2.48× faster |
| around.decimals | 3 elements | 1,344.1 | 541.7 | 2.48× faster |
| variable-count repeat | 512 elements, int64, contiguous | 9,063.0 | 3,645.0 | 2.49× faster |
| flip | 1,024 elements | 301.4 | 121.0 | 2.49× faster |
| frombuffer | 3 elements | 186.4 | 74.8 | 2.49× faster |
| count nonzero | 3 elements | 196.3 | 78.7 | 2.49× faster |
| vstack | 3 elements | 1,081.5 | 432.9 | 2.50× faster |
| Output reuse: minimum | 8 × 3, float64 | 398.3 | 159.4 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,999.0 | 800.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,999.0 | 800.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,999.0 | 800.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,999.0 | 800.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,999.0 | 800.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,999.0 | 800.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,999.0 | 800.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,999.0 | 800.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,999.0 | 800.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,999.0 | 800.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,999.0 | 800.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,999.0 | 800.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,999.0 | 800.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,999.0 | 800.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,999.0 | 800.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,999.0 | 800.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,999.0 | 800.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,999.0 | 800.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,999.0 | 800.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,999.0 | 800.0 | 2.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,999.0 | 800.0 | 2.50× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,999.0 | 800.0 | 2.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,999.0 | 800.0 | 2.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,999.0 | 800.0 | 2.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,999.0 | 800.0 | 2.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,999.0 | 800.0 | 2.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,999.0 | 800.0 | 2.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,999.0 | 799.9 | 2.50× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,999.0 | 1,200.0 | 2.50× faster |
| around.decimals | 1,024 elements | 1,826.1 | 730.6 | 2.50× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,532.0 | 1,013.0 | 2.50× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,497.0 | 3,399.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,025.0 | 810.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,025.0 | 810.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,025.0 | 810.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,025.0 | 810.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,025.0 | 810.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,025.0 | 810.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,025.0 | 810.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,025.0 | 810.0 | 2.50× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,099.6 | 439.8 | 2.50× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,998.0 | 1,999.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,999.0 | 799.5 | 2.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,999.0 | 799.5 | 2.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,999.0 | 799.5 | 2.50× faster |
| Output reuse: equal | 8 × 3, float64 | 398.3 | 159.3 | 2.50× faster |
| Output reuse: less | 8 × 3, float64 | 398.3 | 159.3 | 2.50× faster |
| Output reuse: less equal | 8 × 3, float64 | 398.3 | 159.3 | 2.50× faster |
| Output reuse: greater equal | 8 × 3, float64 | 398.3 | 159.3 | 2.50× faster |
| variable-count repeat | 512 elements, float64, contiguous | 9,114.0 | 3,645.0 | 2.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,943.0 | 777.0 | 2.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,943.0 | 777.0 | 2.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,943.0 | 777.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,026.0 | 810.0 | 2.50× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,428.9 | 971.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,999.0 | 799.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,999.0 | 799.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,999.0 | 799.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,999.0 | 799.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,999.0 | 799.0 | 2.50× faster |
| integer operator.positive | 1,024 elements, int64 | 400.6 | 159.9 | 2.51× faster |
| add | 3 elements | 213.5 | 85.1 | 2.51× faster |
| variable-count repeat | 512 elements, int64, reversed | 9,418.0 | 3,747.0 | 2.51× faster |
| Arguments: reshape copy | 8 × 3, float64 | 702.0 | 278.8 | 2.52× faster |
| Arguments: full like shape | 512 × 3, float64 | 955.9 | 378.4 | 2.53× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,847.0 | 3,898.0 | 2.53× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,597.0 | 3,799.0 | 2.53× faster |
| Array method: min | 3 elements | 318.6 | 125.8 | 2.53× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,899.0 | 749.5 | 2.53× faster |
| round.decimals | 1,024 elements | 1,857.5 | 733.1 | 2.53× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,299.0 | 1,300.0 | 2.54× faster |
| operator.floordiv | 1,024 elements | 1,030.9 | 406.2 | 2.54× faster |
| integer operator.absolute | 1,024 elements, int64 | 408.9 | 161.0 | 2.54× faster |
| integer operator.positive | 3 elements, int64 | 214.3 | 84.3 | 2.54× faster |
| diag | 32 elements | 868.8 | 341.7 | 2.54× faster |
| searchsorted | 1,024 elements | 8,047.5 | 3,161.8 | 2.55× faster |
| operator.divmod | 1,024 elements | 1,666.5 | 654.4 | 2.55× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,799.5 | 1,099.0 | 2.55× faster |
| integer operator.invert | 3 elements, int64 | 216.9 | 85.1 | 2.55× faster |
| integer less | 3 elements, int64 | 246.9 | 96.7 | 2.55× faster |
| Arguments: ones like shape | 512 × 3, float64 | 965.9 | 378.3 | 2.55× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,299.0 | 900.0 | 2.55× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,299.0 | 900.0 | 2.55× faster |
| diag | 3 elements | 656.6 | 257.0 | 2.55× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 662.2 | 258.9 | 2.56× faster |
| Output reuse: not equal | 8 × 3, float64 | 408.3 | 159.3 | 2.56× faster |
| Output reuse: greater | 8 × 3, float64 | 408.3 | 159.3 | 2.56× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,796.5 | 4,199.0 | 2.57× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,398.0 | 2,099.0 | 2.57× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,749.0 | 680.0 | 2.57× faster |
| integer divmod | 1,024 elements, int64 | 1,700.0 | 660.5 | 2.57× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,384.1 | 537.7 | 2.57× faster |
| full | 1,024 elements | 619.7 | 240.6 | 2.58× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,348.5 | 1,300.0 | 2.58× faster |
| bool | scalar 3 | 160.5 | 62.3 | 2.58× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,334.3 | 517.8 | 2.58× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,392.5 | 1,316.0 | 2.58× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,109.7 | 429.8 | 2.58× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,099.0 | 1,199.0 | 2.58× faster |
| multiply | 3 elements | 214.3 | 82.7 | 2.59× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 955.9 | 368.5 | 2.59× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,447.5 | 2,099.5 | 2.59× faster |
| interp.periodic | 1,024 elements | 24,616.4 | 9,479.3 | 2.60× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,599.0 | 1,000.0 | 2.60× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,599.0 | 1,000.0 | 2.60× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,599.0 | 1,000.0 | 2.60× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,599.0 | 1,000.0 | 2.60× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,633.0 | 1,013.0 | 2.60× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,633.0 | 1,013.0 | 2.60× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,974.5 | 759.5 | 2.60× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,526.0 | 971.5 | 2.60× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,599.0 | 999.5 | 2.60× faster |
| shape | 3 elements | 156.9 | 60.3 | 2.60× faster |
| integer operator.invert | 1,024 elements, int64 | 406.0 | 155.9 | 2.60× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,897.0 | 3,798.0 | 2.61× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,946.5 | 4,198.0 | 2.61× faster |
| where(condition): 2d | 512 × 2 | 3,448.7 | 1,321.3 | 2.61× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 4,566.0 | 1,749.0 | 2.61× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 4,566.0 | 1,749.0 | 2.61× faster |
| round.decimals | 3 elements | 1,431.4 | 548.2 | 2.61× faster |
| integer operator.absolute | 3 elements, int64 | 216.9 | 83.0 | 2.61× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 1,981.8 | 757.8 | 2.62× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,303.0 | 1,263.0 | 2.62× faster |
| shape | 1,024 elements | 156.4 | 59.8 | 2.62× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,197.0 | 3,898.0 | 2.62× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,443.0 | 1,316.0 | 2.62× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,399.0 | 1,299.0 | 2.62× faster |
| subtract | 3 elements | 216.8 | 82.8 | 2.62× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,198.0 | 1,600.0 | 2.62× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,126.0 | 810.0 | 2.62× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,126.0 | 810.0 | 2.62× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,126.0 | 810.0 | 2.62× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,126.0 | 810.0 | 2.62× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,126.0 | 810.0 | 2.62× faster |
| 3D vector unary plus | pre-existing rows | 224.5 | 85.5 | 2.63× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,996.0 | 3,798.0 | 2.63× faster |
| Arguments: unique equal nan | 512 elements | 5,979.5 | 2,270.3 | 2.63× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,797.0 | 4,098.5 | 2.63× faster |
| 2D vector unary plus | pre-existing rows | 224.5 | 85.2 | 2.63× faster |
| arctan2 | 1,024 elements | 7,081.4 | 2,687.0 | 2.64× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 10,297.0 | 3,899.0 | 2.64× faster |
| transpose | 1 × 3 | 267.0 | 101.1 | 2.64× faster |
| array equiv | 1,024 elements | 1,130.8 | 427.9 | 2.64× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,699.0 | 1,399.0 | 2.64× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,699.0 | 1,399.0 | 2.64× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,648.5 | 1,000.0 | 2.65× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,596.5 | 3,998.5 | 2.65× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,582.0 | 2,481.0 | 2.65× faster |
| sin out | 512 elements | 1,939.4 | 729.7 | 2.66× faster |
| nonzero | 3 elements | 387.6 | 145.5 | 2.66× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,296.0 | 3,848.5 | 2.68× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,897.0 | 3,699.0 | 2.68× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 10,196.0 | 3,799.0 | 2.68× faster |
| vector norm: ord=0, axis=0 | 512 elements | 1,671.0 | 621.8 | 2.69× faster |
| operator.right shift | 3 elements | 262.5 | 97.6 | 2.69× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,497.0 | 3,899.0 | 2.69× faster |
| Arguments: take clip | 8 × 3, float64 | 697.1 | 258.9 | 2.69× faster |
| transpose | 16 × 64 | 274.0 | 101.6 | 2.70× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,798.0 | 2,149.5 | 2.70× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,734.0 | 1,013.0 | 2.70× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,734.0 | 1,013.0 | 2.70× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,699.0 | 1,000.0 | 2.70× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,699.0 | 1,000.0 | 2.70× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,699.0 | 1,000.0 | 2.70× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,699.0 | 999.9 | 2.70× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,398.0 | 1,999.0 | 2.70× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,623.0 | 971.0 | 2.70× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,623.0 | 971.0 | 2.70× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,734.0 | 1,012.0 | 2.70× faster |
| Array method: any | 3 elements | 613.0 | 226.8 | 2.70× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,549.5 | 573.2 | 2.70× faster |
| Output reuse: divmod | 512 × 3, float64 | 6,880.6 | 2,540.6 | 2.71× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,554.4 | 573.2 | 2.71× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,846.0 | 3,999.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,899.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,899.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,899.5 | 700.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,924.0 | 709.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,924.0 | 709.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,924.0 | 709.0 | 2.71× faster |
| unravel index | 1,024 elements | 1,669.1 | 615.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,846.0 | 680.0 | 2.71× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,846.0 | 680.0 | 2.71× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,379.8 | 876.2 | 2.72× faster |
| array equal | 1,024 elements | 951.5 | 350.2 | 2.72× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,055.4 | 388.4 | 2.72× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,596.5 | 3,898.5 | 2.72× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 699.0 | 2.72× faster |
| reshape | 3 elements | 473.2 | 173.8 | 2.72× faster |
| sinh | 1,024 elements | 5,556.8 | 2,039.9 | 2.72× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,914.5 | 1,068.5 | 2.73× faster |
| diagonal | 32 × 32 | 442.4 | 161.9 | 2.73× faster |
| Output reuse: sinh | 512 × 3, float64 | 8,294.5 | 3,032.0 | 2.74× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,599.0 | 949.5 | 2.74× faster |
| Arguments: index range | 512 × 3, float64 | 14,971.0 | 5,466.7 | 2.74× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 3,595.0 | 1,311.5 | 2.74× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,749.0 | 1,000.0 | 2.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,206.0 | 1,166.0 | 2.75× faster |
| Output reuse: positive | 512 × 3, float64 | 711.9 | 258.9 | 2.75× faster |
| in-place mod | 1,024 elements | 2,191.0 | 796.0 | 2.75× faster |
| eye | 2 × 2 | 639.1 | 232.1 | 2.75× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,497.0 | 3,799.0 | 2.76× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 10,497.0 | 3,798.5 | 2.76× faster |
| Output reuse: logical not | 512 × 3, float64 | 826.4 | 298.7 | 2.77× faster |
| full like | 1,024 elements | 713.8 | 258.0 | 2.77× faster |
| Output reuse: sum | 512 × 3, float64 | 4,082.5 | 1,474.5 | 2.77× faster |
| 3D vector negation | pre-existing rows | 224.4 | 81.0 | 2.77× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,395.4 | 1,225.5 | 2.77× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,098.0 | 2,199.0 | 2.77× faster |
| intp | scalar 3 | 185.4 | 66.8 | 2.78× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,547.0 | 3,799.0 | 2.78× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 249.2 | 89.7 | 2.78× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 14,195.0 | 5,099.0 | 2.78× faster |
| 2D vector negation | pre-existing rows | 224.3 | 80.5 | 2.79× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,949.5 | 699.0 | 2.79× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,597.0 | 3,799.0 | 2.79× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,897.9 | 2,099.0 | 2.81× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,098.0 | 1,100.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,098.5 | 1,100.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,099.0 | 1,100.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,099.0 | 1,100.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,099.0 | 1,100.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,099.0 | 1,100.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,099.0 | 1,100.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,099.0 | 1,100.0 | 2.82× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,198.0 | 2,199.5 | 2.82× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,099.0 | 1,099.5 | 2.82× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,198.0 | 2,199.0 | 2.82× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,198.0 | 2,199.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,098.5 | 1,099.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,099.0 | 1,099.0 | 2.82× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,099.0 | 1,099.0 | 2.82× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 10,497.0 | 3,698.0 | 2.84× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,079.7 | 379.9 | 2.84× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,698.0 | 1,300.0 | 2.84× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,699.0 | 1,300.0 | 2.85× faster |
| ones | 1,024 elements | 659.7 | 231.7 | 2.85× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 1,952.6 | 684.9 | 2.85× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 2,769.0 | 971.0 | 2.85× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,169.7 | 409.9 | 2.85× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,999.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,999.0 | 700.0 | 2.86× faster |
| 3D vector addition | pre-existing rows | 236.2 | 82.7 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,999.0 | 699.9 | 2.86× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,914.0 | 1,020.0 | 2.86× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,943.0 | 680.0 | 2.86× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 1,889.5 | 660.6 | 2.86× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,148.5 | 1,100.0 | 2.86× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,148.5 | 1,100.0 | 2.86× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,177.0 | 1,457.5 | 2.87× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,178.0 | 1,457.0 | 2.87× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,206.0 | 1,117.0 | 2.87× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 458.0 | 159.3 | 2.88× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 458.0 | 159.3 | 2.88× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 458.1 | 159.3 | 2.88× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,351.5 | 1,165.0 | 2.88× faster |
| floor | 3 elements | 212.1 | 73.7 | 2.88× faster |
| Arguments: take wrap | 8 × 3, float64 | 716.9 | 248.9 | 2.88× faster |
| 2D vector addition | pre-existing rows | 236.5 | 81.9 | 2.89× faster |
| normalize | 1,024 elements | 1,527.6 | 529.0 | 2.89× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,599.0 | 900.0 | 2.89× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,599.0 | 900.0 | 2.89× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,599.0 | 900.0 | 2.89× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,599.0 | 900.0 | 2.89× faster |
| eye | 32 × 32 | 908.1 | 314.3 | 2.89× faster |
| flatnonzero | 3 elements | 641.6 | 221.7 | 2.89× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 547.6 | 189.2 | 2.89× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,498.5 | 1,899.0 | 2.90× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,499.0 | 1,899.0 | 2.90× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,798.0 | 2,000.0 | 2.90× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,798.5 | 2,000.0 | 2.90× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,798.5 | 2,000.0 | 2.90× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,798.0 | 1,999.0 | 2.90× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,798.0 | 1,999.0 | 2.90× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,817.0 | 971.0 | 2.90× faster |
| 2D vector component-wise multiplication | pre-existing rows | 234.6 | 80.8 | 2.90× faster |
| bool | scalar 1,024 | 180.9 | 62.3 | 2.90× faster |
| Output reuse: sin | 512 × 3, float64 | 5,551.3 | 1,911.8 | 2.90× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,199.0 | 1,100.0 | 2.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,109.0 | 1,069.0 | 2.91× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,398.0 | 2,199.5 | 2.91× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,199.0 | 1,099.5 | 2.91× faster |
| Array method: max | 3 elements | 353.3 | 121.4 | 2.91× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,547.5 | 2,249.5 | 2.91× faster |
| divmod | 3 elements | 475.0 | 163.1 | 2.91× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,498.0 | 1,199.0 | 2.92× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,798.0 | 1,300.0 | 2.92× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,030.4 | 694.6 | 2.92× faster |
| Output reuse: left shift | 8 × 3, int64 | 467.9 | 159.4 | 2.94× faster |
| 3D vector component-wise multiplication | pre-existing rows | 236.2 | 80.4 | 2.94× faster |
| Output reuse: right shift | 8 × 3, int64 | 468.0 | 159.3 | 2.94× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,948.5 | 999.0 | 2.95× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,139.0 | 1,063.0 | 2.95× faster |
| sort | 3 elements, non-monotonic | 491.9 | 166.5 | 2.95× faster |
| outer | 1,024 elements | 5,867.2 | 1,984.1 | 2.96× faster |
| 3D vector subtraction | pre-existing rows | 237.5 | 80.2 | 2.96× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,345.5 | 4,498.0 | 2.97× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,159.6 | 389.8 | 2.97× faster |
| Output reuse: clip | 8 × 3, float64 | 1,244.7 | 418.3 | 2.98× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,948.5 | 1,999.0 | 2.98× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,395.5 | 4,498.5 | 2.98× faster |
| 2D vector subtraction | pre-existing rows | 236.1 | 79.2 | 2.98× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 12,996.0 | 4,348.5 | 2.99× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,748.5 | 1,250.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,999.0 | 1,000.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,038.0 | 1,013.0 | 3.00× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,598.0 | 2,199.5 | 3.00× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,127.0 | 709.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,342.0 | 1,114.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,342.0 | 1,114.0 | 3.00× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,597.0 | 2,199.0 | 3.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,040.0 | 680.0 | 3.00× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,196.0 | 4,398.5 | 3.00× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,430.1 | 810.0 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,299.0 | 1,099.5 | 3.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,646.0 | 1,215.0 | 3.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,646.0 | 1,215.0 | 3.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,623.0 | 874.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,949.5 | 649.5 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,599.0 | 1,199.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,038.0 | 1,012.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,999.0 | 999.0 | 3.00× faster |
| fliplr | 3 elements | 233.6 | 77.7 | 3.01× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 318.5 | 105.9 | 3.01× faster |
| int64 | scalar 3 | 183.4 | 60.8 | 3.02× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,595.0 | 4,499.0 | 3.02× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,898.0 | 1,949.5 | 3.03× faster |
| Array method: sum | 1,024 elements | 457.5 | 151.1 | 3.03× faster |
| random.randint | 1,024 elements | 7,816.7 | 2,578.7 | 3.03× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,191.9 | 391.6 | 3.04× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,749.5 | 900.0 | 3.05× faster |
| Arguments: interp period | 512 elements | 8,125.2 | 2,658.6 | 3.06× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,498.5 | 1,799.0 | 3.06× faster |
| int64 | scalar 1,024 | 185.9 | 60.8 | 3.06× faster |
| squeeze | 1 × 3 | 201.3 | 65.8 | 3.06× faster |
| nanmax | 1,024 elements, finite/NaN | 1,594.3 | 520.8 | 3.06× faster |
| nanmin | 1,024 elements, finite/NaN | 1,588.9 | 518.8 | 3.06× faster |
| array equiv | 3 elements | 935.5 | 304.9 | 3.07× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,196.0 | 4,299.0 | 3.07× faster |
| flip | 3 elements | 313.8 | 102.1 | 3.07× faster |
| frombuffer.offset | 1,024 elements | 355.8 | 115.6 | 3.08× faster |
| frombuffer.offset | 3 elements | 357.8 | 116.1 | 3.08× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,699.0 | 1,200.0 | 3.08× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,699.0 | 1,200.0 | 3.08× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,747.0 | 1,215.0 | 3.08× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,699.0 | 1,199.0 | 3.09× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,399.0 | 1,100.0 | 3.09× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,399.0 | 1,099.0 | 3.09× faster |
| integer power | 1,024 elements, int64 | 1,280.1 | 413.6 | 3.10× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 12,996.0 | 4,199.0 | 3.10× faster |
| Arguments: searchsorted right | 8 elements | 647.2 | 209.1 | 3.10× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,098.5 | 1,000.0 | 3.10× faster |
| intp | scalar 1,024 | 188.4 | 60.8 | 3.10× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,099.0 | 1,000.0 | 3.10× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,099.0 | 1,000.0 | 3.10× faster |
| integer pow | 1,024 elements, int64 | 1,277.8 | 412.3 | 3.10× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,198.0 | 1,999.0 | 3.10× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,822.2 | 587.5 | 3.10× faster |
| fliplr | 1,024 elements | 239.6 | 77.2 | 3.10× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,898.0 | 1,899.5 | 3.11× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,045.5 | 4,199.0 | 3.11× faster |
| trace | 32 × 32 | 678.0 | 218.2 | 3.11× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,598.0 | 1,800.0 | 3.11× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,598.0 | 1,800.0 | 3.11× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,720.0 | 874.0 | 3.11× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,573.8 | 505.2 | 3.12× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 1,972.1 | 631.5 | 3.12× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,748.5 | 1,200.0 | 3.12× faster |
| stack | 1,024 elements | 1,576.0 | 504.5 | 3.12× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,248.0 | 2,000.0 | 3.12× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,499.5 | 800.0 | 3.12× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,531.0 | 810.0 | 3.12× faster |
| all | 1,024 elements | 1,173.0 | 375.1 | 3.13× faster |
| Output reuse: stack | 8 × 3, float64 | 1,463.7 | 468.0 | 3.13× faster |
| count nonzero | 1,024 elements | 428.9 | 137.0 | 3.13× faster |
| array equal | 3 elements | 726.3 | 231.6 | 3.14× faster |
| logical xor | 1,024 elements | 784.6 | 250.1 | 3.14× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,448.5 | 1,099.0 | 3.14× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,597.0 | 2,099.0 | 3.14× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,149.0 | 1,000.0 | 3.15× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,298.0 | 1,999.0 | 3.15× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,852.1 | 587.5 | 3.15× faster |
| isneginf | 1,024 elements | 939.5 | 297.9 | 3.15× faster |
| arange | 1,024 elements | 533.3 | 169.0 | 3.16× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,924.0 | 608.0 | 3.16× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,799.0 | 1,200.0 | 3.17× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,078.3 | 340.0 | 3.17× faster |
| integer operator.power | 1,024 elements, int64 | 1,298.5 | 408.5 | 3.18× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,499.0 | 1,100.0 | 3.18× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,498.0 | 1,099.0 | 3.18× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,499.0 | 1,099.0 | 3.18× faster |
| matmul | 3 elements | 392.6 | 123.3 | 3.18× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,109.0 | 972.0 | 3.20× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,241.0 | 1,013.0 | 3.20× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,398.0 | 1,999.0 | 3.20× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,241.0 | 1,012.0 | 3.20× faster |
| positive | 1,024 elements | 517.6 | 161.1 | 3.21× faster |
| trace | 1 × 3 | 663.0 | 206.2 | 3.22× faster |
| Arguments: fromiter count | 512 Python integers | 6,502.1 | 2,021.3 | 3.22× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,898.5 | 900.0 | 3.22× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,899.0 | 900.0 | 3.22× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,548.5 | 1,100.0 | 3.23× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,548.5 | 1,100.0 | 3.23× faster |
| Output reuse: round | 512 × 3, float64 | 836.4 | 259.1 | 3.23× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,548.5 | 1,099.0 | 3.23× faster |
| Arguments: index range | 8 × 3, float64 | 1,254.7 | 388.3 | 3.23× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,399.0 | 1,049.5 | 3.24× faster |
| Array protocol: iter | 3 int64 elements | 374.6 | 115.4 | 3.25× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,898.5 | 1,200.0 | 3.25× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,899.0 | 1,199.0 | 3.25× faster |
| Arguments: full like shape | 8 × 3, float64 | 746.8 | 229.0 | 3.26× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,248.5 | 1,300.0 | 3.27× faster |
| Array method: any | 1,024 elements | 735.1 | 224.8 | 3.27× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,599.0 | 1,100.0 | 3.27× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,598.0 | 1,099.0 | 3.27× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,598.0 | 1,099.0 | 3.27× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,949.0 | 900.0 | 3.28× faster |
| Arguments: index tuple | 8 × 3, float64 | 916.1 | 278.8 | 3.29× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,598.0 | 1,700.0 | 3.29× faster |
| linspace: dtype=float64 | 512 samples | 2,834.0 | 859.7 | 3.30× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,543.4 | 468.0 | 3.30× faster |
| Array protocol: repr | 1,024 int64 elements | 14,996.8 | 4,533.4 | 3.31× faster |
| broadcast arrays | 3 elements | 791.5 | 239.1 | 3.31× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,055.4 | 318.8 | 3.31× faster |
| Output reuse: std | 512 × 3, float64 | 13,771.0 | 4,154.5 | 3.31× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,648.5 | 1,099.5 | 3.32× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,649.0 | 1,099.0 | 3.32× faster |
| Array method: prod | 1,024 elements | 1,411.9 | 424.6 | 3.33× faster |
| Arguments: clip aliases | 512 × 3, float64 | 1,822.2 | 547.6 | 3.33× faster |
| ix  | 3 elements | 1,477.2 | 443.7 | 3.33× faster |
| Output reuse: remainder | 512 × 3, float64 | 6,034.1 | 1,812.3 | 3.33× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 3,999.0 | 1,200.0 | 3.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,499.0 | 1,049.5 | 3.33× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,038.0 | 911.0 | 3.33× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,038.0 | 911.0 | 3.33× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 866.3 | 258.9 | 3.35× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 1,758.4 | 524.6 | 3.35× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,566.0 | 1,360.0 | 3.36× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 871.2 | 258.9 | 3.37× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,505.8 | 446.9 | 3.37× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,505.8 | 446.9 | 3.37× faster |
| cumprod | 1,024 elements | 3,708.8 | 1,100.7 | 3.37× faster |
| random.rand | 3 elements | 376.3 | 111.6 | 3.37× faster |
| Arguments: std correction | 512 × 3, float64 | 13,616.6 | 4,027.8 | 3.38× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,398.0 | 1,300.0 | 3.38× faster |
| broadcast arrays | 1,024 elements | 799.5 | 236.1 | 3.39× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,092.4 | 1,205.5 | 3.39× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,399.0 | 1,000.0 | 3.40× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,398.5 | 999.0 | 3.40× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,398.5 | 999.0 | 3.40× faster |
| Array method: sum | 3 elements | 315.6 | 92.7 | 3.40× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 13,995.0 | 4,099.0 | 3.41× faster |
| integer mod | 1,024 elements, int64 | 1,423.4 | 416.5 | 3.42× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 1,826.4 | 534.3 | 3.42× faster |
| Arguments: searchsorted right | 512 elements | 682.0 | 199.2 | 3.42× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,430.0 | 709.0 | 3.43× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,663.0 | 1,360.5 | 3.43× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,791.0 | 4,022.8 | 3.43× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 4,663.0 | 1,360.0 | 3.43× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,663.0 | 1,360.0 | 3.43× faster |
| integer remainder | 1,024 elements, int64 | 1,424.4 | 415.4 | 3.43× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 4,664.0 | 1,360.0 | 3.43× faster |
| Arguments: index tuple | 512 × 3, float64 | 926.0 | 268.9 | 3.44× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,448.5 | 1,000.0 | 3.45× faster |
| Output reuse: argmax | 8 × 3, float64 | 687.1 | 199.2 | 3.45× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 756.8 | 219.1 | 3.45× faster |
| moveaxis | 1 × 3 | 1,736.5 | 500.1 | 3.47× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,299.0 | 949.5 | 3.47× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,442.4 | 414.4 | 3.48× faster |
| Output reuse: mean | 512 × 3, float64 | 5,153.0 | 1,474.5 | 3.49× faster |
| Arguments: std ddof | 512 × 3, float64 | 14,069.8 | 4,022.7 | 3.50× faster |
| Output reuse: argmin | 8 × 3, float64 | 697.0 | 199.2 | 3.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,499.0 | 1,000.0 | 3.50× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,380.0 | 680.0 | 3.50× faster |
| Arguments: ones like shape | 8 × 3, float64 | 766.7 | 219.0 | 3.50× faster |
| diff | 1,024 elements | 1,446.1 | 412.5 | 3.51× faster |
| ones like | 1,024 elements | 854.8 | 243.1 | 3.52× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,098.0 | 1,449.5 | 3.52× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 1,743.8 | 495.5 | 3.52× faster |
| Output reuse: log10 | 512 × 3, float64 | 6,940.3 | 1,966.6 | 3.53× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,769.4 | 499.9 | 3.54× faster |
| identity | 32 × 32 | 1,193.1 | 336.7 | 3.54× faster |
| squared distance | 1,024 elements | 1,071.2 | 302.1 | 3.55× faster |
| argmax | 1,024 elements | 940.0 | 264.5 | 3.55× faster |
| Output reuse: argmax | 512 × 3, float64 | 1,812.2 | 508.1 | 3.57× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,428.0 | 680.0 | 3.57× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 699.0 | 3.58× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,500.0 | 699.0 | 3.58× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,299.0 | 1,200.0 | 3.58× faster |
| remainder | 1,024 elements | 4,139.7 | 1,154.7 | 3.59× faster |
| stack | 3 elements | 1,149.0 | 320.4 | 3.59× faster |
| 2D vector addition | indexed row, tuple as left operand | 455.8 | 126.7 | 3.60× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 716.9 | 199.2 | 3.60× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,598.0 | 999.0 | 3.60× faster |
| meshgrid | two 32-element vectors | 6,849.8 | 1,898.4 | 3.61× faster |
| mod | 1,024 elements | 4,170.9 | 1,153.4 | 3.62× faster |
| diff | 3 elements | 1,208.0 | 333.8 | 3.62× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 458.0 | 126.4 | 3.62× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,817.0 | 777.0 | 3.63× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 462.4 | 127.5 | 3.63× faster |
| expand dims | 1,024 elements | 1,030.2 | 283.9 | 3.63× faster |
| vecdot | 3 elements | 344.9 | 94.7 | 3.64× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,299.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,398.0 | 1,199.0 | 3.67× faster |
| log10 | 1,024 elements | 4,762.8 | 1,298.2 | 3.67× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 463.8 | 126.4 | 3.67× faster |
| ravel multi index | 3 elements | 532.3 | 145.0 | 3.67× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 457.8 | 124.7 | 3.67× faster |
| linalg.norm | 1,024 elements | 988.5 | 268.5 | 3.68× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 465.2 | 126.3 | 3.68× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 389.2 | 105.6 | 3.69× faster |
| 2D vector addition | indexed row, tuple as right operand | 466.7 | 126.6 | 3.69× faster |
| integer operator.matmul | 3 elements, int64 | 406.3 | 110.2 | 3.69× faster |
| Arguments: diff order axis | 512 × 3, float64 | 4,834.4 | 1,309.4 | 3.69× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 472.9 | 128.0 | 3.69× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 458.1 | 123.7 | 3.70× faster |
| identity | 2 × 2 | 935.5 | 252.6 | 3.70× faster |
| moveaxis | 16 × 64 | 1,841.6 | 496.6 | 3.71× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 471.5 | 126.9 | 3.72× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,348.5 | 900.0 | 3.72× faster |
| linspace: dtype=bool | 512 samples | 3,089.0 | 829.7 | 3.72× faster |
| 3D vector addition | indexed row, tuple as left operand | 478.7 | 128.4 | 3.73× faster |
| Output reuse: radians | 512 × 3, float64 | 1,448.8 | 388.3 | 3.73× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,597.5 | 1,499.0 | 3.73× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,155.0 | 308.8 | 3.74× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,453.8 | 388.3 | 3.74× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,047.7 | 1,081.0 | 3.74× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 481.7 | 128.4 | 3.75× faster |
| matmul | 1,024 elements | 747.6 | 199.0 | 3.76× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 482.7 | 128.4 | 3.76× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 478.3 | 127.2 | 3.76× faster |
| 3D vector addition | indexed row, tuple as right operand | 482.9 | 128.1 | 3.77× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,443.0 | 912.0 | 3.78× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,399.0 | 900.0 | 3.78× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 10,197.0 | 2,699.0 | 3.78× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,303.0 | 874.0 | 3.78× faster |
| linspace: retstep=True | 512 samples | 2,649.1 | 699.8 | 3.79× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 475.7 | 125.5 | 3.79× faster |
| Output reuse: take | 512 × 3, float64 | 1,757.4 | 463.3 | 3.79× faster |
| linspace: dtype=int64 | 512 samples | 3,418.9 | 899.8 | 3.80× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 10,297.0 | 2,699.0 | 3.82× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 1,816.6 | 476.1 | 3.82× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 8,397.0 | 2,199.0 | 3.82× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,262.9 | 330.3 | 3.82× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,105.3 | 288.8 | 3.83× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,204.8 | 313.7 | 3.84× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 5,989.4 | 1,558.4 | 3.84× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 10,397.0 | 2,699.5 | 3.85× faster |
| Output reuse: nanmax | 512 × 3, float64 | 7,667.2 | 1,982.6 | 3.87× faster |
| where | 1,024 elements | 888.8 | 229.4 | 3.87× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,544.0 | 911.0 | 3.89× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 8,597.0 | 2,200.0 | 3.91× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,698.0 | 1,199.0 | 3.92× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,596.0 | 2,699.0 | 3.93× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 386.7 | 98.3 | 3.93× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,194.9 | 303.7 | 3.93× faster |
| rollaxis | 1 × 3 | 445.3 | 113.1 | 3.94× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,549.0 | 900.0 | 3.94× faster |
| 2D vector subtraction | existing row, tuple as left operand | 382.6 | 96.8 | 3.95× faster |
| broadcast shapes | 1,024 elements | 794.0 | 200.8 | 3.95× faster |
| deg2rad | 1,024 elements | 983.8 | 247.3 | 3.98× faster |
| radians | 1,024 elements | 986.2 | 247.6 | 3.98× faster |
| take | 3 elements | 610.5 | 153.0 | 3.99× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,598.0 | 900.0 | 4.00× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,399.0 | 600.0 | 4.00× faster |
| zeros like: dtype=bool | 8 elements | 699.5 | 174.9 | 4.00× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,646.0 | 911.0 | 4.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,999.0 | 999.0 | 4.00× faster |
| broadcast shapes | 3 elements | 802.0 | 200.3 | 4.00× faster |
| 3D vector addition | existing row, tuple as left operand | 391.8 | 97.8 | 4.01× faster |
| 2D vector addition | existing row, tuple as right operand | 390.7 | 96.9 | 4.03× faster |
| ix  | 1,024 elements | 1,652.6 | 409.5 | 4.04× faster |
| 2D vector subtraction | existing row, tuple as right operand | 391.2 | 96.9 | 4.04× faster |
| integer true divide | 3 elements, int64 | 468.9 | 116.1 | 4.04× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 381.7 | 94.3 | 4.05× faster |
| Array method: all | 3 elements | 535.6 | 131.9 | 4.06× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 403.8 | 99.3 | 4.07× faster |
| rollaxis | 16 × 64 | 460.8 | 113.1 | 4.07× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,071.1 | 508.1 | 4.08× faster |
| degrees | 1,024 elements | 980.5 | 240.4 | 4.08× faster |
| isposinf | 1,024 elements | 1,218.5 | 297.9 | 4.09× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,679.4 | 409.9 | 4.10× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,164.4 | 4,677.4 | 4.10× faster |
| rad2deg | 1,024 elements | 985.1 | 240.3 | 4.10× faster |
| 3D vector subtraction | existing row, tuple as left operand | 403.8 | 98.4 | 4.10× faster |
| hstack | 1,024 elements | 1,226.4 | 298.4 | 4.11× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 393.8 | 95.7 | 4.11× faster |
| zeros like: dtype=int | 8 elements | 680.0 | 165.2 | 4.12× faster |
| 3D vector addition | existing row, tuple as right operand | 404.8 | 98.3 | 4.12× faster |
| 3D vector subtraction | existing row, tuple as right operand | 410.3 | 99.6 | 4.12× faster |
| integer divide | 3 elements, int64 | 466.9 | 112.8 | 4.14× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 386.9 | 93.4 | 4.14× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,042.7 | 975.8 | 4.14× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,899.0 | 699.5 | 4.14× faster |
| repeat | 1,024 elements | 1,612.5 | 388.1 | 4.15× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 4,475.8 | 1,075.4 | 4.16× faster |
| zeros like: dtype=bool | 512 elements | 728.6 | 174.9 | 4.17× faster |
| zeros like: dtype=float | 8 elements | 689.7 | 165.1 | 4.18× faster |
| Output reuse: amax | 512 × 3, float64 | 7,219.1 | 1,723.6 | 4.19× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,948.5 | 700.0 | 4.21× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 9,822.5 | 2,329.0 | 4.22× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 402.0 | 95.1 | 4.23× faster |
| unique with inverse indices | 512 elements, int64, reversed | 9,873.5 | 2,329.0 | 4.24× faster |
| expand dims | 3 elements | 1,028.7 | 242.6 | 4.24× faster |
| Array protocol: iter | 1,024 int64 elements | 19,368.4 | 4,556.9 | 4.25× faster |
| interp | 1,024 elements | 2,761.1 | 649.4 | 4.25× faster |
| bincount | 1,024 elements | 1,058.1 | 247.6 | 4.27× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,709.4 | 399.9 | 4.27× faster |
| operator.matmul | 3 elements | 367.3 | 85.7 | 4.29× faster |
| zeros like: dtype=int | 512 elements | 835.5 | 194.3 | 4.30× faster |
| 2D vector addition | existing row, tuple as left operand | 418.0 | 97.1 | 4.30× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 407.7 | 94.6 | 4.31× faster |
| broadcast to | 1,024 elements | 1,413.2 | 326.3 | 4.33× faster |
| fromiter | 1,024 elements | 13,376.7 | 3,073.6 | 4.35× faster |
| clip | 1,024 elements | 1,453.9 | 333.3 | 4.36× faster |
| full like | 3 elements | 530.0 | 121.5 | 4.36× faster |
| unique: return index | 512 elements | 7,287.6 | 1,669.5 | 4.37× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,435.3 | 786.6 | 4.37× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,435.3 | 786.6 | 4.37× faster |
| full | 3 elements | 424.4 | 97.1 | 4.37× faster |
| cumsum | 1,024 elements | 3,769.5 | 862.3 | 4.37× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,284.5 | 293.8 | 4.37× faster |
| linspace: endpoint=False | 512 samples | 2,449.2 | 559.8 | 4.38× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,544.0 | 810.0 | 4.38× faster |
| ptp | 1,024 elements | 1,407.3 | 321.3 | 4.38× faster |
| Output reuse: var | 512 × 3, float64 | 13,158.7 | 2,998.8 | 4.39× faster |
| integer operator.true divide | 3 elements, int64 | 500.4 | 114.0 | 4.39× faster |
| around | 1,024 elements | 777.0 | 176.9 | 4.39× faster |
| meshgrid | two 3-element vectors | 6,199.9 | 1,407.4 | 4.41× faster |
| broadcast to | 3 elements | 1,442.1 | 326.8 | 4.41× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,148.5 | 1,166.0 | 4.42× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 5,367.0 | 1,215.0 | 4.42× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,364.2 | 308.8 | 4.42× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 8,397.0 | 1,900.0 | 4.42× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,226.9 | 956.4 | 4.42× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,453.8 | 328.8 | 4.42× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 4,769.6 | 1,075.4 | 4.44× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,050.0 | 912.0 | 4.44× faster |
| Arguments: var correction | 512 × 3, float64 | 12,969.4 | 2,912.5 | 4.45× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,544.2 | 569.8 | 4.47× faster |
| Output reuse: round | 8 × 3, float64 | 667.1 | 149.4 | 4.47× faster |
| array split | 1,024 elements | 3,892.5 | 871.3 | 4.47× faster |
| zeros like: dtype=float | 512 elements | 825.8 | 184.5 | 4.48× faster |
| Output reuse: stack | 512 × 3, float64 | 4,729.7 | 1,056.0 | 4.48× faster |
| interp.unordered | 3 elements | 464.0 | 103.2 | 4.50× faster |
| array | 1,024 elements | 16,325.4 | 3,630.9 | 4.50× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 874.3 | 194.3 | 4.50× faster |
| 2D vector cross product | pre-existing rows | 295.3 | 65.5 | 4.51× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,573.3 | 348.7 | 4.51× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 8,197.0 | 1,799.5 | 4.56× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,639.5 | 359.9 | 4.56× faster |
| distance | 1,024 elements | 1,464.1 | 321.2 | 4.56× faster |
| array split | 3 elements | 3,378.4 | 737.3 | 4.58× faster |
| vecdot | 1,024 elements | 721.7 | 157.0 | 4.60× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,143.7 | 2,857.8 | 4.60× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,352.9 | 2,902.6 | 4.60× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,148.5 | 899.5 | 4.61× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,129.3 | 459.8 | 4.63× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 10,197.0 | 2,199.0 | 4.64× faster |
| 3D vector dot product | pre-existing rows | 306.5 | 66.0 | 4.64× faster |
| interp | 3 elements | 468.0 | 100.7 | 4.65× faster |
| split | 1,024 elements | 4,345.8 | 934.5 | 4.65× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,253.0 | 911.5 | 4.67× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,779.4 | 379.9 | 4.68× faster |
| argwhere | 1,024 elements | 2,929.7 | 623.7 | 4.70× faster |
| dot | 3 elements | 306.9 | 65.3 | 4.70× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,480.1 | 736.8 | 4.72× faster |
| split | 3 elements | 3,804.8 | 805.5 | 4.72× faster |
| Output reuse: prod | 512 × 3, float64 | 3,958.1 | 836.9 | 4.73× faster |
| Output reuse: logical and | 8 × 3, float64 | 826.4 | 174.3 | 4.74× faster |
| 2D vector dot product | pre-existing rows | 312.0 | 65.7 | 4.75× faster |
| argmin | 1,024 elements | 901.1 | 187.3 | 4.81× faster |
| operator.matmul | 1,024 elements | 740.1 | 153.0 | 4.84× faster |
| repeat | 3 elements | 579.8 | 119.6 | 4.85× faster |
| inner | 3 elements | 388.7 | 79.2 | 4.91× faster |
| Array method: mean | 1,024 elements | 1,364.6 | 276.6 | 4.93× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,633.0 | 328.8 | 4.97× faster |
| squared length | 1,024 elements | 685.4 | 136.9 | 5.01× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,754.4 | 349.9 | 5.01× faster |
| inner | 1,024 elements | 757.6 | 150.5 | 5.03× faster |
| prod | 1,024 elements | 1,930.8 | 383.1 | 5.04× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,105.3 | 219.1 | 5.04× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,037.7 | 796.6 | 5.07× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 30,390.0 | 5,968.1 | 5.09× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,523.5 | 298.7 | 5.10× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,406.2 | 861.3 | 5.12× faster |
| Output reuse: logical xor | 8 × 3, float64 | 866.3 | 169.3 | 5.12× faster |
| Output reuse: isneginf | 8 × 3, float64 | 766.7 | 149.4 | 5.13× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,259.2 | 439.8 | 5.14× faster |
| Output reuse: logical or | 8 × 3, float64 | 876.3 | 169.3 | 5.18× faster |
| argmax | 3 elements | 658.1 | 126.5 | 5.20× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,539.1 | 487.9 | 5.20× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,503.6 | 288.8 | 5.21× faster |
| Output reuse: nanmin | 512 × 3, float64 | 7,657.2 | 1,469.6 | 5.21× faster |
| vector norm: ord=1, axis=0 | 8 elements | 913.2 | 174.9 | 5.22× faster |
| Output reuse: prod | 8 × 3, float64 | 1,095.3 | 209.1 | 5.24× faster |
| round | 1,024 elements | 822.1 | 156.9 | 5.24× faster |
| nonzero | 1,024 elements | 1,968.7 | 375.6 | 5.24× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 9,996.5 | 1,899.0 | 5.26× faster |
| Output reuse: sum | 8 × 3, float64 | 1,155.0 | 219.1 | 5.27× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,214.3 | 419.8 | 5.27× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 10,097.0 | 1,899.0 | 5.32× faster |
| Array method: mean | 3 elements | 1,192.6 | 222.8 | 5.35× faster |
| squared length | 3 elements | 337.3 | 62.8 | 5.37× faster |
| flatnonzero | 1,024 elements | 2,296.0 | 427.4 | 5.37× faster |
| 3D vector squared length | pre-existing rows | 337.3 | 62.7 | 5.38× faster |
| Output reuse: take | 8 × 3, float64 | 965.8 | 179.2 | 5.39× faster |
| determinant | 32 × 32 | 5,385.9 | 998.8 | 5.39× faster |
| 2D vector squared length | pre-existing rows | 335.8 | 62.1 | 5.41× faster |
| linalg.det | 32 × 32 | 5,393.0 | 997.0 | 5.41× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,210.5 | 408.2 | 5.42× faster |
| amin | 1,024 elements | 913.9 | 168.7 | 5.42× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 10,297.0 | 1,899.0 | 5.42× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,169.3 | 399.9 | 5.42× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 9,797.0 | 1,800.0 | 5.44× faster |
| Output reuse: amax | 8 × 3, float64 | 1,194.9 | 219.1 | 5.45× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 2,959.1 | 539.8 | 5.48× faster |
| outer | 3 elements | 950.0 | 172.4 | 5.51× faster |
| amax | 1,024 elements | 885.1 | 160.6 | 5.51× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,049.1 | 1,095.9 | 5.52× faster |
| Arguments: index memoryview | 8 × 3, float64 | 936.0 | 169.3 | 5.53× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 28,255.8 | 5,103.3 | 5.54× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,098.0 | 1,100.0 | 5.54× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,098.0 | 1,100.0 | 5.54× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,098.0 | 1,100.0 | 5.54× faster |
| dot | 1,024 elements | 769.2 | 137.5 | 5.59× faster |
| diagflat | 32 elements | 2,193.8 | 392.0 | 5.60× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,290.9 | 587.5 | 5.60× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,198.0 | 1,100.0 | 5.63× faster |
| Output reuse: all | 8 × 3, float64 | 1,125.2 | 199.2 | 5.65× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,496.0 | 2,199.0 | 5.68× faster |
| Output reuse: amin | 8 × 3, float64 | 1,194.9 | 209.1 | 5.71× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,483.7 | 258.8 | 5.73× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,798.0 | 999.0 | 5.80× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,398.0 | 1,100.0 | 5.82× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,559.1 | 439.8 | 5.82× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 10,496.0 | 1,799.0 | 5.83× faster |
| Arguments: unique options | 512 elements | 14,005.1 | 2,399.8 | 5.84× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,078.4 | 184.6 | 5.84× faster |
| Output reuse: isposinf | 8 × 3, float64 | 931.0 | 159.3 | 5.84× faster |
| Array protocol: contains | 1,024 int64 elements | 990.1 | 169.4 | 5.84× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,633.0 | 278.8 | 5.86× faster |
| Output reuse: amin | 512 × 3, float64 | 7,224.1 | 1,225.4 | 5.90× faster |
| Output reuse: any | 8 × 3, float64 | 1,175.0 | 199.2 | 5.90× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,898.0 | 999.5 | 5.90× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,898.0 | 999.0 | 5.90× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,497.5 | 1,100.0 | 5.91× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,498.0 | 1,100.0 | 5.91× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,498.0 | 1,100.0 | 5.91× faster |
| unique: return index, return counts, return inverse | 512 elements | 14,435.3 | 2,439.2 | 5.92× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 30,090.2 | 5,068.3 | 5.94× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,095.3 | 184.2 | 5.95× faster |
| isclose | 1,024 elements | 8,988.5 | 1,506.4 | 5.97× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 8,719.1 | 1,457.3 | 5.98× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 8,374.2 | 1,398.9 | 5.99× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 8,325.6 | 1,379.5 | 6.04× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 10,296.0 | 1,699.0 | 6.06× faster |
| around | 3 elements | 629.5 | 103.2 | 6.10× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 36,488.1 | 5,943.0 | 6.14× faster |
| random.uniform | 3 elements | 950.4 | 154.5 | 6.15× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 4,480.8 | 726.9 | 6.16× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,198.0 | 999.5 | 6.20× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,198.0 | 999.0 | 6.20× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,198.0 | 999.0 | 6.20× faster |
| ones | 3 elements | 484.9 | 78.0 | 6.22× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,088.1 | 174.8 | 6.22× faster |
| hstack | 3 elements | 822.0 | 132.0 | 6.23× faster |
| unique with inverse indices | 512 elements, float64, reversed | 10,835.0 | 1,722.0 | 6.29× faster |
| argmin | 3 elements | 669.0 | 106.1 | 6.31× faster |
| ravel multi index | 1,024 elements | 3,448.3 | 546.2 | 6.31× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,674.2 | 419.8 | 6.37× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,579.2 | 404.8 | 6.37× faster |
| zeros like | 1,024 elements | 779.8 | 121.1 | 6.44× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,873.0 | 911.0 | 6.45× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 6,188.5 | 956.0 | 6.47× faster |
| ones like | 3 elements | 656.6 | 101.1 | 6.49× faster |
| unique: return index | 8 elements | 2,404.2 | 369.9 | 6.50× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,848.0 | 899.5 | 6.50× faster |
| sum | 1,024 elements | 998.4 | 152.8 | 6.53× faster |
| diagflat | 3 elements | 1,974.1 | 300.9 | 6.56× faster |
| searchsorted | 3 elements | 548.5 | 83.2 | 6.59× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,579.2 | 389.9 | 6.62× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 10,734.0 | 1,620.0 | 6.63× faster |
| argsort | 3 elements, non-monotonic | 762.0 | 114.6 | 6.65× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,523.5 | 229.0 | 6.65× faster |
| linspace: dtype=float64 | 8 samples | 2,469.2 | 369.9 | 6.68× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,609.1 | 389.8 | 6.69× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,698.0 | 849.5 | 6.71× faster |
| linspace | 1,024 elements | 2,671.8 | 390.4 | 6.84× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,498.0 | 800.0 | 6.87× faster |
| linspace: dtype=int64 | 8 samples | 2,829.1 | 409.9 | 6.90× faster |
| linspace: retstep=True | 8 samples | 2,279.3 | 329.9 | 6.91× faster |
| round | 3 elements | 586.7 | 84.7 | 6.93× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,523.5 | 219.1 | 6.95× faster |
| linspace: dtype=bool | 8 samples | 2,649.1 | 379.9 | 6.97× faster |
| cumsum | 3 elements | 869.3 | 124.5 | 6.98× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,598.0 | 800.0 | 7.00× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,298.0 | 900.0 | 7.00× faster |
| linspace: endpoint=False | 8 samples | 2,104.4 | 299.9 | 7.02× faster |
| ptp | 3 elements | 1,207.5 | 171.4 | 7.04× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,194.8 | 169.3 | 7.06× faster |
| tile | 1,024 elements | 1,982.6 | 280.0 | 7.08× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 14,328.7 | 2,011.4 | 7.12× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,822.5 | 810.0 | 7.19× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,823.0 | 810.0 | 7.19× faster |
| allclose | 1,024 elements | 10,095.9 | 1,402.8 | 7.20× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,798.0 | 800.0 | 7.25× faster |
| zeros like | 3 elements | 589.0 | 80.0 | 7.36× faster |
| interp.unordered | 1,024 elements | 36,495.9 | 4,892.2 | 7.46× faster |
| 2D vector squared distance | pre-existing rows | 535.9 | 71.4 | 7.51× faster |
| amax | 3 elements | 803.3 | 105.7 | 7.60× faster |
| any | 3 elements | 1,075.5 | 141.0 | 7.63× faster |
| prod | 3 elements | 814.5 | 106.6 | 7.64× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,573.3 | 204.1 | 7.71× faster |
| nansum | 1,024 elements, finite/NaN | 3,695.7 | 478.7 | 7.72× faster |
| isneginf | 3 elements | 723.8 | 93.7 | 7.72× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,278.0 | 810.0 | 7.75× faster |
| Arguments: interp period | 8 elements | 4,958.8 | 637.2 | 7.78× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,329.5 | 810.0 | 7.81× faster |
| indices | 2 × 2 | 1,419.4 | 179.4 | 7.91× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,009.0 | 379.9 | 7.92× faster |
| squared distance | 3 elements | 527.0 | 65.5 | 8.05× faster |
| any | 1,024 elements | 1,150.7 | 140.5 | 8.19× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,643.0 | 199.2 | 8.25× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,563.3 | 189.3 | 8.26× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,379.5 | 165.2 | 8.35× faster |
| vector norm: ord=3, axis=0 | 8 elements | 1,947.8 | 233.2 | 8.35× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 1,947.8 | 233.1 | 8.36× faster |
| amin | 3 elements | 800.2 | 94.2 | 8.49× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 11,065.2 | 1,301.8 | 8.50× faster |
| 3D vector squared distance | pre-existing rows | 537.1 | 62.7 | 8.57× faster |
| cumprod | 3 elements | 842.0 | 97.9 | 8.60× faster |
| mean | 1,024 elements | 1,611.5 | 186.3 | 8.65× faster |
| interp.periodic | 3 elements | 12,004.7 | 1,384.0 | 8.67× faster |
| sum | 3 elements | 837.6 | 95.8 | 8.74× faster |
| std | 1,024 elements | 5,111.5 | 578.6 | 8.83× faster |
| clip | 3 elements | 1,162.1 | 130.8 | 8.88× faster |
| var | 1,024 elements | 4,873.2 | 542.7 | 8.98× faster |
| 3D vector length (norm) | pre-existing rows | 641.5 | 71.1 | 9.02× faster |
| roll | 1,024 elements | 3,843.2 | 425.4 | 9.03× faster |
| Output reuse: any | 512 × 3, float64 | 4,172.2 | 458.3 | 9.10× faster |
| Output reuse: mean | 8 × 3, float64 | 2,021.3 | 219.1 | 9.23× faster |
| isposinf | 3 elements | 868.8 | 94.1 | 9.23× faster |
| linalg.norm | 3 elements | 665.1 | 70.4 | 9.45× faster |
| distance | 3 elements | 963.6 | 101.9 | 9.46× faster |
| fabs | 1,024 elements | 1,850.1 | 195.3 | 9.47× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,671.0 | 174.9 | 9.55× faster |
| 2D vector distance | pre-existing rows | 915.7 | 93.0 | 9.85× faster |
| 3D vector distance | pre-existing rows | 925.9 | 94.0 | 9.85× faster |
| all | 3 elements | 993.9 | 99.4 | 10.00× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,628.7 | 258.9 | 10.15× faster |
| sin | 1,024 elements | 3,624.0 | 353.6 | 10.25× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 35,798.3 | 3,448.9 | 10.38× faster |
| nansum | 3 elements, finite/NaN | 1,973.2 | 189.3 | 10.42× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 36,238.2 | 3,473.9 | 10.43× faster |
| 2D vector length (norm) | pre-existing rows | 747.3 | 71.0 | 10.53× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 6,994.7 | 655.8 | 10.67× faster |
| cross | 1,024 × 3 | 16,229.5 | 1,521.3 | 10.67× faster |
| tan | 1,024 elements | 3,957.2 | 368.6 | 10.74× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 16,606.8 | 1,545.0 | 10.75× faster |
| cos | 1,024 elements | 3,818.9 | 351.1 | 10.88× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,399.8 | 219.1 | 10.95× faster |
| mean | 3 elements | 1,448.1 | 132.0 | 10.97× faster |
| sort | 1,024 elements, non-monotonic, repeated | 15,790.4 | 1,402.5 | 11.26× faster |
| Output reuse: var | 8 × 3, float64 | 4,441.0 | 388.3 | 11.44× faster |
| Output reuse: std | 8 × 3, float64 | 4,689.9 | 408.2 | 11.49× faster |
| 3D vector normalization | pre-existing rows | 1,032.5 | 89.6 | 11.52× faster |
| Output reuse: all | 512 × 3, float64 | 5,008.5 | 428.4 | 11.69× faster |
| linspace: array endpoints, axis=1 | 512 samples | 10,491.6 | 893.8 | 11.74× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 42,446.2 | 3,448.8 | 12.31× faster |
| random.randint | 3 elements | 2,353.9 | 189.9 | 12.40× faster |
| determinant | 3 × 3 | 1,255.8 | 101.3 | 12.40× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 36,947.9 | 2,979.1 | 12.40× faster |
| normalize | 3 elements | 1,004.7 | 81.0 | 12.40× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 37,062.9 | 2,969.0 | 12.48× faster |
| 2D vector normalization | pre-existing rows | 1,017.6 | 81.4 | 12.50× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 36,743.0 | 2,929.1 | 12.54× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 42,286.2 | 3,368.9 | 12.55× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 36,733.0 | 2,919.0 | 12.58× faster |
| linalg.det | 3 × 3 | 1,295.3 | 102.7 | 12.61× faster |
| linspace | 3 elements | 2,085.5 | 164.7 | 12.66× faster |
| unique: return counts | 8 elements | 4,358.6 | 339.9 | 12.82× faster |
| roll | 3 elements | 3,551.3 | 273.0 | 13.01× faster |
| Arguments: unique equal nan | 8 elements | 4,276.7 | 328.6 | 13.01× faster |
| Arguments: var ddof | 8 × 3, float64 | 4,580.4 | 343.5 | 13.33× faster |
| argwhere | 3 elements | 1,352.4 | 98.3 | 13.76× faster |
| nanmin | 3 elements, finite/NaN | 1,496.7 | 108.1 | 13.85× faster |
| tile | 3 elements | 1,703.7 | 121.6 | 14.01× faster |
| Arguments: var correction | 8 × 3, float64 | 4,540.6 | 323.6 | 14.03× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 6,552.0 | 458.1 | 14.30× faster |
| linspace: array endpoints, axis=1 | 8 samples | 6,727.8 | 469.8 | 14.32× faster |
| Arguments: std ddof | 8 × 3, float64 | 4,829.3 | 333.6 | 14.48× faster |
| Array protocol: contains | 3 int64 elements | 833.6 | 56.4 | 14.78× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,497.5 | 499.8 | 15.00× faster |
| Arguments: std dtype | 8 × 3, float64 | 4,789.5 | 318.6 | 15.03× faster |
| Arguments: var dtype | 8 × 3, float64 | 4,535.6 | 298.7 | 15.18× faster |
| Arguments: std correction | 8 × 3, float64 | 4,799.5 | 313.6 | 15.30× faster |
| nanmax | 3 elements, finite/NaN | 1,453.3 | 94.2 | 15.43× faster |
| Arguments: unique options | 8 elements | 7,502.9 | 482.9 | 15.54× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,210.5 | 1,839.4 | 15.88× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 31,359.8 | 1,849.4 | 16.96× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 31,164.8 | 1,809.4 | 17.22× faster |
| unique | 1,024 elements | 6,927.4 | 377.4 | 18.36× faster |
| Output reuse: ptp | 512 × 3, float64 | 13,781.0 | 707.4 | 19.48× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 37,157.9 | 1,824.4 | 20.37× faster |
| mean method: out | 512 × 4 × 3, float64 | 37,067.9 | 1,809.4 | 20.49× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 37,097.9 | 1,809.4 | 20.50× faster |
| unique | 3 elements | 4,308.0 | 178.8 | 24.09× faster |
| mean function: out | 512 × 4 × 3, float64 | 43,895.7 | 1,789.4 | 24.53× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 43,890.7 | 1,769.4 | 24.81× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 35,708.3 | 1,369.6 | 26.07× faster |
| sum method: out | 512 × 4 × 3, float64 | 35,613.3 | 1,359.6 | 26.19× faster |
| sum function: out | 512 × 4 × 3, float64 | 36,233.1 | 1,339.5 | 27.05× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 36,882.9 | 1,329.6 | 27.74× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 16,439.7 | 557.6 | 29.48× faster |
| unique: axis=0, return index | 8 × 2 | 13,545.6 | 429.8 | 31.52× faster |
| isclose | 3 elements | 7,334.2 | 229.6 | 31.94× faster |
| std | 3 elements | 4,426.2 | 137.1 | 32.28× faster |
| unique: axis=0, return counts | 512 × 2 | 121,705.3 | 3,643.9 | 33.40× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 18,703.9 | 559.8 | 33.41× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 134,696.0 | 3,878.7 | 34.73× faster |
| unique: axis=0, return counts | 8 × 2 | 15,435.0 | 439.8 | 35.10× faster |
| unique: axis=0, return index | 512 × 2 | 126,858.5 | 3,279.0 | 38.69× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 173,527.4 | 4,271.7 | 40.62× faster |
| var | 3 elements | 4,069.8 | 98.2 | 41.44× faster |
| allclose | 3 elements | 8,274.7 | 127.0 | 65.16× faster |
| 3D vector cross product | pre-existing rows | 9,583.4 | 84.9 | 112.88× faster |
| cross | 3 elements | 9,787.2 | 85.1 | 115.01× faster |
| Array protocol: repr | 3 int64 elements | 10,933.0 | 89.4 | 122.29× faster |
| coplanar | 4 points | 11,522.2 | 45.9 | 251.03× faster |
| coplanar | 1,024 points | 602,104.1 | 833.2 | 722.64× faster |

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

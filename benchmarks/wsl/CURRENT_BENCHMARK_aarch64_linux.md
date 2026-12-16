# nvarray full benchmark (aarch64, linux)

**2026-12-16 05:59 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1986/1997**
Median nvarray vs NumPy: **2.34× faster** · Average nvarray vs NumPy: **3.87× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| 2D sin finite-domain **NumPy wins** | 8 × 12, float64, reversed | 1,377.0 | 4,131.0 | 3.00× slower |
| integer less **NumPy wins** | 1,024 elements, int64 | 376.1 | 792.0 | 2.11× slower |
| asarray **NumPy wins** | 1,024 elements | 59.1 | 87.7 | 1.48× slower |
| Arguments: asarray copy **NumPy wins** | 512 × 3, float64 | 157.9 | 173.2 | 1.10× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 58.6 | 63.2 | 1.08× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 59.1 | 62.2 | 1.05× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 50.4 | 52.0 | 1.03× slower |
| asarray **NumPy wins** | 3 elements | 59.1 | 60.1 | 1.02× slower |
| Array method: tolist.rows.int **NumPy wins** | 3 × 3 int64 | 126.5 | 128.0 | 1.01× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 51.8 | 52.0 | 1.00× slower |
| Array method: transpose **NumPy wins** | 3 elements | 162.1 | 162.6 | 1.00× slower |
| Array method: tolist | 3 elements | 123.0 | 119.3 | 1.03× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 82,484.8 | 78,782.7 | 1.05× faster |
| Array method: tobytes | 1,024 elements | 205.8 | 196.3 | 1.05× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 69,578.7 | 66,014.3 | 1.05× faster |
| Array method: tolist | 1,024 elements | 15,579.5 | 14,616.3 | 1.07× faster |
| Arguments: array copy | 8 × 3, float64 | 152.8 | 142.7 | 1.07× faster |
| Arguments: asarray copy | 8 × 3, float64 | 152.8 | 142.6 | 1.07× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 52,985.3 | 48,041.7 | 1.10× faster |
| Array protocol: reversed | 3 int64 elements | 255.6 | 231.5 | 1.10× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,010.0 | 908.0 | 1.11× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,010.0 | 908.0 | 1.11× faster |
| Array method: tobytes | 3 elements | 91.9 | 82.4 | 1.12× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 885.0 | 787.0 | 1.12× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 886.0 | 787.0 | 1.13× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 886.0 | 787.0 | 1.13× faster |
| Array method: reshape | 1,024 elements | 157.9 | 139.5 | 1.13× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,019.5 | 899.2 | 1.13× faster |
| Array method: tolist.rows | 3 × 3 float64 | 194.3 | 170.8 | 1.14× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 789.0 | 690.5 | 1.14× faster |
| in-place power | 3 elements | 713.5 | 611.0 | 1.17× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 631.7 | 540.0 | 1.17× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,279.0 | 1,082.0 | 1.18× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,240.7 | 1,028.6 | 1.21× faster |
| Arguments: array copy | 512 × 3, float64 | 173.2 | 142.6 | 1.21× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 67,815.6 | 55,556.5 | 1.22× faster |
| random.seed | seed value | 1,193.6 | 976.9 | 1.22× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,082.0 | 885.0 | 1.22× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,082.0 | 885.0 | 1.22× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,082.0 | 885.0 | 1.22× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,082.0 | 885.0 | 1.22× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,082.5 | 885.0 | 1.22× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,111.0 | 908.0 | 1.22× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,111.0 | 908.0 | 1.22× faster |
| Array method: ravel | 3 elements | 107.8 | 86.6 | 1.24× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,009.5 | 808.0 | 1.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,229.5 | 984.0 | 1.25× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 984.0 | 787.0 | 1.25× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 984.0 | 787.0 | 1.25× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 984.0 | 787.0 | 1.25× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,229.5 | 983.0 | 1.25× faster |
| Array method: ravel | 1,024 elements | 108.1 | 86.2 | 1.25× faster |
| empty | 1,024 elements | 137.2 | 108.6 | 1.26× faster |
| sqrt out | 512 elements | 423.0 | 334.4 | 1.26× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,161.0 | 909.0 | 1.28× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 885.0 | 688.5 | 1.29× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,312.0 | 1,010.0 | 1.30× faster |
| Array method: reshape | 3 elements | 158.5 | 121.9 | 1.30× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,279.0 | 983.5 | 1.30× faster |
| float64 | scalar 3 | 109.1 | 83.6 | 1.31× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 5,410.0 | 4,131.0 | 1.31× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,066.0 | 1,574.0 | 1.31× faster |
| Output reuse: degrees | 8 × 3, float64 | 295.5 | 224.2 | 1.32× faster |
| nvarray | 3 elements | 121.9 | 91.7 | 1.33× faster |
| bincount | 3 elements | 219.2 | 164.7 | 1.33× faster |
| in-place bitwise xor | 1,024 elements | 1,222.0 | 917.0 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 789.0 | 592.0 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 789.0 | 592.0 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 789.0 | 592.0 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 789.0 | 592.0 | 1.33× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,181.0 | 886.0 | 1.33× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,443.0 | 3,333.0 | 1.33× faster |
| in-place bitwise and | 1,024 elements | 1,222.5 | 917.0 | 1.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,212.0 | 909.0 | 1.33× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,212.0 | 909.0 | 1.33× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,180.0 | 885.0 | 1.33× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,180.5 | 885.0 | 1.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,212.0 | 908.5 | 1.33× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 984.0 | 737.5 | 1.33× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,181.0 | 885.0 | 1.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,181.0 | 885.0 | 1.33× faster |
| zeros | 3 elements | 123.4 | 92.4 | 1.34× faster |
| Array method: transpose | 1,024 elements | 188.1 | 140.2 | 1.34× faster |
| Arguments: astype copy | 8 × 3, float64 | 193.6 | 142.6 | 1.36× faster |
| Arguments: astype copy | 512 × 3, float64 | 193.6 | 142.6 | 1.36× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,678.0 | 1,234.0 | 1.36× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,086.0 | 790.0 | 1.37× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,082.0 | 787.0 | 1.37× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,082.0 | 787.0 | 1.37× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,082.0 | 787.0 | 1.37× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,082.0 | 787.0 | 1.37× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 1,082.0 | 787.0 | 1.37× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,111.0 | 808.0 | 1.38× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,111.0 | 808.0 | 1.38× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 1,086.0 | 789.0 | 1.38× faster |
| maximum | 1,024 elements | 420.8 | 303.9 | 1.38× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 889.0 | 642.0 | 1.38× faster |
| count nonzero | 1,024 elements | 437.5 | 315.6 | 1.39× faster |
| empty | 3 elements | 119.8 | 86.3 | 1.39× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,229.5 | 885.0 | 1.39× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,229.5 | 885.0 | 1.39× faster |
| Arguments: astype dtype | 8 × 3, float64 | 254.7 | 183.3 | 1.39× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,377.0 | 984.0 | 1.40× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,377.0 | 984.0 | 1.40× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,377.5 | 984.0 | 1.40× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,754.0 | 1,967.0 | 1.40× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,382.0 | 987.0 | 1.40× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,382.0 | 987.0 | 1.40× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,795.0 | 6,968.0 | 1.41× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 8,381.0 | 5,957.0 | 1.41× faster |
| zeros | 1,024 elements | 201.7 | 143.1 | 1.41× faster |
| Arguments: empty like shape | 8 × 3, float64 | 315.9 | 224.1 | 1.41× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,184.0 | 839.0 | 1.41× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,211.0 | 858.0 | 1.41× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,369.0 | 1,678.0 | 1.41× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,369.0 | 1,678.0 | 1.41× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,212.0 | 858.0 | 1.41× faster |
| minimum | 1,024 elements | 430.7 | 304.5 | 1.41× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,678.0 | 1,184.0 | 1.42× faster |
| fmin | 1,024 elements | 409.9 | 289.1 | 1.42× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,745.5 | 3,332.0 | 1.42× faster |
| where(condition): 1d | 8 elements | 280.4 | 196.8 | 1.42× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 983.0 | 689.0 | 1.43× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 983.0 | 689.0 | 1.43× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 984.0 | 689.0 | 1.43× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 815.1 | 570.6 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,010.0 | 707.0 | 1.43× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,476.0 | 1,033.0 | 1.43× faster |
| Arguments: bincount weights | 8 elements | 366.8 | 254.7 | 1.44× faster |
| Output reuse: log1p | 8 × 3, float64 | 366.8 | 254.7 | 1.44× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,312.0 | 909.0 | 1.44× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,278.0 | 885.0 | 1.44× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,279.0 | 885.5 | 1.44× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,279.0 | 885.0 | 1.45× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,279.0 | 885.0 | 1.45× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,279.0 | 885.0 | 1.45× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,279.0 | 885.0 | 1.45× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,279.0 | 885.0 | 1.45× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,279.0 | 885.0 | 1.45× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,279.0 | 885.0 | 1.45× faster |
| multiply | 1,024 elements | 433.4 | 299.3 | 1.45× faster |
| add | 1,024 elements | 421.7 | 291.2 | 1.45× faster |
| var | 1,024 elements | 5,197.0 | 3,587.9 | 1.45× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,426.5 | 984.0 | 1.45× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,431.0 | 987.0 | 1.45× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,431.0 | 987.0 | 1.45× faster |
| isinf | 1,024 elements | 319.1 | 219.2 | 1.46× faster |
| nvarray | 1,024 elements | 186.1 | 127.7 | 1.46× faster |
| trunc | 3 elements | 216.1 | 147.3 | 1.47× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,111.0 | 757.0 | 1.47× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,382.0 | 938.0 | 1.47× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,382.0 | 938.0 | 1.47× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,377.5 | 934.5 | 1.47× faster |
| fabs | 3 elements | 207.9 | 140.7 | 1.48× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,052.2 | 4,095.9 | 1.48× faster |
| Output reuse: log2 | 8 × 3, float64 | 346.4 | 234.4 | 1.48× faster |
| isnan | 1,024 elements | 325.7 | 219.7 | 1.48× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,329.6 | 896.6 | 1.48× faster |
| Output reuse: radians | 8 × 3, float64 | 295.5 | 198.7 | 1.49× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,715.1 | 1,813.9 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 888.0 | 592.5 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,211.0 | 808.0 | 1.50× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,211.0 | 808.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,514.0 | 1,010.0 | 1.50× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,180.0 | 787.0 | 1.50× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,180.0 | 787.0 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,180.0 | 787.0 | 1.50× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,180.0 | 787.0 | 1.50× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,180.0 | 787.0 | 1.50× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,180.0 | 787.0 | 1.50× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,211.5 | 808.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 888.5 | 592.5 | 1.50× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,211.0 | 807.5 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,475.0 | 983.5 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,212.0 | 808.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,476.0 | 984.0 | 1.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,180.5 | 787.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 888.0 | 592.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 888.0 | 592.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 888.0 | 592.0 | 1.50× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,635.0 | 2,423.0 | 1.50× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 336.2 | 224.1 | 1.50× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,181.0 | 787.0 | 1.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,181.0 | 787.0 | 1.50× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,181.0 | 787.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,476.0 | 983.5 | 1.50× faster |
| in-place right shift | 3 elements | 917.0 | 611.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 888.5 | 592.0 | 1.50× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,363.0 | 908.0 | 1.50× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,363.0 | 908.0 | 1.50× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,184.5 | 789.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,476.0 | 983.0 | 1.50× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,181.0 | 786.5 | 1.50× faster |
| fmin | 3 elements | 236.6 | 157.5 | 1.50× faster |
| float64 | scalar 1,024 | 114.2 | 76.0 | 1.50× faster |
| var | 3 elements | 4,452.6 | 2,962.3 | 1.50× faster |
| rint | 3 elements | 203.9 | 135.6 | 1.50× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 12,349.9 | 8,193.9 | 1.51× faster |
| Output reuse: sqrt | 512 × 3, float64 | 845.6 | 560.4 | 1.51× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 570.5 | 377.0 | 1.51× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,459.0 | 1,623.0 | 1.52× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,688.4 | 2,424.9 | 1.52× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 12,443.4 | 8,179.2 | 1.52× faster |
| Output reuse: log | 8 × 3, float64 | 356.6 | 234.3 | 1.52× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,146.0 | 752.5 | 1.52× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,079.5 | 2,020.0 | 1.52× faster |
| mod | 3 elements | 237.4 | 155.6 | 1.53× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,284.9 | 4,765.4 | 1.53× faster |
| array | 3 elements | 210.1 | 137.4 | 1.53× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,279.0 | 836.0 | 1.53× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,313.0 | 858.0 | 1.53× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,621.2 | 4,964.2 | 1.54× faster |
| remainder | 3 elements | 236.9 | 154.3 | 1.54× faster |
| integer subtract | 1,024 elements, int64 | 427.6 | 278.5 | 1.54× faster |
| Output reuse: signbit | 512 × 3, float64 | 377.0 | 244.7 | 1.54× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 10,329.0 | 6,689.0 | 1.54× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,678.0 | 1,086.0 | 1.55× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,672.0 | 1,082.0 | 1.55× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,673.0 | 1,082.0 | 1.55× faster |
| iterable | 1,024 elements | 114.7 | 73.9 | 1.55× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,377.0 | 886.0 | 1.55× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,413.0 | 909.0 | 1.55× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,413.0 | 909.0 | 1.55× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,382.0 | 889.0 | 1.55× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,378.0 | 886.0 | 1.56× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,382.0 | 888.5 | 1.56× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,382.0 | 888.5 | 1.56× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,382.0 | 888.5 | 1.56× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,414.0 | 909.0 | 1.56× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,414.0 | 909.0 | 1.56× faster |
| Output reuse: abs | 8 × 3, float64 | 285.3 | 183.4 | 1.56× faster |
| Output reuse: negative | 8 × 3, float64 | 285.3 | 183.4 | 1.56× faster |
| Output reuse: sqrt | 8 × 3, float64 | 285.3 | 183.4 | 1.56× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 428.0 | 275.1 | 1.56× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,377.0 | 885.0 | 1.56× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,377.0 | 885.0 | 1.56× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,377.0 | 885.0 | 1.56× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,377.0 | 885.0 | 1.56× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,377.0 | 885.0 | 1.56× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,377.0 | 885.0 | 1.56× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,377.0 | 885.0 | 1.56× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,377.0 | 885.0 | 1.56× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,377.0 | 885.0 | 1.56× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,377.0 | 885.0 | 1.56× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,377.0 | 885.0 | 1.56× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,382.0 | 888.0 | 1.56× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,382.0 | 888.0 | 1.56× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,414.0 | 908.0 | 1.56× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,414.0 | 908.0 | 1.56× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,414.0 | 908.0 | 1.56× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,414.0 | 908.0 | 1.56× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,836.0 | 2,459.0 | 1.56× faster |
| deg2rad | 3 elements | 206.9 | 132.6 | 1.56× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,849.5 | 2,467.0 | 1.56× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,262.0 | 808.0 | 1.56× faster |
| integer greater | 1,024 elements, int64 | 372.7 | 238.2 | 1.56× faster |
| radians | 3 elements | 207.9 | 132.8 | 1.57× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 366.8 | 234.3 | 1.57× faster |
| integer equal | 1,024 elements, int64 | 358.5 | 228.9 | 1.57× faster |
| arctan | 1,024 elements | 3,247.1 | 2,069.8 | 1.57× faster |
| in-place power | 1,024 elements | 1,121.0 | 714.0 | 1.57× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,082.0 | 689.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,082.0 | 689.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,082.0 | 689.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,082.0 | 689.0 | 1.57× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,082.0 | 689.0 | 1.57× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 1,082.0 | 689.0 | 1.57× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,111.0 | 707.0 | 1.57× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 1,082.0 | 688.5 | 1.57× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,164.0 | 1,377.0 | 1.57× faster |
| where(condition): 2d | 8 × 2 | 432.8 | 275.4 | 1.57× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 1,086.0 | 691.0 | 1.57× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 1,086.0 | 691.0 | 1.57× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,082.0 | 688.0 | 1.57× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 529.8 | 336.3 | 1.58× faster |
| Output reuse: isnan | 512 × 3, float64 | 417.8 | 265.1 | 1.58× faster |
| integer multiply | 1,024 elements, int64 | 559.1 | 354.5 | 1.58× faster |
| greater equal | 1,024 elements | 377.2 | 239.1 | 1.58× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,029.0 | 1,919.0 | 1.58× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,475.5 | 934.5 | 1.58× faster |
| take | 1,024 elements | 1,307.8 | 828.0 | 1.58× faster |
| sin out | 8 elements | 295.1 | 186.8 | 1.58× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 804.9 | 509.5 | 1.58× faster |
| Arguments: empty like shape | 512 × 3, float64 | 402.5 | 254.7 | 1.58× faster |
| integer less equal | 1,024 elements, int64 | 372.6 | 235.6 | 1.58× faster |
| floor divide | 1,024 elements | 4,412.7 | 2,790.2 | 1.58× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,875.0 | 1,185.0 | 1.58× faster |
| equal | 1,024 elements | 381.4 | 240.7 | 1.58× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 12,502.4 | 7,889.0 | 1.58× faster |
| Array method: copy | 3 elements | 164.5 | 103.7 | 1.59× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 356.6 | 224.2 | 1.59× faster |
| Output reuse: cos | 8 × 3, float64 | 356.6 | 224.2 | 1.59× faster |
| Output reuse: expm1 | 8 × 3, float64 | 356.6 | 224.2 | 1.59× faster |
| integer greater equal | 1,024 elements, int64 | 379.1 | 238.3 | 1.59× faster |
| Output reuse: square | 512 × 3, float64 | 438.1 | 275.2 | 1.59× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 12,689.0 | 7,968.0 | 1.59× faster |
| Output reuse: multiply | 512 × 3, float64 | 601.1 | 377.2 | 1.59× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,785.7 | 4,248.8 | 1.60× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,180.0 | 738.0 | 1.60× faster |
| Output reuse: arccos | 8 × 3, float64 | 366.8 | 229.3 | 1.60× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,574.0 | 983.0 | 1.60× faster |
| greater | 1,024 elements | 383.7 | 239.4 | 1.60× faster |
| less equal | 1,024 elements | 388.2 | 242.0 | 1.60× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,826.0 | 1,135.0 | 1.61× faster |
| frombuffer.writable | 3 elements | 160.1 | 99.4 | 1.61× faster |
| Array method: flatten | 1,024 elements | 313.6 | 194.7 | 1.61× faster |
| Output reuse: positive | 8 × 3, float64 | 295.5 | 183.4 | 1.61× faster |
| Array method: copy | 1,024 elements | 312.2 | 193.7 | 1.61× faster |
| Array method: flatten | 3 elements | 167.5 | 103.9 | 1.61× faster |
| Output reuse: tan | 8 × 3, float64 | 361.7 | 224.2 | 1.61× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 8,263.0 | 5,115.0 | 1.62× faster |
| random.rand | 1,024 elements | 3,819.9 | 2,358.6 | 1.62× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 7,968.0 | 4,919.0 | 1.62× faster |
| arctan | 3 elements | 207.4 | 127.9 | 1.62× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,278.0 | 787.0 | 1.62× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,278.0 | 787.0 | 1.62× faster |
| concatenate | 1,024 elements | 585.1 | 360.3 | 1.62× faster |
| matmul | 3 elements | 427.3 | 263.1 | 1.62× faster |
| Array protocol: unpickle | 3 int64 elements | 2,445.2 | 1,505.4 | 1.62× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,312.5 | 808.0 | 1.62× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,278.5 | 787.0 | 1.62× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,278.5 | 787.0 | 1.62× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,278.5 | 787.0 | 1.62× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,278.5 | 787.0 | 1.62× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,278.5 | 787.0 | 1.62× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,313.0 | 808.0 | 1.62× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,279.0 | 787.0 | 1.63× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,279.0 | 787.0 | 1.63× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,279.0 | 787.0 | 1.63× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,279.0 | 787.0 | 1.63× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,279.0 | 787.0 | 1.63× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,279.0 | 787.0 | 1.63× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,279.0 | 787.0 | 1.63× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,558.0 | 1,574.0 | 1.63× faster |
| integer operator.greater | 1,024 elements, int64 | 370.0 | 227.5 | 1.63× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,743.5 | 5,958.0 | 1.64× faster |
| Output reuse: divmod | 8 × 3, float64 | 733.6 | 448.3 | 1.64× faster |
| Output reuse: sin | 8 × 3, float64 | 366.8 | 224.1 | 1.64× faster |
| iterable | 3 elements | 103.5 | 63.2 | 1.64× faster |
| integer operator.equal | 1,024 elements, int64 | 385.3 | 235.1 | 1.64× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,262.0 | 1,377.0 | 1.64× faster |
| arcsin | 1,024 elements | 3,968.3 | 2,414.3 | 1.64× faster |
| around.decimals | 1,024 elements | 2,017.5 | 1,227.2 | 1.64× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,541.0 | 5,803.0 | 1.64× faster |
| Arguments: fromiter count | 8 Python integers | 519.7 | 315.9 | 1.65× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,827.0 | 1,717.0 | 1.65× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,413.0 | 858.0 | 1.65× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,828.0 | 1,717.0 | 1.65× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,377.0 | 836.0 | 1.65× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,377.0 | 836.0 | 1.65× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,896.0 | 6,008.0 | 1.65× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,764.0 | 1,678.0 | 1.65× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,414.0 | 858.0 | 1.65× faster |
| Output reuse: exp | 8 × 3, float64 | 336.3 | 203.7 | 1.65× faster |
| integer operator.multiply | 1,024 elements, int64 | 587.3 | 355.7 | 1.65× faster |
| Output reuse: minimum | 512 × 3, float64 | 759.1 | 458.7 | 1.65× faster |
| round.decimals | 1,024 elements | 2,058.3 | 1,243.5 | 1.66× faster |
| less | 1,024 elements | 396.8 | 239.7 | 1.66× faster |
| integer operator.less | 1,024 elements, int64 | 386.1 | 232.7 | 1.66× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,764.3 | 3,472.3 | 1.66× faster |
| rint | 1,024 elements | 332.9 | 200.4 | 1.66× faster |
| bitwise or | 1,024 elements | 417.2 | 250.7 | 1.66× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,475.0 | 886.0 | 1.66× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,480.0 | 889.0 | 1.66× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,480.0 | 888.5 | 1.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,467.0 | 1,481.0 | 1.67× faster |
| Output reuse: isfinite | 512 × 3, float64 | 458.5 | 275.2 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 983.0 | 590.0 | 1.67× faster |
| in-place bitwise xor | 3 elements | 1,018.0 | 611.0 | 1.67× faster |
| in-place left shift | 3 elements | 1,018.0 | 611.0 | 1.67× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,459.0 | 1,475.5 | 1.67× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,459.0 | 1,475.5 | 1.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,475.0 | 885.0 | 1.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,475.0 | 885.0 | 1.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,480.0 | 888.0 | 1.67× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,480.0 | 888.0 | 1.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,467.0 | 1,480.0 | 1.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,480.5 | 888.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 987.0 | 592.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 987.0 | 592.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 987.0 | 592.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 987.0 | 592.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 987.0 | 592.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 987.0 | 592.0 | 1.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,475.5 | 885.0 | 1.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,475.5 | 885.0 | 1.67× faster |
| in-place bitwise or | 3 elements | 1,019.0 | 611.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 984.0 | 590.0 | 1.67× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,200.8 | 1,319.4 | 1.67× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,870.2 | 2,915.3 | 1.67× faster |
| operator.xor | 1,024 elements | 459.7 | 274.6 | 1.67× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,391.0 | 5,604.0 | 1.68× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,566.0 | 1,530.0 | 1.68× faster |
| Output reuse: concatenate | 8 × 3, float64 | 529.8 | 315.8 | 1.68× faster |
| integer operator.subtract | 1,024 elements, int64 | 470.1 | 279.7 | 1.68× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,845.0 | 5,856.0 | 1.68× faster |
| isfinite | 1,024 elements | 369.0 | 219.2 | 1.68× faster |
| sqrt | 1,024 elements | 572.7 | 340.2 | 1.68× faster |
| integer operator.less equal | 1,024 elements, int64 | 396.1 | 234.9 | 1.69× faster |
| bitwise xor | 1,024 elements | 448.1 | 265.6 | 1.69× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,656.0 | 1,574.0 | 1.69× faster |
| sqrt out | 8 elements | 265.6 | 157.4 | 1.69× faster |
| Arguments: tobytes order | 8 × 3, float64 | 275.1 | 163.0 | 1.69× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,363.0 | 807.5 | 1.69× faster |
| divide | 3 elements | 223.7 | 132.5 | 1.69× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,750.0 | 2,221.0 | 1.69× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,738.0 | 2,213.5 | 1.69× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,363.0 | 807.0 | 1.69× faster |
| bitwise and | 1,024 elements | 459.5 | 271.7 | 1.69× faster |
| Output reuse: log10 | 8 × 3, float64 | 397.3 | 234.4 | 1.69× faster |
| fmin.different | 1,024 elements | 403.8 | 238.1 | 1.70× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,672.0 | 984.0 | 1.70× faster |
| Output reuse: arctan | 8 × 3, float64 | 346.4 | 203.8 | 1.70× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,717.0 | 1,010.0 | 1.70× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,717.0 | 1,010.0 | 1.70× faster |
| integer operator.greater equal | 1,024 elements, int64 | 403.3 | 237.2 | 1.70× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,918.1 | 1,126.3 | 1.70× faster |
| integer not equal | 1,024 elements, int64 | 398.5 | 233.7 | 1.71× faster |
| floor divide | 3 elements | 238.0 | 139.5 | 1.71× faster |
| true divide | 3 elements | 225.3 | 131.9 | 1.71× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 8,066.0 | 4,722.0 | 1.71× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 8,280.5 | 4,846.5 | 1.71× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,140.0 | 2,423.0 | 1.71× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 540.0 | 315.8 | 1.71× faster |
| signbit | 3 elements | 218.1 | 127.4 | 1.71× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,180.0 | 689.0 | 1.71× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,180.0 | 689.0 | 1.71× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 1,180.0 | 689.0 | 1.71× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,180.5 | 689.0 | 1.71× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,181.0 | 689.0 | 1.71× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,212.0 | 707.0 | 1.71× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,212.0 | 707.0 | 1.71× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,180.5 | 688.5 | 1.71× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,442.9 | 4,340.4 | 1.71× faster |
| in-place left shift | 1,024 elements | 1,223.0 | 713.0 | 1.72× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 402.4 | 234.3 | 1.72× faster |
| rad2deg | 3 elements | 206.3 | 120.1 | 1.72× faster |
| pow | 1,024 elements | 6,513.1 | 3,790.9 | 1.72× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,705.0 | 1,574.0 | 1.72× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,777.0 | 1,615.0 | 1.72× faster |
| not equal | 1,024 elements | 410.2 | 238.5 | 1.72× faster |
| isfinite | 3 elements | 213.0 | 123.8 | 1.72× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 461.5 | 268.2 | 1.72× faster |
| power | 1,024 elements | 6,504.8 | 3,779.1 | 1.72× faster |
| integer multiply | 3 elements, int64 | 226.8 | 131.6 | 1.72× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,626.0 | 1,515.0 | 1.73× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,279.0 | 737.5 | 1.73× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,558.0 | 1,475.0 | 1.73× faster |
| integer add | 1,024 elements, int64 | 454.7 | 261.8 | 1.74× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 195.3 | 112.3 | 1.74× faster |
| trunc | 1,024 elements | 401.1 | 229.9 | 1.74× faster |
| degrees | 3 elements | 209.9 | 120.3 | 1.74× faster |
| Array method: all | 1,024 elements | 735.7 | 420.7 | 1.75× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,413.0 | 808.0 | 1.75× faster |
| Output reuse: logical not | 8 × 3, float64 | 285.3 | 163.1 | 1.75× faster |
| Output reuse: rint | 512 × 3, float64 | 463.6 | 265.0 | 1.75× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,754.0 | 1,574.0 | 1.75× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,377.0 | 787.0 | 1.75× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,377.0 | 787.0 | 1.75× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,377.0 | 787.0 | 1.75× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,377.0 | 787.0 | 1.75× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,377.0 | 787.0 | 1.75× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,377.0 | 787.0 | 1.75× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,377.0 | 787.0 | 1.75× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,377.0 | 787.0 | 1.75× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,377.0 | 787.0 | 1.75× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,377.0 | 787.0 | 1.75× faster |
| in-place bitwise or | 1,024 elements | 1,426.0 | 815.0 | 1.75× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,120.0 | 1,211.5 | 1.75× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,414.0 | 808.0 | 1.75× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,414.0 | 808.0 | 1.75× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,414.0 | 808.0 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,763.5 | 1,579.0 | 1.75× faster |
| Output reuse: floor | 8 × 3, float64 | 285.3 | 163.0 | 1.75× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,241.0 | 2,423.0 | 1.75× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,377.5 | 787.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,755.0 | 1,574.0 | 1.75× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,382.0 | 789.5 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 1,033.0 | 590.1 | 1.75× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,378.0 | 787.0 | 1.75× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,414.0 | 807.5 | 1.75× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 431.2 | 246.2 | 1.75× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,382.0 | 789.0 | 1.75× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,378.0 | 786.5 | 1.75× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,414.0 | 807.0 | 1.75× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,105.4 | 2,341.3 | 1.75× faster |
| integer add | 3 elements, int64 | 228.8 | 130.3 | 1.76× faster |
| Output reuse: arctan | 512 × 3, float64 | 4,870.3 | 2,771.3 | 1.76× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,221.0 | 1,262.0 | 1.76× faster |
| Output reuse: subtract | 512 × 3, float64 | 682.6 | 387.3 | 1.76× faster |
| Output reuse: add | 512 × 3, float64 | 682.7 | 387.3 | 1.76× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,795.0 | 5,553.5 | 1.76× faster |
| integer divmod | 3 elements, int64 | 507.1 | 287.5 | 1.76× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 9,231.1 | 5,206.5 | 1.77× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,579.0 | 888.5 | 1.78× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,423.0 | 1,363.0 | 1.78× faster |
| Arguments: bincount weights | 512 elements | 978.1 | 550.2 | 1.78× faster |
| divide | 1,024 elements | 438.8 | 246.4 | 1.78× faster |
| subtract | 1,024 elements | 419.8 | 235.4 | 1.78× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,459.0 | 1,377.5 | 1.79× faster |
| logical xor | 3 elements | 232.1 | 130.0 | 1.79× faster |
| Output reuse: vecdot | 8 × 3, float64 | 509.4 | 285.3 | 1.79× faster |
| copy | 3 elements | 276.2 | 154.4 | 1.79× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,344.5 | 1,869.0 | 1.79× faster |
| Output reuse: equal | 512 × 3, float64 | 550.2 | 305.8 | 1.80× faster |
| Output reuse: less equal | 512 × 3, float64 | 550.2 | 305.8 | 1.80× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,656.0 | 1,476.0 | 1.80× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,656.0 | 1,476.0 | 1.80× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,817.5 | 1,010.0 | 1.80× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,726.5 | 1,515.0 | 1.80× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 366.8 | 203.8 | 1.80× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,818.0 | 1,010.0 | 1.80× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 9,738.0 | 5,410.0 | 1.80× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,726.5 | 1,514.5 | 1.80× faster |
| Output reuse: rint | 8 × 3, float64 | 275.1 | 152.8 | 1.80× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,818.0 | 1,009.5 | 1.80× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,727.0 | 1,514.0 | 1.80× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,727.0 | 1,514.0 | 1.80× faster |
| fmin.different | 3 elements | 217.7 | 120.8 | 1.80× faster |
| true divide | 1,024 elements | 442.9 | 245.5 | 1.80× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,720.0 | 3,167.4 | 1.81× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,746.0 | 2,626.0 | 1.81× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,361.0 | 4,623.0 | 1.81× faster |
| arcsinh | 1,024 elements | 6,305.1 | 3,484.1 | 1.81× faster |
| fmax | 1,024 elements | 449.7 | 248.3 | 1.81× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,847.0 | 2,676.0 | 1.81× faster |
| Output reuse: less | 512 × 3, float64 | 545.1 | 300.8 | 1.81× faster |
| Output reuse: isinf | 512 × 3, float64 | 499.3 | 275.2 | 1.81× faster |
| fromiter | 3 elements | 384.9 | 212.1 | 1.81× faster |
| expm1 | 3 elements | 236.0 | 130.0 | 1.82× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 8,987.0 | 4,948.0 | 1.82× faster |
| sinh | 3 elements | 255.9 | 140.7 | 1.82× faster |
| Output reuse: sinh | 8 × 3, float64 | 407.6 | 224.1 | 1.82× faster |
| integer maximum | 1,024 elements, int64 | 415.2 | 227.7 | 1.82× faster |
| Output reuse: sign | 512 × 3, float64 | 855.9 | 468.9 | 1.83× faster |
| Arguments: take clip | 512 × 3, float64 | 1,956.2 | 1,069.8 | 1.83× faster |
| arctan2 | 3 elements | 243.6 | 133.2 | 1.83× faster |
| integer minimum | 1,024 elements, int64 | 413.6 | 226.0 | 1.83× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,221.0 | 1,212.0 | 1.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,221.0 | 1,212.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,082.0 | 590.0 | 1.83× faster |
| in-place floor divide | 3 elements | 1,121.0 | 611.0 | 1.83× faster |
| in-place mod | 3 elements | 1,121.0 | 611.0 | 1.83× faster |
| in-place bitwise and | 3 elements | 1,121.0 | 611.0 | 1.83× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,098.0 | 5,503.0 | 1.83× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,754.5 | 5,857.0 | 1.84× faster |
| integer subtract | 3 elements, int64 | 241.2 | 131.3 | 1.84× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,344.0 | 1,820.0 | 1.84× faster |
| arcsinh | 3 elements | 262.5 | 142.7 | 1.84× faster |
| log2 | 3 elements | 229.9 | 124.9 | 1.84× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,534.0 | 1,919.0 | 1.84× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,534.0 | 1,919.0 | 1.84× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,534.0 | 1,919.0 | 1.84× faster |
| empty like | 3 elements | 184.0 | 99.9 | 1.84× faster |
| Output reuse: arcsin | 8 × 3, float64 | 356.6 | 193.6 | 1.84× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,360.0 | 1,279.0 | 1.85× faster |
| 3D vector component-wise division | pre-existing rows | 259.5 | 140.6 | 1.85× faster |
| signbit | 1,024 elements | 323.6 | 175.3 | 1.85× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,424.0 | 1,313.0 | 1.85× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,423.0 | 1,312.0 | 1.85× faster |
| Output reuse: abs | 512 × 3, float64 | 509.5 | 275.1 | 1.85× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,278.0 | 689.0 | 1.85× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,278.5 | 689.0 | 1.86× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,312.0 | 707.0 | 1.86× faster |
| isscalar | 3 elements | 473.1 | 254.9 | 1.86× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,279.0 | 689.0 | 1.86× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,279.0 | 689.0 | 1.86× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,279.0 | 689.0 | 1.86× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,279.0 | 689.0 | 1.86× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,279.0 | 689.0 | 1.86× faster |
| log10 | 3 elements | 249.7 | 134.5 | 1.86× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,313.0 | 707.0 | 1.86× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,313.0 | 707.0 | 1.86× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,502.0 | 5,654.5 | 1.86× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,557.5 | 1,377.0 | 1.86× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,558.0 | 1,377.0 | 1.86× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 759.1 | 407.6 | 1.86× faster |
| unique: return counts | 512 elements | 7,111.9 | 3,816.6 | 1.86× faster |
| Output reuse: isnan | 8 × 3, float64 | 285.3 | 152.9 | 1.87× faster |
| Output reuse: isinf | 8 × 3, float64 | 285.3 | 152.9 | 1.87× faster |
| Output reuse: trunc | 8 × 3, float64 | 285.2 | 152.8 | 1.87× faster |
| Output reuse: signbit | 8 × 3, float64 | 285.2 | 152.8 | 1.87× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,827.0 | 1,514.5 | 1.87× faster |
| Output reuse: invert | 8 × 3, int64 | 285.3 | 152.8 | 1.87× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,764.0 | 1,480.0 | 1.87× faster |
| Array method: astype | 3 elements | 211.1 | 113.0 | 1.87× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,612.5 | 6,210.0 | 1.87× faster |
| integer floor divide | 3 elements, int64 | 213.5 | 114.0 | 1.87× faster |
| indices | 32 × 32 | 2,214.8 | 1,181.9 | 1.87× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,475.0 | 787.0 | 1.87× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,475.0 | 787.0 | 1.87× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 764.1 | 407.6 | 1.87× faster |
| logical or | 3 elements | 237.8 | 126.7 | 1.88× faster |
| arcsin | 3 elements | 248.7 | 132.5 | 1.88× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,515.0 | 807.0 | 1.88× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,232.0 | 1,717.0 | 1.88× faster |
| integer true divide | 1,024 elements, int64 | 1,035.1 | 549.4 | 1.88× faster |
| operator.divmod | 3 elements | 542.0 | 287.6 | 1.88× faster |
| integer operator.add | 3 elements, int64 | 250.1 | 132.7 | 1.88× faster |
| integer power | 3 elements, int64 | 224.3 | 118.9 | 1.89× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 10,673.0 | 5,656.0 | 1.89× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,678.0 | 889.0 | 1.89× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,716.0 | 909.0 | 1.89× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 519.6 | 275.1 | 1.89× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 11,902.0 | 6,295.5 | 1.89× faster |
| Array method: min | 1,024 elements | 431.2 | 227.6 | 1.89× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,919.0 | 1,010.0 | 1.90× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,919.0 | 1,010.0 | 1.90× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,919.0 | 1,009.5 | 1.90× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,713.0 | 6,159.0 | 1.90× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,919.0 | 1,009.0 | 1.90× faster |
| integer operator.not equal | 1,024 elements, int64 | 420.1 | 220.3 | 1.91× faster |
| integer pow | 3 elements, int64 | 225.1 | 118.0 | 1.91× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,120.0 | 1,111.0 | 1.91× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,121.0 | 1,111.0 | 1.91× faster |
| Output reuse: maximum | 512 × 3, float64 | 876.2 | 458.7 | 1.91× faster |
| concatenate | 3 elements | 352.7 | 184.5 | 1.91× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 12,985.0 | 6,788.0 | 1.91× faster |
| integer remainder | 3 elements, int64 | 225.2 | 117.4 | 1.92× faster |
| Output reuse: divide | 512 × 3, float64 | 743.8 | 387.3 | 1.92× faster |
| Output reuse: floor | 512 × 3, float64 | 509.4 | 265.1 | 1.92× faster |
| Output reuse: ceil | 512 × 3, float64 | 509.4 | 265.0 | 1.92× faster |
| Output reuse: negative | 512 × 3, float64 | 529.8 | 275.1 | 1.93× faster |
| Arguments: reshape copy | 512 × 3, float64 | 942.5 | 489.1 | 1.93× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,328.0 | 689.0 | 1.93× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,363.0 | 707.0 | 1.93× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,665.0 | 1,382.0 | 1.93× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,665.0 | 1,382.0 | 1.93× faster |
| negative | 1,024 elements | 358.7 | 186.0 | 1.93× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,727.0 | 1,414.0 | 1.93× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,656.0 | 1,377.0 | 1.93× faster |
| Array method: max | 1,024 elements | 455.3 | 236.0 | 1.93× faster |
| Output reuse: isfinite | 8 × 3, float64 | 295.5 | 152.9 | 1.93× faster |
| frombuffer.writable | 1,024 elements | 163.7 | 84.6 | 1.93× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,050.0 | 1,574.0 | 1.94× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,283.8 | 662.3 | 1.94× faster |
| Output reuse: floor divide | 8 × 3, float64 | 494.2 | 254.7 | 1.94× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,332.0 | 1,717.0 | 1.94× faster |
| abs | 1,024 elements | 355.8 | 183.3 | 1.94× faster |
| 2D vector component-wise division | pre-existing rows | 251.7 | 129.6 | 1.94× faster |
| logical and | 1,024 elements | 728.3 | 375.0 | 1.94× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,443.0 | 1,771.0 | 1.94× faster |
| right shift | 3 elements | 228.0 | 117.2 | 1.95× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 377.0 | 193.6 | 1.95× faster |
| log | 3 elements | 211.5 | 108.6 | 1.95× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,969.0 | 1,010.0 | 1.95× faster |
| Arguments: transpose axes | 8 × 3, float64 | 397.4 | 203.8 | 1.95× faster |
| random.uniform | 1,024 elements | 4,799.3 | 2,458.5 | 1.95× faster |
| integer operator.subtract | 3 elements, int64 | 240.5 | 123.1 | 1.95× faster |
| Arguments: transpose axes | 512 × 3, float64 | 478.8 | 244.5 | 1.96× faster |
| exp | 3 elements | 244.6 | 124.9 | 1.96× faster |
| Output reuse: remainder | 8 × 3, float64 | 478.9 | 244.5 | 1.96× faster |
| copy | 1,024 elements | 466.3 | 238.0 | 1.96× faster |
| Output reuse: trunc | 512 × 3, float64 | 519.6 | 265.1 | 1.96× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 9,895.5 | 5,048.5 | 1.96× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,017.4 | 1,029.1 | 1.96× faster |
| Arguments: astype dtype | 512 × 3, float64 | 621.5 | 315.9 | 1.97× faster |
| integer negative | 1,024 elements, int64 | 358.4 | 182.1 | 1.97× faster |
| hypot | 3 elements | 232.6 | 118.1 | 1.97× faster |
| isnan | 3 elements | 212.0 | 107.5 | 1.97× faster |
| empty like | 1,024 elements | 202.3 | 102.4 | 1.98× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,583.0 | 4,342.0 | 1.98× faster |
| left shift | 3 elements | 231.0 | 116.8 | 1.98× faster |
| expm1 | 1,024 elements | 3,587.0 | 1,813.4 | 1.98× faster |
| absolute | 1,024 elements | 363.6 | 183.5 | 1.98× faster |
| logical and | 3 elements | 237.2 | 119.7 | 1.98× faster |
| floor | 1,024 elements | 360.4 | 181.4 | 1.99× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,037.5 | 4,544.0 | 1.99× faster |
| isinf | 3 elements | 215.1 | 108.1 | 1.99× faster |
| integer operator.multiply | 3 elements, int64 | 247.5 | 124.3 | 1.99× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,377.0 | 689.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,377.0 | 689.0 | 2.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,019.0 | 1,010.0 | 2.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,019.0 | 1,010.0 | 2.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,019.0 | 1,010.0 | 2.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,019.0 | 1,010.0 | 2.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,019.0 | 1,010.0 | 2.00× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,065.0 | 1,033.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,557.0 | 1,279.0 | 2.00× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,557.0 | 1,279.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,625.0 | 1,313.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,413.5 | 707.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,951.0 | 1,476.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 2,951.0 | 1,476.0 | 2.00× faster |
| Output reuse: fabs | 8 × 3, float64 | 305.7 | 152.9 | 2.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,423.5 | 1,212.0 | 2.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,625.5 | 1,313.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,625.5 | 1,313.0 | 2.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,020.0 | 1,010.0 | 2.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,232.0 | 1,616.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,726.0 | 1,363.0 | 2.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,020.0 | 1,010.0 | 2.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,020.0 | 1,010.0 | 2.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,019.0 | 1,009.5 | 2.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,020.0 | 1,010.0 | 2.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,019.0 | 1,009.5 | 2.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,626.0 | 1,313.0 | 2.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,019.0 | 1,009.5 | 2.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,020.0 | 1,010.0 | 2.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,818.0 | 909.0 | 2.00× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,626.0 | 1,313.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,626.0 | 1,313.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,414.0 | 707.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,414.0 | 707.0 | 2.00× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,938.0 | 1,969.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,377.0 | 688.5 | 2.00× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 10,427.0 | 5,213.5 | 2.00× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,247.0 | 4,623.5 | 2.00× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 924.6 | 462.3 | 2.00× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,148.0 | 1,574.0 | 2.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,574.0 | 787.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,574.0 | 787.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,574.0 | 787.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,574.0 | 787.0 | 2.00× faster |
| in-place right shift | 1,024 elements | 1,426.0 | 713.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,231.0 | 1,615.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,626.0 | 1,312.5 | 2.00× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,221.0 | 1,110.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,377.0 | 688.0 | 2.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,019.5 | 1,009.0 | 2.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,019.5 | 1,009.0 | 2.00× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,185.0 | 592.0 | 2.00× faster |
| isscalar | 1,024 elements | 506.3 | 252.9 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,377.5 | 688.0 | 2.00× faster |
| exp | 1,024 elements | 3,153.3 | 1,568.2 | 2.01× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 17,608.0 | 8,755.0 | 2.01× faster |
| bitwise or | 3 elements | 231.7 | 115.0 | 2.01× faster |
| Output reuse: not equal | 512 × 3, float64 | 616.4 | 305.8 | 2.02× faster |
| logical or | 1,024 elements | 712.6 | 352.7 | 2.02× faster |
| column stack | 1,024 elements | 1,600.9 | 790.0 | 2.03× faster |
| not equal | 3 elements | 227.7 | 112.3 | 2.03× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 713.2 | 351.5 | 2.03× faster |
| integer mod | 3 elements, int64 | 225.3 | 111.0 | 2.03× faster |
| log1p | 1,024 elements | 4,706.2 | 2,315.4 | 2.03× faster |
| arccos | 3 elements | 213.5 | 105.0 | 2.03× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,160.0 | 3,029.0 | 2.03× faster |
| less | 3 elements | 236.8 | 116.3 | 2.04× faster |
| ceil | 1,024 elements | 354.8 | 174.1 | 2.04× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,247.0 | 4,525.0 | 2.04× faster |
| integer operator.power | 3 elements, int64 | 242.8 | 118.8 | 2.04× faster |
| Array method: astype | 1,024 elements | 435.1 | 212.7 | 2.05× faster |
| bitwise and | 3 elements | 233.2 | 114.0 | 2.05× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 355.9 | 173.9 | 2.05× faster |
| tan | 3 elements | 211.1 | 103.1 | 2.05× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 11,705.5 | 5,705.5 | 2.05× faster |
| sin | 3 elements | 213.9 | 104.0 | 2.06× faster |
| cos | 3 elements | 212.1 | 103.1 | 2.06× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,804.5 | 5,251.0 | 2.06× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,734.5 | 4,241.0 | 2.06× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,534.5 | 1,716.0 | 2.06× faster |
| squeeze | 1 × 16 × 64 | 239.5 | 116.2 | 2.06× faster |
| logical not | 1,024 elements | 644.1 | 312.5 | 2.06× faster |
| Output reuse: sign | 8 × 3, float64 | 336.2 | 163.0 | 2.06× faster |
| Output reuse: square | 8 × 3, float64 | 336.2 | 163.0 | 2.06× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,246.0 | 1,573.5 | 2.06× faster |
| integer less equal | 3 elements, int64 | 222.2 | 107.7 | 2.06× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 3,049.0 | 1,476.0 | 2.07× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,130.0 | 1,515.0 | 2.07× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,130.0 | 1,515.0 | 2.07× faster |
| sign | 1,024 elements | 675.4 | 326.9 | 2.07× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,131.0 | 1,515.0 | 2.07× faster |
| integer divide | 1,024 elements, int64 | 1,136.0 | 549.6 | 2.07× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,130.5 | 1,514.0 | 2.07× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,853.0 | 1,378.0 | 2.07× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,853.0 | 1,377.0 | 2.07× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,726.0 | 1,313.0 | 2.08× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,656.0 | 1,279.1 | 2.08× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,726.5 | 1,313.0 | 2.08× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,656.0 | 1,279.0 | 2.08× faster |
| operator.floordiv | 3 elements | 245.2 | 117.9 | 2.08× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,524.0 | 1,212.0 | 2.08× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,525.0 | 1,212.0 | 2.08× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,524.0 | 1,211.0 | 2.08× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 9,896.0 | 4,746.0 | 2.09× faster |
| integer less | 3 elements, int64 | 226.8 | 108.7 | 2.09× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,533.0 | 4,089.5 | 2.09× faster |
| atleast 1d | 3 elements | 193.7 | 92.8 | 2.09× faster |
| Output reuse: expm1 | 512 × 3, float64 | 5,104.6 | 2,445.3 | 2.09× faster |
| right shift | 1,024 elements | 521.7 | 249.9 | 2.09× faster |
| square | 3 elements | 226.8 | 108.6 | 2.09× faster |
| logical not | 3 elements | 212.0 | 101.2 | 2.09× faster |
| less equal | 3 elements | 234.7 | 111.9 | 2.10× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,304.2 | 621.6 | 2.10× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,120.5 | 1,010.0 | 2.10× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,144.3 | 545.0 | 2.10× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,120.5 | 1,009.0 | 2.10× faster |
| integer greater | 3 elements, int64 | 228.8 | 108.7 | 2.10× faster |
| integer not equal | 3 elements, int64 | 226.3 | 107.5 | 2.11× faster |
| Output reuse: fmax | 8 × 3, float64 | 407.6 | 193.6 | 2.11× faster |
| atleast 2d | 1,024 elements | 355.2 | 168.7 | 2.11× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,020.0 | 959.0 | 2.11× faster |
| equal | 3 elements | 234.5 | 111.3 | 2.11× faster |
| Output reuse: power | 512 × 3, float64 | 9,664.1 | 4,581.8 | 2.11× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,869.0 | 886.0 | 2.11× faster |
| square | 1,024 elements | 393.5 | 186.5 | 2.11× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,919.0 | 909.0 | 2.11× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,919.0 | 909.0 | 2.11× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,919.0 | 909.0 | 2.11× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,919.0 | 909.0 | 2.11× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,919.0 | 909.0 | 2.11× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,918.0 | 908.0 | 2.11× faster |
| greater | 3 elements | 234.0 | 110.6 | 2.12× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,705.0 | 1,278.0 | 2.12× faster |
| frombuffer | 3 elements | 192.2 | 90.8 | 2.12× faster |
| integer minimum | 3 elements, int64 | 230.3 | 108.6 | 2.12× faster |
| operator.left shift | 1,024 elements | 486.8 | 229.3 | 2.12× faster |
| integer greater equal | 3 elements, int64 | 230.4 | 108.5 | 2.12× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,574.5 | 1,212.0 | 2.12× faster |
| left shift | 1,024 elements | 489.4 | 230.3 | 2.13× faster |
| Output reuse: ceil | 8 × 3, float64 | 336.2 | 157.9 | 2.13× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,037.5 | 4,241.0 | 2.13× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 412.6 | 193.6 | 2.13× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 412.7 | 193.6 | 2.13× faster |
| Output reuse: greater | 512 × 3, float64 | 652.0 | 305.8 | 2.13× faster |
| Output reuse: greater equal | 512 × 3, float64 | 652.1 | 305.8 | 2.13× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,231.0 | 1,515.0 | 2.13× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,231.0 | 1,515.0 | 2.13× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,231.5 | 1,515.0 | 2.13× faster |
| integer maximum | 3 elements, int64 | 230.8 | 108.1 | 2.14× faster |
| fmax | 3 elements | 289.6 | 135.6 | 2.14× faster |
| operator.right shift | 1,024 elements | 528.2 | 247.2 | 2.14× faster |
| sign | 3 elements | 214.8 | 100.5 | 2.14× faster |
| minimum | 3 elements | 233.2 | 108.9 | 2.14× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,515.0 | 707.0 | 2.14× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 11,804.0 | 5,508.5 | 2.14× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,951.0 | 1,377.0 | 2.14× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,951.0 | 1,377.0 | 2.14× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,951.0 | 1,377.0 | 2.14× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,475.5 | 688.0 | 2.14× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 949.3 | 442.6 | 2.14× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,476.0 | 688.0 | 2.15× faster |
| integer positive | 3 elements, int64 | 206.1 | 96.0 | 2.15× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 7,371.0 | 3,433.0 | 2.15× faster |
| integer operator.negative | 1,024 elements, int64 | 413.5 | 192.5 | 2.15× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11,411.0 | 5,312.0 | 2.15× faster |
| ndim | 3 elements | 164.6 | 76.5 | 2.15× faster |
| maximum | 3 elements | 232.4 | 108.0 | 2.15× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,827.5 | 1,313.0 | 2.15× faster |
| ndim | 1,024 elements | 164.6 | 76.4 | 2.15× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,754.5 | 1,278.5 | 2.15× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,377.9 | 639.5 | 2.15× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,549.3 | 718.1 | 2.16× faster |
| Output reuse: fmin | 8 × 3, float64 | 417.8 | 193.6 | 2.16× faster |
| integer operator.equal | 3 elements, int64 | 247.8 | 114.8 | 2.16× faster |
| Array protocol: pickle | 3 int64 elements | 3,932.7 | 1,820.9 | 2.16× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,727.0 | 1,262.0 | 2.16× faster |
| Output reuse: fmax | 512 × 3, float64 | 881.3 | 407.7 | 2.16× faster |
| bitwise invert | 3 elements | 180.3 | 83.4 | 2.16× faster |
| Output reuse: clip | 512 × 3, float64 | 1,895.1 | 876.6 | 2.16× faster |
| Output reuse: log1p | 512 × 3, float64 | 6,984.4 | 3,229.9 | 2.16× faster |
| 2D vector absolute value | pre-existing rows | 197.3 | 91.2 | 2.16× faster |
| integer negative | 3 elements, int64 | 207.4 | 95.8 | 2.16× faster |
| operator.left shift | 3 elements | 262.4 | 121.2 | 2.17× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,625.0 | 1,212.0 | 2.17× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,625.0 | 1,212.0 | 2.17× faster |
| Output reuse: copysign | 8 × 3, float64 | 397.3 | 183.4 | 2.17× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,279.0 | 590.0 | 2.17× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,279.0 | 590.0 | 2.17× faster |
| Output reuse: tan | 512 × 3, float64 | 5,940.1 | 2,735.6 | 2.17× faster |
| size | 3 elements | 200.3 | 92.2 | 2.17× faster |
| integer absolute | 3 elements, int64 | 194.1 | 89.3 | 2.17× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,736.0 | 1,717.0 | 2.18× faster |
| tan | 1,024 elements | 4,205.0 | 1,932.2 | 2.18× faster |
| copysign | 3 elements | 255.4 | 117.3 | 2.18× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,010.0 | 1,382.0 | 2.18× faster |
| bitwise xor | 3 elements | 226.3 | 103.9 | 2.18× faster |
| bitwise not | 3 elements | 208.2 | 95.5 | 2.18× faster |
| positive | 3 elements | 211.5 | 97.0 | 2.18× faster |
| invert | 3 elements | 207.6 | 95.2 | 2.18× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,369.0 | 1,085.0 | 2.18× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,538.5 | 703.0 | 2.19× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,323.0 | 1,060.0 | 2.19× faster |
| size | 1,024 elements | 203.4 | 92.8 | 2.19× faster |
| integer operator.add | 1,024 elements, int64 | 495.0 | 225.6 | 2.19× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,018.9 | 463.5 | 2.20× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,221.0 | 1,010.0 | 2.20× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,221.0 | 1,010.0 | 2.20× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,246.0 | 1,476.0 | 2.20× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,332.0 | 1,515.0 | 2.20× faster |
| integer abs | 1,024 elements, int64 | 413.5 | 188.0 | 2.20× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,553.0 | 2,524.5 | 2.20× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,107.5 | 5,049.0 | 2.20× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,577.8 | 1,171.7 | 2.20× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 10,451.5 | 4,746.0 | 2.20× faster |
| log1p | 3 elements | 249.2 | 113.1 | 2.20× faster |
| Output reuse: exp | 512 × 3, float64 | 4,717.5 | 2,139.6 | 2.20× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 18,001.0 | 8,164.0 | 2.20× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 4,342.0 | 1,969.0 | 2.21× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 11,259.5 | 5,099.0 | 2.21× faster |
| operator.xor | 3 elements | 251.3 | 113.8 | 2.21× faster |
| Output reuse: power | 8 × 3, float64 | 540.0 | 244.5 | 2.21× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,121.0 | 959.0 | 2.21× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,229.5 | 555.8 | 2.21× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,130.0 | 1,414.0 | 2.21× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,130.0 | 1,414.0 | 2.21× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,130.0 | 1,414.0 | 2.21× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,130.0 | 1,414.0 | 2.21× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,131.0 | 1,414.0 | 2.21× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,130.0 | 1,413.5 | 2.21× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,130.5 | 1,413.0 | 2.22× faster |
| shape | 1,024 elements | 160.5 | 72.4 | 2.22× faster |
| integer operator.bitwise and | 3 elements, int64 | 253.7 | 114.2 | 2.22× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,020.0 | 909.0 | 2.22× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,098.0 | 4,544.0 | 2.22× faster |
| integer abs | 3 elements, int64 | 204.1 | 91.8 | 2.22× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,020.0 | 908.0 | 2.22× faster |
| interp.periodic | 1,024 elements | 21,427.9 | 9,620.6 | 2.23× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,410.0 | 1,082.0 | 2.23× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,857.0 | 2,626.0 | 2.23× faster |
| where(condition): 1d | 512 elements | 1,141.1 | 511.5 | 2.23× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,869.0 | 836.0 | 2.24× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 4,291.5 | 1,919.0 | 2.24× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,726.0 | 1,212.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,726.0 | 1,212.0 | 2.25× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,726.0 | 1,212.0 | 2.25× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,272.0 | 1,010.0 | 2.25× faster |
| Output reuse: hypot | 8 × 3, float64 | 458.5 | 203.8 | 2.25× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,818.0 | 808.0 | 2.25× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,541.5 | 1,574.0 | 2.25× faster |
| integer operator.less | 3 elements, int64 | 241.0 | 107.1 | 2.25× faster |
| in-place floor divide | 1,024 elements | 1,834.0 | 815.0 | 2.25× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,635.0 | 1,615.0 | 2.25× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,271.5 | 1,009.0 | 2.25× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,771.0 | 786.5 | 2.25× faster |
| Output reuse: fmin | 512 × 3, float64 | 906.8 | 402.6 | 2.25× faster |
| operator.right shift | 3 elements | 235.2 | 104.4 | 2.25× faster |
| integer positive | 1,024 elements, int64 | 411.0 | 182.3 | 2.25× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,249.0 | 4,544.0 | 2.26× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,034.2 | 458.5 | 2.26× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,455.0 | 1,530.0 | 2.26× faster |
| integer operator.remainder | 3 elements, int64 | 265.1 | 117.3 | 2.26× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,626.0 | 1,161.5 | 2.26× faster |
| integer operator.greater | 3 elements, int64 | 225.1 | 99.5 | 2.26× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,433.0 | 1,515.0 | 2.27× faster |
| greater equal | 3 elements | 244.4 | 107.6 | 2.27× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,524.0 | 1,111.0 | 2.27× faster |
| integer absolute | 1,024 elements, int64 | 402.8 | 177.3 | 2.27× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,098.0 | 4,443.0 | 2.27× faster |
| shape | 3 elements | 164.6 | 72.4 | 2.27× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 835.4 | 367.0 | 2.28× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 835.5 | 367.0 | 2.28× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 11,057.0 | 4,847.0 | 2.28× faster |
| integer operator.bitwise or | 3 elements, int64 | 233.9 | 102.4 | 2.28× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,574.1 | 689.0 | 2.28× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,147.5 | 1,377.5 | 2.28× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,231.0 | 1,414.0 | 2.29× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,231.0 | 1,414.0 | 2.29× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,309.0 | 4,948.0 | 2.29× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,147.5 | 1,377.0 | 2.29× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,231.0 | 1,413.0 | 2.29× faster |
| copysign | 1,024 elements | 701.1 | 306.4 | 2.29× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,776.5 | 1,212.0 | 2.29× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,777.0 | 1,212.0 | 2.29× faster |
| integer operator.less equal | 3 elements, int64 | 246.8 | 107.7 | 2.29× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,554.0 | 2,423.5 | 2.29× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 16,476.5 | 7,181.0 | 2.29× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,198.5 | 4,443.0 | 2.30× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,049.0 | 1,328.0 | 2.30× faster |
| integer operator.not equal | 3 elements, int64 | 248.9 | 108.4 | 2.30× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,130.0 | 1,363.0 | 2.30× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,322.5 | 1,010.0 | 2.30× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,322.5 | 1,010.0 | 2.30× faster |
| Arguments: reshape copy | 8 × 3, float64 | 703.0 | 305.7 | 2.30× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,323.0 | 1,010.0 | 2.30× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,323.0 | 1,010.0 | 2.30× faster |
| sqrt | 3 elements | 207.0 | 90.0 | 2.30× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,322.5 | 1,009.5 | 2.30× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,322.5 | 1,009.0 | 2.30× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,323.0 | 1,009.0 | 2.30× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 845.6 | 366.9 | 2.30× faster |
| integer operator.greater equal | 3 elements, int64 | 251.5 | 109.1 | 2.31× faster |
| negative | 3 elements | 210.7 | 91.4 | 2.31× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,475.0 | 639.5 | 2.31× faster |
| Output reuse: invert | 512 × 3, int64 | 611.3 | 265.0 | 2.31× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,951.0 | 1,279.0 | 2.31× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,951.0 | 1,279.0 | 2.31× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,029.0 | 1,312.5 | 2.31× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,475.5 | 639.0 | 2.31× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,639.5 | 1,573.0 | 2.31× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,563.0 | 2,828.0 | 2.32× faster |
| bitwise not | 1,024 elements | 431.0 | 185.7 | 2.32× faster |
| Array method: prod | 3 elements | 408.4 | 175.9 | 2.32× faster |
| Arguments: tobytes order | 512 × 3, float64 | 733.6 | 315.9 | 2.32× faster |
| arange | 3 elements | 255.9 | 110.0 | 2.33× faster |
| bitwise invert | 1,024 elements | 413.2 | 177.6 | 2.33× faster |
| result type | 1,024 elements | 157.2 | 67.5 | 2.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,120.0 | 909.0 | 2.33× faster |
| pow | 3 elements | 246.3 | 105.6 | 2.33× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,534.0 | 1,515.0 | 2.33× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,098.5 | 1,328.0 | 2.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,121.0 | 909.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,828.0 | 1,212.0 | 2.33× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,121.0 | 909.0 | 2.33× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,121.0 | 909.0 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,377.0 | 590.1 | 2.33× faster |
| vstack | 3 elements | 1,164.1 | 498.4 | 2.34× faster |
| power | 3 elements | 246.6 | 105.5 | 2.34× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,140.0 | 1,767.0 | 2.34× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 11,360.5 | 4,847.0 | 2.34× faster |
| floor | 3 elements | 211.7 | 90.3 | 2.34× faster |
| result type | 3 elements | 158.1 | 67.4 | 2.35× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,080.0 | 1,312.5 | 2.35× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,373.0 | 1,010.0 | 2.35× faster |
| Output reuse: maximum | 8 × 3, float64 | 407.5 | 173.2 | 2.35× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,019.0 | 858.0 | 2.35× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,019.0 | 858.0 | 2.35× faster |
| Output reuse: divide | 8 × 3, float64 | 407.6 | 173.2 | 2.35× faster |
| arccos | 1,024 elements | 4,147.5 | 1,761.8 | 2.35× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,625.0 | 1,110.5 | 2.36× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,107.0 | 4,695.5 | 2.37× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,614.9 | 682.7 | 2.37× faster |
| Array method: max | 3 elements | 353.0 | 149.0 | 2.37× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,007.0 | 4,645.0 | 2.37× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 9,099.0 | 3,837.0 | 2.37× faster |
| invert | 1,024 elements | 424.6 | 178.8 | 2.37× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,869.0 | 787.0 | 2.37× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,919.0 | 808.0 | 2.38× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,919.0 | 808.0 | 2.38× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,919.0 | 808.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,919.0 | 808.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,919.0 | 808.0 | 2.38× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,919.0 | 808.0 | 2.38× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,919.0 | 808.0 | 2.38× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,919.0 | 808.0 | 2.38× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,837.0 | 1,615.5 | 2.38× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,918.0 | 807.5 | 2.38× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,918.0 | 807.5 | 2.38× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,805.0 | 4,544.0 | 2.38× faster |
| integer floor divide | 1,024 elements, int64 | 1,084.6 | 456.1 | 2.38× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 983.7 | 413.2 | 2.38× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,130.0 | 1,313.0 | 2.38× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,130.0 | 1,313.0 | 2.38× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,049.0 | 1,279.0 | 2.38× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,148.0 | 3,837.0 | 2.38× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 3,049.5 | 1,279.0 | 2.38× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,131.0 | 1,313.0 | 2.38× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,050.0 | 1,279.0 | 2.38× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,130.0 | 1,312.0 | 2.39× faster |
| hypot | 1,024 elements | 3,897.1 | 1,630.6 | 2.39× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 10,502.0 | 4,392.5 | 2.39× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,554.0 | 2,322.0 | 2.39× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,383.0 | 1,414.0 | 2.39× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 682.6 | 285.3 | 2.39× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,383.0 | 1,413.5 | 2.39× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,423.0 | 1,010.0 | 2.40× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,541.0 | 1,476.0 | 2.40× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,635.0 | 1,515.0 | 2.40× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,635.0 | 1,515.0 | 2.40× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,423.5 | 1,010.0 | 2.40× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,424.0 | 1,010.0 | 2.40× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,482.0 | 3,534.0 | 2.40× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,951.0 | 1,229.5 | 2.40× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 16,329.0 | 6,788.0 | 2.41× faster |
| column stack | 3 elements | 1,089.2 | 452.6 | 2.41× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,676.0 | 1,110.0 | 2.41× faster |
| Output reuse: subtract | 8 × 3, float64 | 417.7 | 173.2 | 2.41× faster |
| Output reuse: multiply | 8 × 3, float64 | 417.8 | 173.2 | 2.41× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,604.0 | 2,322.0 | 2.41× faster |
| absolute | 3 elements | 212.9 | 88.2 | 2.41× faster |
| divmod | 1,024 elements | 4,772.6 | 1,977.1 | 2.41× faster |
| vstack | 1,024 elements | 1,548.4 | 641.2 | 2.41× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 2,852.5 | 1,180.0 | 2.42× faster |
| nonzero | 3 elements | 415.5 | 171.8 | 2.42× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,323.0 | 959.5 | 2.42× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,181.0 | 1,313.0 | 2.42× faster |
| 3D vector absolute value | pre-existing rows | 221.2 | 91.2 | 2.43× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,433.0 | 1,414.0 | 2.43× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,016.5 | 4,948.0 | 2.43× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,637.8 | 673.8 | 2.43× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,804.5 | 4,443.0 | 2.43× faster |
| operator.divmod | 1,024 elements | 1,809.9 | 743.9 | 2.43× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,849.0 | 1,579.0 | 2.44× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,837.0 | 1,574.0 | 2.44× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,938.0 | 1,615.0 | 2.44× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,160.0 | 2,524.5 | 2.44× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,664.0 | 2,726.0 | 2.44× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,328.0 | 1,770.0 | 2.45× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,916.5 | 2,827.0 | 2.45× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,222.0 | 908.0 | 2.45× faster |
| integer divmod | 1,024 elements, int64 | 1,903.4 | 777.8 | 2.45× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,948.0 | 2,020.0 | 2.45× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,837.0 | 1,565.0 | 2.45× faster |
| log | 1,024 elements | 3,341.4 | 1,362.3 | 2.45× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,726.0 | 1,111.0 | 2.45× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,727.0 | 1,111.0 | 2.45× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,330.0 | 2,171.0 | 2.46× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,726.5 | 1,110.5 | 2.46× faster |
| integer equal | 3 elements, int64 | 241.4 | 98.3 | 2.46× faster |
| round.decimals | 3 elements | 1,547.9 | 630.2 | 2.46× faster |
| count nonzero | 3 elements | 196.8 | 80.1 | 2.46× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,979.5 | 1,212.0 | 2.46× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,231.0 | 1,313.0 | 2.46× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,231.5 | 1,313.0 | 2.46× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,148.0 | 1,279.0 | 2.46× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,231.0 | 1,312.0 | 2.46× faster |
| diag | 3 elements | 718.1 | 291.5 | 2.46× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,682.5 | 5,554.0 | 2.46× faster |
| operator.floordiv | 1,024 elements | 1,130.9 | 459.0 | 2.46× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,208.0 | 4,544.0 | 2.47× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,640.0 | 1,475.0 | 2.47× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,640.0 | 1,475.0 | 2.47× faster |
| abs | 3 elements | 217.7 | 88.1 | 2.47× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,678.2 | 1,488.3 | 2.47× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,373.0 | 959.0 | 2.47× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,006.0 | 4,443.0 | 2.48× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,261.0 | 2,524.0 | 2.48× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,635.0 | 1,464.0 | 2.48× faster |
| add | 3 elements | 233.8 | 93.8 | 2.49× faster |
| Output reuse: greater equal | 8 × 3, float64 | 407.5 | 163.1 | 2.50× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,019.0 | 808.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,019.0 | 808.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,019.0 | 808.0 | 2.50× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,534.0 | 1,414.0 | 2.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,967.0 | 787.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,019.5 | 808.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,019.5 | 808.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,019.5 | 808.0 | 2.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,019.5 | 808.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,272.0 | 909.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,272.0 | 909.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,272.0 | 909.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,524.5 | 1,010.0 | 2.50× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,059.0 | 2,424.0 | 2.50× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,602.5 | 4,241.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,020.0 | 808.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,020.0 | 808.0 | 2.50× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,935.0 | 1,574.0 | 2.50× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,563.5 | 2,625.0 | 2.50× faster |
| Output reuse: greater | 8 × 3, float64 | 407.6 | 163.0 | 2.50× faster |
| diag | 32 elements | 935.7 | 374.1 | 2.50× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 10,300.8 | 4,118.1 | 2.50× faster |
| frombuffer | 1,024 elements | 192.7 | 77.0 | 2.50× faster |
| multiply | 3 elements | 229.3 | 91.5 | 2.51× faster |
| transpose | 16 × 64 | 299.2 | 119.3 | 2.51× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,431.5 | 570.6 | 2.51× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,330.0 | 2,122.0 | 2.51× faster |
| log2 | 1,024 elements | 3,496.3 | 1,387.8 | 2.52× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,261.0 | 2,474.0 | 2.53× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,268.5 | 4,847.0 | 2.53× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,332.0 | 1,313.0 | 2.54× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,332.0 | 1,313.0 | 2.54× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,247.0 | 1,279.0 | 2.54× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,246.0 | 1,278.5 | 2.54× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,412.0 | 2,524.0 | 2.54× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,079.5 | 1,212.0 | 2.54× faster |
| full | 1,024 elements | 626.9 | 246.7 | 2.54× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,754.0 | 1,082.0 | 2.55× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,090.2 | 427.9 | 2.55× faster |
| variable-count repeat | 512 elements, float64, reversed | 9,795.0 | 3,837.0 | 2.55× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,322.0 | 909.0 | 2.55× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,322.0 | 909.0 | 2.55× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,323.0 | 909.0 | 2.56× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,323.0 | 909.0 | 2.56× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,323.0 | 909.0 | 2.56× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,323.0 | 909.0 | 2.56× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,323.0 | 909.0 | 2.56× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,322.0 | 908.5 | 2.56× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,322.0 | 908.0 | 2.56× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,322.0 | 908.0 | 2.56× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,323.0 | 908.0 | 2.56× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,323.0 | 908.0 | 2.56× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,139.4 | 836.1 | 2.56× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,231.0 | 1,262.0 | 2.56× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,032.9 | 403.3 | 2.56× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,070.0 | 808.0 | 2.56× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,070.0 | 808.0 | 2.56× faster |
| Output reuse: not equal | 8 × 3, float64 | 417.7 | 163.0 | 2.56× faster |
| Output reuse: equal | 8 × 3, float64 | 417.8 | 163.0 | 2.56× faster |
| Output reuse: less | 8 × 3, float64 | 417.8 | 163.0 | 2.56× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,167.5 | 4,746.0 | 2.56× faster |
| Arguments: unique equal nan | 512 elements | 6,087.9 | 2,374.0 | 2.56× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,979.0 | 1,161.0 | 2.57× faster |
| integer operator.positive | 1,024 elements, int64 | 465.1 | 181.0 | 2.57× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,635.0 | 1,414.0 | 2.57× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,635.0 | 1,414.0 | 2.57× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,635.0 | 1,414.0 | 2.57× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,635.0 | 1,413.5 | 2.57× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,948.0 | 1,919.0 | 2.58× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,130.0 | 1,212.0 | 2.58× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,130.0 | 1,212.0 | 2.58× faster |
| Output reuse: add | 8 × 3, float64 | 473.7 | 183.4 | 2.58× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,130.5 | 1,212.0 | 2.58× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,131.0 | 1,212.0 | 2.58× faster |
| subtract | 3 elements | 232.0 | 89.8 | 2.58× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,443.0 | 1,716.0 | 2.59× faster |
| int64 | scalar 1,024 | 190.2 | 73.4 | 2.59× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,602.0 | 4,089.5 | 2.59× faster |
| Arguments: interp period | 512 elements | 8,523.0 | 3,285.9 | 2.59× faster |
| around.decimals | 3 elements | 1,531.6 | 590.4 | 2.59× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,625.0 | 1,010.0 | 2.60× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,625.0 | 1,010.0 | 2.60× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,938.0 | 1,515.0 | 2.60× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,626.0 | 1,010.0 | 2.60× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,192.1 | 458.5 | 2.60× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,557.0 | 983.0 | 2.60× faster |
| eye | 2 × 2 | 647.3 | 248.7 | 2.60× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,029.0 | 1,161.0 | 2.61× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,373.0 | 909.0 | 2.61× faster |
| Array method: any | 3 elements | 704.6 | 269.7 | 2.61× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,433.0 | 1,313.0 | 2.61× faster |
| integer operator.absolute | 1,024 elements, int64 | 470.9 | 180.1 | 2.61× faster |
| normalize | 1,024 elements | 1,681.7 | 642.5 | 2.62× faster |
| ceil | 3 elements | 216.7 | 82.7 | 2.62× faster |
| array equiv | 1,024 elements | 1,212.5 | 462.3 | 2.62× faster |
| integer operator.invert | 1,024 elements, int64 | 462.2 | 176.2 | 2.62× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,120.5 | 808.0 | 2.62× faster |
| arctan2 | 1,024 elements | 7,666.8 | 2,920.7 | 2.62× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,121.0 | 808.0 | 2.62× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,121.0 | 808.0 | 2.62× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,066.0 | 787.0 | 2.63× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,066.0 | 787.0 | 2.63× faster |
| reshape | 1,024 elements | 511.2 | 194.7 | 2.63× faster |
| cos | 1,024 elements | 4,095.3 | 1,559.1 | 2.63× faster |
| Arguments: index tuple | 512 × 3, float64 | 937.4 | 356.6 | 2.63× faster |
| int64 | scalar 3 | 191.7 | 72.9 | 2.63× faster |
| unravel index | 1,024 elements | 1,800.3 | 684.2 | 2.63× faster |
| Array method: min | 3 elements | 358.7 | 136.2 | 2.63× faster |
| eye | 32 × 32 | 869.0 | 329.8 | 2.63× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,246.0 | 1,229.5 | 2.64× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,332.0 | 1,262.0 | 2.64× faster |
| integer operator.positive | 3 elements, int64 | 251.8 | 95.3 | 2.64× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,639.0 | 1,377.0 | 2.64× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,736.0 | 1,413.0 | 2.64× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,134.6 | 806.6 | 2.65× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,967.5 | 2,625.0 | 2.65× faster |
| random.rand | 3 elements | 384.4 | 144.8 | 2.65× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,663.0 | 4,392.0 | 2.66× faster |
| atleast 2d | 3 elements | 383.8 | 144.2 | 2.66× faster |
| searchsorted | 1,024 elements | 8,690.6 | 3,265.2 | 2.66× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,369.5 | 4,645.0 | 2.66× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,423.0 | 909.0 | 2.67× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,423.0 | 909.0 | 2.67× faster |
| unravel index | 3 elements | 496.1 | 186.1 | 2.67× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,654.5 | 2,121.0 | 2.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,423.5 | 909.0 | 2.67× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,423.0 | 908.5 | 2.67× faster |
| flip | 1,024 elements | 331.8 | 124.4 | 2.67× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,231.5 | 1,211.5 | 2.67× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,231.0 | 1,211.0 | 2.67× faster |
| repeat | 1,024 elements | 1,777.2 | 664.1 | 2.68× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,342.0 | 1,616.0 | 2.69× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,171.0 | 808.0 | 2.69× faster |
| sort | 3 elements, non-monotonic | 522.1 | 194.3 | 2.69× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,244.0 | 1,579.0 | 2.69× faster |
| squeeze | 1 × 3 | 212.5 | 79.0 | 2.69× faster |
| 3D vector unary plus | pre-existing rows | 261.3 | 97.1 | 2.69× faster |
| Arguments: take clip | 8 × 3, float64 | 713.3 | 265.0 | 2.69× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,534.5 | 1,312.5 | 2.69× faster |
| Output reuse: cos | 512 × 3, float64 | 5,654.8 | 2,098.9 | 2.69× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,130.0 | 1,161.0 | 2.70× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 252.9 | 93.8 | 2.70× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,816.0 | 2,524.0 | 2.70× faster |
| intp | scalar 3 | 198.3 | 73.4 | 2.70× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,656.0 | 983.0 | 2.70× faster |
| vector norm: ord=0, axis=0 | 512 elements | 1,741.1 | 644.3 | 2.70× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,420.5 | 4,594.5 | 2.70× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,322.0 | 858.0 | 2.71× faster |
| 2D vector negation | pre-existing rows | 272.9 | 100.8 | 2.71× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,455.5 | 906.8 | 2.71× faster |
| Arguments: index range | 512 × 3, float64 | 16,913.5 | 6,240.6 | 2.71× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,751.0 | 1,382.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,919.0 | 707.0 | 2.71× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,837.0 | 1,413.5 | 2.71× faster |
| integer operator.invert | 3 elements, int64 | 258.7 | 95.3 | 2.71× faster |
| atleast 1d | 1,024 elements | 212.0 | 78.0 | 2.72× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,867.0 | 2,525.0 | 2.72× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,885.0 | 1,426.5 | 2.72× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,029.0 | 1,111.0 | 2.73× faster |
| divmod | 3 elements | 510.6 | 187.2 | 2.73× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,584.5 | 1,313.0 | 2.73× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,420.0 | 4,544.0 | 2.73× faster |
| integer operator.negative | 3 elements, int64 | 259.2 | 94.8 | 2.73× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,361.5 | 2,323.0 | 2.74× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,332.0 | 1,212.0 | 2.75× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,332.0 | 1,212.0 | 2.75× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,222.0 | 808.0 | 2.75× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,222.0 | 808.0 | 2.75× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,222.0 | 808.0 | 2.75× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,222.0 | 808.0 | 2.75× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,443.0 | 1,615.0 | 2.75× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,039.0 | 1,464.0 | 2.76× faster |
| sin | 1,024 elements | 3,863.9 | 1,399.1 | 2.76× faster |
| array equiv | 3 elements | 968.9 | 350.7 | 2.76× faster |
| reshape | 3 elements | 485.7 | 175.8 | 2.76× faster |
| Output reuse: minimum | 8 × 3, float64 | 478.9 | 173.2 | 2.77× faster |
| integer pow | 1,024 elements, int64 | 1,261.2 | 456.1 | 2.77× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,566.7 | 2,374.0 | 2.77× faster |
| integer operator.absolute | 3 elements, int64 | 257.6 | 93.1 | 2.77× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,635.0 | 1,313.0 | 2.77× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,635.0 | 1,312.0 | 2.77× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,000.0 | 1,082.0 | 2.77× faster |
| array equal | 1,024 elements | 992.3 | 357.8 | 2.77× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 14,067.0 | 5,066.0 | 2.78× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,329.0 | 4,796.5 | 2.78× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,188.6 | 786.9 | 2.78× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 794.7 | 285.3 | 2.79× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,836.0 | 1,377.0 | 2.79× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,080.0 | 387.3 | 2.79× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,761.2 | 988.8 | 2.79× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 896.6 | 320.9 | 2.79× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,534.0 | 1,262.0 | 2.80× faster |
| 3D vector addition | pre-existing rows | 257.7 | 92.0 | 2.80× faster |
| 2D vector unary plus | pre-existing rows | 274.3 | 97.9 | 2.80× faster |
| Arguments: take wrap | 8 × 3, float64 | 743.8 | 264.9 | 2.81× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,272.0 | 808.0 | 2.81× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,272.0 | 808.0 | 2.81× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,130.0 | 1,111.0 | 2.82× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,130.0 | 1,111.0 | 2.82× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,130.5 | 1,111.0 | 2.82× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,050.0 | 1,082.0 | 2.82× faster |
| flip | 3 elements | 346.1 | 122.3 | 2.83× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,433.0 | 1,212.0 | 2.83× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,344.0 | 1,180.0 | 2.83× faster |
| arange | 1,024 elements | 548.7 | 193.6 | 2.83× faster |
| full like | 1,024 elements | 759.9 | 267.6 | 2.84× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 550.2 | 193.6 | 2.84× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 463.6 | 163.0 | 2.84× faster |
| frombuffer.offset | 1,024 elements | 382.9 | 134.6 | 2.84× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,019.5 | 707.0 | 2.86× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,934.0 | 1,377.0 | 2.86× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 3,935.0 | 1,377.0 | 2.86× faster |
| 2D vector addition | pre-existing rows | 261.8 | 91.5 | 2.86× faster |
| integer power | 1,024 elements, int64 | 1,302.8 | 454.5 | 2.87× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,342.0 | 1,514.0 | 2.87× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,322.0 | 808.0 | 2.87× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,322.0 | 808.0 | 2.87× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,322.0 | 808.0 | 2.87× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,322.0 | 808.0 | 2.87× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,262.0 | 787.0 | 2.87× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,322.5 | 808.0 | 2.87× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,322.5 | 808.0 | 2.87× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,322.5 | 808.0 | 2.87× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,322.5 | 808.0 | 2.87× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,322.5 | 808.0 | 2.87× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,096.5 | 5,251.0 | 2.87× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,323.0 | 808.0 | 2.88× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,323.0 | 808.0 | 2.88× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,323.0 | 808.0 | 2.88× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,323.0 | 808.0 | 2.88× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,323.0 | 808.0 | 2.88× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,323.0 | 808.0 | 2.88× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,323.0 | 808.0 | 2.88× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,323.0 | 808.0 | 2.88× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,323.0 | 808.0 | 2.88× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 468.7 | 163.0 | 2.88× faster |
| Output reuse: left shift | 8 × 3, int64 | 468.7 | 163.0 | 2.88× faster |
| Output reuse: right shift | 8 × 3, int64 | 468.7 | 163.0 | 2.88× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,947.0 | 1,717.0 | 2.88× faster |
| Output reuse: sinh | 512 × 3, float64 | 9,022.2 | 3,129.3 | 2.88× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,449.5 | 5,352.0 | 2.89× faster |
| integer operator.power | 1,024 elements, int64 | 1,275.7 | 441.4 | 2.89× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,237.0 | 1,808.5 | 2.90× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,852.5 | 984.0 | 2.90× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,853.0 | 984.0 | 2.90× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,857.0 | 2,020.0 | 2.90× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 376.7 | 129.9 | 2.90× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 473.7 | 163.0 | 2.91× faster |
| sinh | 1,024 elements | 6,094.6 | 2,096.8 | 2.91× faster |
| ones | 1,024 elements | 716.5 | 246.5 | 2.91× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,231.0 | 1,111.0 | 2.91× faster |
| 3D vector component-wise multiplication | pre-existing rows | 259.5 | 89.2 | 2.91× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,148.0 | 1,082.0 | 2.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,148.0 | 1,082.0 | 2.91× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,159.0 | 1,085.5 | 2.91× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,534.0 | 1,212.0 | 2.92× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,535.0 | 1,212.0 | 2.92× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,372.0 | 2,524.0 | 2.92× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,737.0 | 1,279.0 | 2.92× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,348.0 | 5,251.0 | 2.92× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,954.5 | 5,453.0 | 2.93× faster |
| fliplr | 3 elements | 239.0 | 81.6 | 2.93× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,140.0 | 1,413.0 | 2.93× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,180.4 | 743.7 | 2.93× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,443.0 | 1,515.0 | 2.93× faster |
| random.randint | 1,024 elements | 8,222.0 | 2,802.7 | 2.93× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,411.0 | 3,887.5 | 2.94× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,373.0 | 808.0 | 2.94× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,373.0 | 808.0 | 2.94× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,373.0 | 808.0 | 2.94× faster |
| 2D vector component-wise multiplication | pre-existing rows | 259.2 | 88.2 | 2.94× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,824.0 | 4,342.0 | 2.95× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,344.0 | 1,131.0 | 2.96× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,472.5 | 2,524.0 | 2.96× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,254.2 | 423.0 | 2.97× faster |
| logical xor | 1,024 elements | 829.3 | 279.2 | 2.97× faster |
| where(condition): 2d | 512 × 2 | 4,067.5 | 1,367.3 | 2.97× faster |
| Arguments: clip aliases | 512 × 3, float64 | 1,879.8 | 631.7 | 2.98× faster |
| bool | scalar 1,024 | 188.6 | 63.2 | 2.98× faster |
| 2D vector subtraction | pre-existing rows | 260.9 | 87.3 | 2.99× faster |
| positive | 1,024 elements | 574.1 | 192.1 | 2.99× faster |
| 3D vector subtraction | pre-existing rows | 266.2 | 88.9 | 2.99× faster |
| Array method: sum | 1,024 elements | 500.7 | 167.0 | 3.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,360.0 | 787.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,423.0 | 808.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,029.0 | 1,010.0 | 3.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,257.0 | 1,086.0 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,332.0 | 1,111.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,635.0 | 1,212.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,635.0 | 1,212.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,241.0 | 1,414.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,360.5 | 787.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,423.5 | 808.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,362.0 | 2,121.0 | 3.00× faster |
| Output reuse: log | 512 × 3, float64 | 5,410.2 | 1,803.4 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,424.0 | 808.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,030.0 | 1,010.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,424.0 | 808.0 | 3.00× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,100.4 | 366.8 | 3.00× faster |
| Arguments: index range | 8 × 3, float64 | 1,283.8 | 427.9 | 3.00× faster |
| Output reuse: less equal | 8 × 3, float64 | 489.1 | 163.0 | 3.00× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,721.5 | 1,573.5 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,938.0 | 1,312.0 | 3.00× faster |
| trace | 1 × 3 | 720.2 | 239.0 | 3.01× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,844.4 | 609.9 | 3.02× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,443.0 | 1,464.0 | 3.03× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,375.6 | 782.0 | 3.04× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,242.8 | 737.8 | 3.04× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,686.0 | 1,212.0 | 3.04× faster |
| broadcast arrays | 1,024 elements | 849.6 | 279.3 | 3.04× faster |
| linspace: dtype=float64 | 512 samples | 3,133.0 | 1,027.9 | 3.05× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,895.2 | 621.5 | 3.05× faster |
| diagonal | 1 × 3 | 505.6 | 165.6 | 3.05× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,929.0 | 959.0 | 3.05× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,155.5 | 378.1 | 3.06× faster |
| bool | scalar 3 | 194.8 | 63.7 | 3.06× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 4,342.0 | 1,414.0 | 3.07× faster |
| Array protocol: iter | 3 int64 elements | 428.0 | 139.3 | 3.07× faster |
| Output reuse: left shift | 512 × 3, int64 | 845.7 | 275.2 | 3.07× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,039.0 | 1,313.0 | 3.08× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,604.0 | 1,818.0 | 3.08× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,433.0 | 1,111.0 | 3.09× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,433.0 | 1,111.0 | 3.09× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,433.0 | 1,111.0 | 3.09× faster |
| Output reuse: clip | 8 × 3, float64 | 1,385.7 | 448.4 | 3.09× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,433.5 | 1,111.0 | 3.09× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,867.0 | 2,221.5 | 3.09× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,866.0 | 2,221.0 | 3.09× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,345.0 | 1,082.0 | 3.09× faster |
| Output reuse: right shift | 512 × 3, int64 | 835.5 | 270.2 | 3.09× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,563.0 | 2,121.0 | 3.09× faster |
| Output reuse: logical not | 512 × 3, float64 | 978.1 | 316.0 | 3.10× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 3,049.0 | 984.0 | 3.10× faster |
| 3D vector negation | pre-existing rows | 282.2 | 91.0 | 3.10× faster |
| stack | 1,024 elements | 1,702.4 | 548.4 | 3.10× faster |
| trace | 32 × 32 | 701.8 | 225.9 | 3.11× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 886.4 | 285.3 | 3.11× faster |
| Output reuse: positive | 512 × 3, float64 | 855.8 | 275.1 | 3.11× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,754.0 | 885.0 | 3.11× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,524.0 | 808.0 | 3.12× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,524.0 | 808.0 | 3.12× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,573.0 | 2,423.0 | 3.13× faster |
| diagonal | 32 × 32 | 535.1 | 171.2 | 3.13× faster |
| Output reuse: stack | 8 × 3, float64 | 1,625.1 | 519.6 | 3.13× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,635.0 | 1,161.5 | 3.13× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,090.8 | 1,304.7 | 3.14× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,484.0 | 1,111.0 | 3.14× faster |
| transpose | 1 × 3 | 319.6 | 101.9 | 3.14× faster |
| in-place mod | 1,024 elements | 2,242.0 | 714.0 | 3.14× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,164.0 | 689.0 | 3.14× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 4,443.0 | 1,414.0 | 3.14× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,443.0 | 1,414.0 | 3.14× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,222.0 | 707.0 | 3.14× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,328.0 | 1,377.0 | 3.14× faster |
| vecdot | 3 elements | 359.5 | 114.2 | 3.15× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,321.0 | 2,323.0 | 3.15× faster |
| sin out | 512 elements | 2,232.9 | 708.3 | 3.15× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,140.0 | 1,313.0 | 3.15× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,738.0 | 1,181.0 | 3.17× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,837.5 | 1,212.0 | 3.17× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,837.5 | 1,212.0 | 3.17× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,688.0 | 1,480.0 | 3.17× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,738.0 | 1,180.0 | 3.17× faster |
| broadcast arrays | 3 elements | 875.1 | 275.7 | 3.17× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,534.5 | 1,110.0 | 3.18× faster |
| all | 1,024 elements | 1,205.2 | 378.2 | 3.19× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,575.0 | 808.0 | 3.19× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 5,017.0 | 1,574.0 | 3.19× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,190.5 | 1,313.0 | 3.19× faster |
| outer | 1,024 elements | 6,337.7 | 1,984.1 | 3.19× faster |
| integer remainder | 1,024 elements, int64 | 1,422.3 | 444.8 | 3.20× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,231.0 | 1,010.0 | 3.20× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,231.0 | 1,010.0 | 3.20× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,148.0 | 984.0 | 3.20× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,232.0 | 1,010.0 | 3.20× faster |
| array equal | 3 elements | 782.8 | 244.6 | 3.20× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,462.0 | 2,019.0 | 3.20× faster |
| Output reuse: sum | 512 × 3, float64 | 4,839.7 | 1,508.7 | 3.21× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,272.0 | 707.0 | 3.21× faster |
| nanmax | 1,024 elements, finite/NaN | 1,716.7 | 533.8 | 3.22× faster |
| identity | 32 × 32 | 1,229.3 | 382.2 | 3.22× faster |
| Output reuse: sin | 512 × 3, float64 | 6,001.2 | 1,864.5 | 3.22× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,928.5 | 909.0 | 3.22× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 490.0 | 151.7 | 3.23× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,897.5 | 1,515.0 | 3.23× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 10,181.0 | 3,147.5 | 3.23× faster |
| nanmin | 1,024 elements, finite/NaN | 1,729.5 | 533.8 | 3.24× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,197.0 | 984.0 | 3.25× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,563.0 | 2,020.0 | 3.25× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,938.0 | 1,212.0 | 3.25× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,938.5 | 1,212.0 | 3.25× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,476.0 | 1,377.0 | 3.25× faster |
| Array protocol: repr | 1,024 int64 elements | 16,668.3 | 5,106.7 | 3.26× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,635.0 | 1,111.0 | 3.27× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,011.6 | 614.8 | 3.27× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,288.6 | 393.5 | 3.27× faster |
| Arguments: searchsorted right | 8 elements | 667.3 | 203.7 | 3.28× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 1,869.0 | 570.5 | 3.28× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,322.0 | 707.0 | 3.28× faster |
| Output reuse: argmax | 8 × 3, float64 | 703.0 | 214.0 | 3.29× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,967.0 | 2,120.5 | 3.29× faster |
| Arguments: searchsorted right | 512 elements | 703.0 | 213.9 | 3.29× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 494.0 | 149.9 | 3.30× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,333.0 | 1,009.5 | 3.30× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,559.1 | 472.2 | 3.30× faster |
| 2D vector addition | indexed row, tuple as right operand | 494.1 | 149.6 | 3.30× faster |
| integer mod | 1,024 elements, int64 | 1,501.7 | 454.4 | 3.30× faster |
| Array method: prod | 1,024 elements | 1,446.0 | 436.9 | 3.31× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,725.0 | 2,323.0 | 3.33× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,465.5 | 440.1 | 3.33× faster |
| Output reuse: argmin | 8 × 3, float64 | 713.2 | 214.0 | 3.33× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,029.0 | 908.0 | 3.34× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,790.2 | 536.1 | 3.34× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,392.5 | 1,313.0 | 3.35× faster |
| squared distance | 1,024 elements | 1,117.8 | 334.0 | 3.35× faster |
| ix  | 1,024 elements | 1,603.9 | 478.4 | 3.35× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 498.6 | 148.7 | 3.35× faster |
| 2D vector addition | indexed row, tuple as left operand | 520.7 | 155.2 | 3.36× faster |
| cumprod | 1,024 elements | 3,761.2 | 1,121.0 | 3.36× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 500.0 | 148.7 | 3.36× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,736.0 | 1,111.0 | 3.36× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 498.3 | 147.8 | 3.37× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,656.0 | 787.0 | 3.37× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 507.8 | 150.2 | 3.38× faster |
| isneginf | 1,024 elements | 1,068.8 | 316.0 | 3.38× faster |
| diff | 3 elements | 1,341.4 | 396.5 | 3.38× faster |
| frombuffer.offset | 3 elements | 388.5 | 114.7 | 3.39× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 14,389.5 | 4,241.0 | 3.39× faster |
| Output reuse: mean | 512 × 3, float64 | 6,031.8 | 1,773.6 | 3.40× faster |
| Array method: any | 1,024 elements | 814.2 | 239.1 | 3.41× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 13,919.0 | 4,082.0 | 3.41× faster |
| 3D vector addition | indexed row, tuple as right operand | 516.5 | 151.3 | 3.41× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,140.0 | 1,212.0 | 3.42× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,486.7 | 1,604.8 | 3.42× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 512.8 | 149.9 | 3.42× faster |
| fliplr | 1,024 elements | 275.7 | 80.5 | 3.42× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,737.5 | 1,382.0 | 3.43× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 513.6 | 149.7 | 3.43× faster |
| take | 3 elements | 630.2 | 183.6 | 3.43× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 522.2 | 152.0 | 3.44× faster |
| diff | 1,024 elements | 1,527.5 | 444.4 | 3.44× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 515.2 | 149.8 | 3.44× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,297.5 | 4,443.0 | 3.44× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,544.0 | 1,313.0 | 3.46× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,672.2 | 482.0 | 3.47× faster |
| zeros like: dtype=float | 8 elements | 718.0 | 206.5 | 3.48× faster |
| integer operator.matmul | 3 elements, int64 | 433.9 | 124.6 | 3.48× faster |
| log10 | 1,024 elements | 5,122.6 | 1,469.9 | 3.48× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,510.0 | 432.8 | 3.49× faster |
| Arguments: std ddof | 512 × 3, float64 | 14,575.1 | 4,177.4 | 3.49× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,534.0 | 1,010.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,534.0 | 1,010.0 | 3.50× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,534.0 | 1,010.0 | 3.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,241.0 | 1,212.0 | 3.50× faster |
| ix  | 3 elements | 1,604.4 | 457.5 | 3.51× faster |
| Output reuse: std | 512 × 3, float64 | 15,023.4 | 4,281.2 | 3.51× faster |
| Arguments: std dtype | 512 × 3, float64 | 14,707.6 | 4,182.5 | 3.52× faster |
| where | 3 elements | 457.4 | 129.9 | 3.52× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,614.9 | 458.5 | 3.52× faster |
| intp | scalar 1,024 | 221.3 | 62.7 | 3.53× faster |
| meshgrid | two 32-element vectors | 7,425.1 | 2,103.2 | 3.53× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,214.0 | 1,475.5 | 3.53× faster |
| Output reuse: argmax | 512 × 3, float64 | 1,874.7 | 530.0 | 3.54× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,644.5 | 1,313.0 | 3.54× faster |
| broadcast shapes | 1,024 elements | 844.0 | 238.5 | 3.54× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,836.0 | 1,082.0 | 3.55× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 11,164.0 | 3,148.0 | 3.55× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,232.9 | 346.4 | 3.56× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,607.0 | 1,574.0 | 3.56× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,893.6 | 531.2 | 3.56× faster |
| integer true divide | 3 elements, int64 | 446.7 | 125.3 | 3.57× faster |
| Arguments: std correction | 512 × 3, float64 | 14,758.4 | 4,136.7 | 3.57× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 5,048.0 | 1,414.0 | 3.57× faster |
| integer divide | 3 elements, int64 | 489.1 | 136.8 | 3.58× faster |
| mod | 1,024 elements | 4,304.5 | 1,203.3 | 3.58× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,114.9 | 590.2 | 3.58× faster |
| Arguments: ones like shape | 8 × 3, float64 | 876.2 | 244.5 | 3.58× faster |
| rollaxis | 1 × 3 | 493.4 | 137.6 | 3.59× faster |
| moveaxis | 16 × 64 | 1,921.4 | 535.1 | 3.59× faster |
| nonzero | 1,024 elements | 2,048.6 | 570.0 | 3.59× faster |
| linalg.norm | 1,024 elements | 1,068.8 | 297.3 | 3.60× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 733.6 | 203.8 | 3.60× faster |
| Arguments: full like shape | 8 × 3, float64 | 917.0 | 254.7 | 3.60× faster |
| remainder | 1,024 elements | 4,292.3 | 1,190.2 | 3.61× faster |
| 2D vector subtraction | existing row, tuple as left operand | 412.3 | 114.2 | 3.61× faster |
| linspace: dtype=bool | 512 samples | 3,555.9 | 983.6 | 3.62× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,495.2 | 413.1 | 3.62× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 510.5 | 141.0 | 3.62× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 536.0 | 147.9 | 3.62× faster |
| ones like | 1,024 elements | 900.1 | 248.2 | 3.63× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,039.0 | 1,111.0 | 3.64× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,935.0 | 1,082.0 | 3.64× faster |
| Array method: sum | 3 elements | 356.8 | 98.0 | 3.64× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,525.3 | 967.9 | 3.64× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 412.9 | 113.3 | 3.64× faster |
| radians | 1,024 elements | 1,057.0 | 289.8 | 3.65× faster |
| Output reuse: radians | 512 × 3, float64 | 1,487.5 | 407.7 | 3.65× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,119.8 | 580.4 | 3.65× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,796.0 | 1,313.0 | 3.65× faster |
| deg2rad | 1,024 elements | 1,057.7 | 289.0 | 3.66× faster |
| flatnonzero | 3 elements | 733.7 | 200.4 | 3.66× faster |
| moveaxis | 1 × 3 | 1,971.4 | 538.2 | 3.66× faster |
| Output reuse: round | 512 × 3, float64 | 1,008.7 | 275.2 | 3.67× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,232.8 | 336.3 | 3.67× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,485.4 | 403.3 | 3.68× faster |
| 2D vector addition | existing row, tuple as left operand | 410.3 | 111.4 | 3.68× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,978.5 | 808.0 | 3.69× faster |
| fromiter | 1,024 elements | 13,250.8 | 3,586.4 | 3.69× faster |
| 3D vector addition | indexed row, tuple as left operand | 568.2 | 153.1 | 3.71× faster |
| zeros like: dtype=bool | 8 elements | 698.4 | 186.9 | 3.74× faster |
| argmax | 1,024 elements | 1,042.2 | 278.9 | 3.74× faster |
| rad2deg | 1,024 elements | 1,046.6 | 279.8 | 3.74× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 412.7 | 110.2 | 3.75× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 427.8 | 114.1 | 3.75× faster |
| degrees | 1,024 elements | 1,056.5 | 281.6 | 3.75× faster |
| where | 1,024 elements | 1,037.4 | 275.8 | 3.76× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,497.7 | 397.5 | 3.77× faster |
| zeros like: dtype=int | 512 elements | 855.8 | 226.3 | 3.78× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,585.6 | 1,997.0 | 3.80× faster |
| linspace: retstep=True | 512 samples | 2,729.7 | 718.1 | 3.80× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,096.5 | 1,865.3 | 3.80× faster |
| hstack | 1,024 elements | 1,290.9 | 339.3 | 3.80× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,241.0 | 1,111.0 | 3.82× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,241.0 | 1,111.0 | 3.82× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,241.5 | 1,111.0 | 3.82× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,241.0 | 1,110.0 | 3.82× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,484.0 | 909.0 | 3.83× faster |
| 3D vector subtraction | existing row, tuple as left operand | 434.1 | 112.5 | 3.86× faster |
| bincount | 1,024 elements | 1,142.6 | 295.7 | 3.86× faster |
| expand dims | 1,024 elements | 1,130.4 | 292.5 | 3.86× faster |
| integer operator.true divide | 3 elements, int64 | 505.5 | 130.8 | 3.86× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 435.3 | 112.5 | 3.87× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,695.5 | 1,212.0 | 3.87× faster |
| 3D vector addition | existing row, tuple as left operand | 434.5 | 112.1 | 3.88× faster |
| identity | 2 × 2 | 1,002.0 | 258.4 | 3.88× faster |
| 2D vector addition | existing row, tuple as right operand | 442.8 | 114.0 | 3.88× faster |
| broadcast to | 3 elements | 1,517.3 | 390.4 | 3.89× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,534.0 | 909.0 | 3.89× faster |
| interp | 3 elements | 476.2 | 122.4 | 3.89× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,836.5 | 984.0 | 3.90× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 10,378.0 | 2,656.0 | 3.91× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,175.9 | 1,324.5 | 3.91× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 8,459.0 | 2,164.0 | 3.91× faster |
| Array method: all | 3 elements | 579.1 | 147.2 | 3.93× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,979.0 | 757.0 | 3.94× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,283.8 | 326.2 | 3.94× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 449.8 | 114.0 | 3.95× faster |
| ravel multi index | 3 elements | 599.6 | 150.9 | 3.97× faster |
| 2D vector cross product | pre-existing rows | 303.8 | 76.4 | 3.98× faster |
| flatnonzero | 1,024 elements | 2,492.7 | 625.6 | 3.98× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,250.5 | 1,312.5 | 4.00× faster |
| matmul | 1,024 elements | 851.0 | 212.1 | 4.01× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,129.5 | 530.0 | 4.02× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,557.5 | 1,378.0 | 4.03× faster |
| 3D vector addition | existing row, tuple as right operand | 457.1 | 113.2 | 4.04× faster |
| linspace: dtype=int64 | 512 samples | 3,742.8 | 924.7 | 4.05× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,089.5 | 1,010.0 | 4.05× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,090.0 | 1,010.0 | 4.05× faster |
| around | 1,024 elements | 860.1 | 211.1 | 4.07× faster |
| Array protocol: reversed | 1,024 int64 elements | 20,666.6 | 5,066.0 | 4.08× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,818.2 | 688.6 | 4.09× faster |
| expand dims | 3 elements | 1,139.6 | 277.8 | 4.10× faster |
| Arguments: fromiter count | 512 Python integers | 7,111.8 | 1,732.1 | 4.11× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 10,919.0 | 2,656.0 | 4.11× faster |
| Output reuse: round | 8 × 3, float64 | 672.5 | 163.0 | 4.13× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,668.0 | 886.5 | 4.14× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 28,275.5 | 6,816.7 | 4.15× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,314.4 | 315.9 | 4.16× faster |
| 2D vector subtraction | existing row, tuple as right operand | 468.1 | 112.5 | 4.16× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 8,213.5 | 1,967.0 | 4.18× faster |
| interp | 1,024 elements | 2,994.4 | 716.9 | 4.18× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,301.8 | 550.9 | 4.18× faster |
| Arguments: var ddof | 512 × 3, float64 | 14,157.3 | 3,382.7 | 4.19× faster |
| rollaxis | 16 × 64 | 490.8 | 117.2 | 4.19× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,937.9 | 462.4 | 4.19× faster |
| array split | 1,024 elements | 4,196.1 | 1,000.0 | 4.20× faster |
| broadcast to | 1,024 elements | 1,525.4 | 362.9 | 4.20× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,329.6 | 315.8 | 4.21× faster |
| isposinf | 1,024 elements | 1,337.4 | 315.0 | 4.25× faster |
| Arguments: var dtype | 512 × 3, float64 | 14,070.8 | 3,306.3 | 4.26× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,780.4 | 418.1 | 4.26× faster |
| unique with inverse indices | 512 elements, int64, reversed | 9,896.0 | 2,322.0 | 4.26× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,081.2 | 1,660.8 | 4.26× faster |
| ptp | 1,024 elements | 1,456.1 | 341.5 | 4.26× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,693.5 | 866.0 | 4.27× faster |
| broadcast shapes | 3 elements | 886.3 | 207.4 | 4.27× faster |
| linspace: endpoint=False | 512 samples | 2,823.1 | 659.1 | 4.28× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,951.0 | 688.0 | 4.29× faster |
| Array protocol: iter | 1,024 int64 elements | 20,875.9 | 4,862.6 | 4.29× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,860.1 | 1,131.5 | 4.30× faster |
| full | 3 elements | 427.6 | 99.4 | 4.30× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 28,442.7 | 6,600.4 | 4.31× faster |
| unique: return index | 512 elements | 8,739.9 | 2,026.4 | 4.31× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,890.6 | 1,131.4 | 4.32× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,557.0 | 590.5 | 4.33× faster |
| zeros like: dtype=int | 8 elements | 767.2 | 177.1 | 4.33× faster |
| operator.matmul | 3 elements | 381.4 | 87.7 | 4.35× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,079.5 | 707.0 | 4.36× faster |
| meshgrid | two 3-element vectors | 6,717.4 | 1,541.8 | 4.36× faster |
| 3D vector subtraction | existing row, tuple as right operand | 487.5 | 111.5 | 4.37× faster |
| cumsum | 1,024 elements | 3,860.2 | 881.7 | 4.38× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 25,634.4 | 5,852.8 | 4.38× faster |
| full like | 3 elements | 548.9 | 124.9 | 4.39× faster |
| dot | 1,024 elements | 676.6 | 153.0 | 4.42× faster |
| interp.unordered | 3 elements | 474.2 | 107.1 | 4.43× faster |
| array split | 3 elements | 3,599.3 | 810.4 | 4.44× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,948.0 | 1,111.0 | 4.45× faster |
| round | 1,024 elements | 818.2 | 183.3 | 4.46× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,150.4 | 1,151.4 | 4.47× faster |
| clip | 1,024 elements | 1,570.4 | 350.0 | 4.49× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,282.9 | 1,171.7 | 4.51× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,687.0 | 373.8 | 4.51× faster |
| vecdot | 1,024 elements | 739.3 | 163.7 | 4.52× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,210.7 | 2,038.7 | 4.52× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,449.3 | 541.0 | 4.53× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,044.4 | 668.8 | 4.55× faster |
| zeros like: dtype=bool | 512 elements | 850.9 | 186.9 | 4.55× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,140.0 | 909.0 | 4.55× faster |
| split | 1,024 elements | 4,724.6 | 1,032.6 | 4.58× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 26,504.9 | 5,788.9 | 4.58× faster |
| Output reuse: amax | 512 × 3, float64 | 8,145.9 | 1,773.6 | 4.59× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 506.8 | 110.1 | 4.60× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,513.0 | 1,413.5 | 4.61× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 10,033.0 | 2,164.0 | 4.64× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,564.0 | 1,413.5 | 4.64× faster |
| Arguments: var correction | 512 × 3, float64 | 14,050.4 | 3,016.0 | 4.66× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,754.0 | 591.0 | 4.66× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,613.5 | 1,414.0 | 4.68× faster |
| Output reuse: var | 512 × 3, float64 | 14,539.5 | 3,093.7 | 4.70× faster |
| 3D vector dot product | pre-existing rows | 338.4 | 71.9 | 4.71× faster |
| squared length | 1,024 elements | 698.4 | 148.0 | 4.72× faster |
| repeat | 3 elements | 612.1 | 129.5 | 4.73× faster |
| dot | 3 elements | 330.4 | 69.7 | 4.74× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,653.5 | 2,221.0 | 4.80× faster |
| inner | 1,024 elements | 766.8 | 159.6 | 4.80× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,324.6 | 275.2 | 4.81× faster |
| distance | 1,024 elements | 1,720.3 | 357.0 | 4.82× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,493.2 | 932.3 | 4.82× faster |
| operator.matmul | 1,024 elements | 758.2 | 157.0 | 4.83× faster |
| Output reuse: logical xor | 8 × 3, float64 | 886.4 | 183.4 | 4.83× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 6,704.3 | 1,385.7 | 4.84× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,793.8 | 988.3 | 4.85× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,732.1 | 356.7 | 4.86× faster |
| prod | 1,024 elements | 1,903.6 | 389.9 | 4.88× faster |
| array | 1,024 elements | 17,695.6 | 3,617.0 | 4.89× faster |
| Output reuse: prod | 512 × 3, float64 | 4,243.6 | 866.4 | 4.90× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 544.6 | 111.1 | 4.90× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,957.0 | 1,211.0 | 4.92× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,958.0 | 1,211.0 | 4.92× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,659.2 | 540.0 | 4.92× faster |
| split | 3 elements | 4,174.7 | 838.9 | 4.98× faster |
| Output reuse: logical and | 8 × 3, float64 | 917.0 | 183.4 | 5.00× faster |
| Output reuse: logical or | 8 × 3, float64 | 866.1 | 173.2 | 5.00× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,686.2 | 336.2 | 5.02× faster |
| Array method: mean | 1,024 elements | 1,493.4 | 297.2 | 5.02× faster |
| argwhere | 1,024 elements | 3,217.9 | 640.3 | 5.03× faster |
| Output reuse: stack | 512 × 3, float64 | 4,890.6 | 968.3 | 5.05× faster |
| argmin | 1,024 elements | 963.6 | 190.7 | 5.05× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,651.0 | 521.3 | 5.09× faster |
| Output reuse: take | 8 × 3, float64 | 988.3 | 193.5 | 5.11× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,752.5 | 341.4 | 5.13× faster |
| amax | 1,024 elements | 954.6 | 185.7 | 5.14× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,271.0 | 1,414.0 | 5.14× faster |
| amin | 1,024 elements | 979.5 | 189.8 | 5.16× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,263.4 | 244.5 | 5.17× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,321.0 | 1,414.0 | 5.18× faster |
| Output reuse: isneginf | 8 × 3, float64 | 794.7 | 152.8 | 5.20× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,252.6 | 432.8 | 5.20× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,615.6 | 886.5 | 5.21× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,311.5 | 1,211.0 | 5.21× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,361.0 | 1,211.5 | 5.25× faster |
| squared length | 3 elements | 343.5 | 65.3 | 5.26× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 9,836.0 | 1,869.0 | 5.26× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,282.1 | 432.8 | 5.27× faster |
| hstack | 3 elements | 875.1 | 165.6 | 5.28× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,412.0 | 1,212.0 | 5.29× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,042.7 | 196.7 | 5.30× faster |
| Arguments: index memoryview | 8 × 3, float64 | 947.5 | 178.4 | 5.31× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,895.1 | 356.8 | 5.31× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 591.8 | 111.4 | 5.31× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 9,935.0 | 1,869.0 | 5.32× faster |
| Output reuse: sum | 8 × 3, float64 | 1,197.2 | 224.2 | 5.34× faster |
| Array method: mean | 3 elements | 1,351.1 | 252.4 | 5.35× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,573.0 | 1,413.0 | 5.36× faster |
| around | 3 elements | 660.8 | 122.4 | 5.40× faster |
| random.uniform | 3 elements | 992.2 | 183.6 | 5.40× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,818.8 | 336.3 | 5.41× faster |
| Output reuse: take | 512 × 3, float64 | 2,149.8 | 397.5 | 5.41× faster |
| zeros like: dtype=float | 512 elements | 1,013.2 | 186.9 | 5.42× faster |
| 2D vector dot product | pre-existing rows | 384.6 | 70.9 | 5.42× faster |
| linalg.det | 32 × 32 | 5,680.3 | 1,032.9 | 5.50× faster |
| Output reuse: any | 8 × 3, float64 | 1,181.9 | 214.0 | 5.52× faster |
| determinant | 32 × 32 | 5,681.5 | 1,027.3 | 5.53× faster |
| 3D vector squared length | pre-existing rows | 367.1 | 66.3 | 5.54× faster |
| Output reuse: amin | 8 × 3, float64 | 1,243.1 | 224.1 | 5.55× faster |
| Arguments: unique options | 512 elements | 14,289.8 | 2,537.0 | 5.63× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,260.5 | 1,111.0 | 5.64× faster |
| inner | 3 elements | 451.7 | 80.0 | 5.65× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 58,381.0 | 10,328.0 | 5.65× faster |
| std | 1,024 elements | 5,551.9 | 977.4 | 5.68× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,705.1 | 472.2 | 5.73× faster |
| diagflat | 32 elements | 2,444.9 | 426.6 | 5.73× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,986.8 | 346.6 | 5.73× faster |
| argmin | 3 elements | 725.5 | 126.5 | 5.74× faster |
| argmax | 3 elements | 731.6 | 127.5 | 5.74× faster |
| unique: return index, return counts, return inverse | 512 elements | 16,722.3 | 2,906.8 | 5.75× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,856.5 | 1,009.0 | 5.80× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,664.4 | 458.5 | 5.81× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,086.9 | 186.9 | 5.82× faster |
| Output reuse: prod | 8 × 3, float64 | 1,304.2 | 224.1 | 5.82× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,911.0 | 835.8 | 5.88× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,866.0 | 1,161.0 | 5.91× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,867.0 | 1,161.0 | 5.91× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,170.0 | 1,212.0 | 5.92× faster |
| unique: return index | 8 elements | 2,803.4 | 472.2 | 5.94× faster |
| linspace: dtype=int64 | 8 samples | 3,113.4 | 521.4 | 5.97× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,156.4 | 193.6 | 5.97× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,665.0 | 1,110.0 | 6.00× faster |
| linspace: dtype=bool | 8 samples | 2,852.6 | 472.2 | 6.04× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,665.9 | 275.1 | 6.06× faster |
| Array protocol: contains | 1,024 int64 elements | 1,105.9 | 182.4 | 6.06× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,609.9 | 265.1 | 6.07× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,231.1 | 1,518.8 | 6.08× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,887.6 | 1,121.3 | 6.14× faster |
| Output reuse: amax | 8 × 3, float64 | 1,451.9 | 234.4 | 6.19× faster |
| linspace: dtype=float64 | 8 samples | 2,867.4 | 462.4 | 6.20× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,503.5 | 403.3 | 6.21× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,655.0 | 909.0 | 6.22× faster |
| 2D vector squared length | pre-existing rows | 407.1 | 65.4 | 6.22× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,641.1 | 423.0 | 6.24× faster |
| outer | 3 elements | 1,088.1 | 173.8 | 6.26× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,293.5 | 206.6 | 6.26× faster |
| unique with inverse indices | 512 elements, float64, reversed | 10,754.0 | 1,717.0 | 6.26× faster |
| isclose | 1,024 elements | 9,661.4 | 1,538.2 | 6.28× faster |
| Output reuse: all | 8 × 3, float64 | 1,355.1 | 214.0 | 6.33× faster |
| Output reuse: isposinf | 8 × 3, float64 | 967.9 | 152.8 | 6.33× faster |
| ones | 3 elements | 549.9 | 86.8 | 6.34× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,759.2 | 432.8 | 6.38× faster |
| tile | 1,024 elements | 2,093.7 | 328.2 | 6.38× faster |
| zeros like | 1,024 elements | 838.4 | 130.8 | 6.41× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,857.0 | 909.0 | 6.44× faster |
| diagflat | 3 elements | 2,217.0 | 344.0 | 6.44× faster |
| searchsorted | 3 elements | 608.8 | 94.3 | 6.46× faster |
| sum | 1,024 elements | 1,075.9 | 166.4 | 6.47× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 9,448.1 | 1,455.8 | 6.49× faster |
| ravel multi index | 1,024 elements | 3,674.1 | 561.9 | 6.54× faster |
| Output reuse: amin | 512 × 3, float64 | 8,242.7 | 1,258.9 | 6.55× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,614.0 | 1,010.0 | 6.55× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,613.5 | 1,009.0 | 6.55× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 9,772.7 | 1,485.4 | 6.58× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 9,556.4 | 1,436.2 | 6.65× faster |
| ones like | 3 elements | 689.6 | 103.5 | 6.66× faster |
| cumsum | 3 elements | 959.2 | 142.7 | 6.72× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 10,905.5 | 1,616.0 | 6.75× faster |
| zeros like | 3 elements | 633.4 | 93.7 | 6.76× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,192.0 | 472.1 | 6.76× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,594.5 | 234.3 | 6.81× faster |
| linspace: endpoint=False | 8 samples | 2,119.8 | 309.9 | 6.84× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,278.8 | 186.9 | 6.84× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,554.0 | 808.0 | 6.87× faster |
| argsort | 3 elements, non-monotonic | 790.3 | 114.7 | 6.89× faster |
| round | 3 elements | 646.1 | 93.6 | 6.90× faster |
| linspace | 1,024 elements | 2,940.1 | 418.5 | 7.03× faster |
| prod | 3 elements | 922.0 | 130.5 | 7.07× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,463.0 | 909.0 | 7.11× faster |
| Arguments: interp period | 8 elements | 5,216.7 | 733.6 | 7.11× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,756.0 | 808.0 | 7.12× faster |
| stack | 3 elements | 2,886.4 | 403.3 | 7.16× faster |
| ptp | 3 elements | 1,257.9 | 174.8 | 7.20× faster |
| any | 3 elements | 1,083.0 | 148.3 | 7.30× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,788.1 | 244.5 | 7.31× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,400.4 | 2,088.7 | 7.37× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,691.4 | 224.1 | 7.55× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,701.5 | 224.1 | 7.59× faster |
| allclose | 1,024 elements | 10,905.4 | 1,435.8 | 7.60× faster |
| squared distance | 3 elements | 518.4 | 68.1 | 7.61× faster |
| linspace: retstep=True | 8 samples | 2,626.4 | 344.3 | 7.63× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,598.4 | 3,472.3 | 7.66× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 26,849.2 | 3,467.4 | 7.74× faster |
| isposinf | 3 elements | 963.8 | 123.3 | 7.82× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,436.6 | 183.4 | 7.83× faster |
| mean | 1,024 elements | 1,753.2 | 223.7 | 7.84× faster |
| isneginf | 3 elements | 835.9 | 106.5 | 7.85× faster |
| indices | 2 × 2 | 1,567.3 | 197.8 | 7.92× faster |
| cumprod | 3 elements | 879.5 | 110.8 | 7.94× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,463.0 | 808.0 | 8.00× faster |
| 2D vector squared distance | pre-existing rows | 588.5 | 73.0 | 8.06× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 12,728.7 | 1,564.0 | 8.14× faster |
| interp.unordered | 1,024 elements | 36,907.8 | 4,522.5 | 8.16× faster |
| 3D vector squared distance | pre-existing rows | 594.0 | 72.7 | 8.17× faster |
| nansum | 1,024 elements, finite/NaN | 4,092.6 | 498.5 | 8.21× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,267.4 | 275.4 | 8.23× faster |
| amax | 3 elements | 878.5 | 105.9 | 8.30× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,292.0 | 275.5 | 8.32× faster |
| interp.periodic | 3 elements | 4,940.6 | 592.5 | 8.34× faster |
| any | 1,024 elements | 1,283.3 | 151.9 | 8.45× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,600.0 | 3,024.7 | 8.46× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 26,745.9 | 3,152.6 | 8.48× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,009.8 | 2,941.1 | 8.50× faster |
| amin | 3 elements | 875.1 | 102.4 | 8.55× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 24,975.3 | 2,921.5 | 8.55× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 24,999.8 | 2,901.8 | 8.62× faster |
| sum | 3 elements | 900.8 | 103.7 | 8.69× faster |
| clip | 3 elements | 1,250.2 | 141.3 | 8.85× faster |
| 3D vector length (norm) | pre-existing rows | 730.2 | 82.0 | 8.90× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,677.1 | 2,951.0 | 9.04× faster |
| Output reuse: mean | 8 × 3, float64 | 2,134.5 | 234.3 | 9.11× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,864.4 | 855.8 | 9.19× faster |
| fabs | 1,024 elements | 1,842.4 | 199.8 | 9.22× faster |
| 2D vector length (norm) | pre-existing rows | 728.9 | 77.4 | 9.42× faster |
| distance | 3 elements | 981.4 | 104.1 | 9.43× faster |
| linalg.norm | 3 elements | 717.2 | 75.5 | 9.50× faster |
| cross | 1,024 × 3 | 15,474.9 | 1,616.2 | 9.57× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,603.3 | 167.3 | 9.58× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,905.3 | 198.8 | 9.58× faster |
| roll | 1,024 elements | 4,227.2 | 435.8 | 9.70× faster |
| 2D vector distance | pre-existing rows | 997.9 | 102.4 | 9.75× faster |
| all | 3 elements | 1,081.4 | 108.7 | 9.95× faster |
| Output reuse: any | 512 × 3, float64 | 4,798.9 | 479.1 | 10.02× faster |
| mean | 3 elements | 1,606.0 | 158.5 | 10.13× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,689.8 | 265.0 | 10.15× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 17,160.4 | 1,653.0 | 10.38× faster |
| 3D vector distance | pre-existing rows | 1,079.2 | 102.2 | 10.56× faster |
| nansum | 3 elements, finite/NaN | 2,205.3 | 208.4 | 10.58× faster |
| linspace: array endpoints, axis=1 | 512 samples | 11,710.5 | 1,101.7 | 10.63× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,996.8 | 186.9 | 10.68× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 54,397.0 | 5,017.0 | 10.84× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,460.6 | 224.2 | 10.98× faster |
| Output reuse: var | 8 × 3, float64 | 4,605.3 | 417.7 | 11.03× faster |
| Output reuse: std | 8 × 3, float64 | 4,946.7 | 438.1 | 11.29× faster |
| sort | 1,024 elements, non-monotonic, repeated | 16,290.6 | 1,439.3 | 11.32× faster |
| determinant | 3 × 3 | 1,391.2 | 119.6 | 11.63× faster |
| linalg.det | 3 × 3 | 1,409.9 | 121.1 | 11.64× faster |
| unique: return counts | 8 elements | 5,056.0 | 432.8 | 11.68× faster |
| random.randint | 3 elements | 2,446.3 | 206.0 | 11.88× faster |
| Arguments: unique equal nan | 8 elements | 4,360.8 | 366.8 | 11.89× faster |
| normalize | 3 elements | 1,072.7 | 89.5 | 11.99× faster |
| linspace | 3 elements | 2,300.4 | 190.7 | 12.06× faster |
| Output reuse: all | 512 × 3, float64 | 5,456.1 | 448.5 | 12.17× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,367.6 | 600.0 | 12.28× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 27,291.8 | 2,164.1 | 12.61× faster |
| 2D vector normalization | pre-existing rows | 1,160.6 | 91.7 | 12.66× faster |
| 3D vector normalization | pre-existing rows | 1,152.5 | 90.9 | 12.68× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,124.6 | 2,124.7 | 12.77× faster |
| argwhere | 3 elements | 1,478.3 | 112.0 | 13.20× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 28,201.7 | 2,134.5 | 13.21× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,695.6 | 649.2 | 13.39× faster |
| Arguments: var ddof | 8 × 3, float64 | 4,890.6 | 361.7 | 13.52× faster |
| Arguments: var correction | 8 × 3, float64 | 4,707.3 | 346.4 | 13.59× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 29,746.1 | 2,164.1 | 13.75× faster |
| nanmax | 3 elements, finite/NaN | 1,589.2 | 114.7 | 13.86× faster |
| roll | 3 elements | 3,902.5 | 280.3 | 13.92× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 30,316.6 | 2,134.5 | 14.20× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,089.3 | 356.6 | 14.27× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,172.9 | 499.3 | 14.37× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,198.4 | 1,859.1 | 14.63× faster |
| tile | 3 elements | 1,870.0 | 126.4 | 14.79× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 26,760.7 | 1,800.2 | 14.87× faster |
| Arguments: unique options | 8 elements | 8,044.0 | 540.0 | 14.90× faster |
| Array protocol: contains | 3 int64 elements | 942.1 | 62.3 | 15.12× faster |
| Arguments: std dtype | 8 × 3, float64 | 4,951.7 | 326.0 | 15.19× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,159.1 | 1,770.6 | 15.34× faster |
| sum method: out | 512 × 4 × 3, float64 | 24,960.5 | 1,603.3 | 15.57× faster |
| Arguments: var dtype | 8 × 3, float64 | 4,844.7 | 305.7 | 15.85× faster |
| Arguments: std correction | 8 × 3, float64 | 5,333.8 | 336.2 | 15.86× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,177.0 | 1,549.3 | 16.25× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 25,850.7 | 1,564.1 | 16.53× faster |
| nanmin | 3 elements, finite/NaN | 1,605.6 | 96.4 | 16.66× faster |
| unique | 1,024 elements | 7,410.3 | 437.3 | 16.95× faster |
| sum function: out | 512 × 4 × 3, float64 | 25,959.0 | 1,337.8 | 19.40× faster |
| std | 3 elements | 4,824.3 | 225.9 | 21.36× faster |
| Output reuse: ptp | 512 × 3, float64 | 15,706.0 | 733.9 | 21.40× faster |
| unique | 3 elements | 4,470.5 | 207.3 | 21.57× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 17,810.1 | 646.9 | 27.53× faster |
| unique: axis=0, return index | 8 × 2 | 13,299.1 | 482.0 | 27.59× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 20,155.3 | 629.5 | 32.02× faster |
| isclose | 3 elements | 7,951.8 | 242.2 | 32.83× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 142,302.0 | 4,072.4 | 34.94× faster |
| unique: axis=0, return counts | 512 × 2 | 128,427.5 | 3,649.4 | 35.19× faster |
| unique: axis=0, return counts | 8 × 2 | 18,222.4 | 482.0 | 37.81× faster |
| unique: axis=0, return index | 512 × 2 | 132,450.7 | 3,300.2 | 40.13× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 185,237.6 | 4,411.8 | 41.99× faster |
| allclose | 3 elements | 9,082.2 | 134.6 | 67.48× faster |
| 3D vector cross product | pre-existing rows | 10,421.3 | 93.2 | 111.82× faster |
| cross | 3 elements | 10,454.2 | 92.3 | 113.26× faster |
| Array protocol: repr | 3 int64 elements | 12,169.6 | 101.4 | 120.02× faster |
| coplanar | 4 points | 13,700.0 | 56.1 | 244.21× faster |
| coplanar | 1,024 points | 636,793.1 | 878.9 | 724.53× faster |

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

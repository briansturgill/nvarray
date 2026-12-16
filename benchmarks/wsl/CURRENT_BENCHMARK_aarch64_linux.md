# nvarray full benchmark (aarch64, linux)

**2026-12-16 11:27 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1990/1997**
Median nvarray vs NumPy: **2.42× faster** · Average nvarray vs NumPy: **3.92× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| integer operator.less **NumPy wins** | 3 elements, int64 | 226.3 | 550.0 | 2.43× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 58.2 | 61.2 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 57.7 | 59.7 | 1.03× slower |
| asarray **NumPy wins** | 1,024 elements | 58.2 | 59.7 | 1.03× slower |
| asarray **NumPy wins** | 3 elements | 59.2 | 59.7 | 1.01× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 46.5 | 46.7 | 1.00× slower |
| Array protocol: len | 1,024 int64 elements | 46.5 | 46.5 | same speed |
| Array method: tolist | 3 elements | 112.2 | 107.3 | 1.05× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 74,210.8 | 70,626.2 | 1.05× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 63,568.3 | 59,973.2 | 1.06× faster |
| Array method: tobytes | 1,024 elements | 180.7 | 168.9 | 1.07× faster |
| Arguments: array copy | 8 × 3, float64 | 150.3 | 140.4 | 1.07× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.3 | 140.4 | 1.07× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.4 | 140.4 | 1.07× faster |
| Arguments: array copy | 512 × 3, float64 | 150.4 | 140.4 | 1.07× faster |
| Array method: tolist | 1,024 elements | 14,094.1 | 13,020.3 | 1.08× faster |
| Array method: tobytes | 3 elements | 83.3 | 76.3 | 1.09× faster |
| Array method: transpose | 1,024 elements | 155.9 | 142.4 | 1.09× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 62,135.0 | 56,124.4 | 1.11× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,161.1 | 1,033.3 | 1.12× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 887.0 | 788.0 | 1.13× faster |
| Array method: tolist.rows | 3 × 3 float64 | 192.0 | 170.5 | 1.13× faster |
| Array protocol: reversed | 3 int64 elements | 231.8 | 205.6 | 1.13× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,018.7 | 903.4 | 1.13× faster |
| Array method: reshape | 1,024 elements | 143.6 | 126.2 | 1.14× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.4 | 140.3 | 1.14× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.4 | 140.3 | 1.14× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 50,588.0 | 44,072.2 | 1.15× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 12,313.9 | 10,610.5 | 1.16× faster |
| Array method: transpose | 3 elements | 159.4 | 135.9 | 1.17× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,183.0 | 985.0 | 1.20× faster |
| Output reuse: radians | 8 × 3, float64 | 290.7 | 240.6 | 1.21× faster |
| zeros | 1,024 elements | 170.9 | 140.0 | 1.22× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,084.0 | 887.0 | 1.22× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 128.3 | 104.8 | 1.22× faster |
| Array method: ravel | 1,024 elements | 97.5 | 79.0 | 1.23× faster |
| Array method: ravel | 3 elements | 98.0 | 78.5 | 1.25× faster |
| in-place power | 3 elements | 752.0 | 601.0 | 1.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 986.0 | 788.0 | 1.25× faster |
| Output reuse: sqrt | 512 × 3, float64 | 701.8 | 551.3 | 1.27× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 887.5 | 690.0 | 1.29× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 889.0 | 691.0 | 1.29× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 889.0 | 691.0 | 1.29× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 888.0 | 690.0 | 1.29× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,281.5 | 986.0 | 1.30× faster |
| Array method: reshape | 3 elements | 143.1 | 110.1 | 1.30× faster |
| Output reuse: degrees | 8 × 3, float64 | 290.7 | 220.5 | 1.32× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 12,086.8 | 9,124.3 | 1.32× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,185.0 | 889.0 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 790.0 | 592.5 | 1.33× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,185.0 | 888.5 | 1.33× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,185.0 | 888.5 | 1.33× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,183.0 | 887.0 | 1.33× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 986.0 | 739.0 | 1.33× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 790.0 | 592.0 | 1.33× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,185.0 | 888.0 | 1.33× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,185.0 | 888.0 | 1.33× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,185.0 | 888.0 | 1.33× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,185.0 | 888.0 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 790.0 | 592.0 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 790.0 | 592.0 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 790.0 | 592.0 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 790.0 | 592.0 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 790.0 | 592.0 | 1.33× faster |
| nvarray | 3 elements | 109.7 | 82.0 | 1.34× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 12,086.8 | 8,956.4 | 1.35× faster |
| equal | 1,024 elements | 346.4 | 255.2 | 1.36× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,481.0 | 1,086.0 | 1.36× faster |
| empty | 1,024 elements | 128.9 | 94.5 | 1.36× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,086.0 | 790.0 | 1.37× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,085.0 | 789.0 | 1.38× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,085.0 | 789.0 | 1.38× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,084.0 | 788.0 | 1.38× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,084.0 | 788.0 | 1.38× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,084.0 | 788.0 | 1.38× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,084.0 | 788.0 | 1.38× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,087.0 | 790.0 | 1.38× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,084.5 | 788.0 | 1.38× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,085.0 | 788.0 | 1.38× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,085.0 | 788.0 | 1.38× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,085.0 | 788.0 | 1.38× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,234.0 | 888.0 | 1.39× faster |
| nvarray | 1,024 elements | 172.1 | 123.2 | 1.40× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,383.0 | 988.0 | 1.40× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 421.1 | 300.7 | 1.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,035.0 | 739.0 | 1.40× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,380.0 | 985.0 | 1.40× faster |
| Output reuse: arctan | 8 × 3, float64 | 340.9 | 240.6 | 1.42× faster |
| empty | 3 elements | 107.2 | 75.1 | 1.43× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 985.0 | 690.0 | 1.43× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,478.0 | 1,035.0 | 1.43× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 985.5 | 690.0 | 1.43× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 985.5 | 690.0 | 1.43× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,478.5 | 1,035.0 | 1.43× faster |
| Output reuse: isfinite | 512 × 3, float64 | 401.0 | 280.7 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 986.0 | 690.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 986.0 | 690.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 986.0 | 690.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 986.0 | 690.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 986.0 | 690.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 986.0 | 690.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 986.0 | 690.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 986.0 | 690.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 986.0 | 690.0 | 1.43× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 986.0 | 690.0 | 1.43× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 986.0 | 690.0 | 1.43× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 988.0 | 691.0 | 1.43× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,133.5 | 789.0 | 1.44× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,134.0 | 788.0 | 1.44× faster |
| Output reuse: log1p | 8 × 3, float64 | 360.9 | 250.6 | 1.44× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,281.5 | 887.0 | 1.44× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,282.0 | 887.0 | 1.45× faster |
| random.seed | seed value | 1,179.4 | 813.3 | 1.45× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,580.0 | 1,086.0 | 1.45× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,084.0 | 739.5 | 1.47× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,084.0 | 739.0 | 1.47× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,084.0 | 739.0 | 1.47× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,084.0 | 739.0 | 1.47× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,084.5 | 739.0 | 1.47× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,085.0 | 739.0 | 1.47× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,085.0 | 739.0 | 1.47× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 531.3 | 360.9 | 1.47× faster |
| Output reuse: sqrt | 8 × 3, float64 | 280.7 | 190.5 | 1.47× faster |
| Output reuse: sign | 8 × 3, float64 | 280.7 | 190.5 | 1.47× faster |
| Output reuse: square | 8 × 3, float64 | 280.7 | 190.5 | 1.47× faster |
| sqrt | 1,024 elements | 492.5 | 334.2 | 1.47× faster |
| multiply | 1,024 elements | 384.2 | 256.8 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 888.5 | 593.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 888.5 | 593.0 | 1.50× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,182.5 | 789.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 888.9 | 593.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 889.0 | 593.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 889.0 | 593.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 889.0 | 593.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 889.0 | 593.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 889.0 | 593.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 889.0 | 593.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 889.0 | 593.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 889.0 | 593.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,183.0 | 789.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,183.0 | 789.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,183.0 | 789.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,183.0 | 789.0 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,183.0 | 789.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,185.0 | 790.1 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,185.0 | 790.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,185.0 | 790.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,185.0 | 790.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,185.0 | 790.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,185.0 | 790.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,185.0 | 790.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,185.0 | 790.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,185.0 | 790.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,185.0 | 790.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,185.0 | 790.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,185.0 | 790.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,185.0 | 790.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,185.0 | 790.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,185.0 | 790.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,185.0 | 790.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,185.0 | 790.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,185.0 | 790.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,185.0 | 790.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,185.0 | 790.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,185.0 | 790.0 | 1.50× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 330.8 | 220.5 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,183.0 | 788.5 | 1.50× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,183.0 | 788.5 | 1.50× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 889.0 | 592.5 | 1.50× faster |
| Output reuse: signbit | 8 × 3, float64 | 270.7 | 180.4 | 1.50× faster |
| in-place mod | 3 elements | 902.0 | 601.0 | 1.50× faster |
| in-place bitwise or | 3 elements | 902.0 | 601.0 | 1.50× faster |
| in-place bitwise xor | 3 elements | 902.0 | 601.0 | 1.50× faster |
| in-place right shift | 3 elements | 902.0 | 601.0 | 1.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,183.0 | 788.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,183.0 | 788.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,183.0 | 788.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,183.0 | 788.0 | 1.50× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,183.0 | 788.0 | 1.50× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,183.0 | 788.0 | 1.50× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,183.0 | 788.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 889.0 | 592.0 | 1.50× faster |
| in-place bitwise and | 1,024 elements | 1,203.0 | 801.0 | 1.50× faster |
| array | 3 elements | 185.1 | 122.9 | 1.51× faster |
| float64 | scalar 1,024 | 107.3 | 71.2 | 1.51× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,055.0 | 2,021.0 | 1.51× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,055.0 | 2,020.5 | 1.51× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,385.4 | 1,569.2 | 1.52× faster |
| Output reuse: arcsin | 8 × 3, float64 | 350.9 | 230.5 | 1.52× faster |
| Arguments: empty like shape | 8 × 3, float64 | 320.7 | 210.5 | 1.52× faster |
| radians | 3 elements | 180.6 | 118.5 | 1.52× faster |
| Output reuse: logical not | 8 × 3, float64 | 290.7 | 190.5 | 1.53× faster |
| integer equal | 1,024 elements, int64 | 393.8 | 257.9 | 1.53× faster |
| float64 | scalar 3 | 107.3 | 70.2 | 1.53× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,281.0 | 838.0 | 1.53× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,281.0 | 838.0 | 1.53× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,125.0 | 3,351.0 | 1.53× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,283.5 | 839.0 | 1.53× faster |
| deg2rad | 3 elements | 185.6 | 121.2 | 1.53× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,133.5 | 739.0 | 1.53× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,239.0 | 2,760.0 | 1.54× faster |
| integer greater | 1,024 elements, int64 | 340.4 | 220.8 | 1.54× faster |
| Output reuse: log | 8 × 3, float64 | 340.9 | 220.5 | 1.55× faster |
| Output reuse: log2 | 8 × 3, float64 | 340.9 | 220.5 | 1.55× faster |
| Output reuse: exp | 8 × 3, float64 | 340.9 | 220.5 | 1.55× faster |
| Output reuse: multiply | 512 × 3, float64 | 581.5 | 376.0 | 1.55× faster |
| integer less equal | 1,024 elements, int64 | 339.8 | 219.6 | 1.55× faster |
| degrees | 3 elements | 187.2 | 120.8 | 1.55× faster |
| Output reuse: add | 512 × 3, float64 | 591.4 | 380.9 | 1.55× faster |
| integer less | 1,024 elements, int64 | 340.4 | 219.1 | 1.55× faster |
| Output reuse: trunc | 8 × 3, float64 | 280.7 | 180.5 | 1.56× faster |
| Output reuse: ceil | 8 × 3, float64 | 280.7 | 180.5 | 1.56× faster |
| Output reuse: isfinite | 8 × 3, float64 | 280.7 | 180.5 | 1.56× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,383.0 | 889.0 | 1.56× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,380.0 | 887.0 | 1.56× faster |
| Output reuse: negative | 8 × 3, float64 | 280.7 | 180.4 | 1.56× faster |
| Output reuse: isnan | 8 × 3, float64 | 280.7 | 180.4 | 1.56× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,382.0 | 888.0 | 1.56× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,232.0 | 789.0 | 1.56× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,234.0 | 790.0 | 1.56× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,234.0 | 790.0 | 1.56× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,234.0 | 790.0 | 1.56× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,234.0 | 790.0 | 1.56× faster |
| arctan | 1,024 elements | 2,919.3 | 1,867.5 | 1.56× faster |
| integer greater equal | 1,024 elements, int64 | 341.6 | 218.5 | 1.56× faster |
| iterable | 1,024 elements | 113.8 | 72.7 | 1.57× faster |
| Output reuse: arctan | 512 × 3, float64 | 4,270.5 | 2,726.7 | 1.57× faster |
| Output reuse: subtract | 512 × 3, float64 | 581.4 | 370.9 | 1.57× faster |
| Output reuse: positive | 8 × 3, float64 | 290.7 | 185.4 | 1.57× faster |
| in-place power | 1,024 elements | 1,102.0 | 702.0 | 1.57× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,084.0 | 690.1 | 1.57× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,084.0 | 690.0 | 1.57× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,084.0 | 690.0 | 1.57× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,084.0 | 690.0 | 1.57× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,084.0 | 690.0 | 1.57× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,084.0 | 690.0 | 1.57× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,084.0 | 690.0 | 1.57× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,084.0 | 690.0 | 1.57× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,084.0 | 690.0 | 1.57× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,084.0 | 690.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,084.0 | 690.0 | 1.57× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,084.0 | 690.0 | 1.57× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,084.0 | 690.0 | 1.57× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,084.0 | 690.0 | 1.57× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,084.0 | 690.0 | 1.57× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,084.0 | 690.0 | 1.57× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,084.0 | 690.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,084.0 | 690.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,084.0 | 690.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,084.0 | 690.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,084.0 | 690.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,084.0 | 690.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,084.0 | 690.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,084.0 | 690.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,084.0 | 690.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,084.0 | 690.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,084.0 | 690.0 | 1.57× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,084.0 | 690.0 | 1.57× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,084.0 | 690.0 | 1.57× faster |
| sqrt out | 512 elements | 434.4 | 276.5 | 1.57× faster |
| Output reuse: less equal | 512 × 3, float64 | 551.4 | 350.9 | 1.57× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,084.5 | 690.0 | 1.57× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,084.5 | 690.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,084.5 | 690.0 | 1.57× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,085.0 | 690.1 | 1.57× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,085.0 | 690.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,085.0 | 690.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,085.0 | 690.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,085.0 | 690.0 | 1.57× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,085.0 | 690.0 | 1.57× faster |
| Output reuse: isinf | 512 × 3, float64 | 411.0 | 260.7 | 1.58× faster |
| isinf | 1,024 elements | 311.8 | 197.5 | 1.58× faster |
| sin out | 8 elements | 296.2 | 187.6 | 1.58× faster |
| logical xor | 3 elements | 207.1 | 131.1 | 1.58× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 12,617.0 | 7,984.0 | 1.58× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 938.0 | 593.0 | 1.58× faster |
| vector norm: ord=3, axis=0 | 512 elements | 4,937.4 | 3,120.4 | 1.58× faster |
| Output reuse: isinf | 8 × 3, float64 | 285.7 | 180.5 | 1.58× faster |
| greater equal | 1,024 elements | 347.3 | 219.2 | 1.58× faster |
| Output reuse: isnan | 512 × 3, float64 | 421.0 | 265.6 | 1.59× faster |
| integer subtract | 1,024 elements, int64 | 405.6 | 255.8 | 1.59× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 4,957.1 | 3,120.4 | 1.59× faster |
| iterable | 3 elements | 114.8 | 72.2 | 1.59× faster |
| Output reuse: square | 512 × 3, float64 | 431.1 | 270.7 | 1.59× faster |
| integer operator.equal | 1,024 elements, int64 | 352.1 | 220.6 | 1.60× faster |
| greater | 1,024 elements | 345.6 | 216.5 | 1.60× faster |
| Array method: all | 1,024 elements | 662.3 | 414.6 | 1.60× faster |
| less | 1,024 elements | 346.6 | 216.7 | 1.60× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,182.0 | 739.0 | 1.60× faster |
| in-place bitwise xor | 1,024 elements | 1,202.0 | 751.5 | 1.60× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,580.0 | 987.5 | 1.60× faster |
| in-place bitwise or | 1,024 elements | 1,203.0 | 751.5 | 1.60× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,183.0 | 739.0 | 1.60× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,183.0 | 739.0 | 1.60× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,183.0 | 739.0 | 1.60× faster |
| integer operator.less | 1,024 elements, int64 | 352.1 | 219.5 | 1.60× faster |
| integer operator.less equal | 1,024 elements, int64 | 353.3 | 219.7 | 1.61× faster |
| Output reuse: abs | 8 × 3, float64 | 290.7 | 180.4 | 1.61× faster |
| Output reuse: floor | 8 × 3, float64 | 290.7 | 180.4 | 1.61× faster |
| Output reuse: fabs | 8 × 3, float64 | 290.7 | 180.4 | 1.61× faster |
| Output reuse: expm1 | 8 × 3, float64 | 355.9 | 220.6 | 1.61× faster |
| isnan | 1,024 elements | 313.8 | 194.5 | 1.61× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,074.0 | 1,284.0 | 1.62× faster |
| floor divide | 1,024 elements | 4,077.9 | 2,522.4 | 1.62× faster |
| integer operator.greater | 1,024 elements, int64 | 357.0 | 220.7 | 1.62× faster |
| remainder | 3 elements | 222.3 | 137.3 | 1.62× faster |
| less equal | 1,024 elements | 354.7 | 218.9 | 1.62× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,281.0 | 789.0 | 1.62× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,283.0 | 790.0 | 1.62× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,283.0 | 790.0 | 1.62× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,283.0 | 790.0 | 1.62× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,281.0 | 788.5 | 1.62× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,283.5 | 790.0 | 1.62× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,283.5 | 790.0 | 1.62× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,283.5 | 790.0 | 1.62× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 521.2 | 320.8 | 1.62× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,284.0 | 790.0 | 1.63× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,284.0 | 790.0 | 1.63× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,284.0 | 790.0 | 1.63× faster |
| integer operator.greater equal | 1,024 elements, int64 | 358.1 | 220.2 | 1.63× faster |
| random.rand | 1,024 elements | 3,483.5 | 2,138.1 | 1.63× faster |
| Output reuse: abs | 512 × 3, float64 | 441.1 | 270.6 | 1.63× faster |
| mod | 3 elements | 223.5 | 136.9 | 1.63× faster |
| Output reuse: tan | 8 × 3, float64 | 360.9 | 220.6 | 1.64× faster |
| Output reuse: arccos | 8 × 3, float64 | 360.9 | 220.6 | 1.64× faster |
| integer multiply | 1,024 elements, int64 | 523.6 | 320.0 | 1.64× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 360.8 | 220.5 | 1.64× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 360.8 | 220.5 | 1.64× faster |
| Output reuse: divmod | 8 × 3, float64 | 721.8 | 441.1 | 1.64× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,774.0 | 1,084.0 | 1.64× faster |
| Output reuse: sin | 8 × 3, float64 | 360.9 | 220.5 | 1.64× faster |
| Output reuse: cos | 8 × 3, float64 | 360.9 | 220.5 | 1.64× faster |
| Output reuse: floor divide | 8 × 3, float64 | 476.2 | 290.7 | 1.64× faster |
| Array method: flatten | 3 elements | 150.5 | 91.8 | 1.64× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,082.5 | 4,929.0 | 1.64× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,083.0 | 4,929.0 | 1.64× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,024.5 | 1,234.0 | 1.64× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,267.0 | 1,380.0 | 1.64× faster |
| Output reuse: remainder | 8 × 3, float64 | 461.2 | 280.7 | 1.64× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,134.0 | 690.0 | 1.64× faster |
| integer not equal | 1,024 elements, int64 | 369.6 | 224.7 | 1.64× faster |
| trunc | 3 elements | 207.1 | 125.8 | 1.65× faster |
| Output reuse: rint | 8 × 3, float64 | 280.7 | 170.4 | 1.65× faster |
| Output reuse: trunc | 512 × 3, float64 | 431.1 | 260.7 | 1.65× faster |
| Output reuse: floor | 512 × 3, float64 | 431.1 | 260.6 | 1.65× faster |
| Output reuse: rint | 512 × 3, float64 | 431.1 | 260.6 | 1.65× faster |
| Array method: copy | 3 elements | 148.7 | 89.8 | 1.66× faster |
| Output reuse: divide | 512 × 3, float64 | 631.5 | 380.9 | 1.66× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 8,181.0 | 4,929.0 | 1.66× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 8,181.0 | 4,928.0 | 1.66× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 987.0 | 592.5 | 1.67× faster |
| Arguments: empty like shape | 512 × 3, float64 | 350.7 | 210.5 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 988.0 | 593.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 988.0 | 593.0 | 1.67× faster |
| Output reuse: minimum | 512 × 3, float64 | 751.8 | 451.1 | 1.67× faster |
| Output reuse: sinh | 8 × 3, float64 | 401.0 | 240.6 | 1.67× faster |
| Output reuse: maximum | 512 × 3, float64 | 751.9 | 451.1 | 1.67× faster |
| in-place floor divide | 3 elements | 1,002.0 | 601.0 | 1.67× faster |
| in-place bitwise and | 3 elements | 1,002.0 | 601.0 | 1.67× faster |
| in-place left shift | 3 elements | 1,002.0 | 601.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 987.0 | 592.0 | 1.67× faster |
| Arguments: astype dtype | 8 × 3, float64 | 250.6 | 150.3 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 987.5 | 592.0 | 1.67× faster |
| Array method: copy | 1,024 elements | 278.7 | 167.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 988.0 | 592.0 | 1.67× faster |
| subtract | 1,024 elements | 384.4 | 229.5 | 1.67× faster |
| Output reuse: concatenate | 8 × 3, float64 | 521.3 | 310.8 | 1.68× faster |
| zeros | 3 elements | 127.5 | 76.0 | 1.68× faster |
| integer operator.multiply | 1,024 elements, int64 | 542.9 | 323.0 | 1.68× faster |
| Array protocol: unpickle | 3 int64 elements | 2,160.6 | 1,283.4 | 1.68× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,649.0 | 977.6 | 1.69× faster |
| Arguments: tobytes order | 8 × 3, float64 | 270.6 | 160.4 | 1.69× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,082.4 | 641.6 | 1.69× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,333.0 | 790.0 | 1.69× faster |
| Array method: flatten | 1,024 elements | 282.4 | 167.2 | 1.69× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,173.0 | 1,284.0 | 1.69× faster |
| Arguments: bincount weights | 512 elements | 831.9 | 491.3 | 1.69× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 7,886.0 | 4,633.0 | 1.70× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 418.6 | 245.5 | 1.71× faster |
| not equal | 1,024 elements | 371.1 | 217.6 | 1.71× faster |
| arcsinh | 1,024 elements | 5,875.7 | 3,443.2 | 1.71× faster |
| operator.xor | 1,024 elements | 417.2 | 244.3 | 1.71× faster |
| fabs | 3 elements | 202.5 | 118.3 | 1.71× faster |
| integer operator.subtract | 1,024 elements, int64 | 431.0 | 251.7 | 1.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,185.0 | 692.0 | 1.71× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,182.0 | 690.0 | 1.71× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,182.0 | 690.0 | 1.71× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,182.0 | 690.0 | 1.71× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 418.6 | 244.3 | 1.71× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,182.5 | 690.1 | 1.71× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,185.0 | 691.5 | 1.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,185.0 | 691.5 | 1.71× faster |
| in-place left shift | 1,024 elements | 1,203.0 | 702.0 | 1.71× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,182.5 | 690.0 | 1.71× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,182.5 | 690.0 | 1.71× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,182.5 | 690.0 | 1.71× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,182.5 | 690.0 | 1.71× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,183.0 | 690.1 | 1.71× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,183.0 | 690.0 | 1.71× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,183.0 | 690.0 | 1.71× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,183.0 | 690.0 | 1.71× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,183.0 | 690.0 | 1.71× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,183.0 | 690.0 | 1.71× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,183.0 | 690.0 | 1.71× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,183.0 | 690.0 | 1.71× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,183.0 | 690.0 | 1.71× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,183.0 | 690.0 | 1.71× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,183.0 | 690.0 | 1.71× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,183.0 | 690.0 | 1.71× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,183.0 | 690.0 | 1.71× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,183.0 | 690.0 | 1.71× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,183.0 | 690.0 | 1.71× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,183.0 | 690.0 | 1.71× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,183.0 | 690.0 | 1.71× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,185.0 | 691.0 | 1.71× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,185.0 | 691.0 | 1.71× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,185.0 | 691.0 | 1.71× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,185.0 | 691.0 | 1.71× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,185.0 | 691.0 | 1.71× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,185.0 | 691.0 | 1.71× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,185.0 | 691.0 | 1.71× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,185.0 | 691.0 | 1.71× faster |
| bitwise and | 1,024 elements | 414.6 | 241.7 | 1.72× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,183.0 | 689.5 | 1.72× faster |
| in-place right shift | 1,024 elements | 1,203.0 | 701.0 | 1.72× faster |
| Output reuse: ceil | 512 × 3, float64 | 431.1 | 250.7 | 1.72× faster |
| rad2deg | 3 elements | 185.2 | 107.4 | 1.72× faster |
| bitwise or | 1,024 elements | 418.7 | 242.1 | 1.73× faster |
| concatenate | 1,024 elements | 599.6 | 346.4 | 1.73× faster |
| indices | 32 × 32 | 2,006.4 | 1,158.6 | 1.73× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,284.0 | 741.0 | 1.73× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,281.5 | 739.0 | 1.73× faster |
| bitwise xor | 1,024 elements | 423.5 | 244.1 | 1.73× faster |
| sinh | 3 elements | 216.6 | 124.3 | 1.74× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 8,082.5 | 4,633.0 | 1.74× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,120.8 | 641.9 | 1.75× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,380.0 | 789.0 | 1.75× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,380.0 | 789.0 | 1.75× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,382.0 | 790.0 | 1.75× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,725.0 | 986.0 | 1.75× faster |
| divide | 3 elements | 203.3 | 116.2 | 1.75× faster |
| Output reuse: log10 | 8 × 3, float64 | 386.0 | 220.6 | 1.75× faster |
| sqrt out | 8 elements | 276.5 | 158.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,074.0 | 1,185.0 | 1.75× faster |
| fromiter | 3 elements | 368.6 | 210.6 | 1.75× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,379.5 | 788.0 | 1.75× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,380.0 | 788.0 | 1.75× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 187.4 | 106.8 | 1.75× faster |
| true divide | 3 elements | 236.2 | 134.3 | 1.76× faster |
| empty like | 1,024 elements | 205.5 | 116.8 | 1.76× faster |
| Output reuse: negative | 512 × 3, float64 | 441.1 | 250.7 | 1.76× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 9,022.2 | 5,122.6 | 1.76× faster |
| Output reuse: signbit | 512 × 3, float64 | 371.0 | 210.6 | 1.76× faster |
| where(condition): 1d | 8 elements | 296.2 | 167.9 | 1.76× faster |
| integer maximum | 1,024 elements, int64 | 372.4 | 210.9 | 1.77× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,267.0 | 1,282.0 | 1.77× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,267.0 | 1,282.0 | 1.77× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,267.0 | 1,282.0 | 1.77× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,271.0 | 1,284.0 | 1.77× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,271.0 | 1,284.0 | 1.77× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,267.5 | 1,282.0 | 1.77× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,601.3 | 2,033.4 | 1.77× faster |
| Output reuse: fmin | 8 × 3, float64 | 391.0 | 220.6 | 1.77× faster |
| add | 1,024 elements | 386.7 | 217.5 | 1.78× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,232.0 | 690.0 | 1.79× faster |
| Output reuse: vecdot | 8 × 3, float64 | 501.2 | 280.7 | 1.79× faster |
| integer add | 3 elements, int64 | 205.9 | 115.3 | 1.79× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 8,280.0 | 4,633.0 | 1.79× faster |
| arcsinh | 3 elements | 217.1 | 121.3 | 1.79× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,123.0 | 1,185.0 | 1.79× faster |
| true divide | 1,024 elements | 389.4 | 217.2 | 1.79× faster |
| integer equal | 3 elements, int64 | 208.2 | 116.1 | 1.79× faster |
| integer subtract | 3 elements, int64 | 205.4 | 114.3 | 1.80× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 8,329.0 | 4,632.0 | 1.80× faster |
| concatenate | 3 elements | 330.9 | 184.0 | 1.80× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,548.0 | 1,972.0 | 1.80× faster |
| Output reuse: less | 512 × 3, float64 | 541.4 | 300.8 | 1.80× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,548.0 | 1,971.0 | 1.80× faster |
| Array method: astype | 3 elements | 188.7 | 104.8 | 1.80× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,662.0 | 1,478.0 | 1.80× faster |
| integer multiply | 3 elements, int64 | 240.1 | 133.3 | 1.80× faster |
| floor divide | 3 elements | 219.7 | 121.8 | 1.80× faster |
| integer minimum | 1,024 elements, int64 | 425.4 | 235.6 | 1.81× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 561.3 | 310.8 | 1.81× faster |
| Arguments: fromiter count | 8 Python integers | 561.2 | 310.7 | 1.81× faster |
| logical or | 3 elements | 208.5 | 115.4 | 1.81× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,633.0 | 2,562.0 | 1.81× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,432.0 | 790.1 | 1.81× faster |
| divide | 1,024 elements | 402.7 | 222.1 | 1.81× faster |
| trunc | 1,024 elements | 336.4 | 185.5 | 1.81× faster |
| logical or | 1,024 elements | 648.2 | 357.3 | 1.81× faster |
| Output reuse: greater | 512 × 3, float64 | 546.3 | 300.7 | 1.82× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 621.4 | 340.8 | 1.82× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,378.0 | 4,583.0 | 1.83× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,084.0 | 592.0 | 1.83× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,084.0 | 592.0 | 1.83× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,084.0 | 592.0 | 1.83× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,084.0 | 592.0 | 1.83× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,084.0 | 592.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,086.0 | 593.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,086.0 | 593.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,086.0 | 593.0 | 1.83× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,086.0 | 593.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,086.5 | 593.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,087.0 | 593.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,087.0 | 593.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,087.0 | 592.5 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,087.0 | 592.5 | 1.83× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 791.8 | 431.1 | 1.84× faster |
| where(condition): 2d | 8 × 2 | 508.6 | 276.5 | 1.84× faster |
| ndim | 1,024 elements | 161.4 | 87.7 | 1.84× faster |
| Arguments: take clip | 512 × 3, float64 | 1,623.6 | 882.2 | 1.84× faster |
| unique: return counts | 512 elements | 6,023.7 | 3,268.6 | 1.84× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,731.5 | 2,563.0 | 1.85× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,366.0 | 1,281.5 | 1.85× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,366.0 | 1,281.0 | 1.85× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,366.0 | 1,281.0 | 1.85× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,370.0 | 1,283.0 | 1.85× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,379.0 | 4,534.0 | 1.85× faster |
| arctan2 | 3 elements | 217.9 | 117.9 | 1.85× faster |
| ndim | 3 elements | 162.4 | 87.7 | 1.85× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,281.0 | 690.0 | 1.86× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,283.0 | 691.0 | 1.86× faster |
| Arguments: transpose axes | 512 × 3, float64 | 390.9 | 210.5 | 1.86× faster |
| Output reuse: divide | 8 × 3, float64 | 391.0 | 210.5 | 1.86× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,282.0 | 690.1 | 1.86× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,284.0 | 691.0 | 1.86× faster |
| Output reuse: greater equal | 512 × 3, float64 | 541.3 | 290.8 | 1.86× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,066.5 | 572.8 | 1.86× faster |
| Output reuse: fmin | 512 × 3, float64 | 746.9 | 401.0 | 1.86× faster |
| Output reuse: fmax | 8 × 3, float64 | 411.0 | 220.5 | 1.86× faster |
| Output reuse: sign | 512 × 3, float64 | 842.1 | 451.2 | 1.87× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,759.5 | 1,478.0 | 1.87× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,760.0 | 1,478.0 | 1.87× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,760.0 | 1,478.0 | 1.87× faster |
| log10 | 3 elements | 212.1 | 113.3 | 1.87× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,957.0 | 1,578.0 | 1.87× faster |
| arcsin | 3 elements | 208.6 | 111.3 | 1.87× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,957.0 | 1,577.5 | 1.87× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 751.7 | 401.0 | 1.87× faster |
| Output reuse: fmax | 512 × 3, float64 | 751.9 | 401.0 | 1.88× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,957.0 | 1,577.0 | 1.88× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,957.0 | 1,577.0 | 1.88× faster |
| logical and | 1,024 elements | 666.3 | 355.1 | 1.88× faster |
| arctan | 3 elements | 205.1 | 109.3 | 1.88× faster |
| Output reuse: exp | 512 × 3, float64 | 3,959.8 | 2,110.2 | 1.88× faster |
| Arguments: transpose axes | 8 × 3, float64 | 395.9 | 210.4 | 1.88× faster |
| Output reuse: power | 8 × 3, float64 | 531.3 | 280.7 | 1.89× faster |
| operator.divmod | 3 elements | 495.8 | 261.9 | 1.89× faster |
| Output reuse: equal | 512 × 3, float64 | 551.3 | 290.7 | 1.90× faster |
| log1p | 3 elements | 213.1 | 112.3 | 1.90× faster |
| frombuffer.writable | 3 elements | 157.9 | 83.2 | 1.90× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 761.7 | 401.0 | 1.90× faster |
| Output reuse: invert | 8 × 3, int64 | 285.7 | 150.4 | 1.90× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 380.9 | 200.5 | 1.90× faster |
| Array method: max | 1,024 elements | 393.4 | 207.0 | 1.90× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,873.0 | 985.0 | 1.90× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,352.8 | 711.0 | 1.90× faster |
| Output reuse: subtract | 8 × 3, float64 | 400.9 | 210.5 | 1.90× faster |
| Output reuse: copysign | 8 × 3, float64 | 401.0 | 210.5 | 1.90× faster |
| expm1 | 3 elements | 209.6 | 109.8 | 1.91× faster |
| maximum | 1,024 elements | 387.1 | 202.7 | 1.91× faster |
| minimum | 1,024 elements | 387.7 | 203.0 | 1.91× faster |
| left shift | 3 elements | 205.5 | 107.5 | 1.91× faster |
| fmin | 1,024 elements | 397.1 | 207.6 | 1.91× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 13,011.0 | 6,801.0 | 1.91× faster |
| integer divmod | 3 elements, int64 | 472.0 | 246.7 | 1.91× faster |
| cos | 3 elements | 177.4 | 92.7 | 1.91× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,136.0 | 593.0 | 1.92× faster |
| right shift | 3 elements | 205.0 | 107.0 | 1.92× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,271.0 | 1,185.0 | 1.92× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,271.0 | 1,185.0 | 1.92× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,271.0 | 1,185.0 | 1.92× faster |
| Output reuse: hypot | 8 × 3, float64 | 461.1 | 240.6 | 1.92× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 312.3 | 162.9 | 1.92× faster |
| exp | 1,024 elements | 2,834.6 | 1,477.5 | 1.92× faster |
| fmin.different | 1,024 elements | 358.0 | 186.5 | 1.92× faster |
| Array method: min | 1,024 elements | 394.9 | 205.7 | 1.92× faster |
| frombuffer.writable | 1,024 elements | 158.9 | 82.7 | 1.92× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,464.0 | 1,282.0 | 1.92× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,464.0 | 1,281.5 | 1.92× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,464.5 | 1,281.5 | 1.92× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,465.0 | 1,281.0 | 1.92× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,465.0 | 1,281.0 | 1.92× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,465.0 | 1,281.0 | 1.92× faster |
| copy | 1,024 elements | 458.2 | 238.1 | 1.92× faster |
| fmax | 1,024 elements | 397.1 | 206.1 | 1.93× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,661.0 | 1,380.0 | 1.93× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,661.0 | 1,380.0 | 1.93× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 10,646.0 | 5,520.0 | 1.93× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,666.0 | 1,382.0 | 1.93× faster |
| Output reuse: tan | 512 × 3, float64 | 5,363.3 | 2,776.9 | 1.93× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 736.6 | 380.9 | 1.93× faster |
| Output reuse: not equal | 512 × 3, float64 | 591.5 | 305.8 | 1.93× faster |
| where(condition): 1d | 512 elements | 1,165.3 | 602.4 | 1.93× faster |
| exp | 3 elements | 205.0 | 105.8 | 1.94× faster |
| integer negative | 1,024 elements, int64 | 317.1 | 163.6 | 1.94× faster |
| square | 1,024 elements | 335.9 | 173.0 | 1.94× faster |
| log2 | 3 elements | 205.5 | 105.8 | 1.94× faster |
| integer pow | 3 elements, int64 | 205.8 | 105.9 | 1.94× faster |
| hypot | 3 elements | 210.5 | 108.1 | 1.95× faster |
| Output reuse: multiply | 8 × 3, float64 | 411.0 | 210.5 | 1.95× faster |
| log | 3 elements | 209.1 | 106.8 | 1.96× faster |
| random.uniform | 1,024 elements | 4,369.5 | 2,229.4 | 1.96× faster |
| copy | 3 elements | 305.8 | 155.4 | 1.97× faster |
| expm1 | 1,024 elements | 3,248.7 | 1,650.9 | 1.97× faster |
| integer maximum | 3 elements, int64 | 204.9 | 104.1 | 1.97× faster |
| Arguments: stack dtype | 512 × 3, float64 | 1,974.4 | 1,002.4 | 1.97× faster |
| 3D vector component-wise division | pre-existing rows | 216.7 | 110.0 | 1.97× faster |
| squeeze | 1 × 16 × 64 | 238.1 | 120.8 | 1.97× faster |
| integer power | 3 elements, int64 | 206.3 | 104.6 | 1.97× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 811.8 | 411.0 | 1.98× faster |
| Output reuse: log1p | 512 × 3, float64 | 6,285.5 | 3,177.8 | 1.98× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 898.6 | 454.2 | 1.98× faster |
| integer floor divide | 3 elements, int64 | 208.2 | 105.2 | 1.98× faster |
| column stack | 1,024 elements | 1,463.4 | 739.0 | 1.98× faster |
| log1p | 1,024 elements | 4,258.4 | 2,143.2 | 1.99× faster |
| integer minimum | 3 elements, int64 | 205.6 | 103.3 | 1.99× faster |
| integer operator.not equal | 1,024 elements, int64 | 462.6 | 232.3 | 1.99× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 17,693.0 | 8,871.0 | 1.99× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,183.0 | 592.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,185.0 | 593.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,185.0 | 593.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,185.0 | 593.0 | 2.00× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,185.0 | 593.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,281.0 | 641.0 | 2.00× faster |
| Output reuse: add | 8 × 3, float64 | 421.0 | 210.6 | 2.00× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,562.0 | 1,281.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,562.0 | 1,281.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,382.0 | 691.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,284.0 | 642.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,370.0 | 1,185.0 | 2.00× faster |
| Arguments: bincount weights | 8 elements | 421.0 | 210.5 | 2.00× faster |
| Output reuse: minimum | 8 × 3, float64 | 401.0 | 200.5 | 2.00× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,562.5 | 1,281.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,562.5 | 1,281.0 | 2.00× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,351.0 | 1,675.0 | 2.00× faster |
| logical not | 1,024 elements | 589.4 | 294.6 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,382.5 | 691.0 | 2.00× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,563.0 | 1,281.0 | 2.00× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,563.0 | 1,281.0 | 2.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,383.0 | 691.0 | 2.00× faster |
| bitwise or | 3 elements | 205.4 | 102.6 | 2.00× faster |
| bitwise xor | 3 elements | 206.3 | 103.0 | 2.00× faster |
| integer operator.add | 3 elements, int64 | 228.0 | 113.6 | 2.01× faster |
| logical and | 3 elements | 213.0 | 105.8 | 2.01× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,333.0 | 661.7 | 2.01× faster |
| 2D vector component-wise division | pre-existing rows | 217.2 | 107.8 | 2.01× faster |
| tan | 3 elements | 189.0 | 93.8 | 2.01× faster |
| empty like | 3 elements | 197.5 | 97.8 | 2.02× faster |
| integer operator.positive | 1,024 elements, int64 | 384.0 | 190.0 | 2.02× faster |
| bitwise and | 3 elements | 207.6 | 102.7 | 2.02× faster |
| isfinite | 1,024 elements | 298.3 | 147.4 | 2.02× faster |
| integer operator.negative | 1,024 elements, int64 | 331.1 | 163.6 | 2.02× faster |
| Array protocol: pickle | 3 int64 elements | 3,324.5 | 1,641.2 | 2.03× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,013.0 | 2,957.0 | 2.03× faster |
| maximum | 3 elements | 207.7 | 102.0 | 2.04× faster |
| Arguments: astype dtype | 512 × 3, float64 | 531.1 | 260.7 | 2.04× faster |
| ceil | 1,024 elements | 314.4 | 154.2 | 2.04× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,612.0 | 1,281.0 | 2.04× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,612.0 | 1,281.0 | 2.04× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,612.0 | 1,281.0 | 2.04× faster |
| integer operator.multiply | 3 elements, int64 | 227.5 | 111.5 | 2.04× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 11,680.5 | 5,717.0 | 2.04× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,266.0 | 4,534.0 | 2.04× faster |
| sin | 3 elements | 196.0 | 95.9 | 2.04× faster |
| Array method: astype | 1,024 elements | 389.8 | 190.6 | 2.05× faster |
| Output reuse: maximum | 8 × 3, float64 | 411.0 | 200.5 | 2.05× faster |
| Output reuse: not equal | 8 × 3, float64 | 411.0 | 200.5 | 2.05× faster |
| integer operator.subtract | 3 elements, int64 | 228.2 | 111.3 | 2.05× faster |
| minimum | 3 elements | 210.8 | 102.4 | 2.06× faster |
| equal | 3 elements | 209.0 | 101.5 | 2.06× faster |
| negative | 1,024 elements | 329.7 | 160.0 | 2.06× faster |
| abs | 1,024 elements | 327.9 | 159.1 | 2.06× faster |
| integer add | 1,024 elements, int64 | 397.5 | 192.6 | 2.06× faster |
| signbit | 1,024 elements | 285.8 | 138.4 | 2.07× faster |
| integer mod | 3 elements, int64 | 206.8 | 100.1 | 2.07× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,266.0 | 4,485.0 | 2.07× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,863.0 | 1,382.5 | 2.07× faster |
| rint | 1,024 elements | 335.9 | 161.9 | 2.07× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,661.0 | 1,282.0 | 2.08× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,661.0 | 1,282.0 | 2.08× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,661.0 | 1,282.0 | 2.08× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,662.0 | 1,282.0 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,662.0 | 1,282.0 | 2.08× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,662.0 | 1,282.0 | 2.08× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,661.0 | 1,281.5 | 2.08× faster |
| Output reuse: power | 512 × 3, float64 | 8,671.4 | 4,175.3 | 2.08× faster |
| floor | 1,024 elements | 331.7 | 159.7 | 2.08× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,661.0 | 1,281.0 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,661.0 | 1,281.0 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,661.0 | 1,281.0 | 2.08× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,661.0 | 1,281.0 | 2.08× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,661.0 | 1,281.0 | 2.08× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,661.0 | 1,281.0 | 2.08× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,661.5 | 1,281.0 | 2.08× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,661.5 | 1,281.0 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,662.0 | 1,281.0 | 2.08× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,464.0 | 1,183.0 | 2.08× faster |
| Output reuse: expm1 | 512 × 3, float64 | 5,012.4 | 2,406.0 | 2.08× faster |
| greater equal | 3 elements | 212.6 | 101.9 | 2.09× faster |
| integer less | 3 elements, int64 | 206.9 | 99.0 | 2.09× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,167.0 | 4,386.0 | 2.09× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,267.0 | 1,084.0 | 2.09× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,268.0 | 1,084.0 | 2.09× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 441.0 | 210.6 | 2.09× faster |
| arccos | 3 elements | 183.8 | 87.7 | 2.10× faster |
| signbit | 3 elements | 205.0 | 97.8 | 2.10× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,073.0 | 987.0 | 2.10× faster |
| less equal | 3 elements | 213.2 | 101.5 | 2.10× faster |
| integer less equal | 3 elements, int64 | 210.8 | 100.3 | 2.10× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,117.5 | 4,337.0 | 2.10× faster |
| not equal | 3 elements | 212.5 | 101.0 | 2.10× faster |
| Output reuse: greater | 8 × 3, float64 | 401.0 | 190.5 | 2.10× faster |
| left shift | 1,024 elements | 441.0 | 209.4 | 2.11× faster |
| sign | 1,024 elements | 608.1 | 288.3 | 2.11× faster |
| integer remainder | 3 elements, int64 | 241.6 | 114.5 | 2.11× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,873.0 | 887.0 | 2.11× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,873.0 | 887.0 | 2.11× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,873.0 | 887.0 | 2.11× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,873.0 | 887.0 | 2.11× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,873.0 | 887.0 | 2.11× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,292.9 | 611.5 | 2.11× faster |
| greater | 3 elements | 210.6 | 99.6 | 2.11× faster |
| integer greater | 3 elements, int64 | 207.7 | 98.1 | 2.12× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 8,773.0 | 4,140.0 | 2.12× faster |
| Output reuse: clip | 512 × 3, float64 | 1,829.5 | 862.2 | 2.12× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,518.0 | 1,185.0 | 2.12× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,351.0 | 1,577.0 | 2.12× faster |
| integer operator.power | 3 elements, int64 | 220.6 | 103.8 | 2.13× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,352.0 | 1,577.0 | 2.13× faster |
| less | 3 elements | 212.8 | 100.0 | 2.13× faster |
| isscalar | 1,024 elements | 456.7 | 214.6 | 2.13× faster |
| rint | 3 elements | 200.5 | 94.2 | 2.13× faster |
| Output reuse: less | 8 × 3, float64 | 406.0 | 190.5 | 2.13× faster |
| isinf | 3 elements | 207.6 | 97.3 | 2.13× faster |
| invert | 3 elements | 186.7 | 87.4 | 2.14× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 928.3 | 434.5 | 2.14× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,056.0 | 1,429.0 | 2.14× faster |
| bitwise not | 3 elements | 185.9 | 86.9 | 2.14× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 601.4 | 280.7 | 2.14× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 8,871.5 | 4,140.0 | 2.14× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,957.0 | 1,379.5 | 2.14× faster |
| size | 1,024 elements | 197.0 | 91.7 | 2.15× faster |
| square | 3 elements | 207.1 | 96.3 | 2.15× faster |
| bitwise not | 1,024 elements | 379.9 | 176.5 | 2.15× faster |
| operator.floordiv | 3 elements | 221.7 | 103.0 | 2.15× faster |
| isnan | 3 elements | 211.6 | 98.3 | 2.15× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,760.0 | 1,282.0 | 2.15× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,383.0 | 642.0 | 2.15× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,760.0 | 1,281.0 | 2.15× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,760.0 | 1,281.0 | 2.15× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,760.0 | 1,281.0 | 2.15× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,760.0 | 1,281.0 | 2.15× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,760.0 | 1,281.0 | 2.15× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,760.0 | 1,281.0 | 2.15× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,760.0 | 1,281.0 | 2.15× faster |
| Arguments: round decimals | 512 × 3, float64 | 1,944.3 | 902.2 | 2.16× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 410.9 | 190.5 | 2.16× faster |
| integer greater equal | 3 elements, int64 | 214.0 | 99.2 | 2.16× faster |
| isscalar | 3 elements | 455.7 | 211.1 | 2.16× faster |
| Output reuse: equal | 8 × 3, float64 | 411.1 | 190.4 | 2.16× faster |
| sign | 3 elements | 192.2 | 89.0 | 2.16× faster |
| integer negative | 3 elements, int64 | 188.0 | 87.0 | 2.16× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,281.0 | 592.0 | 2.16× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,281.0 | 592.0 | 2.16× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,284.0 | 593.0 | 2.17× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,563.0 | 1,183.0 | 2.17× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,563.0 | 1,183.0 | 2.17× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,563.0 | 1,183.0 | 2.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,922.0 | 887.0 | 2.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,922.0 | 887.0 | 2.17× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,563.0 | 1,182.5 | 2.17× faster |
| bitwise invert | 3 elements | 180.8 | 83.4 | 2.17× faster |
| sum method: out | 8 × 4 × 3, float64 | 878.8 | 404.9 | 2.17× faster |
| isfinite | 3 elements | 208.6 | 95.8 | 2.18× faster |
| copysign | 1,024 elements | 608.6 | 279.2 | 2.18× faster |
| integer positive | 3 elements, int64 | 187.3 | 85.9 | 2.18× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,369.5 | 1,086.0 | 2.18× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,370.0 | 1,086.0 | 2.18× faster |
| operator.right shift | 3 elements | 228.3 | 104.6 | 2.18× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,366.0 | 1,084.0 | 2.18× faster |
| Output reuse: less equal | 8 × 3, float64 | 416.0 | 190.5 | 2.18× faster |
| integer absolute | 3 elements, int64 | 187.4 | 85.5 | 2.19× faster |
| Output reuse: cos | 512 × 3, float64 | 4,731.7 | 2,155.3 | 2.20× faster |
| operator.right shift | 1,024 elements | 496.4 | 225.0 | 2.21× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,154.5 | 1,429.0 | 2.21× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11,532.0 | 5,224.0 | 2.21× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,617.0 | 1,185.0 | 2.21× faster |
| interp.periodic | 1,024 elements | 21,125.6 | 9,554.6 | 2.21× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,061.5 | 1,383.0 | 2.21× faster |
| operator.xor | 3 elements | 224.7 | 101.5 | 2.21× faster |
| operator.left shift | 3 elements | 230.9 | 104.3 | 2.21× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,112.0 | 2,760.0 | 2.21× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,056.0 | 1,380.0 | 2.21× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 410.9 | 185.5 | 2.22× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 822.0 | 370.9 | 2.22× faster |
| Arguments: reshape copy | 512 × 3, float64 | 912.1 | 411.0 | 2.22× faster |
| positive | 3 elements | 189.8 | 85.5 | 2.22× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,971.0 | 887.0 | 2.22× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,971.0 | 887.0 | 2.22× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,971.0 | 887.0 | 2.22× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,971.0 | 887.0 | 2.22× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,971.0 | 887.0 | 2.22× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,972.0 | 887.0 | 2.22× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,972.0 | 887.0 | 2.22× faster |
| sqrt | 3 elements | 184.7 | 83.0 | 2.23× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,575.5 | 3,844.0 | 2.23× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,858.0 | 1,281.0 | 2.23× faster |
| operator.left shift | 1,024 elements | 471.5 | 211.3 | 2.23× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 18,038.0 | 8,083.0 | 2.23× faster |
| integer operator.bitwise or | 3 elements, int64 | 227.9 | 102.1 | 2.23× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,864.0 | 1,283.0 | 2.23× faster |
| size | 3 elements | 204.0 | 91.2 | 2.24× faster |
| negative | 3 elements | 187.8 | 83.7 | 2.24× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,333.0 | 593.0 | 2.25× faster |
| integer operator.invert | 3 elements, int64 | 218.8 | 97.3 | 2.25× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,661.0 | 1,183.0 | 2.25× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,661.0 | 1,183.0 | 2.25× faster |
| in-place floor divide | 1,024 elements | 1,804.0 | 802.0 | 2.25× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,662.0 | 1,183.0 | 2.25× faster |
| arcsin | 1,024 elements | 3,528.0 | 1,567.7 | 2.25× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,778.0 | 790.0 | 2.25× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,778.0 | 790.0 | 2.25× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,778.0 | 790.0 | 2.25× faster |
| integer operator.bitwise and | 3 elements, int64 | 228.4 | 101.4 | 2.25× faster |
| integer operator.remainder | 3 elements, int64 | 226.4 | 100.4 | 2.25× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 9,561.5 | 4,238.0 | 2.26× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,674.5 | 3,844.0 | 2.26× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 16,461.0 | 7,294.0 | 2.26× faster |
| atleast 1d | 3 elements | 175.5 | 77.7 | 2.26× faster |
| integer operator.less equal | 3 elements, int64 | 224.2 | 99.2 | 2.26× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,563.0 | 1,133.5 | 2.26× faster |
| logical not | 3 elements | 193.2 | 85.4 | 2.26× faster |
| integer operator.equal | 3 elements, int64 | 226.2 | 99.7 | 2.27× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,464.0 | 1,084.0 | 2.27× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,464.0 | 1,084.0 | 2.27× faster |
| integer operator.add | 1,024 elements, int64 | 431.7 | 189.9 | 2.27× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,464.5 | 1,084.0 | 2.27× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 822.0 | 360.9 | 2.28× faster |
| 3D vector absolute value | pre-existing rows | 184.5 | 81.0 | 2.28× faster |
| integer positive | 1,024 elements, int64 | 372.9 | 163.7 | 2.28× faster |
| vstack | 1,024 elements | 1,416.3 | 621.7 | 2.28× faster |
| copysign | 3 elements | 224.1 | 98.3 | 2.28× faster |
| integer operator.greater | 3 elements, int64 | 225.5 | 98.9 | 2.28× faster |
| atleast 1d | 1,024 elements | 175.0 | 76.7 | 2.28× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,132.5 | 496.2 | 2.28× faster |
| bincount | 3 elements | 207.1 | 90.7 | 2.28× faster |
| integer operator.greater equal | 3 elements, int64 | 226.3 | 99.1 | 2.28× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,370.0 | 1,037.0 | 2.29× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,370.0 | 1,037.0 | 2.29× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,160.0 | 1,382.5 | 2.29× faster |
| integer operator.not equal | 3 elements, int64 | 227.9 | 99.7 | 2.29× faster |
| Arguments: tobytes order | 512 × 3, float64 | 711.6 | 310.8 | 2.29× faster |
| atleast 2d | 3 elements | 321.9 | 140.4 | 2.29× faster |
| integer absolute | 1,024 elements, int64 | 371.3 | 161.8 | 2.29× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,378.5 | 3,647.0 | 2.30× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,271.5 | 988.0 | 2.30× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,267.0 | 986.0 | 2.30× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,267.0 | 986.0 | 2.30× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,267.0 | 986.0 | 2.30× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,267.0 | 986.0 | 2.30× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,267.0 | 986.0 | 2.30× faster |
| integer abs | 1,024 elements, int64 | 370.1 | 160.8 | 2.30× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,267.5 | 985.0 | 2.30× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,625.0 | 3,745.0 | 2.30× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,612.0 | 1,134.0 | 2.30× faster |
| abs | 3 elements | 188.9 | 82.0 | 2.30× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 832.0 | 360.9 | 2.31× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,957.0 | 1,282.0 | 2.31× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 2,962.0 | 1,284.0 | 2.31× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,957.0 | 1,281.5 | 2.31× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,957.0 | 1,281.5 | 2.31× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 2,963.0 | 1,284.0 | 2.31× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,958.0 | 1,281.5 | 2.31× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,957.0 | 1,281.0 | 2.31× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 9,561.0 | 4,140.0 | 2.31× faster |
| atleast 2d | 1,024 elements | 323.4 | 139.9 | 2.31× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,827.0 | 790.0 | 2.31× faster |
| power | 3 elements | 231.7 | 100.1 | 2.31× faster |
| column stack | 3 elements | 991.2 | 427.6 | 2.32× faster |
| absolute | 3 elements | 191.5 | 82.5 | 2.32× faster |
| integer operator.negative | 3 elements, int64 | 199.2 | 85.8 | 2.32× faster |
| arange | 3 elements | 228.9 | 98.5 | 2.32× faster |
| result type | 3 elements | 141.9 | 61.0 | 2.33× faster |
| Output reuse: arcsin | 512 × 3, float64 | 5,323.2 | 2,285.6 | 2.33× faster |
| 2D vector absolute value | pre-existing rows | 184.0 | 79.0 | 2.33× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 9,438.3 | 4,050.0 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,382.0 | 593.0 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,382.5 | 593.0 | 2.33× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,073.5 | 889.0 | 2.33× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,073.5 | 889.0 | 2.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,069.0 | 887.0 | 2.33× faster |
| result type | 1,024 elements | 143.0 | 61.3 | 2.33× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,760.0 | 1,183.0 | 2.33× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,280.0 | 3,549.0 | 2.33× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,760.0 | 1,183.0 | 2.33× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,280.0 | 3,548.0 | 2.33× faster |
| fmax | 3 elements | 229.6 | 98.3 | 2.34× faster |
| floor | 3 elements | 187.2 | 79.7 | 2.35× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,316.0 | 986.0 | 2.35× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 9,266.0 | 3,943.0 | 2.35× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,576.0 | 3,647.0 | 2.35× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,971.0 | 838.0 | 2.35× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,971.0 | 838.0 | 2.35× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,972.0 | 838.0 | 2.35× faster |
| absolute | 1,024 elements | 348.1 | 147.9 | 2.35× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,515.7 | 1,067.6 | 2.36× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,252.0 | 1,380.0 | 2.36× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,253.0 | 1,380.0 | 2.36× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 9,068.5 | 3,844.0 | 2.36× faster |
| Output reuse: arccos | 512 × 3, float64 | 5,518.6 | 2,335.7 | 2.36× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,563.0 | 1,084.5 | 2.36× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,562.0 | 1,084.0 | 2.36× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,562.0 | 1,084.0 | 2.36× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,562.0 | 1,084.0 | 2.36× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 16,313.0 | 6,900.0 | 2.36× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,563.0 | 1,084.0 | 2.36× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,568.0 | 1,086.0 | 2.36× faster |
| arccos | 1,024 elements | 3,621.0 | 1,529.8 | 2.37× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,118.0 | 3,844.0 | 2.37× faster |
| reshape | 1,024 elements | 519.9 | 219.1 | 2.37× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,872.5 | 789.0 | 2.37× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,873.0 | 789.0 | 2.37× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,873.0 | 789.0 | 2.37× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,873.0 | 789.0 | 2.37× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,873.0 | 789.0 | 2.37× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,873.0 | 789.0 | 2.37× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,873.0 | 789.0 | 2.37× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,873.0 | 789.0 | 2.37× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,873.0 | 789.0 | 2.37× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,873.0 | 789.0 | 2.37× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,873.0 | 789.0 | 2.37× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,873.0 | 789.0 | 2.37× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,873.0 | 789.0 | 2.37× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,873.0 | 789.0 | 2.37× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,873.0 | 789.0 | 2.37× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,873.0 | 789.0 | 2.37× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,873.0 | 789.0 | 2.37× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,873.0 | 789.0 | 2.37× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,873.0 | 789.0 | 2.37× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,873.0 | 789.0 | 2.37× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,873.0 | 789.0 | 2.37× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,873.0 | 789.0 | 2.37× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,873.0 | 789.0 | 2.37× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,873.0 | 789.0 | 2.37× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,873.0 | 789.0 | 2.37× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,876.0 | 790.0 | 2.37× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,876.0 | 790.0 | 2.37× faster |
| Array method: max | 3 elements | 311.4 | 131.1 | 2.38× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,876.5 | 790.0 | 2.38× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,873.0 | 788.5 | 2.38× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,873.0 | 788.5 | 2.38× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,873.0 | 788.5 | 2.38× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,873.0 | 788.5 | 2.38× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,873.0 | 788.5 | 2.38× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,873.0 | 788.5 | 2.38× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,873.0 | 788.5 | 2.38× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,873.0 | 788.5 | 2.38× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,873.0 | 788.5 | 2.38× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,872.0 | 788.0 | 2.38× faster |
| divmod | 1,024 elements | 4,374.3 | 1,841.1 | 2.38× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,873.0 | 788.0 | 2.38× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,873.0 | 788.0 | 2.38× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,873.0 | 788.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,873.0 | 788.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,873.0 | 788.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,873.0 | 788.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,873.0 | 788.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,873.0 | 788.0 | 2.38× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,469.0 | 1,037.0 | 2.38× faster |
| fmin | 3 elements | 233.1 | 97.8 | 2.38× faster |
| unravel index | 3 elements | 442.2 | 185.5 | 2.38× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,055.0 | 1,281.0 | 2.38× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,055.5 | 1,281.0 | 2.39× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,055.5 | 1,281.0 | 2.39× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,363.1 | 571.4 | 2.39× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,056.0 | 1,281.0 | 2.39× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,056.0 | 1,281.0 | 2.39× faster |
| 3D vector unary plus | pre-existing rows | 195.5 | 81.9 | 2.39× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 967.7 | 404.9 | 2.39× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,370.0 | 988.0 | 2.40× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,370.0 | 988.0 | 2.40× faster |
| Array method: min | 3 elements | 312.0 | 130.0 | 2.40× faster |
| operator.divmod | 1,024 elements | 1,645.4 | 685.5 | 2.40× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,366.0 | 985.0 | 2.40× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,978.0 | 2,070.0 | 2.40× faster |
| integer floor divide | 1,024 elements, int64 | 1,005.5 | 417.3 | 2.41× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,612.0 | 1,084.0 | 2.41× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,612.0 | 1,084.0 | 2.41× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 9,265.5 | 3,844.0 | 2.41× faster |
| integer operator.positive | 3 elements, int64 | 202.5 | 84.0 | 2.41× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,042.0 | 1,676.0 | 2.41× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,021.0 | 838.0 | 2.41× faster |
| invert | 1,024 elements | 380.5 | 157.7 | 2.41× faster |
| Arguments: reshape copy | 8 × 3, float64 | 701.6 | 290.7 | 2.41× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,329.0 | 3,450.0 | 2.41× faster |
| right shift | 1,024 elements | 532.5 | 220.3 | 2.42× faster |
| pow | 3 elements | 232.3 | 96.0 | 2.42× faster |
| Output reuse: invert | 512 × 3, int64 | 606.5 | 250.6 | 2.42× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,357.0 | 1,382.0 | 2.43× faster |
| nonzero | 3 elements | 354.5 | 145.9 | 2.43× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,358.0 | 1,382.0 | 2.43× faster |
| operator.floordiv | 1,024 elements | 1,024.4 | 421.3 | 2.43× faster |
| diag | 32 elements | 824.7 | 338.9 | 2.43× faster |
| Output reuse: copysign | 512 × 3, float64 | 927.3 | 381.0 | 2.43× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 671.5 | 275.7 | 2.44× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,922.0 | 789.0 | 2.44× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,922.0 | 789.0 | 2.44× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,922.0 | 789.0 | 2.44× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,925.5 | 790.0 | 2.44× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,922.0 | 788.0 | 2.44× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,922.0 | 788.0 | 2.44× faster |
| add | 3 elements | 209.3 | 85.8 | 2.44× faster |
| integer divmod | 1,024 elements, int64 | 1,600.8 | 655.5 | 2.44× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,172.0 | 889.0 | 2.44× faster |
| log2 | 1,024 elements | 3,077.8 | 1,258.9 | 2.44× faster |
| integer not equal | 3 elements, int64 | 240.9 | 98.5 | 2.45× faster |
| searchsorted | 1,024 elements | 7,804.4 | 3,189.0 | 2.45× faster |
| variable-count repeat | 512 elements, int64, reversed | 9,167.0 | 3,745.0 | 2.45× faster |
| integer operator.absolute | 1,024 elements, int64 | 386.3 | 157.7 | 2.45× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,661.0 | 1,084.0 | 2.45× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,661.0 | 1,084.0 | 2.45× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,661.0 | 1,084.0 | 2.45× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,661.0 | 1,084.0 | 2.45× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,661.0 | 1,084.0 | 2.45× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,661.5 | 1,084.0 | 2.46× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,662.0 | 1,084.0 | 2.46× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,662.0 | 1,084.0 | 2.46× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,154.0 | 1,282.0 | 2.46× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,154.0 | 1,282.0 | 2.46× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,154.0 | 1,282.0 | 2.46× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,160.0 | 1,284.0 | 2.46× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,160.0 | 1,284.0 | 2.46× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,154.0 | 1,281.5 | 2.46× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,154.0 | 1,281.5 | 2.46× faster |
| power | 1,024 elements | 5,914.3 | 2,402.9 | 2.46× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,154.0 | 1,281.0 | 2.46× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,155.0 | 1,281.0 | 2.46× faster |
| pow | 1,024 elements | 5,924.7 | 2,404.9 | 2.46× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 370.9 | 150.4 | 2.47× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,364.0 | 3,795.0 | 2.47× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 4,641.0 | 1,876.0 | 2.47× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,076.3 | 434.5 | 2.48× faster |
| variable-count repeat | 512 elements, float64, reversed | 9,167.0 | 3,696.0 | 2.48× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,646.0 | 4,288.0 | 2.48× faster |
| Output reuse: radians | 512 × 3, float64 | 1,468.6 | 591.5 | 2.48× faster |
| frombuffer | 1,024 elements | 190.0 | 76.2 | 2.49× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,971.0 | 789.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,971.0 | 789.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,971.0 | 789.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,971.0 | 789.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,971.0 | 789.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,971.0 | 789.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,971.0 | 789.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,971.0 | 789.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,971.0 | 789.0 | 2.50× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,971.0 | 789.0 | 2.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,971.0 | 789.0 | 2.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,971.0 | 789.0 | 2.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,971.0 | 789.0 | 2.50× faster |
| around.decimals | 1,024 elements | 1,846.4 | 739.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,971.5 | 789.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,971.5 | 789.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,971.5 | 789.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,971.5 | 789.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,218.0 | 887.5 | 2.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,972.0 | 789.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,972.0 | 789.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,972.0 | 789.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,972.0 | 789.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,972.0 | 789.0 | 2.50× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,962.0 | 1,185.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,971.0 | 788.5 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,971.0 | 788.5 | 2.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,975.0 | 790.0 | 2.50× faster |
| variable-count repeat | 512 elements, int64, contiguous | 8,871.0 | 3,548.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,972.0 | 788.5 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,971.0 | 788.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,971.0 | 788.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,971.0 | 788.0 | 2.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,971.0 | 788.0 | 2.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,971.0 | 788.0 | 2.50× faster |
| frombuffer | 3 elements | 188.5 | 75.2 | 2.51× faster |
| unravel index | 1,024 elements | 1,533.6 | 611.1 | 2.51× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,646.0 | 4,239.0 | 2.51× faster |
| 3D vector negation | pre-existing rows | 204.3 | 81.3 | 2.51× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,570.1 | 622.1 | 2.52× faster |
| array equal | 1,024 elements | 919.0 | 364.0 | 2.52× faster |
| Arguments: full like shape | 512 × 3, float64 | 987.2 | 390.9 | 2.53× faster |
| subtract | 3 elements | 205.6 | 81.3 | 2.53× faster |
| variable-count repeat | 512 elements, float64, contiguous | 8,871.0 | 3,499.0 | 2.54× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,253.0 | 1,282.0 | 2.54× faster |
| multiply | 3 elements | 207.1 | 81.6 | 2.54× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,253.0 | 1,281.5 | 2.54× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,253.0 | 1,281.5 | 2.54× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,758.0 | 3,844.0 | 2.54× faster |
| 2D vector negation | pre-existing rows | 204.4 | 80.5 | 2.54× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,253.0 | 1,281.0 | 2.54× faster |
| integer operator.absolute | 3 elements, int64 | 207.3 | 81.6 | 2.54× faster |
| round.decimals | 1,024 elements | 1,862.0 | 732.5 | 2.54× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 1,846.6 | 725.8 | 2.54× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,560.2 | 612.2 | 2.55× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,513.5 | 986.0 | 2.55× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,514.0 | 986.0 | 2.55× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,514.0 | 985.0 | 2.55× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,561.0 | 3,745.0 | 2.55× faster |
| vstack | 3 elements | 1,077.9 | 422.1 | 2.55× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 4,542.5 | 1,778.0 | 2.55× faster |
| Arguments: unique equal nan | 512 elements | 5,973.3 | 2,335.7 | 2.56× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,308.0 | 2,464.0 | 2.56× faster |
| Output reuse: greater equal | 8 × 3, float64 | 411.0 | 160.4 | 2.56× faster |
| where(condition): 2d | 512 × 2 | 4,137.5 | 1,614.5 | 2.56× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,857.0 | 3,844.0 | 2.56× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,857.0 | 3,844.0 | 2.56× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,021.0 | 788.0 | 2.56× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,774.0 | 690.1 | 2.57× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,082.6 | 421.1 | 2.57× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,774.0 | 690.0 | 2.57× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,774.0 | 690.0 | 2.57× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,774.0 | 690.0 | 2.57× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,774.0 | 690.0 | 2.57× faster |
| Arguments: ones like shape | 512 × 3, float64 | 992.2 | 385.9 | 2.57× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,774.1 | 690.0 | 2.57× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,645.0 | 4,140.0 | 2.57× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,777.0 | 691.0 | 2.57× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,774.5 | 690.0 | 2.57× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,775.0 | 690.0 | 2.57× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,774.5 | 689.5 | 2.57× faster |
| Output reuse: log | 512 × 3, float64 | 4,541.2 | 1,764.4 | 2.57× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,541.2 | 1,764.4 | 2.57× faster |
| full | 1,024 elements | 624.2 | 242.1 | 2.58× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,358.0 | 2,464.0 | 2.58× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,055.5 | 1,183.0 | 2.58× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,695.0 | 4,140.0 | 2.58× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 1,836.7 | 710.9 | 2.58× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,111.0 | 2,365.0 | 2.58× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,448.0 | 4,041.0 | 2.59× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,448.5 | 4,041.0 | 2.59× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 1,915.7 | 740.6 | 2.59× faster |
| log | 1,024 elements | 3,087.8 | 1,193.7 | 2.59× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,337.1 | 1,676.0 | 2.59× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,463.0 | 3,647.5 | 2.59× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,463.0 | 3,647.5 | 2.59× faster |
| bool | scalar 3 | 161.4 | 62.2 | 2.59× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,567.5 | 988.0 | 2.60× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,562.5 | 986.0 | 2.60× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,563.0 | 986.0 | 2.60× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,563.0 | 986.0 | 2.60× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,563.0 | 986.0 | 2.60× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,563.0 | 985.0 | 2.60× faster |
| bool | scalar 1,024 | 161.9 | 62.2 | 2.60× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,160.5 | 2,366.0 | 2.60× faster |
| shape | 3 elements | 185.5 | 71.2 | 2.61× faster |
| radians | 1,024 elements | 999.3 | 383.2 | 2.61× faster |
| shape | 1,024 elements | 184.5 | 70.7 | 2.61× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,351.0 | 1,282.0 | 2.61× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,351.0 | 1,282.0 | 2.61× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,357.0 | 1,284.0 | 2.61× faster |
| Output reuse: sin | 512 × 3, float64 | 5,032.4 | 1,924.8 | 2.61× faster |
| diag | 3 elements | 656.8 | 251.2 | 2.61× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,352.0 | 1,282.0 | 2.61× faster |
| integer operator.invert | 1,024 elements, int64 | 391.7 | 149.7 | 2.62× faster |
| Output reuse: floor divide | 512 × 3, float64 | 6,125.2 | 2,335.8 | 2.62× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,070.0 | 789.0 | 2.62× faster |
| Array method: prod | 3 elements | 398.6 | 151.9 | 2.62× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,070.0 | 788.5 | 2.63× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,070.0 | 788.0 | 2.63× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,070.0 | 788.0 | 2.63× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,070.0 | 788.0 | 2.63× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,070.0 | 788.0 | 2.63× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,070.0 | 788.0 | 2.63× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,070.0 | 788.0 | 2.63× faster |
| deg2rad | 1,024 elements | 1,000.7 | 380.8 | 2.63× faster |
| integer abs | 3 elements, int64 | 215.1 | 81.8 | 2.63× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,002.2 | 380.9 | 2.63× faster |
| transpose | 16 × 64 | 262.7 | 99.8 | 2.63× faster |
| diagonal | 32 × 32 | 427.6 | 162.4 | 2.63× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,717.0 | 2,169.0 | 2.64× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,858.0 | 1,084.0 | 2.64× faster |
| array equiv | 1,024 elements | 1,150.1 | 436.2 | 2.64× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,717.0 | 2,168.0 | 2.64× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,717.0 | 2,168.0 | 2.64× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 246.2 | 93.3 | 2.64× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,152.0 | 3,844.0 | 2.64× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,647.0 | 1,380.0 | 2.64× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,647.0 | 1,380.0 | 2.64× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,647.0 | 1,380.0 | 2.64× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,647.0 | 1,380.0 | 2.64× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,647.0 | 1,379.0 | 2.64× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,612.0 | 986.0 | 2.65× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,366.0 | 888.0 | 2.66× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 10,251.0 | 3,844.0 | 2.67× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,054.0 | 770.2 | 2.67× faster |
| transpose | 1 × 3 | 268.2 | 100.3 | 2.67× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,815.5 | 2,169.0 | 2.68× faster |
| sinh | 1,024 elements | 5,500.2 | 2,050.5 | 2.68× faster |
| round.decimals | 3 elements | 1,401.3 | 522.4 | 2.68× faster |
| 3D vector addition | pre-existing rows | 221.4 | 82.5 | 2.68× faster |
| Arguments: index range | 512 × 3, float64 | 14,627.6 | 5,443.4 | 2.69× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,350.0 | 3,845.0 | 2.69× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,350.0 | 3,844.5 | 2.69× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,505.0 | 2,415.0 | 2.69× faster |
| reshape | 3 elements | 533.4 | 198.0 | 2.69× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,111.0 | 2,267.0 | 2.70× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,112.0 | 2,267.0 | 2.70× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,024.4 | 750.5 | 2.70× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,666.0 | 988.0 | 2.70× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,661.0 | 986.0 | 2.70× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,661.0 | 986.0 | 2.70× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,661.0 | 986.0 | 2.70× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,322.0 | 1,971.5 | 2.70× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,662.0 | 986.0 | 2.70× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,662.0 | 986.0 | 2.70× faster |
| diagonal | 1 × 3 | 440.7 | 162.9 | 2.71× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,407.0 | 2,366.0 | 2.71× faster |
| sin out | 512 elements | 1,925.6 | 711.0 | 2.71× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,153.0 | 3,746.0 | 2.71× faster |
| Output reuse: sinh | 512 × 3, float64 | 8,350.6 | 3,077.6 | 2.71× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,873.0 | 690.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,873.0 | 690.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,873.0 | 690.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,873.0 | 690.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,873.0 | 690.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,873.0 | 690.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,873.0 | 690.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,873.0 | 690.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,873.0 | 690.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,873.0 | 690.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,873.0 | 690.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,873.0 | 690.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,873.0 | 690.0 | 2.71× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,873.0 | 690.0 | 2.71× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,873.0 | 690.0 | 2.71× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,873.0 | 690.0 | 2.71× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,873.0 | 690.0 | 2.71× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,873.0 | 690.0 | 2.71× faster |
| arctan2 | 1,024 elements | 7,088.6 | 2,605.3 | 2.72× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,962.0 | 1,086.0 | 2.73× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,962.0 | 1,086.0 | 2.73× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,957.0 | 1,084.0 | 2.73× faster |
| ones | 1,024 elements | 655.8 | 240.4 | 2.73× faster |
| around.decimals | 3 elements | 1,422.3 | 520.9 | 2.73× faster |
| 2D vector addition | pre-existing rows | 222.0 | 81.3 | 2.73× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,547.0 | 3,844.0 | 2.74× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,815.0 | 2,119.0 | 2.74× faster |
| eye | 32 × 32 | 859.8 | 313.3 | 2.74× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,816.0 | 2,119.0 | 2.74× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,152.5 | 3,696.5 | 2.75× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,168.5 | 789.0 | 2.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,258.0 | 1,185.0 | 2.75× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,253.0 | 1,183.0 | 2.75× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,506.0 | 2,366.0 | 2.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,259.0 | 1,185.0 | 2.75× faster |
| in-place mod | 1,024 elements | 2,205.0 | 801.0 | 2.75× faster |
| Output reuse: sum | 512 × 3, float64 | 4,090.1 | 1,483.7 | 2.76× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 10,054.0 | 3,647.0 | 2.76× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 13,997.0 | 5,076.0 | 2.76× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,405.4 | 872.1 | 2.76× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,717.0 | 2,070.0 | 2.76× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,350.0 | 3,746.0 | 2.76× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,774.0 | 641.0 | 2.77× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,774.0 | 641.0 | 2.77× faster |
| divmod | 3 elements | 470.0 | 169.8 | 2.77× faster |
| 2D vector unary plus | pre-existing rows | 227.7 | 82.1 | 2.77× faster |
| full like | 1,024 elements | 727.5 | 261.7 | 2.78× faster |
| outer | 1,024 elements | 5,448.6 | 1,956.7 | 2.78× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,922.0 | 690.0 | 2.79× faster |
| eye | 2 × 2 | 648.2 | 232.6 | 2.79× faster |
| Output reuse: right shift | 8 × 3, int64 | 461.1 | 165.4 | 2.79× faster |
| Output reuse: left shift | 8 × 3, int64 | 461.2 | 165.4 | 2.79× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,302.0 | 1,182.5 | 2.79× faster |
| Output reuse: logical not | 512 × 3, float64 | 842.1 | 300.8 | 2.80× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,519.0 | 1,971.0 | 2.80× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,519.9 | 1,971.0 | 2.80× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,520.0 | 1,971.0 | 2.80× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,070.0 | 739.0 | 2.80× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,070.0 | 739.0 | 2.80× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,760.0 | 985.0 | 2.80× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 10,498.0 | 3,746.0 | 2.80× faster |
| Output reuse: positive | 512 × 3, float64 | 731.8 | 260.7 | 2.81× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,815.0 | 2,070.0 | 2.81× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,663.7 | 591.4 | 2.81× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,736.7 | 972.4 | 2.81× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,055.0 | 1,085.0 | 2.82× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,055.0 | 1,085.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,056.0 | 1,085.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,056.0 | 1,085.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,056.0 | 1,085.0 | 2.82× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,055.0 | 1,084.5 | 2.82× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,056.0 | 1,084.5 | 2.82× faster |
| Output reuse: clip | 8 × 3, float64 | 1,243.1 | 441.1 | 2.82× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,055.0 | 1,084.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,056.0 | 1,084.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,056.0 | 1,084.0 | 2.82× faster |
| 2D vector component-wise multiplication | pre-existing rows | 221.4 | 78.4 | 2.82× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,569.0 | 1,971.0 | 2.83× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,407.0 | 2,267.0 | 2.83× faster |
| 3D vector subtraction | pre-existing rows | 221.9 | 78.5 | 2.83× faster |
| 3D vector component-wise multiplication | pre-existing rows | 222.3 | 78.6 | 2.83× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,679.0 | 593.0 | 2.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,357.0 | 1,185.0 | 2.83× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,352.0 | 1,183.0 | 2.83× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,514.0 | 887.0 | 2.83× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,337.0 | 1,528.0 | 2.84× faster |
| 2D vector subtraction | pre-existing rows | 220.9 | 77.8 | 2.84× faster |
| Arguments: take clip | 8 × 3, float64 | 711.6 | 250.6 | 2.84× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,647.0 | 1,282.0 | 2.84× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 3,653.0 | 1,284.0 | 2.85× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,647.0 | 1,281.0 | 2.85× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,647.0 | 1,281.0 | 2.85× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,647.0 | 1,281.0 | 2.85× faster |
| Array method: any | 3 elements | 616.1 | 216.1 | 2.85× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 10,399.0 | 3,647.0 | 2.85× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 1,915.7 | 671.5 | 2.85× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,971.0 | 690.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,971.0 | 690.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,971.0 | 690.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,971.0 | 690.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,971.0 | 690.0 | 2.86× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,942.5 | 1,380.0 | 2.86× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,957.0 | 1,035.0 | 2.86× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,914.0 | 2,070.0 | 2.86× faster |
| bitwise invert | 1,024 elements | 441.5 | 154.5 | 2.86× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,975.0 | 691.0 | 2.86× faster |
| ceil | 3 elements | 217.3 | 75.9 | 2.86× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,210.0 | 2,168.0 | 2.86× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,246.0 | 1,481.0 | 2.87× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,246.5 | 1,481.0 | 2.87× faster |
| logical xor | 1,024 elements | 726.3 | 253.1 | 2.87× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 461.1 | 160.4 | 2.87× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 461.2 | 160.4 | 2.88× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,267.0 | 788.0 | 2.88× faster |
| fmin.different | 3 elements | 208.1 | 72.2 | 2.88× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,598.9 | 1,248.1 | 2.88× faster |
| all | 1,024 elements | 1,098.9 | 380.8 | 2.89× faster |
| sort | 3 elements, non-monotonic | 481.8 | 166.9 | 2.89× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,563.0 | 887.0 | 2.89× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,563.0 | 887.0 | 2.89× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,110.0 | 4,534.0 | 2.89× faster |
| count nonzero | 3 elements | 193.0 | 66.7 | 2.89× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,421.5 | 1,873.0 | 2.89× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,716.0 | 938.0 | 2.90× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,864.0 | 988.0 | 2.90× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,560.3 | 538.2 | 2.90× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,859.0 | 986.0 | 2.90× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,859.0 | 986.0 | 2.90× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,859.0 | 985.5 | 2.90× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,159.0 | 4,534.0 | 2.90× faster |
| Output reuse: stack | 8 × 3, float64 | 1,483.7 | 511.2 | 2.90× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,859.0 | 985.0 | 2.90× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 425.2 | 146.4 | 2.90× faster |
| flip | 1,024 elements | 352.4 | 121.3 | 2.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,160.0 | 1,086.5 | 2.91× faster |
| take | 1,024 elements | 1,120.0 | 385.0 | 2.91× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,154.5 | 1,084.0 | 2.91× faster |
| flip | 3 elements | 354.5 | 121.8 | 2.91× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,155.0 | 1,084.0 | 2.91× faster |
| stack | 1,024 elements | 1,548.9 | 531.9 | 2.91× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,209.0 | 4,534.0 | 2.91× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,450.0 | 1,183.0 | 2.92× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,488.5 | 2,566.4 | 2.92× faster |
| array equiv | 3 elements | 924.0 | 316.3 | 2.92× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,873.0 | 641.0 | 2.92× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,766.0 | 1,972.0 | 2.92× faster |
| nanmin | 1,024 elements, finite/NaN | 1,532.6 | 523.9 | 2.93× faster |
| nanmax | 1,024 elements, finite/NaN | 1,531.1 | 522.9 | 2.93× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,011.0 | 4,435.0 | 2.93× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,011.0 | 4,435.0 | 2.93× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,337.0 | 1,478.0 | 2.93× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 471.1 | 160.4 | 2.94× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 330.5 | 112.4 | 2.94× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,834.1 | 621.5 | 2.95× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,352.0 | 1,133.5 | 2.96× faster |
| Arguments: interp period | 512 elements | 8,213.3 | 2,776.8 | 2.96× faster |
| Arguments: index tuple | 512 × 3, float64 | 922.1 | 310.8 | 2.97× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,160.5 | 2,070.0 | 2.98× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,308.5 | 2,119.0 | 2.98× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,775.0 | 592.0 | 3.00× faster |
| intp | scalar 3 | 185.0 | 61.7 | 3.00× faster |
| Output reuse: std | 512 × 3, float64 | 12,536.0 | 4,180.4 | 3.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,957.0 | 986.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,957.0 | 986.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,548.0 | 1,183.0 | 3.00× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 2,962.0 | 987.5 | 3.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,070.0 | 690.1 | 3.00× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,011.0 | 4,337.5 | 3.00× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,209.5 | 2,070.0 | 3.00× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,834.1 | 611.4 | 3.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,070.0 | 690.0 | 3.00× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,070.0 | 690.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,401.0 | 1,133.5 | 3.00× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,844.0 | 1,281.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,253.0 | 1,084.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,253.0 | 1,084.0 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,253.0 | 1,084.0 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,253.0 | 1,084.0 | 3.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,074.0 | 691.0 | 3.00× faster |
| random.randint | 1,024 elements | 7,626.8 | 2,539.3 | 3.00× faster |
| trace | 32 × 32 | 660.8 | 219.6 | 3.01× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 12,765.0 | 4,238.0 | 3.01× faster |
| int64 | scalar 3 | 184.5 | 61.2 | 3.01× faster |
| intp | scalar 1,024 | 185.5 | 61.2 | 3.03× faster |
| Arguments: index tuple | 8 × 3, float64 | 942.1 | 310.7 | 3.03× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,041.0 | 1,331.0 | 3.04× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,649.1 | 543.1 | 3.04× faster |
| Output reuse: right shift | 512 × 3, int64 | 822.0 | 270.6 | 3.04× faster |
| Arguments: take wrap | 8 × 3, float64 | 731.6 | 240.6 | 3.04× faster |
| Array method: sum | 1,024 elements | 453.9 | 149.1 | 3.04× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 12,912.0 | 4,239.0 | 3.05× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,154.0 | 1,035.0 | 3.05× faster |
| int64 | scalar 1,024 | 186.5 | 61.2 | 3.05× faster |
| arange | 1,024 elements | 532.5 | 174.7 | 3.05× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,716.0 | 889.0 | 3.06× faster |
| Arguments: index range | 8 × 3, float64 | 1,287.9 | 421.1 | 3.06× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 1,752.8 | 572.7 | 3.06× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,415.0 | 788.0 | 3.06× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,119.0 | 690.0 | 3.07× faster |
| Output reuse: left shift | 512 × 3, int64 | 832.0 | 270.7 | 3.07× faster |
| positive | 1,024 elements | 513.3 | 166.9 | 3.08× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,971.0 | 640.5 | 3.08× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,647.0 | 1,183.0 | 3.08× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,647.0 | 1,183.0 | 3.08× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,647.0 | 1,183.0 | 3.08× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,351.0 | 1,085.0 | 3.09× faster |
| squeeze | 1 × 3 | 240.1 | 77.7 | 3.09× faster |
| integer operator.power | 1,024 elements, int64 | 1,282.8 | 415.0 | 3.09× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,351.0 | 1,084.0 | 3.09× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,351.0 | 1,084.0 | 3.09× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,351.5 | 1,084.0 | 3.09× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,352.0 | 1,084.0 | 3.09× faster |
| integer power | 1,024 elements, int64 | 1,260.5 | 405.6 | 3.11× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,765.0 | 889.0 | 3.11× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,765.0 | 889.0 | 3.11× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,765.0 | 889.0 | 3.11× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,520.0 | 1,774.5 | 3.11× faster |
| integer pow | 1,024 elements, int64 | 1,258.9 | 404.5 | 3.11× faster |
| matmul | 3 elements | 387.2 | 124.4 | 3.11× faster |
| array equal | 3 elements | 735.5 | 236.1 | 3.12× faster |
| Arguments: std dtype | 512 × 3, float64 | 12,743.4 | 4,090.1 | 3.12× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 1,817.0 | 582.6 | 3.12× faster |
| trace | 1 × 3 | 650.7 | 208.6 | 3.12× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,464.0 | 789.0 | 3.12× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,145.4 | 366.7 | 3.12× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,464.0 | 788.5 | 3.12× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,928.0 | 1,577.0 | 3.12× faster |
| Array protocol: iter | 3 int64 elements | 384.9 | 122.9 | 3.13× faster |
| Arguments: std correction | 512 × 3, float64 | 12,723.4 | 4,060.1 | 3.13× faster |
| where | 3 elements | 424.6 | 135.3 | 3.14× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,168.0 | 690.0 | 3.14× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,169.0 | 690.0 | 3.14× faster |
| frombuffer.offset | 1,024 elements | 359.5 | 114.3 | 3.15× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,009.9 | 1,273.2 | 3.15× faster |
| Arguments: std ddof | 512 × 3, float64 | 12,788.5 | 4,060.0 | 3.15× faster |
| Array method: any | 1,024 elements | 739.5 | 234.1 | 3.16× faster |
| fliplr | 1,024 elements | 282.3 | 89.2 | 3.16× faster |
| Arguments: full like shape | 8 × 3, float64 | 761.7 | 240.6 | 3.17× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,746.0 | 1,183.0 | 3.17× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,746.0 | 1,183.0 | 3.17× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,746.0 | 1,182.5 | 3.17× faster |
| isneginf | 1,024 elements | 954.6 | 301.3 | 3.17× faster |
| frombuffer.offset | 3 elements | 361.5 | 113.8 | 3.18× faster |
| fliplr | 3 elements | 285.3 | 89.7 | 3.18× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,450.0 | 1,084.0 | 3.18× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,540.4 | 483.8 | 3.18× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,545.4 | 483.9 | 3.19× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,370.0 | 741.0 | 3.20× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,160.0 | 988.0 | 3.20× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,154.0 | 986.0 | 3.20× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,154.0 | 986.0 | 3.20× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 420.7 | 131.4 | 3.20× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,795.0 | 1,183.0 | 3.21× faster |
| Output reuse: argmax | 8 × 3, float64 | 691.7 | 215.5 | 3.21× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,125.7 | 350.6 | 3.21× faster |
| count nonzero | 1,024 elements | 435.2 | 135.4 | 3.21× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,218.0 | 690.0 | 3.21× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 1,747.9 | 543.1 | 3.22× faster |
| linspace: dtype=float64 | 512 samples | 2,829.1 | 878.8 | 3.22× faster |
| flatnonzero | 3 elements | 640.7 | 199.0 | 3.22× faster |
| Array protocol: repr | 1,024 int64 elements | 14,735.2 | 4,575.3 | 3.22× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 776.7 | 240.6 | 3.23× faster |
| stack | 3 elements | 1,137.2 | 351.6 | 3.23× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 876.9 | 270.7 | 3.24× faster |
| argmax | 1,024 elements | 911.4 | 280.8 | 3.25× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,844.0 | 1,183.0 | 3.25× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,844.0 | 1,183.0 | 3.25× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 3,844.5 | 1,183.0 | 3.25× faster |
| diff | 1,024 elements | 1,381.7 | 422.6 | 3.27× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,082.6 | 330.8 | 3.27× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,549.0 | 1,084.0 | 3.27× faster |
| ix  | 1,024 elements | 1,449.8 | 441.9 | 3.28× faster |
| random.rand | 3 elements | 373.6 | 113.8 | 3.28× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,253.0 | 986.0 | 3.30× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,253.0 | 986.0 | 3.30× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,253.0 | 985.0 | 3.30× faster |
| Output reuse: log10 | 512 × 3, float64 | 6,491.0 | 1,964.8 | 3.30× faster |
| broadcast arrays | 1,024 elements | 923.0 | 278.2 | 3.32× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 439.6 | 132.4 | 3.32× faster |
| moveaxis | 16 × 64 | 1,696.5 | 510.4 | 3.32× faster |
| Output reuse: remainder | 512 × 3, float64 | 6,065.0 | 1,824.5 | 3.32× faster |
| 2D vector addition | indexed row, tuple as left operand | 436.5 | 131.3 | 3.32× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 433.2 | 130.3 | 3.32× faster |
| Arguments: ones like shape | 8 × 3, float64 | 766.7 | 230.6 | 3.32× faster |
| Array method: prod | 1,024 elements | 1,416.8 | 425.6 | 3.33× faster |
| 2D vector addition | indexed row, tuple as right operand | 433.2 | 130.0 | 3.33× faster |
| Arguments: searchsorted right | 512 elements | 701.5 | 210.5 | 3.33× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,450.0 | 1,035.0 | 3.33× faster |
| Output reuse: argmin | 8 × 3, float64 | 701.7 | 210.5 | 3.33× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,957.0 | 887.0 | 3.33× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 427.6 | 128.0 | 3.34× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 428.9 | 128.1 | 3.35× faster |
| normalize | 1,024 elements | 1,842.0 | 548.3 | 3.36× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,647.0 | 1,084.0 | 3.36× faster |
| integer mod | 1,024 elements, int64 | 1,374.7 | 408.4 | 3.37× faster |
| Array method: sum | 3 elements | 307.2 | 91.2 | 3.37× faster |
| cumprod | 1,024 elements | 3,749.0 | 1,112.1 | 3.37× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 448.8 | 133.1 | 3.37× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 440.6 | 130.3 | 3.38× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,337.0 | 1,281.0 | 3.39× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,397.4 | 412.7 | 3.39× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,351.0 | 986.0 | 3.40× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,027.0 | 1,479.0 | 3.40× faster |
| Output reuse: mean | 512 × 3, float64 | 5,077.5 | 1,493.7 | 3.40× faster |
| rollaxis | 1 × 3 | 431.2 | 126.8 | 3.40× faster |
| moveaxis | 1 × 3 | 1,734.1 | 509.9 | 3.40× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,352.0 | 985.0 | 3.40× faster |
| 3D vector addition | indexed row, tuple as left operand | 450.0 | 131.9 | 3.41× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 13,799.0 | 4,042.0 | 3.41× faster |
| Arguments: fromiter count | 512 Python integers | 5,973.3 | 1,744.4 | 3.42× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,740.0 | 1,383.0 | 3.43× faster |
| identity | 32 × 32 | 1,187.7 | 346.4 | 3.43× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,366.0 | 690.0 | 3.43× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,370.0 | 691.0 | 3.43× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 4,740.0 | 1,382.0 | 3.43× faster |
| mod | 1,024 elements | 4,115.5 | 1,198.6 | 3.43× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,937.0 | 1,432.0 | 3.45× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 454.4 | 131.8 | 3.45× faster |
| 3D vector addition | indexed row, tuple as right operand | 451.0 | 130.7 | 3.45× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 452.5 | 131.1 | 3.45× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 445.1 | 128.7 | 3.46× faster |
| Arguments: clip aliases | 512 × 3, float64 | 1,874.2 | 541.3 | 3.46× faster |
| ix  | 3 elements | 1,453.6 | 419.8 | 3.46× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,125.0 | 1,479.0 | 3.47× faster |
| broadcast arrays | 3 elements | 966.1 | 278.2 | 3.47× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,573.5 | 451.1 | 3.49× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,481.3 | 424.6 | 3.49× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 445.3 | 127.3 | 3.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,140.0 | 1,183.0 | 3.50× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,140.0 | 1,183.0 | 3.50× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,520.0 | 1,577.0 | 3.50× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 4,838.0 | 1,382.0 | 3.50× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,450.0 | 985.5 | 3.50× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,450.0 | 985.0 | 3.50× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,450.0 | 985.0 | 3.50× faster |
| vecdot | 3 elements | 346.4 | 98.8 | 3.51× faster |
| meshgrid | two 32-element vectors | 6,740.6 | 1,919.6 | 3.51× faster |
| diff | 3 elements | 1,190.2 | 338.4 | 3.52× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 1,807.1 | 513.5 | 3.52× faster |
| Output reuse: argmax | 512 × 3, float64 | 1,834.6 | 521.3 | 3.52× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,290.6 | 1,213.0 | 3.54× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,535.0 | 1,281.0 | 3.54× faster |
| 3D vector subtraction | existing row, tuple as right operand | 376.5 | 106.3 | 3.54× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 551.3 | 155.4 | 3.55× faster |
| integer operator.matmul | 3 elements, int64 | 394.3 | 111.1 | 3.55× faster |
| remainder | 1,024 elements | 4,150.5 | 1,166.7 | 3.56× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 345.5 | 97.1 | 3.56× faster |
| log10 | 1,024 elements | 4,593.3 | 1,287.4 | 3.57× faster |
| ravel multi index | 3 elements | 522.9 | 146.4 | 3.57× faster |
| integer divide | 3 elements, int64 | 439.8 | 123.1 | 3.57× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,351.0 | 937.0 | 3.58× faster |
| Arguments: diff order axis | 512 × 3, float64 | 4,855.8 | 1,353.3 | 3.59× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 721.6 | 200.5 | 3.60× faster |
| linspace: retstep=True | 512 samples | 2,636.6 | 730.7 | 3.61× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,213.0 | 335.8 | 3.61× faster |
| 3D vector subtraction | existing row, tuple as left operand | 372.4 | 102.8 | 3.62× faster |
| linspace: dtype=bool | 512 samples | 3,081.0 | 849.2 | 3.63× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,036.0 | 1,383.0 | 3.64× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,085.2 | 571.4 | 3.65× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,208.0 | 330.8 | 3.65× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,075.1 | 1,112.8 | 3.66× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,168.5 | 592.0 | 3.66× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,253.0 | 888.0 | 3.66× faster |
| ones like | 1,024 elements | 898.9 | 245.2 | 3.67× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,520.7 | 414.7 | 3.67× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,090.1 | 1,112.8 | 3.68× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,032.3 | 280.7 | 3.68× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 360.2 | 97.7 | 3.69× faster |
| integer true divide | 3 elements, int64 | 454.4 | 123.0 | 3.69× faster |
| 2D vector addition | existing row, tuple as left operand | 358.2 | 96.9 | 3.70× faster |
| linspace: dtype=int64 | 512 samples | 3,431.5 | 928.2 | 3.70× faster |
| squared distance | 1,024 elements | 1,075.4 | 290.8 | 3.70× faster |
| fromiter | 1,024 elements | 12,327.3 | 3,326.0 | 3.71× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,563.0 | 690.0 | 3.71× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,308.0 | 889.0 | 3.72× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,042.0 | 1,084.0 | 3.73× faster |
| Output reuse: round | 512 × 3, float64 | 1,012.5 | 270.7 | 3.74× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,293.6 | 345.6 | 3.74× faster |
| zeros like: dtype=bool | 512 elements | 740.6 | 197.5 | 3.75× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 368.9 | 98.3 | 3.75× faster |
| where | 1,024 elements | 915.5 | 243.4 | 3.76× faster |
| zeros like: dtype=bool | 8 elements | 706.0 | 187.6 | 3.76× faster |
| 2D vector subtraction | existing row, tuple as right operand | 358.9 | 95.3 | 3.77× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,473.6 | 391.0 | 3.77× faster |
| identity | 2 × 2 | 954.6 | 253.2 | 3.77× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,351.5 | 888.0 | 3.77× faster |
| take | 3 elements | 583.1 | 154.4 | 3.78× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,352.0 | 887.0 | 3.78× faster |
| rollaxis | 16 × 64 | 502.3 | 132.9 | 3.78× faster |
| 2D vector addition | existing row, tuple as right operand | 361.6 | 95.6 | 3.78× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 368.1 | 97.1 | 3.79× faster |
| linalg.norm | 1,024 elements | 1,012.6 | 266.1 | 3.81× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 10,152.0 | 2,661.0 | 3.82× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 10,153.0 | 2,661.0 | 3.82× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 8,279.5 | 2,168.0 | 3.82× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 5,973.3 | 1,563.9 | 3.82× faster |
| matmul | 1,024 elements | 747.3 | 194.9 | 3.83× faster |
| Arguments: searchsorted right | 8 elements | 771.7 | 200.5 | 3.85× faster |
| Output reuse: nanmax | 512 × 3, float64 | 7,719.0 | 2,005.0 | 3.85× faster |
| hstack | 1,024 elements | 1,164.8 | 301.9 | 3.86× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,451.6 | 375.3 | 3.87× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 358.5 | 92.5 | 3.88× faster |
| Array method: all | 3 elements | 526.0 | 135.6 | 3.88× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 359.7 | 92.6 | 3.88× faster |
| rad2deg | 1,024 elements | 1,000.1 | 257.3 | 3.89× faster |
| integer true divide | 1,024 elements, int64 | 1,026.6 | 264.1 | 3.89× faster |
| zeros like: dtype=int | 8 elements | 691.3 | 177.8 | 3.89× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,450.0 | 887.0 | 3.89× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,450.0 | 887.0 | 3.89× faster |
| 3D vector addition | existing row, tuple as right operand | 374.4 | 96.1 | 3.90× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 8,477.0 | 2,169.0 | 3.91× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 4,319.7 | 1,102.7 | 3.92× faster |
| broadcast shapes | 3 elements | 920.0 | 234.6 | 3.92× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,448.0 | 2,661.0 | 3.93× faster |
| integer remainder | 1,024 elements, int64 | 1,618.7 | 411.8 | 3.93× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 4,349.7 | 1,102.7 | 3.94× faster |
| zeros like: dtype=float | 8 elements | 701.1 | 177.7 | 3.95× faster |
| integer divide | 1,024 elements, int64 | 1,027.8 | 259.8 | 3.96× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 371.0 | 93.4 | 3.97× faster |
| integer operator.true divide | 3 elements, int64 | 471.5 | 118.6 | 3.98× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 378.1 | 95.1 | 3.98× faster |
| isposinf | 1,024 elements | 1,192.7 | 299.3 | 3.98× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 10,251.5 | 2,563.0 | 4.00× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,563.0 | 640.5 | 4.00× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,287.9 | 320.8 | 4.01× faster |
| Output reuse: var | 512 × 3, float64 | 12,195.1 | 3,027.5 | 4.03× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,955.2 | 483.9 | 4.04× faster |
| Array protocol: reversed | 1,024 int64 elements | 18,857.1 | 4,660.8 | 4.05× faster |
| degrees | 1,024 elements | 1,003.4 | 246.2 | 4.08× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,233.5 | 1,284.0 | 4.08× faster |
| repeat | 1,024 elements | 1,600.3 | 392.6 | 4.08× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,462.7 | 847.1 | 4.09× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,444.0 | 597.4 | 4.09× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,041.0 | 986.0 | 4.10× faster |
| unique: return index | 512 elements | 7,164.2 | 1,747.8 | 4.10× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,540.4 | 375.3 | 4.10× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,647.0 | 887.0 | 4.11× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,450.0 | 838.0 | 4.12× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,058.3 | 256.3 | 4.13× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,859.0 | 690.0 | 4.14× faster |
| Output reuse: logical or | 8 × 3, float64 | 852.1 | 205.5 | 4.15× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,137.0 | 751.9 | 4.17× faster |
| Output reuse: amax | 512 × 3, float64 | 7,278.0 | 1,744.3 | 4.17× faster |
| broadcast to | 3 elements | 1,624.4 | 388.5 | 4.18× faster |
| ptp | 1,024 elements | 1,351.1 | 322.9 | 4.18× faster |
| expand dims | 1,024 elements | 1,228.3 | 293.3 | 4.19× faster |
| Arguments: var correction | 512 × 3, float64 | 12,282.4 | 2,927.3 | 4.20× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,659.0 | 395.0 | 4.20× faster |
| Arguments: var ddof | 512 × 3, float64 | 12,342.5 | 2,937.2 | 4.20× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,943.0 | 936.5 | 4.21× faster |
| Array protocol: iter | 1,024 int64 elements | 19,226.0 | 4,563.1 | 4.21× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,421.0 | 1,282.0 | 4.23× faster |
| broadcast to | 1,024 elements | 1,625.9 | 384.5 | 4.23× faster |
| Arguments: var dtype | 512 × 3, float64 | 12,317.5 | 2,897.1 | 4.25× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 9,659.5 | 2,267.0 | 4.26× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,308.0 | 1,479.0 | 4.27× faster |
| Arguments: index memoryview | 512 × 3, float64 | 3,778.5 | 882.2 | 4.28× faster |
| full | 3 elements | 417.1 | 97.3 | 4.29× faster |
| 2D vector subtraction | existing row, tuple as left operand | 418.2 | 97.4 | 4.29× faster |
| linspace: endpoint=False | 512 samples | 2,468.7 | 572.7 | 4.31× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 8,083.0 | 1,872.0 | 4.32× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 25,546.1 | 5,915.0 | 4.32× faster |
| full like | 3 elements | 531.9 | 122.8 | 4.33× faster |
| array split | 1,024 elements | 3,761.1 | 868.3 | 4.33× faster |
| Output reuse: prod | 512 × 3, float64 | 3,699.1 | 852.1 | 4.34× faster |
| zeros like: dtype=int | 512 elements | 859.1 | 197.4 | 4.35× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 8,181.0 | 1,873.0 | 4.37× faster |
| around | 1,024 elements | 762.5 | 174.5 | 4.37× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 22,060.4 | 5,046.1 | 4.37× faster |
| operator.matmul | 3 elements | 372.5 | 85.2 | 4.37× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,450.0 | 788.5 | 4.38× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,450.0 | 788.0 | 4.38× faster |
| unique with inverse indices | 512 elements, int64, reversed | 9,955.0 | 2,267.0 | 4.39× faster |
| 3D vector addition | existing row, tuple as left operand | 433.2 | 98.4 | 4.40× faster |
| cumsum | 1,024 elements | 3,826.8 | 867.8 | 4.41× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 8,279.0 | 1,873.0 | 4.42× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,140.0 | 936.0 | 4.42× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 25,941.1 | 5,840.9 | 4.44× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 1,975.0 | 444.4 | 4.44× faster |
| meshgrid | two 3-element vectors | 6,173.5 | 1,384.7 | 4.46× faster |
| clip | 1,024 elements | 1,397.7 | 313.3 | 4.46× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,073.7 | 464.1 | 4.47× faster |
| interp | 3 elements | 474.3 | 105.8 | 4.48× faster |
| 2D vector cross product | pre-existing rows | 280.7 | 62.4 | 4.50× faster |
| vecdot | 1,024 elements | 719.4 | 159.9 | 4.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,548.0 | 788.0 | 4.50× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,548.5 | 788.0 | 4.50× faster |
| interp.unordered | 3 elements | 477.8 | 105.8 | 4.52× faster |
| zeros like: dtype=float | 512 elements | 849.2 | 187.6 | 4.53× faster |
| split | 1,024 elements | 4,219.8 | 932.0 | 4.53× faster |
| Output reuse: round | 8 × 3, float64 | 681.7 | 150.4 | 4.53× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 10,054.0 | 2,218.0 | 4.53× faster |
| repeat | 3 elements | 543.5 | 119.8 | 4.54× faster |
| expand dims | 3 elements | 1,340.1 | 294.8 | 4.55× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 22,820.7 | 5,016.4 | 4.55× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 898.6 | 197.5 | 4.55× faster |
| broadcast shapes | 1,024 elements | 910.9 | 200.0 | 4.55× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,042.0 | 887.0 | 4.56× faster |
| hypot | 1,024 elements | 3,559.7 | 777.0 | 4.58× faster |
| array split | 3 elements | 3,321.9 | 719.4 | 4.62× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,009.5 | 434.5 | 4.62× faster |
| array | 1,024 elements | 16,034.8 | 3,466.8 | 4.63× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,624.0 | 350.9 | 4.63× faster |
| split | 3 elements | 3,725.5 | 802.2 | 4.64× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,450.0 | 739.0 | 4.67× faster |
| argwhere | 1,024 elements | 2,937.7 | 625.4 | 4.70× faster |
| round | 1,024 elements | 741.7 | 157.8 | 4.70× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,064.1 | 862.1 | 4.71× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,283.2 | 270.7 | 4.74× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,548.5 | 325.8 | 4.75× faster |
| interp | 1,024 elements | 2,839.1 | 597.1 | 4.75× faster |
| 2D vector dot product | pre-existing rows | 295.8 | 62.0 | 4.77× faster |
| 3D vector dot product | pre-existing rows | 298.9 | 62.5 | 4.78× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,543.5 | 320.8 | 4.81× faster |
| operator.matmul | 1,024 elements | 746.0 | 154.9 | 4.82× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 10,448.5 | 2,169.0 | 4.82× faster |
| Arguments: array split axis | 8 × 3, float64 | 4,069.1 | 842.1 | 4.83× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,235.0 | 461.0 | 4.85× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,034.0 | 832.0 | 4.85× faster |
| prod | 1,024 elements | 1,901.1 | 390.5 | 4.87× faster |
| inner | 3 elements | 388.5 | 79.7 | 4.87× faster |
| Output reuse: logical xor | 8 × 3, float64 | 882.2 | 180.4 | 4.89× faster |
| dot | 3 elements | 308.2 | 62.9 | 4.90× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,132.5 | 230.5 | 4.91× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 2,814.3 | 572.7 | 4.91× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,401.0 | 690.0 | 4.93× faster |
| Array method: mean | 1,024 elements | 1,375.7 | 278.7 | 4.94× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,585.7 | 521.3 | 4.96× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,329.0 | 1,676.0 | 4.97× faster |
| Output reuse: prod | 8 × 3, float64 | 1,097.7 | 220.5 | 4.98× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,450.0 | 690.0 | 5.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,450.0 | 690.0 | 5.00× faster |
| Output reuse: logical and | 8 × 3, float64 | 902.2 | 180.4 | 5.00× faster |
| Output reuse: sum | 8 × 3, float64 | 1,152.9 | 230.5 | 5.00× faster |
| bincount | 1,024 elements | 1,062.9 | 212.1 | 5.01× faster |
| inner | 1,024 elements | 767.6 | 152.9 | 5.02× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,290.9 | 454.3 | 5.04× faster |
| dot | 1,024 elements | 674.3 | 133.0 | 5.07× faster |
| amin | 1,024 elements | 876.4 | 171.7 | 5.10× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,062.0 | 1,183.0 | 5.12× faster |
| Output reuse: isneginf | 8 × 3, float64 | 771.9 | 150.4 | 5.13× faster |
| nonzero | 1,024 elements | 1,943.7 | 378.0 | 5.14× faster |
| Output reuse: nanmin | 512 × 3, float64 | 7,729.1 | 1,493.7 | 5.17× faster |
| Output reuse: stack | 512 × 3, float64 | 4,816.9 | 927.3 | 5.19× faster |
| linalg.det | 32 × 32 | 5,472.6 | 1,044.3 | 5.24× faster |
| amax | 1,024 elements | 897.1 | 171.0 | 5.25× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,107.4 | 210.5 | 5.26× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 9,857.0 | 1,873.0 | 5.26× faster |
| flatnonzero | 1,024 elements | 2,262.6 | 429.6 | 5.27× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,172.0 | 601.5 | 5.27× faster |
| squared length | 1,024 elements | 698.6 | 131.9 | 5.30× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 9,956.0 | 1,873.0 | 5.32× faster |
| Output reuse: take | 8 × 3, float64 | 962.4 | 180.5 | 5.33× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,308.0 | 1,183.0 | 5.33× faster |
| Output reuse: amax | 8 × 3, float64 | 1,233.0 | 230.6 | 5.35× faster |
| Output reuse: take | 512 × 3, float64 | 2,100.2 | 391.0 | 5.37× faster |
| Output reuse: nansum | 512 × 3, float64 | 5,929.6 | 1,102.8 | 5.38× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,112.0 | 1,133.5 | 5.39× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,407.0 | 1,183.0 | 5.42× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,407.0 | 1,183.0 | 5.42× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,407.0 | 1,183.0 | 5.42× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 9,610.5 | 1,774.0 | 5.42× faster |
| 3D vector squared length | pre-existing rows | 325.1 | 60.0 | 5.42× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 10,153.0 | 1,873.0 | 5.42× faster |
| Output reuse: all | 8 × 3, float64 | 1,142.8 | 210.5 | 5.43× faster |
| squared length | 3 elements | 330.0 | 60.7 | 5.44× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,483.3 | 270.6 | 5.48× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,505.5 | 1,183.0 | 5.50× faster |
| Arguments: index memoryview | 8 × 3, float64 | 942.1 | 170.5 | 5.53× faster |
| Output reuse: amin | 8 × 3, float64 | 1,223.0 | 220.6 | 5.54× faster |
| Output reuse: any | 8 × 3, float64 | 1,167.9 | 210.5 | 5.55× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 10,448.0 | 1,873.0 | 5.58× faster |
| diagflat | 32 elements | 2,215.9 | 396.6 | 5.59× faster |
| argmin | 1,024 elements | 901.9 | 161.4 | 5.59× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,434.1 | 434.4 | 5.60× faster |
| 2D vector squared length | pre-existing rows | 332.6 | 59.3 | 5.61× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,111.0 | 1,085.0 | 5.63× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 10,054.0 | 1,774.0 | 5.67× faster |
| determinant | 32 × 32 | 6,075.2 | 1,071.6 | 5.67× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,709.2 | 300.8 | 5.68× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,305.8 | 404.9 | 5.69× faster |
| hstack | 3 elements | 801.5 | 140.7 | 5.70× faster |
| unique: return index | 8 elements | 2,369.9 | 414.7 | 5.71× faster |
| Array protocol: contains | 1,024 int64 elements | 983.8 | 172.1 | 5.72× faster |
| unique: return index, return counts, return inverse | 512 elements | 14,283.8 | 2,498.3 | 5.72× faster |
| Arguments: unique options | 512 elements | 14,221.7 | 2,486.1 | 5.72× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,726.7 | 822.0 | 5.75× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,330.5 | 404.9 | 5.76× faster |
| isclose | 1,024 elements | 8,746.9 | 1,510.0 | 5.79× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 10,349.0 | 1,775.0 | 5.83× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,096.1 | 187.6 | 5.84× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,766.0 | 985.5 | 5.85× faster |
| Output reuse: amin | 512 × 3, float64 | 7,283.0 | 1,238.1 | 5.88× faster |
| around | 3 elements | 619.7 | 105.3 | 5.89× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,594.0 | 270.7 | 5.89× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,816.0 | 986.0 | 5.90× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,816.0 | 986.0 | 5.90× faster |
| ones | 3 elements | 462.7 | 78.4 | 5.90× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,865.0 | 985.5 | 5.95× faster |
| ravel multi index | 1,024 elements | 3,291.3 | 553.0 | 5.95× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,592.1 | 434.5 | 5.97× faster |
| Array method: mean | 3 elements | 1,306.5 | 218.6 | 5.98× faster |
| Arguments: sort descending | 512 × 3, float64 | 5,973.3 | 982.4 | 6.08× faster |
| zeros like | 1,024 elements | 784.9 | 128.9 | 6.09× faster |
| linspace: dtype=float64 | 8 samples | 2,468.7 | 404.9 | 6.10× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 4,470.0 | 731.8 | 6.11× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,422.0 | 887.0 | 6.11× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,096.1 | 177.8 | 6.16× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,096.1 | 177.7 | 6.17× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,111.5 | 986.0 | 6.20× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,520.0 | 887.0 | 6.22× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 9,346.5 | 1,501.0 | 6.23× faster |
| outer | 3 elements | 937.0 | 150.4 | 6.23× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,160.5 | 986.0 | 6.25× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 9,163.8 | 1,466.4 | 6.25× faster |
| Output reuse: isposinf | 8 × 3, float64 | 942.3 | 150.4 | 6.27× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,162.9 | 185.4 | 6.27× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,209.0 | 986.0 | 6.30× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,210.0 | 986.0 | 6.30× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 10,596.0 | 1,676.0 | 6.32× faster |
| linspace: dtype=int64 | 8 samples | 2,814.3 | 444.4 | 6.33× faster |
| argmax | 3 elements | 670.3 | 105.8 | 6.34× faster |
| argmin | 3 elements | 676.8 | 106.8 | 6.34× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 9,139.1 | 1,441.7 | 6.34× faster |
| sum | 1,024 elements | 979.0 | 153.7 | 6.37× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,538.8 | 240.6 | 6.40× faster |
| searchsorted | 3 elements | 541.9 | 84.7 | 6.40× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 6,354.1 | 992.4 | 6.40× faster |
| ones like | 3 elements | 658.8 | 102.8 | 6.41× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 13,269.6 | 2,065.1 | 6.43× faster |
| unique with inverse indices | 512 elements, float64, reversed | 10,793.5 | 1,676.0 | 6.44× faster |
| random.uniform | 3 elements | 970.3 | 150.4 | 6.45× faster |
| Arguments: argsort descending | 512 × 3, float64 | 6,344.2 | 982.4 | 6.46× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,944.8 | 300.8 | 6.47× faster |
| linspace: retstep=True | 8 samples | 2,271.2 | 350.5 | 6.48× faster |
| linspace: dtype=bool | 8 samples | 2,636.5 | 404.9 | 6.51× faster |
| diagflat | 3 elements | 1,993.8 | 303.3 | 6.57× faster |
| linspace | 1,024 elements | 2,677.9 | 403.0 | 6.64× faster |
| round | 3 elements | 566.3 | 85.1 | 6.65× faster |
| tile | 1,024 elements | 1,898.6 | 285.3 | 6.65× faster |
| ptp | 3 elements | 1,163.6 | 173.5 | 6.71× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,553.8 | 230.6 | 6.74× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,222.7 | 180.4 | 6.78× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,012.0 | 887.0 | 6.78× faster |
| linspace: endpoint=False | 8 samples | 2,088.5 | 306.1 | 6.82× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 2,809.4 | 409.8 | 6.86× faster |
| argsort | 3 elements, non-monotonic | 803.1 | 116.3 | 6.91× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,520.0 | 789.0 | 7.00× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,520.0 | 789.0 | 7.00× faster |
| allclose | 1,024 elements | 9,851.9 | 1,405.8 | 7.01× faster |
| zeros like | 3 elements | 582.3 | 82.0 | 7.10× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,717.0 | 789.0 | 7.25× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,717.0 | 789.0 | 7.25× faster |
| squared distance | 3 elements | 524.0 | 71.9 | 7.29× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,766.0 | 789.0 | 7.31× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 21,611.0 | 2,942.7 | 7.34× faster |
| cumsum | 3 elements | 881.9 | 119.8 | 7.36× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 21,650.5 | 2,932.8 | 7.38× faster |
| any | 3 elements | 1,058.3 | 142.4 | 7.43× faster |
| isneginf | 3 elements | 705.9 | 94.8 | 7.45× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,678.7 | 220.5 | 7.61× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 22,218.3 | 2,913.1 | 7.63× faster |
| prod | 3 elements | 833.7 | 109.3 | 7.63× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 22,791.0 | 2,977.3 | 7.65× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 22,247.9 | 2,903.2 | 7.66× faster |
| nansum | 1,024 elements, finite/NaN | 3,717.5 | 483.3 | 7.69× faster |
| interp.unordered | 1,024 elements | 35,291.5 | 4,579.8 | 7.71× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 22,949.1 | 2,952.6 | 7.77× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,649.1 | 210.5 | 7.83× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 23,181.1 | 2,942.7 | 7.88× faster |
| cumprod | 3 elements | 792.9 | 100.2 | 7.91× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 23,309.4 | 2,922.9 | 7.97× faster |
| indices | 2 × 2 | 1,452.9 | 182.0 | 7.98× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,308.0 | 789.0 | 7.99× faster |
| Arguments: interp period | 8 elements | 5,853.1 | 726.8 | 8.05× faster |
| amax | 3 elements | 766.6 | 95.0 | 8.07× faster |
| amin | 3 elements | 762.7 | 94.5 | 8.07× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 11,296.7 | 1,392.4 | 8.11× faster |
| 2D vector squared distance | pre-existing rows | 514.9 | 62.9 | 8.19× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,649.1 | 197.5 | 8.35× faster |
| vector norm: ord=3, axis=0 | 8 elements | 1,979.9 | 237.0 | 8.35× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 1,984.9 | 237.0 | 8.38× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,603.9 | 190.5 | 8.42× faster |
| mean | 1,024 elements | 1,618.8 | 189.5 | 8.54× faster |
| any | 1,024 elements | 1,210.2 | 141.4 | 8.56× faster |
| sum | 3 elements | 827.1 | 96.5 | 8.57× faster |
| interp.periodic | 3 elements | 4,842.5 | 562.0 | 8.62× faster |
| clip | 3 elements | 1,128.6 | 130.2 | 8.67× faster |
| var | 1,024 elements | 4,780.8 | 541.0 | 8.84× faster |
| Output reuse: mean | 8 × 3, float64 | 2,045.1 | 230.6 | 8.87× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,874.2 | 210.5 | 8.90× faster |
| Output reuse: any | 512 × 3, float64 | 4,200.3 | 471.2 | 8.91× faster |
| std | 1,024 elements | 5,114.7 | 571.5 | 8.95× faster |
| cross | 1,024 × 3 | 13,905.1 | 1,520.0 | 9.15× faster |
| roll | 1,024 elements | 3,866.9 | 420.6 | 9.19× faster |
| isposinf | 3 elements | 882.4 | 95.3 | 9.26× faster |
| all | 3 elements | 947.8 | 100.5 | 9.43× faster |
| 3D vector squared distance | pre-existing rows | 596.5 | 62.6 | 9.53× faster |
| 2D vector length (norm) | pre-existing rows | 647.2 | 67.9 | 9.53× faster |
| fabs | 1,024 elements | 1,825.4 | 191.5 | 9.53× faster |
| distance | 3 elements | 883.7 | 92.7 | 9.53× faster |
| linalg.norm | 3 elements | 656.3 | 68.8 | 9.54× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,698.5 | 177.8 | 9.55× faster |
| 3D vector distance | pre-existing rows | 876.0 | 91.3 | 9.59× faster |
| 2D vector distance | pre-existing rows | 876.2 | 90.8 | 9.65× faster |
| 3D vector length (norm) | pre-existing rows | 644.5 | 66.7 | 9.66× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,119.7 | 730.7 | 9.74× faster |
| Output reuse: all | 512 × 3, float64 | 4,330.7 | 441.1 | 9.82× faster |
| sin | 1,024 elements | 3,615.9 | 348.7 | 10.37× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,646.6 | 250.6 | 10.56× faster |
| nansum | 3 elements, finite/NaN | 2,010.4 | 189.5 | 10.61× faster |
| tan | 1,024 elements | 3,882.6 | 365.3 | 10.63× faster |
| Output reuse: var | 8 × 3, float64 | 4,516.2 | 421.0 | 10.73× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 16,827.6 | 1,564.2 | 10.76× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,390.9 | 220.5 | 10.84× faster |
| normalize | 3 elements | 979.6 | 90.1 | 10.87× faster |
| Output reuse: std | 8 × 3, float64 | 4,741.7 | 431.1 | 11.00× faster |
| linspace: array endpoints, axis=1 | 512 samples | 10,309.3 | 933.2 | 11.05× faster |
| cos | 1,024 elements | 3,848.7 | 347.9 | 11.06× faster |
| determinant | 3 × 3 | 1,246.2 | 112.1 | 11.12× faster |
| sort | 1,024 elements, non-monotonic, repeated | 15,988.3 | 1,419.8 | 11.26× faster |
| mean | 3 elements | 1,520.1 | 133.9 | 11.35× faster |
| unique: return counts | 8 elements | 4,265.9 | 375.3 | 11.37× faster |
| linalg.det | 3 × 3 | 1,267.4 | 110.8 | 11.44× faster |
| distance | 1,024 elements | 3,593.0 | 311.9 | 11.52× faster |
| random.randint | 3 elements | 2,355.7 | 201.1 | 11.71× faster |
| Arguments: unique equal nan | 8 elements | 4,289.6 | 360.9 | 11.89× faster |
| linspace | 3 elements | 2,062.3 | 168.3 | 12.25× faster |
| 3D vector normalization | pre-existing rows | 995.9 | 80.7 | 12.34× faster |
| 2D vector normalization | pre-existing rows | 988.3 | 79.9 | 12.37× faster |
| roll | 3 elements | 3,660.3 | 285.3 | 12.83× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 23,911.7 | 1,856.5 | 12.88× faster |
| mean method: out | 512 × 4 × 3, float64 | 23,299.6 | 1,797.2 | 12.96× faster |
| linspace: array endpoints, axis=1 | 8 samples | 6,611.2 | 508.5 | 13.00× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 23,615.6 | 1,807.1 | 13.07× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,445.6 | 567.8 | 13.11× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 6,579.7 | 501.3 | 13.13× faster |
| argwhere | 3 elements | 1,328.3 | 100.6 | 13.20× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 23,660.0 | 1,777.4 | 13.31× faster |
| mean function: out | 512 × 4 × 3, float64 | 23,748.9 | 1,767.5 | 13.44× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 24,598.1 | 1,817.0 | 13.54× faster |
| Arguments: var correction | 8 × 3, float64 | 4,630.3 | 340.8 | 13.59× faster |
| tile | 3 elements | 1,679.5 | 123.3 | 13.62× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 26,681.7 | 1,846.6 | 14.45× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 26,854.5 | 1,826.8 | 14.70× faster |
| Arguments: std correction | 8 × 3, float64 | 4,870.9 | 330.8 | 14.72× faster |
| Arguments: var dtype | 8 × 3, float64 | 4,610.3 | 310.8 | 14.83× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,462.2 | 360.8 | 15.14× faster |
| Arguments: std dtype | 8 × 3, float64 | 4,860.8 | 320.8 | 15.15× faster |
| Array protocol: contains | 3 int64 elements | 850.4 | 55.5 | 15.32× faster |
| nanmax | 3 elements, finite/NaN | 1,447.9 | 93.7 | 15.45× faster |
| nanmin | 3 elements, finite/NaN | 1,471.4 | 94.8 | 15.52× faster |
| sum method: out | 512 × 4 × 3, float64 | 21,630.7 | 1,372.6 | 15.76× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 21,699.9 | 1,372.6 | 15.81× faster |
| sum function: out | 512 × 4 × 3, float64 | 22,198.6 | 1,352.8 | 16.41× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,757.9 | 350.8 | 16.41× faster |
| Arguments: unique options | 8 elements | 8,869.7 | 531.3 | 16.69× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 22,425.7 | 1,343.0 | 16.70× faster |
| unique | 1,024 elements | 6,927.2 | 390.1 | 17.76× faster |
| Output reuse: ptp | 512 × 3, float64 | 13,894.3 | 721.8 | 19.25× faster |
| unique | 3 elements | 4,432.5 | 197.4 | 22.45× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 16,521.8 | 611.5 | 27.02× faster |
| unique: axis=0, return index | 8 × 2 | 13,375.5 | 454.3 | 29.44× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 18,525.2 | 612.3 | 30.26× faster |
| isclose | 3 elements | 7,148.1 | 226.6 | 31.55× faster |
| unique: axis=0, return counts | 512 × 2 | 116,759.6 | 3,653.7 | 31.96× faster |
| unique: axis=0, return counts | 8 × 2 | 15,172.7 | 474.0 | 32.01× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 129,537.6 | 3,890.7 | 33.29× faster |
| std | 3 elements | 4,434.4 | 132.9 | 33.37× faster |
| unique: axis=0, return index | 512 × 2 | 123,015.3 | 3,298.2 | 37.30× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 167,302.8 | 4,340.7 | 38.54× faster |
| var | 3 elements | 4,177.7 | 97.8 | 42.72× faster |
| allclose | 3 elements | 8,152.8 | 129.3 | 63.05× faster |
| 3D vector cross product | pre-existing rows | 9,054.2 | 82.8 | 109.35× faster |
| cross | 3 elements | 9,368.6 | 84.9 | 110.35× faster |
| Array protocol: repr | 3 int64 elements | 10,788.2 | 89.9 | 120.00× faster |
| coplanar | 4 points | 11,542.5 | 45.6 | 253.12× faster |
| coplanar | 1,024 points | 586,147.4 | 857.0 | 683.95× faster |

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

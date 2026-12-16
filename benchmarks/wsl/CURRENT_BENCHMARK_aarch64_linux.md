# nvarray full benchmark (aarch64, linux)

**2026-12-15 18:22 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1989/1997**
Median nvarray vs NumPy: **2.07× faster** · Average nvarray vs NumPy: **3.66× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Arguments: asarray copy **NumPy wins** | 512 × 3, float64 | 192.4 | 212.6 | 1.10× slower |
| Arguments: astype copy **NumPy wins** | 512 × 3, float64 | 202.6 | 212.6 | 1.05× slower |
| asarray **NumPy wins** | 3 elements | 58.7 | 61.3 | 1.04× slower |
| asarray **NumPy wins** | 1,024 elements | 58.7 | 61.3 | 1.04× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 77.9 | 80.2 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 58.7 | 60.2 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 59.2 | 60.2 | 1.02× slower |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,314.0 | 1,314.0 | same speed |
| integer greater | 1,024 elements, int64 | 447.0 | 446.9 | 1.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,112.0 | 1,111.5 | 1.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,112.0 | 1,111.0 | 1.00× faster |
| Array protocol: len | 1,024 int64 elements | 79.6 | 78.2 | 1.02× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 132.1 | 127.1 | 1.04× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,162.0 | 1,112.0 | 1.04× faster |
| Array method: tolist | 3 elements | 179.4 | 171.1 | 1.05× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 73,010.8 | 69,244.2 | 1.05× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 86,410.5 | 81,868.4 | 1.06× faster |
| Arguments: array copy | 8 × 3, float64 | 192.4 | 182.2 | 1.06× faster |
| Array method: tolist | 1,024 elements | 18,036.3 | 16,952.8 | 1.06× faster |
| Array method: tobytes | 1,024 elements | 262.1 | 245.0 | 1.07× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,032.0 | 2,830.0 | 1.07× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,830.5 | 2,628.0 | 1.08× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,314.0 | 1,213.0 | 1.08× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,314.0 | 1,213.0 | 1.08× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,314.0 | 1,213.0 | 1.08× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,314.0 | 1,213.0 | 1.08× faster |
| Array method: tobytes | 3 elements | 132.4 | 121.9 | 1.09× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,213.0 | 1,112.0 | 1.09× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,213.0 | 1,112.0 | 1.09× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,213.0 | 1,112.0 | 1.09× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,213.0 | 1,112.0 | 1.09× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,213.0 | 1,112.0 | 1.09× faster |
| Output reuse: isnan | 512 × 3, float64 | 475.9 | 435.4 | 1.09× faster |
| Output reuse: logical not | 8 × 3, float64 | 324.0 | 293.7 | 1.10× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 1,011.0 | 910.0 | 1.11× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,089.8 | 979.0 | 1.11× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 8,591.5 | 7,681.0 | 1.12× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 909.0 | 809.0 | 1.12× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 910.0 | 809.0 | 1.12× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 910.0 | 809.0 | 1.12× faster |
| Array protocol: reversed | 3 int64 elements | 381.7 | 334.4 | 1.14× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,213.0 | 1,061.0 | 1.14× faster |
| in-place mod | 1,024 elements | 2,329.0 | 2,025.0 | 1.15× faster |
| Array method: tolist.rows | 3 × 3 float64 | 197.4 | 171.6 | 1.15× faster |
| Array method: transpose | 3 elements | 194.4 | 168.1 | 1.16× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,112.0 | 960.0 | 1.16× faster |
| Array method: transpose | 1,024 elements | 194.4 | 167.6 | 1.16× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,931.0 | 2,526.0 | 1.16× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,284.5 | 2,830.0 | 1.16× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,123.0 | 1,820.0 | 1.17× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,415.0 | 1,213.0 | 1.17× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,830.0 | 2,426.0 | 1.17× faster |
| Arguments: astype copy | 8 × 3, float64 | 212.6 | 182.2 | 1.17× faster |
| sqrt out | 512 elements | 485.2 | 414.4 | 1.17× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,335.0 | 2,830.0 | 1.18× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,335.5 | 2,830.0 | 1.18× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,313.0 | 1,112.0 | 1.18× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,314.0 | 1,112.0 | 1.18× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,314.0 | 1,112.0 | 1.18× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,314.0 | 1,112.0 | 1.18× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,314.5 | 1,112.0 | 1.18× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,314.0 | 1,111.5 | 1.18× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,314.0 | 1,111.5 | 1.18× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,329.2 | 1,124.3 | 1.18× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 960.0 | 809.0 | 1.19× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 910.0 | 758.0 | 1.20× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,213.0 | 1,010.0 | 1.20× faster |
| interp | 1,024 elements | 3,359.6 | 2,780.9 | 1.21× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 78,660.7 | 64,880.7 | 1.21× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,436.0 | 2,829.0 | 1.21× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 63,208.0 | 51,999.8 | 1.22× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,111.0 | 910.0 | 1.22× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,112.0 | 910.0 | 1.22× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,112.0 | 910.0 | 1.22× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,112.0 | 910.0 | 1.22× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,112.0 | 910.0 | 1.22× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,112.0 | 910.0 | 1.22× faster |
| Arguments: asarray copy | 8 × 3, float64 | 222.8 | 182.2 | 1.22× faster |
| Arguments: array copy | 512 × 3, float64 | 222.8 | 182.2 | 1.22× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,112.0 | 909.0 | 1.22× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,112.0 | 909.0 | 1.22× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 1,112.0 | 909.0 | 1.22× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,364.0 | 1,111.0 | 1.23× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,364.0 | 1,111.0 | 1.23× faster |
| Array method: ravel | 1,024 elements | 150.2 | 122.1 | 1.23× faster |
| Array method: reshape | 1,024 elements | 221.9 | 178.0 | 1.25× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 10,208.0 | 8,187.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 1,010.0 | 809.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 1,010.5 | 809.0 | 1.25× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,011.0 | 809.0 | 1.25× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,516.0 | 1,213.0 | 1.25× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,516.0 | 1,213.0 | 1.25× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,537.0 | 2,830.0 | 1.25× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,537.0 | 2,830.0 | 1.25× faster |
| Output reuse: log1p | 8 × 3, float64 | 405.0 | 324.0 | 1.25× faster |
| Output reuse: log2 | 8 × 3, float64 | 379.7 | 303.7 | 1.25× faster |
| in-place mod | 3 elements | 1,013.0 | 810.0 | 1.25× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,517.0 | 1,213.0 | 1.25× faster |
| Array method: ravel | 3 elements | 152.1 | 121.5 | 1.25× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,436.5 | 2,728.0 | 1.26× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,213.0 | 960.0 | 1.26× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,213.0 | 960.0 | 1.26× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 1,213.0 | 960.0 | 1.26× faster |
| Array method: prod | 1,024 elements | 1,473.2 | 1,164.4 | 1.27× faster |
| Output reuse: log | 8 × 3, float64 | 384.8 | 303.8 | 1.27× faster |
| Output reuse: degrees | 8 × 3, float64 | 384.8 | 303.8 | 1.27× faster |
| Output reuse: sign | 512 × 3, float64 | 951.8 | 749.3 | 1.27× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,414.5 | 1,112.0 | 1.27× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,415.0 | 1,112.0 | 1.27× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,415.0 | 1,112.0 | 1.27× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,415.0 | 1,112.0 | 1.27× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,415.0 | 1,112.0 | 1.27× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,415.0 | 1,112.0 | 1.27× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,415.0 | 1,112.0 | 1.27× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,415.0 | 1,112.0 | 1.27× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,415.0 | 1,112.0 | 1.27× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,415.0 | 1,112.0 | 1.27× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,415.0 | 1,112.0 | 1.27× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,415.0 | 1,112.0 | 1.27× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,415.0 | 1,112.0 | 1.27× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,415.0 | 1,112.0 | 1.27× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,415.0 | 1,112.0 | 1.27× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,415.0 | 1,112.0 | 1.27× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,415.0 | 1,112.0 | 1.27× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,415.0 | 1,112.0 | 1.27× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,415.0 | 1,112.0 | 1.27× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,415.0 | 1,112.0 | 1.27× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,415.0 | 1,111.5 | 1.27× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,415.0 | 1,111.5 | 1.27× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,415.0 | 1,111.5 | 1.27× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,415.0 | 1,111.0 | 1.27× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,162.5 | 910.0 | 1.28× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,487.5 | 2,728.9 | 1.28× faster |
| Output reuse: radians | 8 × 3, float64 | 389.8 | 303.7 | 1.28× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 910.0 | 708.0 | 1.29× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 910.0 | 708.0 | 1.29× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,183.5 | 2,476.0 | 1.29× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,639.0 | 2,830.0 | 1.29× faster |
| in-place power | 3 elements | 912.0 | 709.0 | 1.29× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 910.0 | 707.0 | 1.29× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,447.0 | 3,436.0 | 1.29× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,314.0 | 1,011.0 | 1.30× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,314.0 | 1,011.0 | 1.30× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,314.0 | 1,011.0 | 1.30× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,314.0 | 1,011.0 | 1.30× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,314.0 | 1,011.0 | 1.30× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,314.0 | 1,011.0 | 1.30× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,314.0 | 1,011.0 | 1.30× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,314.0 | 1,010.5 | 1.30× faster |
| integer mod | 1,024 elements, int64 | 1,656.9 | 1,273.6 | 1.30× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,314.0 | 1,010.0 | 1.30× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,173.0 | 1,668.0 | 1.30× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,689.0 | 2,830.0 | 1.30× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 713.9 | 546.8 | 1.31× faster |
| Output reuse: isinf | 512 × 3, float64 | 475.9 | 364.5 | 1.31× faster |
| Output reuse: fabs | 8 × 3, float64 | 324.1 | 248.1 | 1.31× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,718.0 | 1,314.0 | 1.31× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,719.0 | 1,313.0 | 1.31× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,336.0 | 2,527.0 | 1.32× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,220.1 | 921.4 | 1.32× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,212.0 | 910.0 | 1.33× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 1,212.5 | 910.0 | 1.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,213.0 | 910.0 | 1.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,213.0 | 910.0 | 1.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,213.0 | 910.0 | 1.33× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,213.0 | 910.0 | 1.33× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,213.0 | 910.0 | 1.33× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,213.0 | 910.0 | 1.33× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,213.0 | 910.0 | 1.33× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,213.0 | 910.0 | 1.33× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,213.0 | 910.0 | 1.33× faster |
| in-place power | 1,024 elements | 1,215.0 | 911.5 | 1.33× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,638.0 | 2,728.9 | 1.33× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,638.0 | 2,728.5 | 1.33× faster |
| Output reuse: negative | 8 × 3, float64 | 324.0 | 243.0 | 1.33× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,415.0 | 1,061.0 | 1.33× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,415.0 | 1,061.0 | 1.33× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,426.0 | 1,819.0 | 1.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,213.0 | 909.0 | 1.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,213.0 | 909.0 | 1.33× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,213.0 | 909.0 | 1.33× faster |
| concatenate | 3 elements | 396.4 | 295.2 | 1.34× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,750.0 | 3,537.0 | 1.34× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,364.0 | 1,011.0 | 1.35× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,364.5 | 1,011.0 | 1.35× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,364.5 | 1,010.0 | 1.35× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,689.0 | 2,728.0 | 1.35× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,346.6 | 992.2 | 1.36× faster |
| Arguments: bincount weights | 512 elements | 921.4 | 678.4 | 1.36× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 10,865.5 | 7,985.0 | 1.36× faster |
| nvarray | 3 elements | 165.2 | 121.4 | 1.36× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,516.0 | 1,112.0 | 1.36× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,516.0 | 1,112.0 | 1.36× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,516.0 | 1,112.0 | 1.36× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,516.0 | 1,112.0 | 1.36× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,516.0 | 1,111.0 | 1.36× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,516.0 | 1,111.0 | 1.36× faster |
| Output reuse: isfinite | 512 × 3, float64 | 511.3 | 374.6 | 1.36× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 8,489.0 | 6,215.5 | 1.37× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,803.0 | 7,175.0 | 1.37× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,628.0 | 1,921.0 | 1.37× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,314.0 | 960.5 | 1.37× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,628.0 | 1,920.0 | 1.37× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,426.0 | 1,769.0 | 1.37× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 1,111.0 | 809.0 | 1.37× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 1,112.0 | 809.0 | 1.37× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 1,112.0 | 809.0 | 1.37× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 1,112.0 | 809.0 | 1.37× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 1,111.5 | 808.5 | 1.37× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,223.0 | 1,617.0 | 1.37× faster |
| Output reuse: sqrt | 512 × 3, float64 | 891.0 | 648.0 | 1.38× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,005.0 | 7,276.0 | 1.38× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,336.0 | 2,426.0 | 1.38× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 1,112.0 | 808.5 | 1.38× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 1,111.5 | 808.0 | 1.38× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 1,112.0 | 808.0 | 1.38× faster |
| where(condition): 2d | 8 × 2 | 515.5 | 374.0 | 1.38× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,487.0 | 2,527.0 | 1.38× faster |
| zeros | 1,024 elements | 241.2 | 174.3 | 1.38× faster |
| where(condition): 1d | 8 elements | 363.9 | 262.8 | 1.38× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,263.5 | 910.0 | 1.39× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,617.0 | 1,162.5 | 1.39× faster |
| squeeze | 1 × 3 | 248.6 | 178.7 | 1.39× faster |
| Array method: reshape | 3 elements | 215.5 | 154.9 | 1.39× faster |
| integer remainder | 1,024 elements, int64 | 1,651.1 | 1,185.9 | 1.39× faster |
| minimum | 1,024 elements | 501.7 | 359.7 | 1.39× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,968.4 | 10,011.4 | 1.40× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,385.5 | 2,426.0 | 1.40× faster |
| empty | 1,024 elements | 192.9 | 138.0 | 1.40× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,415.0 | 1,011.0 | 1.40× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,415.0 | 1,011.0 | 1.40× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,415.0 | 1,011.0 | 1.40× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,415.0 | 1,011.0 | 1.40× faster |
| Output reuse: trunc | 512 × 3, float64 | 567.0 | 405.0 | 1.40× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,415.0 | 1,010.5 | 1.40× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,415.0 | 1,010.5 | 1.40× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,415.0 | 1,010.0 | 1.40× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,415.0 | 1,010.0 | 1.40× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,415.0 | 1,010.0 | 1.40× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,674.2 | 1,192.4 | 1.40× faster |
| Array method: copy | 3 elements | 211.5 | 150.6 | 1.40× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 384.8 | 273.4 | 1.41× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,644.5 | 5,427.2 | 1.41× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,699.0 | 3,335.0 | 1.41× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,699.5 | 3,335.0 | 1.41× faster |
| atleast 1d | 1,024 elements | 208.1 | 146.8 | 1.42× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 891.0 | 627.8 | 1.42× faster |
| flip | 1,024 elements | 356.4 | 251.1 | 1.42× faster |
| Output reuse: divide | 512 × 3, float64 | 718.9 | 506.3 | 1.42× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 14,246.4 | 9,996.3 | 1.43× faster |
| atleast 1d | 3 elements | 207.1 | 145.3 | 1.43× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 1,010.0 | 708.0 | 1.43× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,288.4 | 902.3 | 1.43× faster |
| maximum | 1,024 elements | 510.2 | 357.3 | 1.43× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 1,011.0 | 708.0 | 1.43× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,516.0 | 1,061.5 | 1.43× faster |
| add | 1,024 elements | 501.5 | 351.1 | 1.43× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,043.0 | 2,830.0 | 1.43× faster |
| in-place right shift | 3 elements | 1,013.0 | 709.0 | 1.43× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,516.0 | 1,061.0 | 1.43× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 1,011.0 | 707.0 | 1.43× faster |
| in-place bitwise xor | 3 elements | 1,013.0 | 708.0 | 1.43× faster |
| Arguments: astype dtype | 512 × 3, float64 | 602.5 | 420.2 | 1.43× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,335.0 | 2,325.0 | 1.43× faster |
| sin out | 8 elements | 333.6 | 232.4 | 1.44× faster |
| Arguments: fromiter count | 512 Python integers | 7,229.4 | 5,032.3 | 1.44× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,123.4 | 3,564.0 | 1.44× faster |
| deg2rad | 3 elements | 257.9 | 178.9 | 1.44× faster |
| Output reuse: square | 8 × 3, float64 | 379.7 | 263.2 | 1.44× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,313.5 | 910.0 | 1.44× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,314.0 | 910.0 | 1.44× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,314.0 | 910.0 | 1.44× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,314.0 | 910.0 | 1.44× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,314.0 | 910.0 | 1.44× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,314.0 | 910.0 | 1.44× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,314.0 | 910.0 | 1.44× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,314.0 | 910.0 | 1.44× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,314.0 | 910.0 | 1.44× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,314.0 | 910.0 | 1.44× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,314.0 | 910.0 | 1.44× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,314.0 | 910.0 | 1.44× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,314.0 | 910.0 | 1.44× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,314.0 | 910.0 | 1.44× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,314.0 | 910.0 | 1.44× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 789.8 | 546.8 | 1.44× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,314.0 | 909.5 | 1.44× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,314.0 | 909.5 | 1.44× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,628.0 | 1,819.0 | 1.44× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,314.0 | 909.5 | 1.44× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,942.0 | 2,728.0 | 1.45× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 14,483.9 | 10,021.5 | 1.45× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,314.0 | 909.0 | 1.45× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,314.0 | 909.0 | 1.45× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,314.0 | 909.0 | 1.45× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,314.0 | 909.0 | 1.45× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,314.0 | 909.0 | 1.45× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,314.0 | 909.0 | 1.45× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,465.5 | 1,010.5 | 1.45× faster |
| flip | 3 elements | 362.0 | 249.6 | 1.45× faster |
| zeros | 3 elements | 170.9 | 117.6 | 1.45× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,617.0 | 1,112.0 | 1.45× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,617.0 | 1,112.0 | 1.45× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,617.0 | 1,111.0 | 1.46× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,537.0 | 2,425.5 | 1.46× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,769.0 | 1,213.0 | 1.46× faster |
| empty | 3 elements | 160.8 | 110.2 | 1.46× faster |
| multiply | 1,024 elements | 512.8 | 351.4 | 1.46× faster |
| arange | 1,024 elements | 639.3 | 436.6 | 1.46× faster |
| hypot | 1,024 elements | 4,296.5 | 2,933.3 | 1.46× faster |
| greater equal | 1,024 elements | 486.6 | 332.1 | 1.47× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,223.5 | 1,516.0 | 1.47× faster |
| degrees | 3 elements | 252.9 | 172.4 | 1.47× faster |
| true divide | 1,024 elements | 528.2 | 359.9 | 1.47× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,527.0 | 1,718.0 | 1.47× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,527.0 | 1,718.0 | 1.47× faster |
| subtract | 1,024 elements | 507.8 | 345.0 | 1.47× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,057.8 | 2,075.7 | 1.47× faster |
| divide | 1,024 elements | 526.7 | 357.0 | 1.48× faster |
| Output reuse: trunc | 8 × 3, float64 | 313.9 | 212.7 | 1.48× faster |
| Output reuse: isnan | 8 × 3, float64 | 313.9 | 212.6 | 1.48× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,284.4 | 2,220.3 | 1.48× faster |
| divmod | 1,024 elements | 5,184.8 | 3,502.9 | 1.48× faster |
| concatenate | 1,024 elements | 693.6 | 468.3 | 1.48× faster |
| radians | 3 elements | 260.8 | 175.9 | 1.48× faster |
| nvarray | 1,024 elements | 236.6 | 159.3 | 1.49× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,628.0 | 1,769.0 | 1.49× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,841.0 | 2,577.5 | 1.49× faster |
| rad2deg | 3 elements | 260.3 | 174.6 | 1.49× faster |
| count nonzero | 1,024 elements | 496.6 | 332.6 | 1.49× faster |
| array | 3 elements | 256.5 | 171.5 | 1.50× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,213.0 | 809.0 | 1.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,213.0 | 809.0 | 1.50× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 1,213.0 | 809.0 | 1.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,364.5 | 910.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,364.5 | 910.0 | 1.50× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,516.0 | 1,011.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,516.0 | 1,011.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,516.0 | 1,011.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,516.0 | 1,011.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,516.0 | 1,011.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,516.0 | 1,011.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,516.0 | 1,011.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,516.0 | 1,011.0 | 1.50× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,486.5 | 2,325.0 | 1.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,819.0 | 1,213.0 | 1.50× faster |
| Arguments: bincount weights | 8 elements | 455.6 | 303.8 | 1.50× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 10,006.0 | 6,671.0 | 1.50× faster |
| Output reuse: hypot | 512 × 3, float64 | 5,163.9 | 3,442.6 | 1.50× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,033.0 | 2,022.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,516.5 | 1,011.0 | 1.50× faster |
| Output reuse: less | 512 × 3, float64 | 607.6 | 405.0 | 1.50× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 5,155.0 | 3,436.0 | 1.50× faster |
| Output reuse: arcsin | 8 × 3, float64 | 394.9 | 263.2 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,517.0 | 1,011.0 | 1.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,364.5 | 909.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,517.0 | 1,010.5 | 1.50× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,213.0 | 808.0 | 1.50× faster |
| integer floor divide | 1,024 elements, int64 | 1,226.2 | 812.1 | 1.51× faster |
| subtract | 3 elements | 265.8 | 175.9 | 1.51× faster |
| Arguments: fromiter count | 8 Python integers | 673.3 | 445.5 | 1.51× faster |
| sqrt | 1,024 elements | 593.6 | 392.5 | 1.51× faster |
| arctan | 1,024 elements | 3,462.8 | 2,287.3 | 1.51× faster |
| Output reuse: exp | 8 × 3, float64 | 430.2 | 283.5 | 1.52× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,841.0 | 2,527.0 | 1.52× faster |
| random.seed | seed value | 1,252.0 | 822.2 | 1.52× faster |
| Output reuse: positive | 8 × 3, float64 | 324.0 | 212.6 | 1.52× faster |
| Output reuse: sqrt | 8 × 3, float64 | 324.0 | 212.6 | 1.52× faster |
| Output reuse: sign | 8 × 3, float64 | 324.0 | 212.6 | 1.52× faster |
| Array method: flatten | 3 elements | 215.5 | 141.4 | 1.52× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,335.8 | 4,809.5 | 1.53× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,931.0 | 1,920.0 | 1.53× faster |
| in-place right shift | 1,024 elements | 1,316.0 | 860.5 | 1.53× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,628.0 | 1,718.0 | 1.53× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,314.0 | 859.0 | 1.53× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,952.0 | 3,234.0 | 1.53× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,649.0 | 3,032.0 | 1.53× faster |
| floor divide | 1,024 elements | 4,682.0 | 3,048.5 | 1.54× faster |
| Output reuse: isfinite | 8 × 3, float64 | 318.9 | 207.6 | 1.54× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,994.4 | 2,597.2 | 1.54× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 2,021.0 | 1,314.0 | 1.54× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,052.9 | 3,284.5 | 1.54× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,043.0 | 2,628.0 | 1.54× faster |
| Output reuse: expm1 | 8 × 3, float64 | 389.8 | 253.1 | 1.54× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,892.0 | 2,527.0 | 1.54× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 936.6 | 607.5 | 1.54× faster |
| Output reuse: ceil | 8 × 3, float64 | 374.7 | 243.0 | 1.54× faster |
| sign | 1,024 elements | 783.5 | 507.6 | 1.54× faster |
| Output reuse: log10 | 8 × 3, float64 | 445.5 | 288.6 | 1.54× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,718.0 | 1,112.0 | 1.54× faster |
| Output reuse: isinf | 8 × 3, float64 | 329.1 | 212.6 | 1.55× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 799.9 | 516.4 | 1.55× faster |
| sqrt out | 8 elements | 313.3 | 202.2 | 1.55× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,567.0 | 1,011.0 | 1.55× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,824.9 | 1,822.5 | 1.55× faster |
| Output reuse: floor | 8 × 3, float64 | 313.9 | 202.5 | 1.55× faster |
| Output reuse: invert | 8 × 3, int64 | 313.9 | 202.5 | 1.55× faster |
| var | 1,024 elements | 5,689.4 | 3,668.9 | 1.55× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 455.6 | 293.7 | 1.55× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,964.0 | 3,841.0 | 1.55× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 10,208.5 | 6,569.5 | 1.55× faster |
| Output reuse: invert | 512 × 3, int64 | 582.2 | 374.6 | 1.55× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,415.0 | 910.0 | 1.55× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,415.0 | 910.0 | 1.55× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,415.0 | 910.0 | 1.55× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,415.0 | 910.0 | 1.55× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,415.0 | 910.0 | 1.55× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,415.0 | 910.0 | 1.55× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,415.0 | 910.0 | 1.55× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,415.0 | 910.0 | 1.55× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,415.0 | 910.0 | 1.55× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,415.0 | 910.0 | 1.55× faster |
| Output reuse: multiply | 512 × 3, float64 | 779.7 | 501.2 | 1.56× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,830.0 | 1,819.0 | 1.56× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,830.0 | 1,819.0 | 1.56× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,830.0 | 1,819.0 | 1.56× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,415.0 | 909.5 | 1.56× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,415.0 | 909.0 | 1.56× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,415.0 | 909.0 | 1.56× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,341.5 | 860.7 | 1.56× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,941.0 | 2,527.0 | 1.56× faster |
| Output reuse: divmod | 8 × 3, float64 | 916.4 | 587.2 | 1.56× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,263.5 | 809.0 | 1.56× faster |
| in-place floor divide | 3 elements | 1,265.5 | 810.0 | 1.56× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 10,106.0 | 6,468.0 | 1.56× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,527.0 | 1,617.0 | 1.56× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,527.0 | 1,617.0 | 1.56× faster |
| var | 3 elements | 4,924.9 | 3,149.5 | 1.56× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,263.5 | 808.0 | 1.56× faster |
| unique | 1,024 elements | 8,554.5 | 5,467.5 | 1.56× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,638.0 | 2,324.5 | 1.57× faster |
| iterable | 1,024 elements | 114.9 | 73.4 | 1.57× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 4,751.0 | 3,033.0 | 1.57× faster |
| add | 3 elements | 281.2 | 179.1 | 1.57× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 1,112.0 | 708.0 | 1.57× faster |
| power | 3 elements | 305.1 | 194.0 | 1.57× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 1,112.0 | 707.0 | 1.57× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,112.0 | 707.0 | 1.57× faster |
| Output reuse: take | 8 × 3, float64 | 1,194.8 | 759.4 | 1.57× faster |
| Array protocol: unpickle | 3 int64 elements | 3,028.7 | 1,923.8 | 1.57× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,072.0 | 1,314.0 | 1.58× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,254.7 | 4,596.9 | 1.58× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,032.0 | 1,920.5 | 1.58× faster |
| in-place bitwise xor | 1,024 elements | 1,519.0 | 962.0 | 1.58× faster |
| random.rand | 1,024 elements | 3,563.1 | 2,256.4 | 1.58× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,992.0 | 2,526.5 | 1.58× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,993.0 | 2,527.0 | 1.58× faster |
| fromiter | 3 elements | 2,326.8 | 1,471.2 | 1.58× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,752.5 | 6,165.0 | 1.58× faster |
| in-place floor divide | 1,024 elements | 1,924.0 | 1,215.0 | 1.58× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,880.5 | 1,819.0 | 1.58× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,881.0 | 1,819.0 | 1.58× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,729.0 | 1,719.0 | 1.59× faster |
| operator.floordiv | 1,024 elements | 1,252.2 | 788.1 | 1.59× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,763.0 | 6,771.0 | 1.59× faster |
| multiply | 3 elements | 286.4 | 180.1 | 1.59× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,417.6 | 891.0 | 1.59× faster |
| mod | 1,024 elements | 4,729.7 | 2,972.1 | 1.59× faster |
| Output reuse: arctan | 8 × 3, float64 | 435.4 | 273.4 | 1.59× faster |
| vecdot | 1,024 elements | 795.8 | 499.2 | 1.59× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,963.5 | 3,740.0 | 1.59× faster |
| Output reuse: negative | 512 × 3, float64 | 597.4 | 374.6 | 1.59× faster |
| pow | 3 elements | 303.7 | 190.1 | 1.60× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,617.0 | 1,011.0 | 1.60× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,617.0 | 1,011.0 | 1.60× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,617.0 | 1,011.0 | 1.60× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,617.0 | 1,011.0 | 1.60× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,617.0 | 1,011.0 | 1.60× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,617.0 | 1,011.0 | 1.60× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,425.0 | 1,516.0 | 1.60× faster |
| isinf | 1,024 elements | 396.9 | 248.1 | 1.60× faster |
| Output reuse: rint | 8 × 3, float64 | 324.0 | 202.5 | 1.60× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 405.0 | 253.1 | 1.60× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,617.0 | 1,010.5 | 1.60× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,830.0 | 1,768.5 | 1.60× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,213.0 | 758.0 | 1.60× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,617.0 | 1,010.0 | 1.60× faster |
| integer less equal | 1,024 elements, int64 | 434.0 | 270.9 | 1.60× faster |
| operator.divmod | 1,024 elements | 2,002.9 | 1,249.1 | 1.60× faster |
| Arguments: tobytes order | 8 × 3, float64 | 389.8 | 243.0 | 1.60× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,083.0 | 1,920.5 | 1.61× faster |
| frombuffer.writable | 1,024 elements | 194.4 | 121.0 | 1.61× faster |
| Output reuse: cos | 8 × 3, float64 | 455.7 | 283.5 | 1.61× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,409.5 | 6,468.0 | 1.61× faster |
| Output reuse: not equal | 512 × 3, float64 | 668.3 | 415.1 | 1.61× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 15,465.0 | 9,602.0 | 1.61× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,527.0 | 1,566.5 | 1.61× faster |
| iterable | 3 elements | 114.4 | 70.9 | 1.61× faster |
| remainder | 3 elements | 292.3 | 181.0 | 1.61× faster |
| mod | 3 elements | 292.0 | 180.8 | 1.62× faster |
| Arguments: take clip | 512 × 3, float64 | 2,166.8 | 1,341.6 | 1.62× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,123.0 | 1,314.0 | 1.62× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 3,841.0 | 2,375.5 | 1.62× faster |
| Arguments: take wrap | 8 × 3, float64 | 941.6 | 582.2 | 1.62× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 11,118.0 | 6,873.0 | 1.62× faster |
| integer greater equal | 1,024 elements, int64 | 439.3 | 270.9 | 1.62× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,314.0 | 809.0 | 1.62× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,314.0 | 809.0 | 1.62× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,314.0 | 809.0 | 1.62× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,314.0 | 809.0 | 1.62× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,314.0 | 809.0 | 1.62× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,314.0 | 809.0 | 1.62× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,314.0 | 809.0 | 1.62× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,314.0 | 809.0 | 1.62× faster |
| in-place bitwise and | 1,024 elements | 1,316.0 | 810.0 | 1.62× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,628.0 | 1,617.0 | 1.63× faster |
| atleast 2d | 1,024 elements | 348.3 | 214.2 | 1.63× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,314.0 | 808.0 | 1.63× faster |
| Output reuse: subtract | 512 × 3, float64 | 708.7 | 435.4 | 1.63× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,538.0 | 2,173.0 | 1.63× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,550.5 | 5,861.5 | 1.63× faster |
| isnan | 1,024 elements | 344.8 | 211.6 | 1.63× faster |
| float64 | scalar 3 | 133.7 | 82.0 | 1.63× faster |
| float64 | scalar 1,024 | 133.7 | 82.0 | 1.63× faster |
| Array method: copy | 1,024 elements | 332.3 | 203.8 | 1.63× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,463.6 | 3,962.1 | 1.63× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 3,133.0 | 1,920.0 | 1.63× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,819.0 | 1,112.0 | 1.64× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,819.0 | 1,112.0 | 1.64× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,729.0 | 1,667.5 | 1.64× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 597.4 | 364.5 | 1.64× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,143.0 | 2,527.0 | 1.64× faster |
| Array method: astype | 1,024 elements | 513.5 | 313.2 | 1.64× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,143.5 | 2,527.0 | 1.64× faster |
| Arguments: empty like shape | 512 × 3, float64 | 415.1 | 253.1 | 1.64× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,287.5 | 5,053.0 | 1.64× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,234.0 | 1,971.0 | 1.64× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 11,118.0 | 6,772.0 | 1.64× faster |
| floor divide | 3 elements | 266.1 | 162.0 | 1.64× faster |
| Output reuse: tan | 8 × 3, float64 | 465.7 | 283.5 | 1.64× faster |
| integer less | 1,024 elements, int64 | 459.6 | 279.6 | 1.64× faster |
| equal | 1,024 elements | 478.0 | 290.6 | 1.64× faster |
| Output reuse: sinh | 8 × 3, float64 | 516.4 | 313.8 | 1.65× faster |
| less equal | 1,024 elements | 477.8 | 290.2 | 1.65× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,830.0 | 1,718.5 | 1.65× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,830.0 | 1,718.0 | 1.65× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,660.0 | 3,436.0 | 1.65× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,831.0 | 1,718.0 | 1.65× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,331.0 | 7,480.0 | 1.65× faster |
| frombuffer.writable | 3 elements | 195.4 | 118.5 | 1.65× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,335.0 | 2,022.0 | 1.65× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,504.1 | 3,941.8 | 1.65× faster |
| frombuffer | 3 elements | 195.9 | 118.5 | 1.65× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,173.0 | 1,314.0 | 1.65× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 703.7 | 425.3 | 1.65× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 536.6 | 324.0 | 1.66× faster |
| logical xor | 1,024 elements | 939.8 | 567.4 | 1.66× faster |
| remainder | 1,024 elements | 4,984.8 | 3,009.0 | 1.66× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,914.5 | 6,570.0 | 1.66× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,516.0 | 910.0 | 1.67× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,516.0 | 910.0 | 1.67× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,516.0 | 910.0 | 1.67× faster |
| in-place bitwise and | 3 elements | 1,013.0 | 608.0 | 1.67× faster |
| in-place bitwise or | 3 elements | 1,013.0 | 608.0 | 1.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,516.5 | 910.0 | 1.67× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,053.0 | 3,032.0 | 1.67× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,032.5 | 1,819.5 | 1.67× faster |
| Output reuse: add | 8 × 3, float64 | 455.7 | 273.4 | 1.67× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,537.0 | 2,122.0 | 1.67× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,537.0 | 2,122.0 | 1.67× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,032.0 | 1,819.0 | 1.67× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,516.0 | 909.5 | 1.67× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,032.0 | 1,819.0 | 1.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,516.0 | 909.5 | 1.67× faster |
| Output reuse: divide | 8 × 3, float64 | 455.6 | 273.3 | 1.67× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,517.0 | 910.0 | 1.67× faster |
| in-place bitwise or | 1,024 elements | 1,519.0 | 911.0 | 1.67× faster |
| in-place left shift | 1,024 elements | 1,519.0 | 910.9 | 1.67× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,516.0 | 909.0 | 1.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,516.5 | 909.0 | 1.67× faster |
| Arguments: transpose axes | 8 × 3, float64 | 541.7 | 324.0 | 1.67× faster |
| integer divmod | 1,024 elements, int64 | 2,030.8 | 1,211.9 | 1.68× faster |
| Output reuse: square | 512 × 3, float64 | 577.1 | 344.3 | 1.68× faster |
| where(condition): 1d | 512 elements | 1,101.7 | 657.0 | 1.68× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,510.0 | 6,266.0 | 1.68× faster |
| greater | 1,024 elements | 467.1 | 278.4 | 1.68× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,244.0 | 2,526.0 | 1.68× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 12,230.0 | 7,277.0 | 1.68× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,447.4 | 3,240.0 | 1.68× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,235.0 | 1,921.0 | 1.68× faster |
| Output reuse: log | 512 × 3, float64 | 5,442.3 | 3,230.0 | 1.68× faster |
| 2D vector addition | pre-existing rows | 301.8 | 179.0 | 1.69× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,364.5 | 809.0 | 1.69× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,729.0 | 1,617.5 | 1.69× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,728.9 | 1,617.0 | 1.69× faster |
| integer operator.equal | 1,024 elements, int64 | 488.9 | 289.3 | 1.69× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,224.0 | 1,314.0 | 1.69× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,224.0 | 1,314.0 | 1.69× faster |
| trunc | 1,024 elements | 403.0 | 237.9 | 1.69× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,082.5 | 1,819.0 | 1.69× faster |
| power | 1,024 elements | 6,872.0 | 4,052.3 | 1.70× faster |
| pow | 1,024 elements | 6,856.5 | 4,043.0 | 1.70× faster |
| integer equal | 1,024 elements, int64 | 472.0 | 278.3 | 1.70× faster |
| around.decimals | 1,024 elements | 2,181.5 | 1,285.9 | 1.70× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,492.7 | 4,409.6 | 1.70× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,718.0 | 1,011.0 | 1.70× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,718.0 | 1,011.0 | 1.70× faster |
| Output reuse: signbit | 512 × 3, float64 | 516.4 | 303.7 | 1.70× faster |
| bincount | 3 elements | 268.8 | 158.0 | 1.70× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,647.8 | 1,554.2 | 1.70× faster |
| Output reuse: sin | 8 × 3, float64 | 465.8 | 273.4 | 1.70× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,931.0 | 1,718.0 | 1.71× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,931.0 | 1,718.0 | 1.71× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,931.0 | 1,718.0 | 1.71× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,143.5 | 2,426.0 | 1.71× faster |
| less | 1,024 elements | 475.4 | 278.3 | 1.71× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 536.6 | 313.9 | 1.71× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 536.6 | 313.9 | 1.71× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,213.0 | 707.5 | 1.71× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,213.0 | 707.5 | 1.71× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,639.0 | 2,122.5 | 1.71× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,426.0 | 1,415.0 | 1.71× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,213.0 | 707.0 | 1.72× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,213.0 | 707.0 | 1.72× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,213.0 | 707.0 | 1.72× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,213.0 | 707.0 | 1.72× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,213.0 | 707.0 | 1.72× faster |
| 3D vector component-wise multiplication | pre-existing rows | 312.2 | 181.6 | 1.72× faster |
| 3D vector addition | pre-existing rows | 310.6 | 180.6 | 1.72× faster |
| Arguments: empty like shape | 8 × 3, float64 | 435.4 | 253.1 | 1.72× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,346.0 | 2,526.0 | 1.72× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,133.0 | 1,819.0 | 1.72× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,133.0 | 1,819.0 | 1.72× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,133.0 | 1,819.0 | 1.72× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,133.0 | 1,819.0 | 1.72× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,133.0 | 1,819.0 | 1.72× faster |
| Output reuse: ceil | 512 × 3, float64 | 567.0 | 329.1 | 1.72× faster |
| fmax | 1,024 elements | 487.0 | 282.5 | 1.72× faster |
| log2 | 1,024 elements | 3,622.3 | 2,100.5 | 1.72× faster |
| fmin | 1,024 elements | 486.5 | 282.0 | 1.73× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,407.5 | 3,133.0 | 1.73× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,920.0 | 1,112.0 | 1.73× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,921.0 | 1,112.0 | 1.73× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,194.0 | 2,426.0 | 1.73× faster |
| Array method: flatten | 1,024 elements | 393.3 | 227.5 | 1.73× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 10,308.5 | 5,962.0 | 1.73× faster |
| integer operator.greater equal | 1,024 elements, int64 | 491.3 | 284.1 | 1.73× faster |
| Arguments: transpose axes | 512 × 3, float64 | 648.0 | 374.7 | 1.73× faster |
| integer operator.less | 1,024 elements, int64 | 493.8 | 285.4 | 1.73× faster |
| Output reuse: multiply | 8 × 3, float64 | 455.6 | 263.3 | 1.73× faster |
| isfinite | 1,024 elements | 365.5 | 211.1 | 1.73× faster |
| Output reuse: hypot | 8 × 3, float64 | 526.5 | 303.8 | 1.73× faster |
| take | 1,024 elements | 1,422.1 | 819.6 | 1.74× faster |
| Arguments: take clip | 8 × 3, float64 | 931.5 | 536.6 | 1.74× faster |
| log | 1,024 elements | 3,657.8 | 2,106.1 | 1.74× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 10,005.5 | 5,760.5 | 1.74× faster |
| Arguments: astype dtype | 8 × 3, float64 | 334.2 | 192.4 | 1.74× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 10,713.0 | 6,165.0 | 1.74× faster |
| prod | 1,024 elements | 1,945.1 | 1,119.3 | 1.74× faster |
| integer subtract | 1,024 elements, int64 | 529.8 | 304.1 | 1.74× faster |
| integer multiply | 1,024 elements, int64 | 688.5 | 395.1 | 1.74× faster |
| fmin | 3 elements | 294.6 | 168.6 | 1.75× faster |
| log1p | 1,024 elements | 4,939.6 | 2,825.0 | 1.75× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,415.0 | 809.0 | 1.75× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,415.0 | 809.0 | 1.75× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,415.0 | 809.0 | 1.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,830.0 | 1,618.0 | 1.75× faster |
| not equal | 1,024 elements | 501.7 | 286.8 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,830.5 | 1,618.0 | 1.75× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,415.5 | 809.0 | 1.75× faster |
| Output reuse: rint | 512 × 3, float64 | 567.0 | 324.0 | 1.75× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,537.0 | 2,021.0 | 1.75× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,830.0 | 1,617.0 | 1.75× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,415.0 | 808.5 | 1.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,476.5 | 1,415.0 | 1.75× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 558.7 | 318.8 | 1.75× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,106.5 | 5,761.0 | 1.75× faster |
| integer not equal | 1,024 elements, int64 | 498.8 | 284.3 | 1.75× faster |
| Arguments: sort descending | 512 × 3, float64 | 7,482.6 | 4,262.8 | 1.76× faster |
| Output reuse: less equal | 512 × 3, float64 | 729.0 | 415.1 | 1.76× faster |
| Output reuse: greater equal | 512 × 3, float64 | 729.0 | 415.1 | 1.76× faster |
| round.decimals | 1,024 elements | 2,251.9 | 1,281.9 | 1.76× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,931.0 | 1,667.5 | 1.76× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 551.6 | 313.7 | 1.76× faster |
| left shift | 1,024 elements | 581.8 | 330.8 | 1.76× faster |
| Output reuse: abs | 8 × 3, float64 | 374.7 | 212.7 | 1.76× faster |
| 2D vector component-wise multiplication | pre-existing rows | 317.5 | 180.2 | 1.76× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,864.0 | 6,165.0 | 1.76× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,389.7 | 788.4 | 1.76× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,066.5 | 6,266.0 | 1.77× faster |
| Array method: astype | 3 elements | 263.4 | 149.0 | 1.77× faster |
| Output reuse: minimum | 8 × 3, float64 | 465.8 | 263.3 | 1.77× faster |
| operator.xor | 1,024 elements | 543.3 | 307.0 | 1.77× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,106.5 | 5,710.0 | 1.77× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,022.6 | 577.1 | 1.77× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,941.5 | 2,223.5 | 1.77× faster |
| integer operator.less equal | 1,024 elements, int64 | 499.7 | 281.8 | 1.77× faster |
| integer operator.greater | 1,024 elements, int64 | 491.9 | 277.4 | 1.77× faster |
| integer maximum | 1,024 elements, int64 | 492.7 | 277.8 | 1.77× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 16,549.8 | 9,315.3 | 1.78× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,617.0 | 910.0 | 1.78× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,234.5 | 1,820.0 | 1.78× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,617.5 | 910.0 | 1.78× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,702.0 | 5,457.5 | 1.78× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,234.0 | 1,819.0 | 1.78× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,234.0 | 1,819.0 | 1.78× faster |
| bitwise or | 1,024 elements | 552.6 | 310.7 | 1.78× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,617.0 | 909.0 | 1.78× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,617.0 | 909.0 | 1.78× faster |
| Output reuse: floor | 512 × 3, float64 | 577.2 | 324.1 | 1.78× faster |
| Output reuse: abs | 512 × 3, float64 | 577.1 | 324.0 | 1.78× faster |
| atleast 2d | 3 elements | 378.7 | 212.6 | 1.78× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,781.2 | 4,364.0 | 1.78× faster |
| integer divmod | 3 elements, int64 | 615.2 | 344.9 | 1.78× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 921.4 | 516.4 | 1.78× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,263.5 | 708.0 | 1.78× faster |
| 3D vector subtraction | pre-existing rows | 314.9 | 176.0 | 1.79× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 10,310.0 | 5,761.0 | 1.79× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,719.0 | 960.0 | 1.79× faster |
| trunc | 3 elements | 260.2 | 145.3 | 1.79× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,346.0 | 2,426.0 | 1.79× faster |
| bitwise xor | 1,024 elements | 558.1 | 310.8 | 1.80× faster |
| Output reuse: equal | 512 × 3, float64 | 729.0 | 405.1 | 1.80× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,639.0 | 2,022.0 | 1.80× faster |
| Output reuse: signbit | 8 × 3, float64 | 364.5 | 202.5 | 1.80× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,638.0 | 2,021.0 | 1.80× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,729.0 | 1,516.0 | 1.80× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,729.0 | 1,516.0 | 1.80× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,729.0 | 1,516.0 | 1.80× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,639.0 | 2,021.5 | 1.80× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,548.0 | 2,526.0 | 1.80× faster |
| bitwise and | 1,024 elements | 560.4 | 311.1 | 1.80× faster |
| true divide | 3 elements | 276.2 | 153.2 | 1.80× faster |
| divide | 3 elements | 277.2 | 153.6 | 1.80× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,285.0 | 1,820.0 | 1.80× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,830.0 | 1,566.5 | 1.81× faster |
| square | 3 elements | 256.2 | 141.8 | 1.81× faster |
| integer minimum | 1,024 elements, int64 | 506.3 | 280.1 | 1.81× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,841.0 | 2,123.0 | 1.81× faster |
| equal | 3 elements | 286.1 | 158.1 | 1.81× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,612.0 | 5,861.0 | 1.81× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,162.3 | 641.8 | 1.81× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,465.5 | 809.0 | 1.81× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,931.0 | 1,618.0 | 1.81× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,862.0 | 3,234.0 | 1.81× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 496.2 | 273.4 | 1.81× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,042.5 | 2,223.0 | 1.82× faster |
| logical xor | 3 elements | 296.0 | 162.6 | 1.82× faster |
| Output reuse: remainder | 8 × 3, float64 | 617.6 | 339.2 | 1.82× faster |
| array split | 1,024 elements | 4,569.5 | 2,509.5 | 1.82× faster |
| operator.left shift | 1,024 elements | 595.1 | 326.7 | 1.82× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 572.1 | 313.9 | 1.82× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,133.0 | 1,718.0 | 1.82× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,134.0 | 1,718.5 | 1.82× faster |
| Output reuse: exp | 512 × 3, float64 | 4,758.9 | 2,607.2 | 1.83× faster |
| integer operator.multiply | 1,024 elements, int64 | 679.4 | 371.8 | 1.83× faster |
| Output reuse: left shift | 8 × 3, int64 | 536.6 | 293.6 | 1.83× faster |
| integer operator.not equal | 1,024 elements, int64 | 523.2 | 286.2 | 1.83× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,235.0 | 1,769.0 | 1.83× faster |
| integer operator.subtract | 1,024 elements, int64 | 578.9 | 316.5 | 1.83× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,804.0 | 5,357.0 | 1.83× faster |
| in-place left shift | 3 elements | 1,114.0 | 608.0 | 1.83× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,334.9 | 1,820.0 | 1.83× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,559.5 | 3,033.0 | 1.83× faster |
| Output reuse: add | 512 × 3, float64 | 779.6 | 425.3 | 1.83× faster |
| 2D vector subtraction | pre-existing rows | 312.4 | 170.4 | 1.83× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,335.0 | 1,819.0 | 1.83× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 3,335.0 | 1,819.0 | 1.83× faster |
| copysign | 3 elements | 290.6 | 158.5 | 1.83× faster |
| fmin.different | 1,024 elements | 459.7 | 250.6 | 1.83× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,106.0 | 5,507.6 | 1.83× faster |
| arctan2 | 3 elements | 293.9 | 160.1 | 1.84× faster |
| maximum | 3 elements | 279.0 | 151.6 | 1.84× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,325.0 | 1,263.0 | 1.84× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,399.0 | 5,104.0 | 1.84× faster |
| arcsinh | 1,024 elements | 6,670.5 | 3,621.3 | 1.84× faster |
| logical or | 3 elements | 294.7 | 159.9 | 1.84× faster |
| Array method: all | 1,024 elements | 859.9 | 466.5 | 1.84× faster |
| arcsin | 1,024 elements | 4,081.5 | 2,213.9 | 1.84× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,425.0 | 1,314.0 | 1.85× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,702.5 | 5,256.0 | 1.85× faster |
| fmax | 3 elements | 292.6 | 158.5 | 1.85× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,426.0 | 1,314.0 | 1.85× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,217.5 | 6,064.0 | 1.85× faster |
| Array protocol: pickle | 1,024 int64 elements | 5,171.2 | 2,791.1 | 1.85× faster |
| fabs | 3 elements | 260.7 | 140.7 | 1.85× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,379.0 | 3,437.5 | 1.86× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,314.0 | 708.0 | 1.86× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,314.0 | 708.0 | 1.86× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,314.0 | 708.0 | 1.86× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,941.0 | 2,123.0 | 1.86× faster |
| arctan | 3 elements | 237.9 | 128.1 | 1.86× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,941.0 | 2,122.0 | 1.86× faster |
| exp | 1,024 elements | 3,191.5 | 1,718.3 | 1.86× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,314.0 | 707.0 | 1.86× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,314.0 | 707.0 | 1.86× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,314.0 | 707.0 | 1.86× faster |
| operator.divmod | 3 elements | 647.9 | 348.2 | 1.86× faster |
| operator.right shift | 1,024 elements | 642.8 | 345.3 | 1.86× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,673.0 | 6,266.0 | 1.86× faster |
| Output reuse: concatenate | 8 × 3, float64 | 698.6 | 374.6 | 1.86× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,830.0 | 1,516.0 | 1.87× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,830.0 | 1,516.0 | 1.87× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,830.0 | 1,516.0 | 1.87× faster |
| floor | 1,024 elements | 428.2 | 229.3 | 1.87× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,172.5 | 626.7 | 1.87× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,042.9 | 556.9 | 1.87× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,346.6 | 718.9 | 1.87× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,516.0 | 809.0 | 1.87× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,032.0 | 1,617.0 | 1.88× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,516.0 | 808.0 | 1.88× faster |
| integer pow | 1,024 elements, int64 | 1,419.5 | 756.5 | 1.88× faster |
| ceil | 1,024 elements | 444.9 | 237.1 | 1.88× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,571.5 | 6,165.0 | 1.88× faster |
| diagonal | 32 × 32 | 542.7 | 289.1 | 1.88× faster |
| square | 1,024 elements | 420.2 | 223.8 | 1.88× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,133.0 | 1,667.5 | 1.88× faster |
| integer power | 1,024 elements, int64 | 1,413.2 | 751.6 | 1.88× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,234.0 | 1,718.5 | 1.88× faster |
| Output reuse: fmax | 512 × 3, float64 | 972.0 | 516.4 | 1.88× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,234.0 | 1,718.0 | 1.88× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,234.0 | 1,718.0 | 1.88× faster |
| Output reuse: fmin | 512 × 3, float64 | 840.4 | 445.5 | 1.89× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,194.5 | 2,223.0 | 1.89× faster |
| greater | 3 elements | 276.5 | 146.5 | 1.89× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,718.0 | 910.0 | 1.89× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,436.5 | 1,819.0 | 1.89× faster |
| integer floor divide | 3 elements, int64 | 279.9 | 148.1 | 1.89× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,382.2 | 15,504.8 | 1.90× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,638.5 | 1,920.0 | 1.90× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,920.0 | 1,011.0 | 1.90× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,841.0 | 2,021.5 | 1.90× faster |
| ceil | 3 elements | 260.8 | 137.2 | 1.90× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,702.5 | 5,104.0 | 1.90× faster |
| integer less equal | 3 elements, int64 | 283.1 | 148.9 | 1.90× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,723.0 | 6,164.5 | 1.90× faster |
| integer operator.power | 1,024 elements, int64 | 1,442.0 | 756.9 | 1.91× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,082.5 | 1,617.0 | 1.91× faster |
| arcsinh | 3 elements | 273.4 | 143.3 | 1.91× faster |
| floor | 3 elements | 261.5 | 137.0 | 1.91× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,284.5 | 1,718.0 | 1.91× faster |
| ndim | 3 elements | 166.6 | 87.1 | 1.91× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 445.5 | 232.9 | 1.91× faster |
| left shift | 3 elements | 278.9 | 145.8 | 1.91× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,447.0 | 2,324.5 | 1.91× faster |
| indices | 32 × 32 | 2,450.8 | 1,280.8 | 1.91× faster |
| rint | 1,024 elements | 412.1 | 215.2 | 1.91× faster |
| minimum | 3 elements | 295.1 | 154.1 | 1.91× faster |
| integer add | 3 elements, int64 | 267.9 | 139.8 | 1.92× faster |
| right shift | 1,024 elements | 616.5 | 321.7 | 1.92× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,811.0 | 3,032.0 | 1.92× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,325.0 | 1,213.0 | 1.92× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,623.5 | 6,064.0 | 1.92× faster |
| signbit | 3 elements | 236.9 | 123.5 | 1.92× faster |
| ndim | 1,024 elements | 167.1 | 87.1 | 1.92× faster |
| bincount | 1,024 elements | 1,253.0 | 653.1 | 1.92× faster |
| positive | 3 elements | 242.0 | 126.0 | 1.92× faster |
| integer greater equal | 3 elements, int64 | 258.6 | 134.6 | 1.92× faster |
| Output reuse: minimum | 512 × 3, float64 | 992.3 | 516.3 | 1.92× faster |
| not equal | 3 elements | 292.8 | 152.3 | 1.92× faster |
| empty like | 1,024 elements | 224.8 | 116.9 | 1.92× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,527.0 | 1,314.0 | 1.92× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,768.0 | 8,187.0 | 1.93× faster |
| integer pow | 3 elements, int64 | 286.6 | 148.7 | 1.93× faster |
| Output reuse: maximum | 512 × 3, float64 | 977.1 | 506.3 | 1.93× faster |
| logical and | 1,024 elements | 830.8 | 430.2 | 1.93× faster |
| right shift | 3 elements | 278.9 | 144.3 | 1.93× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,931.0 | 1,516.0 | 1.93× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,932.0 | 1,516.0 | 1.93× faster |
| integer less | 3 elements, int64 | 279.3 | 144.4 | 1.93× faster |
| log10 | 3 elements | 259.7 | 134.2 | 1.94× faster |
| interp.periodic | 1,024 elements | 23,404.1 | 12,085.5 | 1.94× faster |
| less | 3 elements | 289.2 | 149.3 | 1.94× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,134.0 | 1,617.0 | 1.94× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,937.0 | 6,671.0 | 1.94× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,335.0 | 1,719.0 | 1.94× faster |
| bitwise and | 3 elements | 283.4 | 146.0 | 1.94× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,335.0 | 1,718.0 | 1.94× faster |
| integer power | 3 elements, int64 | 279.3 | 143.8 | 1.94× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,104.0 | 2,627.5 | 1.94× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,410.0 | 5,356.5 | 1.94× faster |
| cos | 3 elements | 266.9 | 137.3 | 1.94× faster |
| empty like | 3 elements | 194.9 | 100.2 | 1.95× faster |
| arange | 3 elements | 340.0 | 174.6 | 1.95× faster |
| tan | 3 elements | 270.1 | 138.6 | 1.95× faster |
| bitwise xor | 3 elements | 282.9 | 144.7 | 1.96× faster |
| integer negative | 1,024 elements, int64 | 438.6 | 224.3 | 1.96× faster |
| Output reuse: left shift | 512 × 3, int64 | 931.5 | 475.9 | 1.96× faster |
| sinh | 3 elements | 275.4 | 140.7 | 1.96× faster |
| Output reuse: right shift | 512 × 3, int64 | 931.6 | 475.9 | 1.96× faster |
| Output reuse: arccos | 8 × 3, float64 | 475.9 | 243.1 | 1.96× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 29,816.8 | 15,211.6 | 1.96× faster |
| random.uniform | 1,024 elements | 4,918.9 | 2,508.5 | 1.96× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,779.5 | 1,416.0 | 1.96× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,779.0 | 1,415.0 | 1.96× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 11,320.0 | 5,761.0 | 1.96× faster |
| abs | 1,024 elements | 439.0 | 223.3 | 1.97× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,202.8 | 611.5 | 1.97× faster |
| integer equal | 3 elements, int64 | 283.0 | 143.8 | 1.97× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 2,248.9 | 1,142.2 | 1.97× faster |
| 3D vector component-wise division | pre-existing rows | 306.1 | 155.4 | 1.97× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 668.3 | 339.2 | 1.97× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,385.5 | 1,718.0 | 1.97× faster |
| diagonal | 1 × 3 | 552.8 | 280.5 | 1.97× faster |
| logical and | 3 elements | 294.1 | 148.8 | 1.98× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,632.6 | 1,331.5 | 1.98× faster |
| greater equal | 3 elements | 291.7 | 147.5 | 1.98× faster |
| rint | 3 elements | 253.6 | 128.1 | 1.98× faster |
| integer remainder | 3 elements, int64 | 277.5 | 140.0 | 1.98× faster |
| sin | 3 elements | 264.7 | 133.5 | 1.98× faster |
| integer not equal | 3 elements, int64 | 286.4 | 144.4 | 1.98× faster |
| expm1 | 3 elements | 263.3 | 132.6 | 1.99× faster |
| frombuffer | 1,024 elements | 230.4 | 115.9 | 1.99× faster |
| split | 1,024 elements | 5,095.5 | 2,562.2 | 1.99× faster |
| bitwise not | 3 elements | 258.5 | 129.9 | 1.99× faster |
| integer minimum | 3 elements, int64 | 271.3 | 136.3 | 1.99× faster |
| Output reuse: tan | 512 × 3, float64 | 5,994.1 | 3,007.3 | 1.99× faster |
| Array method: max | 1,024 elements | 531.3 | 266.5 | 1.99× faster |
| integer greater | 3 elements, int64 | 305.2 | 152.8 | 2.00× faster |
| integer multiply | 3 elements, int64 | 286.2 | 143.2 | 2.00× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,617.0 | 809.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,617.0 | 809.0 | 2.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,425.0 | 1,213.0 | 2.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,425.0 | 1,213.0 | 2.00× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,617.5 | 809.0 | 2.00× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,437.0 | 1,719.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,447.0 | 2,224.0 | 2.00× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 465.7 | 232.9 | 2.00× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 12,129.0 | 6,065.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,840.0 | 1,920.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,133.0 | 1,566.5 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,830.0 | 1,415.0 | 2.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,426.0 | 1,213.0 | 2.00× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,426.0 | 1,213.0 | 2.00× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,032.0 | 1,516.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,234.0 | 1,617.0 | 2.00× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,032.0 | 1,516.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,436.0 | 1,718.0 | 2.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,022.0 | 1,011.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,718.0 | 859.0 | 2.00× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 789.8 | 394.9 | 2.00× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,042.5 | 2,021.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,649.0 | 2,324.0 | 2.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,122.5 | 1,061.0 | 2.00× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,841.0 | 1,920.0 | 2.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,830.0 | 1,414.5 | 2.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,224.0 | 1,111.0 | 2.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,022.0 | 1,010.0 | 2.00× faster |
| integer mod | 3 elements, int64 | 285.2 | 142.4 | 2.00× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,464.4 | 5,224.6 | 2.00× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 21,276.0 | 10,613.0 | 2.00× faster |
| integer negative | 3 elements, int64 | 258.9 | 129.0 | 2.01× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,178.0 | 6,063.5 | 2.01× faster |
| integer subtract | 3 elements, int64 | 278.4 | 138.6 | 2.01× faster |
| array split | 3 elements | 3,927.6 | 1,955.2 | 2.01× faster |
| less equal | 3 elements | 294.7 | 146.7 | 2.01× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,630.2 | 810.1 | 2.01× faster |
| integer positive | 3 elements, int64 | 261.1 | 129.5 | 2.02× faster |
| sign | 3 elements | 271.9 | 134.8 | 2.02× faster |
| arccos | 3 elements | 274.4 | 136.0 | 2.02× faster |
| copy | 1,024 elements | 486.0 | 240.5 | 2.02× faster |
| Output reuse: clip | 512 × 3, float64 | 1,883.3 | 931.5 | 2.02× faster |
| 2D vector component-wise division | pre-existing rows | 303.3 | 150.0 | 2.02× faster |
| invert | 3 elements | 259.1 | 128.1 | 2.02× faster |
| integer absolute | 3 elements, int64 | 264.0 | 130.5 | 2.02× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,784.5 | 6,316.5 | 2.02× faster |
| squeeze | 1 × 16 × 64 | 250.1 | 123.5 | 2.03× faster |
| logical not | 3 elements | 262.3 | 129.3 | 2.03× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 31,343.1 | 15,434.0 | 2.03× faster |
| log1p | 3 elements | 267.3 | 131.6 | 2.03× faster |
| Output reuse: vecdot | 8 × 3, float64 | 658.2 | 324.0 | 2.03× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,561.6 | 768.2 | 2.03× faster |
| integer operator.equal | 3 elements, int64 | 315.8 | 155.1 | 2.04× faster |
| integer operator.remainder | 3 elements, int64 | 287.3 | 141.1 | 2.04× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 31,570.5 | 15,504.8 | 2.04× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 13,998.5 | 6,873.0 | 2.04× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,012.5 | 496.2 | 2.04× faster |
| negative | 1,024 elements | 452.4 | 220.8 | 2.05× faster |
| Array method: min | 1,024 elements | 562.8 | 274.6 | 2.05× faster |
| bitwise invert | 3 elements | 260.5 | 127.0 | 2.05× faster |
| absolute | 1,024 elements | 458.7 | 223.6 | 2.05× faster |
| hypot | 3 elements | 289.6 | 141.0 | 2.05× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 11,421.0 | 5,559.0 | 2.05× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 275.2 | 133.9 | 2.06× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,739.0 | 1,819.0 | 2.06× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 7,479.0 | 3,638.0 | 2.06× faster |
| Array protocol: pickle | 3 int64 elements | 4,684.2 | 2,278.0 | 2.06× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,638.0 | 1,769.0 | 2.06× faster |
| Output reuse: greater | 512 × 3, float64 | 729.0 | 354.4 | 2.06× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,813.0 | 5,255.5 | 2.06× faster |
| integer operator.greater | 3 elements, int64 | 311.0 | 151.0 | 2.06× faster |
| integer operator.power | 3 elements, int64 | 304.5 | 147.8 | 2.06× faster |
| logical or | 1,024 elements | 831.4 | 403.5 | 2.06× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,436.0 | 1,667.5 | 2.06× faster |
| isfinite | 3 elements | 256.7 | 124.5 | 2.06× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,335.0 | 1,617.0 | 2.06× faster |
| integer operator.add | 1,024 elements, int64 | 556.2 | 269.2 | 2.07× faster |
| Output reuse: floor divide | 8 × 3, float64 | 627.8 | 303.8 | 2.07× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,399.0 | 4,548.0 | 2.07× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,133.0 | 1,516.0 | 2.07× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,133.0 | 1,516.0 | 2.07× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,133.0 | 1,516.0 | 2.07× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,133.0 | 1,516.0 | 2.07× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,637.6 | 1,275.8 | 2.07× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,032.0 | 1,465.5 | 2.07× faster |
| integer add | 1,024 elements, int64 | 550.0 | 265.7 | 2.07× faster |
| fmin.different | 3 elements | 255.7 | 123.5 | 2.07× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,931.0 | 1,415.0 | 2.07× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,931.0 | 1,415.0 | 2.07× faster |
| negative | 3 elements | 263.7 | 127.2 | 2.07× faster |
| integer operator.not equal | 3 elements, int64 | 312.5 | 150.5 | 2.08× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,729.0 | 1,314.0 | 2.08× faster |
| integer operator.multiply | 3 elements, int64 | 294.9 | 141.9 | 2.08× faster |
| expm1 | 1,024 elements | 3,815.7 | 1,834.7 | 2.08× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,045.5 | 4,345.5 | 2.08× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,634.0 | 6,065.0 | 2.08× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,527.0 | 1,213.0 | 2.08× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,527.0 | 1,213.0 | 2.08× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,527.0 | 1,213.0 | 2.08× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,527.0 | 1,213.0 | 2.08× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,789.5 | 1,819.0 | 2.08× faster |
| column stack | 1,024 elements | 1,714.7 | 822.7 | 2.08× faster |
| Output reuse: round | 512 × 3, float64 | 1,225.1 | 587.3 | 2.09× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 17,081.5 | 8,186.5 | 2.09× faster |
| operator.left shift | 3 elements | 308.3 | 147.6 | 2.09× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 465.7 | 222.8 | 2.09× faster |
| bitwise or | 3 elements | 293.3 | 140.3 | 2.09× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 465.8 | 222.8 | 2.09× faster |
| Output reuse: subtract | 8 × 3, float64 | 465.8 | 222.8 | 2.09× faster |
| integer operator.bitwise and | 3 elements, int64 | 312.2 | 149.3 | 2.09× faster |
| integer operator.less | 3 elements, int64 | 311.3 | 148.8 | 2.09× faster |
| abs | 3 elements | 258.6 | 123.6 | 2.09× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,710.0 | 2,729.0 | 2.09× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,447.0 | 2,122.0 | 2.10× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,447.0 | 2,122.0 | 2.10× faster |
| absolute | 3 elements | 265.7 | 126.7 | 2.10× faster |
| unique: return counts | 512 elements | 7,231.9 | 3,446.7 | 2.10× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,122.0 | 1,011.0 | 2.10× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,122.0 | 1,011.0 | 2.10× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,122.5 | 1,011.0 | 2.10× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,123.0 | 1,011.0 | 2.10× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,123.0 | 1,011.0 | 2.10× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,183.5 | 1,516.0 | 2.10× faster |
| operator.right shift | 3 elements | 307.1 | 146.2 | 2.10× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,122.5 | 1,010.0 | 2.10× faster |
| log | 3 elements | 266.3 | 126.6 | 2.10× faster |
| log2 | 3 elements | 266.3 | 126.6 | 2.10× faster |
| integer operator.greater equal | 3 elements, int64 | 312.7 | 148.6 | 2.10× faster |
| integer operator.bitwise or | 3 elements, int64 | 314.0 | 149.1 | 2.11× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,925.0 | 5,660.0 | 2.11× faster |
| Output reuse: power | 8 × 3, float64 | 597.4 | 283.5 | 2.11× faster |
| copy | 3 elements | 321.5 | 152.4 | 2.11× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,840.0 | 1,819.0 | 2.11× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,840.5 | 1,819.0 | 2.11× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,841.0 | 1,819.0 | 2.11× faster |
| exp | 3 elements | 264.3 | 125.0 | 2.11× faster |
| Output reuse: expm1 | 512 × 3, float64 | 5,999.2 | 2,835.1 | 2.12× faster |
| operator.xor | 3 elements | 306.9 | 144.9 | 2.12× faster |
| 2D vector absolute value | pre-existing rows | 259.5 | 122.3 | 2.12× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,510.0 | 4,952.0 | 2.12× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,436.0 | 1,617.0 | 2.12× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,436.0 | 1,617.0 | 2.12× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,436.0 | 1,617.0 | 2.12× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,154.0 | 2,425.0 | 2.13× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,437.0 | 1,617.0 | 2.13× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,155.0 | 2,425.0 | 2.13× faster |
| integer operator.less equal | 3 elements, int64 | 319.1 | 150.1 | 2.13× faster |
| isscalar | 3 elements | 532.6 | 250.1 | 2.13× faster |
| integer operator.subtract | 3 elements, int64 | 318.7 | 149.4 | 2.13× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,234.0 | 1,516.0 | 2.13× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,234.0 | 1,516.0 | 2.13× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,234.0 | 1,516.0 | 2.13× faster |
| sqrt | 3 elements | 261.0 | 122.3 | 2.13× faster |
| Output reuse: right shift | 8 × 3, int64 | 627.7 | 293.6 | 2.14× faster |
| tan | 1,024 elements | 4,419.6 | 2,066.8 | 2.14× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,096.0 | 4,245.0 | 2.14× faster |
| isnan | 3 elements | 227.8 | 106.3 | 2.14× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 11,926.5 | 5,559.0 | 2.15× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,173.0 | 1,011.0 | 2.15× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 4,346.0 | 2,021.0 | 2.15× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 4,346.0 | 2,021.0 | 2.15× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,830.0 | 1,314.0 | 2.15× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,830.0 | 1,314.0 | 2.15× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,830.0 | 1,314.0 | 2.15× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,830.0 | 1,313.5 | 2.15× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,830.0 | 1,313.5 | 2.15× faster |
| isscalar | 1,024 elements | 534.6 | 247.6 | 2.16× faster |
| Output reuse: equal | 8 × 3, float64 | 480.9 | 222.7 | 2.16× faster |
| integer operator.add | 3 elements, int64 | 307.8 | 142.5 | 2.16× faster |
| Output reuse: not equal | 8 × 3, float64 | 546.7 | 253.1 | 2.16× faster |
| integer maximum | 3 elements, int64 | 283.9 | 131.2 | 2.16× faster |
| integer operator.negative | 1,024 elements, int64 | 473.6 | 218.8 | 2.16× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,628.0 | 1,213.0 | 2.17× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,284.5 | 1,516.0 | 2.17× faster |
| integer abs | 3 elements, int64 | 264.8 | 122.1 | 2.17× faster |
| 3D vector unary plus | pre-existing rows | 286.8 | 132.2 | 2.17× faster |
| isinf | 3 elements | 270.3 | 124.5 | 2.17× faster |
| 3D vector absolute value | pre-existing rows | 269.9 | 124.3 | 2.17× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,910.3 | 879.4 | 2.17× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,449.5 | 4,345.5 | 2.17× faster |
| logical not | 1,024 elements | 745.9 | 342.8 | 2.18× faster |
| signbit | 1,024 elements | 368.1 | 169.1 | 2.18× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,425.0 | 1,112.0 | 2.18× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,425.5 | 1,112.0 | 2.18× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,425.5 | 1,111.0 | 2.18× faster |
| split | 3 elements | 4,455.6 | 2,039.2 | 2.18× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,538.0 | 1,617.0 | 2.19× faster |
| Output reuse: less equal | 8 × 3, float64 | 465.8 | 212.7 | 2.19× faster |
| integer divide | 1,024 elements, int64 | 1,338.0 | 610.4 | 2.19× faster |
| size | 1,024 elements | 203.0 | 92.6 | 2.19× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,880.0 | 1,313.5 | 2.19× faster |
| integer operator.absolute | 3 elements, int64 | 279.8 | 127.5 | 2.19× faster |
| integer operator.negative | 3 elements, int64 | 276.3 | 125.9 | 2.19× faster |
| integer absolute | 1,024 elements, int64 | 477.6 | 217.5 | 2.20× faster |
| 2D vector unary plus | pre-existing rows | 287.8 | 130.9 | 2.20× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,223.0 | 1,011.0 | 2.20× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,223.0 | 1,011.0 | 2.20× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,223.0 | 1,011.0 | 2.20× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,223.5 | 1,011.0 | 2.20× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,223.5 | 1,011.0 | 2.20× faster |
| normalize | 1,024 elements | 1,982.2 | 901.1 | 2.20× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,334.9 | 1,516.0 | 2.20× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,224.0 | 1,011.0 | 2.20× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,224.0 | 1,011.0 | 2.20× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,224.0 | 1,011.0 | 2.20× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,335.0 | 1,516.0 | 2.20× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,335.0 | 1,516.0 | 2.20× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,223.0 | 1,010.5 | 2.20× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 4,447.0 | 2,021.0 | 2.20× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,223.0 | 1,010.0 | 2.20× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 21,579.5 | 9,804.0 | 2.20× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 982.1 | 445.5 | 2.20× faster |
| integer true divide | 1,024 elements, int64 | 1,351.4 | 609.5 | 2.22× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,021.0 | 910.0 | 2.22× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,032.0 | 1,364.0 | 2.22× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,056.3 | 475.1 | 2.22× faster |
| integer abs | 1,024 elements, int64 | 492.9 | 221.6 | 2.22× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 992.3 | 445.5 | 2.23× faster |
| linalg.norm | 1,024 elements | 1,303.1 | 585.0 | 2.23× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,476.0 | 1,111.0 | 2.23× faster |
| operator.floordiv | 3 elements | 320.5 | 143.8 | 2.23× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,930.0 | 1,314.0 | 2.23× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,931.0 | 1,314.0 | 2.23× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,840.0 | 1,718.0 | 2.24× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 7,680.5 | 3,436.0 | 2.24× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,841.0 | 1,718.0 | 2.24× faster |
| integer operator.positive | 3 elements, int64 | 285.7 | 127.7 | 2.24× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,830.0 | 1,263.0 | 2.24× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,385.1 | 617.5 | 2.24× faster |
| integer operator.invert | 3 elements, int64 | 284.2 | 126.6 | 2.24× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 729.0 | 324.1 | 2.25× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 4,548.0 | 2,021.0 | 2.25× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,274.0 | 1,010.0 | 2.25× faster |
| integer positive | 1,024 elements, int64 | 510.1 | 226.0 | 2.26× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,066.5 | 4,901.5 | 2.26× faster |
| Output reuse: cos | 512 × 3, float64 | 5,680.2 | 2,511.1 | 2.26× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,582.0 | 5,558.0 | 2.26× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,436.5 | 1,516.0 | 2.27× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,437.0 | 1,516.0 | 2.27× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,974.4 | 870.8 | 2.27× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,835.0 | 5,659.5 | 2.27× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,527.0 | 1,111.5 | 2.27× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,527.0 | 1,111.0 | 2.27× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,761.0 | 2,527.0 | 2.28× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,760.0 | 2,526.0 | 2.28× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,925.5 | 844.0 | 2.28× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,766.1 | 3,402.1 | 2.28× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,617.0 | 708.0 | 2.28× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,425.5 | 1,061.0 | 2.29× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,941.0 | 1,718.0 | 2.29× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,825.0 | 5,154.0 | 2.29× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,266.0 | 2,729.0 | 2.30× faster |
| copysign | 1,024 elements | 743.2 | 323.5 | 2.30× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,324.0 | 1,011.0 | 2.30× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,325.0 | 1,011.0 | 2.30× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,325.0 | 1,011.0 | 2.30× faster |
| Output reuse: stack | 512 × 3, float64 | 5,194.3 | 2,257.9 | 2.30× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,324.5 | 1,010.0 | 2.30× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,325.0 | 1,010.0 | 2.30× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,840.5 | 1,667.5 | 2.30× faster |
| invert | 1,024 elements | 502.1 | 218.0 | 2.30× faster |
| Output reuse: fmax | 8 × 3, float64 | 536.7 | 232.8 | 2.31× faster |
| bitwise not | 1,024 elements | 503.6 | 217.7 | 2.31× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,224.0 | 960.5 | 2.32× faster |
| Output reuse: take | 512 × 3, float64 | 2,222.5 | 956.8 | 2.32× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 11,976.0 | 5,155.0 | 2.32× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,992.0 | 1,718.0 | 2.32× faster |
| 2D vector negation | pre-existing rows | 280.2 | 120.2 | 2.33× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,122.0 | 910.0 | 2.33× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,123.0 | 910.0 | 2.33× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,123.0 | 910.0 | 2.33× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,537.0 | 1,516.0 | 2.33× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,122.0 | 909.0 | 2.33× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,122.0 | 909.0 | 2.33× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,122.0 | 909.0 | 2.33× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,122.5 | 909.0 | 2.33× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,123.0 | 909.0 | 2.34× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,123.0 | 909.0 | 2.34× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,144.0 | 1,769.0 | 2.34× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 12,786.0 | 5,458.0 | 2.34× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,611.8 | 2,819.8 | 2.34× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 11,623.0 | 4,953.0 | 2.35× faster |
| bitwise invert | 1,024 elements | 507.6 | 215.9 | 2.35× faster |
| 3D vector negation | pre-existing rows | 286.0 | 121.6 | 2.35× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 390.8 | 166.1 | 2.35× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,043.0 | 1,718.0 | 2.35× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,043.0 | 1,718.0 | 2.35× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,043.0 | 1,718.0 | 2.35× faster |
| Output reuse: maximum | 8 × 3, float64 | 536.7 | 227.8 | 2.36× faster |
| integer operator.absolute | 1,024 elements, int64 | 511.6 | 217.1 | 2.36× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,335.0 | 1,415.0 | 2.36× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,335.0 | 1,415.0 | 2.36× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,335.0 | 1,415.0 | 2.36× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,335.5 | 1,415.0 | 2.36× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 14,555.0 | 6,165.5 | 2.36× faster |
| arcsin | 3 elements | 268.3 | 113.4 | 2.37× faster |
| arccos | 1,024 elements | 4,373.2 | 1,844.6 | 2.37× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,348.0 | 3,941.0 | 2.37× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,706.1 | 718.9 | 2.37× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,880.0 | 1,213.0 | 2.37× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,840.0 | 1,617.0 | 2.37× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,264.3 | 4,713.4 | 2.39× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,173.0 | 909.0 | 2.39× faster |
| column stack | 3 elements | 1,158.3 | 483.0 | 2.40× faster |
| result type | 3 elements | 222.9 | 92.9 | 2.40× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,426.0 | 1,011.0 | 2.40× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,426.0 | 1,011.0 | 2.40× faster |
| integer operator.invert | 1,024 elements, int64 | 516.0 | 215.0 | 2.40× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,426.0 | 1,010.5 | 2.40× faster |
| Arguments: tobytes order | 512 × 3, float64 | 875.8 | 364.5 | 2.40× faster |
| result type | 1,024 elements | 221.1 | 92.0 | 2.40× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,846.0 | 5,760.5 | 2.40× faster |
| Array method: max | 3 elements | 411.1 | 170.8 | 2.41× faster |
| vstack | 1,024 elements | 1,640.8 | 681.4 | 2.41× faster |
| Output reuse: copysign | 8 × 3, float64 | 536.6 | 222.8 | 2.41× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,678.5 | 1,111.5 | 2.41× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 11,471.0 | 4,750.0 | 2.41× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,931.0 | 1,213.0 | 2.42× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,931.0 | 1,213.0 | 2.42× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,931.0 | 1,213.0 | 2.42× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,931.0 | 1,213.0 | 2.42× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,931.0 | 1,213.0 | 2.42× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,931.0 | 1,213.0 | 2.42× faster |
| log10 | 1,024 elements | 5,287.9 | 2,188.1 | 2.42× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,436.0 | 1,415.0 | 2.43× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,436.0 | 1,415.0 | 2.43× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,436.0 | 1,415.0 | 2.43× faster |
| Output reuse: positive | 512 × 3, float64 | 911.3 | 374.7 | 2.43× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,660.0 | 2,325.0 | 2.43× faster |
| Output reuse: round | 8 × 3, float64 | 1,012.5 | 415.1 | 2.44× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,223.0 | 910.0 | 2.44× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,223.0 | 910.0 | 2.44× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,223.5 | 910.0 | 2.44× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,224.0 | 910.0 | 2.44× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,224.0 | 910.0 | 2.44× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,224.0 | 910.0 | 2.44× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,224.0 | 910.0 | 2.44× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,223.0 | 909.5 | 2.44× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,223.0 | 909.5 | 2.44× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,223.0 | 909.5 | 2.44× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,223.5 | 909.5 | 2.44× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,671.0 | 2,728.5 | 2.44× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,224.0 | 909.5 | 2.45× faster |
| Array method: min | 3 elements | 443.1 | 181.2 | 2.45× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,223.0 | 909.0 | 2.45× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,223.0 | 909.0 | 2.45× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,223.0 | 909.0 | 2.45× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,223.0 | 909.0 | 2.45× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,223.0 | 909.0 | 2.45× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,223.0 | 909.0 | 2.45× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,223.0 | 909.0 | 2.45× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,223.0 | 909.0 | 2.45× faster |
| integer operator.positive | 1,024 elements, int64 | 516.6 | 211.2 | 2.45× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,223.5 | 909.0 | 2.45× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,223.5 | 909.0 | 2.45× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,224.0 | 909.0 | 2.45× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,224.0 | 909.0 | 2.45× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,224.0 | 909.0 | 2.45× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,224.0 | 909.0 | 2.45× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,224.0 | 909.0 | 2.45× faster |
| diag | 32 elements | 959.4 | 391.8 | 2.45× faster |
| Output reuse: fmin | 8 × 3, float64 | 546.8 | 222.8 | 2.45× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,728.5 | 1,111.5 | 2.45× faster |
| Output reuse: greater | 8 × 3, float64 | 546.7 | 222.7 | 2.45× faster |
| Output reuse: greater equal | 8 × 3, float64 | 546.7 | 222.7 | 2.45× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,729.0 | 1,111.5 | 2.46× faster |
| Output reuse: less | 8 × 3, float64 | 546.8 | 222.7 | 2.46× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,766.6 | 1,533.9 | 2.46× faster |
| Output reuse: power | 512 × 3, float64 | 10,368.3 | 4,222.2 | 2.46× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,468.0 | 2,627.5 | 2.46× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,992.0 | 1,617.0 | 2.47× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,122.0 | 859.0 | 2.47× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,122.0 | 859.0 | 2.47× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,122.9 | 859.0 | 2.47× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,123.0 | 859.0 | 2.47× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,526.5 | 1,011.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,527.0 | 1,011.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,527.0 | 1,011.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,527.0 | 1,011.0 | 2.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,527.0 | 1,011.0 | 2.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,527.0 | 1,011.0 | 2.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,527.0 | 1,011.0 | 2.50× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,779.5 | 1,112.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,032.0 | 1,213.0 | 2.50× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,526.5 | 1,010.5 | 2.50× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,043.0 | 1,617.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,527.0 | 1,010.5 | 2.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,527.0 | 1,010.5 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,274.0 | 909.0 | 2.50× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,274.0 | 909.0 | 2.50× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,239.5 | 5,255.0 | 2.52× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,367.0 | 2,526.0 | 2.52× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 587.3 | 232.9 | 2.52× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,930.5 | 1,162.0 | 2.52× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,218.0 | 4,447.0 | 2.52× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,712.0 | 4,245.0 | 2.52× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,426.0 | 960.0 | 2.53× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,840.0 | 1,516.0 | 2.53× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,840.5 | 1,516.0 | 2.53× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,797.0 | 1,498.6 | 2.53× faster |
| repeat | 1,024 elements | 1,877.7 | 740.2 | 2.54× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,325.0 | 910.0 | 2.55× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,325.0 | 910.0 | 2.55× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,164.4 | 455.6 | 2.56× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,324.0 | 909.0 | 2.56× faster |
| vstack | 3 elements | 1,259.6 | 492.6 | 2.56× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 13,239.0 | 5,154.0 | 2.57× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,638.0 | 1,415.0 | 2.57× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,728.5 | 1,061.0 | 2.57× faster |
| unravel index | 3 elements | 557.4 | 216.7 | 2.57× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,518.5 | 2,527.0 | 2.58× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,133.5 | 1,213.0 | 2.58× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,134.0 | 1,213.0 | 2.58× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,228.1 | 475.1 | 2.58× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,713.0 | 4,143.0 | 2.59× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,960.8 | 758.0 | 2.59× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,223.0 | 859.0 | 2.59× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,334.8 | 899.5 | 2.60× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,627.0 | 1,011.0 | 2.60× faster |
| size | 3 elements | 204.0 | 78.5 | 2.60× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,627.5 | 1,011.0 | 2.60× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,628.0 | 1,011.0 | 2.60× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,628.0 | 1,011.0 | 2.60× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,628.0 | 1,011.0 | 2.60× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,316.3 | 506.3 | 2.60× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,628.0 | 1,010.5 | 2.60× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,627.5 | 1,010.0 | 2.60× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,627.5 | 1,010.0 | 2.60× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,628.0 | 1,010.0 | 2.60× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,027.7 | 394.9 | 2.60× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,689.5 | 1,415.0 | 2.61× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,375.0 | 910.0 | 2.61× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,125.0 | 2,729.0 | 2.61× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,749.5 | 1,819.0 | 2.61× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 14,250.0 | 5,457.0 | 2.61× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,122.0 | 809.0 | 2.62× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,122.0 | 809.0 | 2.62× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,122.0 | 809.0 | 2.62× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,122.0 | 809.0 | 2.62× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,122.0 | 809.0 | 2.62× faster |
| around.decimals | 3 elements | 1,674.7 | 638.4 | 2.62× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,123.0 | 809.0 | 2.62× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,122.5 | 808.0 | 2.63× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,176.0 | 2,729.0 | 2.63× faster |
| unravel index | 1,024 elements | 1,856.5 | 705.7 | 2.63× faster |
| full | 1,024 elements | 749.8 | 285.0 | 2.63× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,599.8 | 607.5 | 2.63× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,931.0 | 1,112.0 | 2.64× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,715.0 | 5,962.0 | 2.64× faster |
| round.decimals | 3 elements | 1,636.2 | 620.7 | 2.64× faster |
| shape | 3 elements | 189.8 | 71.9 | 2.64× faster |
| array equiv | 1,024 elements | 1,350.2 | 510.3 | 2.65× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,274.0 | 859.0 | 2.65× faster |
| arctan2 | 1,024 elements | 8,197.8 | 3,087.8 | 2.65× faster |
| cos | 1,024 elements | 4,332.7 | 1,631.9 | 2.66× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,289.5 | 5,002.5 | 2.66× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,425.0 | 910.0 | 2.66× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,234.0 | 1,213.0 | 2.67× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,234.5 | 1,213.0 | 2.67× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,277.0 | 2,729.0 | 2.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,425.0 | 909.0 | 2.67× faster |
| shape | 1,024 elements | 190.9 | 71.4 | 2.67× faster |
| Arguments: index range | 512 × 3, float64 | 17,557.2 | 6,551.0 | 2.68× faster |
| Output reuse: sin | 512 × 3, float64 | 6,024.5 | 2,247.8 | 2.68× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,734.0 | 4,750.0 | 2.68× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,173.0 | 809.0 | 2.69× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 8,642.0 | 3,214.8 | 2.69× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,883.0 | 2,931.0 | 2.69× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 293.1 | 108.9 | 2.69× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,728.5 | 1,011.0 | 2.70× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,728.5 | 1,011.0 | 2.70× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,324.0 | 859.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,324.5 | 859.0 | 2.71× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,569.0 | 2,425.0 | 2.71× faster |
| divmod | 3 elements | 625.6 | 230.5 | 2.71× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,872.0 | 2,527.0 | 2.72× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,476.0 | 910.0 | 2.72× faster |
| where(condition): 2d | 512 × 2 | 4,265.3 | 1,566.7 | 2.72× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,031.5 | 1,112.0 | 2.73× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,032.0 | 1,112.0 | 2.73× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,677.0 | 6,115.5 | 2.73× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 3,032.5 | 1,112.0 | 2.73× faster |
| sinh | 1,024 elements | 6,349.6 | 2,327.3 | 2.73× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 16,018.5 | 5,861.0 | 2.73× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 444.7 | 162.6 | 2.73× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,740.0 | 1,364.5 | 2.74× faster |
| array equal | 1,024 elements | 1,146.2 | 417.7 | 2.74× faster |
| Output reuse: sinh | 512 × 3, float64 | 9,826.6 | 3,579.3 | 2.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,223.0 | 809.0 | 2.75× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,223.0 | 809.0 | 2.75× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,223.0 | 809.0 | 2.75× faster |
| diag | 3 elements | 811.5 | 295.2 | 2.75× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,224.0 | 809.0 | 2.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,224.0 | 809.0 | 2.75× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,335.0 | 1,212.0 | 2.75× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,335.0 | 1,212.0 | 2.75× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,223.5 | 808.0 | 2.75× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,223.5 | 808.0 | 2.75× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,417.5 | 2,324.0 | 2.76× faster |
| sin | 1,024 elements | 4,029.1 | 1,457.5 | 2.76× faster |
| transpose | 1 × 3 | 319.5 | 115.4 | 2.77× faster |
| reshape | 1,024 elements | 549.8 | 198.5 | 2.77× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,638.0 | 1,313.0 | 2.77× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,511.1 | 906.2 | 2.77× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,377.0 | 496.2 | 2.78× faster |
| bool | scalar 3 | 206.6 | 74.4 | 2.78× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,526.0 | 909.5 | 2.78× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,526.5 | 909.5 | 2.78× faster |
| transpose | 16 × 64 | 323.5 | 116.4 | 2.78× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,526.5 | 909.0 | 2.78× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,527.0 | 909.0 | 2.78× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,527.0 | 909.0 | 2.78× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,527.0 | 909.0 | 2.78× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,239.0 | 4,750.0 | 2.79× faster |
| searchsorted | 1,024 elements | 9,083.4 | 3,248.7 | 2.80× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,461.1 | 879.3 | 2.80× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,830.0 | 1,011.0 | 2.80× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,441.0 | 4,800.5 | 2.80× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,537.0 | 1,263.0 | 2.80× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 19,709.0 | 7,025.0 | 2.81× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,199.8 | 425.3 | 2.82× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,992.0 | 1,415.0 | 2.82× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,426.0 | 859.0 | 2.82× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,715.5 | 5,558.5 | 2.83× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,436.0 | 1,213.0 | 2.83× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,436.0 | 1,213.0 | 2.83× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,436.0 | 1,213.0 | 2.83× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,436.0 | 1,213.0 | 2.83× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,436.0 | 1,213.0 | 2.83× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,436.0 | 1,212.5 | 2.83× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,883.0 | 2,779.0 | 2.84× faster |
| Array method: any | 3 elements | 738.1 | 259.7 | 2.84× faster |
| matmul | 3 elements | 503.2 | 176.2 | 2.86× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,422.6 | 496.1 | 2.87× faster |
| diff | 1,024 elements | 1,644.3 | 573.1 | 2.87× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,324.0 | 809.0 | 2.87× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,649.0 | 1,617.0 | 2.88× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,649.0 | 1,617.0 | 2.88× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,476.0 | 859.0 | 2.88× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,790.0 | 1,314.0 | 2.88× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,628.0 | 910.0 | 2.89× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,627.0 | 909.5 | 2.89× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,627.0 | 909.5 | 2.89× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,627.0 | 909.0 | 2.89× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,628.0 | 909.0 | 2.89× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,456.1 | 849.1 | 2.89× faster |
| count nonzero | 3 elements | 232.9 | 80.5 | 2.89× faster |
| eye | 2 × 2 | 781.2 | 268.8 | 2.91× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,933.5 | 2,729.0 | 2.91× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,234.0 | 1,112.0 | 2.91× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,468.0 | 2,223.0 | 2.91× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,771.5 | 2,325.0 | 2.91× faster |
| nonzero | 1,024 elements | 2,194.1 | 753.3 | 2.91× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,888.3 | 648.0 | 2.91× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,537.0 | 1,213.0 | 2.92× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,218.0 | 3,840.0 | 2.92× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,143.0 | 1,415.0 | 2.93× faster |
| full like | 1,024 elements | 885.5 | 301.7 | 2.94× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,375.0 | 809.0 | 2.94× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,527.0 | 859.0 | 2.94× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,678.0 | 909.0 | 2.95× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 16,119.5 | 5,457.0 | 2.95× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 3,285.0 | 1,112.0 | 2.95× faster |
| array equiv | 3 elements | 1,103.7 | 373.6 | 2.95× faster |
| bool | scalar 1,024 | 206.6 | 69.9 | 2.96× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,588.0 | 1,213.0 | 2.96× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,587.5 | 1,212.5 | 2.96× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,891.0 | 1,314.0 | 2.96× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 4,042.0 | 1,364.5 | 2.96× faster |
| outer | 1,024 elements | 6,389.0 | 2,153.1 | 2.97× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 2,147.7 | 722.7 | 2.97× faster |
| nonzero | 3 elements | 439.9 | 147.3 | 2.99× faster |
| squared distance | 1,024 elements | 1,320.7 | 441.4 | 2.99× faster |
| Array method: sum | 1,024 elements | 626.3 | 209.3 | 2.99× faster |
| eye | 32 × 32 | 1,053.5 | 351.9 | 2.99× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,941.0 | 1,314.0 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,244.0 | 1,415.0 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,245.0 | 1,415.0 | 3.00× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,580.0 | 2,526.5 | 3.00× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 789.8 | 263.2 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,728.0 | 909.0 | 3.00× faster |
| positive | 1,024 elements | 659.2 | 219.4 | 3.00× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,461.2 | 818.7 | 3.01× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,587.5 | 859.2 | 3.01× faster |
| Output reuse: radians | 512 × 3, float64 | 1,529.0 | 506.2 | 3.02× faster |
| sin out | 512 elements | 2,355.0 | 778.3 | 3.03× faster |
| trace | 32 × 32 | 774.6 | 255.7 | 3.03× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,051.8 | 677.2 | 3.03× faster |
| reshape | 3 elements | 543.2 | 178.7 | 3.04× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,689.0 | 1,213.0 | 3.04× faster |
| stack | 1,024 elements | 2,030.6 | 666.8 | 3.05× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,468.0 | 2,122.0 | 3.05× faster |
| Arguments: interp period | 512 elements | 10,408.8 | 3,412.3 | 3.05× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,165.0 | 2,021.0 | 3.05× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,789.1 | 586.2 | 3.05× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,979.5 | 648.0 | 3.05× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 578.6 | 189.1 | 3.06× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 4,042.0 | 1,314.0 | 3.08× faster |
| ones | 1,024 elements | 839.7 | 272.7 | 3.08× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,739.0 | 1,213.0 | 3.08× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,739.0 | 1,213.0 | 3.08× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,740.0 | 1,213.0 | 3.08× faster |
| sort | 3 elements, non-monotonic | 614.6 | 199.0 | 3.09× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 3,133.0 | 1,010.0 | 3.10× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 3,133.0 | 1,010.0 | 3.10× faster |
| nanmin | 1,024 elements, finite/NaN | 1,872.2 | 602.4 | 3.11× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,923.0 | 2,224.0 | 3.11× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,923.0 | 2,223.0 | 3.11× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,527.0 | 809.0 | 3.12× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,527.0 | 809.0 | 3.12× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,527.0 | 809.0 | 3.12× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,527.0 | 809.0 | 3.12× faster |
| fliplr | 3 elements | 283.0 | 90.6 | 3.12× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,790.0 | 1,213.0 | 3.12× faster |
| fliplr | 1,024 elements | 278.4 | 89.1 | 3.12× faster |
| Output reuse: std | 512 × 3, float64 | 15,582.8 | 4,981.6 | 3.13× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,945.7 | 621.6 | 3.13× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 2,122.6 | 677.2 | 3.13× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,222.2 | 1,346.7 | 3.14× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 601.3 | 191.7 | 3.14× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,973.0 | 2,223.0 | 3.14× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 603.8 | 192.1 | 3.14× faster |
| fromiter | 1,024 elements | 30,297.8 | 9,632.7 | 3.15× faster |
| flatnonzero | 1,024 elements | 2,554.6 | 811.5 | 3.15× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,840.0 | 1,213.0 | 3.17× faster |
| integer operator.matmul | 3 elements, int64 | 504.9 | 159.4 | 3.17× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,840.5 | 1,212.0 | 3.17× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 2,051.8 | 646.8 | 3.17× faster |
| Array method: sum | 3 elements | 451.8 | 142.3 | 3.17× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 604.0 | 190.0 | 3.18× faster |
| Arguments: unique equal nan | 512 elements | 7,548.4 | 2,369.3 | 3.19× faster |
| Arguments: std ddof | 512 × 3, float64 | 15,825.7 | 4,961.4 | 3.19× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,516.8 | 788.4 | 3.19× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,234.0 | 1,011.0 | 3.20× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,468.0 | 2,022.0 | 3.20× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 3,234.0 | 1,010.5 | 3.20× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 627.1 | 195.8 | 3.20× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,782.0 | 2,425.5 | 3.21× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,440.2 | 759.4 | 3.21× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,548.0 | 1,415.0 | 3.21× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 609.8 | 189.2 | 3.22× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,588.0 | 1,112.0 | 3.23× faster |
| random.randint | 1,024 elements | 9,002.9 | 2,789.5 | 3.23× faster |
| frombuffer.offset | 1,024 elements | 426.8 | 132.1 | 3.23× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,244.5 | 1,313.5 | 3.23× faster |
| Array protocol: iter | 3 int64 elements | 614.7 | 190.2 | 3.23× faster |
| Arguments: std dtype | 512 × 3, float64 | 15,623.3 | 4,824.7 | 3.24× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 624.4 | 192.8 | 3.24× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,750.0 | 1,465.5 | 3.24× faster |
| array equal | 3 elements | 905.7 | 279.0 | 3.25× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,627.0 | 809.0 | 3.25× faster |
| 2D vector addition | indexed row, tuple as left operand | 607.6 | 187.1 | 3.25× faster |
| Array method: prod | 3 elements | 498.2 | 153.4 | 3.25× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,942.0 | 1,213.0 | 3.25× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,627.0 | 808.0 | 3.25× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,561.6 | 480.1 | 3.25× faster |
| Arguments: std correction | 512 × 3, float64 | 15,684.1 | 4,814.6 | 3.26× faster |
| linspace: dtype=float64 | 512 samples | 3,623.6 | 1,111.8 | 3.26× faster |
| trace | 1 × 3 | 803.9 | 246.0 | 3.27× faster |
| flatnonzero | 3 elements | 775.1 | 236.9 | 3.27× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,275.8 | 389.8 | 3.27× faster |
| int64 | scalar 1,024 | 243.0 | 73.9 | 3.29× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 601.2 | 182.6 | 3.29× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,830.0 | 859.0 | 3.29× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,996.9 | 909.6 | 3.29× faster |
| 2D vector addition | indexed row, tuple as right operand | 616.8 | 186.8 | 3.30× faster |
| Array protocol: reversed | 1,024 int64 elements | 24,074.7 | 7,277.4 | 3.31× faster |
| intp | scalar 3 | 243.5 | 73.4 | 3.32× faster |
| stack | 3 elements | 1,549.6 | 466.9 | 3.32× faster |
| int64 | scalar 3 | 244.5 | 73.4 | 3.33× faster |
| intp | scalar 1,024 | 243.0 | 72.9 | 3.33× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 5,053.5 | 1,516.0 | 3.33× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,064.0 | 1,819.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,527.0 | 758.0 | 3.33× faster |
| 3D vector addition | indexed row, tuple as right operand | 630.7 | 189.0 | 3.34× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,387.1 | 415.1 | 3.34× faster |
| 3D vector addition | indexed row, tuple as left operand | 627.7 | 187.4 | 3.35× faster |
| random.rand | 3 elements | 390.3 | 116.4 | 3.35× faster |
| broadcast arrays | 3 elements | 956.3 | 285.0 | 3.36× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,739.0 | 1,112.0 | 3.36× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,740.0 | 1,112.0 | 3.36× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,415.6 | 717.6 | 3.37× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,740.0 | 1,111.0 | 3.37× faster |
| Array protocol: iter | 1,024 int64 elements | 24,007.0 | 7,121.8 | 3.37× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,539.1 | 455.7 | 3.38× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 625.9 | 185.3 | 3.38× faster |
| moveaxis | 1 × 3 | 2,021.5 | 597.4 | 3.38× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,447.0 | 1,314.0 | 3.38× faster |
| Output reuse: stack | 8 × 3, float64 | 2,096.0 | 617.6 | 3.39× faster |
| argmax | 1,024 elements | 1,068.7 | 313.9 | 3.40× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 648.5 | 189.8 | 3.42× faster |
| where | 3 elements | 570.5 | 165.7 | 3.44× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 638.2 | 185.2 | 3.45× faster |
| Output reuse: sum | 512 × 3, float64 | 5,305.6 | 1,539.1 | 3.45× faster |
| diff | 3 elements | 1,405.4 | 407.5 | 3.45× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,973.0 | 2,021.0 | 3.45× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,840.5 | 1,112.0 | 3.45× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,840.0 | 1,111.5 | 3.45× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,548.0 | 1,314.0 | 3.46× faster |
| radians | 1,024 elements | 1,171.1 | 337.6 | 3.47× faster |
| Output reuse: clip | 8 × 3, float64 | 1,756.8 | 506.3 | 3.47× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 7,024.0 | 2,022.0 | 3.47× faster |
| zeros like: dtype=bool | 8 elements | 914.7 | 262.8 | 3.48× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,580.0 | 2,173.0 | 3.49× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,245.0 | 1,212.5 | 3.50× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 617.4 | 176.3 | 3.50× faster |
| Array method: any | 1,024 elements | 898.6 | 256.2 | 3.51× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 961.9 | 273.4 | 3.52× faster |
| moveaxis | 16 × 64 | 2,054.4 | 583.7 | 3.52× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 3,224.3 | 914.8 | 3.52× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 10,511.0 | 2,981.0 | 3.53× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,784.0 | 505.4 | 3.53× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,609.9 | 455.6 | 3.53× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,234.0 | 910.0 | 3.55× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 12,229.0 | 3,436.0 | 3.56× faster |
| 3D vector subtraction | existing row, tuple as right operand | 516.1 | 144.8 | 3.56× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,526.5 | 708.0 | 3.57× faster |
| identity | 32 × 32 | 1,426.6 | 398.9 | 3.58× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,285.9 | 359.4 | 3.58× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,345.0 | 1,213.0 | 3.58× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,346.0 | 1,213.0 | 3.58× faster |
| all | 1,024 elements | 1,535.3 | 428.4 | 3.58× faster |
| Arguments: searchsorted right | 512 elements | 1,053.0 | 293.6 | 3.59× faster |
| 2D vector subtraction | existing row, tuple as right operand | 501.4 | 139.8 | 3.59× faster |
| cumprod | 1,024 elements | 4,117.6 | 1,146.8 | 3.59× faster |
| 2D vector addition | existing row, tuple as left operand | 512.4 | 142.7 | 3.59× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 509.2 | 141.8 | 3.59× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,002.4 | 278.4 | 3.60× faster |
| broadcast arrays | 1,024 elements | 933.5 | 259.2 | 3.60× faster |
| Output reuse: argmax | 8 × 3, float64 | 1,058.0 | 293.7 | 3.60× faster |
| Array method: all | 3 elements | 692.9 | 192.3 | 3.60× faster |
| deg2rad | 1,024 elements | 1,270.7 | 352.4 | 3.61× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,334.8 | 646.9 | 3.61× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 16,119.5 | 4,447.0 | 3.62× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,349.0 | 648.0 | 3.62× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,973.5 | 1,920.0 | 3.63× faster |
| nanmax | 1,024 elements, finite/NaN | 1,919.7 | 528.5 | 3.63× faster |
| 2D vector subtraction | existing row, tuple as left operand | 511.0 | 140.2 | 3.64× faster |
| meshgrid | two 32-element vectors | 7,843.0 | 2,150.6 | 3.65× faster |
| 2D vector addition | existing row, tuple as right operand | 528.9 | 144.6 | 3.66× faster |
| Arguments: searchsorted right | 8 elements | 870.8 | 238.0 | 3.66× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 16,271.0 | 4,447.0 | 3.66× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,446.0 | 1,213.0 | 3.67× faster |
| Arguments: index range | 8 × 3, float64 | 1,746.5 | 475.9 | 3.67× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,799.1 | 490.2 | 3.67× faster |
| 3D vector addition | existing row, tuple as left operand | 528.4 | 143.9 | 3.67× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,633.0 | 3,436.0 | 3.68× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 512.0 | 139.2 | 3.68× faster |
| integer true divide | 3 elements, int64 | 586.7 | 159.4 | 3.68× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,091.0 | 567.0 | 3.69× faster |
| zeros like: dtype=bool | 512 elements | 970.3 | 262.8 | 3.69× faster |
| integer divide | 3 elements, int64 | 588.3 | 159.2 | 3.70× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 526.5 | 142.3 | 3.70× faster |
| 3D vector subtraction | existing row, tuple as left operand | 524.0 | 141.5 | 3.70× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,650.4 | 445.5 | 3.70× faster |
| where | 1,024 elements | 1,187.0 | 319.3 | 3.72× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 523.3 | 140.7 | 3.72× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,144.0 | 1,112.0 | 3.73× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 12,431.0 | 3,335.0 | 3.73× faster |
| Output reuse: argmin | 8 × 3, float64 | 1,113.7 | 298.7 | 3.73× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 533.2 | 142.9 | 3.73× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 521.8 | 139.4 | 3.74× faster |
| vecdot | 3 elements | 434.4 | 115.9 | 3.75× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 508.4 | 135.3 | 3.76× faster |
| Arguments: diff order axis | 512 × 3, float64 | 6,196.7 | 1,645.4 | 3.77× faster |
| Output reuse: cumsum | 512 × 3, float64 | 5,179.0 | 1,371.9 | 3.78× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 516.5 | 136.7 | 3.78× faster |
| linspace: dtype=int64 | 512 samples | 3,951.9 | 1,041.1 | 3.80× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 8,085.0 | 2,122.9 | 3.81× faster |
| isneginf | 1,024 elements | 1,176.6 | 308.3 | 3.82× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,245.0 | 1,112.0 | 3.82× faster |
| distance | 1,024 elements | 1,867.1 | 487.7 | 3.83× faster |
| take | 3 elements | 682.4 | 178.2 | 3.83× faster |
| ravel multi index | 3 elements | 681.9 | 177.7 | 3.84× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,551.5 | 404.2 | 3.84× faster |
| rollaxis | 1 × 3 | 525.5 | 136.7 | 3.84× faster |
| Array protocol: repr | 1,024 int64 elements | 20,926.1 | 5,438.1 | 3.85× faster |
| identity | 2 × 2 | 1,151.8 | 298.7 | 3.86× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 4,295.5 | 1,112.0 | 3.86× faster |
| 3D vector addition | existing row, tuple as right operand | 546.9 | 141.5 | 3.87× faster |
| rollaxis | 16 × 64 | 531.6 | 137.2 | 3.87× faster |
| frombuffer.offset | 3 elements | 433.9 | 111.9 | 3.88× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,751.7 | 450.6 | 3.89× faster |
| integer operator.true divide | 3 elements, int64 | 598.6 | 153.4 | 3.90× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,783.9 | 454.8 | 3.92× faster |
| hstack | 1,024 elements | 1,558.7 | 397.2 | 3.92× faster |
| zeros like: dtype=int | 512 elements | 1,071.4 | 272.9 | 3.93× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,392.2 | 354.4 | 3.93× faster |
| matmul | 1,024 elements | 956.4 | 242.6 | 3.94× faster |
| broadcast shapes | 1,024 elements | 936.6 | 237.4 | 3.95× faster |
| linspace: retstep=True | 512 samples | 3,163.7 | 798.5 | 3.96× faster |
| ix  | 1,024 elements | 2,201.9 | 551.5 | 3.99× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,447.0 | 1,112.0 | 4.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,447.0 | 1,111.5 | 4.00× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,718.9 | 677.2 | 4.01× faster |
| broadcast shapes | 3 elements | 953.8 | 236.4 | 4.03× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,103.6 | 273.3 | 4.04× faster |
| linspace: dtype=bool | 512 samples | 4,245.1 | 1,051.2 | 4.04× faster |
| rad2deg | 1,024 elements | 1,173.9 | 290.4 | 4.04× faster |
| degrees | 1,024 elements | 1,160.7 | 286.5 | 4.05× faster |
| zeros like: dtype=int | 8 elements | 904.6 | 222.3 | 4.07× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,518.2 | 1,351.6 | 4.08× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,032.3 | 1,230.2 | 4.09× faster |
| expand dims | 1,024 elements | 1,191.7 | 291.1 | 4.09× faster |
| expand dims | 3 elements | 1,208.5 | 293.1 | 4.12× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 29,463.1 | 7,135.8 | 4.13× faster |
| ix  | 3 elements | 2,206.6 | 533.5 | 4.14× faster |
| Output reuse: mean | 512 × 3, float64 | 6,429.6 | 1,549.2 | 4.15× faster |
| Arguments: array split axis | 8 × 3, float64 | 4,379.1 | 1,053.0 | 4.16× faster |
| zeros like: dtype=float | 8 elements | 1,051.1 | 252.7 | 4.16× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,607.7 | 626.6 | 4.16× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,763.0 | 2,577.0 | 4.18× faster |
| Output reuse: var | 512 × 3, float64 | 15,122.1 | 3,599.5 | 4.20× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,113.7 | 263.3 | 4.23× faster |
| Output reuse: isneginf | 8 × 3, float64 | 901.2 | 212.6 | 4.24× faster |
| operator.matmul | 3 elements | 434.9 | 102.3 | 4.25× faster |
| dot | 3 elements | 398.0 | 93.2 | 4.27× faster |
| Arguments: var ddof | 512 × 3, float64 | 15,385.3 | 3,584.4 | 4.29× faster |
| full | 3 elements | 511.3 | 119.0 | 4.30× faster |
| operator.matmul | 1,024 elements | 783.2 | 181.7 | 4.31× faster |
| broadcast to | 1,024 elements | 1,655.0 | 383.2 | 4.32× faster |
| ones like | 1,024 elements | 1,069.7 | 246.6 | 4.34× faster |
| around | 1,024 elements | 902.7 | 206.6 | 4.37× faster |
| 2D vector cross product | pre-existing rows | 420.6 | 96.2 | 4.37× faster |
| Arguments: var dtype | 512 × 3, float64 | 15,066.4 | 3,442.6 | 4.38× faster |
| broadcast to | 3 elements | 1,686.4 | 385.3 | 4.38× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 29,847.2 | 6,782.0 | 4.40× faster |
| Arguments: var correction | 512 × 3, float64 | 15,258.7 | 3,457.8 | 4.41× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,685.1 | 1,741.5 | 4.41× faster |
| Output reuse: cumprod | 512 × 3, float64 | 5,194.3 | 1,174.5 | 4.42× faster |
| cumsum | 1,024 elements | 3,860.3 | 871.3 | 4.43× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 2,016.4 | 454.8 | 4.43× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,498.0 | 1,235.3 | 4.45× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 26,936.2 | 6,044.3 | 4.46× faster |
| full like | 3 elements | 645.0 | 144.3 | 4.47× faster |
| ptp | 1,024 elements | 1,680.3 | 375.7 | 4.47× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,182.5 | 262.8 | 4.50× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,137.1 | 252.7 | 4.50× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,913.7 | 425.2 | 4.50× faster |
| unique: return index | 512 elements | 9,521.1 | 2,112.4 | 4.51× faster |
| Output reuse: prod | 8 × 3, float64 | 1,372.0 | 303.7 | 4.52× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,334.8 | 515.5 | 4.53× faster |
| 3D vector dot product | pre-existing rows | 441.4 | 96.9 | 4.56× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 27,456.7 | 6,013.9 | 4.57× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,234.0 | 708.0 | 4.57× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,457.0 | 2,055.4 | 4.60× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,612.3 | 567.0 | 4.61× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,562.3 | 555.9 | 4.61× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,782.1 | 384.8 | 4.63× faster |
| interp | 3 elements | 576.1 | 124.0 | 4.65× faster |
| zeros like: dtype=float | 512 elements | 1,081.5 | 232.5 | 4.65× faster |
| squared length | 1,024 elements | 831.5 | 178.6 | 4.66× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,217.4 | 475.9 | 4.66× faster |
| Arguments: prod dtype | 512 × 3, float64 | 5,082.9 | 1,083.4 | 4.69× faster |
| repeat | 3 elements | 672.3 | 142.3 | 4.72× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,657.6 | 977.1 | 4.77× faster |
| meshgrid | two 3-element vectors | 7,311.5 | 1,527.9 | 4.79× faster |
| inner | 1,024 elements | 863.2 | 180.2 | 4.79× faster |
| isposinf | 1,024 elements | 1,487.4 | 307.3 | 4.84× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,129.0 | 232.9 | 4.85× faster |
| round | 1,024 elements | 1,058.6 | 217.9 | 4.86× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,814.0 | 2,223.5 | 4.86× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,709.4 | 758.0 | 4.89× faster |
| array | 1,024 elements | 18,768.1 | 3,822.4 | 4.91× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 5,077.8 | 1,022.7 | 4.97× faster |
| Output reuse: amax | 512 × 3, float64 | 8,910.2 | 1,792.2 | 4.97× faster |
| clip | 1,024 elements | 1,933.2 | 388.4 | 4.98× faster |
| 2D vector dot product | pre-existing rows | 477.2 | 95.3 | 5.01× faster |
| 2D vector squared length | pre-existing rows | 491.9 | 97.7 | 5.03× faster |
| linspace: endpoint=False | 512 samples | 3,214.2 | 636.8 | 5.05× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,562.3 | 505.4 | 5.07× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 3,483.1 | 683.5 | 5.10× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,817.4 | 354.4 | 5.13× faster |
| dot | 1,024 elements | 890.1 | 173.4 | 5.13× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,277.0 | 1,415.0 | 5.14× faster |
| inner | 3 elements | 487.5 | 94.7 | 5.15× faster |
| Array method: mean | 1,024 elements | 1,654.0 | 321.0 | 5.15× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,771.0 | 1,314.0 | 5.15× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,538.2 | 1,458.0 | 5.17× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,327.5 | 1,414.5 | 5.18× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,154.2 | 222.8 | 5.18× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,417.6 | 273.4 | 5.19× faster |
| Output reuse: prod | 512 × 3, float64 | 4,698.1 | 901.1 | 5.21× faster |
| interp.unordered | 3 elements | 549.3 | 104.8 | 5.24× faster |
| unique: return index, return counts, return inverse | 512 elements | 16,040.4 | 3,052.4 | 5.26× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,421.4 | 646.9 | 5.29× faster |
| Output reuse: sum | 8 × 3, float64 | 1,554.2 | 293.6 | 5.29× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,784.6 | 525.6 | 5.30× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,468.0 | 1,212.5 | 5.33× faster |
| squared length | 3 elements | 492.0 | 92.2 | 5.34× faster |
| 3D vector squared length | pre-existing rows | 493.5 | 92.4 | 5.34× faster |
| argwhere | 1,024 elements | 3,958.6 | 736.7 | 5.37× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,969.4 | 364.5 | 5.40× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,863.0 | 344.2 | 5.41× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,569.0 | 1,213.0 | 5.42× faster |
| determinant | 32 × 32 | 5,674.9 | 1,046.7 | 5.42× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 5,022.1 | 921.4 | 5.45× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,175.0 | 1,314.0 | 5.46× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,176.0 | 1,314.0 | 5.46× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,782.0 | 1,415.0 | 5.50× faster |
| amax | 1,024 elements | 1,272.6 | 228.0 | 5.58× faster |
| amin | 1,024 elements | 1,273.2 | 227.9 | 5.59× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,340.6 | 1,670.7 | 5.59× faster |
| argmin | 1,024 elements | 1,087.5 | 194.4 | 5.59× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,012.0 | 535.7 | 5.62× faster |
| std | 1,024 elements | 6,160.2 | 1,095.6 | 5.62× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,083.4 | 192.4 | 5.63× faster |
| Output reuse: amin | 8 × 3, float64 | 1,488.4 | 263.3 | 5.65× faster |
| linspace: dtype=float64 | 8 samples | 2,971.6 | 525.6 | 5.65× faster |
| Array method: mean | 3 elements | 1,482.3 | 260.2 | 5.70× faster |
| Arguments: unique options | 512 elements | 17,258.5 | 2,986.9 | 5.78× faster |
| hstack | 3 elements | 1,136.4 | 195.7 | 5.81× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,468.0 | 1,111.0 | 5.82× faster |
| linalg.det | 32 × 32 | 6,225.6 | 1,065.7 | 5.84× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,984.0 | 1,364.5 | 5.85× faster |
| ones | 3 elements | 702.7 | 119.9 | 5.86× faster |
| diagflat | 32 elements | 2,718.6 | 462.7 | 5.88× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,226.5 | 1,212.0 | 5.96× faster |
| Output reuse: amax | 8 × 3, float64 | 1,640.3 | 273.4 | 6.00× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,460.5 | 242.6 | 6.02× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,280.9 | 212.6 | 6.02× faster |
| ravel multi index | 1,024 elements | 3,816.7 | 627.8 | 6.08× faster |
| Output reuse: any | 8 × 3, float64 | 1,544.1 | 253.1 | 6.10× faster |
| unique: return index | 8 elements | 3,396.1 | 555.9 | 6.11× faster |
| zeros like | 1,024 elements | 1,048.2 | 170.6 | 6.14× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 14,377.7 | 2,339.8 | 6.14× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 3,042.3 | 490.3 | 6.20× faster |
| argmin | 3 elements | 798.9 | 128.1 | 6.24× faster |
| Output reuse: all | 8 × 3, float64 | 1,579.5 | 253.1 | 6.24× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,316.5 | 1,011.0 | 6.25× faster |
| around | 3 elements | 768.5 | 123.0 | 6.25× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,974.0 | 1,112.0 | 6.27× faster |
| Arguments: diff order axis | 8 × 3, float64 | 3,078.1 | 486.1 | 6.33× faster |
| argmax | 3 elements | 792.8 | 125.0 | 6.34× faster |
| Output reuse: nanmax | 8 × 3, float64 | 2,070.6 | 324.0 | 6.39× faster |
| mean function: out | 8 × 4 × 3, float64 | 3,102.9 | 485.1 | 6.40× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,781.5 | 1,213.0 | 6.42× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,519.0 | 1,011.0 | 6.45× faster |
| Array protocol: contains | 1,024 int64 elements | 1,381.2 | 214.2 | 6.45× faster |
| linspace: dtype=int64 | 8 samples | 3,335.4 | 515.5 | 6.47× faster |
| Output reuse: amin | 512 × 3, float64 | 8,935.6 | 1,377.1 | 6.49× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,824.5 | 1,819.0 | 6.50× faster |
| ones like | 3 elements | 793.3 | 122.0 | 6.50× faster |
| random.uniform | 3 elements | 1,067.2 | 162.5 | 6.57× faster |
| Output reuse: nansum | 512 × 3, float64 | 7,599.0 | 1,154.3 | 6.58× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,817.5 | 273.4 | 6.65× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,064.0 | 909.0 | 6.67× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,522.0 | 1,719.0 | 6.70× faster |
| zeros like | 3 elements | 828.7 | 123.3 | 6.72× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,670.1 | 840.4 | 6.75× faster |
| diagflat | 3 elements | 2,403.2 | 354.9 | 6.77× faster |
| searchsorted | 3 elements | 693.1 | 102.3 | 6.78× faster |
| isclose | 1,024 elements | 10,560.7 | 1,558.3 | 6.78× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,164.5 | 909.5 | 6.78× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,513.7 | 222.7 | 6.80× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,873.0 | 1,011.0 | 6.80× faster |
| linspace: endpoint=False | 8 samples | 2,552.1 | 373.9 | 6.83× faster |
| sum | 1,024 elements | 1,395.4 | 204.4 | 6.83× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,923.0 | 1,011.0 | 6.85× faster |
| outer | 3 elements | 1,155.3 | 168.1 | 6.87× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 11,153.4 | 1,617.1 | 6.90× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,974.0 | 1,010.5 | 6.90× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 11,562.8 | 1,667.7 | 6.93× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,399.6 | 344.3 | 6.97× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 7,075.0 | 1,011.0 | 7.00× faster |
| tile | 1,024 elements | 2,291.9 | 326.0 | 7.03× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 11,295.0 | 1,597.0 | 7.07× faster |
| linspace | 1,024 elements | 3,472.2 | 489.8 | 7.09× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,576.7 | 222.4 | 7.09× faster |
| interp.unordered | 1,024 elements | 36,136.1 | 5,058.6 | 7.14× faster |
| isneginf | 3 elements | 898.6 | 123.5 | 7.28× faster |
| 3D vector squared distance | pre-existing rows | 724.7 | 99.5 | 7.28× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 26,254.0 | 3,598.2 | 7.30× faster |
| round | 3 elements | 919.3 | 124.7 | 7.37× faster |
| cumsum | 3 elements | 1,023.2 | 137.7 | 7.43× faster |
| any | 3 elements | 1,226.2 | 165.0 | 7.43× faster |
| 2D vector squared distance | pre-existing rows | 725.4 | 96.8 | 7.49× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,579.0 | 1,010.0 | 7.50× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,804.7 | 3,567.9 | 7.51× faster |
| squared distance | 3 elements | 726.7 | 96.6 | 7.52× faster |
| Arguments: interp period | 8 elements | 6,151.1 | 810.0 | 7.59× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,782.0 | 232.9 | 7.65× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,974.0 | 909.5 | 7.67× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,921.1 | 374.7 | 7.80× faster |
| argsort | 3 elements, non-monotonic | 913.3 | 117.0 | 7.81× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 28,219.8 | 3,588.2 | 7.86× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,367.0 | 809.0 | 7.87× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,637.5 | 3,209.1 | 7.99× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 2,025.0 | 253.2 | 8.00× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,778.9 | 222.4 | 8.00× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,547.0 | 318.3 | 8.00× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 29,099.2 | 3,618.4 | 8.04× faster |
| linspace: dtype=bool | 8 samples | 3,658.8 | 454.8 | 8.04× faster |
| ptp | 3 elements | 1,408.4 | 174.2 | 8.08× faster |
| prod | 3 elements | 1,019.6 | 125.6 | 8.12× faster |
| cumprod | 3 elements | 1,089.1 | 133.4 | 8.16× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,984.5 | 243.0 | 8.17× faster |
| Output reuse: ptp | 8 × 3, float64 | 2,090.8 | 253.1 | 8.26× faster |
| linspace: retstep=True | 8 samples | 3,946.9 | 475.1 | 8.31× faster |
| nansum | 1,024 elements, finite/NaN | 4,371.6 | 519.4 | 8.42× faster |
| allclose | 1,024 elements | 12,009.1 | 1,424.6 | 8.43× faster |
| any | 1,024 elements | 1,402.9 | 165.6 | 8.47× faster |
| amax | 3 elements | 1,155.5 | 134.8 | 8.57× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,628.5 | 3,204.1 | 8.62× faster |
| indices | 2 × 2 | 1,789.1 | 206.6 | 8.66× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 26,602.7 | 3,042.4 | 8.74× faster |
| mean | 1,024 elements | 1,949.1 | 222.2 | 8.77× faster |
| amin | 3 elements | 1,167.1 | 132.6 | 8.80× faster |
| Output reuse: any | 512 × 3, float64 | 5,275.3 | 597.4 | 8.83× faster |
| fabs | 1,024 elements | 2,021.0 | 228.3 | 8.85× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,813.6 | 990.6 | 8.90× faster |
| sum | 3 elements | 1,200.6 | 134.6 | 8.92× faster |
| isposinf | 3 elements | 1,099.6 | 123.0 | 8.94× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,825.0 | 313.9 | 9.00× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 28,416.9 | 3,148.5 | 9.03× faster |
| linalg.norm | 3 elements | 950.3 | 104.6 | 9.09× faster |
| 2D vector length (norm) | pre-existing rows | 942.3 | 103.3 | 9.12× faster |
| 3D vector length (norm) | pre-existing rows | 957.5 | 104.9 | 9.13× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 8,438.5 | 909.0 | 9.28× faster |
| Output reuse: mean | 8 × 3, float64 | 2,445.2 | 263.3 | 9.29× faster |
| roll | 1,024 elements | 4,522.5 | 482.5 | 9.37× faster |
| interp.periodic | 3 elements | 5,691.9 | 602.0 | 9.45× faster |
| 2D vector distance | pre-existing rows | 1,261.8 | 132.6 | 9.52× faster |
| distance | 3 elements | 1,242.4 | 130.1 | 9.55× faster |
| 3D vector distance | pre-existing rows | 1,267.6 | 132.4 | 9.57× faster |
| clip | 3 elements | 1,606.6 | 167.7 | 9.58× faster |
| all | 3 elements | 1,340.5 | 138.0 | 9.71× faster |
| linspace: array endpoints, axis=1 | 512 samples | 15,706.9 | 1,591.9 | 9.87× faster |
| sort | 1,024 elements, non-monotonic, repeated | 16,211.6 | 1,641.3 | 9.88× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 18,245.7 | 1,842.8 | 9.90× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,400.5 | 232.4 | 10.33× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,830.1 | 272.9 | 10.37× faster |
| nansum | 3 elements, finite/NaN | 2,447.3 | 227.8 | 10.74× faster |
| mean | 3 elements | 1,735.5 | 158.0 | 10.98× faster |
| cross | 1,024 × 3 | 18,421.7 | 1,661.0 | 11.09× faster |
| Output reuse: var | 8 × 3, float64 | 5,897.9 | 531.5 | 11.10× faster |
| 2D vector normalization | pre-existing rows | 1,394.7 | 122.0 | 11.43× faster |
| normalize | 3 elements | 1,343.2 | 116.1 | 11.57× faster |
| random.randint | 3 elements | 2,656.9 | 227.3 | 11.69× faster |
| 3D vector normalization | pre-existing rows | 1,416.2 | 120.7 | 11.73× faster |
| determinant | 3 × 3 | 1,743.8 | 147.0 | 11.86× faster |
| linspace | 3 elements | 2,773.7 | 233.2 | 11.89× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,643.7 | 2,223.7 | 12.43× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,856.1 | 2,233.7 | 12.47× faster |
| linalg.det | 3 × 3 | 1,744.4 | 139.1 | 12.54× faster |
| Array protocol: contains | 3 int64 elements | 1,162.1 | 91.5 | 12.70× faster |
| mean function: out | 512 × 4 × 3, float64 | 28,320.9 | 2,188.3 | 12.94× faster |
| Arguments: std correction | 8 × 3, float64 | 5,513.2 | 425.2 | 12.97× faster |
| Output reuse: std | 8 × 3, float64 | 6,055.0 | 465.8 | 13.00× faster |
| Output reuse: all | 512 × 3, float64 | 6,272.6 | 475.9 | 13.18× faster |
| Arguments: unique equal nan | 8 elements | 5,639.7 | 425.3 | 13.26× faster |
| Arguments: var ddof | 8 × 3, float64 | 6,095.3 | 455.6 | 13.38× faster |
| roll | 3 elements | 4,279.4 | 316.4 | 13.53× faster |
| argwhere | 3 elements | 1,989.5 | 144.7 | 13.75× faster |
| linspace: array endpoints, axis=1 | 8 samples | 8,308.3 | 601.4 | 13.81× faster |
| unique: return counts | 8 elements | 6,125.0 | 434.6 | 14.09× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,859.2 | 626.7 | 14.14× faster |
| tile | 3 elements | 2,027.1 | 143.3 | 14.15× faster |
| Arguments: var correction | 8 × 3, float64 | 6,100.5 | 425.2 | 14.35× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,827.0 | 394.8 | 14.76× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 28,507.9 | 1,920.4 | 14.84× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 26,294.4 | 1,682.9 | 15.62× faster |
| sum method: out | 512 × 4 × 3, float64 | 27,057.5 | 1,728.3 | 15.66× faster |
| Arguments: std ddof | 8 × 3, float64 | 6,242.2 | 394.9 | 15.81× faster |
| nanmin | 3 elements, finite/NaN | 1,780.0 | 110.9 | 16.05× faster |
| nanmax | 3 elements, finite/NaN | 1,777.5 | 110.4 | 16.10× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 27,133.2 | 1,677.8 | 16.17× faster |
| Arguments: unique options | 8 elements | 9,912.7 | 612.6 | 16.18× faster |
| Arguments: std dtype | 8 × 3, float64 | 6,302.9 | 384.8 | 16.38× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,658.3 | 1,435.3 | 18.57× faster |
| unique | 3 elements | 4,906.5 | 259.7 | 18.89× faster |
| Output reuse: ptp | 512 × 3, float64 | 16,418.1 | 759.4 | 21.62× faster |
| std | 3 elements | 5,391.7 | 220.7 | 24.43× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 22,002.3 | 678.4 | 32.43× faster |
| isclose | 3 elements | 8,704.7 | 267.8 | 32.50× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 23,060.0 | 687.3 | 33.55× faster |
| unique: axis=0, return index | 8 × 2 | 21,968.4 | 626.6 | 35.06× faster |
| unique: axis=0, return counts | 8 × 2 | 18,835.1 | 535.7 | 35.16× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 161,218.0 | 4,401.8 | 36.63× faster |
| unique: axis=0, return counts | 512 × 2 | 142,903.4 | 3,810.5 | 37.50× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 210,651.1 | 5,214.5 | 40.40× faster |
| unique: axis=0, return index | 512 × 2 | 147,300.1 | 3,446.6 | 42.74× faster |
| allclose | 3 elements | 9,804.8 | 155.9 | 62.89× faster |
| Array protocol: repr | 3 int64 elements | 15,366.1 | 155.7 | 98.69× faster |
| 3D vector cross product | pre-existing rows | 12,898.6 | 124.6 | 103.52× faster |
| cross | 3 elements | 12,945.9 | 122.4 | 105.77× faster |
| coplanar | 4 points | 13,366.4 | 54.2 | 246.61× faster |
| coplanar | 1,024 points | 742,183.1 | 964.9 | 769.18× faster |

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

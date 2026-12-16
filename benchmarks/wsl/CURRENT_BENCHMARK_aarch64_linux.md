# nvarray full benchmark (aarch64, linux)

**2026-12-15 20:33 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1978/1997**
Median nvarray vs NumPy: **2.11× faster** · Average nvarray vs NumPy: **3.75× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: bitwise or **NumPy wins** | 8 × 3, int64 | 455.4 | 1,514.7 | 3.33× slower |
| Output reuse: bitwise xor **NumPy wins** | 8 × 3, int64 | 455.4 | 1,504.8 | 3.30× slower |
| 2D less equal with broadcast output **NumPy wins** | 512 × 3, int64/int64, reversed inputs, strided output | 2,762.0 | 8,490.5 | 3.07× slower |
| Output reuse: left shift **NumPy wins** | 8 × 3, int64 | 465.3 | 1,381.0 | 2.97× slower |
| Output reuse: right shift **NumPy wins** | 8 × 3, int64 | 544.5 | 1,371.1 | 2.52× slower |
| Array method: tobytes **NumPy wins** | 1,024 elements | 202.4 | 473.9 | 2.34× slower |
| 2D mean reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,785.0 | 7,365.0 | 1.95× slower |
| iterable **NumPy wins** | 3 elements | 112.7 | 157.8 | 1.40× slower |
| Array method: tolistoftuples.int **NumPy wins** | 1,024 × 3 int64 | 55,471.9 | 71,269.8 | 1.28× slower |
| integer operator.power **NumPy wins** | 3 elements, int64 | 247.3 | 259.6 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 58.6 | 61.0 | 1.04× slower |
| Arguments: array copy **NumPy wins** | 8 × 3, float64 | 158.4 | 163.3 | 1.03× slower |
| asarray **NumPy wins** | 3 elements | 58.6 | 60.0 | 1.02× slower |
| sqrt **NumPy wins** | 3 elements | 205.6 | 210.2 | 1.02× slower |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,762.0 | 2,762.0 | same speed |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,125.0 | 1,125.0 | same speed |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 798.0 | 798.0 | same speed |
| Arguments: array copy | 512 × 3, float64 | 168.3 | 168.3 | same speed |
| ascontiguousarray | 1,024 elements | 60.5 | 60.5 | same speed |
| Array protocol: len | 3 int64 elements | 51.2 | 51.1 | 1.00× faster |
| asarray | 1,024 elements | 60.1 | 59.6 | 1.01× faster |
| Array protocol: len | 1,024 int64 elements | 51.6 | 51.1 | 1.01× faster |
| Array method: tolist | 3 elements | 122.6 | 120.5 | 1.02× faster |
| Array method: transpose | 1,024 elements | 162.7 | 159.2 | 1.02× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 85,475.3 | 81,652.9 | 1.05× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,125.0 | 1,074.0 | 1.05× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 847.5 | 798.0 | 1.06× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 69,718.7 | 65,533.7 | 1.06× faster |
| interp | 1,024 elements | 2,803.1 | 2,632.0 | 1.07× faster |
| Array method: tolist | 1,024 elements | 15,786.4 | 14,776.1 | 1.07× faster |
| Arguments: asarray copy | 8 × 3, float64 | 148.5 | 138.6 | 1.07× faster |
| Output reuse: isnan | 512 × 3, float64 | 405.9 | 376.2 | 1.08× faster |
| Output reuse: isinf | 512 × 3, float64 | 405.9 | 376.2 | 1.08× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,494.0 | 2,294.0 | 1.09× faster |
| Array protocol: reversed | 3 int64 elements | 256.5 | 235.2 | 1.09× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,228.0 | 1,125.0 | 1.09× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,228.0 | 1,125.0 | 1.09× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,032.0 | 945.1 | 1.09× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 70,934.5 | 64,796.5 | 1.09× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,125.0 | 1,023.0 | 1.10× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,125.0 | 1,023.0 | 1.10× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,125.0 | 1,023.0 | 1.10× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,125.0 | 1,023.0 | 1.10× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,125.0 | 1,023.0 | 1.10× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,125.0 | 1,023.0 | 1.10× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,125.0 | 1,023.0 | 1.10× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,125.5 | 1,023.0 | 1.10× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,097.0 | 997.0 | 1.10× faster |
| Array method: tobytes | 3 elements | 93.5 | 84.2 | 1.11× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,022.0 | 920.0 | 1.11× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,069.0 | 2,762.0 | 1.11× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,023.0 | 920.0 | 1.11× faster |
| Arguments: astype copy | 512 × 3, float64 | 188.1 | 168.2 | 1.12× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 898.0 | 798.0 | 1.13× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 898.0 | 798.0 | 1.13× faster |
| Array method: transpose | 3 elements | 181.6 | 161.2 | 1.13× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,195.3 | 1,048.8 | 1.14× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 798.0 | 699.0 | 1.14× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,793.0 | 2,443.5 | 1.14× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 124.4 | 108.4 | 1.15× faster |
| Array method: tolist.rows | 3 × 3 float64 | 189.5 | 164.7 | 1.15× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,125.0 | 971.5 | 1.16× faster |
| Output reuse: logical not | 8 × 3, float64 | 277.2 | 237.6 | 1.17× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,762.0 | 2,353.0 | 1.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,022.0 | 869.0 | 1.18× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,148.4 | 975.1 | 1.18× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,292.1 | 2,792.5 | 1.18× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,329.5 | 1,125.0 | 1.18× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,330.0 | 1,125.0 | 1.18× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 947.5 | 798.0 | 1.19× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,197.0 | 998.0 | 1.20× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,227.0 | 1,023.0 | 1.20× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,227.0 | 1,023.0 | 1.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,227.0 | 1,023.0 | 1.20× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,227.0 | 1,023.0 | 1.20× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,496.0 | 1,246.5 | 1.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,228.0 | 1,023.0 | 1.20× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,228.0 | 1,023.0 | 1.20× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,228.0 | 1,023.0 | 1.20× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,228.0 | 1,023.0 | 1.20× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,197.0 | 997.0 | 1.20× faster |
| bitwise and | 3 elements | 236.5 | 195.8 | 1.21× faster |
| Output reuse: trunc | 512 × 3, float64 | 420.7 | 346.5 | 1.21× faster |
| Output reuse: sign | 512 × 3, float64 | 841.5 | 693.0 | 1.21× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,125.0 | 921.0 | 1.22× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 1,125.0 | 921.0 | 1.22× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,125.0 | 921.0 | 1.22× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,125.0 | 920.5 | 1.22× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 1,125.0 | 920.5 | 1.22× faster |
| in-place power | 1,024 elements | 1,089.0 | 891.0 | 1.22× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,126.0 | 921.0 | 1.22× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,125.0 | 920.0 | 1.22× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,126.0 | 920.0 | 1.22× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 999.9 | 811.7 | 1.23× faster |
| Output reuse: signbit | 512 × 3, float64 | 366.3 | 297.0 | 1.23× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,094.0 | 1,696.0 | 1.23× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,095.0 | 1,695.5 | 1.24× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,296.5 | 1,047.5 | 1.24× faster |
| Array method: reshape | 1,024 elements | 161.8 | 130.3 | 1.24× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 603.8 | 485.1 | 1.24× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 10,331.0 | 8,285.0 | 1.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,022.0 | 818.0 | 1.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,022.0 | 818.0 | 1.25× faster |
| Arguments: asarray copy | 512 × 3, float64 | 173.2 | 138.6 | 1.25× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,278.5 | 1,023.0 | 1.25× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,278.5 | 1,023.0 | 1.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,022.5 | 818.0 | 1.25× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 997.5 | 798.0 | 1.25× faster |
| in-place floor divide | 3 elements | 990.0 | 792.0 | 1.25× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,534.0 | 1,227.0 | 1.25× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,279.0 | 1,023.0 | 1.25× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,069.0 | 2,454.5 | 1.25× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 1,023.0 | 818.0 | 1.25× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,023.0 | 818.0 | 1.25× faster |
| Arguments: transpose axes | 512 × 3, float64 | 391.1 | 311.9 | 1.25× faster |
| Array method: ravel | 1,024 elements | 106.9 | 84.9 | 1.26× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,391.0 | 2,693.0 | 1.26× faster |
| Arguments: fromiter count | 512 Python integers | 6,929.8 | 5,494.4 | 1.26× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,455.0 | 1,944.0 | 1.26× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,197.0 | 947.5 | 1.26× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,394.0 | 1,895.0 | 1.26× faster |
| Array method: prod | 1,024 elements | 1,455.0 | 1,144.1 | 1.27× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 693.0 | 544.5 | 1.27× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,432.0 | 1,125.0 | 1.27× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,432.0 | 1,125.0 | 1.27× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,432.0 | 1,125.0 | 1.27× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,793.0 | 2,194.0 | 1.27× faster |
| Arguments: bincount weights | 8 elements | 366.3 | 287.1 | 1.28× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,176.0 | 921.0 | 1.28× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,273.5 | 2,557.5 | 1.28× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,788.0 | 3,740.5 | 1.28× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,596.0 | 1,246.5 | 1.28× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 898.0 | 699.0 | 1.28× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 897.0 | 698.0 | 1.29× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 897.5 | 698.0 | 1.29× faster |
| zeros | 1,024 elements | 189.2 | 147.1 | 1.29× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 898.0 | 698.0 | 1.29× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 898.0 | 698.0 | 1.29× faster |
| Output reuse: subtract | 512 × 3, float64 | 574.1 | 445.4 | 1.29× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 10,025.0 | 7,774.0 | 1.29× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,125.0 | 869.5 | 1.29× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,125.0 | 869.5 | 1.29× faster |
| in-place mod | 1,024 elements | 2,178.0 | 1,683.0 | 1.29× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,330.0 | 1,023.0 | 1.30× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,330.0 | 1,023.0 | 1.30× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,330.0 | 1,023.0 | 1.30× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,330.0 | 1,023.0 | 1.30× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,330.0 | 1,023.0 | 1.30× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,330.0 | 1,023.0 | 1.30× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,330.0 | 1,023.0 | 1.30× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,330.0 | 1,023.0 | 1.30× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,330.0 | 1,023.0 | 1.30× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,297.0 | 997.0 | 1.30× faster |
| Output reuse: arctan | 512 × 3, float64 | 4,207.4 | 3,232.2 | 1.30× faster |
| fromiter | 1,024 elements | 12,108.3 | 9,282.3 | 1.30× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,391.0 | 2,594.0 | 1.31× faster |
| Output reuse: degrees | 8 × 3, float64 | 336.6 | 257.4 | 1.31× faster |
| atleast 1d | 3 elements | 177.2 | 135.5 | 1.31× faster |
| Output reuse: floor divide | 512 × 3, float64 | 6,103.3 | 4,652.9 | 1.31× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,222.0 | 2,455.0 | 1.31× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,279.0 | 972.0 | 1.32× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,376.0 | 2,558.0 | 1.32× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,292.0 | 2,494.0 | 1.32× faster |
| Arguments: astype copy | 8 × 3, float64 | 183.1 | 138.6 | 1.32× faster |
| Output reuse: isfinite | 512 × 3, float64 | 386.1 | 292.1 | 1.32× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 798.0 | 599.0 | 1.33× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,227.0 | 921.0 | 1.33× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,227.0 | 921.0 | 1.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,022.0 | 767.0 | 1.33× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,197.0 | 898.0 | 1.33× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,197.0 | 898.0 | 1.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,197.0 | 898.0 | 1.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,197.0 | 898.0 | 1.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,197.0 | 898.0 | 1.33× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,197.0 | 898.0 | 1.33× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,227.0 | 920.5 | 1.33× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,273.0 | 2,455.0 | 1.33× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,227.9 | 921.0 | 1.33× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,228.0 | 921.0 | 1.33× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,228.0 | 921.0 | 1.33× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,228.0 | 921.0 | 1.33× faster |
| in-place power | 3 elements | 792.0 | 594.0 | 1.33× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,455.0 | 1,841.0 | 1.33× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,227.0 | 920.0 | 1.33× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,227.0 | 920.0 | 1.33× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,227.0 | 920.0 | 1.33× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,227.0 | 920.0 | 1.33× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,197.0 | 897.0 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 798.0 | 598.0 | 1.33× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,228.0 | 920.0 | 1.33× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,228.0 | 920.0 | 1.33× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,228.0 | 920.0 | 1.33× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,228.0 | 920.0 | 1.33× faster |
| minimum | 1,024 elements | 427.4 | 318.5 | 1.34× faster |
| maximum | 1,024 elements | 427.3 | 317.4 | 1.35× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 12,193.9 | 9,056.8 | 1.35× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 613.8 | 455.4 | 1.35× faster |
| Output reuse: remainder | 512 × 3, float64 | 5,994.3 | 4,445.0 | 1.35× faster |
| Output reuse: add | 512 × 3, float64 | 574.2 | 425.7 | 1.35× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,150.9 | 853.2 | 1.35× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,760.0 | 2,045.0 | 1.35× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,381.0 | 1,023.0 | 1.35× faster |
| sign | 1,024 elements | 701.2 | 516.8 | 1.36× faster |
| unique | 1,024 elements | 7,134.3 | 5,247.4 | 1.36× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 8,490.0 | 6,240.0 | 1.36× faster |
| true divide | 1,024 elements | 445.5 | 326.8 | 1.36× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,534.0 | 1,125.0 | 1.36× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,534.0 | 1,125.0 | 1.36× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,534.0 | 1,124.5 | 1.36× faster |
| Output reuse: multiply | 512 × 3, float64 | 574.2 | 420.8 | 1.36× faster |
| frombuffer.writable | 3 elements | 157.7 | 115.4 | 1.37× faster |
| Output reuse: sqrt | 512 × 3, float64 | 811.8 | 594.0 | 1.37× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,330.0 | 972.0 | 1.37× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,330.0 | 971.5 | 1.37× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,330.0 | 971.5 | 1.37× faster |
| multiply | 1,024 elements | 424.7 | 310.2 | 1.37× faster |
| Output reuse: maximum | 512 × 3, float64 | 752.3 | 549.4 | 1.37× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,125.0 | 819.0 | 1.37× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,125.0 | 819.0 | 1.37× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,125.0 | 819.0 | 1.37× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,125.5 | 819.0 | 1.37× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,125.0 | 818.5 | 1.37× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 12,208.8 | 8,882.2 | 1.37× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 1,097.0 | 798.0 | 1.37× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,097.0 | 798.0 | 1.37× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,097.0 | 798.0 | 1.37× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 1,097.0 | 798.0 | 1.37× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,375.0 | 2,455.0 | 1.37× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 6,751.0 | 4,910.0 | 1.37× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 326.7 | 237.6 | 1.38× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,125.0 | 818.1 | 1.38× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,376.0 | 2,455.0 | 1.38× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,125.0 | 818.0 | 1.38× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,125.0 | 818.0 | 1.38× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,125.0 | 818.0 | 1.38× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,125.5 | 818.0 | 1.38× faster |
| arange | 1,024 elements | 544.6 | 395.3 | 1.38× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 897.0 | 648.5 | 1.38× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,762.0 | 1,994.5 | 1.38× faster |
| zeros | 3 elements | 124.1 | 89.6 | 1.39× faster |
| add | 1,024 elements | 431.8 | 311.7 | 1.39× faster |
| sqrt out | 512 elements | 428.9 | 309.2 | 1.39× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,289.0 | 3,092.0 | 1.39× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,278.0 | 920.0 | 1.39× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,274.0 | 2,353.0 | 1.39× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,192.0 | 2,294.0 | 1.39× faster |
| Output reuse: divmod | 8 × 3, float64 | 841.5 | 603.9 | 1.39× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,294.0 | 1,645.5 | 1.39× faster |
| random.seed | seed value | 1,129.2 | 807.8 | 1.40× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,432.0 | 1,023.0 | 1.40× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,432.0 | 1,023.0 | 1.40× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,432.0 | 1,023.0 | 1.40× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,432.0 | 1,023.0 | 1.40× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,432.0 | 1,023.0 | 1.40× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,432.0 | 1,023.0 | 1.40× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,432.0 | 1,023.0 | 1.40× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,432.0 | 1,023.0 | 1.40× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,432.0 | 1,023.0 | 1.40× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,432.0 | 1,023.0 | 1.40× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,432.0 | 1,023.0 | 1.40× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 346.5 | 247.5 | 1.40× faster |
| Output reuse: sqrt | 8 × 3, float64 | 277.2 | 198.0 | 1.40× faster |
| Output reuse: isnan | 8 × 3, float64 | 277.2 | 198.0 | 1.40× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,095.0 | 1,496.0 | 1.40× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,432.0 | 1,022.5 | 1.40× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,397.0 | 997.0 | 1.40× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,397.0 | 997.0 | 1.40× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,397.0 | 997.0 | 1.40× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,733.5 | 2,660.0 | 1.40× faster |
| Output reuse: logical not | 512 × 3, float64 | 821.7 | 584.1 | 1.41× faster |
| concatenate | 3 elements | 324.1 | 230.3 | 1.41× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,360.5 | 5,227.1 | 1.41× faster |
| divide | 1,024 elements | 464.1 | 328.9 | 1.41× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,227.0 | 869.5 | 1.41× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,394.0 | 1,696.0 | 1.41× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,455.0 | 1,739.0 | 1.41× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,034.6 | 732.6 | 1.41× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,242.0 | 2,294.5 | 1.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,738.0 | 1,227.0 | 1.42× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,476.5 | 2,454.0 | 1.42× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,738.5 | 1,227.0 | 1.42× faster |
| empty | 3 elements | 125.3 | 88.4 | 1.42× faster |
| Output reuse: signbit | 8 × 3, float64 | 267.3 | 188.1 | 1.42× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,761.0 | 1,942.5 | 1.42× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 999.9 | 702.9 | 1.42× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 4,688.0 | 3,292.0 | 1.42× faster |
| Arguments: fromiter count | 8 Python integers | 514.8 | 361.4 | 1.42× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,808.0 | 3,375.0 | 1.42× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,022.0 | 716.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,022.0 | 716.0 | 1.43× faster |
| hypot | 1,024 elements | 4,080.4 | 2,858.1 | 1.43× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 997.0 | 698.0 | 1.43× faster |
| in-place mod | 3 elements | 990.0 | 693.0 | 1.43× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 1,023.0 | 716.0 | 1.43× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 998.0 | 698.0 | 1.43× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 998.0 | 698.0 | 1.43× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 12,647.7 | 8,837.4 | 1.43× faster |
| Array method: reshape | 3 elements | 160.1 | 111.8 | 1.43× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,376.0 | 2,353.0 | 1.43× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,294.0 | 1,596.0 | 1.44× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,294.0 | 1,596.0 | 1.44× faster |
| nvarray | 3 elements | 129.1 | 89.6 | 1.44× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,329.0 | 921.0 | 1.44× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,296.0 | 898.0 | 1.44× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,296.0 | 898.0 | 1.44× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,330.0 | 921.0 | 1.44× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,297.0 | 898.0 | 1.44× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,297.0 | 898.0 | 1.44× faster |
| Arguments: transpose axes | 8 × 3, float64 | 386.1 | 267.3 | 1.44× faster |
| Output reuse: log | 512 × 3, float64 | 4,504.4 | 3,118.4 | 1.44× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,330.0 | 920.5 | 1.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,329.5 | 920.0 | 1.45× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,330.0 | 920.0 | 1.45× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,330.0 | 920.0 | 1.45× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,813.0 | 1,943.0 | 1.45× faster |
| where(condition): 1d | 8 elements | 289.3 | 199.5 | 1.45× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,446.5 | 997.0 | 1.45× faster |
| nvarray | 1,024 elements | 185.1 | 127.4 | 1.45× faster |
| vecdot | 1,024 elements | 718.3 | 493.0 | 1.46× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,398.5 | 3,018.0 | 1.46× faster |
| count nonzero | 1,024 elements | 486.9 | 334.0 | 1.46× faster |
| empty | 1,024 elements | 151.8 | 104.0 | 1.46× faster |
| divmod | 1,024 elements | 4,863.0 | 3,324.9 | 1.46× faster |
| concatenate | 1,024 elements | 581.7 | 397.5 | 1.46× faster |
| Array method: ravel | 3 elements | 114.8 | 78.4 | 1.46× faster |
| Output reuse: square | 512 × 3, float64 | 435.6 | 297.0 | 1.47× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,501.0 | 3,068.0 | 1.47× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,246.5 | 848.0 | 1.47× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,557.0 | 1,739.0 | 1.47× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,558.0 | 1,739.0 | 1.47× faster |
| Output reuse: less | 512 × 3, float64 | 524.7 | 356.4 | 1.47× faster |
| Output reuse: greater equal | 512 × 3, float64 | 524.7 | 356.4 | 1.47× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 801.9 | 544.5 | 1.47× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 801.9 | 544.5 | 1.47× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,432.0 | 972.0 | 1.47× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,793.0 | 1,895.0 | 1.47× faster |
| Output reuse: rint | 512 × 3, float64 | 415.8 | 282.1 | 1.47× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,478.0 | 2,352.5 | 1.48× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,990.0 | 2,693.0 | 1.48× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,539.1 | 1,038.3 | 1.48× faster |
| squeeze | 1 × 3 | 229.8 | 154.8 | 1.48× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,242.0 | 2,856.1 | 1.49× faster |
| Output reuse: less equal | 512 × 3, float64 | 529.6 | 356.4 | 1.49× faster |
| float64 | scalar 1,024 | 124.4 | 83.1 | 1.50× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,593.0 | 1,730.1 | 1.50× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,227.5 | 819.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 898.0 | 599.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 898.0 | 599.0 | 1.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,227.5 | 818.5 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,227.0 | 818.1 | 1.50× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,227.0 | 818.1 | 1.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,393.0 | 1,595.5 | 1.50× faster |
| Output reuse: log1p | 8 × 3, float64 | 356.4 | 237.6 | 1.50× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 564.3 | 376.2 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,534.5 | 1,023.0 | 1.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,197.0 | 798.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,197.0 | 798.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,197.0 | 798.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,394.0 | 1,596.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,197.0 | 798.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,197.0 | 798.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,197.0 | 798.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,197.0 | 798.0 | 1.50× faster |
| in-place bitwise and | 1,024 elements | 1,188.0 | 792.0 | 1.50× faster |
| in-place bitwise xor | 3 elements | 891.0 | 594.0 | 1.50× faster |
| Arguments: astype dtype | 512 × 3, float64 | 594.0 | 396.0 | 1.50× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,646.0 | 1,097.0 | 1.50× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,690.5 | 3,790.3 | 1.50× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,687.7 | 2,455.1 | 1.50× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,915.5 | 1,935.4 | 1.51× faster |
| float64 | scalar 3 | 124.4 | 82.1 | 1.52× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,808.0 | 3,170.5 | 1.52× faster |
| random.rand | 1,024 elements | 3,315.0 | 2,184.3 | 1.52× faster |
| Output reuse: floor | 512 × 3, float64 | 420.7 | 277.2 | 1.52× faster |
| multiply | 3 elements | 216.2 | 142.3 | 1.52× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,580.0 | 2,353.0 | 1.52× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,127.0 | 6,649.0 | 1.52× faster |
| Arguments: empty like shape | 8 × 3, float64 | 316.7 | 207.9 | 1.52× faster |
| sin out | 8 elements | 289.3 | 189.5 | 1.53× faster |
| pow | 3 elements | 240.6 | 157.6 | 1.53× faster |
| flip | 3 elements | 347.4 | 227.3 | 1.53× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,329.5 | 869.5 | 1.53× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,660.0 | 1,739.0 | 1.53× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,660.0 | 1,739.0 | 1.53× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,660.0 | 1,739.0 | 1.53× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,660.0 | 1,739.0 | 1.53× faster |
| Output reuse: floor divide | 8 × 3, float64 | 455.4 | 297.0 | 1.53× faster |
| Output reuse: remainder | 8 × 3, float64 | 455.4 | 297.0 | 1.53× faster |
| deg2rad | 3 elements | 212.5 | 138.5 | 1.53× faster |
| Output reuse: ceil | 512 × 3, float64 | 425.7 | 277.2 | 1.54× faster |
| array | 3 elements | 211.5 | 137.6 | 1.54× faster |
| integer floor divide | 1,024 elements, int64 | 1,101.2 | 715.5 | 1.54× faster |
| power | 3 elements | 243.7 | 158.1 | 1.54× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 8,848.0 | 5,729.0 | 1.54× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,738.5 | 1,125.0 | 1.55× faster |
| Output reuse: log2 | 8 × 3, float64 | 336.6 | 217.8 | 1.55× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,739.0 | 1,125.0 | 1.55× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,696.0 | 1,097.0 | 1.55× faster |
| isnan | 1,024 elements | 311.7 | 201.5 | 1.55× faster |
| pow | 1,024 elements | 6,693.0 | 4,318.7 | 1.55× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,585.5 | 1,023.0 | 1.55× faster |
| Output reuse: divide | 512 × 3, float64 | 613.8 | 396.0 | 1.55× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,171.0 | 2,045.0 | 1.55× faster |
| operator.floordiv | 1,024 elements | 1,118.4 | 720.1 | 1.55× faster |
| Output reuse: abs | 512 × 3, float64 | 430.6 | 277.2 | 1.55× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 13,196.0 | 8,490.0 | 1.55× faster |
| remainder | 1,024 elements | 4,401.3 | 2,831.4 | 1.55× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,396.0 | 898.0 | 1.55× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,396.0 | 898.0 | 1.55× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,178.0 | 6,547.0 | 1.55× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,432.0 | 921.0 | 1.55× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,432.0 | 921.0 | 1.55× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,432.0 | 921.0 | 1.55× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,432.0 | 921.0 | 1.55× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,432.0 | 921.0 | 1.55× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,432.5 | 921.0 | 1.56× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,431.0 | 920.0 | 1.56× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 415.8 | 267.3 | 1.56× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,432.0 | 920.5 | 1.56× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,864.0 | 1,841.0 | 1.56× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,397.0 | 898.0 | 1.56× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,397.0 | 898.0 | 1.56× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,397.0 | 898.0 | 1.56× faster |
| Output reuse: log | 8 × 3, float64 | 346.5 | 222.7 | 1.56× faster |
| var | 3 elements | 4,608.3 | 2,961.8 | 1.56× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,396.0 | 897.0 | 1.56× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,432.0 | 920.0 | 1.56× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,432.0 | 920.0 | 1.56× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,432.0 | 920.0 | 1.56× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,397.0 | 897.5 | 1.56× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,717.5 | 6,240.0 | 1.56× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,397.0 | 897.0 | 1.56× faster |
| var | 1,024 elements | 5,252.0 | 3,370.7 | 1.56× faster |
| flip | 1,024 elements | 353.9 | 226.8 | 1.56× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,278.5 | 819.0 | 1.56× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,278.5 | 819.0 | 1.56× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,104.0 | 5,830.0 | 1.56× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,246.5 | 798.0 | 1.56× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,558.0 | 1,637.0 | 1.56× faster |
| integer equal | 1,024 elements, int64 | 376.9 | 241.1 | 1.56× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,484.6 | 2,866.0 | 1.56× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,682.0 | 2,353.0 | 1.56× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 4,688.0 | 2,992.0 | 1.57× faster |
| operator.divmod | 1,024 elements | 1,847.1 | 1,177.1 | 1.57× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,097.0 | 698.5 | 1.57× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 1,097.0 | 698.0 | 1.57× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,645.5 | 1,047.0 | 1.57× faster |
| Arguments: bincount weights | 512 elements | 826.6 | 524.7 | 1.58× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,068.0 | 1,943.5 | 1.58× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,992.0 | 1,895.0 | 1.58× faster |
| iterable | 1,024 elements | 114.6 | 72.5 | 1.58× faster |
| equal | 1,024 elements | 391.1 | 247.3 | 1.58× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 947.5 | 599.0 | 1.58× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,786.5 | 8,081.0 | 1.58× faster |
| Output reuse: trunc | 8 × 3, float64 | 282.1 | 178.2 | 1.58× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,887.0 | 2,455.0 | 1.58× faster |
| in-place bitwise and | 3 elements | 940.5 | 594.0 | 1.58× faster |
| in-place bitwise or | 3 elements | 940.5 | 594.0 | 1.58× faster |
| greater equal | 1,024 elements | 395.4 | 249.3 | 1.59× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,301.7 | 1,450.2 | 1.59× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 495.0 | 311.8 | 1.59× faster |
| integer greater | 1,024 elements, int64 | 376.6 | 237.2 | 1.59× faster |
| Output reuse: exp | 512 × 3, float64 | 3,984.7 | 2,509.5 | 1.59× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,693.0 | 1,696.0 | 1.59× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,762.0 | 1,739.0 | 1.59× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,762.0 | 1,739.0 | 1.59× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,521.1 | 957.5 | 1.59× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,922.0 | 6,239.0 | 1.59× faster |
| frombuffer.writable | 1,024 elements | 182.1 | 114.4 | 1.59× faster |
| degrees | 3 elements | 210.2 | 131.9 | 1.59× faster |
| Output reuse: concatenate | 8 × 3, float64 | 504.9 | 316.8 | 1.59× faster |
| integer remainder | 1,024 elements, int64 | 1,506.4 | 945.0 | 1.59× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,885.0 | 3,690.9 | 1.59× faster |
| Array method: astype | 1,024 elements | 439.5 | 275.5 | 1.60× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,427.0 | 2,148.0 | 1.60× faster |
| remainder | 3 elements | 243.5 | 152.6 | 1.60× faster |
| Array method: copy | 1,024 elements | 307.1 | 192.4 | 1.60× faster |
| greater | 1,024 elements | 394.1 | 246.8 | 1.60× faster |
| integer less | 1,024 elements, int64 | 376.9 | 235.8 | 1.60× faster |
| add | 3 elements | 235.2 | 147.1 | 1.60× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,192.0 | 1,995.0 | 1.60× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 10,229.0 | 6,393.0 | 1.60× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,455.0 | 1,534.0 | 1.60× faster |
| subtract | 3 elements | 235.9 | 147.4 | 1.60× faster |
| integer greater equal | 1,024 elements, int64 | 380.2 | 237.4 | 1.60× faster |
| floor divide | 1,024 elements | 4,508.9 | 2,815.3 | 1.60× faster |
| integer divmod | 1,024 elements, int64 | 1,774.5 | 1,107.5 | 1.60× faster |
| rad2deg | 3 elements | 208.9 | 130.3 | 1.60× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,042.5 | 1,895.0 | 1.61× faster |
| mod | 3 elements | 244.4 | 152.2 | 1.61× faster |
| Output reuse: fmax | 512 × 3, float64 | 747.5 | 465.3 | 1.61× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 3,690.0 | 2,294.5 | 1.61× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,691.0 | 2,294.0 | 1.61× faster |
| less | 1,024 elements | 396.0 | 245.8 | 1.61× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 9,411.0 | 5,831.0 | 1.61× faster |
| bitwise and | 1,024 elements | 424.0 | 262.7 | 1.61× faster |
| radians | 3 elements | 209.2 | 129.5 | 1.62× faster |
| not equal | 1,024 elements | 423.1 | 261.9 | 1.62× faster |
| Array method: copy | 3 elements | 167.7 | 103.8 | 1.62× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 9,257.0 | 5,728.0 | 1.62× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,095.0 | 1,296.0 | 1.62× faster |
| Output reuse: minimum | 512 × 3, float64 | 752.4 | 465.3 | 1.62× faster |
| integer mod | 1,024 elements, int64 | 1,525.8 | 943.5 | 1.62× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,813.0 | 1,739.0 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,477.5 | 2,148.5 | 1.62× faster |
| Output reuse: radians | 8 × 3, float64 | 336.6 | 207.9 | 1.62× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 9,615.5 | 5,933.0 | 1.62× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,329.0 | 819.0 | 1.62× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,126.0 | 6,239.0 | 1.62× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,330.0 | 819.0 | 1.62× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,330.0 | 819.0 | 1.62× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,296.0 | 798.0 | 1.62× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,296.5 | 798.0 | 1.62× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,330.0 | 818.5 | 1.62× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,660.0 | 1,637.0 | 1.62× faster |
| Array method: flatten | 3 elements | 167.4 | 103.0 | 1.63× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,297.0 | 798.0 | 1.63× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,297.0 | 798.0 | 1.63× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,330.0 | 818.0 | 1.63× faster |
| 3D vector addition | pre-existing rows | 255.3 | 156.8 | 1.63× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,064.2 | 653.4 | 1.63× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,513.0 | 5,830.0 | 1.63× faster |
| take | 1,024 elements | 1,291.4 | 791.4 | 1.63× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,377.0 | 7,570.0 | 1.64× faster |
| Output reuse: arcsin | 512 × 3, float64 | 5,256.8 | 3,212.5 | 1.64× faster |
| Output reuse: arcsin | 8 × 3, float64 | 356.4 | 217.8 | 1.64× faster |
| integer multiply | 1,024 elements, int64 | 524.5 | 320.4 | 1.64× faster |
| subtract | 1,024 elements | 452.5 | 275.3 | 1.64× faster |
| prod | 1,024 elements | 1,856.7 | 1,129.6 | 1.64× faster |
| integer operator.equal | 1,024 elements, int64 | 394.0 | 239.5 | 1.65× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 504.9 | 306.9 | 1.65× faster |
| Output reuse: invert | 512 × 3, int64 | 504.9 | 306.9 | 1.65× faster |
| sqrt | 1,024 elements | 603.0 | 366.4 | 1.65× faster |
| less equal | 1,024 elements | 405.4 | 246.3 | 1.65× faster |
| Output reuse: floor | 8 × 3, float64 | 277.2 | 168.3 | 1.65× faster |
| Output reuse: sign | 8 × 3, float64 | 277.2 | 168.3 | 1.65× faster |
| Output reuse: invert | 8 × 3, int64 | 277.2 | 168.3 | 1.65× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,864.5 | 1,739.0 | 1.65× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,864.0 | 1,738.5 | 1.65× faster |
| atleast 1d | 1,024 elements | 207.0 | 125.6 | 1.65× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,375.0 | 2,046.0 | 1.65× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,127.0 | 6,137.5 | 1.65× faster |
| Array protocol: unpickle | 3 int64 elements | 2,361.6 | 1,430.5 | 1.65× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,887.0 | 2,353.0 | 1.65× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,285.0 | 5,012.0 | 1.65× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,820.0 | 5,933.0 | 1.66× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,643.5 | 1,596.0 | 1.66× faster |
| frombuffer | 3 elements | 192.0 | 115.9 | 1.66× faster |
| Output reuse: log1p | 512 × 3, float64 | 6,217.0 | 3,752.0 | 1.66× faster |
| Output reuse: clip | 512 × 3, float64 | 1,643.3 | 990.0 | 1.66× faster |
| integer operator.less equal | 1,024 elements, int64 | 398.5 | 239.9 | 1.66× faster |
| integer operator.greater equal | 1,024 elements, int64 | 398.8 | 239.9 | 1.66× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 997.0 | 599.0 | 1.66× faster |
| Array method: flatten | 1,024 elements | 315.4 | 189.4 | 1.67× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,496.0 | 898.0 | 1.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,493.0 | 1,496.0 | 1.67× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,323.0 | 1,994.0 | 1.67× faster |
| in-place left shift | 3 elements | 990.0 | 594.0 | 1.67× faster |
| in-place right shift | 3 elements | 990.0 | 594.0 | 1.67× faster |
| Arguments: take wrap | 8 × 3, float64 | 693.0 | 415.8 | 1.67× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,092.0 | 2,455.0 | 1.67× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,069.0 | 1,841.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 997.0 | 598.0 | 1.67× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,534.0 | 920.0 | 1.67× faster |
| isinf | 1,024 elements | 335.5 | 201.0 | 1.67× faster |
| arctan | 1,024 elements | 3,657.7 | 2,189.7 | 1.67× faster |
| where(condition): 2d | 8 × 2 | 508.7 | 304.2 | 1.67× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,929.8 | 4,133.2 | 1.68× faster |
| 2D vector component-wise multiplication | pre-existing rows | 257.4 | 153.3 | 1.68× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,296.0 | 2,557.0 | 1.68× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,785.0 | 2,250.0 | 1.68× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,691.0 | 2,194.0 | 1.68× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,273.0 | 1,944.0 | 1.68× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,637.0 | 972.0 | 1.68× faster |
| Output reuse: take | 8 × 3, float64 | 950.4 | 564.3 | 1.68× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,192.0 | 1,895.0 | 1.68× faster |
| integer operator.less | 1,024 elements, int64 | 403.8 | 239.7 | 1.68× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 10,434.0 | 6,189.0 | 1.69× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,693.0 | 1,596.0 | 1.69× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,346.5 | 798.0 | 1.69× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,346.5 | 798.0 | 1.69× faster |
| Arguments: tobytes order | 8 × 3, float64 | 267.3 | 158.4 | 1.69× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 801.9 | 475.1 | 1.69× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,693.5 | 1,595.5 | 1.69× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,894.0 | 6,444.0 | 1.69× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 8,388.0 | 4,961.0 | 1.69× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,195.0 | 1,297.0 | 1.69× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,586.0 | 3,292.0 | 1.70× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,930.0 | 1,137.1 | 1.70× faster |
| Output reuse: negative | 8 × 3, float64 | 277.2 | 163.3 | 1.70× faster |
| power | 1,024 elements | 6,578.4 | 3,871.2 | 1.70× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,696.0 | 997.5 | 1.70× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,695.5 | 997.0 | 1.70× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,760.3 | 3,386.3 | 1.70× faster |
| fmax | 1,024 elements | 453.7 | 266.6 | 1.70× faster |
| around.decimals | 1,024 elements | 2,091.2 | 1,227.2 | 1.70× faster |
| Output reuse: positive | 8 × 3, float64 | 287.1 | 168.3 | 1.71× faster |
| bincount | 3 elements | 244.7 | 143.4 | 1.71× faster |
| copysign | 3 elements | 243.7 | 142.8 | 1.71× faster |
| log | 1,024 elements | 3,449.3 | 2,019.9 | 1.71× faster |
| Output reuse: equal | 512 × 3, float64 | 524.7 | 306.9 | 1.71× faster |
| Output reuse: greater | 512 × 3, float64 | 524.7 | 306.9 | 1.71× faster |
| left shift | 1,024 elements | 498.9 | 291.8 | 1.71× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,286.5 | 3,092.0 | 1.71× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,394.0 | 1,397.0 | 1.71× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,227.0 | 716.0 | 1.71× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,227.0 | 716.0 | 1.71× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,227.0 | 716.0 | 1.71× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,227.0 | 716.0 | 1.71× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 2,992.0 | 1,745.5 | 1.71× faster |
| in-place bitwise or | 1,024 elements | 1,188.0 | 693.0 | 1.71× faster |
| in-place bitwise xor | 1,024 elements | 1,188.0 | 693.0 | 1.71× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,069.0 | 1,790.0 | 1.71× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,197.0 | 698.0 | 1.71× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,197.0 | 698.0 | 1.71× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,394.0 | 1,396.0 | 1.71× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,197.0 | 698.0 | 1.71× faster |
| log2 | 1,024 elements | 3,514.3 | 2,047.7 | 1.72× faster |
| frombuffer | 1,024 elements | 199.0 | 115.9 | 1.72× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,546.0 | 898.0 | 1.72× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,092.0 | 1,795.0 | 1.72× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,546.0 | 897.0 | 1.72× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 376.1 | 217.8 | 1.73× faster |
| Output reuse: log10 | 8 × 3, float64 | 376.2 | 217.8 | 1.73× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,887.0 | 2,250.0 | 1.73× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,243.0 | 2,454.0 | 1.73× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 14,889.3 | 8,607.8 | 1.73× faster |
| indices | 32 × 32 | 2,192.7 | 1,267.5 | 1.73× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,659.0 | 1,535.0 | 1.73× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,297.0 | 748.5 | 1.73× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,297.0 | 748.5 | 1.73× faster |
| fmin | 1,024 elements | 452.7 | 261.2 | 1.73× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,659.0 | 1,534.0 | 1.73× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,659.0 | 1,534.0 | 1.73× faster |
| Output reuse: subtract | 8 × 3, float64 | 386.1 | 222.7 | 1.73× faster |
| Arguments: take clip | 512 × 3, float64 | 1,871.1 | 1,079.0 | 1.73× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 455.4 | 262.4 | 1.74× faster |
| bitwise or | 1,024 elements | 474.2 | 273.1 | 1.74× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,374.0 | 1,943.0 | 1.74× faster |
| Output reuse: square | 8 × 3, float64 | 326.7 | 188.1 | 1.74× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,375.5 | 1,943.0 | 1.74× faster |
| round.decimals | 1,024 elements | 2,082.8 | 1,197.8 | 1.74× faster |
| right shift | 1,024 elements | 533.5 | 306.8 | 1.74× faster |
| Output reuse: sinh | 8 × 3, float64 | 396.0 | 227.7 | 1.74× faster |
| bitwise xor | 1,024 elements | 473.2 | 272.0 | 1.74× faster |
| integer operator.multiply | 1,024 elements, int64 | 585.7 | 336.2 | 1.74× faster |
| operator.xor | 1,024 elements | 473.2 | 271.6 | 1.74× faster |
| integer less equal | 1,024 elements, int64 | 391.9 | 224.8 | 1.74× faster |
| isfinite | 1,024 elements | 351.4 | 201.5 | 1.74× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 8,899.9 | 5,088.5 | 1.75× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,396.0 | 798.0 | 1.75× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,396.0 | 798.0 | 1.75× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,396.0 | 798.0 | 1.75× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,396.0 | 798.0 | 1.75× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,396.0 | 798.0 | 1.75× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,396.0 | 798.0 | 1.75× faster |
| Output reuse: abs | 8 × 3, float64 | 277.2 | 158.4 | 1.75× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,396.5 | 798.0 | 1.75× faster |
| in-place right shift | 1,024 elements | 1,386.0 | 792.0 | 1.75× faster |
| Output reuse: cos | 8 × 3, float64 | 346.5 | 198.0 | 1.75× faster |
| Output reuse: tan | 8 × 3, float64 | 346.5 | 198.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,095.0 | 1,197.0 | 1.75× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,148.0 | 1,227.0 | 1.75× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,432.0 | 818.0 | 1.75× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,397.0 | 798.0 | 1.75× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,397.0 | 798.0 | 1.75× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,397.0 | 798.0 | 1.75× faster |
| trunc | 3 elements | 234.8 | 134.0 | 1.75× faster |
| integer subtract | 1,024 elements, int64 | 445.4 | 254.0 | 1.75× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,987.0 | 2,842.5 | 1.75× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,229.0 | 5,830.0 | 1.75× faster |
| Array method: all | 1,024 elements | 752.0 | 428.6 | 1.75× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 782.0 | 445.5 | 1.76× faster |
| integer operator.greater | 1,024 elements, int64 | 422.8 | 240.6 | 1.76× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,859.0 | 2,762.0 | 1.76× faster |
| integer operator.subtract | 1,024 elements, int64 | 456.8 | 259.4 | 1.76× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,785.0 | 2,148.0 | 1.76× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,618.5 | 1,485.0 | 1.76× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,068.0 | 1,739.0 | 1.76× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,992.0 | 1,695.0 | 1.77× faster |
| log1p | 1,024 elements | 4,709.4 | 2,667.6 | 1.77× faster |
| 2D vector subtraction | pre-existing rows | 254.8 | 144.3 | 1.77× faster |
| 3D vector subtraction | pre-existing rows | 255.6 | 144.7 | 1.77× faster |
| floor divide | 3 elements | 246.3 | 139.4 | 1.77× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,706.0 | 2,659.5 | 1.77× faster |
| ndim | 1,024 elements | 160.8 | 90.8 | 1.77× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,989.5 | 2,251.0 | 1.77× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,989.5 | 2,250.0 | 1.77× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,899.0 | 5,012.0 | 1.78× faster |
| fmin.different | 1,024 elements | 416.9 | 234.8 | 1.78× faster |
| Output reuse: arctan | 8 × 3, float64 | 396.0 | 222.7 | 1.78× faster |
| integer operator.not equal | 1,024 elements, int64 | 429.1 | 240.7 | 1.78× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,493.0 | 1,397.0 | 1.78× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,836.0 | 2,149.0 | 1.79× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,557.0 | 1,432.0 | 1.79× faster |
| Arguments: astype dtype | 8 × 3, float64 | 247.5 | 138.6 | 1.79× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,558.0 | 1,432.0 | 1.79× faster |
| arange | 3 elements | 250.2 | 139.9 | 1.79× faster |
| diff | 1,024 elements | 1,586.7 | 886.9 | 1.79× faster |
| fabs | 3 elements | 237.2 | 132.5 | 1.79× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 477.2 | 266.3 | 1.79× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,660.0 | 1,483.0 | 1.79× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,820.0 | 5,472.5 | 1.79× faster |
| Output reuse: maximum | 8 × 3, float64 | 391.1 | 217.8 | 1.80× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,843.0 | 6,035.0 | 1.80× faster |
| operator.left shift | 1,024 elements | 524.1 | 291.4 | 1.80× faster |
| integer maximum | 1,024 elements, int64 | 413.6 | 229.9 | 1.80× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,762.0 | 1,535.0 | 1.80× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,762.0 | 1,535.0 | 1.80× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,761.0 | 1,534.0 | 1.80× faster |
| Output reuse: sin | 8 × 3, float64 | 356.4 | 198.0 | 1.80× faster |
| Output reuse: arccos | 8 × 3, float64 | 356.4 | 198.0 | 1.80× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,683.0 | 2,046.0 | 1.80× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,693.0 | 1,496.0 | 1.80× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,762.0 | 1,534.0 | 1.80× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,796.0 | 997.0 | 1.80× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 12,172.0 | 6,751.0 | 1.80× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,411.0 | 5,216.5 | 1.80× faster |
| ndim | 3 elements | 161.3 | 89.3 | 1.81× faster |
| operator.right shift | 1,024 elements | 554.3 | 306.6 | 1.81× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,155.0 | 5,063.5 | 1.81× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,820.0 | 5,422.0 | 1.81× faster |
| sqrt out | 8 elements | 289.2 | 159.6 | 1.81× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,967.0 | 1,637.0 | 1.81× faster |
| Output reuse: copysign | 8 × 3, float64 | 386.1 | 212.8 | 1.81× faster |
| ceil | 1,024 elements | 355.5 | 195.6 | 1.82× faster |
| arctan | 3 elements | 212.9 | 117.1 | 1.82× faster |
| floor | 1,024 elements | 366.9 | 201.8 | 1.82× faster |
| Arguments: empty like shape | 512 × 3, float64 | 396.0 | 217.8 | 1.82× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,085.3 | 2,246.7 | 1.82× faster |
| integer minimum | 1,024 elements, int64 | 418.7 | 230.0 | 1.82× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,171.0 | 1,739.0 | 1.82× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,171.0 | 1,739.0 | 1.82× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,171.0 | 1,739.0 | 1.82× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,171.0 | 1,739.0 | 1.82× faster |
| trunc | 1,024 elements | 411.9 | 225.8 | 1.82× faster |
| fromiter | 3 elements | 367.6 | 201.5 | 1.82× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,593.0 | 4,706.0 | 1.83× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,717.5 | 5,319.0 | 1.83× faster |
| arctan2 | 3 elements | 248.2 | 135.8 | 1.83× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,276.7 | 698.2 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,097.0 | 599.0 | 1.83× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 1,097.0 | 599.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,097.5 | 599.0 | 1.83× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 4,937.6 | 2,693.0 | 1.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,250.0 | 1,227.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,098.0 | 598.5 | 1.83× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 10,536.0 | 5,728.5 | 1.84× faster |
| Arguments: take clip | 8 × 3, float64 | 801.9 | 435.6 | 1.84× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 12,070.0 | 6,547.0 | 1.84× faster |
| fmin | 3 elements | 268.1 | 145.3 | 1.85× faster |
| arcsinh | 1,024 elements | 6,343.2 | 3,436.9 | 1.85× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,326.6 | 718.1 | 1.85× faster |
| logical xor | 3 elements | 239.2 | 129.1 | 1.85× faster |
| Output reuse: round | 512 × 3, float64 | 999.8 | 539.6 | 1.85× faster |
| Output reuse: fmin | 512 × 3, float64 | 752.4 | 405.9 | 1.85× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 490.0 | 264.1 | 1.86× faster |
| diagonal | 1 × 3 | 480.9 | 259.1 | 1.86× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,329.0 | 716.0 | 1.86× faster |
| maximum | 3 elements | 215.0 | 115.8 | 1.86× faster |
| Output reuse: exp | 8 × 3, float64 | 386.0 | 207.9 | 1.86× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,296.0 | 698.0 | 1.86× faster |
| divide | 3 elements | 231.0 | 124.4 | 1.86× faster |
| Output reuse: negative | 512 × 3, float64 | 514.8 | 277.2 | 1.86× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,659.5 | 1,432.0 | 1.86× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,330.0 | 716.0 | 1.86× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,660.0 | 1,432.0 | 1.86× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,297.0 | 698.0 | 1.86× faster |
| operator.divmod | 3 elements | 554.1 | 298.1 | 1.86× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,091.0 | 2,199.5 | 1.86× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,850.5 | 4,217.3 | 1.86× faster |
| fmax | 3 elements | 269.6 | 144.8 | 1.86× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,762.0 | 1,483.0 | 1.86× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 405.9 | 217.8 | 1.86× faster |
| Output reuse: expm1 | 8 × 3, float64 | 405.9 | 217.8 | 1.86× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 9,922.0 | 5,319.0 | 1.87× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,922.0 | 5,319.0 | 1.87× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,864.0 | 1,535.0 | 1.87× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,864.0 | 1,534.0 | 1.87× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,397.0 | 748.0 | 1.87× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,126.5 | 5,421.0 | 1.87× faster |
| square | 3 elements | 239.2 | 128.0 | 1.87× faster |
| interp.periodic | 1,024 elements | 21,948.2 | 11,739.2 | 1.87× faster |
| rint | 1,024 elements | 379.6 | 203.0 | 1.87× faster |
| Output reuse: not equal | 512 × 3, float64 | 574.2 | 306.9 | 1.87× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 207.5 | 110.9 | 1.87× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,534.0 | 818.5 | 1.87× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,496.0 | 798.0 | 1.87× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,496.0 | 798.0 | 1.87× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,740.5 | 1,995.0 | 1.87× faster |
| Output reuse: fabs | 8 × 3, float64 | 297.0 | 158.4 | 1.88× faster |
| Array method: astype | 3 elements | 212.2 | 112.9 | 1.88× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,273.0 | 1,739.0 | 1.88× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 3,273.0 | 1,739.0 | 1.88× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,273.0 | 1,739.0 | 1.88× faster |
| signbit | 3 elements | 214.4 | 113.7 | 1.89× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,695.0 | 898.0 | 1.89× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,478.0 | 1,841.0 | 1.89× faster |
| log1p | 3 elements | 229.8 | 121.6 | 1.89× faster |
| arcsinh | 3 elements | 252.6 | 133.5 | 1.89× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,057.3 | 558.6 | 1.89× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 13,553.5 | 7,160.0 | 1.89× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,207.6 | 1,163.3 | 1.90× faster |
| sinh | 3 elements | 253.6 | 133.5 | 1.90× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,887.0 | 2,046.0 | 1.90× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 9,717.5 | 5,115.0 | 1.90× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,661.0 | 6,137.0 | 1.90× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,944.0 | 1,023.0 | 1.90× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,944.0 | 1,023.0 | 1.90× faster |
| integer operator.power | 1,024 elements, int64 | 1,261.3 | 663.5 | 1.90× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,944.0 | 1,022.5 | 1.90× faster |
| 2D vector addition | pre-existing rows | 253.9 | 133.3 | 1.90× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 27,729.1 | 14,557.8 | 1.90× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 415.8 | 217.8 | 1.91× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 415.8 | 217.8 | 1.91× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,148.0 | 1,125.0 | 1.91× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,148.0 | 1,125.0 | 1.91× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,148.0 | 1,125.0 | 1.91× faster |
| isfinite | 3 elements | 217.4 | 113.7 | 1.91× faster |
| Array method: max | 1,024 elements | 438.2 | 229.1 | 1.91× faster |
| diagonal | 32 × 32 | 490.3 | 256.1 | 1.91× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,353.0 | 1,228.0 | 1.92× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,352.0 | 1,227.0 | 1.92× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,706.0 | 2,455.0 | 1.92× faster |
| logical or | 3 elements | 242.3 | 126.1 | 1.92× faster |
| integer pow | 1,024 elements, int64 | 1,282.7 | 666.1 | 1.93× faster |
| signbit | 1,024 elements | 304.2 | 157.8 | 1.93× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,761.5 | 1,432.0 | 1.93× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,762.0 | 1,432.0 | 1.93× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,762.0 | 1,432.0 | 1.93× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,693.0 | 1,396.0 | 1.93× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,149.5 | 5,779.0 | 1.93× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,871.0 | 5,114.0 | 1.93× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,966.0 | 1,534.0 | 1.93× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,966.5 | 1,534.0 | 1.93× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 900.8 | 465.3 | 1.94× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,171.0 | 1,636.5 | 1.94× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,171.0 | 1,636.5 | 1.94× faster |
| logical and | 1,024 elements | 744.7 | 384.3 | 1.94× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,171.0 | 1,636.0 | 1.94× faster |
| integer not equal | 1,024 elements, int64 | 418.7 | 216.0 | 1.94× faster |
| bincount | 1,024 elements | 1,147.4 | 591.6 | 1.94× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,922.0 | 5,115.0 | 1.94× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,375.5 | 1,739.0 | 1.94× faster |
| Output reuse: ceil | 8 × 3, float64 | 326.7 | 168.3 | 1.94× faster |
| Output reuse: isinf | 8 × 3, float64 | 326.7 | 168.3 | 1.94× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,376.0 | 1,739.0 | 1.94× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,376.0 | 1,739.0 | 1.94× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,376.0 | 1,739.0 | 1.94× faster |
| random.uniform | 1,024 elements | 4,642.6 | 2,389.7 | 1.94× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,682.0 | 1,892.5 | 1.95× faster |
| 3D vector component-wise multiplication | pre-existing rows | 257.3 | 132.1 | 1.95× faster |
| normalize | 1,024 elements | 1,634.2 | 838.3 | 1.95× faster |
| linalg.norm | 1,024 elements | 1,081.9 | 554.9 | 1.95× faster |
| arcsin | 1,024 elements | 4,074.6 | 2,087.9 | 1.95× faster |
| integer greater | 3 elements, int64 | 215.1 | 110.1 | 1.95× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 425.7 | 217.8 | 1.95× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,398.0 | 2,250.0 | 1.95× faster |
| Output reuse: log10 | 512 × 3, float64 | 6,405.2 | 3,271.9 | 1.96× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,385.9 | 1,217.7 | 1.96× faster |
| Array method: min | 1,024 elements | 444.2 | 226.6 | 1.96× faster |
| integer divmod | 3 elements, int64 | 510.6 | 259.6 | 1.97× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,479.0 | 6,342.0 | 1.97× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,222.0 | 1,637.0 | 1.97× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,222.0 | 1,636.5 | 1.97× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,093.0 | 6,649.0 | 1.97× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,631.5 | 1,841.0 | 1.97× faster |
| atleast 2d | 1,024 elements | 360.3 | 182.6 | 1.97× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,584.0 | 801.9 | 1.98× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,717.0 | 4,910.0 | 1.98× faster |
| where(condition): 1d | 512 elements | 997.5 | 503.7 | 1.98× faster |
| exp | 1,024 elements | 3,228.4 | 1,628.9 | 1.98× faster |
| log10 | 3 elements | 245.2 | 123.6 | 1.98× faster |
| logical and | 3 elements | 240.2 | 121.0 | 1.99× faster |
| integer less | 3 elements, int64 | 219.7 | 110.6 | 1.99× faster |
| integer divide | 1,024 elements, int64 | 1,067.8 | 536.9 | 1.99× faster |
| rint | 3 elements | 238.8 | 119.9 | 1.99× faster |
| empty like | 3 elements | 184.1 | 92.3 | 1.99× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,682.0 | 1,842.0 | 2.00× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,593.0 | 1,297.0 | 2.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,659.0 | 1,330.0 | 2.00× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,069.0 | 1,535.0 | 2.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,045.5 | 1,023.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,115.0 | 2,558.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,682.0 | 1,841.1 | 2.00× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 21,583.0 | 10,792.0 | 2.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,046.0 | 1,023.0 | 2.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,944.0 | 972.0 | 2.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,943.0 | 971.5 | 2.00× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,524.0 | 2,762.0 | 2.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,046.0 | 1,023.0 | 2.00× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,864.0 | 1,432.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,864.0 | 1,432.0 | 2.00× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,864.0 | 1,432.0 | 2.00× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,478.0 | 1,739.0 | 2.00× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,478.0 | 1,739.0 | 2.00× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,432.0 | 716.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,596.0 | 798.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,184.0 | 3,092.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,396.0 | 698.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,197.0 | 598.5 | 2.00× faster |
| in-place floor divide | 1,024 elements | 1,980.0 | 990.0 | 2.00× faster |
| Output reuse: rint | 8 × 3, float64 | 316.8 | 158.4 | 2.00× faster |
| exp | 3 elements | 238.2 | 119.1 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,396.1 | 698.0 | 2.00× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,843.0 | 5,421.0 | 2.00× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 917.7 | 458.8 | 2.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,045.5 | 1,022.5 | 2.00× faster |
| Output reuse: isfinite | 8 × 3, float64 | 326.7 | 163.3 | 2.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,250.9 | 1,125.0 | 2.00× faster |
| hypot | 3 elements | 238.3 | 119.1 | 2.00× faster |
| log | 3 elements | 230.3 | 115.1 | 2.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,944.0 | 971.5 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,197.0 | 598.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,197.0 | 598.0 | 2.00× faster |
| square | 1,024 elements | 384.1 | 191.6 | 2.00× faster |
| isscalar | 3 elements | 452.7 | 225.8 | 2.00× faster |
| abs | 1,024 elements | 357.7 | 178.4 | 2.01× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 29,374.9 | 14,632.6 | 2.01× faster |
| integer add | 1,024 elements, int64 | 447.7 | 222.8 | 2.01× faster |
| integer power | 3 elements, int64 | 228.6 | 113.7 | 2.01× faster |
| tan | 3 elements | 207.8 | 103.1 | 2.02× faster |
| bitwise or | 3 elements | 230.4 | 114.3 | 2.02× faster |
| expm1 | 1,024 elements | 3,597.2 | 1,782.2 | 2.02× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 10,536.0 | 5,217.0 | 2.02× faster |
| integer pow | 3 elements, int64 | 226.0 | 111.6 | 2.03× faster |
| integer negative | 1,024 elements, int64 | 362.3 | 178.9 | 2.03× faster |
| equal | 3 elements | 235.2 | 116.1 | 2.03× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 313.4 | 154.7 | 2.03× faster |
| integer equal | 3 elements, int64 | 229.2 | 113.1 | 2.03× faster |
| negative | 1,024 elements | 369.6 | 182.3 | 2.03× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,996.0 | 5,421.0 | 2.03× faster |
| expm1 | 3 elements | 242.7 | 119.6 | 2.03× faster |
| arcsin | 3 elements | 241.7 | 119.1 | 2.03× faster |
| integer operator.negative | 1,024 elements, int64 | 362.4 | 178.5 | 2.03× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,324.0 | 1,637.0 | 2.03× faster |
| sin | 3 elements | 203.9 | 100.4 | 2.03× faster |
| logical or | 1,024 elements | 735.8 | 361.7 | 2.03× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,915.0 | 1,432.0 | 2.04× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,625.5 | 2,761.0 | 2.04× faster |
| floor | 3 elements | 205.5 | 100.8 | 2.04× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,615.5 | 4,705.0 | 2.04× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 30,003.3 | 14,677.5 | 2.04× faster |
| Output reuse: copysign | 512 × 3, float64 | 910.7 | 445.5 | 2.04× faster |
| integer operator.add | 1,024 elements, int64 | 461.4 | 225.3 | 2.05× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,787.0 | 6,240.0 | 2.05× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,194.0 | 2,046.0 | 2.05× faster |
| Output reuse: greater equal | 8 × 3, float64 | 405.9 | 198.0 | 2.05× faster |
| Output reuse: divide | 8 × 3, float64 | 386.1 | 188.1 | 2.05× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,491.0 | 1,696.0 | 2.06× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 14,320.0 | 6,955.5 | 2.06× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,741.0 | 5,217.0 | 2.06× faster |
| right shift | 3 elements | 235.6 | 114.4 | 2.06× faster |
| bitwise xor | 3 elements | 235.0 | 114.1 | 2.06× faster |
| log2 | 3 elements | 241.2 | 117.1 | 2.06× faster |
| absolute | 1,024 elements | 370.6 | 179.9 | 2.06× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,478.0 | 1,688.0 | 2.06× faster |
| not equal | 3 elements | 238.2 | 115.5 | 2.06× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,687.0 | 818.0 | 2.06× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,375.5 | 1,636.0 | 2.06× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,274.0 | 1,585.5 | 2.06× faster |
| minimum | 3 elements | 239.2 | 115.7 | 2.07× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,068.5 | 1,483.5 | 2.07× faster |
| integer floor divide | 3 elements, int64 | 227.4 | 109.8 | 2.07× faster |
| left shift | 3 elements | 212.1 | 102.4 | 2.07× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,966.5 | 1,432.0 | 2.07× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,793.0 | 1,346.5 | 2.07× faster |
| less | 3 elements | 241.3 | 116.3 | 2.07× faster |
| column stack | 1,024 elements | 1,624.4 | 782.7 | 2.08× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,693.0 | 1,297.0 | 2.08× faster |
| integer greater equal | 3 elements, int64 | 233.3 | 112.3 | 2.08× faster |
| Output reuse: power | 8 × 3, float64 | 514.8 | 247.5 | 2.08× faster |
| cos | 3 elements | 214.9 | 103.3 | 2.08× faster |
| unique: return counts | 512 elements | 6,842.5 | 3,286.6 | 2.08× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,557.0 | 1,228.0 | 2.08× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,229.0 | 4,910.0 | 2.08× faster |
| integer less equal | 3 elements, int64 | 236.5 | 113.4 | 2.09× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,352.0 | 1,126.0 | 2.09× faster |
| Output reuse: take | 512 × 3, float64 | 1,851.3 | 886.0 | 2.09× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,152.6 | 551.5 | 2.09× faster |
| ceil | 3 elements | 220.8 | 105.6 | 2.09× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,353.0 | 1,125.0 | 2.09× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,034.2 | 1,450.3 | 2.09× faster |
| greater | 3 elements | 241.9 | 115.5 | 2.09× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,076.0 | 4,808.0 | 2.10× faster |
| size | 3 elements | 198.0 | 94.3 | 2.10× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,296.0 | 2,046.0 | 2.10× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,148.0 | 1,023.0 | 2.10× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,148.0 | 1,023.0 | 2.10× faster |
| Output reuse: left shift | 512 × 3, int64 | 727.6 | 346.5 | 2.10× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,296.0 | 2,045.5 | 2.10× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,222.0 | 1,534.0 | 2.10× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,148.5 | 1,022.5 | 2.10× faster |
| copy | 3 elements | 303.7 | 144.4 | 2.10× faster |
| Output reuse: add | 8 × 3, float64 | 396.0 | 188.1 | 2.11× faster |
| Output reuse: multiply | 8 × 3, float64 | 396.0 | 188.1 | 2.11× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,045.5 | 971.5 | 2.11× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,046.0 | 971.5 | 2.11× faster |
| true divide | 3 elements | 241.5 | 114.5 | 2.11× faster |
| greater equal | 3 elements | 244.5 | 115.9 | 2.11× faster |
| size | 1,024 elements | 200.0 | 94.8 | 2.11× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,943.5 | 921.0 | 2.11× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,944.0 | 921.0 | 2.11× faster |
| less equal | 3 elements | 245.3 | 116.2 | 2.11× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,943.0 | 920.0 | 2.11× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,943.0 | 920.0 | 2.11× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,813.0 | 1,330.0 | 2.12× faster |
| isnan | 3 elements | 207.0 | 97.8 | 2.12× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,682.0 | 1,739.0 | 2.12× faster |
| fmin.different | 3 elements | 240.3 | 113.4 | 2.12× faster |
| sum method: out | 8 × 4 × 3, float64 | 887.7 | 418.9 | 2.12× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 10,843.0 | 5,115.0 | 2.12× faster |
| integer add | 3 elements, int64 | 225.1 | 106.1 | 2.12× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,695.0 | 798.0 | 2.12× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,964.7 | 2,336.4 | 2.12× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,392.0 | 1,596.0 | 2.13× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,478.0 | 1,636.0 | 2.13× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 653.4 | 306.9 | 2.13× faster |
| integer maximum | 3 elements, int64 | 228.8 | 107.3 | 2.13× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,273.0 | 1,534.0 | 2.13× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,273.5 | 1,534.0 | 2.13× faster |
| 2D vector component-wise division | pre-existing rows | 254.7 | 119.3 | 2.13× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,808.0 | 2,251.0 | 2.14× faster |
| integer remainder | 3 elements, int64 | 227.6 | 106.4 | 2.14× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,945.0 | 5,115.0 | 2.14× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 30,716.5 | 14,343.3 | 2.14× faster |
| copy | 1,024 elements | 487.9 | 227.8 | 2.14× faster |
| Output reuse: vecdot | 8 × 3, float64 | 594.0 | 277.2 | 2.14× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,496.0 | 698.0 | 2.14× faster |
| integer mod | 3 elements, int64 | 229.2 | 106.9 | 2.14× faster |
| atleast 2d | 3 elements | 381.2 | 177.7 | 2.15× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,199.0 | 1,023.0 | 2.15× faster |
| Output reuse: equal | 8 × 3, float64 | 425.7 | 198.0 | 2.15× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,144.5 | 997.0 | 2.15× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,325.5 | 5,728.0 | 2.15× faster |
| in-place left shift | 1,024 elements | 1,386.0 | 643.5 | 2.15× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,593.0 | 3,989.5 | 2.15× faster |
| Output reuse: fmin | 8 × 3, float64 | 405.9 | 188.1 | 2.16× faster |
| integer true divide | 1,024 elements, int64 | 1,139.3 | 527.4 | 2.16× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,296.5 | 599.0 | 2.16× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,297.0 | 599.0 | 2.17× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,297.0 | 599.0 | 2.17× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,646.5 | 3,068.0 | 2.17× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,297.0 | 598.5 | 2.17× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,324.5 | 1,534.0 | 2.17× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 10,434.0 | 4,808.0 | 2.17× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 881.1 | 405.9 | 2.17× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 14,014.0 | 6,444.0 | 2.17× faster |
| 3D vector component-wise division | pre-existing rows | 265.2 | 121.9 | 2.18× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,785.0 | 1,738.5 | 2.18× faster |
| tan | 1,024 elements | 4,309.6 | 1,978.8 | 2.18× faster |
| integer negative | 3 elements, int64 | 206.3 | 94.7 | 2.18× faster |
| integer positive | 3 elements, int64 | 206.9 | 94.9 | 2.18× faster |
| logical not | 1,024 elements | 637.3 | 292.3 | 2.18× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,455.0 | 1,125.0 | 2.18× faster |
| positive | 3 elements | 210.2 | 96.3 | 2.18× faster |
| Output reuse: tan | 512 × 3, float64 | 5,835.9 | 2,673.0 | 2.18× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 6,756.6 | 3,093.6 | 2.18× faster |
| sign | 3 elements | 213.7 | 97.8 | 2.19× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,580.0 | 1,636.0 | 2.19× faster |
| Output reuse: minimum | 8 × 3, float64 | 401.0 | 183.2 | 2.19× faster |
| logical not | 3 elements | 214.7 | 98.0 | 2.19× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,661.0 | 5,319.0 | 2.19× faster |
| integer operator.positive | 3 elements, int64 | 200.1 | 91.2 | 2.19× faster |
| bitwise not | 3 elements | 208.5 | 95.0 | 2.19× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,376.0 | 1,535.0 | 2.20× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,250.0 | 1,023.0 | 2.20× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,250.0 | 1,023.0 | 2.20× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,250.0 | 1,023.0 | 2.20× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,250.0 | 1,023.0 | 2.20× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,250.0 | 1,023.0 | 2.20× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,250.5 | 1,023.0 | 2.20× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,375.0 | 1,534.0 | 2.20× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,251.0 | 1,023.0 | 2.20× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,251.0 | 1,023.0 | 2.20× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,250.0 | 1,022.5 | 2.20× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,376.0 | 1,534.0 | 2.20× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,250.5 | 1,022.5 | 2.20× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,250.0 | 1,022.0 | 2.20× faster |
| integer subtract | 3 elements, int64 | 230.1 | 104.5 | 2.20× faster |
| invert | 1,024 elements | 396.2 | 179.9 | 2.20× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,461.5 | 4,296.0 | 2.20× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 11,047.0 | 5,012.0 | 2.20× faster |
| bitwise invert | 3 elements | 207.2 | 93.7 | 2.21× faster |
| operator.floordiv | 3 elements | 230.0 | 104.0 | 2.21× faster |
| integer minimum | 3 elements, int64 | 228.5 | 103.3 | 2.21× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 3,171.0 | 1,433.0 | 2.21× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,171.0 | 1,432.0 | 2.21× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,092.0 | 1,396.0 | 2.21× faster |
| integer operator.not equal | 3 elements, int64 | 252.4 | 113.9 | 2.22× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 21,992.0 | 9,923.0 | 2.22× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,045.0 | 921.0 | 2.22× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,045.0 | 921.0 | 2.22× faster |
| integer power | 1,024 elements, int64 | 1,431.2 | 644.5 | 2.22× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,045.5 | 921.0 | 2.22× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,046.0 | 921.0 | 2.22× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,046.0 | 921.0 | 2.22× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,046.0 | 921.0 | 2.22× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,046.0 | 921.0 | 2.22× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,046.0 | 921.0 | 2.22× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,995.0 | 898.0 | 2.22× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,045.0 | 920.5 | 2.22× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,046.0 | 920.0 | 2.22× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 980.0 | 440.5 | 2.22× faster |
| integer multiply | 3 elements, int64 | 231.0 | 103.8 | 2.23× faster |
| Output reuse: round | 8 × 3, float64 | 772.2 | 346.5 | 2.23× faster |
| integer operator.bitwise and | 3 elements, int64 | 249.4 | 111.8 | 2.23× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,943.0 | 869.5 | 2.23× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,943.0 | 869.5 | 2.23× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,887.0 | 1,739.0 | 2.24× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,887.0 | 1,738.0 | 2.24× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 4,345.5 | 1,943.0 | 2.24× faster |
| shape | 1,024 elements | 163.3 | 73.0 | 2.24× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 1,965.0 | 877.7 | 2.24× faster |
| Output reuse: stack | 512 × 3, float64 | 4,732.1 | 2,113.6 | 2.24× faster |
| operator.xor | 3 elements | 254.9 | 113.7 | 2.24× faster |
| Output reuse: power | 512 × 3, float64 | 9,157.3 | 4,083.7 | 2.24× faster |
| integer operator.bitwise or | 3 elements, int64 | 250.7 | 111.7 | 2.24× faster |
| integer operator.less | 3 elements, int64 | 252.1 | 112.3 | 2.24× faster |
| isscalar | 1,024 elements | 510.4 | 227.3 | 2.25× faster |
| integer operator.greater equal | 3 elements, int64 | 251.3 | 111.8 | 2.25× faster |
| log10 | 1,024 elements | 5,123.8 | 2,279.5 | 2.25× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,842.0 | 819.0 | 2.25× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,761.0 | 1,227.5 | 2.25× faster |
| empty like | 1,024 elements | 206.5 | 91.8 | 2.25× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,302.0 | 1,023.0 | 2.25× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,841.0 | 818.0 | 2.25× faster |
| integer operator.equal | 3 elements, int64 | 253.0 | 112.4 | 2.25× faster |
| integer not equal | 3 elements, int64 | 241.6 | 107.1 | 2.26× faster |
| integer absolute | 3 elements, int64 | 207.2 | 91.4 | 2.27× faster |
| Array protocol: pickle | 3 int64 elements | 3,952.7 | 1,742.8 | 2.27× faster |
| integer operator.greater | 3 elements, int64 | 255.6 | 112.5 | 2.27× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,493.0 | 1,097.0 | 2.27× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,557.0 | 1,125.0 | 2.27× faster |
| integer abs | 3 elements, int64 | 207.1 | 91.0 | 2.28× faster |
| operator.left shift | 3 elements | 261.1 | 114.7 | 2.28× faster |
| result type | 3 elements | 160.7 | 70.4 | 2.28× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,273.0 | 1,433.0 | 2.28× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,273.5 | 1,432.5 | 2.29× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,273.0 | 1,432.0 | 2.29× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,273.0 | 1,432.0 | 2.29× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,899.0 | 3,887.0 | 2.29× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,900.0 | 3,887.0 | 2.29× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 20,151.0 | 8,797.0 | 2.29× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,813.0 | 1,227.0 | 2.29× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,171.0 | 1,381.0 | 2.30× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,171.0 | 1,381.0 | 2.30× faster |
| operator.right shift | 3 elements | 259.3 | 112.8 | 2.30× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,352.0 | 1,023.0 | 2.30× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,352.0 | 1,023.0 | 2.30× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,352.0 | 1,023.0 | 2.30× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,351.0 | 1,022.5 | 2.30× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,352.5 | 1,023.0 | 2.30× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,353.0 | 1,023.0 | 2.30× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,353.0 | 1,023.0 | 2.30× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,353.0 | 1,023.0 | 2.30× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,353.0 | 1,023.0 | 2.30× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,352.0 | 1,022.5 | 2.30× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,294.0 | 997.0 | 2.30× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,353.0 | 1,022.5 | 2.30× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,353.0 | 1,022.5 | 2.30× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,353.0 | 1,022.5 | 2.30× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,069.0 | 1,330.0 | 2.31× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,069.0 | 1,330.0 | 2.31× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,993.0 | 1,297.0 | 2.31× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,785.0 | 1,637.0 | 2.31× faster |
| Output reuse: right shift | 512 × 3, int64 | 801.9 | 346.5 | 2.31× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,250.0 | 972.0 | 2.31× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,503.0 | 5,831.0 | 2.32× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,251.0 | 972.0 | 2.32× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,250.0 | 971.5 | 2.32× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,251.0 | 971.5 | 2.32× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,251.0 | 971.5 | 2.32× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 9,325.6 | 4,024.3 | 2.32× faster |
| arccos | 3 elements | 225.2 | 97.1 | 2.32× faster |
| integer operator.invert | 1,024 elements, int64 | 429.8 | 185.1 | 2.32× faster |
| around.decimals | 3 elements | 1,560.0 | 670.6 | 2.33× faster |
| 3D vector absolute value | pre-existing rows | 218.0 | 93.6 | 2.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,396.0 | 599.0 | 2.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,147.5 | 921.0 | 2.33× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,148.0 | 921.0 | 2.33× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,148.0 | 921.0 | 2.33× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,148.0 | 921.0 | 2.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,148.5 | 921.0 | 2.33× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,095.0 | 898.0 | 2.33× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,149.0 | 921.0 | 2.33× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,444.0 | 2,761.5 | 2.33× faster |
| bitwise invert | 1,024 elements | 424.7 | 181.4 | 2.34× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,554.3 | 663.3 | 2.34× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,523.5 | 2,353.0 | 2.35× faster |
| integer operator.negative | 3 elements, int64 | 223.1 | 95.0 | 2.35× faster |
| integer operator.remainder | 3 elements, int64 | 250.0 | 106.0 | 2.36× faster |
| Arguments: reshape copy | 512 × 3, float64 | 910.7 | 386.1 | 2.36× faster |
| negative | 3 elements | 214.1 | 90.7 | 2.36× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,659.0 | 1,125.0 | 2.36× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,658.0 | 1,124.5 | 2.36× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,660.0 | 1,125.0 | 2.36× faster |
| integer absolute | 1,024 elements, int64 | 421.4 | 178.2 | 2.36× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 19,845.0 | 8,387.5 | 2.37× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 12,376.5 | 5,217.0 | 2.37× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,943.0 | 819.0 | 2.37× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,944.0 | 819.0 | 2.37× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,944.0 | 819.0 | 2.37× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,943.0 | 818.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,943.0 | 818.0 | 2.38× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,943.0 | 818.0 | 2.38× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,943.0 | 818.0 | 2.38× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,943.0 | 818.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,944.0 | 818.1 | 2.38× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,944.0 | 818.0 | 2.38× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,944.0 | 818.0 | 2.38× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,944.0 | 818.0 | 2.38× faster |
| absolute | 3 elements | 213.5 | 89.6 | 2.38× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,171.0 | 1,330.0 | 2.38× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,171.0 | 1,330.0 | 2.38× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,171.0 | 1,329.5 | 2.39× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,170.0 | 1,329.0 | 2.39× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,740.0 | 4,500.5 | 2.39× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,198.0 | 920.0 | 2.39× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 14,423.0 | 6,035.0 | 2.39× faster |
| integer operator.absolute | 1,024 elements, int64 | 414.8 | 173.4 | 2.39× faster |
| abs | 3 elements | 213.9 | 89.4 | 2.39× faster |
| Array method: max | 3 elements | 352.2 | 147.2 | 2.39× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,682.0 | 1,534.0 | 2.40× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,682.5 | 1,534.0 | 2.40× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,683.0 | 1,534.0 | 2.40× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,455.0 | 1,022.5 | 2.40× faster |
| integer operator.multiply | 3 elements, int64 | 244.0 | 101.5 | 2.40× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,711.0 | 1,125.0 | 2.41× faster |
| vector norm: ord=0, axis=0 | 512 elements | 1,755.6 | 728.2 | 2.41× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 668.3 | 277.2 | 2.41× faster |
| Output reuse: greater | 8 × 3, float64 | 405.9 | 168.3 | 2.41× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,451.0 | 5,575.0 | 2.41× faster |
| integer operator.invert | 3 elements, int64 | 224.9 | 93.1 | 2.42× faster |
| integer operator.absolute | 3 elements, int64 | 226.7 | 93.8 | 2.42× faster |
| bitwise not | 1,024 elements | 452.5 | 187.2 | 2.42× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,485.0 | 613.8 | 2.42× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,222.0 | 1,330.0 | 2.42× faster |
| Array method: min | 3 elements | 348.7 | 143.9 | 2.42× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,391.0 | 1,396.5 | 2.43× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,864.0 | 1,176.5 | 2.43× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,994.5 | 818.5 | 2.44× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,945.5 | 798.0 | 2.44× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,250.0 | 921.0 | 2.44× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,250.0 | 921.0 | 2.44× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,250.0 | 921.0 | 2.44× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,250.0 | 921.0 | 2.44× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,194.0 | 898.0 | 2.44× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,194.0 | 898.0 | 2.44× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,250.5 | 921.0 | 2.44× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,250.5 | 921.0 | 2.44× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,251.0 | 921.0 | 2.44× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,251.0 | 921.0 | 2.44× faster |
| integer operator.positive | 1,024 elements, int64 | 428.5 | 175.3 | 2.44× faster |
| 3D vector unary plus | pre-existing rows | 232.4 | 95.0 | 2.45× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,074.8 | 847.9 | 2.45× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,506.0 | 1,023.0 | 2.45× faster |
| Output reuse: hypot | 8 × 3, float64 | 534.6 | 217.8 | 2.45× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,693.0 | 1,097.0 | 2.45× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,762.0 | 1,125.0 | 2.46× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,762.0 | 1,125.0 | 2.46× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,102.2 | 448.8 | 2.46× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,910.0 | 1,994.5 | 2.46× faster |
| integer operator.subtract | 3 elements, int64 | 268.0 | 108.8 | 2.46× faster |
| 2D vector absolute value | pre-existing rows | 214.1 | 86.8 | 2.47× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,785.0 | 1,534.0 | 2.47× faster |
| 2D vector unary plus | pre-existing rows | 233.1 | 94.4 | 2.47× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,296.0 | 1,739.0 | 2.47× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,404.0 | 972.0 | 2.47× faster |
| bool | scalar 3 | 187.5 | 75.6 | 2.48× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,170.0 | 1,278.0 | 2.48× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,024.0 | 4,040.0 | 2.48× faster |
| isinf | 3 elements | 240.2 | 96.8 | 2.48× faster |
| variable-count repeat | 512 elements, float64, contiguous | 9,151.5 | 3,681.0 | 2.49× faster |
| integer abs | 1,024 elements, int64 | 437.4 | 175.4 | 2.49× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,045.5 | 819.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,301.5 | 921.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,301.5 | 921.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,301.5 | 921.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,069.0 | 1,228.0 | 2.50× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,626.0 | 2,251.0 | 2.50× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,557.0 | 1,023.0 | 2.50× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,557.0 | 1,023.0 | 2.50× faster |
| Output reuse: fmax | 8 × 3, float64 | 470.2 | 188.1 | 2.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,045.0 | 818.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,045.0 | 818.0 | 2.50× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,393.0 | 2,557.0 | 2.50× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,736.0 | 4,294.0 | 2.50× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,068.0 | 1,227.0 | 2.50× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,558.0 | 1,023.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,046.0 | 818.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,046.0 | 818.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,046.0 | 818.0 | 2.50× faster |
| shape | 3 elements | 182.6 | 73.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,557.0 | 1,022.0 | 2.50× faster |
| arccos | 1,024 elements | 4,232.0 | 1,676.2 | 2.52× faster |
| integer operator.add | 3 elements, int64 | 261.2 | 103.4 | 2.53× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 475.2 | 188.1 | 2.53× faster |
| squeeze | 1 × 16 × 64 | 233.3 | 92.3 | 2.53× faster |
| unravel index | 1,024 elements | 1,765.9 | 696.4 | 2.54× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 4,294.0 | 1,687.0 | 2.55× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,184.4 | 857.8 | 2.55× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,705.7 | 668.3 | 2.55× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,961.0 | 1,943.5 | 2.55× faster |
| diag | 32 elements | 939.0 | 367.8 | 2.55× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,352.0 | 921.0 | 2.55× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,352.0 | 921.0 | 2.55× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,352.0 | 921.0 | 2.55× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,352.5 | 921.0 | 2.55× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,294.0 | 898.0 | 2.55× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,353.0 | 921.0 | 2.55× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,353.0 | 921.0 | 2.55× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,353.0 | 921.0 | 2.55× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,353.0 | 920.0 | 2.56× faster |
| Arguments: index range | 512 × 3, float64 | 16,735.6 | 6,533.8 | 2.56× faster |
| vstack | 1,024 elements | 1,507.8 | 588.6 | 2.56× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,097.0 | 818.0 | 2.56× faster |
| vstack | 3 elements | 1,149.4 | 448.2 | 2.56× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,035.0 | 2,353.0 | 2.56× faster |
| result type | 1,024 elements | 167.3 | 65.2 | 2.57× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,682.0 | 1,432.0 | 2.57× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 11,047.0 | 4,296.0 | 2.57× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,762.0 | 1,074.0 | 2.57× faster |
| repeat | 1,024 elements | 1,659.6 | 645.2 | 2.57× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,427.0 | 1,330.0 | 2.58× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,342.0 | 2,455.0 | 2.58× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,171.0 | 1,227.0 | 2.58× faster |
| 3D vector negation | pre-existing rows | 227.5 | 88.0 | 2.59× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,613.5 | 1,395.9 | 2.59× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 14,065.0 | 5,421.0 | 2.59× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,660.0 | 1,023.0 | 2.60× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,659.0 | 1,022.5 | 2.60× faster |
| invert | 3 elements | 218.9 | 84.0 | 2.61× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 4,397.0 | 1,687.0 | 2.61× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 7,464.0 | 2,863.0 | 2.61× faster |
| variable-count repeat | 512 elements, int64, reversed | 9,867.0 | 3,783.0 | 2.61× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,882.0 | 2,251.0 | 2.61× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 11,507.5 | 4,399.0 | 2.62× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 243.3 | 93.0 | 2.62× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,626.0 | 2,148.0 | 2.62× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,148.0 | 819.0 | 2.62× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,148.0 | 819.0 | 2.62× faster |
| Arguments: tobytes order | 512 × 3, float64 | 831.6 | 316.8 | 2.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 4,295.0 | 1,636.0 | 2.63× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,095.0 | 798.0 | 2.63× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,148.0 | 818.0 | 2.63× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,222.0 | 1,227.0 | 2.63× faster |
| full like | 1,024 elements | 733.0 | 278.9 | 2.63× faster |
| Arguments: ones like shape | 512 × 3, float64 | 990.0 | 376.2 | 2.63× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,967.0 | 1,126.0 | 2.63× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,966.5 | 1,125.0 | 2.64× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,933.0 | 2,250.0 | 2.64× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,784.0 | 1,432.0 | 2.64× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,785.0 | 1,432.0 | 2.64× faster |
| round.decimals | 3 elements | 1,541.6 | 583.0 | 2.64× faster |
| array equiv | 1,024 elements | 1,270.5 | 480.4 | 2.64× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,240.0 | 2,353.0 | 2.65× faster |
| sin out | 512 elements | 1,935.0 | 728.1 | 2.66× faster |
| Arguments: index range | 8 × 3, float64 | 1,277.0 | 480.1 | 2.66× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,454.0 | 921.0 | 2.66× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,455.0 | 921.0 | 2.67× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,455.0 | 921.0 | 2.67× faster |
| arctan2 | 1,024 elements | 7,867.6 | 2,938.7 | 2.68× faster |
| transpose | 16 × 64 | 284.4 | 106.2 | 2.68× faster |
| reshape | 1,024 elements | 499.3 | 186.1 | 2.68× faster |
| cos | 1,024 elements | 4,151.8 | 1,543.0 | 2.69× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,580.0 | 1,330.0 | 2.69× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,519.7 | 564.3 | 2.69× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,171.0 | 1,176.5 | 2.70× faster |
| outer | 1,024 elements | 6,251.4 | 2,315.2 | 2.70× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,925.5 | 712.8 | 2.70× faster |
| diag | 3 elements | 622.4 | 229.8 | 2.71× faster |
| Output reuse: sinh | 512 × 3, float64 | 8,246.5 | 3,039.3 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,943.0 | 716.0 | 2.71× faster |
| Arguments: full like shape | 8 × 3, float64 | 752.4 | 277.2 | 2.71× faster |
| Output reuse: sum | 512 × 3, float64 | 4,009.4 | 1,475.0 | 2.72× faster |
| 2D vector negation | pre-existing rows | 236.5 | 87.0 | 2.72× faster |
| mod | 1,024 elements | 8,252.5 | 3,034.9 | 2.72× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,012.0 | 1,841.0 | 2.72× faster |
| integer operator.less equal | 3 elements, int64 | 259.1 | 95.0 | 2.73× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,700.0 | 2,455.0 | 2.73× faster |
| Output reuse: cos | 512 × 3, float64 | 5,623.1 | 2,059.1 | 2.73× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 17,901.0 | 6,547.0 | 2.73× faster |
| Arguments: interp period | 512 elements | 9,127.5 | 3,326.3 | 2.74× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,195.5 | 4,807.0 | 2.75× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,670.7 | 608.5 | 2.75× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,194.0 | 798.0 | 2.75× faster |
| count nonzero | 3 elements | 223.8 | 81.4 | 2.75× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 14,627.5 | 5,319.0 | 2.75× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,251.0 | 818.5 | 2.75× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,251.0 | 818.5 | 2.75× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,250.0 | 818.1 | 2.75× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,250.0 | 818.0 | 2.75× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,250.0 | 818.0 | 2.75× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,250.5 | 818.0 | 2.75× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,251.0 | 818.0 | 2.75× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,251.0 | 818.0 | 2.75× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,251.0 | 818.0 | 2.75× faster |
| unravel index | 3 elements | 532.8 | 193.5 | 2.75× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,342.0 | 2,301.5 | 2.76× faster |
| Arguments: unique equal nan | 512 elements | 6,340.8 | 2,296.8 | 2.76× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,680.7 | 608.5 | 2.76× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,933.0 | 2,148.0 | 2.76× faster |
| Output reuse: not equal | 8 × 3, float64 | 465.3 | 168.3 | 2.76× faster |
| Output reuse: less | 8 × 3, float64 | 465.3 | 168.3 | 2.76× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,405.1 | 2,316.5 | 2.76× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,649.0 | 2,404.0 | 2.77× faster |
| searchsorted | 1,024 elements | 8,698.1 | 3,143.1 | 2.77× faster |
| sinh | 1,024 elements | 6,091.6 | 2,200.6 | 2.77× faster |
| Output reuse: stack | 8 × 3, float64 | 1,455.3 | 524.7 | 2.77× faster |
| divmod | 3 elements | 532.1 | 191.8 | 2.77× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,107.1 | 399.0 | 2.77× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,556.0 | 920.0 | 2.78× faster |
| full | 1,024 elements | 638.2 | 229.3 | 2.78× faster |
| Array method: prod | 3 elements | 459.6 | 165.1 | 2.78× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,962.5 | 5,012.5 | 2.79× faster |
| Arguments: ones like shape | 8 × 3, float64 | 772.2 | 277.2 | 2.79× faster |
| Output reuse: less equal | 8 × 3, float64 | 470.2 | 168.3 | 2.79× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,549.3 | 554.4 | 2.79× faster |
| Array method: any | 3 elements | 719.3 | 257.2 | 2.80× faster |
| copysign | 1,024 elements | 720.8 | 257.7 | 2.80× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,301.8 | 465.3 | 2.80× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,793.0 | 998.0 | 2.80× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,095.0 | 748.5 | 2.80× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,864.0 | 1,023.0 | 2.80× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,793.0 | 997.0 | 2.80× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,771.0 | 2,761.0 | 2.81× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,171.0 | 1,125.5 | 2.82× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,171.0 | 1,125.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,171.0 | 1,125.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,171.0 | 1,125.0 | 2.82× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,171.0 | 1,125.0 | 2.82× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,171.0 | 1,125.0 | 2.82× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,145.0 | 3,936.5 | 2.83× faster |
| transpose | 1 × 3 | 299.8 | 105.7 | 2.84× faster |
| squared distance | 1,024 elements | 1,153.3 | 405.8 | 2.84× faster |
| bool | scalar 1,024 | 184.1 | 64.7 | 2.85× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,785.0 | 1,329.0 | 2.85× faster |
| Output reuse: clip | 8 × 3, float64 | 1,440.4 | 504.8 | 2.85× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 623.7 | 217.8 | 2.86× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,376.0 | 1,176.5 | 2.87× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,352.0 | 819.0 | 2.87× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,352.5 | 819.0 | 2.87× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,352.5 | 819.0 | 2.87× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,353.0 | 819.0 | 2.87× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,353.0 | 819.0 | 2.87× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,352.0 | 818.5 | 2.87× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,351.0 | 818.0 | 2.87× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,353.0 | 818.5 | 2.87× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,058.0 | 2,455.0 | 2.87× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,058.0 | 2,455.0 | 2.87× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,352.0 | 818.0 | 2.88× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,352.0 | 818.0 | 2.88× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,353.0 | 818.1 | 2.88× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,353.0 | 818.0 | 2.88× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,353.0 | 818.0 | 2.88× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,660.0 | 921.0 | 2.89× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,989.0 | 1,381.0 | 2.89× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,626.0 | 1,944.0 | 2.89× faster |
| ones | 1,024 elements | 707.8 | 244.3 | 2.90× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,965.0 | 1,023.0 | 2.90× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,966.0 | 1,023.0 | 2.90× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,933.0 | 2,046.0 | 2.90× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,967.0 | 1,023.0 | 2.90× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,892.0 | 997.0 | 2.90× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 335.1 | 115.3 | 2.91× faster |
| column stack | 3 elements | 1,118.7 | 384.6 | 2.91× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,583.9 | 544.5 | 2.91× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,273.0 | 1,125.0 | 2.91× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,707.0 | 4,705.0 | 2.91× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,853.5 | 2,352.0 | 2.91× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,580.0 | 1,228.0 | 2.92× faster |
| stack | 1,024 elements | 1,749.4 | 599.5 | 2.92× faster |
| logical xor | 1,024 elements | 1,764.7 | 604.4 | 2.92× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,677.0 | 1,943.0 | 2.92× faster |
| Output reuse: std | 512 × 3, float64 | 14,196.3 | 4,841.0 | 2.93× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,404.0 | 819.0 | 2.94× faster |
| array equal | 1,024 elements | 1,089.9 | 371.2 | 2.94× faster |
| intp | scalar 3 | 216.4 | 73.6 | 2.94× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,017.5 | 1,023.0 | 2.95× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,649.0 | 2,250.0 | 2.96× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,650.8 | 558.6 | 2.96× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,631.0 | 1,228.0 | 2.96× faster |
| random.randint | 1,024 elements | 8,108.8 | 2,741.9 | 2.96× faster |
| intp | scalar 1,024 | 217.9 | 73.6 | 2.96× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,938.0 | 1,330.0 | 2.96× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,143.4 | 386.1 | 2.96× faster |
| int64 | scalar 3 | 216.9 | 73.1 | 2.97× faster |
| array equiv | 3 elements | 1,031.8 | 347.4 | 2.97× faster |
| where(condition): 2d | 512 × 2 | 4,119.5 | 1,386.5 | 2.97× faster |
| Array protocol: iter | 3 int64 elements | 425.3 | 143.0 | 2.97× faster |
| Array protocol: reversed | 1,024 int64 elements | 20,827.4 | 6,999.5 | 2.98× faster |
| eye | 32 × 32 | 870.0 | 291.8 | 2.98× faster |
| Array method: sum | 1,024 elements | 501.7 | 168.1 | 2.98× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,294.5 | 1,432.0 | 3.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,068.0 | 1,023.0 | 3.00× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,247.3 | 415.8 | 3.00× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,502.0 | 4,501.0 | 3.00× faster |
| Arguments: reshape copy | 8 × 3, float64 | 801.9 | 267.3 | 3.00× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,069.0 | 1,023.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,148.0 | 716.0 | 3.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,069.0 | 1,023.0 | 3.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,069.0 | 1,023.0 | 3.00× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,682.5 | 1,227.5 | 3.00× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,444.0 | 2,148.0 | 3.00× faster |
| Arguments: index tuple | 8 × 3, float64 | 920.7 | 306.9 | 3.00× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,069.2 | 356.4 | 3.00× faster |
| Output reuse: positive | 512 × 3, float64 | 831.6 | 277.2 | 3.00× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,597.5 | 2,199.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,455.0 | 818.1 | 3.00× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,159.5 | 718.1 | 3.01× faster |
| eye | 2 × 2 | 637.2 | 211.4 | 3.01× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,956.0 | 2,302.0 | 3.02× faster |
| int64 | scalar 1,024 | 219.4 | 72.6 | 3.02× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,298.0 | 4,399.0 | 3.02× faster |
| Output reuse: radians | 512 × 3, float64 | 1,445.4 | 475.2 | 3.04× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,853.0 | 2,250.0 | 3.05× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,640.8 | 538.6 | 3.05× faster |
| Array protocol: iter | 1,024 int64 elements | 20,974.1 | 6,879.4 | 3.05× faster |
| 2D vector addition | indexed row, tuple as right operand | 452.1 | 147.6 | 3.06× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,153.2 | 702.9 | 3.06× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,506.0 | 818.0 | 3.06× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,058.0 | 2,301.5 | 3.07× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 1,775.5 | 578.5 | 3.07× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,087.2 | 354.1 | 3.07× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,597.5 | 2,148.0 | 3.07× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 458.1 | 149.1 | 3.07× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,581.0 | 4,091.0 | 3.08× faster |
| nonzero | 3 elements | 407.5 | 132.5 | 3.08× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,091.0 | 1,330.0 | 3.08× faster |
| reshape | 3 elements | 522.6 | 169.7 | 3.08× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,677.0 | 1,841.0 | 3.08× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,478.0 | 1,125.0 | 3.09× faster |
| positive | 1,024 elements | 568.2 | 183.1 | 3.10× faster |
| matmul | 3 elements | 439.4 | 141.1 | 3.11× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 10,536.0 | 3,375.0 | 3.12× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,964.9 | 1,267.2 | 3.13× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,682.0 | 1,176.5 | 3.13× faster |
| vecdot | 3 elements | 353.7 | 112.9 | 3.13× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,194.5 | 699.0 | 3.14× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,770.5 | 563.5 | 3.14× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,500.0 | 1,432.0 | 3.14× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,501.0 | 1,432.0 | 3.14× faster |
| trace | 32 × 32 | 727.1 | 231.3 | 3.14× faster |
| array equal | 3 elements | 752.9 | 239.2 | 3.15× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,695.6 | 538.6 | 3.15× faster |
| sin | 1,024 elements | 3,913.5 | 1,242.6 | 3.15× faster |
| Arguments: std dtype | 512 × 3, float64 | 14,701.2 | 4,667.8 | 3.15× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 10,638.0 | 3,376.0 | 3.15× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,069.0 | 971.5 | 3.16× faster |
| Arguments: std correction | 512 × 3, float64 | 14,755.6 | 4,657.8 | 3.17× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 1,870.2 | 588.5 | 3.18× faster |
| Output reuse: sin | 512 × 3, float64 | 5,831.0 | 1,831.5 | 3.18× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 467.3 | 146.6 | 3.19× faster |
| sort | 3 elements, non-monotonic | 563.6 | 175.6 | 3.21× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,630.0 | 1,125.0 | 3.23× faster |
| random.rand | 3 elements | 349.7 | 107.9 | 3.24× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,808.0 | 1,483.5 | 3.24× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 494.1 | 152.1 | 3.25× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,988.0 | 1,227.0 | 3.25× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,989.0 | 1,227.0 | 3.25× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,244.2 | 688.3 | 3.26× faster |
| fliplr | 3 elements | 277.4 | 84.9 | 3.27× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,365.0 | 2,251.0 | 3.27× faster |
| trace | 1 × 3 | 725.1 | 221.4 | 3.28× faster |
| fliplr | 1,024 elements | 276.9 | 84.4 | 3.28× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,705.0 | 1,432.0 | 3.29× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 488.0 | 148.5 | 3.29× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,353.0 | 716.0 | 3.29× faster |
| all | 1,024 elements | 1,266.9 | 385.5 | 3.29× faster |
| stack | 3 elements | 1,290.5 | 392.2 | 3.29× faster |
| Arguments: std ddof | 512 × 3, float64 | 14,889.3 | 4,519.3 | 3.29× faster |
| frombuffer.offset | 3 elements | 375.6 | 113.9 | 3.30× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 752.4 | 227.7 | 3.30× faster |
| Array method: any | 1,024 elements | 860.6 | 259.7 | 3.31× faster |
| integer divide | 3 elements, int64 | 440.1 | 132.8 | 3.31× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,733.5 | 1,125.0 | 3.32× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,068.5 | 921.0 | 3.33× faster |
| Arguments: searchsorted right | 512 elements | 693.0 | 207.9 | 3.33× faster |
| isneginf | 1,024 elements | 1,080.4 | 324.1 | 3.33× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,092.0 | 1,227.0 | 3.33× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,877.0 | 2,353.0 | 3.35× faster |
| Output reuse: argmin | 8 × 3, float64 | 712.8 | 212.8 | 3.35× faster |
| ravel multi index | 3 elements | 539.2 | 160.7 | 3.36× faster |
| Output reuse: argmax | 8 × 3, float64 | 698.0 | 207.9 | 3.36× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 498.1 | 148.0 | 3.37× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 502.6 | 149.0 | 3.37× faster |
| Array method: sum | 3 elements | 344.6 | 101.5 | 3.40× faster |
| nanmax | 1,024 elements, finite/NaN | 1,771.9 | 521.8 | 3.40× faster |
| 3D vector addition | indexed row, tuple as left operand | 511.6 | 150.5 | 3.40× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,478.0 | 1,023.0 | 3.40× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,956.0 | 2,046.0 | 3.40× faster |
| Arguments: searchsorted right | 8 elements | 742.4 | 217.8 | 3.41× faster |
| nanmin | 1,024 elements, finite/NaN | 1,773.9 | 519.8 | 3.41× faster |
| 3D vector addition | indexed row, tuple as right operand | 508.5 | 148.7 | 3.42× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,069.1 | 603.9 | 3.43× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 1,880.2 | 548.6 | 3.43× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,171.0 | 921.0 | 3.44× faster |
| Output reuse: mean | 512 × 3, float64 | 5,083.5 | 1,475.1 | 3.45× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,245.0 | 1,227.0 | 3.46× faster |
| 2D vector addition | indexed row, tuple as left operand | 516.0 | 148.6 | 3.47× faster |
| where | 3 elements | 475.5 | 136.9 | 3.47× faster |
| linspace: dtype=int64 | 512 samples | 3,431.3 | 987.5 | 3.47× faster |
| argmax | 1,024 elements | 1,015.9 | 292.3 | 3.48× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 383.9 | 110.1 | 3.49× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,831.4 | 524.7 | 3.49× faster |
| integer operator.matmul | 3 elements, int64 | 427.8 | 122.5 | 3.49× faster |
| frombuffer.offset | 1,024 elements | 401.4 | 114.9 | 3.49× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 522.3 | 149.5 | 3.49× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,296.0 | 1,228.0 | 3.50× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,580.0 | 1,023.0 | 3.50× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,580.0 | 1,023.0 | 3.50× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,580.0 | 1,023.0 | 3.50× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,580.0 | 1,023.0 | 3.50× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 520.8 | 148.8 | 3.50× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,863.0 | 818.0 | 3.50× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,491.0 | 997.0 | 3.50× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,580.0 | 1,022.0 | 3.50× faster |
| Output reuse: argmax | 512 × 3, float64 | 1,821.5 | 519.8 | 3.50× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 372.6 | 106.0 | 3.52× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,516.1 | 428.9 | 3.53× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,705.0 | 1,330.0 | 3.54× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,989.0 | 1,125.0 | 3.55× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 511.7 | 144.3 | 3.55× faster |
| ix  | 1,024 elements | 1,635.2 | 459.0 | 3.56× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,193.5 | 1,176.5 | 3.56× faster |
| flatnonzero | 3 elements | 754.9 | 211.4 | 3.57× faster |
| moveaxis | 16 × 64 | 1,940.5 | 543.0 | 3.57× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 517.9 | 144.9 | 3.57× faster |
| identity | 2 × 2 | 957.4 | 267.0 | 3.59× faster |
| broadcast arrays | 3 elements | 917.2 | 255.6 | 3.59× faster |
| identity | 32 × 32 | 1,210.5 | 337.0 | 3.59× faster |
| matmul | 1,024 elements | 787.5 | 219.1 | 3.59× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 517.2 | 143.6 | 3.60× faster |
| where | 1,024 elements | 1,006.9 | 279.4 | 3.60× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,643.1 | 1,009.8 | 3.61× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,528.6 | 698.2 | 3.62× faster |
| broadcast arrays | 1,024 elements | 917.7 | 252.6 | 3.63× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 531.2 | 145.8 | 3.64× faster |
| linspace: retstep=True | 512 samples | 2,658.2 | 728.1 | 3.65× faster |
| meshgrid | two 32-element vectors | 7,410.9 | 2,028.6 | 3.65× faster |
| ix  | 3 elements | 1,621.9 | 442.7 | 3.66× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,376.0 | 921.0 | 3.67× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 402.9 | 109.9 | 3.67× faster |
| linspace: dtype=bool | 512 samples | 3,112.0 | 847.9 | 3.67× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,386.0 | 376.2 | 3.68× faster |
| ones like | 1,024 elements | 882.9 | 239.2 | 3.69× faster |
| deg2rad | 1,024 elements | 1,056.0 | 285.5 | 3.70× faster |
| operator.matmul | 3 elements | 367.8 | 99.3 | 3.70× faster |
| Output reuse: prod | 512 × 3, float64 | 3,633.2 | 980.0 | 3.71× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,989.5 | 1,074.0 | 3.71× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 415.1 | 111.6 | 3.72× faster |
| 3D vector subtraction | existing row, tuple as right operand | 424.0 | 113.9 | 3.72× faster |
| 2D vector subtraction | existing row, tuple as left operand | 417.2 | 112.0 | 3.73× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 12,581.0 | 3,375.0 | 3.73× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,194.0 | 1,125.0 | 3.73× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,194.0 | 1,125.0 | 3.73× faster |
| distance | 1,024 elements | 1,648.5 | 440.9 | 3.74× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,445.4 | 386.1 | 3.74× faster |
| linspace: dtype=float64 | 512 samples | 3,296.6 | 877.8 | 3.76× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 419.4 | 111.0 | 3.78× faster |
| diff | 3 elements | 1,312.7 | 346.9 | 3.78× faster |
| broadcast shapes | 1,024 elements | 777.7 | 205.5 | 3.78× faster |
| 2D vector subtraction | existing row, tuple as right operand | 427.9 | 112.9 | 3.79× faster |
| 2D vector addition | existing row, tuple as right operand | 417.9 | 109.9 | 3.80× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,499.5 | 1,183.0 | 3.80× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,556.1 | 409.0 | 3.80× faster |
| 3D vector addition | existing row, tuple as right operand | 421.4 | 110.6 | 3.81× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 831.6 | 217.8 | 3.82× faster |
| 3D vector addition | existing row, tuple as left operand | 432.2 | 112.7 | 3.83× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,613.1 | 1,455.3 | 3.86× faster |
| Output reuse: nanmax | 512 × 3, float64 | 7,622.9 | 1,975.0 | 3.86× faster |
| 3D vector subtraction | existing row, tuple as left operand | 432.8 | 111.6 | 3.88× faster |
| Array method: all | 3 elements | 580.9 | 149.7 | 3.88× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,890.0 | 998.0 | 3.90× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,990.0 | 1,023.0 | 3.90× faster |
| hstack | 1,024 elements | 1,367.9 | 350.7 | 3.90× faster |
| integer true divide | 3 elements, int64 | 490.8 | 125.8 | 3.90× faster |
| zeros like: dtype=int | 512 elements | 857.8 | 219.4 | 3.91× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 419.4 | 107.1 | 3.92× faster |
| rollaxis | 1 × 3 | 487.9 | 124.1 | 3.93× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,148.2 | 544.5 | 3.95× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,054.7 | 518.7 | 3.96× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 4,648.0 | 1,173.1 | 3.96× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 445.2 | 112.1 | 3.97× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,091.0 | 1,023.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,478.0 | 869.5 | 4.00× faster |
| 2D vector addition | existing row, tuple as left operand | 449.0 | 112.0 | 4.01× faster |
| rollaxis | 16 × 64 | 498.8 | 123.6 | 4.04× faster |
| zeros like: dtype=bool | 8 elements | 768.1 | 189.5 | 4.05× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 432.3 | 106.6 | 4.06× faster |
| flatnonzero | 1,024 elements | 2,437.8 | 598.5 | 4.07× faster |
| integer operator.true divide | 3 elements, int64 | 511.4 | 125.5 | 4.07× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,440.1 | 1,089.0 | 4.08× faster |
| degrees | 1,024 elements | 1,042.9 | 255.4 | 4.08× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,488.7 | 608.5 | 4.09× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 4,964.7 | 1,212.7 | 4.09× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,504.8 | 366.3 | 4.11× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,628.5 | 396.0 | 4.11× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,262.2 | 306.9 | 4.11× faster |
| zeros like: dtype=float | 8 elements | 698.2 | 169.6 | 4.12× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,566.0 | 379.1 | 4.13× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,965.0 | 716.0 | 4.14× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,967.0 | 716.0 | 4.14× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,355.9 | 1,049.4 | 4.15× faster |
| ptp | 1,024 elements | 1,463.1 | 352.4 | 4.15× faster |
| take | 3 elements | 677.0 | 162.2 | 4.17× faster |
| Output reuse: amax | 512 × 3, float64 | 7,197.2 | 1,722.6 | 4.18× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,534.4 | 366.3 | 4.19× faster |
| rad2deg | 1,024 elements | 1,014.8 | 242.0 | 4.19× faster |
| Output reuse: var | 512 × 3, float64 | 13,587.5 | 3,237.2 | 4.20× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,296.0 | 1,023.0 | 4.20× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,376.3 | 802.9 | 4.21× faster |
| unique: return index | 512 elements | 7,301.4 | 1,735.6 | 4.21× faster |
| Arguments: var ddof | 512 × 3, float64 | 14,161.6 | 3,366.0 | 4.21× faster |
| Arguments: var dtype | 512 × 3, float64 | 14,191.4 | 3,336.2 | 4.25× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 28,347.5 | 6,648.0 | 4.26× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,683.5 | 2,966.5 | 4.28× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,451.3 | 339.2 | 4.28× faster |
| linspace: endpoint=False | 512 samples | 2,433.8 | 568.6 | 4.28× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,071.5 | 2,352.0 | 4.28× faster |
| nonzero | 1,024 elements | 2,348.5 | 548.4 | 4.28× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,400.8 | 326.6 | 4.29× faster |
| Arguments: var correction | 512 × 3, float64 | 14,127.0 | 3,291.7 | 4.29× faster |
| 2D vector dot product | pre-existing rows | 330.9 | 77.0 | 4.30× faster |
| moveaxis | 1 × 3 | 2,249.2 | 523.1 | 4.30× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,123.0 | 2,352.0 | 4.30× faster |
| broadcast shapes | 3 elements | 891.4 | 206.0 | 4.33× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 907.7 | 209.4 | 4.33× faster |
| expand dims | 1,024 elements | 1,148.4 | 264.0 | 4.35× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,841.1 | 876.1 | 4.38× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,665.7 | 379.0 | 4.39× faster |
| full like | 3 elements | 525.6 | 119.1 | 4.41× faster |
| 2D vector cross product | pre-existing rows | 313.4 | 70.8 | 4.43× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 28,921.0 | 6,503.3 | 4.45× faster |
| cumsum | 1,024 elements | 3,791.2 | 852.1 | 4.45× faster |
| clip | 1,024 elements | 1,626.6 | 365.0 | 4.46× faster |
| radians | 1,024 elements | 1,181.2 | 264.7 | 4.46× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 25,784.1 | 5,775.2 | 4.46× faster |
| expand dims | 3 elements | 1,182.7 | 263.5 | 4.49× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 6,890.3 | 1,529.5 | 4.50× faster |
| zeros like: dtype=bool | 512 elements | 832.9 | 184.5 | 4.51× faster |
| Output reuse: amax | 8 × 3, float64 | 1,207.8 | 267.3 | 4.52× faster |
| dot | 3 elements | 333.8 | 73.3 | 4.55× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,119.6 | 463.9 | 4.57× faster |
| full | 3 elements | 411.4 | 89.8 | 4.58× faster |
| dot | 1,024 elements | 696.1 | 151.8 | 4.59× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,199.4 | 478.8 | 4.59× faster |
| around | 1,024 elements | 912.8 | 197.5 | 4.62× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 23,445.1 | 5,067.0 | 4.63× faster |
| broadcast to | 3 elements | 1,623.4 | 350.4 | 4.63× faster |
| array split | 3 elements | 3,612.6 | 779.7 | 4.63× faster |
| inner | 3 elements | 431.8 | 93.0 | 4.64× faster |
| round | 1,024 elements | 839.0 | 180.6 | 4.65× faster |
| array split | 1,024 elements | 4,210.6 | 904.3 | 4.66× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,044.7 | 438.9 | 4.66× faster |
| squared length | 1,024 elements | 708.6 | 152.1 | 4.66× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,127.2 | 239.4 | 4.71× faster |
| integer positive | 1,024 elements, int64 | 826.0 | 175.0 | 4.72× faster |
| isposinf | 1,024 elements | 1,388.6 | 293.8 | 4.73× faster |
| interp.unordered | 3 elements | 469.1 | 99.0 | 4.74× faster |
| Output reuse: all | 8 × 3, float64 | 1,178.1 | 247.5 | 4.76× faster |
| broadcast to | 1,024 elements | 1,641.3 | 343.4 | 4.78× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,534.4 | 529.6 | 4.79× faster |
| interp | 3 elements | 468.1 | 97.5 | 4.80× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,905.7 | 396.0 | 4.81× faster |
| zeros like: dtype=int | 8 elements | 817.9 | 169.6 | 4.82× faster |
| Output reuse: amin | 8 × 3, float64 | 1,217.7 | 252.4 | 4.82× faster |
| Array method: mean | 1,024 elements | 1,546.1 | 319.9 | 4.83× faster |
| array | 1,024 elements | 17,991.6 | 3,720.0 | 4.84× faster |
| Output reuse: isneginf | 8 × 3, float64 | 767.2 | 158.4 | 4.84× faster |
| split | 1,024 elements | 4,755.5 | 981.7 | 4.84× faster |
| operator.matmul | 1,024 elements | 734.5 | 150.4 | 4.88× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,287.0 | 262.3 | 4.91× faster |
| meshgrid | two 3-element vectors | 6,916.0 | 1,405.3 | 4.92× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 2,847.8 | 578.5 | 4.92× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,682.6 | 950.4 | 4.93× faster |
| 3D vector dot product | pre-existing rows | 331.7 | 67.3 | 4.93× faster |
| argwhere | 1,024 elements | 3,240.5 | 650.4 | 4.98× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,649.0 | 1,330.0 | 5.00× faster |
| zeros like: dtype=float | 512 elements | 972.5 | 194.5 | 5.00× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,224.4 | 438.9 | 5.07× faster |
| split | 3 elements | 3,991.7 | 787.1 | 5.07× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,751.0 | 1,329.0 | 5.08× faster |
| unique: return index, return counts, return inverse | 512 elements | 14,458.0 | 2,822.9 | 5.12× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,353.9 | 458.9 | 5.13× faster |
| std | 1,024 elements | 5,577.3 | 1,083.9 | 5.15× faster |
| vector norm: ord=1, axis=0 | 8 elements | 927.6 | 179.6 | 5.16× faster |
| amin | 1,024 elements | 1,014.4 | 196.3 | 5.17× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,662.8 | 900.9 | 5.18× faster |
| Output reuse: nanmin | 512 × 3, float64 | 7,642.7 | 1,475.1 | 5.18× faster |
| repeat | 3 elements | 577.7 | 111.2 | 5.20× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,029.5 | 198.0 | 5.20× faster |
| inner | 1,024 elements | 804.4 | 152.2 | 5.29× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,177.6 | 970.2 | 5.34× faster |
| unique with inverse indices | 512 elements, float64, reversed | 10,941.0 | 2,045.0 | 5.35× faster |
| Output reuse: nansum | 512 × 3, float64 | 5,910.2 | 1,098.9 | 5.38× faster |
| amax | 1,024 elements | 1,027.7 | 191.0 | 5.38× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,039.4 | 193.0 | 5.39× faster |
| Output reuse: any | 8 × 3, float64 | 1,173.1 | 217.8 | 5.39× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,603.4 | 851.4 | 5.41× faster |
| squared length | 3 elements | 373.3 | 68.4 | 5.46× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,395.7 | 435.5 | 5.50× faster |
| hstack | 3 elements | 880.6 | 160.0 | 5.50× faster |
| sum | 1,024 elements | 1,105.3 | 200.0 | 5.53× faster |
| ones | 3 elements | 523.5 | 94.6 | 5.53× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,365.0 | 1,330.0 | 5.54× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,291.0 | 1,126.0 | 5.59× faster |
| Output reuse: isposinf | 8 × 3, float64 | 940.5 | 168.3 | 5.59× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 10,889.5 | 1,943.0 | 5.60× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,468.6 | 438.9 | 5.62× faster |
| cumprod | 1,024 elements | 6,349.1 | 1,128.2 | 5.63× faster |
| Array method: mean | 3 elements | 1,394.3 | 247.2 | 5.64× faster |
| Arguments: index memoryview | 8 × 3, float64 | 950.4 | 168.3 | 5.65× faster |
| linalg.det | 32 × 32 | 5,706.4 | 1,004.3 | 5.68× faster |
| diagflat | 32 elements | 2,406.1 | 423.3 | 5.68× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,579.0 | 277.2 | 5.70× faster |
| determinant | 32 × 32 | 5,562.1 | 975.9 | 5.70× faster |
| 3D vector squared length | pre-existing rows | 385.3 | 67.4 | 5.72× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,339.0 | 409.0 | 5.72× faster |
| 2D vector squared length | pre-existing rows | 385.1 | 67.0 | 5.75× faster |
| Array protocol: repr | 1,024 int64 elements | 26,721.2 | 4,626.4 | 5.78× faster |
| Output reuse: prod | 8 × 3, float64 | 1,267.1 | 217.8 | 5.82× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,546.0 | 1,125.0 | 5.82× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,547.0 | 1,125.0 | 5.82× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,039.5 | 178.2 | 5.83× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,098.8 | 188.1 | 5.84× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,774.0 | 1,330.0 | 5.85× faster |
| Output reuse: amin | 512 × 3, float64 | 7,177.3 | 1,217.7 | 5.89× faster |
| argsort | 3 elements, non-monotonic | 794.9 | 134.8 | 5.90× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,354.0 | 399.0 | 5.90× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,035.5 | 1,023.0 | 5.90× faster |
| Output reuse: sum | 8 × 3, float64 | 1,346.4 | 227.7 | 5.91× faster |
| unique: return index | 8 elements | 2,428.8 | 408.9 | 5.94× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,127.1 | 189.5 | 5.95× faster |
| linspace: dtype=float64 | 8 samples | 2,802.9 | 458.9 | 6.11× faster |
| argmin | 3 elements | 741.5 | 121.1 | 6.12× faster |
| argmax | 3 elements | 751.9 | 122.6 | 6.13× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,598.0 | 1,074.0 | 6.14× faster |
| ravel multi index | 1,024 elements | 3,730.8 | 606.9 | 6.15× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,342.0 | 1,023.0 | 6.20× faster |
| Arguments: unique options | 512 elements | 15,245.7 | 2,455.1 | 6.21× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 9,605.5 | 1,546.1 | 6.21× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,142.7 | 1,148.4 | 6.22× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 9,401.0 | 1,506.2 | 6.24× faster |
| Array protocol: contains | 1,024 int64 elements | 1,112.2 | 173.1 | 6.43× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 9,585.5 | 1,486.2 | 6.45× faster |
| isclose | 1,024 elements | 9,836.6 | 1,517.7 | 6.48× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,313.0 | 1,125.0 | 6.50× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,649.0 | 1,022.5 | 6.50× faster |
| searchsorted | 3 elements | 602.0 | 92.3 | 6.52× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,365.0 | 1,125.0 | 6.55× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,035.0 | 921.0 | 6.55× faster |
| argmin | 1,024 elements | 1,032.8 | 156.8 | 6.59× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,751.5 | 1,023.0 | 6.60× faster |
| random.uniform | 3 elements | 936.2 | 141.3 | 6.63× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,648.3 | 247.5 | 6.66× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,717.5 | 257.4 | 6.67× faster |
| linspace: dtype=int64 | 8 samples | 3,157.0 | 468.8 | 6.73× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,400.8 | 207.9 | 6.74× faster |
| linspace: dtype=bool | 8 samples | 2,758.0 | 408.9 | 6.74× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,806.6 | 267.3 | 6.76× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,237.5 | 920.5 | 6.78× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,575.0 | 818.0 | 6.82× faster |
| diagflat | 3 elements | 2,118.7 | 310.7 | 6.82× faster |
| around | 3 elements | 712.3 | 104.0 | 6.85× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 12,976.8 | 1,885.2 | 6.88× faster |
| linspace: endpoint=False | 8 samples | 2,144.5 | 309.2 | 6.94× faster |
| round | 3 elements | 637.2 | 91.6 | 6.96× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,444.0 | 921.0 | 7.00× faster |
| zeros like | 3 elements | 653.3 | 93.3 | 7.00× faster |
| linspace: array endpoints, axis=1 | 512 samples | 11,500.6 | 1,635.8 | 7.03× faster |
| linspace | 1,024 elements | 2,985.7 | 423.1 | 7.06× faster |
| outer | 3 elements | 1,079.5 | 151.9 | 7.11× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,828.0 | 818.0 | 7.12× faster |
| any | 3 elements | 1,118.2 | 155.8 | 7.18× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,879.0 | 818.0 | 7.19× faster |
| interp.unordered | 1,024 elements | 35,746.3 | 4,943.6 | 7.23× faster |
| isneginf | 3 elements | 808.5 | 111.7 | 7.24× faster |
| tile | 1,024 elements | 1,903.3 | 262.5 | 7.25× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,932.0 | 818.0 | 7.25× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,933.0 | 818.0 | 7.25× faster |
| ptp | 3 elements | 1,167.3 | 160.3 | 7.28× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,799.5 | 920.0 | 7.39× faster |
| zeros like | 1,024 elements | 886.7 | 119.2 | 7.44× faster |
| linspace: retstep=True | 8 samples | 2,633.3 | 349.1 | 7.54× faster |
| cumprod | 3 elements | 905.1 | 118.6 | 7.63× faster |
| nansum | 1,024 elements, finite/NaN | 4,101.9 | 537.0 | 7.64× faster |
| Output reuse: any | 512 × 3, float64 | 4,162.8 | 539.5 | 7.72× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,569.0 | 972.0 | 7.79× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,441.5 | 818.0 | 7.87× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,658.2 | 207.9 | 7.98× faster |
| Arguments: interp period | 8 elements | 5,657.7 | 702.9 | 8.05× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,593.8 | 198.0 | 8.05× faster |
| allclose | 1,024 elements | 11,188.0 | 1,389.6 | 8.05× faster |
| squared distance | 3 elements | 570.9 | 70.8 | 8.06× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,471.3 | 179.6 | 8.19× faster |
| any | 1,024 elements | 1,290.9 | 156.8 | 8.23× faster |
| 3D vector squared distance | pre-existing rows | 583.8 | 70.9 | 8.23× faster |
| 2D vector squared distance | pre-existing rows | 591.1 | 71.7 | 8.24× faster |
| amax | 3 elements | 879.4 | 106.6 | 8.25× faster |
| Output reuse: all | 512 × 3, float64 | 4,276.7 | 514.8 | 8.31× faster |
| amin | 3 elements | 891.6 | 106.3 | 8.39× faster |
| indices | 2 × 2 | 1,551.0 | 184.6 | 8.40× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,190.6 | 2,977.4 | 8.46× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 24,831.4 | 2,932.5 | 8.47× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,120.7 | 2,962.4 | 8.48× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,613.6 | 306.9 | 8.52× faster |
| sum | 3 elements | 929.4 | 108.6 | 8.56× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 25,061.0 | 2,915.0 | 8.60× faster |
| prod | 3 elements | 920.6 | 106.2 | 8.67× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,545.7 | 867.8 | 8.70× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,467.3 | 3,002.3 | 8.82× faster |
| isposinf | 3 elements | 1,012.9 | 114.6 | 8.84× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 26,626.9 | 3,002.4 | 8.87× faster |
| Output reuse: mean | 8 × 3, float64 | 2,375.9 | 267.3 | 8.89× faster |
| 3D vector distance | pre-existing rows | 1,003.0 | 112.0 | 8.96× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,487.2 | 2,952.4 | 8.97× faster |
| interp.periodic | 3 elements | 5,223.2 | 582.0 | 8.97× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,876.3 | 2,982.4 | 9.01× faster |
| cumsum | 3 elements | 989.6 | 109.7 | 9.02× faster |
| clip | 3 elements | 1,285.0 | 142.2 | 9.04× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 26,986.0 | 2,957.4 | 9.12× faster |
| fabs | 1,024 elements | 2,396.6 | 262.0 | 9.15× faster |
| linalg.norm | 3 elements | 727.8 | 78.6 | 9.26× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 14,423.0 | 1,534.0 | 9.40× faster |
| mean | 1,024 elements | 1,759.9 | 187.1 | 9.41× faster |
| roll | 1,024 elements | 4,184.3 | 438.2 | 9.55× faster |
| 2D vector distance | pre-existing rows | 992.2 | 103.5 | 9.59× faster |
| 3D vector length (norm) | pre-existing rows | 681.0 | 70.9 | 9.61× faster |
| cross | 1,024 × 3 | 15,795.5 | 1,640.7 | 9.63× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,309.1 | 239.4 | 9.65× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,314.1 | 239.4 | 9.67× faster |
| all | 3 elements | 1,082.9 | 110.6 | 9.79× faster |
| distance | 3 elements | 1,022.2 | 103.2 | 9.91× faster |
| 2D vector length (norm) | pre-existing rows | 760.5 | 75.9 | 10.02× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,940.0 | 189.5 | 10.24× faster |
| sort | 1,024 elements, non-monotonic, repeated | 15,876.4 | 1,492.3 | 10.64× faster |
| nansum | 3 elements, finite/NaN | 2,233.3 | 205.0 | 10.89× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 17,070.3 | 1,524.7 | 11.20× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,489.9 | 217.8 | 11.43× faster |
| linalg.det | 3 × 3 | 1,431.2 | 121.8 | 11.75× faster |
| determinant | 3 × 3 | 1,378.0 | 117.2 | 11.76× faster |
| linspace | 3 elements | 2,321.7 | 190.8 | 12.17× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,795.1 | 633.4 | 12.31× faster |
| unique: return counts | 8 elements | 4,558.3 | 369.1 | 12.35× faster |
| normalize | 3 elements | 1,132.3 | 91.0 | 12.44× faster |
| 3D vector normalization | pre-existing rows | 1,141.7 | 91.6 | 12.46× faster |
| mean | 3 elements | 1,623.9 | 128.0 | 12.69× faster |
| Arguments: std correction | 8 × 3, float64 | 4,751.9 | 371.2 | 12.80× faster |
| Output reuse: std | 8 × 3, float64 | 5,474.6 | 425.7 | 12.86× faster |
| linspace: array endpoints, axis=1 | 8 samples | 6,697.9 | 518.7 | 12.91× faster |
| Arguments: var dtype | 8 × 3, float64 | 4,563.8 | 351.4 | 12.99× faster |
| 2D vector normalization | pre-existing rows | 1,137.8 | 87.4 | 13.02× faster |
| random.randint | 3 elements | 2,327.0 | 178.6 | 13.03× faster |
| Output reuse: var | 8 × 3, float64 | 5,162.8 | 395.9 | 13.04× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,419.9 | 2,094.6 | 13.09× faster |
| argwhere | 3 elements | 1,487.2 | 111.6 | 13.33× faster |
| ones like | 3 elements | 1,274.0 | 95.3 | 13.37× faster |
| roll | 3 elements | 3,895.9 | 286.9 | 13.58× faster |
| Arguments: var correction | 8 × 3, float64 | 4,474.7 | 326.7 | 13.70× faster |
| Arguments: unique equal nan | 8 elements | 4,821.2 | 346.5 | 13.91× faster |
| Arguments: var ddof | 8 × 3, float64 | 4,702.4 | 336.6 | 13.97× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 26,866.3 | 1,875.2 | 14.33× faster |
| mean method: out | 512 × 4 × 3, float64 | 26,906.2 | 1,855.2 | 14.50× faster |
| nanmax | 3 elements, finite/NaN | 1,641.1 | 110.4 | 14.87× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,152.9 | 346.5 | 14.87× faster |
| nanmin | 3 elements, finite/NaN | 1,627.1 | 107.9 | 15.08× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,130.6 | 1,795.4 | 15.11× faster |
| tile | 3 elements | 1,729.1 | 112.2 | 15.41× faster |
| Arguments: unique options | 8 elements | 8,201.9 | 519.7 | 15.78× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,051.0 | 1,381.5 | 18.13× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,305.3 | 1,386.4 | 18.25× faster |
| sum function: out | 512 × 4 × 3, float64 | 25,873.8 | 1,356.6 | 19.07× faster |
| Output reuse: ptp | 512 × 3, float64 | 13,701.3 | 717.7 | 19.09× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 25,754.2 | 1,346.6 | 19.13× faster |
| Arguments: std dtype | 8 × 3, float64 | 6,098.2 | 316.8 | 19.25× faster |
| Arguments: argsort descending | 8 × 3, float64 | 6,251.8 | 301.9 | 20.71× faster |
| unique | 3 elements | 4,359.0 | 188.8 | 23.09× faster |
| std | 3 elements | 4,916.7 | 211.4 | 23.26× faster |
| unique: axis=0, return index | 8 × 2 | 14,298.4 | 468.8 | 30.50× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 18,537.3 | 603.9 | 30.70× faster |
| Arguments: sort descending | 8 × 3, float64 | 9,508.7 | 297.0 | 32.02× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 20,642.2 | 618.4 | 33.38× faster |
| unique: axis=0, return counts | 8 × 2 | 16,692.3 | 478.8 | 34.86× faster |
| unique: axis=0, return counts | 512 × 2 | 130,506.4 | 3,670.6 | 35.55× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 181,260.0 | 5,029.1 | 36.04× faster |
| isclose | 3 elements | 8,277.3 | 226.8 | 36.50× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 144,341.0 | 3,910.0 | 36.92× faster |
| Array protocol: contains | 3 int64 elements | 2,694.9 | 65.9 | 40.89× faster |
| unique: axis=0, return index | 512 × 2 | 136,216.8 | 3,321.5 | 41.01× faster |
| allclose | 3 elements | 9,104.1 | 127.1 | 71.63× faster |
| cross | 3 elements | 10,228.1 | 92.2 | 110.93× faster |
| 3D vector cross product | pre-existing rows | 10,454.7 | 92.4 | 113.15× faster |
| Array protocol: repr | 3 int64 elements | 12,409.3 | 101.9 | 121.78× faster |
| coplanar | 4 points | 12,561.0 | 45.3 | 277.28× faster |
| coplanar | 1,024 points | 727,895.0 | 938.1 | 775.92× faster |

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

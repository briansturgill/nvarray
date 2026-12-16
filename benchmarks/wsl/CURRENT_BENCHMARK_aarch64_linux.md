# nvarray full benchmark (aarch64, linux)

**2026-12-15 17:10 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1988/1997**
Median nvarray vs NumPy: **2.09× faster** · Average nvarray vs NumPy: **3.71× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| 2D negative-stride slice assignment **NumPy wins** | 8 × 12, float64, contiguous | 692.0 | 790.0 | 1.14× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 57.9 | 59.9 | 1.03× slower |
| asarray **NumPy wins** | 3 elements | 57.9 | 59.4 | 1.03× slower |
| asarray **NumPy wins** | 1,024 elements | 57.9 | 58.9 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 58.9 | 59.9 | 1.02× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 51.8 | 52.1 | 1.01× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 51.8 | 52.0 | 1.00× slower |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,085.0 | 1,085.0 | same speed |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 888.0 | 888.0 | same speed |
| Output reuse: sqrt | 512 × 3, float64 | 708.8 | 698.9 | 1.01× faster |
| Arguments: asarray copy | 512 × 3, float64 | 169.7 | 164.8 | 1.03× faster |
| Array method: tobytes | 1,024 elements | 200.3 | 194.3 | 1.03× faster |
| Array method: tolist | 3 elements | 124.7 | 120.9 | 1.03× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,761.0 | 2,663.0 | 1.04× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 83,658.6 | 79,660.5 | 1.05× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 888.0 | 838.5 | 1.06× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 70,257.2 | 66,334.6 | 1.06× faster |
| Array method: tolist | 1,024 elements | 15,949.4 | 15,036.8 | 1.06× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 840.0 | 790.5 | 1.06× faster |
| Arguments: array copy | 8 × 3, float64 | 149.8 | 139.8 | 1.07× faster |
| Arguments: asarray copy | 8 × 3, float64 | 149.8 | 139.8 | 1.07× faster |
| Arguments: array copy | 512 × 3, float64 | 149.8 | 139.8 | 1.07× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,282.0 | 1,184.0 | 1.08× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,133.2 | 1,043.3 | 1.09× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,470.0 | 2,273.0 | 1.09× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,183.0 | 1,085.0 | 1.09× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,183.5 | 1,085.0 | 1.09× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,184.0 | 1,084.0 | 1.09× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,023.2 | 935.1 | 1.09× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,085.0 | 987.0 | 1.10× faster |
| Array method: tobytes | 3 elements | 92.8 | 84.4 | 1.10× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,085.0 | 986.5 | 1.10× faster |
| in-place power | 1,024 elements | 1,098.0 | 998.0 | 1.10× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,085.0 | 986.0 | 1.10× faster |
| interp | 1,024 elements | 2,951.3 | 2,679.7 | 1.10× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,057.0 | 2,761.0 | 1.11× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 986.0 | 888.0 | 1.11× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 986.0 | 888.0 | 1.11× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 986.0 | 887.5 | 1.11× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,959.0 | 2,663.0 | 1.11× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 69,122.6 | 61,564.0 | 1.12× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,663.0 | 2,367.0 | 1.13× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,663.0 | 2,367.0 | 1.13× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 889.0 | 790.0 | 1.13× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 889.0 | 790.0 | 1.13× faster |
| Arguments: fromiter count | 512 Python integers | 6,309.8 | 5,586.0 | 1.13× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 57,968.5 | 51,146.0 | 1.13× faster |
| Array protocol: reversed | 3 int64 elements | 269.8 | 236.7 | 1.14× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 790.0 | 692.0 | 1.14× faster |
| in-place power | 3 elements | 798.0 | 699.0 | 1.14× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 790.5 | 692.0 | 1.14× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,085.0 | 937.0 | 1.16× faster |
| Array method: transpose | 1,024 elements | 186.3 | 159.8 | 1.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,381.0 | 1,183.0 | 1.17× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,663.0 | 2,268.0 | 1.17× faster |
| Array method: transpose | 3 elements | 191.8 | 162.8 | 1.18× faster |
| integer divmod | 1,024 elements, int64 | 1,844.2 | 1,564.6 | 1.18× faster |
| Arguments: astype copy | 8 × 3, float64 | 164.8 | 139.8 | 1.18× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,282.0 | 1,085.0 | 1.18× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,282.0 | 1,085.0 | 1.18× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,282.0 | 1,085.0 | 1.18× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,282.0 | 1,085.0 | 1.18× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,156.0 | 2,663.0 | 1.19× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,156.0 | 2,663.0 | 1.19× faster |
| Arguments: astype copy | 512 × 3, float64 | 189.7 | 159.7 | 1.19× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 939.0 | 790.5 | 1.19× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,183.5 | 987.0 | 1.20× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,185.0 | 988.0 | 1.20× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,183.0 | 986.0 | 1.20× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,183.0 | 986.0 | 1.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,186.0 | 988.0 | 1.20× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,184.0 | 986.0 | 1.20× faster |
| Array method: tolist.rows | 3 × 3 float64 | 201.2 | 167.3 | 1.20× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,272.5 | 1,877.0 | 1.21× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,085.0 | 888.0 | 1.22× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,085.0 | 888.0 | 1.22× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,085.0 | 888.0 | 1.22× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,085.0 | 888.0 | 1.22× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,085.0 | 887.5 | 1.22× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,085.0 | 887.5 | 1.22× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 127.8 | 104.4 | 1.22× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,265.7 | 1,030.3 | 1.23× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,581.0 | 1,284.0 | 1.23× faster |
| Array method: reshape | 1,024 elements | 158.3 | 128.5 | 1.23× faster |
| Array method: prod | 1,024 elements | 1,413.2 | 1,144.1 | 1.24× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,075.0 | 1,679.0 | 1.24× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,282.0 | 1,035.5 | 1.24× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 878.6 | 708.8 | 1.24× faster |
| Output reuse: degrees | 8 × 3, float64 | 309.5 | 249.6 | 1.24× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 9,863.0 | 7,939.5 | 1.24× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,481.5 | 1,185.5 | 1.25× faster |
| in-place floor divide | 3 elements | 998.5 | 799.0 | 1.25× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 986.0 | 788.9 | 1.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 986.5 | 789.0 | 1.25× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,235.5 | 988.0 | 1.25× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 988.0 | 790.0 | 1.25× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 988.0 | 790.0 | 1.25× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,480.0 | 1,183.0 | 1.25× faster |
| zeros | 1,024 elements | 181.3 | 144.9 | 1.25× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 818.7 | 648.9 | 1.26× faster |
| Array method: ravel | 1,024 elements | 107.5 | 84.7 | 1.27× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,644.0 | 3,656.0 | 1.27× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,644.0 | 3,655.0 | 1.27× faster |
| Array method: ravel | 3 elements | 108.0 | 84.9 | 1.27× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,383.0 | 1,087.0 | 1.27× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,381.0 | 1,085.0 | 1.27× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,381.0 | 1,085.0 | 1.27× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,381.0 | 1,085.0 | 1.27× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,381.0 | 1,085.0 | 1.27× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,381.0 | 1,085.0 | 1.27× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,381.0 | 1,085.0 | 1.27× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,381.0 | 1,084.5 | 1.27× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,383.0 | 1,086.0 | 1.27× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,134.0 | 888.0 | 1.28× faster |
| isinf | 1,024 elements | 310.6 | 242.7 | 1.28× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,162.0 | 2,470.0 | 1.28× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 8,975.0 | 7,002.0 | 1.28× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 889.0 | 691.5 | 1.29× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 890.0 | 692.0 | 1.29× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 889.0 | 691.0 | 1.29× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 9,666.0 | 7,495.5 | 1.29× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,057.0 | 2,367.0 | 1.29× faster |
| in-place mod | 1,024 elements | 2,196.0 | 1,697.0 | 1.29× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,282.5 | 987.0 | 1.30× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,284.0 | 988.0 | 1.30× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,284.0 | 988.0 | 1.30× faster |
| Output reuse: signbit | 512 × 3, float64 | 389.4 | 299.6 | 1.30× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,283.0 | 987.0 | 1.30× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,284.5 | 988.0 | 1.30× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,282.0 | 986.0 | 1.30× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,282.0 | 986.0 | 1.30× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,282.0 | 986.0 | 1.30× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,282.0 | 986.0 | 1.30× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,282.0 | 986.0 | 1.30× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,282.0 | 986.0 | 1.30× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,282.0 | 986.0 | 1.30× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,282.0 | 986.0 | 1.30× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,282.0 | 986.0 | 1.30× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,282.0 | 986.0 | 1.30× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,282.0 | 986.0 | 1.30× faster |
| Output reuse: abs | 512 × 3, float64 | 429.3 | 329.5 | 1.30× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,353.0 | 2,565.0 | 1.31× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 718.8 | 549.1 | 1.31× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,137.5 | 861.2 | 1.32× faster |
| minimum | 1,024 elements | 450.3 | 339.6 | 1.33× faster |
| Output reuse: round | 512 × 3, float64 | 828.7 | 624.0 | 1.33× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,185.0 | 889.5 | 1.33× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,186.0 | 890.0 | 1.33× faster |
| in-place bitwise xor | 1,024 elements | 1,198.0 | 899.0 | 1.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,183.0 | 887.5 | 1.33× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,183.0 | 887.5 | 1.33× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,185.0 | 889.0 | 1.33× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,347.0 | 3,261.0 | 1.33× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,156.0 | 2,367.0 | 1.33× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,340.0 | 3,255.0 | 1.33× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,156.0 | 2,367.0 | 1.33× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,184.0 | 888.0 | 1.33× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,184.0 | 888.0 | 1.33× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,184.0 | 888.0 | 1.33× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,367.0 | 1,775.0 | 1.33× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,383.5 | 1,037.0 | 1.33× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,184.0 | 887.0 | 1.33× faster |
| nvarray | 3 elements | 124.7 | 93.3 | 1.34× faster |
| maximum | 1,024 elements | 449.5 | 336.0 | 1.34× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 12,537.6 | 9,371.0 | 1.34× faster |
| float64 | scalar 3 | 110.3 | 82.4 | 1.34× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 619.0 | 459.3 | 1.35× faster |
| integer remainder | 1,024 elements, int64 | 1,411.4 | 1,046.1 | 1.35× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,331.5 | 986.0 | 1.35× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,332.0 | 986.0 | 1.35× faster |
| multiply | 1,024 elements | 448.6 | 331.6 | 1.35× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,269.0 | 1,677.0 | 1.35× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,272.5 | 1,679.0 | 1.35× faster |
| in-place mod | 3 elements | 948.5 | 699.0 | 1.36× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,550.0 | 2,614.0 | 1.36× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 12,755.0 | 9,366.1 | 1.36× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,479.0 | 1,085.0 | 1.36× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,282.0 | 937.0 | 1.37× faster |
| divide | 1,024 elements | 478.2 | 349.4 | 1.37× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 1,086.0 | 790.5 | 1.37× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,085.0 | 789.5 | 1.37× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,254.0 | 2,367.5 | 1.37× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 1,087.0 | 790.5 | 1.38× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,085.0 | 789.0 | 1.38× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,085.0 | 789.0 | 1.38× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 1,085.0 | 789.0 | 1.38× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 1,085.0 | 789.0 | 1.38× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 1,086.5 | 790.0 | 1.38× faster |
| operator.divmod | 1,024 elements | 1,839.5 | 1,337.3 | 1.38× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,087.0 | 790.0 | 1.38× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 1,087.0 | 790.0 | 1.38× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 12,646.3 | 9,188.3 | 1.38× faster |
| atleast 1d | 1,024 elements | 174.7 | 126.8 | 1.38× faster |
| zeros | 3 elements | 124.7 | 90.3 | 1.38× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,554.2 | 2,570.8 | 1.38× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,318.0 | 1,676.0 | 1.38× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 359.4 | 259.6 | 1.38× faster |
| Output reuse: arcsin | 8 × 3, float64 | 359.4 | 259.6 | 1.38× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,248.5 | 3,063.0 | 1.39× faster |
| atleast 1d | 3 elements | 175.2 | 126.3 | 1.39× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 429.4 | 309.5 | 1.39× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,232.5 | 888.0 | 1.39× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,233.0 | 888.0 | 1.39× faster |
| hypot | 1,024 elements | 4,227.8 | 3,044.1 | 1.39× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,233.0 | 887.0 | 1.39× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,162.0 | 2,272.0 | 1.39× faster |
| Output reuse: negative | 512 × 3, float64 | 459.3 | 329.5 | 1.39× faster |
| empty | 1,024 elements | 146.7 | 105.1 | 1.40× faster |
| arange | 1,024 elements | 561.5 | 402.0 | 1.40× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,380.0 | 986.5 | 1.40× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,381.0 | 987.0 | 1.40× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,381.0 | 987.0 | 1.40× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,074.0 | 1,482.0 | 1.40× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,380.0 | 986.0 | 1.40× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,383.0 | 988.0 | 1.40× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,383.0 | 988.0 | 1.40× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,383.0 | 988.0 | 1.40× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,383.0 | 988.0 | 1.40× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,383.0 | 988.0 | 1.40× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,383.0 | 988.0 | 1.40× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,383.0 | 988.0 | 1.40× faster |
| random.seed | seed value | 1,134.6 | 810.5 | 1.40× faster |
| Arguments: bincount weights | 8 elements | 349.5 | 249.6 | 1.40× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,381.0 | 986.0 | 1.40× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,381.0 | 986.0 | 1.40× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,381.0 | 986.0 | 1.40× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,381.0 | 986.0 | 1.40× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,381.0 | 986.0 | 1.40× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,381.0 | 986.0 | 1.40× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,381.0 | 986.0 | 1.40× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,165.8 | 829.9 | 1.40× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,223.0 | 1,581.0 | 1.41× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 9,172.0 | 6,510.0 | 1.41× faster |
| count nonzero | 1,024 elements | 434.9 | 308.6 | 1.41× faster |
| Output reuse: log2 | 8 × 3, float64 | 359.4 | 254.6 | 1.41× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,371.0 | 1,679.0 | 1.41× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,447.9 | 5,261.4 | 1.42× faster |
| where(condition): 1d | 8 elements | 335.9 | 237.2 | 1.42× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,359.0 | 2,372.0 | 1.42× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,677.0 | 1,184.0 | 1.42× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,030.0 | 3,550.0 | 1.42× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,501.0 | 2,465.5 | 1.42× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,331.5 | 937.0 | 1.42× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 7,989.0 | 5,622.0 | 1.42× faster |
| empty | 3 elements | 121.3 | 85.3 | 1.42× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,162.0 | 2,223.0 | 1.42× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,649.5 | 2,564.0 | 1.42× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,635.5 | 3,254.0 | 1.42× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 988.0 | 692.0 | 1.43× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 988.0 | 692.0 | 1.43× faster |
| Output reuse: radians | 8 × 3, float64 | 299.5 | 209.7 | 1.43× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,479.0 | 1,035.5 | 1.43× faster |
| Output reuse: sign | 512 × 3, float64 | 998.4 | 698.8 | 1.43× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 988.0 | 691.5 | 1.43× faster |
| Array method: reshape | 3 elements | 158.2 | 110.6 | 1.43× faster |
| sign | 1,024 elements | 669.6 | 467.5 | 1.43× faster |
| Output reuse: trunc | 512 × 3, float64 | 429.3 | 299.5 | 1.43× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,261.0 | 2,273.0 | 1.43× faster |
| concatenate | 3 elements | 335.5 | 233.7 | 1.44× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,273.0 | 1,581.0 | 1.44× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,136.0 | 790.0 | 1.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,775.0 | 1,233.0 | 1.44× faster |
| fromiter | 1,024 elements | 13,074.3 | 9,081.7 | 1.44× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,024.5 | 6,263.0 | 1.44× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,698.0 | 2,564.0 | 1.44× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,282.0 | 888.0 | 1.44× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,282.0 | 888.0 | 1.44× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,282.0 | 888.0 | 1.44× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,282.0 | 888.0 | 1.44× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,282.0 | 888.0 | 1.44× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,282.0 | 888.0 | 1.44× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,282.0 | 888.0 | 1.44× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,282.5 | 888.0 | 1.44× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,282.5 | 888.0 | 1.44× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,282.5 | 888.0 | 1.44× faster |
| Arguments: transpose axes | 8 × 3, float64 | 389.4 | 269.6 | 1.44× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,853.0 | 2,667.5 | 1.44× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,282.0 | 887.5 | 1.44× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,282.0 | 887.5 | 1.44× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,847.0 | 2,663.0 | 1.44× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,282.0 | 887.0 | 1.45× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,282.0 | 887.0 | 1.45× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,285.0 | 889.0 | 1.45× faster |
| integer mod | 1,024 elements, int64 | 1,543.9 | 1,067.2 | 1.45× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 13,561.0 | 9,370.0 | 1.45× faster |
| Output reuse: ceil | 8 × 3, float64 | 289.6 | 199.6 | 1.45× faster |
| concatenate | 1,024 elements | 595.2 | 409.4 | 1.45× faster |
| sqrt | 1,024 elements | 522.6 | 359.0 | 1.46× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 8,186.0 | 5,622.0 | 1.46× faster |
| true divide | 1,024 elements | 448.5 | 308.0 | 1.46× faster |
| divmod | 1,024 elements | 5,183.1 | 3,558.9 | 1.46× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,030.0 | 3,452.0 | 1.46× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,452.0 | 2,367.0 | 1.46× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,331.2 | 1,597.4 | 1.46× faster |
| nvarray | 1,024 elements | 187.3 | 128.2 | 1.46× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,747.5 | 2,565.0 | 1.46× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,038.3 | 708.8 | 1.46× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,086.5 | 741.0 | 1.47× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,174.0 | 1,482.0 | 1.47× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,466.0 | 1,676.5 | 1.47× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,233.0 | 838.0 | 1.47× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,853.5 | 2,618.0 | 1.47× faster |
| unique | 1,024 elements | 7,465.1 | 5,071.2 | 1.47× faster |
| integer greater | 1,024 elements, int64 | 397.5 | 269.8 | 1.47× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,766.0 | 1,877.0 | 1.47× faster |
| sqrt out | 8 elements | 276.6 | 187.7 | 1.47× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,657.5 | 1,801.6 | 1.48× faster |
| degrees | 3 elements | 198.5 | 134.4 | 1.48× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,613.8 | 1,092.6 | 1.48× faster |
| add | 1,024 elements | 427.9 | 289.3 | 1.48× faster |
| integer equal | 1,024 elements, int64 | 367.3 | 248.3 | 1.48× faster |
| Arguments: empty like shape | 8 × 3, float64 | 369.4 | 249.6 | 1.48× faster |
| subtract | 1,024 elements | 427.6 | 288.8 | 1.48× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 828.7 | 559.1 | 1.48× faster |
| Arguments: transpose axes | 512 × 3, float64 | 459.2 | 309.5 | 1.48× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 728.8 | 489.2 | 1.49× faster |
| flip | 1,024 elements | 341.5 | 229.2 | 1.49× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 8,235.0 | 5,523.0 | 1.49× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,515.9 | 1,687.3 | 1.49× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,183.0 | 789.5 | 1.50× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,037.0 | 692.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,185.0 | 790.5 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 889.0 | 593.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 889.0 | 593.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 889.0 | 593.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,183.0 | 789.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,186.0 | 791.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,186.0 | 791.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,186.0 | 791.0 | 1.50× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,331.5 | 888.0 | 1.50× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,367.0 | 1,578.5 | 1.50× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,778.5 | 1,186.0 | 1.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,479.5 | 986.5 | 1.50× faster |
| Output reuse: sign | 8 × 3, float64 | 299.5 | 199.7 | 1.50× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,550.0 | 2,367.0 | 1.50× faster |
| Output reuse: subtract | 512 × 3, float64 | 688.8 | 459.2 | 1.50× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,479.0 | 986.0 | 1.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,479.0 | 986.0 | 1.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,183.5 | 789.0 | 1.50× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,479.0 | 986.0 | 1.50× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,479.0 | 986.0 | 1.50× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,482.0 | 988.0 | 1.50× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,964.0 | 1,976.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,482.0 | 988.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,185.0 | 790.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,372.0 | 1,581.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,075.0 | 1,383.0 | 1.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,185.5 | 790.0 | 1.50× faster |
| in-place bitwise xor | 3 elements | 899.0 | 599.0 | 1.50× faster |
| in-place right shift | 3 elements | 899.0 | 599.0 | 1.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,186.0 | 790.0 | 1.50× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,186.0 | 790.0 | 1.50× faster |
| Output reuse: arctan | 512 × 3, float64 | 4,991.9 | 3,314.6 | 1.51× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 708.9 | 469.3 | 1.51× faster |
| Output reuse: isnan | 512 × 3, float64 | 499.2 | 329.5 | 1.52× faster |
| Output reuse: floor | 512 × 3, float64 | 439.3 | 289.5 | 1.52× faster |
| operator.floordiv | 1,024 elements | 1,143.3 | 753.3 | 1.52× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,661.2 | 3,729.6 | 1.52× faster |
| Output reuse: remainder | 512 × 3, float64 | 6,813.9 | 4,487.7 | 1.52× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,600.0 | 2,367.0 | 1.52× faster |
| Output reuse: arctan | 8 × 3, float64 | 349.4 | 229.6 | 1.52× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,264.6 | 829.9 | 1.52× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,860.0 | 1,874.0 | 1.53× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,865.0 | 1,877.0 | 1.53× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,148.4 | 4,682.4 | 1.53× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,564.5 | 1,677.0 | 1.53× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,282.0 | 838.0 | 1.53× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,282.0 | 838.0 | 1.53× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,282.0 | 838.0 | 1.53× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,698.5 | 2,416.0 | 1.53× faster |
| Output reuse: isinf | 512 × 3, float64 | 489.2 | 319.5 | 1.53× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,421.0 | 1,581.0 | 1.53× faster |
| Arguments: take clip | 512 × 3, float64 | 1,926.9 | 1,257.9 | 1.53× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,272.5 | 1,482.0 | 1.53× faster |
| fmax | 1,024 elements | 414.4 | 270.1 | 1.53× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,124.0 | 1,384.0 | 1.53× faster |
| rad2deg | 3 elements | 200.4 | 130.5 | 1.54× faster |
| Output reuse: isfinite | 512 × 3, float64 | 429.3 | 279.5 | 1.54× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,972.5 | 1,282.0 | 1.54× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,720.4 | 3,714.9 | 1.54× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,271.0 | 6,016.5 | 1.54× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,271.0 | 6,016.0 | 1.54× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,649.0 | 2,367.0 | 1.54× faster |
| Output reuse: logical not | 8 × 3, float64 | 369.4 | 239.6 | 1.54× faster |
| arctan | 1,024 elements | 3,298.3 | 2,139.0 | 1.54× faster |
| integer floor divide | 1,024 elements, int64 | 1,119.9 | 726.1 | 1.54× faster |
| where(condition): 2d | 8 × 2 | 503.9 | 326.0 | 1.55× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 3,057.0 | 1,973.0 | 1.55× faster |
| Array method: copy | 3 elements | 163.1 | 105.1 | 1.55× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,457.3 | 938.6 | 1.55× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,383.0 | 890.0 | 1.55× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,383.0 | 890.0 | 1.55× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,380.0 | 888.0 | 1.55× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,380.5 | 888.0 | 1.55× faster |
| in-place bitwise and | 1,024 elements | 1,398.0 | 899.0 | 1.56× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,381.0 | 888.0 | 1.56× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,381.0 | 888.0 | 1.56× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,381.0 | 888.0 | 1.56× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,381.0 | 888.0 | 1.56× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,381.0 | 888.0 | 1.56× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,381.0 | 888.0 | 1.56× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,381.0 | 888.0 | 1.56× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,381.0 | 888.0 | 1.56× faster |
| Arguments: bincount weights | 512 elements | 978.4 | 629.0 | 1.56× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 9,665.0 | 6,213.0 | 1.56× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,383.0 | 889.0 | 1.56× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,383.0 | 889.0 | 1.56× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,383.0 | 889.0 | 1.56× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,383.0 | 889.0 | 1.56× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,383.0 | 889.0 | 1.56× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,383.0 | 889.0 | 1.56× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,383.0 | 889.0 | 1.56× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,383.0 | 888.9 | 1.56× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,381.0 | 887.5 | 1.56× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,762.0 | 1,775.0 | 1.56× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,384.0 | 889.0 | 1.56× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,384.0 | 889.0 | 1.56× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,381.0 | 887.0 | 1.56× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,381.0 | 887.0 | 1.56× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,381.0 | 887.0 | 1.56× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,381.0 | 887.0 | 1.56× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,369.5 | 6,016.0 | 1.56× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,618.0 | 1,680.0 | 1.56× faster |
| Array method: flatten | 3 elements | 165.7 | 106.3 | 1.56× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,614.0 | 1,676.5 | 1.56× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,853.0 | 2,470.0 | 1.56× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 11,391.5 | 7,298.0 | 1.56× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,156.0 | 2,021.5 | 1.56× faster |
| Output reuse: concatenate | 8 × 3, float64 | 499.2 | 319.5 | 1.56× faster |
| integer greater equal | 1,024 elements, int64 | 423.6 | 271.1 | 1.56× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,863.0 | 6,312.0 | 1.56× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,466.0 | 1,578.0 | 1.56× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,235.5 | 790.0 | 1.56× faster |
| deg2rad | 3 elements | 207.9 | 132.9 | 1.56× faster |
| Output reuse: ceil | 512 × 3, float64 | 509.2 | 324.4 | 1.57× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,229.5 | 7,791.0 | 1.57× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,085.0 | 691.0 | 1.57× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,087.0 | 692.0 | 1.57× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 1,087.0 | 692.0 | 1.57× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,087.0 | 692.0 | 1.57× faster |
| isnan | 1,024 elements | 320.0 | 203.7 | 1.57× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,085.0 | 690.5 | 1.57× faster |
| random.rand | 1,024 elements | 3,624.0 | 2,304.6 | 1.57× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,616.0 | 6,115.0 | 1.57× faster |
| greater equal | 1,024 elements | 417.3 | 265.3 | 1.57× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,656.0 | 2,322.0 | 1.57× faster |
| multiply | 3 elements | 245.7 | 156.0 | 1.57× faster |
| equal | 1,024 elements | 413.7 | 262.6 | 1.58× faster |
| iterable | 3 elements | 111.8 | 70.9 | 1.58× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,479.0 | 937.0 | 1.58× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,959.0 | 1,874.0 | 1.58× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,959.0 | 1,874.0 | 1.58× faster |
| integer less equal | 1,024 elements, int64 | 399.3 | 252.5 | 1.58× faster |
| pow | 3 elements | 270.0 | 170.7 | 1.58× faster |
| remainder | 3 elements | 243.5 | 153.9 | 1.58× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,747.5 | 2,367.0 | 1.58× faster |
| mod | 3 elements | 260.3 | 164.4 | 1.58× faster |
| frombuffer.writable | 3 elements | 165.3 | 104.4 | 1.58× faster |
| Output reuse: log1p | 8 × 3, float64 | 379.4 | 239.6 | 1.58× faster |
| in-place left shift | 3 elements | 948.5 | 599.0 | 1.58× faster |
| floor divide | 1,024 elements | 4,758.1 | 3,004.3 | 1.58× faster |
| array | 3 elements | 215.4 | 136.0 | 1.58× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,542.7 | 2,865.4 | 1.59× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 8,137.0 | 5,129.0 | 1.59× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,663.0 | 1,677.0 | 1.59× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,663.0 | 1,677.0 | 1.59× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,663.0 | 1,677.0 | 1.59× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,663.5 | 1,677.0 | 1.59× faster |
| radians | 3 elements | 201.4 | 126.8 | 1.59× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,663.0 | 1,676.0 | 1.59× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,663.0 | 1,676.0 | 1.59× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,158.2 | 728.9 | 1.59× faster |
| ndim | 3 elements | 137.3 | 86.4 | 1.59× faster |
| less | 1,024 elements | 416.9 | 262.3 | 1.59× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 349.4 | 219.7 | 1.59× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,729.0 | 1,087.0 | 1.59× faster |
| integer operator.greater | 1,024 elements, int64 | 399.8 | 251.3 | 1.59× faster |
| subtract | 3 elements | 234.4 | 147.0 | 1.59× faster |
| less equal | 1,024 elements | 417.5 | 261.4 | 1.60× faster |
| integer less | 1,024 elements, int64 | 400.1 | 250.5 | 1.60× faster |
| mod | 1,024 elements | 4,824.3 | 3,016.0 | 1.60× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,367.5 | 1,480.0 | 1.60× faster |
| Output reuse: exp | 8 × 3, float64 | 399.3 | 249.6 | 1.60× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,371.5 | 1,482.0 | 1.60× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,581.0 | 988.0 | 1.60× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,578.0 | 986.0 | 1.60× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,186.0 | 741.0 | 1.60× faster |
| fmax | 3 elements | 240.7 | 150.3 | 1.60× faster |
| Array method: flatten | 1,024 elements | 318.0 | 198.4 | 1.60× faster |
| var | 1,024 elements | 5,236.1 | 3,263.4 | 1.60× faster |
| unique with inverse indices | 512 elements, float64, reversed | 10,602.5 | 6,608.0 | 1.60× faster |
| iterable | 1,024 elements | 114.8 | 71.4 | 1.61× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,655.0 | 2,273.0 | 1.61× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 369.4 | 229.6 | 1.61× faster |
| Output reuse: sin | 8 × 3, float64 | 369.4 | 229.6 | 1.61× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,079.0 | 3,156.0 | 1.61× faster |
| greater | 1,024 elements | 419.2 | 260.2 | 1.61× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,430.0 | 887.5 | 1.61× faster |
| var | 3 elements | 4,536.1 | 2,814.5 | 1.61× faster |
| Array method: astype | 1,024 elements | 439.3 | 272.0 | 1.62× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,783.5 | 2,959.0 | 1.62× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,754.0 | 2,321.5 | 1.62× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,353.0 | 2,071.0 | 1.62× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,123.5 | 5,622.0 | 1.62× faster |
| Array method: copy | 1,024 elements | 306.7 | 188.9 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,846.0 | 2,367.5 | 1.62× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 389.3 | 239.6 | 1.62× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,282.0 | 789.0 | 1.62× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,282.0 | 789.0 | 1.62× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,282.0 | 789.0 | 1.62× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,564.0 | 1,578.0 | 1.62× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,282.0 | 789.0 | 1.62× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,282.0 | 789.0 | 1.62× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,282.0 | 789.0 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,847.0 | 2,367.0 | 1.63× faster |
| vecdot | 1,024 elements | 718.5 | 441.9 | 1.63× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,285.0 | 790.0 | 1.63× faster |
| remainder | 1,024 elements | 4,536.2 | 2,780.4 | 1.63× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,063.0 | 1,877.0 | 1.63× faster |
| sin out | 8 elements | 306.3 | 187.7 | 1.63× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,057.0 | 1,873.0 | 1.63× faster |
| pow | 1,024 elements | 7,010.8 | 4,289.3 | 1.63× faster |
| integer multiply | 1,024 elements, int64 | 578.3 | 353.6 | 1.64× faster |
| Output reuse: log | 8 × 3, float64 | 359.4 | 219.7 | 1.64× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 10,651.5 | 6,510.0 | 1.64× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,335.0 | 3,260.0 | 1.64× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,663.0 | 1,627.0 | 1.64× faster |
| Output reuse: trunc | 8 × 3, float64 | 294.5 | 179.7 | 1.64× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,863.0 | 6,016.0 | 1.64× faster |
| Output reuse: log | 512 × 3, float64 | 5,156.7 | 3,144.9 | 1.64× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,813.9 | 4,153.3 | 1.64× faster |
| power | 1,024 elements | 6,627.1 | 4,039.0 | 1.64× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,272.0 | 1,383.5 | 1.64× faster |
| Array protocol: unpickle | 3 int64 elements | 2,446.4 | 1,486.8 | 1.65× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,761.0 | 1,677.0 | 1.65× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,383.0 | 840.0 | 1.65× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,762.0 | 1,677.0 | 1.65× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,762.0 | 1,677.0 | 1.65× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,762.0 | 1,677.0 | 1.65× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,762.0 | 1,677.0 | 1.65× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,762.0 | 1,677.0 | 1.65× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,381.0 | 838.5 | 1.65× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,383.5 | 840.0 | 1.65× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,761.0 | 1,676.0 | 1.65× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,762.0 | 1,676.0 | 1.65× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,762.0 | 1,676.0 | 1.65× faster |
| integer operator.equal | 1,024 elements, int64 | 395.9 | 240.2 | 1.65× faster |
| Output reuse: divide | 512 × 3, float64 | 748.8 | 454.2 | 1.65× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,748.0 | 2,269.0 | 1.65× faster |
| power | 3 elements | 267.9 | 162.1 | 1.65× faster |
| Output reuse: divmod | 8 × 3, float64 | 858.6 | 519.2 | 1.65× faster |
| signbit | 1,024 elements | 312.1 | 188.7 | 1.65× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,468.0 | 5,720.0 | 1.66× faster |
| take | 1,024 elements | 1,317.6 | 795.9 | 1.66× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,206.5 | 3,144.9 | 1.66× faster |
| logical xor | 1,024 elements | 889.0 | 536.6 | 1.66× faster |
| flip | 3 elements | 323.5 | 195.2 | 1.66× faster |
| frombuffer.writable | 1,024 elements | 174.8 | 105.4 | 1.66× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 3,606.0 | 2,174.0 | 1.66× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 10,553.0 | 6,361.5 | 1.66× faster |
| Output reuse: expm1 | 8 × 3, float64 | 364.4 | 219.6 | 1.66× faster |
| integer pow | 1,024 elements, int64 | 1,267.8 | 762.0 | 1.66× faster |
| integer operator.less equal | 1,024 elements, int64 | 418.0 | 251.1 | 1.66× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,479.0 | 888.0 | 1.67× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,959.0 | 1,776.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 988.0 | 593.0 | 1.67× faster |
| in-place bitwise or | 3 elements | 998.0 | 599.0 | 1.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,482.0 | 889.0 | 1.67× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,482.0 | 889.0 | 1.67× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,959.0 | 1,775.0 | 1.67× faster |
| Arguments: astype dtype | 8 × 3, float64 | 249.6 | 149.7 | 1.67× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,479.5 | 887.0 | 1.67× faster |
| Output reuse: clip | 512 × 3, float64 | 1,682.3 | 1,008.4 | 1.67× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,480.0 | 887.0 | 1.67× faster |
| integer operator.greater equal | 1,024 elements, int64 | 401.1 | 240.0 | 1.67× faster |
| integer operator.less | 1,024 elements, int64 | 418.0 | 250.0 | 1.67× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,290.0 | 2,564.0 | 1.67× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,797.0 | 2,269.0 | 1.67× faster |
| left shift | 1,024 elements | 519.5 | 310.0 | 1.68× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 11,737.0 | 7,002.0 | 1.68× faster |
| sqrt out | 512 elements | 513.8 | 306.3 | 1.68× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,142.0 | 2,466.0 | 1.68× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,142.0 | 2,465.0 | 1.68× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,655.5 | 2,174.0 | 1.68× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,161.0 | 1,877.5 | 1.68× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,156.0 | 1,874.0 | 1.68× faster |
| Output reuse: take | 8 × 3, float64 | 958.5 | 569.1 | 1.68× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,581.0 | 938.5 | 1.68× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,241.0 | 2,515.0 | 1.69× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,334.0 | 791.0 | 1.69× faster |
| not equal | 1,024 elements | 446.1 | 263.9 | 1.69× faster |
| Arguments: take wrap | 8 × 3, float64 | 708.8 | 419.3 | 1.69× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,425.0 | 3,205.0 | 1.69× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,087.0 | 642.0 | 1.69× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,356.0 | 6,115.0 | 1.69× faster |
| Arguments: fromiter count | 8 Python integers | 609.0 | 359.4 | 1.69× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,846.0 | 2,268.0 | 1.70× faster |
| Output reuse: log10 | 8 × 3, float64 | 389.4 | 229.6 | 1.70× faster |
| integer subtract | 1,024 elements, int64 | 449.6 | 265.0 | 1.70× faster |
| prod | 1,024 elements | 1,874.8 | 1,104.4 | 1.70× faster |
| trunc | 1,024 elements | 381.5 | 224.7 | 1.70× faster |
| log | 1,024 elements | 3,399.7 | 2,000.2 | 1.70× faster |
| Output reuse: square | 512 × 3, float64 | 509.2 | 299.5 | 1.70× faster |
| arcsinh | 3 elements | 233.7 | 137.3 | 1.70× faster |
| integer not equal | 1,024 elements, int64 | 426.3 | 250.2 | 1.70× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,440.5 | 6,707.0 | 1.71× faster |
| Output reuse: sqrt | 8 × 3, float64 | 289.5 | 169.7 | 1.71× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,860.0 | 1,676.0 | 1.71× faster |
| Output reuse: positive | 8 × 3, float64 | 289.6 | 169.7 | 1.71× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 507.9 | 297.6 | 1.71× faster |
| log1p | 1,024 elements | 4,609.5 | 2,700.2 | 1.71× faster |
| around.decimals | 1,024 elements | 2,053.0 | 1,202.5 | 1.71× faster |
| Output reuse: log1p | 512 × 3, float64 | 6,469.5 | 3,783.8 | 1.71× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 529.2 | 309.5 | 1.71× faster |
| squeeze | 1 × 3 | 232.2 | 135.8 | 1.71× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 481.4 | 281.3 | 1.71× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,185.0 | 692.0 | 1.71× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,186.0 | 692.0 | 1.71× faster |
| in-place left shift | 1,024 elements | 1,198.0 | 699.0 | 1.71× faster |
| in-place right shift | 1,024 elements | 1,198.0 | 699.0 | 1.71× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,742.0 | 2,766.0 | 1.71× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,183.0 | 690.0 | 1.71× faster |
| Arguments: astype dtype | 512 × 3, float64 | 599.1 | 349.4 | 1.71× faster |
| round.decimals | 1,024 elements | 2,076.4 | 1,209.0 | 1.72× faster |
| Output reuse: add | 512 × 3, float64 | 668.9 | 389.4 | 1.72× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 213.2 | 124.1 | 1.72× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,717.0 | 1,581.0 | 1.72× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,241.0 | 2,466.0 | 1.72× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,313.1 | 4,243.1 | 1.72× faster |
| bitwise xor | 1,024 elements | 501.4 | 290.8 | 1.72× faster |
| isfinite | 1,024 elements | 349.5 | 202.7 | 1.72× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,339.0 | 2,515.0 | 1.73× faster |
| bitwise and | 1,024 elements | 473.1 | 273.8 | 1.73× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 10,405.0 | 6,016.0 | 1.73× faster |
| operator.xor | 1,024 elements | 471.1 | 272.1 | 1.73× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,569.0 | 1,482.0 | 1.73× faster |
| fmin | 1,024 elements | 447.4 | 257.6 | 1.74× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,236.0 | 3,013.0 | 1.74× faster |
| integer operator.multiply | 1,024 elements, int64 | 639.7 | 368.0 | 1.74× faster |
| right shift | 1,024 elements | 535.0 | 307.7 | 1.74× faster |
| integer minimum | 1,024 elements, int64 | 423.1 | 243.2 | 1.74× faster |
| Output reuse: multiply | 512 × 3, float64 | 678.9 | 389.4 | 1.74× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,256.4 | 1,292.9 | 1.75× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,383.0 | 791.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,383.0 | 791.0 | 1.75× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,383.0 | 791.0 | 1.75× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,383.0 | 791.0 | 1.75× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,380.0 | 789.0 | 1.75× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,766.0 | 1,581.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,075.0 | 1,186.0 | 1.75× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,381.0 | 789.0 | 1.75× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,381.0 | 789.0 | 1.75× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,383.0 | 790.0 | 1.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,383.0 | 790.0 | 1.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,383.0 | 790.0 | 1.75× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,383.0 | 790.0 | 1.75× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,383.0 | 790.0 | 1.75× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,383.0 | 790.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,383.0 | 790.0 | 1.75× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,383.0 | 790.0 | 1.75× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,383.0 | 790.0 | 1.75× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,383.0 | 790.0 | 1.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,383.5 | 790.1 | 1.75× faster |
| integer maximum | 1,024 elements, int64 | 428.5 | 244.7 | 1.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,383.5 | 790.0 | 1.75× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,383.5 | 790.0 | 1.75× faster |
| in-place bitwise or | 1,024 elements | 1,398.0 | 798.0 | 1.75× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,384.0 | 790.0 | 1.75× faster |
| 3D vector addition | pre-existing rows | 263.2 | 150.1 | 1.75× faster |
| integer operator.subtract | 1,024 elements, int64 | 479.3 | 273.1 | 1.76× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,066.2 | 2,315.9 | 1.76× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 9,005.4 | 5,121.7 | 1.76× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 509.1 | 289.5 | 1.76× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,715.0 | 5,523.0 | 1.76× faster |
| log2 | 1,024 elements | 3,478.6 | 1,976.7 | 1.76× faster |
| operator.left shift | 1,024 elements | 513.1 | 291.4 | 1.76× faster |
| 3D vector component-wise multiplication | pre-existing rows | 267.2 | 151.7 | 1.76× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 10,603.0 | 6,016.0 | 1.76× faster |
| 2D vector component-wise multiplication | pre-existing rows | 264.2 | 149.8 | 1.76× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,959.0 | 1,677.0 | 1.76× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,959.0 | 1,677.0 | 1.76× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,479.0 | 838.0 | 1.76× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,959.0 | 1,676.5 | 1.76× faster |
| Output reuse: sinh | 8 × 3, float64 | 414.3 | 234.7 | 1.77× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,959.0 | 1,676.0 | 1.77× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,287.9 | 728.8 | 1.77× faster |
| fabs | 3 elements | 235.7 | 133.3 | 1.77× faster |
| 3D vector subtraction | pre-existing rows | 267.2 | 150.9 | 1.77× faster |
| operator.right shift | 1,024 elements | 541.0 | 305.4 | 1.77× faster |
| floor divide | 3 elements | 262.5 | 148.0 | 1.77× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 549.1 | 309.5 | 1.77× faster |
| indices | 32 × 32 | 2,188.9 | 1,233.2 | 1.77× faster |
| float64 | scalar 1,024 | 123.3 | 69.4 | 1.78× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,156.0 | 1,776.0 | 1.78× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,578.0 | 888.0 | 1.78× faster |
| 2D vector subtraction | pre-existing rows | 266.8 | 150.1 | 1.78× faster |
| Output reuse: less equal | 512 × 3, float64 | 638.9 | 359.4 | 1.78× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,945.0 | 2,219.0 | 1.78× faster |
| Output reuse: greater | 512 × 3, float64 | 639.0 | 359.4 | 1.78× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,581.0 | 889.0 | 1.78× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,581.0 | 889.0 | 1.78× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,578.0 | 887.0 | 1.78× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 11,589.0 | 6,509.0 | 1.78× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,470.0 | 1,383.0 | 1.79× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,353.5 | 1,874.0 | 1.79× faster |
| Output reuse: square | 8 × 3, float64 | 339.5 | 189.7 | 1.79× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,354.0 | 1,874.0 | 1.79× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 27,609.3 | 15,422.6 | 1.79× faster |
| rint | 1,024 elements | 366.5 | 204.7 | 1.79× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,120.0 | 1,183.5 | 1.79× faster |
| integer operator.not equal | 1,024 elements, int64 | 427.6 | 238.6 | 1.79× faster |
| Array method: all | 1,024 elements | 744.6 | 414.6 | 1.80× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,085.5 | 8,396.4 | 1.80× faster |
| bincount | 3 elements | 217.2 | 120.8 | 1.80× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,778.0 | 988.0 | 1.80× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,667.0 | 1,482.0 | 1.80× faster |
| Output reuse: tan | 8 × 3, float64 | 359.4 | 199.7 | 1.80× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,649.5 | 2,022.0 | 1.80× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 648.9 | 359.4 | 1.81× faster |
| ceil | 1,024 elements | 364.1 | 201.4 | 1.81× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,356.0 | 5,720.0 | 1.81× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 4,743.0 | 2,618.5 | 1.81× faster |
| Output reuse: rint | 8 × 3, float64 | 289.5 | 159.8 | 1.81× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,430.0 | 789.0 | 1.81× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,860.0 | 1,578.0 | 1.81× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,860.0 | 1,578.0 | 1.81× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,432.5 | 790.1 | 1.81× faster |
| log1p | 3 elements | 221.2 | 121.8 | 1.82× faster |
| squeeze | 1 × 16 × 64 | 199.2 | 109.3 | 1.82× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,057.0 | 1,677.0 | 1.82× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 3,057.0 | 1,677.0 | 1.82× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 3,057.0 | 1,677.0 | 1.82× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,057.0 | 1,676.5 | 1.82× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,057.0 | 1,676.5 | 1.82× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 3,058.0 | 1,676.0 | 1.82× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,142.5 | 2,269.0 | 1.83× faster |
| 2D vector addition | pre-existing rows | 272.8 | 149.4 | 1.83× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,539.0 | 6,312.0 | 1.83× faster |
| arcsinh | 1,024 elements | 6,309.0 | 3,449.6 | 1.83× faster |
| log | 3 elements | 213.7 | 116.8 | 1.83× faster |
| log2 | 3 elements | 214.7 | 117.3 | 1.83× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,651.5 | 5,819.0 | 1.83× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 1,086.0 | 593.0 | 1.83× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 1,086.5 | 593.0 | 1.83× faster |
| arctan2 | 3 elements | 243.2 | 132.7 | 1.83× faster |
| array split | 1,024 elements | 4,009.8 | 2,187.9 | 1.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,170.0 | 1,184.0 | 1.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,170.0 | 1,184.0 | 1.83× faster |
| in-place bitwise and | 3 elements | 1,098.0 | 599.0 | 1.83× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,425.0 | 2,959.0 | 1.83× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,630.0 | 889.0 | 1.83× faster |
| trunc | 3 elements | 241.7 | 131.8 | 1.83× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 28,429.5 | 15,501.6 | 1.83× faster |
| Output reuse: exp | 512 × 3, float64 | 4,637.5 | 2,525.9 | 1.84× faster |
| fromiter | 3 elements | 369.0 | 200.8 | 1.84× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,700.5 | 5,819.0 | 1.84× faster |
| floor | 1,024 elements | 367.5 | 199.8 | 1.84× faster |
| Arguments: take clip | 8 × 3, float64 | 808.6 | 439.3 | 1.84× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,458.0 | 1,878.0 | 1.84× faster |
| Output reuse: isnan | 8 × 3, float64 | 349.4 | 189.7 | 1.84× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,452.0 | 1,874.0 | 1.84× faster |
| copysign | 3 elements | 259.1 | 140.3 | 1.85× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 8,926.0 | 4,833.0 | 1.85× faster |
| Output reuse: cos | 8 × 3, float64 | 369.4 | 199.7 | 1.85× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,947.0 | 5,918.0 | 1.85× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,649.0 | 1,972.5 | 1.85× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,947.5 | 5,917.0 | 1.85× faster |
| Output reuse: minimum | 512 × 3, float64 | 868.6 | 469.2 | 1.85× faster |
| Output reuse: fmin | 512 × 3, float64 | 868.6 | 469.2 | 1.85× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,106.5 | 1,677.0 | 1.85× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,106.5 | 1,677.0 | 1.85× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,107.0 | 1,677.0 | 1.85× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,244.0 | 6,065.5 | 1.85× faster |
| atleast 2d | 3 elements | 323.0 | 174.2 | 1.85× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,284.0 | 692.0 | 1.86× faster |
| divide | 3 elements | 245.9 | 132.5 | 1.86× faster |
| signbit | 3 elements | 211.2 | 113.8 | 1.86× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,282.5 | 691.0 | 1.86× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,565.0 | 1,381.0 | 1.86× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,564.0 | 1,380.0 | 1.86× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,565.0 | 1,380.5 | 1.86× faster |
| ndim | 1,024 elements | 159.8 | 85.9 | 1.86× faster |
| Output reuse: maximum | 512 × 3, float64 | 873.5 | 469.2 | 1.86× faster |
| frombuffer | 1,024 elements | 188.8 | 101.4 | 1.86× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,383.0 | 741.0 | 1.87× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,761.0 | 1,479.0 | 1.87× faster |
| floor | 3 elements | 193.4 | 103.5 | 1.87× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,827.7 | 978.1 | 1.87× faster |
| logical xor | 3 elements | 253.3 | 135.3 | 1.87× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,679.5 | 4,636.0 | 1.87× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,638.0 | 6,213.0 | 1.87× faster |
| arctan | 3 elements | 220.7 | 117.8 | 1.87× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,479.0 | 789.0 | 1.87× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,482.0 | 790.5 | 1.87× faster |
| Output reuse: fmax | 512 × 3, float64 | 748.8 | 399.4 | 1.87× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,480.0 | 789.0 | 1.88× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,293.0 | 6,016.0 | 1.88× faster |
| integer pow | 3 elements, int64 | 211.8 | 112.7 | 1.88× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,257.9 | 668.9 | 1.88× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 10,208.0 | 5,424.5 | 1.88× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,156.0 | 1,677.0 | 1.88× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,156.0 | 1,677.0 | 1.88× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,156.0 | 1,677.0 | 1.88× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,156.0 | 1,677.0 | 1.88× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,156.0 | 1,676.5 | 1.88× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,156.0 | 1,676.0 | 1.88× faster |
| true divide | 3 elements | 223.4 | 118.4 | 1.89× faster |
| sinh | 3 elements | 252.6 | 133.8 | 1.89× faster |
| Output reuse: rint | 512 × 3, float64 | 509.2 | 269.5 | 1.89× faster |
| fmin | 3 elements | 274.6 | 145.3 | 1.89× faster |
| operator.divmod | 3 elements | 551.0 | 291.3 | 1.89× faster |
| interp.periodic | 1,024 elements | 21,485.9 | 11,356.4 | 1.89× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,777.5 | 4,635.0 | 1.89× faster |
| arange | 3 elements | 260.4 | 137.5 | 1.89× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 888.6 | 469.2 | 1.89× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,550.0 | 1,874.0 | 1.89× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,779.0 | 939.0 | 1.89× faster |
| bincount | 1,024 elements | 1,160.4 | 612.1 | 1.90× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11,786.0 | 6,214.0 | 1.90× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,874.0 | 987.0 | 1.90× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,877.0 | 988.0 | 1.90× faster |
| Output reuse: arccos | 8 × 3, float64 | 379.4 | 199.7 | 1.90× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,243.0 | 5,917.5 | 1.90× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 19,676.5 | 10,356.0 | 1.90× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,874.0 | 986.0 | 1.90× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,874.0 | 986.0 | 1.90× faster |
| exp | 1,024 elements | 3,113.6 | 1,638.2 | 1.90× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,874.1 | 986.0 | 1.90× faster |
| in-place floor divide | 1,024 elements | 1,897.0 | 998.0 | 1.90× faster |
| integer operator.power | 1,024 elements, int64 | 1,344.1 | 707.1 | 1.90× faster |
| rint | 3 elements | 231.7 | 121.8 | 1.90× faster |
| Array method: astype | 3 elements | 213.5 | 112.1 | 1.90× faster |
| Arguments: empty like shape | 512 × 3, float64 | 399.4 | 209.7 | 1.90× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,238.0 | 7,989.0 | 1.91× faster |
| copy | 1,024 elements | 435.4 | 228.2 | 1.91× faster |
| logical and | 1,024 elements | 782.4 | 410.0 | 1.91× faster |
| diagonal | 32 × 32 | 479.3 | 251.1 | 1.91× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,143.0 | 2,170.0 | 1.91× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,071.5 | 1,085.0 | 1.91× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,072.0 | 1,085.0 | 1.91× faster |
| array split | 3 elements | 3,317.8 | 1,736.5 | 1.91× faster |
| bitwise xor | 3 elements | 233.5 | 122.2 | 1.91× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,205.5 | 1,677.0 | 1.91× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,339.5 | 2,268.0 | 1.91× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 29,822.5 | 15,575.6 | 1.91× faster |
| integer power | 3 elements, int64 | 210.7 | 110.0 | 1.92× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,268.0 | 1,183.5 | 1.92× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,268.0 | 1,183.0 | 1.92× faster |
| integer negative | 1,024 elements, int64 | 368.1 | 191.9 | 1.92× faster |
| Output reuse: right shift | 8 × 3, int64 | 479.2 | 249.6 | 1.92× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,606.0 | 1,877.0 | 1.92× faster |
| isfinite | 3 elements | 218.7 | 113.8 | 1.92× faster |
| bitwise or | 1,024 elements | 473.6 | 246.2 | 1.92× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,470.0 | 1,284.0 | 1.92× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,470.0 | 1,284.0 | 1.92× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,524.9 | 6,509.0 | 1.92× faster |
| arcsin | 1,024 elements | 3,949.9 | 2,051.6 | 1.93× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,334.0 | 692.0 | 1.93× faster |
| Output reuse: invert | 512 × 3, int64 | 539.2 | 279.6 | 1.93× faster |
| size | 3 elements | 176.3 | 91.4 | 1.93× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,668.0 | 1,383.0 | 1.93× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,243.0 | 5,819.0 | 1.93× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,860.0 | 1,479.0 | 1.93× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 898.5 | 464.2 | 1.94× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,057.0 | 1,578.0 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,254.0 | 1,677.0 | 1.94× faster |
| diagonal | 1 × 3 | 489.3 | 252.1 | 1.94× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,255.0 | 1,677.0 | 1.94× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,360.0 | 1,728.5 | 1.94× faster |
| abs | 1,024 elements | 353.7 | 181.8 | 1.95× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,550.0 | 1,824.5 | 1.95× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 30,514.1 | 15,664.5 | 1.95× faster |
| integer power | 1,024 elements, int64 | 1,493.9 | 766.7 | 1.95× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,923.0 | 986.0 | 1.95× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,934.0 | 6,115.0 | 1.95× faster |
| atleast 2d | 1,024 elements | 328.5 | 168.3 | 1.95× faster |
| Output reuse: right shift | 512 × 3, int64 | 828.6 | 424.3 | 1.95× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 429.3 | 219.7 | 1.95× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,241.0 | 2,170.0 | 1.95× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,241.0 | 2,170.0 | 1.95× faster |
| empty like | 3 elements | 181.7 | 92.9 | 1.96× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,317.5 | 1,183.5 | 1.96× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,635.5 | 2,367.0 | 1.96× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,635.9 | 2,367.0 | 1.96× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,665.0 | 4,932.0 | 1.96× faster |
| Output reuse: logical not | 512 × 3, float64 | 998.4 | 509.1 | 1.96× faster |
| negative | 1,024 elements | 355.8 | 180.7 | 1.97× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,194.9 | 3,144.9 | 1.97× faster |
| fmin.different | 1,024 elements | 427.9 | 217.2 | 1.97× faster |
| integer add | 1,024 elements, int64 | 449.8 | 228.3 | 1.97× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,501.0 | 1,776.0 | 1.97× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 10,898.0 | 5,523.0 | 1.97× faster |
| integer operator.negative | 1,024 elements, int64 | 361.1 | 182.5 | 1.98× faster |
| normalize | 1,024 elements | 1,693.9 | 854.7 | 1.98× faster |
| minimum | 3 elements | 251.7 | 127.0 | 1.98× faster |
| Array method: min | 1,024 elements | 451.0 | 227.5 | 1.98× faster |
| linalg.norm | 1,024 elements | 1,074.1 | 540.9 | 1.99× faster |
| exp | 3 elements | 229.2 | 115.3 | 1.99× faster |
| maximum | 3 elements | 253.7 | 127.6 | 1.99× faster |
| log10 | 3 elements | 246.2 | 123.8 | 1.99× faster |
| integer add | 3 elements, int64 | 210.4 | 105.7 | 1.99× faster |
| ceil | 3 elements | 212.3 | 106.6 | 1.99× faster |
| integer equal | 3 elements, int64 | 218.1 | 109.5 | 1.99× faster |
| integer floor divide | 3 elements, int64 | 229.0 | 114.6 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,185.0 | 593.0 | 2.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,775.0 | 888.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,185.5 | 593.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,359.0 | 1,680.0 | 2.00× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,578.0 | 789.0 | 2.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,972.0 | 986.0 | 2.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,874.0 | 937.0 | 2.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,972.0 | 986.0 | 2.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,972.0 | 986.0 | 2.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,564.0 | 1,282.0 | 2.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,972.0 | 986.0 | 2.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,874.0 | 937.0 | 2.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,776.0 | 888.0 | 2.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,874.0 | 937.0 | 2.00× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,156.0 | 1,578.0 | 2.00× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,767.0 | 1,383.5 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,458.0 | 1,729.0 | 2.00× faster |
| Output reuse: signbit | 8 × 3, float64 | 339.4 | 169.7 | 2.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,874.1 | 937.0 | 2.00× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 439.3 | 219.6 | 2.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,972.5 | 986.0 | 2.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,972.5 | 986.0 | 2.00× faster |
| Output reuse: abs | 8 × 3, float64 | 339.5 | 169.7 | 2.00× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,578.5 | 789.0 | 2.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,973.0 | 986.0 | 2.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,973.0 | 986.0 | 2.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,973.0 | 986.0 | 2.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,973.0 | 986.0 | 2.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,973.0 | 986.0 | 2.00× faster |
| random.uniform | 1,024 elements | 4,686.7 | 2,340.6 | 2.00× faster |
| bitwise and | 3 elements | 234.7 | 117.2 | 2.00× faster |
| Array method: max | 1,024 elements | 453.4 | 226.3 | 2.00× faster |
| square | 3 elements | 222.2 | 110.8 | 2.01× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,095.5 | 5,523.0 | 2.01× faster |
| right shift | 3 elements | 229.1 | 114.0 | 2.01× faster |
| absolute | 1,024 elements | 365.0 | 181.3 | 2.01× faster |
| logical or | 1,024 elements | 765.7 | 379.3 | 2.02× faster |
| bitwise or | 3 elements | 232.8 | 115.3 | 2.02× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 9,566.5 | 4,734.0 | 2.02× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,666.0 | 4,783.0 | 2.02× faster |
| logical and | 3 elements | 256.6 | 126.9 | 2.02× faster |
| integer operator.add | 1,024 elements, int64 | 480.6 | 237.6 | 2.02× faster |
| Array protocol: pickle | 3 int64 elements | 3,751.1 | 1,853.7 | 2.02× faster |
| Output reuse: left shift | 512 × 3, int64 | 848.6 | 419.3 | 2.02× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 11,983.0 | 5,918.0 | 2.02× faster |
| expm1 | 3 elements | 241.7 | 119.3 | 2.03× faster |
| Output reuse: tan | 512 × 3, float64 | 5,471.1 | 2,695.6 | 2.03× faster |
| logical or | 3 elements | 263.7 | 129.9 | 2.03× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 649.0 | 319.5 | 2.03× faster |
| Arguments: tobytes order | 8 × 3, float64 | 324.4 | 159.7 | 2.03× faster |
| Output reuse: equal | 512 × 3, float64 | 628.9 | 309.5 | 2.03× faster |
| Output reuse: less | 512 × 3, float64 | 629.0 | 309.5 | 2.03× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,637.5 | 5,721.0 | 2.03× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,523.0 | 2,712.0 | 2.04× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 13,660.0 | 6,707.0 | 2.04× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 10,849.0 | 5,326.0 | 2.04× faster |
| integer divide | 1,024 elements, int64 | 1,097.7 | 537.9 | 2.04× faster |
| Output reuse: greater equal | 512 × 3, float64 | 733.8 | 359.4 | 2.04× faster |
| left shift | 3 elements | 248.9 | 121.9 | 2.04× faster |
| arcsin | 3 elements | 246.7 | 120.8 | 2.04× faster |
| integer subtract | 3 elements, int64 | 233.9 | 114.5 | 2.04× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 938.5 | 459.2 | 2.04× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,877.0 | 4,340.0 | 2.05× faster |
| isscalar | 1,024 elements | 523.3 | 255.6 | 2.05× faster |
| integer not equal | 3 elements, int64 | 243.1 | 118.7 | 2.05× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,025.0 | 988.0 | 2.05× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,044.0 | 1,972.5 | 2.05× faster |
| unique: return counts | 512 elements | 6,782.6 | 3,299.9 | 2.06× faster |
| equal | 3 elements | 253.1 | 123.1 | 2.06× faster |
| Output reuse: negative | 8 × 3, float64 | 349.4 | 169.7 | 2.06× faster |
| Output reuse: floor | 8 × 3, float64 | 349.4 | 169.7 | 2.06× faster |
| square | 1,024 elements | 382.5 | 185.7 | 2.06× faster |
| isscalar | 3 elements | 511.3 | 248.2 | 2.06× faster |
| integer remainder | 3 elements, int64 | 235.5 | 114.3 | 2.06× faster |
| integer greater | 3 elements, int64 | 245.2 | 119.0 | 2.06× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,254.5 | 1,578.0 | 2.06× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,194.5 | 5,425.0 | 2.06× faster |
| split | 1,024 elements | 4,278.4 | 2,072.6 | 2.06× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,057.0 | 1,479.0 | 2.07× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,058.0 | 1,479.0 | 2.07× faster |
| integer divmod | 3 elements, int64 | 540.6 | 261.4 | 2.07× faster |
| tan | 3 elements | 214.5 | 103.6 | 2.07× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 559.1 | 269.6 | 2.07× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,533.0 | 2,668.0 | 2.07× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 559.1 | 269.5 | 2.07× faster |
| integer minimum | 3 elements, int64 | 225.1 | 108.4 | 2.08× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,663.0 | 1,282.0 | 2.08× faster |
| not equal | 3 elements | 254.9 | 122.7 | 2.08× faster |
| sin | 3 elements | 215.3 | 103.5 | 2.08× faster |
| integer less | 3 elements, int64 | 246.2 | 118.2 | 2.08× faster |
| expm1 | 1,024 elements | 3,539.0 | 1,698.6 | 2.08× faster |
| integer greater equal | 3 elements, int64 | 257.1 | 123.3 | 2.09× faster |
| isinf | 3 elements | 204.2 | 97.9 | 2.09× faster |
| 2D vector component-wise division | pre-existing rows | 261.3 | 125.2 | 2.09× faster |
| Output reuse: expm1 | 512 × 3, float64 | 5,011.8 | 2,401.1 | 2.09× faster |
| vector norm: ord=0, axis=0 | 512 elements | 1,773.4 | 849.6 | 2.09× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,501.0 | 1,677.0 | 2.09× faster |
| cos | 3 elements | 215.2 | 103.0 | 2.09× faster |
| greater | 3 elements | 255.5 | 122.2 | 2.09× faster |
| less equal | 3 elements | 256.4 | 122.5 | 2.09× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 10,947.0 | 5,227.0 | 2.09× faster |
| frombuffer | 3 elements | 187.3 | 89.4 | 2.10× faster |
| integer mod | 3 elements, int64 | 233.6 | 111.4 | 2.10× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,074.0 | 988.0 | 2.10× faster |
| arccos | 3 elements | 215.2 | 102.5 | 2.10× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 4,143.0 | 1,972.5 | 2.10× faster |
| Output reuse: vecdot | 8 × 3, float64 | 609.0 | 289.5 | 2.10× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,972.0 | 937.0 | 2.10× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,972.5 | 937.0 | 2.11× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,945.0 | 1,874.0 | 2.11× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,914.5 | 1,383.0 | 2.11× faster |
| less | 3 elements | 259.1 | 122.9 | 2.11× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,531.5 | 4,044.0 | 2.11× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,874.0 | 888.0 | 2.11× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,874.0 | 888.0 | 2.11× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,874.0 | 888.0 | 2.11× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,874.0 | 888.0 | 2.11× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,874.0 | 888.0 | 2.11× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,874.0 | 888.0 | 2.11× faster |
| positive | 3 elements | 209.8 | 99.3 | 2.11× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 11,046.5 | 5,227.0 | 2.11× faster |
| greater equal | 3 elements | 259.4 | 122.7 | 2.11× faster |
| Output reuse: take | 512 × 3, float64 | 1,837.0 | 868.6 | 2.11× faster |
| isnan | 3 elements | 208.2 | 98.4 | 2.12× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,550.5 | 1,677.0 | 2.12× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,551.0 | 1,676.5 | 2.12× faster |
| Output reuse: isfinite | 8 × 3, float64 | 359.5 | 169.7 | 2.12× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,236.0 | 2,470.0 | 2.12× faster |
| Output reuse: not equal | 512 × 3, float64 | 698.8 | 329.4 | 2.12× faster |
| Output reuse: isinf | 8 × 3, float64 | 339.5 | 159.8 | 2.12× faster |
| Output reuse: invert | 8 × 3, int64 | 339.5 | 159.8 | 2.12× faster |
| hypot | 3 elements | 260.3 | 122.3 | 2.13× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,832.5 | 2,269.0 | 2.13× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,156.0 | 1,480.0 | 2.13× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,156.0 | 1,480.0 | 2.13× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,156.0 | 1,479.0 | 2.13× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,096.6 | 513.7 | 2.13× faster |
| Output reuse: cos | 512 × 3, float64 | 4,742.3 | 2,221.4 | 2.13× faster |
| integer true divide | 1,024 elements, int64 | 1,151.4 | 539.1 | 2.14× faster |
| Output reuse: power | 8 × 3, float64 | 619.0 | 289.6 | 2.14× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,959.0 | 1,381.0 | 2.14× faster |
| copy | 3 elements | 306.1 | 142.8 | 2.14× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,482.0 | 691.0 | 2.14× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,230.0 | 573.1 | 2.15× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,677.0 | 2.15× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,602.5 | 4,931.0 | 2.15× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,766.0 | 1,285.0 | 2.15× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,766.0 | 1,284.5 | 2.15× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,261.4 | 1,048.3 | 2.16× faster |
| integer positive | 3 elements, int64 | 219.7 | 101.8 | 2.16× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,022.5 | 937.0 | 2.16× faster |
| tan | 1,024 elements | 4,266.3 | 1,975.9 | 2.16× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,226.7 | 567.6 | 2.16× faster |
| integer operator.bitwise and | 3 elements, int64 | 264.1 | 122.2 | 2.16× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 21,106.0 | 9,764.0 | 2.16× faster |
| size | 1,024 elements | 197.7 | 91.4 | 2.16× faster |
| integer maximum | 3 elements, int64 | 238.8 | 110.3 | 2.17× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,284.0 | 593.0 | 2.17× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,565.0 | 1,184.0 | 2.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,923.0 | 887.5 | 2.17× faster |
| 3D vector component-wise division | pre-existing rows | 273.3 | 125.9 | 2.17× faster |
| bitwise invert | 3 elements | 210.8 | 97.1 | 2.17× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,432.7 | 658.9 | 2.17× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,466.0 | 1,134.0 | 2.17× faster |
| bitwise not | 3 elements | 211.2 | 97.1 | 2.18× faster |
| Arguments: full like shape | 512 × 3, float64 | 988.4 | 454.3 | 2.18× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,649.0 | 1,677.0 | 2.18× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,649.5 | 1,677.0 | 2.18× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,650.0 | 1,677.0 | 2.18× faster |
| sign | 3 elements | 215.3 | 98.8 | 2.18× faster |
| invert | 3 elements | 212.4 | 97.4 | 2.18× faster |
| integer negative | 3 elements, int64 | 219.9 | 100.8 | 2.18× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,367.0 | 1,085.0 | 2.18× faster |
| Output reuse: fabs | 8 × 3, float64 | 359.4 | 164.7 | 2.18× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,551.0 | 1,627.0 | 2.18× faster |
| operator.floordiv | 3 elements | 248.4 | 113.8 | 2.18× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,452.0 | 1,578.0 | 2.19× faster |
| where(condition): 1d | 512 elements | 1,151.0 | 523.6 | 2.20× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,255.0 | 1,480.0 | 2.20× faster |
| Output reuse: hypot | 8 × 3, float64 | 549.1 | 249.6 | 2.20× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,764.0 | 4,438.0 | 2.20× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,170.0 | 986.0 | 2.20× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,170.0 | 986.0 | 2.20× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,170.0 | 986.0 | 2.20× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,170.0 | 986.0 | 2.20× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,170.0 | 986.0 | 2.20× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,170.0 | 986.0 | 2.20× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,170.0 | 986.0 | 2.20× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,170.0 | 986.0 | 2.20× faster |
| integer operator.greater | 3 elements, int64 | 251.8 | 114.4 | 2.20× faster |
| integer operator.bitwise or | 3 elements, int64 | 264.3 | 120.0 | 2.20× faster |
| shape | 1,024 elements | 157.3 | 71.4 | 2.20× faster |
| column stack | 1,024 elements | 1,561.3 | 708.5 | 2.20× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,698.5 | 1,677.0 | 2.21× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,156.0 | 1,430.0 | 2.21× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 4,142.0 | 1,874.0 | 2.21× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,071.0 | 937.0 | 2.21× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,071.0 | 937.0 | 2.21× faster |
| Output reuse: positive | 512 × 3, float64 | 728.8 | 329.4 | 2.21× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,057.0 | 1,381.0 | 2.21× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,057.0 | 1,381.0 | 2.21× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,058.0 | 1,381.0 | 2.21× faster |
| operator.right shift | 3 elements | 253.0 | 114.2 | 2.22× faster |
| operator.left shift | 3 elements | 255.4 | 115.2 | 2.22× faster |
| logical not | 1,024 elements | 671.9 | 303.0 | 2.22× faster |
| operator.xor | 3 elements | 252.1 | 113.6 | 2.22× faster |
| empty like | 1,024 elements | 200.7 | 90.4 | 2.22× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,972.0 | 888.0 | 2.22× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,972.0 | 888.0 | 2.22× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,972.0 | 888.0 | 2.22× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,972.0 | 888.0 | 2.22× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,973.0 | 888.0 | 2.22× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,973.0 | 888.0 | 2.22× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,973.0 | 888.0 | 2.22× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,973.0 | 888.0 | 2.22× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,973.0 | 888.0 | 2.22× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,973.0 | 888.0 | 2.22× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,976.0 | 889.0 | 2.22× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,043.3 | 469.2 | 2.22× faster |
| Output reuse: subtract | 8 × 3, float64 | 489.2 | 219.7 | 2.23× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,416.0 | 1,085.0 | 2.23× faster |
| Output reuse: fmax | 8 × 3, float64 | 489.2 | 219.6 | 2.23× faster |
| Output reuse: floor divide | 8 × 3, float64 | 579.0 | 259.6 | 2.23× faster |
| integer operator.greater equal | 3 elements, int64 | 250.0 | 111.9 | 2.23× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,878.0 | 840.0 | 2.24× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,192.0 | 1,874.0 | 2.24× faster |
| Output reuse: remainder | 8 × 3, float64 | 559.1 | 249.6 | 2.24× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,411.0 | 2,861.0 | 2.24× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,205.0 | 1,430.0 | 2.24× faster |
| integer multiply | 3 elements, int64 | 243.9 | 108.8 | 2.24× faster |
| integer operator.less | 3 elements, int64 | 262.1 | 116.8 | 2.24× faster |
| Output reuse: left shift | 8 × 3, int64 | 549.1 | 244.6 | 2.24× faster |
| integer operator.less equal | 3 elements, int64 | 267.5 | 119.0 | 2.25× faster |
| sqrt | 3 elements | 206.4 | 91.8 | 2.25× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,663.0 | 1,184.0 | 2.25× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,663.0 | 1,184.0 | 2.25× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,550.0 | 1,578.0 | 2.25× faster |
| integer absolute | 1,024 elements, int64 | 437.8 | 194.6 | 2.25× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,994.5 | 1,775.5 | 2.25× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,550.5 | 1,578.0 | 2.25× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,218.5 | 986.0 | 2.25× faster |
| Output reuse: minimum | 8 × 3, float64 | 494.2 | 219.6 | 2.25× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,219.0 | 986.0 | 2.25× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,776.0 | 789.0 | 2.25× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,776.0 | 789.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,663.0 | 1,183.0 | 2.25× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,467.9 | 3,314.6 | 2.25× faster |
| integer operator.power | 3 elements, int64 | 269.6 | 119.3 | 2.26× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 4,241.0 | 1,874.0 | 2.26× faster |
| split | 3 elements | 4,444.7 | 1,962.7 | 2.26× faster |
| variable-count repeat | 512 elements, float64, reversed | 9,616.0 | 4,241.0 | 2.27× faster |
| integer less equal | 3 elements, int64 | 261.6 | 115.3 | 2.27× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,914.5 | 1,284.0 | 2.27× faster |
| copysign | 1,024 elements | 698.5 | 307.6 | 2.27× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 372.0 | 163.8 | 2.27× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,466.0 | 1,085.0 | 2.27× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,466.0 | 1,085.0 | 2.27× faster |
| logical not | 3 elements | 225.9 | 99.3 | 2.27× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 19,331.0 | 8,482.0 | 2.28× faster |
| integer abs | 1,024 elements, int64 | 411.6 | 180.5 | 2.28× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,156.0 | 1,381.0 | 2.29× faster |
| integer absolute | 3 elements, int64 | 221.1 | 96.7 | 2.29× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,156.0 | 1,380.0 | 2.29× faster |
| integer operator.remainder | 3 elements, int64 | 263.7 | 115.2 | 2.29× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,712.5 | 1,183.0 | 2.29× faster |
| integer positive | 1,024 elements, int64 | 431.0 | 187.4 | 2.30× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,269.0 | 986.5 | 2.30× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,268.0 | 986.0 | 2.30× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,268.0 | 986.0 | 2.30× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,268.0 | 986.0 | 2.30× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,268.0 | 986.0 | 2.30× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,268.0 | 986.0 | 2.30× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,268.5 | 986.0 | 2.30× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,269.0 | 986.0 | 2.30× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,269.0 | 986.0 | 2.30× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,269.0 | 986.0 | 2.30× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,269.0 | 986.0 | 2.30× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,269.0 | 986.0 | 2.30× faster |
| Output reuse: stack | 8 × 3, float64 | 1,447.7 | 629.0 | 2.30× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,861.9 | 808.7 | 2.30× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,747.5 | 1,627.0 | 2.30× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,959.0 | 1,282.5 | 2.31× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,958.5 | 1,282.0 | 2.31× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,958.5 | 1,282.0 | 2.31× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,959.0 | 1,282.0 | 2.31× faster |
| Output reuse: copysign | 8 × 3, float64 | 484.2 | 209.7 | 2.31× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,815.4 | 1,218.1 | 2.31× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,170.0 | 937.0 | 2.32× faster |
| integer operator.multiply | 3 elements, int64 | 265.3 | 114.5 | 2.32× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 7,101.0 | 3,057.0 | 2.32× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 4,241.0 | 1,825.0 | 2.32× faster |
| Arguments: tobytes order | 512 × 3, float64 | 838.6 | 359.5 | 2.33× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,213.0 | 2,663.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,761.0 | 1,183.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,761.5 | 1,183.0 | 2.33× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,762.0 | 1,183.0 | 2.33× faster |
| abs | 3 elements | 212.7 | 91.0 | 2.34× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,158.5 | 4,340.0 | 2.34× faster |
| negative | 3 elements | 215.3 | 91.9 | 2.34× faster |
| integer operator.equal | 3 elements, int64 | 276.0 | 117.8 | 2.34× faster |
| Output reuse: sin | 512 × 3, float64 | 5,031.9 | 2,146.5 | 2.34× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,076.0 | 6,855.0 | 2.35× faster |
| 3D vector absolute value | pre-existing rows | 221.8 | 94.5 | 2.35× faster |
| absolute | 3 elements | 213.6 | 91.0 | 2.35× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,067.1 | 454.5 | 2.35× faster |
| integer operator.negative | 3 elements, int64 | 223.2 | 95.0 | 2.35× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,318.0 | 986.5 | 2.35× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 11,145.0 | 4,734.0 | 2.35× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,255.0 | 1,381.0 | 2.36× faster |
| integer operator.add | 3 elements, int64 | 262.9 | 111.5 | 2.36× faster |
| result type | 3 elements | 160.0 | 67.7 | 2.36× faster |
| integer operator.positive | 3 elements, int64 | 226.9 | 96.0 | 2.36× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,565.0 | 1,085.0 | 2.36× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 11,194.0 | 4,734.0 | 2.36× faster |
| bitwise not | 1,024 elements | 433.0 | 183.1 | 2.36× faster |
| integer operator.invert | 3 elements, int64 | 226.1 | 95.6 | 2.37× faster |
| integer operator.invert | 1,024 elements, int64 | 426.5 | 180.2 | 2.37× faster |
| result type | 1,024 elements | 159.9 | 67.5 | 2.37× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,312.0 | 2,663.0 | 2.37× faster |
| Output reuse: power | 512 × 3, float64 | 9,804.1 | 4,133.3 | 2.37× faster |
| 2D vector absolute value | pre-existing rows | 220.4 | 92.9 | 2.37× faster |
| arccos | 1,024 elements | 4,155.8 | 1,750.6 | 2.37× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,873.5 | 789.0 | 2.37× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,874.0 | 789.0 | 2.38× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,874.0 | 789.0 | 2.38× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,874.1 | 789.0 | 2.38× faster |
| 2D vector unary plus | pre-existing rows | 236.7 | 99.6 | 2.38× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,799.5 | 4,537.0 | 2.38× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 19,035.0 | 7,989.0 | 2.38× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,058.0 | 1,282.5 | 2.38× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,057.0 | 1,282.0 | 2.38× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,057.0 | 1,282.0 | 2.38× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,057.0 | 1,282.0 | 2.38× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,058.0 | 1,282.0 | 2.39× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,058.0 | 1,282.0 | 2.39× faster |
| integer operator.not equal | 3 elements, int64 | 263.6 | 110.5 | 2.39× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,120.5 | 888.0 | 2.39× faster |
| integer operator.positive | 1,024 elements, int64 | 424.1 | 177.6 | 2.39× faster |
| bitwise invert | 1,024 elements | 438.0 | 183.3 | 2.39× faster |
| Arguments: interp period | 512 elements | 8,066.9 | 3,374.5 | 2.39× faster |
| 3D vector unary plus | pre-existing rows | 239.4 | 99.9 | 2.40× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,367.0 | 987.0 | 2.40× faster |
| integer operator.subtract | 3 elements, int64 | 279.2 | 116.4 | 2.40× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,371.0 | 988.0 | 2.40× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,918.0 | 2,466.0 | 2.40× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,551.0 | 1,479.0 | 2.40× faster |
| invert | 1,024 elements | 440.9 | 183.1 | 2.41× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,819.0 | 2,416.0 | 2.41× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,861.0 | 1,183.5 | 2.42× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,268.0 | 937.0 | 2.42× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,268.0 | 937.0 | 2.42× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,269.0 | 937.0 | 2.42× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,269.0 | 937.0 | 2.42× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,107.0 | 1,283.0 | 2.42× faster |
| vstack | 1,024 elements | 1,448.9 | 598.2 | 2.42× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,107.0 | 1,282.0 | 2.42× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,813.0 | 4,044.0 | 2.43× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 11,983.0 | 4,931.0 | 2.43× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,847.0 | 1,578.0 | 2.44× faster |
| Array method: max | 3 elements | 349.4 | 143.1 | 2.44× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,170.0 | 888.0 | 2.44× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,170.0 | 888.0 | 2.44× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,170.0 | 888.0 | 2.44× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,170.0 | 888.0 | 2.44× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,170.0 | 888.0 | 2.44× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,170.0 | 887.5 | 2.45× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,170.0 | 887.0 | 2.45× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,170.0 | 887.0 | 2.45× faster |
| Output reuse: greater equal | 8 × 3, float64 | 489.2 | 199.7 | 2.45× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,663.0 | 1,085.0 | 2.45× faster |
| variable-count repeat | 512 elements, int64, reversed | 10,652.0 | 4,339.0 | 2.45× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,941.4 | 790.4 | 2.46× faster |
| Array method: min | 3 elements | 352.7 | 143.4 | 2.46× faster |
| Output reuse: copysign | 512 × 3, float64 | 933.5 | 379.4 | 2.46× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,156.0 | 1,282.0 | 2.46× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,156.0 | 1,282.0 | 2.46× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,156.0 | 1,282.0 | 2.46× faster |
| integer operator.absolute | 1,024 elements, int64 | 439.0 | 178.0 | 2.47× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,180.5 | 4,931.5 | 2.47× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,214.0 | 2,515.0 | 2.47× faster |
| repeat | 1,024 elements | 1,856.9 | 747.9 | 2.48× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 14,202.5 | 5,720.0 | 2.48× faster |
| fmin.different | 3 elements | 243.2 | 97.9 | 2.48× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,931.0 | 1,973.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,972.0 | 789.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,972.0 | 789.0 | 2.50× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,972.0 | 789.0 | 2.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,972.0 | 789.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,712.0 | 1,085.0 | 2.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,466.0 | 986.5 | 2.50× faster |
| integer operator.absolute | 3 elements, int64 | 231.8 | 92.7 | 2.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,973.0 | 789.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,973.0 | 789.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,973.0 | 789.0 | 2.50× faster |
| log10 | 1,024 elements | 5,133.7 | 2,048.1 | 2.51× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,042.3 | 414.9 | 2.51× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,474.0 | 2,170.0 | 2.52× faster |
| Output reuse: add | 8 × 3, float64 | 479.2 | 189.7 | 2.53× faster |
| Output reuse: multiply | 8 × 3, float64 | 479.2 | 189.7 | 2.53× faster |
| Output reuse: divide | 8 × 3, float64 | 479.2 | 189.7 | 2.53× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,065.1 | 2,391.1 | 2.54× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,761.0 | 1,085.0 | 2.54× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,650.0 | 1,430.0 | 2.55× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,268.0 | 888.0 | 2.55× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,268.0 | 888.0 | 2.55× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,269.0 | 888.0 | 2.56× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,269.0 | 888.0 | 2.56× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,269.0 | 888.0 | 2.56× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,269.0 | 888.0 | 2.56× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,269.0 | 888.0 | 2.56× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,269.0 | 888.0 | 2.56× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,817.9 | 711.4 | 2.56× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,268.0 | 887.5 | 2.56× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,272.0 | 889.0 | 2.56× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,273.0 | 889.0 | 2.56× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,268.0 | 887.0 | 2.56× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,269.0 | 887.0 | 2.56× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,269.0 | 887.0 | 2.56× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,156.0 | 1,233.0 | 2.56× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,156.0 | 1,233.0 | 2.56× faster |
| 3D vector negation | pre-existing rows | 239.6 | 93.6 | 2.56× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 14,647.0 | 5,720.0 | 2.56× faster |
| unravel index | 3 elements | 509.8 | 198.2 | 2.57× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 693.9 | 269.6 | 2.57× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,252.7 | 874.4 | 2.58× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 10,433.1 | 4,048.5 | 2.58× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,247.9 | 484.2 | 2.58× faster |
| Arguments: reshape copy | 8 × 3, float64 | 823.7 | 319.5 | 2.58× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 489.2 | 189.7 | 2.58× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 489.2 | 189.7 | 2.58× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 14,498.5 | 5,621.0 | 2.58× faster |
| bool | scalar 3 | 188.2 | 72.9 | 2.58× faster |
| around.decimals | 3 elements | 1,533.1 | 593.3 | 2.58× faster |
| array equiv | 1,024 elements | 1,198.8 | 463.8 | 2.58× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,983.0 | 4,636.0 | 2.58× faster |
| 2D vector negation | pre-existing rows | 240.2 | 92.9 | 2.59× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,170.0 | 838.0 | 2.59× faster |
| round.decimals | 3 elements | 1,498.6 | 578.3 | 2.59× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,525.5 | 4,832.5 | 2.59× faster |
| shape | 3 elements | 182.7 | 70.4 | 2.60× faster |
| bool | scalar 1,024 | 189.2 | 72.9 | 2.60× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,411.0 | 2,466.0 | 2.60× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,569.0 | 988.0 | 2.60× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,410.0 | 2,465.0 | 2.60× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,564.0 | 986.0 | 2.60× faster |
| intp | scalar 3 | 185.7 | 71.4 | 2.60× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,689.0 | 1,417.7 | 2.60× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,712.0 | 1,036.0 | 2.62× faster |
| Arguments: index tuple | 512 × 3, float64 | 928.5 | 354.4 | 2.62× faster |
| Output reuse: stack | 512 × 3, float64 | 4,762.3 | 1,817.1 | 2.62× faster |
| column stack | 3 elements | 1,045.5 | 398.9 | 2.62× faster |
| unravel index | 1,024 elements | 1,762.0 | 672.1 | 2.62× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,214.0 | 2,367.0 | 2.63× faster |
| Output reuse: fmin | 8 × 3, float64 | 499.2 | 189.7 | 2.63× faster |
| Arguments: index range | 512 × 3, float64 | 16,653.0 | 6,324.7 | 2.63× faster |
| int64 | scalar 1,024 | 191.2 | 72.4 | 2.64× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,649.0 | 1,381.0 | 2.64× faster |
| where(condition): 2d | 512 × 2 | 4,090.3 | 1,546.1 | 2.65× faster |
| Arguments: unique equal nan | 512 elements | 6,015.3 | 2,271.4 | 2.65× faster |
| arctan2 | 1,024 elements | 7,736.1 | 2,910.5 | 2.66× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,367.0 | 888.0 | 2.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,367.0 | 888.0 | 2.67× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,945.0 | 1,480.0 | 2.67× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,367.5 | 888.0 | 2.67× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,312.0 | 2,367.0 | 2.67× faster |
| Output reuse: maximum | 8 × 3, float64 | 479.2 | 179.7 | 2.67× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,367.0 | 887.0 | 2.67× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,367.0 | 887.0 | 2.67× faster |
| diag | 3 elements | 702.5 | 262.6 | 2.68× faster |
| sin out | 512 elements | 2,262.5 | 844.7 | 2.68× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,111.5 | 414.9 | 2.68× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,181.0 | 4,536.0 | 2.69× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,120.0 | 789.0 | 2.69× faster |
| integer abs | 3 elements, int64 | 238.5 | 88.7 | 2.69× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,452.0 | 1,282.0 | 2.69× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,668.0 | 988.0 | 2.70× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,269.0 | 838.0 | 2.71× faster |
| searchsorted | 1,024 elements | 8,611.3 | 3,177.0 | 2.71× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,877.0 | 692.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,874.0 | 690.0 | 2.72× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,547.4 | 569.0 | 2.72× faster |
| variable-count repeat | 512 elements, float64, contiguous | 9,665.5 | 3,551.0 | 2.72× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,416.5 | 887.5 | 2.72× faster |
| Output reuse: round | 8 × 3, float64 | 788.7 | 289.6 | 2.72× faster |
| count nonzero | 3 elements | 213.7 | 78.4 | 2.73× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,959.0 | 1,085.0 | 2.73× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,501.5 | 1,282.5 | 2.73× faster |
| cos | 1,024 elements | 4,141.6 | 1,513.5 | 2.74× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,213.0 | 2,269.0 | 2.74× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,356.3 | 859.5 | 2.74× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,287.9 | 469.2 | 2.74× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,174.0 | 791.0 | 2.75× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,169.5 | 789.0 | 2.75× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,339.0 | 1,578.0 | 2.75× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,170.0 | 789.0 | 2.75× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,170.0 | 789.0 | 2.75× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,170.0 | 789.0 | 2.75× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,170.0 | 789.0 | 2.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,170.0 | 789.0 | 2.75× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,170.0 | 789.0 | 2.75× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,170.0 | 789.0 | 2.75× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,174.0 | 790.0 | 2.75× faster |
| full | 1,024 elements | 631.1 | 228.7 | 2.76× faster |
| diag | 32 elements | 922.2 | 334.0 | 2.76× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,550.0 | 1,282.0 | 2.77× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,550.5 | 1,282.0 | 2.77× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,577.5 | 569.1 | 2.77× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,692.5 | 2,770.6 | 2.78× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,466.0 | 888.0 | 2.78× faster |
| sin | 1,024 elements | 3,876.4 | 1,394.1 | 2.78× faster |
| divmod | 3 elements | 562.7 | 202.2 | 2.78× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,846.0 | 1,380.5 | 2.79× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,846.0 | 1,380.5 | 2.79× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,304.0 | 1,184.0 | 2.79× faster |
| nonzero | 3 elements | 391.9 | 140.3 | 2.79× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,570.0 | 5,918.0 | 2.80× faster |
| Array method: any | 3 elements | 692.6 | 247.2 | 2.80× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,600.0 | 1,282.0 | 2.81× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,600.0 | 1,282.0 | 2.81× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 14,695.5 | 5,227.0 | 2.81× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,219.0 | 789.0 | 2.81× faster |
| vstack | 3 elements | 1,092.9 | 388.5 | 2.81× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,057.0 | 1,085.0 | 2.82× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,057.0 | 1,085.0 | 2.82× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,227.9 | 790.4 | 2.82× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,367.0 | 838.0 | 2.82× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,367.0 | 838.0 | 2.82× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,249.0 | 2,564.0 | 2.83× faster |
| Array method: prod | 3 elements | 428.0 | 151.3 | 2.83× faster |
| full like | 1,024 elements | 717.5 | 253.6 | 2.83× faster |
| transpose | 16 × 64 | 305.1 | 107.8 | 2.83× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,868.0 | 2,071.0 | 2.83× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,707.0 | 2,367.0 | 2.83× faster |
| array equal | 1,024 elements | 1,074.0 | 379.0 | 2.83× faster |
| all | 1,024 elements | 1,249.6 | 440.9 | 2.83× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,649.0 | 1,282.0 | 2.85× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,649.0 | 1,282.0 | 2.85× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,649.0 | 1,282.0 | 2.85× faster |
| sinh | 1,024 elements | 6,141.8 | 2,156.9 | 2.85× faster |
| Output reuse: not equal | 8 × 3, float64 | 484.2 | 169.8 | 2.85× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,797.0 | 1,331.5 | 2.85× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,917.5 | 2,071.5 | 2.86× faster |
| array equiv | 3 elements | 1,001.1 | 350.0 | 2.86× faster |
| transpose | 1 × 3 | 309.1 | 107.8 | 2.87× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,241.0 | 1,479.0 | 2.87× faster |
| Array protocol: iter | 3 int64 elements | 420.8 | 146.7 | 2.87× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 14,153.0 | 4,931.5 | 2.87× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,268.0 | 789.0 | 2.87× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,268.0 | 789.0 | 2.87× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,268.0 | 789.0 | 2.87× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,268.0 | 789.0 | 2.87× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,536.0 | 1,578.0 | 2.87× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,268.5 | 789.0 | 2.88× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,268.5 | 789.0 | 2.88× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,268.5 | 789.0 | 2.88× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,269.0 | 789.0 | 2.88× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,269.0 | 789.0 | 2.88× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,269.0 | 789.0 | 2.88× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,269.0 | 789.0 | 2.88× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,269.0 | 789.0 | 2.88× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,269.0 | 789.0 | 2.88× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,269.0 | 788.9 | 2.88× faster |
| Output reuse: equal | 8 × 3, float64 | 489.2 | 169.8 | 2.88× faster |
| Output reuse: less equal | 8 × 3, float64 | 489.2 | 169.8 | 2.88× faster |
| Output reuse: greater | 8 × 3, float64 | 489.2 | 169.8 | 2.88× faster |
| flatnonzero | 1,024 elements | 2,345.7 | 813.3 | 2.88× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,698.5 | 1,282.0 | 2.88× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,257.0 | 3,550.0 | 2.89× faster |
| Output reuse: sinh | 512 × 3, float64 | 8,860.6 | 3,065.0 | 2.89× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,803.1 | 622.4 | 2.90× faster |
| reshape | 1,024 elements | 503.3 | 173.7 | 2.90× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,865.0 | 988.0 | 2.90× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 2,865.0 | 988.0 | 2.90× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 373.3 | 128.6 | 2.90× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,614.1 | 1,242.9 | 2.91× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,156.0 | 1,085.0 | 2.91× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,156.0 | 1,085.0 | 2.91× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,608.0 | 2,269.0 | 2.91× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,452.0 | 1,184.0 | 2.92× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,452.0 | 1,183.5 | 2.92× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,523.0 | 4,622.4 | 2.93× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,657.5 | 2,269.0 | 2.93× faster |
| sort | 3 elements, non-monotonic | 510.3 | 173.7 | 2.94× faster |
| Output reuse: less | 8 × 3, float64 | 499.2 | 169.8 | 2.94× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,143.9 | 726.2 | 2.95× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,435.5 | 5,227.0 | 2.95× faster |
| Output reuse: sum | 512 × 3, float64 | 4,762.2 | 1,612.4 | 2.95× faster |
| stack | 1,024 elements | 1,713.5 | 580.1 | 2.95× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,353.5 | 1,134.0 | 2.96× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,002.0 | 2,367.0 | 2.96× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,594.0 | 2,564.0 | 2.96× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,153.2 | 389.3 | 2.96× faster |
| reshape | 3 elements | 500.8 | 168.8 | 2.97× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 14,646.5 | 4,931.0 | 2.97× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,460.0 | 2,170.0 | 2.98× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,756.0 | 2,268.0 | 2.98× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 14,400.0 | 4,833.0 | 2.98× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,180.6 | 395.2 | 2.99× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,151.6 | 718.9 | 2.99× faster |
| nonzero | 1,024 elements | 2,052.6 | 685.5 | 2.99× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,550.0 | 1,184.0 | 3.00× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,918.0 | 1,973.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,367.0 | 789.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,367.0 | 789.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,367.0 | 789.0 | 3.00× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,805.5 | 2,268.5 | 3.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,847.0 | 1,282.0 | 3.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,847.0 | 1,282.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,959.0 | 986.0 | 3.00× faster |
| Output reuse: clip | 8 × 3, float64 | 1,457.6 | 484.2 | 3.01× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,173.1 | 389.3 | 3.01× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 1,817.9 | 602.7 | 3.02× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,847.5 | 612.5 | 3.02× faster |
| random.randint | 1,024 elements | 8,149.9 | 2,700.6 | 3.02× faster |
| eye | 32 × 32 | 875.8 | 290.1 | 3.02× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,446.0 | 2,466.0 | 3.02× faster |
| Arguments: index range | 8 × 3, float64 | 1,267.9 | 419.3 | 3.02× faster |
| trace | 32 × 32 | 710.0 | 234.7 | 3.03× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,153.8 | 711.4 | 3.03× faster |
| eye | 2 × 2 | 643.1 | 212.2 | 3.03× faster |
| Output reuse: argmax | 512 × 3, float64 | 1,817.1 | 599.0 | 3.03× faster |
| int64 | scalar 3 | 216.7 | 71.4 | 3.04× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,452.0 | 1,134.0 | 3.04× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,608.0 | 2,170.0 | 3.05× faster |
| matmul | 3 elements | 430.4 | 141.2 | 3.05× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 3,013.0 | 988.0 | 3.05× faster |
| Array protocol: reversed | 1,024 int64 elements | 21,284.9 | 6,974.2 | 3.05× faster |
| Arguments: diff order axis | 512 × 3, float64 | 4,832.2 | 1,577.4 | 3.06× faster |
| ones | 1,024 elements | 734.9 | 239.6 | 3.07× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,926.6 | 627.4 | 3.07× faster |
| Array method: sum | 1,024 elements | 503.0 | 163.8 | 3.07× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,945.0 | 1,282.0 | 3.08× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,649.0 | 1,184.0 | 3.08× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,353.0 | 1,085.0 | 3.09× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,058.0 | 986.0 | 3.10× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,119.3 | 681.7 | 3.11× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,762.0 | 888.0 | 3.11× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,524.0 | 1,775.0 | 3.11× faster |
| Array protocol: iter | 1,024 int64 elements | 21,493.7 | 6,879.3 | 3.12× faster |
| Array protocol: repr | 1,024 int64 elements | 16,102.3 | 5,150.5 | 3.13× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,402.5 | 1,085.0 | 3.14× faster |
| Output reuse: radians | 512 × 3, float64 | 1,472.6 | 469.3 | 3.14× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,170.0 | 690.5 | 3.14× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,963.6 | 1,258.0 | 3.15× faster |
| squared distance | 1,024 elements | 1,240.4 | 391.9 | 3.17× faster |
| intp | scalar 1,024 | 194.7 | 61.4 | 3.17× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,263.0 | 1,973.0 | 3.17× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,312.0 | 1,973.0 | 3.20× faster |
| frombuffer.offset | 1,024 elements | 368.0 | 114.9 | 3.20× faster |
| frombuffer.offset | 3 elements | 374.0 | 116.4 | 3.21× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,788.2 | 553.3 | 3.23× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,847.0 | 1,184.0 | 3.25× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,564.0 | 789.0 | 3.25× faster |
| nanmin | 1,024 elements, finite/NaN | 1,695.1 | 520.3 | 3.26× faster |
| Arguments: std correction | 512 × 3, float64 | 14,197.0 | 4,352.9 | 3.26× faster |
| zeros like: dtype=bool | 8 elements | 711.4 | 217.4 | 3.27× faster |
| random.rand | 3 elements | 395.0 | 120.3 | 3.28× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,805.0 | 2,071.0 | 3.29× faster |
| stack | 3 elements | 1,267.6 | 385.6 | 3.29× faster |
| nanmax | 1,024 elements, finite/NaN | 1,720.1 | 521.3 | 3.30× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,509.5 | 1,972.5 | 3.30× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,093.0 | 1,233.0 | 3.32× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 298.6 | 89.9 | 3.32× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,945.0 | 1,184.0 | 3.33× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,438.0 | 1,331.5 | 3.33× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,945.0 | 1,183.0 | 3.33× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 511.8 | 153.0 | 3.35× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,594.0 | 2,268.5 | 3.35× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,304.0 | 986.0 | 3.35× faster |
| Arguments: searchsorted right | 8 elements | 668.9 | 199.6 | 3.35× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,572.4 | 469.2 | 3.35× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,636.0 | 1,381.0 | 3.36× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,649.0 | 1,085.0 | 3.36× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,649.5 | 1,085.0 | 3.36× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 639.0 | 189.7 | 3.37× faster |
| Output reuse: std | 512 × 3, float64 | 14,261.9 | 4,233.2 | 3.37× faster |
| diff | 1,024 elements | 1,520.8 | 451.4 | 3.37× faster |
| isneginf | 1,024 elements | 1,004.1 | 297.1 | 3.38× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 708.9 | 209.7 | 3.38× faster |
| flatnonzero | 3 elements | 706.5 | 208.7 | 3.39× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 525.0 | 155.0 | 3.39× faster |
| Array method: sum | 3 elements | 342.6 | 101.0 | 3.39× faster |
| cumprod | 1,024 elements | 3,780.2 | 1,109.2 | 3.41× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,705.0 | 1,086.5 | 3.41× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,044.0 | 1,184.0 | 3.42× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,043.5 | 1,183.5 | 3.42× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,044.0 | 1,183.0 | 3.42× faster |
| zeros like: dtype=int | 8 elements | 711.4 | 207.5 | 3.43× faster |
| where | 3 elements | 466.5 | 136.0 | 3.43× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,855.3 | 830.0 | 3.44× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,093.0 | 1,184.0 | 3.46× faster |
| Output reuse: argmin | 8 × 3, float64 | 828.7 | 239.6 | 3.46× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 501.1 | 144.5 | 3.47× faster |
| zeros like: dtype=float | 8 elements | 721.3 | 207.5 | 3.48× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,086.6 | 599.1 | 3.48× faster |
| broadcast arrays | 1,024 elements | 887.2 | 254.6 | 3.48× faster |
| matmul | 1,024 elements | 771.2 | 220.8 | 3.49× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 510.5 | 145.9 | 3.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,833.0 | 1,381.0 | 3.50× faster |
| linspace: dtype=float64 | 512 samples | 3,043.0 | 869.5 | 3.50× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,452.0 | 986.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,452.0 | 986.0 | 3.50× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,142.0 | 1,183.0 | 3.50× faster |
| 2D vector addition | indexed row, tuple as left operand | 513.7 | 146.5 | 3.51× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 517.2 | 147.1 | 3.52× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,088.2 | 309.5 | 3.52× faster |
| broadcast arrays | 3 elements | 894.2 | 254.1 | 3.52× faster |
| 3D vector addition | indexed row, tuple as left operand | 523.5 | 148.7 | 3.52× faster |
| Arguments: std dtype | 512 × 3, float64 | 14,281.8 | 4,048.5 | 3.53× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,958.0 | 838.5 | 3.53× faster |
| radians | 1,024 elements | 1,025.9 | 290.7 | 3.53× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 11,835.5 | 3,353.0 | 3.53× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 11,835.5 | 3,353.0 | 3.53× faster |
| integer operator.matmul | 3 elements, int64 | 437.0 | 123.8 | 3.53× faster |
| 2D vector addition | indexed row, tuple as right operand | 509.5 | 143.8 | 3.54× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,592.4 | 449.3 | 3.54× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,846.0 | 1,085.0 | 3.54× faster |
| ix  | 1,024 elements | 1,606.3 | 451.8 | 3.56× faster |
| positive | 1,024 elements | 601.0 | 168.8 | 3.56× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,811.0 | 789.0 | 3.56× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,196.4 | 614.1 | 3.58× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 506.8 | 141.0 | 3.59× faster |
| array equal | 3 elements | 807.9 | 224.2 | 3.60× faster |
| moveaxis | 16 × 64 | 1,969.2 | 545.7 | 3.61× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,407.7 | 389.4 | 3.62× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,407.7 | 389.3 | 3.62× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,083.3 | 299.5 | 3.62× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 521.5 | 143.2 | 3.64× faster |
| ix  | 3 elements | 1,556.4 | 426.9 | 3.65× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 523.6 | 143.5 | 3.65× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 531.1 | 145.5 | 3.65× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,600.0 | 986.0 | 3.65× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 517.3 | 141.6 | 3.65× faster |
| ones like | 1,024 elements | 867.8 | 237.2 | 3.66× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,340.0 | 1,184.0 | 3.67× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,521.5 | 415.0 | 3.67× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,030.3 | 553.3 | 3.67× faster |
| trace | 1 × 3 | 726.0 | 197.7 | 3.67× faster |
| diff | 3 elements | 1,294.7 | 352.5 | 3.67× faster |
| Arguments: var ddof | 512 × 3, float64 | 12,290.0 | 3,344.5 | 3.67× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 411.8 | 111.9 | 3.68× faster |
| Output reuse: mean | 512 × 3, float64 | 5,915.4 | 1,607.4 | 3.68× faster |
| Array method: any | 1,024 elements | 797.5 | 216.7 | 3.68× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 527.1 | 143.2 | 3.68× faster |
| vecdot | 3 elements | 353.0 | 95.9 | 3.68× faster |
| unique with inverse indices | 512 elements, int64, reversed | 9,813.5 | 2,663.0 | 3.69× faster |
| meshgrid | two 32-element vectors | 7,368.5 | 1,998.7 | 3.69× faster |
| distance | 1,024 elements | 1,613.4 | 436.2 | 3.70× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 519.0 | 140.3 | 3.70× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,299.0 | 1,973.0 | 3.70× faster |
| deg2rad | 1,024 elements | 1,074.3 | 289.8 | 3.71× faster |
| Arguments: full like shape | 8 × 3, float64 | 888.5 | 239.6 | 3.71× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,747.3 | 1,277.9 | 3.71× faster |
| Arguments: searchsorted right | 512 elements | 798.7 | 214.6 | 3.72× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,043.5 | 1,085.0 | 3.73× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 12,131.0 | 3,255.0 | 3.73× faster |
| where | 1,024 elements | 1,037.5 | 277.9 | 3.73× faster |
| argmax | 1,024 elements | 1,026.0 | 272.6 | 3.76× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,674.6 | 444.6 | 3.77× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,793.2 | 474.2 | 3.78× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 416.0 | 109.9 | 3.79× faster |
| broadcast shapes | 1,024 elements | 888.7 | 234.7 | 3.79× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 908.5 | 239.6 | 3.79× faster |
| add | 3 elements | 498.6 | 131.1 | 3.80× faster |
| 3D vector addition | indexed row, tuple as right operand | 530.2 | 139.1 | 3.81× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,843.8 | 1,008.4 | 3.81× faster |
| integer divide | 3 elements, int64 | 519.1 | 135.8 | 3.82× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 909.0 | 237.1 | 3.83× faster |
| 2D vector subtraction | existing row, tuple as left operand | 424.9 | 110.8 | 3.83× faster |
| rollaxis | 1 × 3 | 480.3 | 124.8 | 3.85× faster |
| broadcast shapes | 3 elements | 899.2 | 233.2 | 3.86× faster |
| Output reuse: argmax | 8 × 3, float64 | 808.7 | 209.6 | 3.86× faster |
| identity | 32 × 32 | 1,192.8 | 306.6 | 3.89× faster |
| rollaxis | 16 × 64 | 488.3 | 124.8 | 3.91× faster |
| fliplr | 1,024 elements | 277.6 | 70.9 | 3.92× faster |
| ravel multi index | 3 elements | 575.7 | 146.8 | 3.92× faster |
| hstack | 1,024 elements | 1,358.3 | 345.5 | 3.93× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 429.2 | 109.1 | 3.93× faster |
| 2D vector subtraction | existing row, tuple as right operand | 430.3 | 109.3 | 3.94× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,091.6 | 529.2 | 3.95× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 437.6 | 110.7 | 3.95× faster |
| linspace: dtype=int64 | 512 samples | 3,887.7 | 983.1 | 3.95× faster |
| Arguments: ones like shape | 8 × 3, float64 | 908.5 | 229.6 | 3.96× faster |
| Output reuse: nanmax | 512 × 3, float64 | 8,406.4 | 2,116.6 | 3.97× faster |
| moveaxis | 1 × 3 | 1,958.7 | 492.3 | 3.98× faster |
| take | 3 elements | 634.1 | 159.3 | 3.98× faster |
| Array method: all | 3 elements | 584.3 | 146.6 | 3.99× faster |
| 2D vector addition | existing row, tuple as left operand | 441.0 | 110.6 | 3.99× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,733.9 | 434.8 | 3.99× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 419.7 | 105.2 | 3.99× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,945.0 | 986.5 | 4.00× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,945.0 | 986.0 | 4.00× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,945.5 | 986.0 | 4.00× faster |
| 2D vector addition | existing row, tuple as right operand | 436.1 | 108.7 | 4.01× faster |
| fliplr | 3 elements | 283.1 | 70.4 | 4.02× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,063.4 | 1,008.3 | 4.03× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,830.7 | 701.5 | 4.04× faster |
| 3D vector subtraction | existing row, tuple as left operand | 449.6 | 111.2 | 4.04× faster |
| Output reuse: var | 512 × 3, float64 | 13,857.5 | 3,424.4 | 4.05× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,808.0 | 444.5 | 4.07× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 457.1 | 112.2 | 4.07× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,114.3 | 518.7 | 4.08× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,547.5 | 379.3 | 4.08× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,492.7 | 1,098.3 | 4.09× faster |
| linspace: endpoint=False | 512 samples | 2,712.1 | 662.0 | 4.10× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,044.0 | 986.0 | 4.10× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,311.9 | 563.1 | 4.11× faster |
| integer operator.true divide | 3 elements, int64 | 531.5 | 128.8 | 4.13× faster |
| 3D vector subtraction | existing row, tuple as right operand | 452.6 | 109.6 | 4.13× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,652.3 | 399.3 | 4.14× faster |
| identity | 2 × 2 | 953.1 | 230.2 | 4.14× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 441.3 | 106.5 | 4.14× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,280.2 | 790.4 | 4.15× faster |
| 3D vector addition | existing row, tuple as right operand | 453.8 | 109.1 | 4.16× faster |
| linspace: retstep=True | 512 samples | 3,003.5 | 721.2 | 4.16× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 28,296.1 | 6,792.4 | 4.17× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 455.8 | 109.4 | 4.17× faster |
| integer true divide | 3 elements, int64 | 515.2 | 122.7 | 4.20× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,081.7 | 1,203.1 | 4.22× faster |
| inner | 1,024 elements | 749.9 | 177.2 | 4.23× faster |
| linspace: dtype=bool | 512 samples | 3,566.6 | 839.8 | 4.25× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,962.4 | 3,284.6 | 4.25× faster |
| unique: return index | 512 elements | 8,042.2 | 1,887.0 | 4.26× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 28,706.1 | 6,713.4 | 4.28× faster |
| expand dims | 1,024 elements | 1,146.4 | 268.1 | 4.28× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,230.0 | 2,860.0 | 4.28× faster |
| expand dims | 3 elements | 1,147.9 | 268.1 | 4.28× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,051.8 | 1,178.1 | 4.29× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,457.7 | 339.4 | 4.29× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,467.6 | 339.5 | 4.32× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,452.4 | 335.9 | 4.32× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 25,826.1 | 5,908.2 | 4.37× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,392.9 | 998.4 | 4.40× faster |
| round | 1,024 elements | 806.8 | 183.1 | 4.41× faster |
| full like | 3 elements | 512.8 | 116.3 | 4.41× faster |
| cumsum | 1,024 elements | 3,783.6 | 857.8 | 4.41× faster |
| operator.matmul | 3 elements | 370.5 | 83.9 | 4.42× faster |
| isposinf | 1,024 elements | 1,322.6 | 299.1 | 4.42× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,372.7 | 309.5 | 4.44× faster |
| Arguments: var correction | 512 × 3, float64 | 13,827.5 | 3,105.0 | 4.45× faster |
| zeros like: dtype=float | 512 elements | 968.2 | 217.4 | 4.45× faster |
| dot | 1,024 elements | 685.4 | 153.8 | 4.46× faster |
| 3D vector addition | existing row, tuple as left operand | 500.9 | 111.3 | 4.50× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,692.3 | 1,038.3 | 4.52× faster |
| 2D vector cross product | pre-existing rows | 332.6 | 73.3 | 4.54× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,277.3 | 498.9 | 4.56× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 9,912.0 | 2,170.0 | 4.57× faster |
| vector norm: ord=1, axis=0 | 8 elements | 948.5 | 207.5 | 4.57× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,440.3 | 533.5 | 4.57× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 26,848.7 | 5,858.7 | 4.58× faster |
| broadcast to | 1,024 elements | 1,567.3 | 342.0 | 4.58× faster |
| zeros like: dtype=int | 512 elements | 997.8 | 217.4 | 4.59× faster |
| array | 1,024 elements | 17,698.6 | 3,834.3 | 4.62× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,326.7 | 503.9 | 4.62× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 6,784.0 | 1,462.7 | 4.64× faster |
| squared length | 1,024 elements | 699.3 | 150.0 | 4.66× faster |
| full | 3 elements | 417.4 | 89.4 | 4.67× faster |
| Output reuse: amax | 512 × 3, float64 | 8,136.8 | 1,737.2 | 4.68× faster |
| dot | 3 elements | 335.5 | 71.6 | 4.69× faster |
| clip | 1,024 elements | 1,642.6 | 350.0 | 4.69× faster |
| interp.unordered | 3 elements | 463.3 | 98.4 | 4.71× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,065.5 | 1,282.0 | 4.73× faster |
| ptp | 1,024 elements | 1,418.0 | 299.6 | 4.73× faster |
| rad2deg | 1,024 elements | 1,171.4 | 246.5 | 4.75× faster |
| 2D vector dot product | pre-existing rows | 354.8 | 74.5 | 4.76× faster |
| broadcast to | 3 elements | 1,568.3 | 329.0 | 4.77× faster |
| zeros like: dtype=bool | 512 elements | 899.0 | 187.7 | 4.79× faster |
| degrees | 1,024 elements | 1,184.6 | 246.9 | 4.80× faster |
| 3D vector dot product | pre-existing rows | 352.7 | 73.3 | 4.81× faster |
| operator.matmul | 1,024 elements | 742.4 | 153.8 | 4.83× faster |
| interp | 3 elements | 549.7 | 113.3 | 4.85× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,552.5 | 319.5 | 4.86× faster |
| argwhere | 1,024 elements | 3,045.6 | 623.3 | 4.89× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,317.9 | 269.5 | 4.89× faster |
| meshgrid | two 3-element vectors | 6,688.0 | 1,360.1 | 4.92× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,121.4 | 227.3 | 4.93× faster |
| Array method: mean | 1,024 elements | 1,497.6 | 303.1 | 4.94× faster |
| repeat | 3 elements | 649.1 | 130.8 | 4.96× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,809.0 | 1,367.8 | 4.98× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,452.0 | 690.0 | 5.00× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 6,873.9 | 1,357.8 | 5.06× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,509.5 | 1,282.0 | 5.08× faster |
| Output reuse: prod | 512 × 3, float64 | 4,323.0 | 848.6 | 5.09× faster |
| Array method: mean | 3 elements | 1,277.9 | 248.7 | 5.14× faster |
| Arguments: unique options | 512 elements | 14,346.7 | 2,765.5 | 5.19× faster |
| amax | 1,024 elements | 987.4 | 188.4 | 5.24× faster |
| Output reuse: nanmin | 512 × 3, float64 | 8,456.3 | 1,607.4 | 5.26× faster |
| amin | 1,024 elements | 1,014.5 | 191.3 | 5.30× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,805.0 | 1,282.0 | 5.31× faster |
| around | 1,024 elements | 901.9 | 169.8 | 5.31× faster |
| 2D vector squared length | pre-existing rows | 382.2 | 71.6 | 5.34× faster |
| argmin | 1,024 elements | 986.6 | 184.7 | 5.34× faster |
| inner | 3 elements | 421.9 | 78.9 | 5.35× faster |
| std | 1,024 elements | 5,615.5 | 1,043.5 | 5.38× faster |
| squared length | 3 elements | 368.4 | 68.2 | 5.40× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,078.2 | 199.6 | 5.40× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,121.4 | 207.5 | 5.40× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,868.0 | 1,085.0 | 5.41× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,411.0 | 1,184.0 | 5.41× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,136.8 | 573.0 | 5.47× faster |
| 3D vector squared length | pre-existing rows | 382.4 | 69.7 | 5.49× faster |
| hstack | 3 elements | 879.5 | 159.7 | 5.51× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,950.2 | 529.2 | 5.57× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,058.3 | 189.7 | 5.58× faster |
| unique: return index, return counts, return inverse | 512 elements | 15,931.4 | 2,845.4 | 5.60× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,662.7 | 474.2 | 5.62× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,098.2 | 194.7 | 5.64× faster |
| Array protocol: contains | 1,024 int64 elements | 1,117.6 | 198.1 | 5.64× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,078.3 | 189.7 | 5.68× faster |
| Output reuse: isneginf | 8 × 3, float64 | 908.5 | 159.8 | 5.69× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,298.0 | 1,282.0 | 5.69× faster |
| determinant | 32 × 32 | 5,673.7 | 994.5 | 5.71× faster |
| linalg.det | 32 × 32 | 5,725.0 | 1,003.3 | 5.71× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,213.0 | 1,085.0 | 5.73× faster |
| Arguments: index memoryview | 8 × 3, float64 | 918.5 | 159.8 | 5.75× faster |
| ones | 3 elements | 522.4 | 90.4 | 5.78× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,732.1 | 299.5 | 5.78× faster |
| random.uniform | 3 elements | 968.3 | 166.8 | 5.81× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,822.2 | 818.7 | 5.89× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,590.8 | 439.3 | 5.90× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,682.3 | 454.5 | 5.90× faster |
| Output reuse: prod | 8 × 3, float64 | 1,297.9 | 219.6 | 5.91× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,687.3 | 454.4 | 5.91× faster |
| Output reuse: any | 8 × 3, float64 | 1,387.7 | 234.6 | 5.92× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,594.5 | 1,282.0 | 5.92× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,595.0 | 1,282.0 | 5.92× faster |
| Output reuse: sum | 8 × 3, float64 | 1,367.7 | 229.6 | 5.96× faster |
| argmin | 3 elements | 718.5 | 120.3 | 5.97× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,108.2 | 184.7 | 6.00× faster |
| outer | 1,024 elements | 11,829.2 | 1,924.8 | 6.15× faster |
| Output reuse: amax | 8 × 3, float64 | 1,417.7 | 229.6 | 6.17× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 4,442.8 | 718.9 | 6.18× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,819.0 | 937.0 | 6.21× faster |
| diagflat | 32 elements | 2,418.6 | 388.4 | 6.23× faster |
| argmax | 3 elements | 741.9 | 118.3 | 6.27× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,322.8 | 209.6 | 6.31× faster |
| isclose | 1,024 elements | 9,540.5 | 1,507.4 | 6.33× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,904.0 | 1,085.0 | 6.36× faster |
| sum | 1,024 elements | 1,077.6 | 168.8 | 6.38× faster |
| unique: return index | 8 elements | 2,593.4 | 405.1 | 6.40× faster |
| Output reuse: all | 8 × 3, float64 | 1,342.8 | 209.6 | 6.41× faster |
| around | 3 elements | 677.7 | 105.4 | 6.43× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,825.6 | 434.8 | 6.50× faster |
| linspace: dtype=bool | 8 samples | 3,023.2 | 464.4 | 6.51× faster |
| Output reuse: amin | 512 × 3, float64 | 8,031.9 | 1,233.0 | 6.51× faster |
| linspace: dtype=int64 | 8 samples | 3,161.6 | 484.1 | 6.53× faster |
| zeros like | 1,024 elements | 863.0 | 131.9 | 6.54× faster |
| Output reuse: amin | 8 × 3, float64 | 1,437.7 | 219.6 | 6.55× faster |
| linspace: dtype=float64 | 8 samples | 2,539.1 | 385.3 | 6.59× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,150.5 | 1,085.0 | 6.59× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 9,707.0 | 1,472.1 | 6.59× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 9,761.3 | 1,472.1 | 6.63× faster |
| ones like | 3 elements | 648.6 | 96.9 | 6.69× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,176.3 | 1,516.6 | 6.71× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,298.0 | 1,085.0 | 6.73× faster |
| ravel multi index | 1,024 elements | 3,668.8 | 543.7 | 6.75× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,752.2 | 259.6 | 6.75× faster |
| diagflat | 3 elements | 2,144.0 | 317.6 | 6.75× faster |
| linspace: endpoint=False | 8 samples | 2,124.1 | 311.2 | 6.83× faster |
| round | 3 elements | 654.0 | 94.3 | 6.94× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,854.5 | 987.0 | 6.94× faster |
| linspace: array endpoints, axis=1 | 512 samples | 11,880.6 | 1,704.2 | 6.97× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 12,987.1 | 1,862.4 | 6.97× faster |
| outer | 3 elements | 1,071.0 | 153.3 | 6.99× faster |
| linspace | 1,024 elements | 2,941.6 | 420.0 | 7.00× faster |
| isneginf | 3 elements | 792.4 | 112.8 | 7.02× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,827.1 | 259.6 | 7.04× faster |
| argsort | 3 elements, non-monotonic | 790.9 | 112.3 | 7.04× faster |
| zeros like | 3 elements | 647.3 | 91.5 | 7.07× faster |
| interp.unordered | 1,024 elements | 35,861.1 | 5,043.8 | 7.11× faster |
| tile | 1,024 elements | 2,265.3 | 314.6 | 7.20× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,411.0 | 888.0 | 7.22× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,460.0 | 888.0 | 7.27× faster |
| ptp | 3 elements | 1,143.4 | 156.8 | 7.29× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,819.0 | 789.0 | 7.38× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,462.2 | 197.6 | 7.40× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,608.5 | 887.5 | 7.45× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,712.5 | 3,428.3 | 7.50× faster |
| unique with inverse indices | 8 elements, float64, reversed | 7,397.0 | 986.0 | 7.50× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,617.4 | 214.6 | 7.54× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,807.1 | 239.6 | 7.54× faster |
| prod | 3 elements | 925.7 | 121.3 | 7.63× faster |
| linspace: retstep=True | 8 samples | 2,662.6 | 345.8 | 7.70× faster |
| searchsorted | 3 elements | 612.6 | 79.4 | 7.72× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,854.5 | 888.0 | 7.72× faster |
| allclose | 1,024 elements | 10,841.1 | 1,393.0 | 7.78× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,164.5 | 789.0 | 7.81× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,952.3 | 3,403.6 | 7.92× faster |
| Arguments: interp period | 8 elements | 5,660.8 | 708.9 | 7.99× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,102.0 | 888.0 | 8.00× faster |
| cumprod | 3 elements | 908.4 | 113.1 | 8.03× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,218.4 | 3,127.0 | 8.06× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,411.0 | 789.0 | 8.13× faster |
| 2D vector squared distance | pre-existing rows | 611.8 | 74.4 | 8.22× faster |
| amax | 3 elements | 868.4 | 105.3 | 8.25× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,510.0 | 789.0 | 8.25× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,287.2 | 276.6 | 8.27× faster |
| squared distance | 3 elements | 586.4 | 70.3 | 8.34× faster |
| 3D vector squared distance | pre-existing rows | 612.3 | 73.4 | 8.34× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,316.8 | 276.7 | 8.37× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,608.0 | 789.0 | 8.38× faster |
| any | 3 elements | 1,109.4 | 131.8 | 8.42× faster |
| amin | 3 elements | 887.3 | 104.5 | 8.49× faster |
| nansum | 1,024 elements, finite/NaN | 4,019.3 | 464.8 | 8.65× faster |
| sum | 3 elements | 921.7 | 106.3 | 8.67× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,490.2 | 2,939.3 | 8.67× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,562.1 | 3,043.0 | 8.73× faster |
| isposinf | 3 elements | 995.6 | 113.8 | 8.75× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 25,485.2 | 2,904.7 | 8.77× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 26,497.9 | 2,964.0 | 8.94× faster |
| clip | 3 elements | 1,257.7 | 140.4 | 8.96× faster |
| cumsum | 3 elements | 988.6 | 109.8 | 9.00× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,066.0 | 2,934.3 | 9.22× faster |
| any | 1,024 elements | 1,232.3 | 133.3 | 9.24× faster |
| interp.periodic | 3 elements | 5,107.2 | 551.7 | 9.26× faster |
| linalg.norm | 3 elements | 718.6 | 77.6 | 9.26× faster |
| fabs | 1,024 elements | 1,798.4 | 194.2 | 9.26× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,856.9 | 199.7 | 9.30× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,956.8 | 209.6 | 9.34× faster |
| 2D vector length (norm) | pre-existing rows | 749.9 | 80.2 | 9.35× faster |
| Output reuse: mean | 8 × 3, float64 | 2,381.2 | 254.5 | 9.36× faster |
| 3D vector length (norm) | pre-existing rows | 755.8 | 80.2 | 9.42× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,645.8 | 279.5 | 9.47× faster |
| mean | 1,024 elements | 1,741.0 | 183.7 | 9.48× faster |
| roll | 1,024 elements | 4,119.1 | 432.9 | 9.52× faster |
| indices | 2 × 2 | 1,539.3 | 160.8 | 9.57× faster |
| Output reuse: any | 512 × 3, float64 | 4,517.7 | 469.2 | 9.63× faster |
| distance | 3 elements | 977.0 | 100.6 | 9.71× faster |
| 2D vector distance | pre-existing rows | 1,025.5 | 105.4 | 9.73× faster |
| all | 3 elements | 1,059.5 | 108.7 | 9.75× faster |
| 3D vector distance | pre-existing rows | 1,016.2 | 104.2 | 9.75× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 18,969.6 | 1,847.9 | 10.27× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,832.7 | 177.9 | 10.30× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,918.7 | 765.8 | 10.34× faster |
| sort | 1,024 elements, non-monotonic, repeated | 15,923.4 | 1,512.4 | 10.53× faster |
| cross | 1,024 × 3 | 16,630.7 | 1,563.6 | 10.64× faster |
| Output reuse: all | 512 × 3, float64 | 5,011.9 | 439.3 | 11.41× faster |
| Output reuse: var | 8 × 3, float64 | 5,281.4 | 459.3 | 11.50× faster |
| linalg.det | 3 × 3 | 1,393.2 | 120.0 | 11.61× faster |
| determinant | 3 × 3 | 1,401.4 | 120.1 | 11.67× faster |
| linspace | 3 elements | 2,301.4 | 189.8 | 12.13× faster |
| mean | 3 elements | 1,552.8 | 127.3 | 12.20× faster |
| Arguments: unique equal nan | 8 elements | 4,397.9 | 359.4 | 12.24× faster |
| normalize | 3 elements | 1,091.1 | 88.9 | 12.27× faster |
| argwhere | 3 elements | 1,327.4 | 107.5 | 12.35× faster |
| nansum | 3 elements, finite/NaN | 2,150.9 | 173.8 | 12.38× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,755.5 | 219.6 | 12.55× faster |
| 3D vector normalization | pre-existing rows | 1,167.2 | 91.7 | 12.73× faster |
| 2D vector normalization | pre-existing rows | 1,171.0 | 91.0 | 12.87× faster |
| random.randint | 3 elements | 2,435.5 | 187.8 | 12.97× faster |
| Output reuse: std | 8 × 3, float64 | 5,561.0 | 419.3 | 13.26× faster |
| unique: return counts | 8 elements | 4,851.1 | 365.6 | 13.27× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,485.9 | 2,045.1 | 13.44× faster |
| roll | 3 elements | 3,856.5 | 286.1 | 13.48× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,375.4 | 513.7 | 14.36× faster |
| tile | 3 elements | 1,955.2 | 133.8 | 14.61× faster |
| nanmax | 3 elements, finite/NaN | 1,595.7 | 107.8 | 14.80× faster |
| nanmin | 3 elements, finite/NaN | 1,600.2 | 107.9 | 14.83× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 26,828.9 | 1,803.1 | 14.88× faster |
| mean method: out | 512 × 4 × 3, float64 | 26,982.0 | 1,803.2 | 14.96× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,520.5 | 1,822.8 | 15.10× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,331.4 | 344.4 | 15.48× faster |
| Array protocol: contains | 3 int64 elements | 966.2 | 62.4 | 15.48× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,590.6 | 553.3 | 15.53× faster |
| sum method: out | 512 × 4 × 3, float64 | 24,813.3 | 1,575.8 | 15.75× faster |
| Arguments: unique options | 8 elements | 8,186.8 | 519.1 | 15.77× faster |
| Arguments: var dtype | 8 × 3, float64 | 4,787.2 | 299.5 | 15.98× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,306.4 | 329.4 | 16.11× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,635.9 | 339.4 | 16.61× faster |
| Arguments: std correction | 8 × 3, float64 | 5,710.7 | 339.4 | 16.83× faster |
| Arguments: var correction | 8 × 3, float64 | 5,381.3 | 309.5 | 17.39× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,186.6 | 1,501.7 | 17.44× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,406.2 | 1,383.2 | 18.37× faster |
| sum function: out | 512 × 4 × 3, float64 | 25,890.3 | 1,353.5 | 19.13× faster |
| Output reuse: ptp | 512 × 3, float64 | 15,160.4 | 718.8 | 21.09× faster |
| Arguments: array split axis | 512 × 3, float64 | 19,578.3 | 878.6 | 22.28× faster |
| std | 3 elements | 4,861.6 | 208.2 | 23.35× faster |
| unique | 3 elements | 5,278.0 | 201.9 | 26.14× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 18,240.4 | 609.0 | 29.95× faster |
| unique: axis=0, return counts | 512 × 2 | 130,755.6 | 4,287.8 | 30.49× faster |
| isclose | 3 elements | 7,830.4 | 245.2 | 31.93× faster |
| unique: axis=0, return index | 8 × 2 | 15,210.2 | 464.3 | 32.76× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 180,242.4 | 4,971.9 | 36.25× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 142,898.0 | 3,927.3 | 36.39× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 22,002.5 | 602.7 | 36.51× faster |
| unique: axis=0, return counts | 8 × 2 | 17,398.5 | 469.3 | 37.07× faster |
| unique: axis=0, return index | 512 × 2 | 135,473.2 | 3,532.0 | 38.36× faster |
| allclose | 3 elements | 8,962.8 | 120.8 | 74.20× faster |
| 3D vector cross product | pre-existing rows | 10,962.9 | 95.2 | 115.16× faster |
| Array protocol: repr | 3 int64 elements | 12,447.7 | 105.4 | 118.10× faster |
| cross | 3 elements | 10,544.0 | 81.7 | 129.06× faster |
| coplanar | 4 points | 12,439.5 | 49.9 | 249.29× faster |
| coplanar | 1,024 points | 655,309.9 | 869.6 | 753.58× faster |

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

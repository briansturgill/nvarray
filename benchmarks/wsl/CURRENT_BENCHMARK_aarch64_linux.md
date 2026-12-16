# nvarray full benchmark (aarch64, linux)

**2026-12-15 17:38 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1982/1997**
Median nvarray vs NumPy: **2.06× faster** · Average nvarray vs NumPy: **3.57× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Arguments: std correction **NumPy wins** | 512 × 3, float64 | 15,790.2 | 23,728.9 | 1.50× slower |
| Arguments: diff boundaries **NumPy wins** | 512 × 3, float64 | 15,868.6 | 22,859.8 | 1.44× slower |
| bitwise and **NumPy wins** | 1,024 elements | 467.7 | 671.2 | 1.44× slower |
| zeros **NumPy wins** | 1,024 elements | 188.3 | 236.8 | 1.26× slower |
| bitwise xor **NumPy wins** | 1,024 elements | 470.6 | 587.6 | 1.25× slower |
| Arguments: var correction **NumPy wins** | 512 × 3, float64 | 15,120.3 | 17,063.7 | 1.13× slower |
| Arguments: array copy **NumPy wins** | 8 × 3, float64 | 157.0 | 167.5 | 1.07× slower |
| Arguments: ones like shape **NumPy wins** | 512 × 3, float64 | 1,046.8 | 1,110.1 | 1.06× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 60.2 | 63.4 | 1.05× slower |
| mean method: out **NumPy wins** | 8 × 4 × 3, float64 | 2,378.4 | 2,464.0 | 1.04× slower |
| asarray **NumPy wins** | 3 elements | 59.2 | 61.3 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 61.3 | 63.4 | 1.03× slower |
| asarray **NumPy wins** | 1,024 elements | 60.8 | 61.8 | 1.02× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 52.8 | 52.9 | 1.00× slower |
| Output reuse: sqrt | 512 × 3, float64 | 733.0 | 733.0 | same speed |
| Array protocol: len | 3 int64 elements | 53.0 | 52.9 | 1.00× faster |
| Array method: tolist | 3 elements | 124.0 | 121.8 | 1.02× faster |
| Array method: tobytes | 1,024 elements | 198.2 | 193.1 | 1.03× faster |
| Arguments: array copy | 512 × 3, float64 | 178.0 | 172.7 | 1.03× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 84,829.4 | 81,159.1 | 1.05× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,102.5 | 1,052.5 | 1.05× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 71,154.9 | 67,084.7 | 1.06× faster |
| Arguments: asarray copy | 8 × 3, float64 | 178.0 | 167.5 | 1.06× faster |
| Arguments: asarray copy | 512 × 3, float64 | 178.0 | 167.5 | 1.06× faster |
| Arguments: astype copy | 8 × 3, float64 | 167.5 | 157.1 | 1.07× faster |
| Array method: transpose | 3 elements | 175.5 | 164.6 | 1.07× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,006.5 | 2,805.0 | 1.07× faster |
| Array method: tolist | 1,024 elements | 15,879.8 | 14,773.8 | 1.07× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,303.0 | 1,202.0 | 1.08× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,203.7 | 1,110.0 | 1.08× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 931.7 | 858.3 | 1.09× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,006.0 | 2,755.5 | 1.09× faster |
| Array method: transpose | 1,024 elements | 188.0 | 172.0 | 1.09× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,102.0 | 1,002.0 | 1.10× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,102.0 | 1,002.0 | 1.10× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,102.0 | 1,002.0 | 1.10× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,102.0 | 1,002.0 | 1.10× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,102.0 | 1,002.0 | 1.10× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,102.0 | 1,002.0 | 1.10× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,102.0 | 1,002.0 | 1.10× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,050.7 | 953.3 | 1.10× faster |
| Array protocol: reversed | 3 int64 elements | 260.9 | 235.0 | 1.11× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,002.0 | 902.0 | 1.11× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 908.0 | 807.0 | 1.13× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 70,160.6 | 62,241.8 | 1.13× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,191.7 | 1,056.0 | 1.13× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 56,841.3 | 50,171.7 | 1.13× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,318.5 | 2,916.0 | 1.14× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,206.0 | 2,805.5 | 1.14× faster |
| in-place power | 3 elements | 838.0 | 733.0 | 1.14× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,313.0 | 2,012.0 | 1.15× faster |
| interp | 1,024 elements | 3,168.1 | 2,736.8 | 1.16× faster |
| Output reuse: logical not | 8 × 3, float64 | 293.2 | 251.3 | 1.17× faster |
| Array method: tolist.rows | 3 × 3 float64 | 196.0 | 167.6 | 1.17× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,467.5 | 7,215.0 | 1.17× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,706.0 | 2,305.0 | 1.17× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,706.0 | 2,305.0 | 1.17× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,302.0 | 1,103.0 | 1.18× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,307.0 | 1,106.0 | 1.18× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,303.0 | 1,102.0 | 1.18× faster |
| Array method: tobytes | 3 elements | 95.1 | 80.4 | 1.18× faster |
| Arguments: astype copy | 512 × 3, float64 | 198.9 | 167.5 | 1.19× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,107.0 | 2,606.0 | 1.19× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,207.0 | 1,006.0 | 1.20× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,202.5 | 1,002.0 | 1.20× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 908.0 | 756.5 | 1.20× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 905.0 | 754.0 | 1.20× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 905.0 | 754.0 | 1.20× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,203.0 | 1,002.0 | 1.20× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,203.0 | 1,002.0 | 1.20× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 147.1 | 121.7 | 1.21× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,270.3 | 1,050.8 | 1.21× faster |
| atleast 1d | 1,024 elements | 184.9 | 152.4 | 1.21× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,806.0 | 2,305.0 | 1.22× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,806.0 | 2,305.0 | 1.22× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,403.0 | 1,152.5 | 1.22× faster |
| Arguments: transpose axes | 512 × 3, float64 | 408.3 | 335.0 | 1.22× faster |
| Array method: reshape | 1,024 elements | 157.5 | 128.9 | 1.22× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,106.0 | 905.0 | 1.22× faster |
| in-place power | 1,024 elements | 1,152.0 | 942.0 | 1.22× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,102.0 | 901.0 | 1.22× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 1,107.0 | 905.0 | 1.22× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,103.0 | 901.0 | 1.22× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,206.0 | 2,605.0 | 1.23× faster |
| Array method: prod | 1,024 elements | 1,409.3 | 1,136.5 | 1.24× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 10,107.0 | 8,146.0 | 1.24× faster |
| Arguments: fromiter count | 8 Python integers | 560.0 | 450.1 | 1.24× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,002.0 | 802.0 | 1.25× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 1,006.0 | 805.0 | 1.25× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 1,006.0 | 805.0 | 1.25× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 1,006.0 | 805.0 | 1.25× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,008.5 | 807.0 | 1.25× faster |
| fromiter | 1,024 elements | 13,295.8 | 10,638.4 | 1.25× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,514.0 | 2,011.5 | 1.25× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,252.5 | 1,002.0 | 1.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,257.0 | 1,005.5 | 1.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,002.0 | 801.0 | 1.25× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 847.8 | 675.1 | 1.26× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,420.0 | 2,716.0 | 1.26× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,407.0 | 2,705.0 | 1.26× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,207.0 | 955.5 | 1.26× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,403.0 | 1,103.0 | 1.27× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 733.0 | 576.0 | 1.27× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,408.0 | 1,106.0 | 1.27× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,408.0 | 1,106.0 | 1.27× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,403.0 | 1,102.0 | 1.27× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,403.0 | 1,102.0 | 1.27× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,403.0 | 1,102.0 | 1.27× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,403.0 | 1,102.0 | 1.27× faster |
| Output reuse: isinf | 512 × 3, float64 | 507.9 | 397.9 | 1.28× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 1,156.5 | 905.0 | 1.28× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 908.0 | 707.0 | 1.28× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 908.0 | 707.0 | 1.28× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 905.0 | 704.0 | 1.29× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 908.0 | 706.0 | 1.29× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 908.0 | 706.0 | 1.29× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 908.0 | 706.0 | 1.29× faster |
| 3D vector negation | pre-existing rows | 223.1 | 173.2 | 1.29× faster |
| Array method: ravel | 1,024 elements | 101.9 | 79.1 | 1.29× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 717.1 | 554.8 | 1.29× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,106.0 | 855.0 | 1.29× faster |
| in-place mod | 1,024 elements | 2,303.0 | 1,780.0 | 1.29× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,103.0 | 851.5 | 1.30× faster |
| atleast 1d | 3 elements | 197.5 | 152.4 | 1.30× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,508.0 | 2,706.0 | 1.30× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,303.0 | 1,005.0 | 1.30× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,307.0 | 1,006.0 | 1.30× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,307.0 | 1,006.0 | 1.30× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,311.0 | 1,009.0 | 1.30× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,307.0 | 1,005.9 | 1.30× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,302.0 | 1,002.0 | 1.30× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,302.0 | 1,002.0 | 1.30× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,303.0 | 1,002.5 | 1.30× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,311.5 | 1,009.0 | 1.30× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,302.5 | 1,002.0 | 1.30× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,302.5 | 1,002.0 | 1.30× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,303.0 | 1,002.0 | 1.30× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,303.0 | 1,002.0 | 1.30× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,303.0 | 1,002.0 | 1.30× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,303.0 | 1,002.0 | 1.30× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,303.0 | 1,002.0 | 1.30× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,303.0 | 1,002.0 | 1.30× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,303.0 | 1,002.0 | 1.30× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,303.0 | 1,002.0 | 1.30× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,303.0 | 1,002.0 | 1.30× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,303.0 | 1,002.0 | 1.30× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,307.0 | 1,005.0 | 1.30× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,307.0 | 1,005.0 | 1.30× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 9,956.0 | 7,643.5 | 1.30× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,503.0 | 1,152.5 | 1.30× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,017.0 | 2,313.0 | 1.30× faster |
| Arguments: fromiter count | 512 Python integers | 7,316.8 | 5,600.1 | 1.31× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,407.0 | 2,606.0 | 1.31× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,407.0 | 2,605.0 | 1.31× faster |
| add | 1,024 elements | 419.4 | 319.9 | 1.31× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 1,059.0 | 807.0 | 1.31× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 1,059.0 | 807.0 | 1.31× faster |
| integer mod | 1,024 elements, int64 | 1,561.3 | 1,184.5 | 1.32× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,453.0 | 1,102.0 | 1.32× faster |
| maximum | 1,024 elements | 416.5 | 314.4 | 1.32× faster |
| nvarray | 3 elements | 131.6 | 99.3 | 1.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,202.0 | 902.0 | 1.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,202.0 | 902.0 | 1.33× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,202.0 | 902.0 | 1.33× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,206.0 | 905.0 | 1.33× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,206.0 | 2,405.0 | 1.33× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,202.5 | 902.0 | 1.33× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,206.5 | 905.0 | 1.33× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,228.5 | 2,421.5 | 1.33× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,403.0 | 1,052.0 | 1.33× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 1,207.0 | 905.0 | 1.33× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,207.0 | 905.0 | 1.33× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,207.0 | 905.0 | 1.33× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,207.0 | 905.0 | 1.33× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,207.0 | 905.0 | 1.33× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,207.0 | 905.0 | 1.33× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,207.0 | 905.0 | 1.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,207.0 | 905.0 | 1.33× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,203.0 | 902.0 | 1.33× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,203.0 | 902.0 | 1.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,203.0 | 902.0 | 1.33× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,203.0 | 902.0 | 1.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,202.0 | 901.0 | 1.33× faster |
| divide | 1,024 elements | 437.9 | 326.9 | 1.34× faster |
| squeeze | 1 × 3 | 235.9 | 175.5 | 1.34× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,319.0 | 2,464.0 | 1.35× faster |
| multiply | 1,024 elements | 428.3 | 317.5 | 1.35× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,706.0 | 2,004.0 | 1.35× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,267.0 | 6,112.0 | 1.35× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,305.0 | 1,704.0 | 1.35× faster |
| subtract | 1,024 elements | 442.4 | 327.0 | 1.35× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,152.5 | 851.5 | 1.35× faster |
| Output reuse: remainder | 512 × 3, float64 | 6,387.7 | 4,712.3 | 1.36× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,509.0 | 1,107.0 | 1.36× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,503.0 | 1,102.0 | 1.36× faster |
| minimum | 1,024 elements | 429.3 | 314.1 | 1.37× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,615.0 | 1,911.0 | 1.37× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,459.5 | 3,256.5 | 1.37× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,106.0 | 805.0 | 1.37× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 1,106.0 | 805.0 | 1.37× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 1,109.0 | 807.0 | 1.37× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,329.0 | 2,422.0 | 1.37× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 12,752.1 | 9,277.4 | 1.37× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 1,106.0 | 804.5 | 1.37× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 1,106.0 | 804.5 | 1.37× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,319.0 | 2,414.0 | 1.37× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,307.0 | 2,405.0 | 1.38× faster |
| where(condition): 2d | 8 × 2 | 442.5 | 321.8 | 1.38× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,756.0 | 2,004.0 | 1.38× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 1,110.0 | 807.0 | 1.38× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 1,110.0 | 807.0 | 1.38× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 1,110.0 | 807.0 | 1.38× faster |
| where(condition): 1d | 8 elements | 331.9 | 241.3 | 1.38× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,106.0 | 804.0 | 1.38× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 1,106.0 | 804.0 | 1.38× faster |
| in-place floor divide | 3 elements | 1,152.0 | 837.0 | 1.38× faster |
| in-place mod | 3 elements | 1,152.0 | 837.0 | 1.38× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 8,417.0 | 6,113.0 | 1.38× faster |
| sqrt out | 512 elements | 512.9 | 372.1 | 1.38× faster |
| Arguments: take clip | 8 × 3, float64 | 722.3 | 523.3 | 1.38× faster |
| true divide | 1,024 elements | 472.3 | 341.6 | 1.38× faster |
| empty | 1,024 elements | 153.5 | 111.0 | 1.38× faster |
| Output reuse: divmod | 8 × 3, float64 | 754.0 | 544.5 | 1.38× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,816.0 | 1,311.0 | 1.39× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 8,417.0 | 6,062.5 | 1.39× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,257.0 | 905.0 | 1.39× faster |
| Output reuse: maximum | 512 × 3, float64 | 785.4 | 565.4 | 1.39× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 8,517.5 | 6,112.0 | 1.39× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,403.0 | 1,003.0 | 1.40× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,402.0 | 1,002.0 | 1.40× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,402.0 | 1,002.0 | 1.40× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,403.0 | 1,002.5 | 1.40× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,408.0 | 1,006.0 | 1.40× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,408.0 | 1,006.0 | 1.40× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,403.0 | 1,002.0 | 1.40× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,403.0 | 1,002.0 | 1.40× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,403.0 | 1,002.0 | 1.40× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,408.0 | 1,005.5 | 1.40× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,408.0 | 1,005.5 | 1.40× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,408.0 | 1,005.5 | 1.40× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,112.0 | 1,508.0 | 1.40× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 12,530.8 | 8,945.5 | 1.40× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,408.0 | 1,005.0 | 1.40× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,408.0 | 1,005.0 | 1.40× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,408.0 | 1,005.0 | 1.40× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,408.0 | 1,005.0 | 1.40× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,408.0 | 1,005.0 | 1.40× faster |
| vecdot | 1,024 elements | 717.6 | 511.6 | 1.40× faster |
| isinf | 1,024 elements | 364.0 | 259.3 | 1.40× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,186.7 | 844.8 | 1.40× faster |
| zeros | 3 elements | 125.2 | 89.1 | 1.41× faster |
| empty | 3 elements | 127.2 | 90.3 | 1.41× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 12,968.3 | 9,202.0 | 1.41× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,553.5 | 1,102.0 | 1.41× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,206.0 | 855.0 | 1.41× faster |
| flip | 3 elements | 298.2 | 210.9 | 1.41× faster |
| hypot | 1,024 elements | 4,003.0 | 2,830.7 | 1.41× faster |
| Output reuse: sign | 512 × 3, float64 | 1,036.7 | 733.0 | 1.41× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,790.9 | 5,508.2 | 1.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,703.0 | 1,203.0 | 1.42× faster |
| Output reuse: take | 8 × 3, float64 | 1,015.7 | 717.3 | 1.42× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,715.0 | 1,211.0 | 1.42× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,430.0 | 2,421.0 | 1.42× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,703.0 | 1,202.0 | 1.42× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,708.0 | 2,606.0 | 1.42× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,708.0 | 2,605.0 | 1.42× faster |
| flip | 1,024 elements | 300.7 | 210.9 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,002.0 | 701.5 | 1.43× faster |
| sqrt | 1,024 elements | 520.0 | 363.5 | 1.43× faster |
| arange | 1,024 elements | 593.6 | 414.6 | 1.43× faster |
| divmod | 1,024 elements | 4,666.4 | 3,251.6 | 1.44× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,152.5 | 802.0 | 1.44× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,305.0 | 1,603.5 | 1.44× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 481.7 | 335.1 | 1.44× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,313.0 | 1,609.0 | 1.44× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,313.0 | 1,609.0 | 1.44× faster |
| sign | 1,024 elements | 677.3 | 470.7 | 1.44× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,307.0 | 906.0 | 1.44× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,307.0 | 905.0 | 1.44× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,303.0 | 902.0 | 1.44× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,303.0 | 902.0 | 1.44× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,307.5 | 905.0 | 1.44× faster |
| nvarray | 1,024 elements | 198.8 | 137.6 | 1.44× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,308.0 | 905.0 | 1.45× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,303.0 | 901.5 | 1.45× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,303.0 | 901.5 | 1.45× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,303.0 | 901.5 | 1.45× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,303.0 | 901.0 | 1.45× faster |
| concatenate | 3 elements | 384.4 | 265.6 | 1.45× faster |
| Array method: reshape | 3 elements | 153.1 | 105.3 | 1.45× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 733.1 | 502.7 | 1.46× faster |
| Arguments: astype dtype | 512 × 3, float64 | 628.1 | 429.1 | 1.46× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,492.4 | 3,068.3 | 1.46× faster |
| concatenate | 1,024 elements | 715.5 | 488.2 | 1.47× faster |
| Output reuse: signbit | 512 × 3, float64 | 460.8 | 314.2 | 1.47× faster |
| integer floor divide | 1,024 elements, int64 | 1,125.9 | 767.1 | 1.47× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 753.6 | 512.9 | 1.47× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,078.2 | 732.8 | 1.47× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,160.5 | 3,507.0 | 1.47× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,612.4 | 1,774.0 | 1.47× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,585.6 | 1,076.7 | 1.47× faster |
| Output reuse: invert | 8 × 3, int64 | 293.2 | 199.0 | 1.47× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,408.0 | 955.5 | 1.47× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,403.0 | 952.0 | 1.47× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,419.0 | 2,313.0 | 1.48× faster |
| Output reuse: subtract | 512 × 3, float64 | 712.1 | 481.7 | 1.48× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,459.0 | 3,006.0 | 1.48× faster |
| Output reuse: isnan | 512 × 3, float64 | 513.1 | 345.5 | 1.49× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,549.0 | 3,732.5 | 1.49× faster |
| var | 1,024 elements | 5,317.0 | 3,573.6 | 1.49× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,308.4 | 879.3 | 1.49× faster |
| arctan | 1,024 elements | 3,444.9 | 2,313.9 | 1.49× faster |
| Arguments: take wrap | 8 × 3, float64 | 764.1 | 512.9 | 1.49× faster |
| integer remainder | 1,024 elements, int64 | 1,615.9 | 1,083.7 | 1.49× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,308.1 | 1,544.6 | 1.49× faster |
| Array method: ravel | 3 elements | 116.9 | 78.2 | 1.49× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,833.0 | 3,897.0 | 1.50× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,202.0 | 802.0 | 1.50× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,508.0 | 1,006.0 | 1.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,270.0 | 1,514.0 | 1.50× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,202.5 | 802.0 | 1.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,207.0 | 805.0 | 1.50× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,207.0 | 805.0 | 1.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,207.0 | 805.0 | 1.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,207.0 | 805.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,207.0 | 805.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,207.0 | 805.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,207.0 | 805.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,207.0 | 805.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,207.0 | 805.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,207.0 | 805.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,207.0 | 805.0 | 1.50× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,352.5 | 902.0 | 1.50× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 3,017.0 | 2,012.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 908.0 | 605.5 | 1.50× faster |
| Output reuse: equal | 512 × 3, float64 | 565.4 | 377.0 | 1.50× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 863.9 | 576.0 | 1.50× faster |
| Output reuse: add | 512 × 3, float64 | 722.5 | 481.7 | 1.50× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,203.0 | 802.0 | 1.50× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,509.0 | 1,006.0 | 1.50× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,509.0 | 1,006.0 | 1.50× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,168.0 | 2,112.0 | 1.50× faster |
| in-place bitwise xor | 3 elements | 942.0 | 628.0 | 1.50× faster |
| in-place left shift | 3 elements | 942.0 | 628.0 | 1.50× faster |
| in-place right shift | 3 elements | 942.0 | 628.0 | 1.50× faster |
| Output reuse: log2 | 8 × 3, float64 | 424.1 | 282.7 | 1.50× faster |
| sin out | 8 elements | 301.7 | 201.1 | 1.50× faster |
| random.seed | seed value | 1,214.7 | 809.6 | 1.50× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,659.5 | 1,106.0 | 1.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,508.0 | 1,005.0 | 1.50× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,508.0 | 1,005.0 | 1.50× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,358.0 | 905.0 | 1.50× faster |
| in-place right shift | 1,024 elements | 1,256.0 | 837.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,211.0 | 807.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,211.0 | 807.0 | 1.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,207.0 | 804.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,207.0 | 804.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,207.0 | 804.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,207.0 | 804.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,207.0 | 804.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,207.0 | 804.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,207.1 | 804.0 | 1.50× faster |
| unique | 1,024 elements | 7,714.4 | 5,131.5 | 1.50× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,087.9 | 2,051.6 | 1.51× faster |
| var | 3 elements | 4,596.9 | 3,046.5 | 1.51× faster |
| float64 | scalar 1,024 | 124.2 | 82.3 | 1.51× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,904.4 | 2,585.5 | 1.51× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,649.0 | 3,733.0 | 1.51× faster |
| Output reuse: greater equal | 512 × 3, float64 | 570.7 | 377.0 | 1.51× faster |
| frombuffer.writable | 3 elements | 182.0 | 120.2 | 1.51× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 3,985.0 | 2,623.0 | 1.52× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,657.5 | 2,405.0 | 1.52× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,657.5 | 2,405.0 | 1.52× faster |
| integer equal | 1,024 elements, int64 | 393.4 | 258.6 | 1.52× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,618.0 | 5,662.0 | 1.52× faster |
| random.rand | 1,024 elements | 3,695.5 | 2,427.4 | 1.52× faster |
| float64 | scalar 3 | 124.7 | 81.8 | 1.52× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,529.2 | 4,937.4 | 1.52× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 3,067.0 | 2,011.0 | 1.53× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,916.0 | 1,911.0 | 1.53× faster |
| Array method: copy | 3 elements | 164.2 | 107.6 | 1.53× faster |
| Output reuse: less | 512 × 3, float64 | 575.9 | 377.0 | 1.53× faster |
| Output reuse: less equal | 512 × 3, float64 | 575.9 | 377.0 | 1.53× faster |
| array | 3 elements | 226.7 | 148.4 | 1.53× faster |
| integer greater | 1,024 elements, int64 | 363.6 | 237.6 | 1.53× faster |
| iterable | 3 elements | 95.8 | 62.3 | 1.54× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,004.0 | 1,303.0 | 1.54× faster |
| deg2rad | 3 elements | 205.9 | 133.7 | 1.54× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,858.0 | 2,505.0 | 1.54× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 411.7 | 267.3 | 1.54× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,710.0 | 1,110.0 | 1.54× faster |
| integer greater equal | 1,024 elements, int64 | 383.6 | 248.4 | 1.54× faster |
| operator.divmod | 1,024 elements | 1,841.1 | 1,192.1 | 1.54× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 5,129.0 | 3,319.0 | 1.55× faster |
| bincount | 3 elements | 242.9 | 157.1 | 1.55× faster |
| iterable | 1,024 elements | 95.7 | 61.8 | 1.55× faster |
| equal | 1,024 elements | 386.4 | 249.4 | 1.55× faster |
| mod | 1,024 elements | 4,417.2 | 2,850.6 | 1.55× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,408.0 | 906.0 | 1.55× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,408.0 | 906.0 | 1.55× faster |
| in-place bitwise and | 1,024 elements | 1,465.0 | 942.0 | 1.56× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,403.0 | 902.0 | 1.56× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,403.0 | 902.0 | 1.56× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,403.0 | 902.0 | 1.56× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,403.0 | 902.0 | 1.56× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,403.0 | 902.0 | 1.56× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,403.0 | 902.0 | 1.56× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,403.0 | 902.0 | 1.56× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,403.0 | 902.0 | 1.56× faster |
| Arguments: bincount weights | 512 elements | 879.3 | 565.3 | 1.56× faster |
| Output reuse: round | 512 × 3, float64 | 1,026.3 | 659.7 | 1.56× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,408.0 | 905.0 | 1.56× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,816.0 | 1,810.0 | 1.56× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,408.0 | 905.0 | 1.56× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,408.0 | 905.0 | 1.56× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,408.0 | 905.0 | 1.56× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,408.0 | 905.0 | 1.56× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,408.0 | 905.0 | 1.56× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,408.0 | 905.0 | 1.56× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,408.0 | 905.0 | 1.56× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,408.0 | 905.0 | 1.56× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,408.0 | 905.0 | 1.56× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,408.0 | 905.0 | 1.56× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,408.0 | 905.0 | 1.56× faster |
| pow | 3 elements | 254.6 | 163.6 | 1.56× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,403.0 | 901.5 | 1.56× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,403.0 | 901.0 | 1.56× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,818.0 | 5,661.5 | 1.56× faster |
| Arguments: empty like shape | 512 × 3, float64 | 408.2 | 261.8 | 1.56× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,655.5 | 1,703.0 | 1.56× faster |
| remainder | 1,024 elements | 4,679.5 | 3,000.1 | 1.56× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,257.0 | 805.0 | 1.56× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,848.3 | 1,822.1 | 1.56× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,257.0 | 804.0 | 1.56× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 9,870.5 | 6,313.0 | 1.56× faster |
| Output reuse: log1p | 8 × 3, float64 | 450.3 | 288.0 | 1.56× faster |
| radians | 3 elements | 208.6 | 133.4 | 1.56× faster |
| in-place floor divide | 1,024 elements | 1,884.0 | 1,204.0 | 1.56× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,419.5 | 6,012.0 | 1.57× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 15,135.5 | 9,654.5 | 1.57× faster |
| in-place bitwise and | 3 elements | 1,151.0 | 733.0 | 1.57× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 9,956.0 | 6,336.0 | 1.57× faster |
| Output reuse: trunc | 8 × 3, float64 | 345.6 | 219.9 | 1.57× faster |
| Output reuse: abs | 512 × 3, float64 | 460.8 | 293.2 | 1.57× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,106.5 | 704.0 | 1.57× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,106.5 | 704.0 | 1.57× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 1,110.0 | 706.0 | 1.57× faster |
| not equal | 1,024 elements | 404.3 | 257.1 | 1.57× faster |
| Output reuse: vecdot | 8 × 3, float64 | 544.5 | 345.5 | 1.58× faster |
| add | 3 elements | 232.9 | 147.7 | 1.58× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 429.2 | 272.1 | 1.58× faster |
| Output reuse: fabs | 8 × 3, float64 | 314.1 | 199.0 | 1.58× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,006.0 | 1,904.0 | 1.58× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,006.5 | 1,904.0 | 1.58× faster |
| Array method: astype | 1,024 elements | 440.5 | 278.9 | 1.58× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,571.0 | 7,945.0 | 1.58× faster |
| mod | 3 elements | 245.6 | 155.2 | 1.58× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,917.0 | 1,211.0 | 1.58× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,808.0 | 2,405.0 | 1.58× faster |
| Array method: copy | 1,024 elements | 303.7 | 191.8 | 1.58× faster |
| take | 1,024 elements | 1,293.6 | 816.8 | 1.58× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,863.2 | 3,700.9 | 1.58× faster |
| remainder | 3 elements | 259.4 | 163.7 | 1.58× faster |
| count nonzero | 1,024 elements | 489.2 | 308.7 | 1.58× faster |
| integer less | 1,024 elements, int64 | 381.5 | 240.6 | 1.59× faster |
| greater | 1,024 elements | 387.3 | 244.1 | 1.59× faster |
| Array method: flatten | 3 elements | 169.2 | 106.6 | 1.59× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,706.0 | 1,704.0 | 1.59× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,706.0 | 1,704.0 | 1.59× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,706.0 | 1,704.0 | 1.59× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,706.0 | 1,704.0 | 1.59× faster |
| multiply | 3 elements | 233.2 | 146.8 | 1.59× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,706.0 | 1,703.0 | 1.59× faster |
| less | 1,024 elements | 390.4 | 245.6 | 1.59× faster |
| Output reuse: degrees | 8 × 3, float64 | 366.5 | 230.4 | 1.59× faster |
| floor divide | 1,024 elements | 4,477.6 | 2,813.9 | 1.59× faster |
| power | 3 elements | 255.7 | 160.6 | 1.59× faster |
| subtract | 3 elements | 251.9 | 158.2 | 1.59× faster |
| Output reuse: floor | 512 × 3, float64 | 534.0 | 335.1 | 1.59× faster |
| frombuffer.writable | 1,024 elements | 192.5 | 120.7 | 1.59× faster |
| Output reuse: fmin | 512 × 3, float64 | 785.3 | 492.2 | 1.60× faster |
| greater equal | 1,024 elements | 397.2 | 248.7 | 1.60× faster |
| degrees | 3 elements | 209.5 | 131.1 | 1.60× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,210.0 | 756.5 | 1.60× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 4,842.0 | 3,026.0 | 1.60× faster |
| round.decimals | 1,024 elements | 2,074.0 | 1,296.1 | 1.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,207.0 | 754.0 | 1.60× faster |
| integer operator.equal | 1,024 elements, int64 | 415.7 | 259.2 | 1.60× faster |
| integer divmod | 1,024 elements, int64 | 1,839.6 | 1,146.1 | 1.61× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 3,068.0 | 1,911.0 | 1.61× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,347.0 | 3,329.0 | 1.61× faster |
| Output reuse: negative | 512 × 3, float64 | 471.2 | 293.2 | 1.61× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,505.0 | 1,553.0 | 1.61× faster |
| integer not equal | 1,024 elements, int64 | 419.3 | 259.9 | 1.61× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,112.0 | 1,307.0 | 1.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,112.0 | 1,307.0 | 1.62× faster |
| Output reuse: minimum | 512 × 3, float64 | 795.8 | 492.2 | 1.62× faster |
| integer operator.greater | 1,024 elements, int64 | 422.0 | 261.0 | 1.62× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,709.0 | 1,056.0 | 1.62× faster |
| Output reuse: square | 512 × 3, float64 | 534.0 | 329.9 | 1.62× faster |
| Output reuse: radians | 8 × 3, float64 | 356.0 | 219.9 | 1.62× faster |
| integer operator.less | 1,024 elements, int64 | 421.5 | 260.0 | 1.62× faster |
| unique with inverse indices | 512 elements, float64, reversed | 10,722.5 | 6,614.0 | 1.62× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,302.0 | 802.0 | 1.62× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,302.0 | 802.0 | 1.62× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,307.0 | 805.0 | 1.62× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,307.0 | 805.0 | 1.62× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,307.0 | 805.0 | 1.62× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,302.5 | 802.0 | 1.62× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,302.5 | 802.0 | 1.62× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,615.0 | 1,610.0 | 1.62× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,169.0 | 7,492.0 | 1.62× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,303.0 | 802.0 | 1.62× faster |
| isnan | 1,024 elements | 367.7 | 226.3 | 1.62× faster |
| Output reuse: concatenate | 8 × 3, float64 | 612.6 | 377.0 | 1.62× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 408.2 | 251.2 | 1.62× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,307.0 | 804.0 | 1.63× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,307.0 | 804.0 | 1.63× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,312.0 | 807.0 | 1.63× faster |
| less equal | 1,024 elements | 401.5 | 246.8 | 1.63× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 9,252.5 | 5,682.0 | 1.63× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,409.0 | 2,706.0 | 1.63× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,245.7 | 764.2 | 1.63× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,106.0 | 1,904.0 | 1.63× faster |
| signbit | 1,024 elements | 337.3 | 206.4 | 1.63× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,411.0 | 3,307.0 | 1.64× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 472.5 | 288.7 | 1.64× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,956.0 | 1,804.0 | 1.64× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 10,962.0 | 6,688.0 | 1.64× faster |
| Output reuse: expm1 | 8 × 3, float64 | 429.4 | 261.8 | 1.64× faster |
| Output reuse: greater | 512 × 3, float64 | 575.9 | 350.8 | 1.64× faster |
| Output reuse: right shift | 8 × 3, int64 | 481.7 | 293.2 | 1.64× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,015.7 | 617.9 | 1.64× faster |
| integer less equal | 1,024 elements, int64 | 385.3 | 234.3 | 1.64× faster |
| integer operator.less equal | 1,024 elements, int64 | 425.7 | 258.7 | 1.65× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,816.0 | 1,710.0 | 1.65× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,816.0 | 1,710.0 | 1.65× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,805.5 | 1,703.5 | 1.65× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,825.0 | 1,715.0 | 1.65× faster |
| Arguments: bincount weights | 8 elements | 439.7 | 266.9 | 1.65× faster |
| atleast 2d | 1,024 elements | 385.0 | 233.6 | 1.65× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,318.0 | 2,011.0 | 1.65× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,307.0 | 2,004.0 | 1.65× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,904.0 | 1,152.0 | 1.65× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,117.0 | 4,910.0 | 1.65× faster |
| fmin | 1,024 elements | 461.8 | 279.3 | 1.65× faster |
| left shift | 1,024 elements | 488.9 | 295.5 | 1.65× faster |
| 3D vector subtraction | pre-existing rows | 246.4 | 148.9 | 1.65× faster |
| Output reuse: log | 512 × 3, float64 | 5,461.0 | 3,298.6 | 1.66× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,908.0 | 2,355.0 | 1.66× faster |
| Arguments: sort descending | 512 × 3, float64 | 7,243.5 | 4,359.7 | 1.66× faster |
| Array method: flatten | 1,024 elements | 315.6 | 189.8 | 1.66× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,705.0 | 5,833.0 | 1.66× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,006.0 | 1,804.0 | 1.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,508.0 | 905.0 | 1.67× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,507.0 | 2,104.5 | 1.67× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,511.0 | 3,307.0 | 1.67× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,008.0 | 2,405.0 | 1.67× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,514.0 | 1,508.0 | 1.67× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,509.0 | 905.0 | 1.67× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 8,217.0 | 4,910.0 | 1.67× faster |
| bitwise or | 1,024 elements | 451.3 | 269.5 | 1.67× faster |
| empty like | 1,024 elements | 202.2 | 120.5 | 1.68× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,363.0 | 1,408.0 | 1.68× faster |
| Output reuse: left shift | 8 × 3, int64 | 492.2 | 293.2 | 1.68× faster |
| square | 1,024 elements | 393.9 | 234.6 | 1.68× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,732.5 | 2,220.0 | 1.68× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,708.0 | 2,204.0 | 1.68× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,609.0 | 956.0 | 1.68× faster |
| trunc | 3 elements | 240.9 | 143.1 | 1.68× faster |
| Output reuse: signbit | 8 × 3, float64 | 335.1 | 199.0 | 1.68× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,609.5 | 955.5 | 1.68× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,560.5 | 3,298.6 | 1.69× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,716.0 | 1,609.5 | 1.69× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 565.5 | 335.1 | 1.69× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,362.0 | 807.0 | 1.69× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,362.0 | 807.0 | 1.69× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,716.0 | 1,609.0 | 1.69× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,716.0 | 1,609.0 | 1.69× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,706.0 | 1,603.0 | 1.69× faster |
| Arguments: tobytes order | 8 × 3, float64 | 282.6 | 167.4 | 1.69× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,438.9 | 1,444.5 | 1.69× faster |
| around.decimals | 1,024 elements | 2,082.5 | 1,232.8 | 1.69× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 12,068.0 | 7,140.0 | 1.69× faster |
| integer subtract | 1,024 elements, int64 | 459.8 | 271.9 | 1.69× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,409.0 | 2,606.0 | 1.69× faster |
| trunc | 1,024 elements | 399.0 | 235.4 | 1.69× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,021.0 | 5,912.0 | 1.70× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,908.0 | 2,305.0 | 1.70× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,908.0 | 2,305.0 | 1.70× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,908.0 | 2,304.5 | 1.70× faster |
| arcsinh | 1,024 elements | 6,862.9 | 4,046.8 | 1.70× faster |
| sqrt out | 8 elements | 281.6 | 166.0 | 1.70× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,632.0 | 3,319.0 | 1.70× faster |
| pow | 1,024 elements | 6,558.7 | 3,864.9 | 1.70× faster |
| integer multiply | 1,024 elements, int64 | 591.2 | 348.2 | 1.70× faster |
| prod | 1,024 elements | 1,968.9 | 1,158.1 | 1.70× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,407.5 | 2,004.0 | 1.70× faster |
| Output reuse: sign | 8 × 3, float64 | 356.1 | 209.4 | 1.70× faster |
| fmin.different | 1,024 elements | 417.4 | 245.3 | 1.70× faster |
| operator.xor | 1,024 elements | 469.3 | 275.7 | 1.70× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 481.7 | 282.8 | 1.70× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 481.7 | 282.7 | 1.70× faster |
| Array protocol: unpickle | 3 int64 elements | 2,492.6 | 1,461.5 | 1.71× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,108.0 | 2,405.0 | 1.71× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,108.5 | 2,405.0 | 1.71× faster |
| log2 | 1,024 elements | 3,543.7 | 2,071.5 | 1.71× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,202.0 | 702.0 | 1.71× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,202.0 | 702.0 | 1.71× faster |
| fmin | 3 elements | 267.3 | 156.1 | 1.71× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,210.0 | 706.5 | 1.71× faster |
| in-place bitwise xor | 1,024 elements | 1,256.0 | 733.0 | 1.71× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,413.0 | 1,408.0 | 1.71× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,210.0 | 706.0 | 1.71× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,405.0 | 1,403.0 | 1.71× faster |
| fmax | 3 elements | 269.3 | 157.1 | 1.71× faster |
| Output reuse: isfinite | 512 × 3, float64 | 502.7 | 293.2 | 1.71× faster |
| in-place left shift | 1,024 elements | 1,255.9 | 732.5 | 1.71× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,210.5 | 706.0 | 1.71× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,210.5 | 706.0 | 1.71× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,608.0 | 2,104.0 | 1.71× faster |
| power | 1,024 elements | 6,967.8 | 4,063.1 | 1.71× faster |
| logical xor | 1,024 elements | 856.0 | 499.1 | 1.72× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,211.0 | 706.0 | 1.72× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,211.0 | 706.0 | 1.72× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,203.0 | 701.0 | 1.72× faster |
| square | 3 elements | 253.0 | 147.2 | 1.72× faster |
| Arguments: transpose axes | 8 × 3, float64 | 486.7 | 282.7 | 1.72× faster |
| Arguments: astype dtype | 8 × 3, float64 | 261.7 | 151.8 | 1.72× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,469.5 | 2,012.0 | 1.72× faster |
| operator.floordiv | 1,024 elements | 1,202.0 | 697.0 | 1.72× faster |
| copysign | 3 elements | 260.8 | 151.1 | 1.73× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 397.9 | 230.4 | 1.73× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,714.6 | 4,459.2 | 1.73× faster |
| Output reuse: multiply | 512 × 3, float64 | 706.8 | 408.4 | 1.73× faster |
| fabs | 3 elements | 249.3 | 144.0 | 1.73× faster |
| Output reuse: arctan | 8 × 3, float64 | 408.4 | 235.6 | 1.73× faster |
| integer operator.subtract | 1,024 elements, int64 | 462.9 | 266.8 | 1.74× faster |
| log1p | 1,024 elements | 4,731.0 | 2,725.8 | 1.74× faster |
| 3D vector component-wise multiplication | pre-existing rows | 247.4 | 142.4 | 1.74× faster |
| Output reuse: floor | 8 × 3, float64 | 345.6 | 198.9 | 1.74× faster |
| Output reuse: rint | 8 × 3, float64 | 345.6 | 198.9 | 1.74× faster |
| Arguments: empty like shape | 8 × 3, float64 | 382.1 | 219.8 | 1.74× faster |
| integer operator.not equal | 1,024 elements, int64 | 410.4 | 235.7 | 1.74× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,706.0 | 1,553.5 | 1.74× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,706.0 | 1,553.5 | 1.74× faster |
| divide | 3 elements | 212.2 | 121.8 | 1.74× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,706.0 | 1,553.0 | 1.74× faster |
| integer minimum | 1,024 elements, int64 | 410.3 | 235.2 | 1.74× faster |
| fromiter | 3 elements | 426.5 | 244.4 | 1.75× faster |
| log | 1,024 elements | 3,749.7 | 2,147.5 | 1.75× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,724.5 | 6,714.0 | 1.75× faster |
| indices | 32 × 32 | 2,242.6 | 1,284.1 | 1.75× faster |
| right shift | 1,024 elements | 566.2 | 323.9 | 1.75× faster |
| 2D vector component-wise multiplication | pre-existing rows | 246.7 | 141.1 | 1.75× faster |
| floor divide | 3 elements | 245.2 | 140.2 | 1.75× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,408.0 | 805.0 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,824.0 | 1,614.0 | 1.75× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,412.0 | 807.0 | 1.75× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,412.0 | 807.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,112.0 | 1,207.0 | 1.75× faster |
| operator.left shift | 1,024 elements | 517.3 | 295.6 | 1.75× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,418.0 | 4,810.0 | 1.75× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,408.0 | 804.5 | 1.75× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,407.5 | 804.0 | 1.75× faster |
| integer operator.multiply | 1,024 elements, int64 | 601.9 | 343.6 | 1.75× faster |
| floor | 1,024 elements | 345.6 | 197.0 | 1.75× faster |
| Arguments: take clip | 512 × 3, float64 | 1,983.5 | 1,130.5 | 1.75× faster |
| integer operator.greater equal | 1,024 elements, int64 | 421.4 | 240.1 | 1.76× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,916.0 | 1,659.5 | 1.76× faster |
| isfinite | 1,024 elements | 353.5 | 201.1 | 1.76× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 5,129.0 | 2,916.0 | 1.76× faster |
| arctan2 | 3 elements | 232.2 | 131.8 | 1.76× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,771.5 | 6,113.0 | 1.76× faster |
| rad2deg | 3 elements | 216.1 | 122.6 | 1.76× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,357.0 | 1,904.0 | 1.76× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,721.0 | 5,512.0 | 1.76× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 3,017.0 | 1,710.0 | 1.76× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,017.0 | 1,710.0 | 1.76× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,006.5 | 1,704.0 | 1.76× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,006.0 | 1,703.5 | 1.76× faster |
| diagonal | 32 × 32 | 504.2 | 285.7 | 1.76× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,006.0 | 1,703.0 | 1.77× faster |
| rint | 1,024 elements | 375.0 | 212.4 | 1.77× faster |
| array split | 1,024 elements | 4,301.2 | 2,433.1 | 1.77× faster |
| Array method: all | 1,024 elements | 755.4 | 427.0 | 1.77× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,313.0 | 1,307.0 | 1.77× faster |
| diagonal | 1 × 3 | 507.7 | 286.7 | 1.77× faster |
| operator.right shift | 1,024 elements | 549.5 | 310.1 | 1.77× faster |
| Output reuse: divide | 8 × 3, float64 | 408.4 | 230.3 | 1.77× faster |
| Output reuse: copysign | 8 × 3, float64 | 408.4 | 230.3 | 1.77× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,190.7 | 2,361.8 | 1.77× faster |
| 3D vector addition | pre-existing rows | 248.2 | 139.8 | 1.78× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,609.0 | 906.0 | 1.78× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,609.0 | 905.5 | 1.78× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,207.0 | 1,804.0 | 1.78× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,609.0 | 905.0 | 1.78× faster |
| integer maximum | 1,024 elements, int64 | 421.1 | 236.3 | 1.78× faster |
| Output reuse: square | 8 × 3, float64 | 345.6 | 193.7 | 1.78× faster |
| copy | 1,024 elements | 425.4 | 238.4 | 1.78× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,505.0 | 1,403.0 | 1.79× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,277.3 | 714.0 | 1.79× faster |
| Output reuse: negative | 8 × 3, float64 | 356.0 | 199.0 | 1.79× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,419.0 | 1,911.0 | 1.79× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 8,618.0 | 4,810.0 | 1.79× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,056.5 | 1,704.0 | 1.79× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,958.0 | 2,205.0 | 1.80× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,409.0 | 2,455.0 | 1.80× faster |
| atleast 2d | 3 elements | 403.8 | 224.7 | 1.80× faster |
| true divide | 3 elements | 243.1 | 135.2 | 1.80× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,724.0 | 1,513.5 | 1.80× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 950.4 | 528.0 | 1.80× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,706.0 | 1,503.0 | 1.80× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 11,968.0 | 6,638.0 | 1.80× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 680.4 | 376.8 | 1.81× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,632.0 | 3,118.0 | 1.81× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,363.5 | 1,308.0 | 1.81× faster |
| arcsinh | 3 elements | 254.3 | 140.6 | 1.81× faster |
| Output reuse: floor divide | 8 × 3, float64 | 502.7 | 277.5 | 1.81× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,906.0 | 1,603.0 | 1.81× faster |
| ceil | 1,024 elements | 362.9 | 199.9 | 1.82× faster |
| empty like | 3 elements | 186.5 | 102.7 | 1.82× faster |
| Output reuse: subtract | 8 × 3, float64 | 418.8 | 230.4 | 1.82× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 628.0 | 345.4 | 1.82× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,123.0 | 6,113.0 | 1.82× faster |
| 2D vector addition | pre-existing rows | 245.7 | 135.0 | 1.82× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,670.0 | 5,311.0 | 1.82× faster |
| Output reuse: ceil | 512 × 3, float64 | 534.1 | 293.2 | 1.82× faster |
| sinh | 3 elements | 250.8 | 137.6 | 1.82× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,106.0 | 1,704.0 | 1.82× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,117.0 | 1,710.0 | 1.82× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,106.0 | 1,703.0 | 1.82× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,106.0 | 1,703.0 | 1.82× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,106.0 | 1,703.0 | 1.82× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,118.0 | 1,709.0 | 1.82× faster |
| Output reuse: cos | 8 × 3, float64 | 439.8 | 240.9 | 1.83× faster |
| Output reuse: tan | 8 × 3, float64 | 439.8 | 240.9 | 1.83× faster |
| ndim | 3 elements | 136.6 | 74.8 | 1.83× faster |
| Output reuse: sin | 8 × 3, float64 | 439.8 | 240.8 | 1.83× faster |
| ndim | 1,024 elements | 137.6 | 75.3 | 1.83× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,622.0 | 5,812.0 | 1.83× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,766.5 | 6,436.5 | 1.83× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 218.5 | 119.5 | 1.83× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 1,106.0 | 604.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,106.0 | 604.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,106.0 | 604.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,106.0 | 604.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,106.0 | 604.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,106.0 | 604.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,106.0 | 604.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,106.5 | 604.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,212.0 | 1,207.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,107.0 | 604.0 | 1.83× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,318.0 | 1,810.0 | 1.83× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,659.0 | 905.0 | 1.83× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,124.5 | 6,613.0 | 1.83× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,204.0 | 1,202.0 | 1.83× faster |
| Output reuse: exp | 512 × 3, float64 | 4,858.9 | 2,649.4 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,106.0 | 603.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,766.0 | 1,508.0 | 1.83× faster |
| in-place bitwise or | 3 elements | 1,152.0 | 628.0 | 1.83× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,205.0 | 1,202.0 | 1.83× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,732.0 | 3,118.0 | 1.84× faster |
| Output reuse: multiply | 8 × 3, float64 | 424.1 | 230.4 | 1.84× faster |
| Output reuse: not equal | 512 × 3, float64 | 607.4 | 329.9 | 1.84× faster |
| fmax | 1,024 elements | 469.3 | 254.8 | 1.84× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,507.0 | 1,904.0 | 1.84× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,507.0 | 1,904.0 | 1.84× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,520.0 | 1,911.0 | 1.84× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,293.2 | 701.6 | 1.84× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,206.0 | 654.0 | 1.84× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,207.0 | 654.0 | 1.85× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,207.0 | 654.0 | 1.85× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,810.0 | 2,606.0 | 1.85× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,471.5 | 4,047.3 | 1.85× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,620.0 | 5,211.0 | 1.85× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,608.0 | 1,954.0 | 1.85× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 9,820.0 | 5,311.0 | 1.85× faster |
| Output reuse: divide | 512 × 3, float64 | 774.9 | 418.9 | 1.85× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 989.2 | 533.8 | 1.85× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,605.0 | 1,403.0 | 1.86× faster |
| in-place bitwise or | 1,024 elements | 1,361.0 | 733.0 | 1.86× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,614.5 | 1,408.0 | 1.86× faster |
| Output reuse: exp | 8 × 3, float64 | 408.4 | 219.9 | 1.86× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,119.0 | 4,910.0 | 1.86× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,615.0 | 1,408.0 | 1.86× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,606.0 | 1,403.0 | 1.86× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,606.0 | 1,403.0 | 1.86× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,614.5 | 1,407.5 | 1.86× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,311.5 | 706.0 | 1.86× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,623.0 | 1,412.0 | 1.86× faster |
| integer power | 1,024 elements, int64 | 1,317.6 | 709.0 | 1.86× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,519.5 | 5,111.0 | 1.86× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 429.1 | 230.3 | 1.86× faster |
| Output reuse: log | 8 × 3, float64 | 429.3 | 230.4 | 1.86× faster |
| Output reuse: fmax | 8 × 3, float64 | 429.3 | 230.4 | 1.86× faster |
| Output reuse: fmin | 8 × 3, float64 | 429.3 | 230.4 | 1.86× faster |
| logical xor | 3 elements | 238.8 | 128.1 | 1.86× faster |
| logical and | 1,024 elements | 696.3 | 373.5 | 1.86× faster |
| array split | 3 elements | 3,665.8 | 1,965.3 | 1.87× faster |
| random.uniform | 1,024 elements | 4,672.7 | 2,504.7 | 1.87× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,824.0 | 1,513.0 | 1.87× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,816.0 | 1,508.5 | 1.87× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,209.0 | 2,254.5 | 1.87× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,806.0 | 1,503.0 | 1.87× faster |
| log10 | 3 elements | 258.2 | 138.3 | 1.87× faster |
| interp.periodic | 1,024 elements | 22,318.7 | 11,944.5 | 1.87× faster |
| unique: return counts | 512 elements | 6,195.0 | 3,313.7 | 1.87× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 921.1 | 492.0 | 1.87× faster |
| Array method: astype | 3 elements | 212.8 | 113.6 | 1.87× faster |
| operator.divmod | 3 elements | 552.0 | 294.6 | 1.87× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,017.0 | 1,610.0 | 1.87× faster |
| arange | 3 elements | 273.1 | 145.7 | 1.87× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,006.0 | 1,603.5 | 1.87× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,513.0 | 807.0 | 1.87× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,513.0 | 807.0 | 1.87× faster |
| Output reuse: fmax | 512 × 3, float64 | 785.4 | 418.9 | 1.87× faster |
| integer pow | 1,024 elements, int64 | 1,311.4 | 699.4 | 1.88× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,508.0 | 804.0 | 1.88× faster |
| isinf | 3 elements | 254.6 | 135.7 | 1.88× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,281.9 | 1,214.2 | 1.88× faster |
| Output reuse: remainder | 8 × 3, float64 | 492.2 | 261.8 | 1.88× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,218.0 | 1,710.0 | 1.88× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,207.0 | 1,704.0 | 1.88× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,206.5 | 1,703.0 | 1.88× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,207.0 | 1,703.0 | 1.88× faster |
| minimum | 3 elements | 226.8 | 120.4 | 1.88× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 28,078.7 | 14,904.2 | 1.88× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 434.5 | 230.3 | 1.89× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 10,973.0 | 5,812.0 | 1.89× faster |
| Output reuse: rint | 512 × 3, float64 | 534.0 | 282.8 | 1.89× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,709.0 | 905.0 | 1.89× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,710.0 | 905.5 | 1.89× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,703.5 | 902.0 | 1.89× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,407.0 | 1,804.0 | 1.89× faster |
| frombuffer | 1,024 elements | 220.9 | 116.7 | 1.89× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,257.1 | 663.8 | 1.89× faster |
| integer operator.power | 1,024 elements, int64 | 1,332.9 | 702.6 | 1.90× faster |
| logical or | 3 elements | 241.8 | 127.4 | 1.90× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,904.0 | 1,002.0 | 1.90× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,904.0 | 1,002.0 | 1.90× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,904.0 | 1,002.0 | 1.90× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,904.0 | 1,002.0 | 1.90× faster |
| split | 1,024 elements | 4,819.3 | 2,535.8 | 1.90× faster |
| Array method: max | 1,024 elements | 442.1 | 232.4 | 1.90× faster |
| tan | 3 elements | 186.5 | 98.0 | 1.90× faster |
| log2 | 3 elements | 237.4 | 124.7 | 1.90× faster |
| rint | 3 elements | 239.4 | 125.7 | 1.90× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,105.0 | 1,103.0 | 1.91× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 439.6 | 230.3 | 1.91× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,104.0 | 1,102.0 | 1.91× faster |
| Output reuse: arcsin | 8 × 3, float64 | 439.9 | 230.4 | 1.91× faster |
| integer add | 3 elements, int64 | 212.1 | 111.0 | 1.91× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,256.5 | 1,704.0 | 1.91× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,256.5 | 1,703.0 | 1.91× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,257.0 | 1,703.0 | 1.91× faster |
| exp | 1,024 elements | 3,188.1 | 1,666.6 | 1.91× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,122.5 | 5,812.5 | 1.91× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,588.0 | 8,146.0 | 1.91× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,476.0 | 6,513.5 | 1.92× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,505.0 | 1,303.0 | 1.92× faster |
| where(condition): 1d | 512 elements | 1,005.7 | 523.0 | 1.92× faster |
| log | 3 elements | 249.8 | 129.9 | 1.92× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 523.6 | 272.2 | 1.92× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,011.0 | 2,605.0 | 1.92× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,772.0 | 6,637.0 | 1.92× faster |
| 2D vector subtraction | pre-existing rows | 244.6 | 127.0 | 1.93× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,705.0 | 1,403.0 | 1.93× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,705.5 | 1,403.0 | 1.93× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 29,129.7 | 15,100.3 | 1.93× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,611.5 | 2,906.0 | 1.93× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,816.0 | 1,458.0 | 1.93× faster |
| Array method: min | 1,024 elements | 442.6 | 229.1 | 1.93× faster |
| integer add | 1,024 elements, int64 | 454.6 | 235.3 | 1.93× faster |
| bitwise and | 3 elements | 228.4 | 118.2 | 1.93× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,465.0 | 5,933.0 | 1.93× faster |
| expm1 | 3 elements | 244.9 | 126.7 | 1.93× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 3,106.0 | 1,603.5 | 1.94× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,107.0 | 1,604.0 | 1.94× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,118.0 | 1,609.0 | 1.94× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,106.5 | 1,603.0 | 1.94× faster |
| exp | 3 elements | 238.9 | 123.2 | 1.94× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,318.5 | 1,709.5 | 1.94× faster |
| Output reuse: positive | 8 × 3, float64 | 345.6 | 178.0 | 1.94× faster |
| Output reuse: sqrt | 8 × 3, float64 | 345.6 | 178.0 | 1.94× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,121.0 | 5,211.0 | 1.94× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,584.0 | 814.7 | 1.94× faster |
| integer divmod | 3 elements, int64 | 543.2 | 279.0 | 1.95× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 387.3 | 198.8 | 1.95× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,954.0 | 1,002.0 | 1.95× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,954.0 | 1,002.0 | 1.95× faster |
| fmin.different | 3 elements | 238.4 | 122.2 | 1.95× faster |
| integer not equal | 3 elements, int64 | 223.1 | 114.2 | 1.95× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,309.0 | 2,205.0 | 1.95× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,309.0 | 2,204.5 | 1.95× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,709.5 | 2,405.0 | 1.96× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,454.0 | 4,827.0 | 1.96× faster |
| arctan | 3 elements | 245.4 | 125.2 | 1.96× faster |
| ceil | 3 elements | 211.9 | 108.1 | 1.96× faster |
| linalg.norm | 1,024 elements | 1,138.0 | 580.2 | 1.96× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 10,422.0 | 5,311.0 | 1.96× faster |
| bincount | 1,024 elements | 1,177.4 | 599.9 | 1.96× faster |
| Output reuse: clip | 512 × 3, float64 | 1,942.5 | 989.6 | 1.96× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,766.0 | 1,408.0 | 1.96× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,755.5 | 1,402.5 | 1.96× faster |
| integer negative | 1,024 elements, int64 | 364.6 | 185.5 | 1.97× faster |
| abs | 1,024 elements | 359.0 | 182.5 | 1.97× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 638.5 | 324.5 | 1.97× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,156.5 | 1,603.5 | 1.97× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,972.5 | 2,011.0 | 1.98× faster |
| squeeze | 1 × 16 × 64 | 203.0 | 102.7 | 1.98× faster |
| normalize | 1,024 elements | 1,785.8 | 903.3 | 1.98× faster |
| integer remainder | 3 elements, int64 | 235.9 | 119.3 | 1.98× faster |
| not equal | 3 elements | 241.6 | 122.1 | 1.98× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 10,121.0 | 5,111.0 | 1.98× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,606.8 | 811.2 | 1.98× faster |
| bitwise xor | 3 elements | 231.0 | 116.4 | 1.98× faster |
| integer less equal | 3 elements, int64 | 235.2 | 118.4 | 1.99× faster |
| integer pow | 3 elements, int64 | 235.9 | 118.6 | 1.99× faster |
| integer floor divide | 3 elements, int64 | 235.0 | 118.1 | 1.99× faster |
| integer power | 3 elements, int64 | 234.7 | 117.8 | 1.99× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,691.2 | 848.2 | 1.99× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,206.0 | 604.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,207.0 | 604.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,207.0 | 604.0 | 2.00× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,403.0 | 702.0 | 2.00× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,603.0 | 802.0 | 2.00× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,805.0 | 1,403.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,821.0 | 1,911.0 | 2.00× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,008.0 | 2,004.5 | 2.00× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,805.5 | 1,403.0 | 2.00× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,820.5 | 4,910.5 | 2.00× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,971.1 | 985.6 | 2.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,004.0 | 1,002.0 | 2.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,004.0 | 1,002.0 | 2.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,004.0 | 1,002.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,808.0 | 1,904.0 | 2.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,004.0 | 1,002.0 | 2.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,004.0 | 1,002.0 | 2.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,004.0 | 1,002.0 | 2.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,004.0 | 1,002.0 | 2.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,606.0 | 1,303.0 | 2.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,004.0 | 1,002.0 | 2.00× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 10,622.0 | 5,311.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,006.0 | 1,503.0 | 2.00× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,816.0 | 1,408.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,218.0 | 1,609.0 | 2.00× faster |
| Output reuse: isinf | 8 × 3, float64 | 345.6 | 172.8 | 2.00× faster |
| Output reuse: isfinite | 8 × 3, float64 | 356.0 | 178.0 | 2.00× faster |
| Output reuse: take | 512 × 3, float64 | 2,136.2 | 1,068.1 | 2.00× faster |
| Output reuse: left shift | 512 × 3, int64 | 858.7 | 429.3 | 2.00× faster |
| Output reuse: right shift | 512 × 3, int64 | 858.7 | 429.3 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,235.0 | 3,117.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,006.5 | 1,503.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,207.0 | 1,603.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,506.0 | 1,252.5 | 2.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,605.5 | 1,302.0 | 2.00× faster |
| hypot | 3 elements | 237.6 | 118.7 | 2.00× faster |
| floor | 3 elements | 216.4 | 108.1 | 2.00× faster |
| Output reuse: tan | 512 × 3, float64 | 6,115.5 | 3,052.5 | 2.00× faster |
| arcsin | 1,024 elements | 4,590.4 | 2,290.5 | 2.00× faster |
| right shift | 3 elements | 247.8 | 123.6 | 2.00× faster |
| Output reuse: expm1 | 512 × 3, float64 | 5,801.3 | 2,890.2 | 2.01× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 21,220.0 | 10,560.0 | 2.01× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,724.5 | 5,812.0 | 2.02× faster |
| negative | 1,024 elements | 368.1 | 182.1 | 2.02× faster |
| logical or | 1,024 elements | 728.6 | 359.9 | 2.02× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,073.0 | 2,011.0 | 2.03× faster |
| integer divide | 1,024 elements, int64 | 1,163.6 | 572.9 | 2.03× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 9,770.0 | 4,810.0 | 2.03× faster |
| tan | 1,024 elements | 4,196.8 | 2,066.1 | 2.03× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,313.0 | 3,107.0 | 2.03× faster |
| integer true divide | 1,024 elements, int64 | 1,166.6 | 573.8 | 2.03× faster |
| Output reuse: power | 512 × 3, float64 | 9,079.0 | 4,450.5 | 2.04× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 30,442.1 | 14,914.3 | 2.04× faster |
| integer mod | 3 elements, int64 | 239.2 | 117.1 | 2.04× faster |
| column stack | 1,024 elements | 1,702.3 | 833.3 | 2.04× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 30,864.4 | 15,100.4 | 2.04× faster |
| Output reuse: sinh | 8 × 3, float64 | 492.2 | 240.8 | 2.04× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 13,979.0 | 6,838.0 | 2.04× faster |
| Output reuse: log10 | 8 × 3, float64 | 471.3 | 230.4 | 2.05× faster |
| integer equal | 3 elements, int64 | 237.3 | 116.0 | 2.05× faster |
| integer operator.add | 1,024 elements, int64 | 472.8 | 230.9 | 2.05× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,309.0 | 2,104.0 | 2.05× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 12,370.0 | 6,034.0 | 2.05× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,954.0 | 952.0 | 2.05× faster |
| split | 3 elements | 4,131.1 | 2,012.2 | 2.05× faster |
| left shift | 3 elements | 243.3 | 118.5 | 2.05× faster |
| equal | 3 elements | 236.6 | 115.2 | 2.05× faster |
| signbit | 3 elements | 259.3 | 126.2 | 2.05× faster |
| integer operator.bitwise or | 3 elements, int64 | 255.3 | 124.2 | 2.06× faster |
| less equal | 3 elements | 245.9 | 119.6 | 2.06× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,507.0 | 1,704.0 | 2.06× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,868.5 | 4,309.0 | 2.06× faster |
| sin | 3 elements | 213.5 | 103.6 | 2.06× faster |
| Output reuse: abs | 8 × 3, float64 | 345.6 | 167.6 | 2.06× faster |
| Output reuse: ceil | 8 × 3, float64 | 345.6 | 167.6 | 2.06× faster |
| Output reuse: isnan | 8 × 3, float64 | 345.6 | 167.6 | 2.06× faster |
| less | 3 elements | 244.9 | 118.7 | 2.06× faster |
| absolute | 1,024 elements | 375.6 | 182.0 | 2.06× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 11,073.0 | 5,361.0 | 2.07× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,672.0 | 6,134.5 | 2.07× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,107.0 | 1,503.5 | 2.07× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,107.0 | 1,503.0 | 2.07× faster |
| Array protocol: pickle | 3 int64 elements | 3,893.6 | 1,879.9 | 2.07× faster |
| greater | 3 elements | 240.0 | 115.8 | 2.07× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,517.0 | 4,109.0 | 2.07× faster |
| integer less | 3 elements, int64 | 241.8 | 116.6 | 2.07× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 11,163.0 | 5,380.0 | 2.07× faster |
| 3D vector component-wise division | pre-existing rows | 242.4 | 116.8 | 2.08× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,715.0 | 1,308.0 | 2.08× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 365.7 | 176.1 | 2.08× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,705.0 | 1,302.5 | 2.08× faster |
| arcsin | 3 elements | 251.8 | 121.2 | 2.08× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,706.0 | 1,302.0 | 2.08× faster |
| integer greater | 3 elements, int64 | 217.7 | 104.7 | 2.08× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,505.0 | 1,203.0 | 2.08× faster |
| integer operator.negative | 1,024 elements, int64 | 414.5 | 198.9 | 2.08× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,506.0 | 1,202.5 | 2.08× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,810.0 | 2,305.0 | 2.09× faster |
| cos | 3 elements | 213.9 | 102.4 | 2.09× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,305.0 | 1,103.0 | 2.09× faster |
| integer multiply | 3 elements, int64 | 235.3 | 112.5 | 2.09× faster |
| integer operator.greater | 3 elements, int64 | 255.4 | 122.1 | 2.09× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 701.4 | 335.0 | 2.09× faster |
| maximum | 3 elements | 240.6 | 114.8 | 2.10× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 910.7 | 434.4 | 2.10× faster |
| Output reuse: arccos | 8 × 3, float64 | 439.8 | 209.5 | 2.10× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,112.0 | 1,006.0 | 2.10× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,104.0 | 1,002.0 | 2.10× faster |
| greater equal | 3 elements | 243.2 | 115.8 | 2.10× faster |
| Output reuse: invert | 512 × 3, int64 | 638.8 | 303.6 | 2.10× faster |
| Output reuse: add | 8 × 3, float64 | 418.8 | 199.0 | 2.10× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,004.0 | 952.0 | 2.11× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,004.0 | 952.0 | 2.11× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,023.0 | 1,911.0 | 2.11× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,022.5 | 1,910.5 | 2.11× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,012.0 | 955.5 | 2.11× faster |
| logical not | 1,024 elements | 620.2 | 294.2 | 2.11× faster |
| 2D vector component-wise division | pre-existing rows | 242.3 | 114.8 | 2.11× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,904.0 | 902.0 | 2.11× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,904.0 | 902.0 | 2.11× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,904.0 | 902.0 | 2.11× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,904.0 | 902.0 | 2.11× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,904.0 | 902.0 | 2.11× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,904.0 | 902.0 | 2.11× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,904.0 | 902.0 | 2.11× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,904.0 | 902.0 | 2.11× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,904.0 | 902.0 | 2.11× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,904.0 | 902.0 | 2.11× faster |
| integer subtract | 3 elements, int64 | 237.1 | 112.1 | 2.12× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,512.0 | 2,606.0 | 2.12× faster |
| bitwise invert | 3 elements | 207.1 | 97.8 | 2.12× faster |
| isscalar | 1,024 elements | 517.1 | 243.9 | 2.12× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,555.5 | 1,203.0 | 2.12× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,555.5 | 1,203.0 | 2.12× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,206.0 | 1,503.0 | 2.13× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,218.0 | 1,508.5 | 2.13× faster |
| isnan | 3 elements | 234.7 | 110.0 | 2.13× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 11,975.0 | 5,611.0 | 2.13× faster |
| isscalar | 3 elements | 523.1 | 244.9 | 2.14× faster |
| Output reuse: copysign | 512 × 3, float64 | 984.3 | 460.8 | 2.14× faster |
| variable-count repeat | 512 elements, float64, reversed | 9,420.0 | 4,409.0 | 2.14× faster |
| Output reuse: hypot | 8 × 3, float64 | 492.1 | 230.3 | 2.14× faster |
| invert | 3 elements | 208.2 | 97.3 | 2.14× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,513.5 | 707.0 | 2.14× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,006.0 | 1,403.0 | 2.14× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,007.0 | 1,403.0 | 2.14× faster |
| bitwise not | 3 elements | 208.8 | 97.4 | 2.14× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,321.5 | 4,810.0 | 2.15× faster |
| bitwise or | 3 elements | 236.6 | 110.2 | 2.15× faster |
| operator.xor | 3 elements | 251.9 | 117.3 | 2.15× faster |
| integer operator.power | 3 elements, int64 | 252.0 | 117.3 | 2.15× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 4,308.0 | 2,004.0 | 2.15× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,220.2 | 567.6 | 2.15× faster |
| frombuffer | 3 elements | 219.4 | 101.7 | 2.16× faster |
| size | 1,024 elements | 170.0 | 78.8 | 2.16× faster |
| Output reuse: minimum | 8 × 3, float64 | 429.3 | 198.9 | 2.16× faster |
| Output reuse: power | 8 × 3, float64 | 565.5 | 261.8 | 2.16× faster |
| squared length | 3 elements | 369.5 | 170.9 | 2.16× faster |
| integer operator.bitwise and | 3 elements, int64 | 260.2 | 120.3 | 2.16× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,606.0 | 1,203.0 | 2.17× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,606.0 | 1,203.0 | 2.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,954.0 | 902.0 | 2.17× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,605.0 | 1,202.0 | 2.17× faster |
| operator.floordiv | 3 elements | 252.3 | 116.4 | 2.17× faster |
| integer maximum | 3 elements, int64 | 233.0 | 107.2 | 2.17× faster |
| absolute | 3 elements | 212.7 | 97.6 | 2.18× faster |
| positive | 3 elements | 211.4 | 97.0 | 2.18× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 12,068.0 | 5,531.0 | 2.18× faster |
| Output reuse: maximum | 8 × 3, float64 | 434.5 | 199.0 | 2.18× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,507.0 | 1,604.0 | 2.19× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 13,778.0 | 6,285.5 | 2.19× faster |
| size | 3 elements | 172.0 | 78.3 | 2.20× faster |
| sign | 3 elements | 215.5 | 98.1 | 2.20× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 10,572.0 | 4,809.0 | 2.20× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,204.0 | 1,002.0 | 2.20× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,204.0 | 1,002.0 | 2.20× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,511.0 | 2,505.0 | 2.20× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,205.0 | 1,002.0 | 2.20× faster |
| operator.left shift | 3 elements | 260.8 | 118.5 | 2.20× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,822.0 | 4,911.0 | 2.20× faster |
| log1p | 3 elements | 242.9 | 110.2 | 2.20× faster |
| integer negative | 3 elements, int64 | 216.8 | 98.3 | 2.21× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 21,522.0 | 9,755.0 | 2.21× faster |
| integer minimum | 3 elements, int64 | 222.4 | 100.8 | 2.21× faster |
| logical not | 3 elements | 219.6 | 99.4 | 2.21× faster |
| sqrt | 3 elements | 199.6 | 90.3 | 2.21× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,105.0 | 952.0 | 2.21× faster |
| integer operator.less equal | 3 elements, int64 | 269.6 | 121.9 | 2.21× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,106.0 | 1,403.0 | 2.21× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,106.0 | 1,403.0 | 2.21× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,106.0 | 1,403.0 | 2.21× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,106.0 | 1,403.0 | 2.21× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,213.0 | 2,806.0 | 2.21× faster |
| integer operator.greater equal | 3 elements, int64 | 271.7 | 122.7 | 2.21× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,426.0 | 5,611.5 | 2.21× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,107.0 | 1,403.0 | 2.21× faster |
| operator.right shift | 3 elements | 260.0 | 117.4 | 2.21× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,674.5 | 754.2 | 2.22× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,004.0 | 902.0 | 2.22× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,004.0 | 902.0 | 2.22× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,004.0 | 902.0 | 2.22× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,004.0 | 902.0 | 2.22× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,004.0 | 902.0 | 2.22× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,004.0 | 902.0 | 2.22× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,004.0 | 902.0 | 2.22× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,004.5 | 902.0 | 2.22× faster |
| integer operator.equal | 3 elements, int64 | 270.6 | 121.7 | 2.22× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,923.0 | 4,910.0 | 2.22× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,818.0 | 3,958.0 | 2.23× faster |
| integer operator.remainder | 3 elements, int64 | 255.6 | 114.5 | 2.23× faster |
| arccos | 3 elements | 212.7 | 94.8 | 2.24× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 9,874.8 | 4,392.9 | 2.25× faster |
| integer absolute | 3 elements, int64 | 215.8 | 96.0 | 2.25× faster |
| integer operator.not equal | 3 elements, int64 | 273.0 | 121.4 | 2.25× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,607.0 | 1,603.5 | 2.25× faster |
| integer positive | 3 elements, int64 | 219.1 | 97.4 | 2.25× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 3,156.5 | 1,403.0 | 2.25× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,255.0 | 1,002.0 | 2.25× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,705.5 | 1,202.0 | 2.25× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,522.7 | 1,120.1 | 2.25× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,062.4 | 471.2 | 2.25× faster |
| integer abs | 3 elements, int64 | 216.5 | 96.0 | 2.26× faster |
| Output reuse: stack | 512 × 3, float64 | 5,031.7 | 2,230.5 | 2.26× faster |
| isfinite | 3 elements | 284.9 | 126.2 | 2.26× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,308.5 | 1,904.0 | 2.26× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 19,712.0 | 8,699.0 | 2.27× faster |
| abs | 3 elements | 205.6 | 90.6 | 2.27× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,956.0 | 1,302.5 | 2.27× faster |
| integer positive | 1,024 elements, int64 | 418.5 | 184.4 | 2.27× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,966.5 | 1,307.0 | 2.27× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,505.0 | 1,103.0 | 2.27× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,514.0 | 1,106.0 | 2.27× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,505.0 | 1,102.0 | 2.27× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,505.0 | 1,102.0 | 2.27× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,307.0 | 1,453.0 | 2.28× faster |
| Output reuse: cos | 512 × 3, float64 | 5,806.6 | 2,544.6 | 2.28× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,603.0 | 702.0 | 2.28× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,206.0 | 1,403.0 | 2.29× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,206.5 | 1,403.0 | 2.29× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,218.0 | 1,408.0 | 2.29× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,207.0 | 1,403.0 | 2.29× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,206.0 | 1,402.0 | 2.29× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,958.5 | 3,476.6 | 2.29× faster |
| 3D vector unary plus | pre-existing rows | 213.6 | 93.2 | 2.29× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,106.0 | 1,352.5 | 2.30× faster |
| copy | 3 elements | 297.2 | 129.2 | 2.30× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,305.0 | 1,002.0 | 2.30× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,305.0 | 1,002.0 | 2.30× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,305.0 | 1,002.0 | 2.30× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,305.0 | 1,002.0 | 2.30× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,305.0 | 1,002.0 | 2.30× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,305.0 | 1,002.0 | 2.30× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,305.0 | 1,002.0 | 2.30× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,305.0 | 1,002.0 | 2.30× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,305.0 | 1,002.0 | 2.30× faster |
| 2D vector unary plus | pre-existing rows | 218.4 | 94.9 | 2.30× faster |
| logical and | 3 elements | 243.3 | 105.7 | 2.30× faster |
| Array method: prod | 3 elements | 405.4 | 176.0 | 2.30× faster |
| integer operator.positive | 3 elements, int64 | 232.9 | 101.0 | 2.31× faster |
| negative | 3 elements | 212.6 | 92.1 | 2.31× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,873.0 | 4,710.0 | 2.31× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,006.0 | 1,302.0 | 2.31× faster |
| integer operator.negative | 3 elements, int64 | 239.7 | 103.8 | 2.31× faster |
| unravel index | 3 elements | 497.7 | 215.4 | 2.31× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,707.0 | 1,604.0 | 2.31× faster |
| integer operator.less | 3 elements, int64 | 272.6 | 117.9 | 2.31× faster |
| integer abs | 1,024 elements, int64 | 423.4 | 183.1 | 2.31× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,708.0 | 1,603.0 | 2.31× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,913.0 | 2,555.5 | 2.31× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,205.0 | 952.0 | 2.32× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,555.0 | 1,102.0 | 2.32× faster |
| integer absolute | 1,024 elements, int64 | 426.3 | 183.6 | 2.32× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,076.1 | 462.6 | 2.33× faster |
| integer operator.subtract | 3 elements, int64 | 261.7 | 112.4 | 2.33× faster |
| result type | 1,024 elements | 159.1 | 68.3 | 2.33× faster |
| bitwise invert | 1,024 elements | 428.3 | 183.7 | 2.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,104.0 | 902.0 | 2.33× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,104.0 | 902.0 | 2.33× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,104.0 | 902.0 | 2.33× faster |
| Arguments: tobytes order | 512 × 3, float64 | 879.2 | 376.9 | 2.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,104.5 | 902.0 | 2.33× faster |
| Output reuse: less equal | 8 × 3, float64 | 439.8 | 188.5 | 2.33× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,112.0 | 905.0 | 2.33× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,105.0 | 902.0 | 2.33× faster |
| bitwise not | 1,024 elements | 429.5 | 184.0 | 2.33× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,806.0 | 1,202.0 | 2.33× faster |
| result type | 3 elements | 160.3 | 68.6 | 2.34× faster |
| vstack | 1,024 elements | 1,682.9 | 718.1 | 2.34× faster |
| Array method: max | 3 elements | 334.8 | 142.8 | 2.34× faster |
| Output reuse: round | 8 × 3, float64 | 712.1 | 303.7 | 2.34× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,706.0 | 1,152.5 | 2.35× faster |
| integer operator.invert | 3 elements, int64 | 241.2 | 102.7 | 2.35× faster |
| invert | 1,024 elements | 430.5 | 183.3 | 2.35× faster |
| Output reuse: greater equal | 8 × 3, float64 | 418.9 | 178.0 | 2.35× faster |
| 3D vector absolute value | pre-existing rows | 210.9 | 89.5 | 2.36× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,307.0 | 1,403.0 | 2.36× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,307.0 | 1,403.0 | 2.36× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,606.0 | 1,103.0 | 2.36× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 10,422.0 | 4,409.0 | 2.36× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,605.0 | 1,102.0 | 2.36× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 19,510.0 | 8,246.0 | 2.37× faster |
| 2D vector absolute value | pre-existing rows | 207.9 | 87.8 | 2.37× faster |
| column stack | 3 elements | 1,151.3 | 486.1 | 2.37× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,910.0 | 805.0 | 2.37× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 14,079.0 | 5,933.0 | 2.37× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,904.0 | 802.0 | 2.37× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,904.0 | 802.0 | 2.37× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,904.0 | 802.0 | 2.37× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,904.0 | 802.0 | 2.37× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,904.0 | 802.0 | 2.37× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,904.0 | 802.0 | 2.37× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,904.0 | 802.0 | 2.37× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,904.0 | 802.0 | 2.37× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,904.0 | 801.5 | 2.38× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,904.0 | 801.5 | 2.38× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,904.0 | 801.5 | 2.38× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,904.0 | 801.0 | 2.38× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 255.4 | 107.3 | 2.38× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,106.5 | 1,303.0 | 2.38× faster |
| arccos | 1,024 elements | 4,048.1 | 1,697.2 | 2.39× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,618.0 | 3,608.0 | 2.39× faster |
| Array method: min | 3 elements | 342.2 | 142.7 | 2.40× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,607.0 | 1,504.0 | 2.40× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,414.0 | 1,006.0 | 2.40× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,405.0 | 1,002.0 | 2.40× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,405.0 | 1,002.0 | 2.40× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,405.0 | 1,002.0 | 2.40× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,608.0 | 1,503.0 | 2.40× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,668.0 | 3,607.0 | 2.40× faster |
| copysign | 1,024 elements | 702.6 | 291.7 | 2.41× faster |
| integer operator.absolute | 3 elements, int64 | 243.9 | 101.2 | 2.41× faster |
| Output reuse: equal | 8 × 3, float64 | 429.3 | 178.0 | 2.41× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,835.3 | 759.3 | 2.42× faster |
| integer operator.add | 3 elements, int64 | 259.7 | 107.4 | 2.42× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,570.1 | 649.0 | 2.42× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,304.0 | 952.0 | 2.42× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,305.0 | 952.0 | 2.42× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,305.0 | 952.0 | 2.42× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,305.0 | 952.0 | 2.42× faster |
| integer operator.invert | 1,024 elements, int64 | 469.0 | 193.4 | 2.43× faster |
| nonzero | 3 elements | 410.4 | 169.1 | 2.43× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,955.3 | 3,276.3 | 2.43× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 11,824.5 | 4,860.0 | 2.43× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,954.0 | 802.0 | 2.44× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,954.0 | 802.0 | 2.44× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,954.0 | 802.0 | 2.44× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,908.0 | 1,603.5 | 2.44× faster |
| integer greater equal | 3 elements, int64 | 248.7 | 102.0 | 2.44× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,010.0 | 2,054.5 | 2.44× faster |
| Output reuse: less | 8 × 3, float64 | 434.6 | 178.0 | 2.44× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,204.0 | 902.0 | 2.44× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,204.5 | 902.0 | 2.44× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,205.0 | 902.0 | 2.44× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,205.0 | 902.0 | 2.44× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,205.0 | 902.0 | 2.44× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,205.0 | 902.0 | 2.44× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,205.0 | 902.0 | 2.44× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,213.0 | 905.0 | 2.45× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,910.0 | 2,004.0 | 2.45× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,071.0 | 4,108.5 | 2.45× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,705.0 | 1,103.0 | 2.45× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,706.0 | 1,103.0 | 2.45× faster |
| repeat | 1,024 elements | 1,740.4 | 709.1 | 2.45× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,706.0 | 1,102.0 | 2.46× faster |
| integer operator.positive | 1,024 elements, int64 | 467.1 | 190.0 | 2.46× faster |
| count nonzero | 3 elements | 192.5 | 78.3 | 2.46× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,206.0 | 1,303.0 | 2.46× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,206.0 | 1,303.0 | 2.46× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,206.0 | 1,302.0 | 2.46× faster |
| integer operator.absolute | 1,024 elements, int64 | 471.1 | 191.2 | 2.46× faster |
| transpose | 16 × 64 | 312.2 | 126.7 | 2.46× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,708.0 | 1,503.0 | 2.47× faster |
| Output reuse: not equal | 8 × 3, float64 | 439.8 | 178.0 | 2.47× faster |
| Output reuse: greater | 8 × 3, float64 | 439.8 | 178.0 | 2.47× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,962.5 | 2,405.0 | 2.48× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 1,920.9 | 774.4 | 2.48× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,971.1 | 794.4 | 2.48× faster |
| integer operator.multiply | 3 elements, int64 | 262.1 | 105.6 | 2.48× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,714.0 | 2,705.0 | 2.48× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,748.9 | 1,508.0 | 2.49× faster |
| expm1 | 1,024 elements | 5,616.2 | 2,249.6 | 2.50× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,004.0 | 802.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,004.0 | 802.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,004.0 | 802.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,004.0 | 802.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,004.0 | 802.0 | 2.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,004.0 | 802.0 | 2.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,004.0 | 802.0 | 2.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,004.0 | 802.0 | 2.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,004.0 | 802.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,004.5 | 802.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,254.5 | 902.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,254.5 | 902.0 | 2.50× faster |
| log10 | 1,024 elements | 5,312.8 | 2,125.4 | 2.50× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,255.0 | 902.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,505.0 | 1,002.0 | 2.50× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,023.0 | 1,609.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,006.0 | 1,202.0 | 2.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,011.0 | 804.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,004.0 | 801.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,004.0 | 801.0 | 2.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 11,173.0 | 4,459.5 | 2.51× faster |
| diag | 3 elements | 727.6 | 289.7 | 2.51× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,313.0 | 2,505.0 | 2.52× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,622.0 | 4,209.0 | 2.52× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,405.0 | 952.0 | 2.53× faster |
| Arguments: reshape copy | 8 × 3, float64 | 847.9 | 334.9 | 2.53× faster |
| transpose | 1 × 3 | 313.2 | 123.7 | 2.53× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,807.5 | 1,503.0 | 2.53× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,808.0 | 1,503.0 | 2.53× faster |
| around.decimals | 3 elements | 1,567.9 | 618.4 | 2.54× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,131.0 | 445.1 | 2.54× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 11,473.5 | 4,510.0 | 2.54× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,612.0 | 2,205.0 | 2.55× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,305.0 | 902.0 | 2.56× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,305.0 | 902.0 | 2.56× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,305.0 | 902.0 | 2.56× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,305.0 | 902.0 | 2.56× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,305.0 | 902.0 | 2.56× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,305.0 | 902.0 | 2.56× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,313.0 | 905.0 | 2.56× faster |
| unravel index | 1,024 elements | 1,776.3 | 694.7 | 2.56× faster |
| round.decimals | 3 elements | 1,560.9 | 609.9 | 2.56× faster |
| Output reuse: positive | 512 × 3, float64 | 858.7 | 335.1 | 2.56× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,054.0 | 801.0 | 2.56× faster |
| bool | scalar 3 | 186.5 | 72.3 | 2.58× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,512.5 | 586.2 | 2.58× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,106.0 | 1,202.0 | 2.58× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,106.5 | 1,202.0 | 2.58× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,107.0 | 1,202.0 | 2.58× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,066.0 | 412.3 | 2.59× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,205.0 | 851.5 | 2.59× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,852.0 | 1,486.4 | 2.59× faster |
| 2D vector negation | pre-existing rows | 227.2 | 87.6 | 2.59× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,282.9 | 880.0 | 2.59× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,922.0 | 1,509.0 | 2.60× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,605.5 | 1,002.0 | 2.60× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,615.0 | 1,005.5 | 2.60× faster |
| vstack | 3 elements | 1,281.7 | 491.8 | 2.61× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,355.0 | 902.0 | 2.61× faster |
| shape | 3 elements | 157.6 | 60.3 | 2.61× faster |
| shape | 1,024 elements | 156.6 | 59.8 | 2.62× faster |
| variable-count repeat | 512 elements, int64, reversed | 9,720.0 | 3,708.0 | 2.62× faster |
| diag | 32 elements | 935.5 | 356.6 | 2.62× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,104.0 | 802.0 | 2.62× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,112.0 | 805.0 | 2.62× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 14,382.0 | 5,481.0 | 2.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 4,209.0 | 1,604.0 | 2.62× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,104.5 | 802.0 | 2.62× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,313.0 | 2,405.0 | 2.62× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,104.5 | 801.5 | 2.63× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,505.5 | 952.0 | 2.63× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,707.0 | 1,402.5 | 2.64× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,475.5 | 4,710.0 | 2.65× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,655.5 | 1,002.0 | 2.65× faster |
| Arguments: index range | 512 × 3, float64 | 17,737.2 | 6,688.7 | 2.65× faster |
| cos | 1,024 elements | 4,128.1 | 1,549.0 | 2.67× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 502.4 | 188.5 | 2.67× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,405.0 | 902.0 | 2.67× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,004.0 | 751.5 | 2.67× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,413.5 | 2,405.0 | 2.67× faster |
| array equiv | 1,024 elements | 1,354.0 | 507.5 | 2.67× faster |
| full | 1,024 elements | 679.3 | 254.6 | 2.67× faster |
| sinh | 1,024 elements | 6,415.6 | 2,402.2 | 2.67× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,754.3 | 2,528.9 | 2.67× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,163.0 | 2,305.0 | 2.67× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,027.0 | 4,860.0 | 2.68× faster |
| sin out | 512 elements | 2,282.9 | 849.8 | 2.69× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,154.5 | 802.0 | 2.69× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,154.5 | 802.0 | 2.69× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,154.5 | 802.0 | 2.69× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,309.0 | 1,603.0 | 2.69× faster |
| Output reuse: stack | 8 × 3, float64 | 1,717.4 | 638.8 | 2.69× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,508.0 | 1,303.0 | 2.69× faster |
| Arguments: index tuple | 512 × 3, float64 | 989.1 | 366.4 | 2.70× faster |
| sin | 1,024 elements | 3,861.3 | 1,429.2 | 2.70× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,304.5 | 852.0 | 2.70× faster |
| vector norm: ord=0, axis=0 | 512 elements | 1,986.2 | 734.2 | 2.71× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,313.0 | 855.0 | 2.71× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,808.0 | 1,403.0 | 2.71× faster |
| eye | 2 × 2 | 761.0 | 280.2 | 2.72× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,532.0 | 5,712.0 | 2.72× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,464.0 | 905.5 | 2.72× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,006.0 | 1,103.0 | 2.73× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,006.0 | 1,102.0 | 2.73× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,114.5 | 2,606.0 | 2.73× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,350.9 | 492.2 | 2.74× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,205.0 | 802.0 | 2.75× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,205.0 | 802.0 | 2.75× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,212.0 | 804.5 | 2.75× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,204.0 | 801.5 | 2.75× faster |
| searchsorted | 1,024 elements | 8,806.3 | 3,201.6 | 2.75× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,205.0 | 801.5 | 2.75× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,213.0 | 2,254.5 | 2.76× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,914.0 | 2,505.0 | 2.76× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,914.0 | 2,505.0 | 2.76× faster |
| divmod | 3 elements | 519.9 | 188.0 | 2.77× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,056.5 | 1,102.0 | 2.77× faster |
| sort | 3 elements, non-monotonic | 552.0 | 199.0 | 2.77× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,146.5 | 412.3 | 2.78× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,378.0 | 4,810.0 | 2.78× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,135.7 | 408.2 | 2.78× faster |
| bool | scalar 1,024 | 187.5 | 67.3 | 2.79× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,908.0 | 1,402.5 | 2.79× faster |
| Output reuse: sin | 512 × 3, float64 | 6,162.6 | 2,204.3 | 2.80× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,277.8 | 814.6 | 2.80× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,816.0 | 1,006.0 | 2.80× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,611.0 | 2,004.0 | 2.80× faster |
| array equiv | 3 elements | 1,089.4 | 388.6 | 2.80× faster |
| eye | 32 × 32 | 1,051.7 | 375.0 | 2.80× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,972.5 | 3,908.0 | 2.81× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,913.0 | 2,104.0 | 2.81× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,254.5 | 802.0 | 2.81× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,254.5 | 802.0 | 2.81× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,255.0 | 802.0 | 2.81× faster |
| intp | scalar 3 | 200.5 | 71.3 | 2.81× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,509.5 | 1,603.0 | 2.81× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,213.0 | 2,205.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,107.0 | 1,102.5 | 2.82× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,106.0 | 1,102.0 | 2.82× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,106.0 | 1,102.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,107.0 | 1,102.0 | 2.82× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,405.0 | 852.0 | 2.82× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,407.0 | 1,202.0 | 2.83× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 565.5 | 199.0 | 2.84× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,416.0 | 2,605.0 | 2.85× faster |
| array equal | 1,024 elements | 1,113.5 | 390.7 | 2.85× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,004.0 | 701.5 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,004.0 | 701.1 | 2.86× faster |
| nonzero | 1,024 elements | 2,152.8 | 752.5 | 2.86× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,157.0 | 1,102.5 | 2.86× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,463.9 | 859.9 | 2.87× faster |
| Arguments: unique equal nan | 512 elements | 6,913.8 | 2,407.5 | 2.87× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,304.0 | 802.0 | 2.87× faster |
| Output reuse: clip | 8 × 3, float64 | 1,534.1 | 534.0 | 2.87× faster |
| squared distance | 1,024 elements | 1,164.4 | 405.2 | 2.87× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,305.0 | 802.0 | 2.87× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,305.0 | 802.0 | 2.87× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,305.0 | 802.0 | 2.87× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,305.0 | 802.0 | 2.87× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,305.0 | 802.0 | 2.87× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,457.5 | 1,203.0 | 2.87× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,305.0 | 802.0 | 2.87× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,305.0 | 802.0 | 2.87× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,182.3 | 759.2 | 2.87× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,915.0 | 2,405.0 | 2.88× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,305.0 | 801.0 | 2.88× faster |
| Arguments: interp period | 512 elements | 10,064.5 | 3,496.2 | 2.88× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,860.5 | 643.6 | 2.89× faster |
| arctan2 | 1,024 elements | 7,603.4 | 2,626.8 | 2.89× faster |
| Output reuse: arctan | 512 × 3, float64 | 10,702.2 | 3,696.5 | 2.90× faster |
| trace | 32 × 32 | 739.1 | 254.8 | 2.90× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,207.0 | 1,103.0 | 2.91× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,207.0 | 1,102.5 | 2.91× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,706.2 | 586.2 | 2.91× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,960.0 | 1,704.0 | 2.91× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,714.0 | 2,304.0 | 2.91× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,522.0 | 3,608.0 | 2.92× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 438.6 | 150.1 | 2.92× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,808.0 | 1,303.0 | 2.92× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 14,981.0 | 5,110.0 | 2.93× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,409.0 | 1,503.0 | 2.93× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,212.0 | 754.0 | 2.93× faster |
| Array protocol: iter | 3 int64 elements | 429.9 | 146.4 | 2.94× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,064.5 | 2,405.0 | 2.94× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 753.7 | 256.4 | 2.94× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 373.5 | 127.0 | 2.94× faster |
| stack | 1,024 elements | 1,731.5 | 588.7 | 2.94× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,655.5 | 902.0 | 2.94× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,612.0 | 1,904.0 | 2.95× faster |
| reshape | 3 elements | 448.8 | 151.6 | 2.96× faster |
| array equal | 3 elements | 861.1 | 290.7 | 2.96× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,732.5 | 5,311.0 | 2.96× faster |
| where(condition): 2d | 512 × 2 | 4,148.5 | 1,397.9 | 2.97× faster |
| frombuffer.offset | 3 elements | 387.0 | 130.2 | 2.97× faster |
| reshape | 1,024 elements | 497.7 | 166.6 | 2.99× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 14,680.5 | 4,910.0 | 2.99× faster |
| diff | 1,024 elements | 1,584.3 | 529.6 | 2.99× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,405.0 | 802.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,405.0 | 802.0 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,908.0 | 1,303.0 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,908.0 | 1,303.0 | 3.00× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,613.5 | 2,205.0 | 3.00× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,914.0 | 2,305.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,006.0 | 1,002.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,006.0 | 1,002.0 | 3.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 3,017.0 | 1,005.0 | 3.00× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,405.0 | 801.0 | 3.00× faster |
| Output reuse: std | 512 × 3, float64 | 15,372.6 | 5,115.4 | 3.01× faster |
| int64 | scalar 3 | 213.4 | 70.8 | 3.01× faster |
| positive | 1,024 elements | 576.1 | 190.9 | 3.02× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,415.0 | 2,455.0 | 3.02× faster |
| int64 | scalar 1,024 | 216.9 | 71.8 | 3.02× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,628.0 | 4,509.0 | 3.02× faster |
| Output reuse: trunc | 512 × 3, float64 | 1,078.6 | 356.0 | 3.03× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 1,981.2 | 653.7 | 3.03× faster |
| Array protocol: reversed | 1,024 int64 elements | 21,012.9 | 6,928.9 | 3.03× faster |
| outer | 1,024 elements | 6,606.4 | 2,177.9 | 3.03× faster |
| full like | 1,024 elements | 833.3 | 274.5 | 3.04× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,109.0 | 1,353.0 | 3.04× faster |
| Array method: any | 3 elements | 718.1 | 235.9 | 3.04× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,714.0 | 2,205.0 | 3.04× faster |
| fliplr | 3 elements | 235.9 | 77.3 | 3.05× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,633.0 | 5,110.0 | 3.06× faster |
| ones | 1,024 elements | 781.1 | 254.8 | 3.07× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,463.0 | 2,104.0 | 3.07× faster |
| 2D vector addition | indexed row, tuple as left operand | 443.5 | 144.0 | 3.08× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,416.0 | 2,405.0 | 3.08× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,407.0 | 1,103.0 | 3.09× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,419.0 | 1,106.0 | 3.09× faster |
| fliplr | 1,024 elements | 241.4 | 77.8 | 3.10× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,912.5 | 1,904.0 | 3.11× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 1,905.8 | 613.5 | 3.11× faster |
| frombuffer.offset | 1,024 elements | 406.4 | 130.7 | 3.11× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,505.0 | 802.0 | 3.12× faster |
| flatnonzero | 1,024 elements | 2,480.5 | 789.9 | 3.14× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,613.0 | 2,104.0 | 3.14× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,410.0 | 1,403.0 | 3.14× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,151.4 | 366.3 | 3.14× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,204.5 | 701.0 | 3.14× faster |
| matmul | 3 elements | 460.5 | 146.2 | 3.15× faster |
| flatnonzero | 3 elements | 721.1 | 228.9 | 3.15× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,108.5 | 1,302.0 | 3.16× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,825.3 | 578.3 | 3.16× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,006.0 | 952.0 | 3.16× faster |
| Arguments: std ddof | 512 × 3, float64 | 15,758.7 | 4,982.5 | 3.16× faster |
| Array protocol: iter | 1,024 int64 elements | 21,491.1 | 6,792.8 | 3.16× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,808.0 | 1,202.0 | 3.17× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,610.0 | 1,453.0 | 3.17× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 471.3 | 148.5 | 3.17× faster |
| Arguments: std dtype | 512 × 3, float64 | 15,617.4 | 4,914.5 | 3.18× faster |
| random.randint | 1,024 elements | 8,740.3 | 2,750.2 | 3.18× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 10,872.0 | 3,407.0 | 3.19× faster |
| Output reuse: sum | 512 × 3, float64 | 4,953.1 | 1,549.8 | 3.20× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 480.1 | 149.3 | 3.22× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 483.4 | 150.1 | 3.22× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 482.2 | 149.7 | 3.22× faster |
| broadcast arrays | 3 elements | 908.1 | 281.8 | 3.22× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,220.1 | 1,309.0 | 3.22× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,557.5 | 1,103.0 | 3.23× faster |
| 2D vector addition | indexed row, tuple as right operand | 471.7 | 146.1 | 3.23× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,209.0 | 1,302.0 | 3.23× faster |
| vecdot | 3 elements | 357.1 | 110.2 | 3.24× faster |
| all | 1,024 elements | 1,311.8 | 403.9 | 3.25× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,605.0 | 802.0 | 3.25× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,908.0 | 1,203.0 | 3.25× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 483.5 | 148.1 | 3.26× faster |
| stack | 3 elements | 1,262.9 | 386.4 | 3.27× faster |
| intp | scalar 1,024 | 216.9 | 66.3 | 3.27× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,607.0 | 1,102.0 | 3.27× faster |
| integer operator.matmul | 3 elements, int64 | 429.0 | 130.6 | 3.28× faster |
| Output reuse: argmax | 8 × 3, float64 | 722.6 | 219.9 | 3.29× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,305.0 | 701.0 | 3.29× faster |
| Array protocol: repr | 1,024 int64 elements | 17,194.2 | 5,224.7 | 3.29× faster |
| random.rand | 3 elements | 428.5 | 130.2 | 3.29× faster |
| Array method: any | 1,024 elements | 857.7 | 260.3 | 3.30× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 931.6 | 282.7 | 3.30× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,623.2 | 492.2 | 3.30× faster |
| nanmax | 1,024 elements, finite/NaN | 1,712.5 | 519.1 | 3.30× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,314.2 | 397.9 | 3.30× faster |
| nanmin | 1,024 elements, finite/NaN | 1,716.5 | 519.1 | 3.31× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 481.9 | 145.6 | 3.31× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 499.2 | 150.4 | 3.32× faster |
| 3D vector addition | indexed row, tuple as left operand | 484.7 | 145.6 | 3.33× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,006.5 | 902.0 | 3.33× faster |
| zeros like: dtype=int | 8 elements | 704.0 | 211.2 | 3.33× faster |
| Output reuse: argmin | 8 × 3, float64 | 733.0 | 219.9 | 3.33× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,211.9 | 362.1 | 3.35× faster |
| Arguments: ones like shape | 8 × 3, float64 | 806.0 | 240.8 | 3.35× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,715.5 | 2,304.0 | 3.35× faster |
| cumprod | 1,024 elements | 3,731.0 | 1,111.0 | 3.36× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,707.0 | 1,102.5 | 3.36× faster |
| trace | 1 × 3 | 770.0 | 228.9 | 3.36× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,707.5 | 1,102.0 | 3.36× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,708.0 | 1,102.0 | 3.36× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,708.0 | 1,102.0 | 3.36× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,708.0 | 1,102.0 | 3.36× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,058.5 | 1,203.0 | 3.37× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,706.0 | 801.5 | 3.38× faster |
| Array method: sum | 3 elements | 346.5 | 102.5 | 3.38× faster |
| zeros like: dtype=float | 8 elements | 714.1 | 211.2 | 3.38× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 380.1 | 112.3 | 3.38× faster |
| 3D vector addition | indexed row, tuple as right operand | 500.9 | 147.9 | 3.39× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,397.8 | 412.3 | 3.39× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,419.0 | 1,006.0 | 3.40× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,407.0 | 1,002.0 | 3.40× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,109.0 | 1,203.0 | 3.42× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,108.0 | 1,202.0 | 3.42× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,915.0 | 2,004.0 | 3.45× faster |
| zeros like: dtype=bool | 512 elements | 764.3 | 221.3 | 3.45× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 516.0 | 149.2 | 3.46× faster |
| identity | 32 × 32 | 1,416.8 | 408.5 | 3.47× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 492.6 | 142.0 | 3.47× faster |
| Arguments: searchsorted right | 8 elements | 690.8 | 198.9 | 3.47× faster |
| moveaxis | 16 × 64 | 2,053.1 | 587.5 | 3.49× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,508.0 | 1,002.5 | 3.50× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,507.0 | 1,002.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,507.0 | 1,002.0 | 3.50× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,507.0 | 1,002.0 | 3.50× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,015.0 | 2,004.0 | 3.50× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,508.0 | 1,002.0 | 3.50× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,508.0 | 1,002.0 | 3.50× faster |
| isneginf | 1,024 elements | 1,115.1 | 318.5 | 3.50× faster |
| Arguments: index range | 8 × 3, float64 | 1,549.2 | 439.7 | 3.52× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,250.5 | 638.5 | 3.52× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 12,025.0 | 3,407.0 | 3.53× faster |
| ix  | 1,024 elements | 1,713.5 | 485.2 | 3.53× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,923.0 | 1,106.0 | 3.55× faster |
| Array method: all | 3 elements | 514.7 | 144.9 | 3.55× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 403.0 | 113.3 | 3.56× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,111.9 | 593.4 | 3.56× faster |
| Output reuse: argmax | 512 × 3, float64 | 1,921.6 | 539.3 | 3.56× faster |
| Arguments: full like shape | 8 × 3, float64 | 858.3 | 240.8 | 3.56× faster |
| 2D vector subtraction | existing row, tuple as right operand | 401.5 | 112.6 | 3.57× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 5,010.0 | 1,403.0 | 3.57× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,759.9 | 492.8 | 3.57× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,281.9 | 638.5 | 3.57× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,961.1 | 548.1 | 3.58× faster |
| broadcast shapes | 1,024 elements | 842.3 | 234.9 | 3.59× faster |
| meshgrid | two 32-element vectors | 7,605.9 | 2,119.4 | 3.59× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,958.5 | 1,102.0 | 3.59× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 401.4 | 111.7 | 3.59× faster |
| 2D vector addition | existing row, tuple as left operand | 401.4 | 111.5 | 3.60× faster |
| radians | 1,024 elements | 999.7 | 277.6 | 3.60× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 477.3 | 132.5 | 3.60× faster |
| 2D vector subtraction | existing row, tuple as left operand | 401.8 | 111.3 | 3.61× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 402.2 | 111.3 | 3.61× faster |
| where | 3 elements | 473.8 | 130.9 | 3.62× faster |
| 2D vector addition | existing row, tuple as right operand | 401.6 | 110.8 | 3.62× faster |
| unique with inverse indices | 512 elements, int64, reversed | 9,820.5 | 2,706.0 | 3.63× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,008.5 | 1,102.0 | 3.64× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,091.8 | 573.2 | 3.65× faster |
| 3D vector subtraction | existing row, tuple as right operand | 419.6 | 114.7 | 3.66× faster |
| moveaxis | 1 × 3 | 2,138.9 | 584.5 | 3.66× faster |
| 3D vector addition | existing row, tuple as left operand | 420.1 | 114.6 | 3.67× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 19,841.0 | 5,411.5 | 3.67× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 12,125.0 | 3,307.0 | 3.67× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,319.0 | 905.0 | 3.67× faster |
| matmul | 1,024 elements | 841.5 | 229.0 | 3.67× faster |
| distance | 1,024 elements | 1,694.0 | 460.6 | 3.68× faster |
| take | 3 elements | 642.3 | 174.5 | 3.68× faster |
| diff | 3 elements | 1,363.9 | 370.5 | 3.68× faster |
| broadcast arrays | 1,024 elements | 883.7 | 239.9 | 3.68× faster |
| Arguments: diff order axis | 512 × 3, float64 | 6,018.8 | 1,632.9 | 3.69× faster |
| identity | 2 × 2 | 1,134.0 | 307.5 | 3.69× faster |
| zeros like: dtype=float | 512 elements | 854.8 | 231.3 | 3.70× faster |
| broadcast shapes | 3 elements | 870.2 | 235.4 | 3.70× faster |
| full | 3 elements | 455.7 | 123.1 | 3.70× faster |
| ix  | 3 elements | 1,711.7 | 460.9 | 3.71× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,444.5 | 387.3 | 3.73× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 403.9 | 108.0 | 3.74× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 421.2 | 112.5 | 3.74× faster |
| deg2rad | 1,024 elements | 1,061.4 | 283.4 | 3.75× faster |
| 3D vector addition | existing row, tuple as right operand | 420.9 | 112.2 | 3.75× faster |
| rollaxis | 16 × 64 | 505.2 | 134.6 | 3.75× faster |
| 3D vector subtraction | existing row, tuple as left operand | 428.4 | 114.1 | 3.75× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,548.8 | 412.4 | 3.76× faster |
| linspace: retstep=True | 512 samples | 2,720.4 | 724.1 | 3.76× faster |
| rollaxis | 1 × 3 | 505.7 | 134.6 | 3.76× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,426.0 | 3,307.0 | 3.76× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,989.8 | 1,324.6 | 3.77× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 9,820.5 | 2,605.0 | 3.77× faster |
| zeros like: dtype=bool | 8 elements | 834.7 | 221.3 | 3.77× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,926.6 | 774.3 | 3.78× faster |
| argmax | 1,024 elements | 1,025.8 | 271.3 | 3.78× faster |
| linspace: dtype=float64 | 512 samples | 3,389.2 | 895.1 | 3.79× faster |
| linspace: dtype=int64 | 512 samples | 3,811.6 | 1,005.7 | 3.79× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,639.2 | 432.5 | 3.79× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 430.2 | 113.4 | 3.79× faster |
| ones like | 1,024 elements | 976.3 | 256.1 | 3.81× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,209.0 | 1,102.0 | 3.82× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,209.0 | 1,102.0 | 3.82× faster |
| where | 1,024 elements | 1,048.8 | 274.0 | 3.83× faster |
| integer divide | 3 elements, int64 | 508.3 | 132.2 | 3.84× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 423.3 | 109.2 | 3.88× faster |
| Arguments: searchsorted right | 512 elements | 853.1 | 219.8 | 3.88× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,507.0 | 902.0 | 3.89× faster |
| Output reuse: mean | 512 × 3, float64 | 6,068.3 | 1,560.2 | 3.89× faster |
| integer true divide | 3 elements, int64 | 519.3 | 132.6 | 3.92× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 5,531.0 | 1,408.0 | 3.93× faster |
| ravel multi index | 3 elements | 593.9 | 151.1 | 3.93× faster |
| hstack | 1,024 elements | 1,425.1 | 361.5 | 3.94× faster |
| broadcast to | 3 elements | 1,501.0 | 379.0 | 3.96× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 507.9 | 128.1 | 3.96× faster |
| Arguments: array split axis | 512 × 3, float64 | 4,239.4 | 1,062.4 | 3.99× faster |
| Output reuse: var | 512 × 3, float64 | 14,728.5 | 3,665.1 | 4.02× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,830.4 | 452.5 | 4.05× faster |
| expand dims | 1,024 elements | 1,188.9 | 292.2 | 4.07× faster |
| expand dims | 3 elements | 1,193.9 | 292.2 | 4.09× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,188.6 | 534.1 | 4.10× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,363.3 | 573.2 | 4.12× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,947.0 | 471.0 | 4.13× faster |
| rad2deg | 1,024 elements | 1,006.4 | 241.7 | 4.16× faster |
| integer operator.true divide | 3 elements, int64 | 532.2 | 127.2 | 4.18× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,182.8 | 282.6 | 4.19× faster |
| linspace: dtype=bool | 512 samples | 3,585.2 | 854.9 | 4.19× faster |
| Output reuse: radians | 512 × 3, float64 | 1,801.1 | 429.4 | 4.19× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,450.3 | 345.6 | 4.20× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,209.0 | 1,002.0 | 4.20× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 22,629.4 | 5,372.0 | 4.21× faster |
| around | 1,024 elements | 872.2 | 207.0 | 4.21× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,324.1 | 314.1 | 4.22× faster |
| broadcast to | 1,024 elements | 1,521.0 | 359.6 | 4.23× faster |
| unique: return index | 512 elements | 7,487.3 | 1,770.0 | 4.23× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 29,426.3 | 6,929.2 | 4.25× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,407.0 | 802.0 | 4.25× faster |
| Arguments: var ddof | 512 × 3, float64 | 15,256.3 | 3,590.3 | 4.25× faster |
| ptp | 1,024 elements | 1,581.8 | 371.4 | 4.26× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,307.0 | 1,240.4 | 4.28× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,006.5 | 701.0 | 4.29× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,801.1 | 418.9 | 4.30× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,317.5 | 1,235.2 | 4.30× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,311.5 | 1,695.7 | 4.31× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 28,923.5 | 6,708.0 | 4.31× faster |
| Output reuse: nanmax | 512 × 3, float64 | 8,990.0 | 2,083.9 | 4.31× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,979.3 | 1,151.9 | 4.32× faster |
| Arguments: var dtype | 512 × 3, float64 | 15,136.0 | 3,501.4 | 4.32× faster |
| inner | 1,024 elements | 756.5 | 175.0 | 4.32× faster |
| cumsum | 1,024 elements | 3,937.2 | 908.7 | 4.33× faster |
| Output reuse: prod | 512 × 3, float64 | 4,539.5 | 1,036.7 | 4.38× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,595.2 | 1,046.7 | 4.39× faster |
| dot | 1,024 elements | 705.0 | 160.0 | 4.41× faster |
| degrees | 1,024 elements | 1,059.6 | 240.3 | 4.41× faster |
| Output reuse: sum | 8 × 3, float64 | 1,204.3 | 272.3 | 4.42× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,272.8 | 512.9 | 4.43× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,930.1 | 1,109.5 | 4.44× faster |
| interp | 3 elements | 535.1 | 119.2 | 4.49× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,086.1 | 241.3 | 4.50× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,724.7 | 382.2 | 4.51× faster |
| round | 1,024 elements | 819.0 | 181.0 | 4.52× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,800.4 | 397.7 | 4.53× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,514.3 | 553.2 | 4.55× faster |
| Output reuse: logical xor | 8 × 3, float64 | 905.8 | 199.0 | 4.55× faster |
| interp.unordered | 3 elements | 472.3 | 103.7 | 4.55× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,108.5 | 902.0 | 4.55× faster |
| Output reuse: amax | 512 × 3, float64 | 8,670.6 | 1,900.7 | 4.56× faster |
| repeat | 3 elements | 626.8 | 137.1 | 4.57× faster |
| clip | 1,024 elements | 1,691.4 | 368.8 | 4.59× faster |
| isposinf | 1,024 elements | 1,460.8 | 318.5 | 4.59× faster |
| 2D vector cross product | pre-existing rows | 312.3 | 68.0 | 4.59× faster |
| meshgrid | two 3-element vectors | 6,927.2 | 1,505.0 | 4.60× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 26,057.3 | 5,646.9 | 4.61× faster |
| 3D vector dot product | pre-existing rows | 327.3 | 70.9 | 4.62× faster |
| operator.matmul | 3 elements | 393.0 | 84.8 | 4.63× faster |
| inner | 3 elements | 431.9 | 92.3 | 4.68× faster |
| Arguments: array split axis | 8 × 3, float64 | 4,239.4 | 905.5 | 4.68× faster |
| Output reuse: logical and | 8 × 3, float64 | 931.9 | 199.0 | 4.68× faster |
| Output reuse: logical or | 8 × 3, float64 | 932.0 | 199.0 | 4.68× faster |
| dot | 3 elements | 346.9 | 74.0 | 4.69× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,972.1 | 1,057.2 | 4.70× faster |
| operator.matmul | 1,024 elements | 743.5 | 157.1 | 4.73× faster |
| full like | 3 elements | 622.2 | 130.9 | 4.75× faster |
| Array method: mean | 1,024 elements | 1,551.4 | 324.6 | 4.78× faster |
| 2D vector dot product | pre-existing rows | 328.3 | 68.4 | 4.80× faster |
| Output reuse: isneginf | 8 × 3, float64 | 806.4 | 167.6 | 4.81× faster |
| array | 1,024 elements | 18,714.9 | 3,884.0 | 4.82× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 27,279.2 | 5,656.9 | 4.82× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,891.3 | 598.4 | 4.83× faster |
| squared length | 1,024 elements | 702.1 | 145.1 | 4.84× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 3,155.9 | 649.0 | 4.86× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,863.2 | 382.0 | 4.88× faster |
| Arguments: index memoryview | 8 × 3, float64 | 973.5 | 198.9 | 4.89× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,379.1 | 683.9 | 4.94× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,712.2 | 345.6 | 4.95× faster |
| argwhere | 1,024 elements | 3,409.7 | 685.2 | 4.98× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,711.1 | 544.3 | 4.98× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,333.2 | 462.6 | 5.04× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,005.3 | 199.0 | 5.05× faster |
| unique: return index, return counts, return inverse | 512 elements | 14,768.5 | 2,911.5 | 5.07× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,614.0 | 1,302.0 | 5.08× faster |
| linspace: endpoint=False | 512 samples | 2,941.6 | 578.3 | 5.09× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 5,131.2 | 1,000.1 | 5.13× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,443.8 | 472.7 | 5.17× faster |
| Output reuse: any | 8 × 3, float64 | 1,309.0 | 251.3 | 5.21× faster |
| amax | 1,024 elements | 1,038.5 | 197.8 | 5.25× faster |
| amin | 1,024 elements | 1,050.9 | 199.7 | 5.26× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,116.3 | 211.2 | 5.29× faster |
| Output reuse: prod | 8 × 3, float64 | 1,162.3 | 219.9 | 5.29× faster |
| zeros like: dtype=int | 512 elements | 1,010.6 | 191.1 | 5.29× faster |
| Array method: mean | 3 elements | 1,360.4 | 256.3 | 5.31× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,912.0 | 1,102.0 | 5.36× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,912.5 | 1,102.0 | 5.37× faster |
| diagflat | 32 elements | 2,432.6 | 449.3 | 5.41× faster |
| 3D vector squared length | pre-existing rows | 358.1 | 65.1 | 5.50× faster |
| linalg.det | 32 × 32 | 5,612.8 | 1,019.8 | 5.50× faster |
| hstack | 3 elements | 926.0 | 168.1 | 5.51× faster |
| argmin | 1,024 elements | 1,027.3 | 186.0 | 5.52× faster |
| std | 1,024 elements | 5,713.9 | 1,031.8 | 5.54× faster |
| 2D vector squared length | pre-existing rows | 359.3 | 64.8 | 5.54× faster |
| Output reuse: all | 8 × 3, float64 | 1,219.9 | 219.9 | 5.55× faster |
| Arguments: unique options | 512 elements | 16,350.2 | 2,936.1 | 5.57× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,265.0 | 1,302.0 | 5.58× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,651.7 | 1,371.2 | 5.58× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,714.0 | 1,202.0 | 5.59× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,612.0 | 1,002.0 | 5.60× faster |
| Output reuse: amax | 8 × 3, float64 | 1,293.3 | 230.4 | 5.61× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,999.2 | 355.9 | 5.62× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,213.0 | 1,102.0 | 5.64× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 2,010.6 | 356.0 | 5.65× faster |
| ones like | 3 elements | 722.3 | 126.2 | 5.72× faster |
| Output reuse: amin | 512 × 3, float64 | 8,597.4 | 1,497.4 | 5.74× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,715.3 | 472.7 | 5.74× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,333.9 | 578.3 | 5.77× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,810.9 | 314.1 | 5.77× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,363.0 | 1,102.0 | 5.77× faster |
| Output reuse: nanmin | 512 × 3, float64 | 8,953.3 | 1,549.8 | 5.78× faster |
| Output reuse: sinh | 512 × 3, float64 | 20,948.7 | 3,618.0 | 5.79× faster |
| ravel multi index | 1,024 elements | 3,653.9 | 627.3 | 5.82× faster |
| ones | 3 elements | 554.7 | 95.2 | 5.83× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,356.1 | 230.4 | 5.89× faster |
| unique: return index | 8 elements | 2,433.7 | 412.3 | 5.90× faster |
| around | 3 elements | 707.6 | 119.7 | 5.91× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,716.0 | 1,303.0 | 5.92× faster |
| argmin | 3 elements | 731.6 | 122.2 | 5.99× faster |
| Array method: sum | 1,024 elements | 1,006.0 | 168.0 | 5.99× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,613.0 | 1,102.0 | 6.00× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,614.0 | 1,102.0 | 6.00× faster |
| Array protocol: contains | 1,024 int64 elements | 1,137.1 | 189.1 | 6.01× faster |
| random.uniform | 3 elements | 1,066.0 | 177.1 | 6.02× faster |
| Output reuse: amin | 8 × 3, float64 | 1,392.7 | 230.4 | 6.04× faster |
| argsort | 3 elements, non-monotonic | 821.8 | 135.6 | 6.06× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,365.5 | 2,202.5 | 6.07× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,512.0 | 902.0 | 6.11× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 9,956.3 | 1,629.2 | 6.11× faster |
| argmax | 3 elements | 751.0 | 122.7 | 6.12× faster |
| ptp | 3 elements | 1,289.0 | 209.5 | 6.15× faster |
| determinant | 32 × 32 | 6,231.4 | 1,010.8 | 6.16× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,814.0 | 1,102.0 | 6.18× faster |
| linspace: dtype=int64 | 8 samples | 2,926.6 | 472.7 | 6.19× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,769.8 | 282.7 | 6.26× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,322.5 | 211.2 | 6.26× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,516.4 | 879.3 | 6.27× faster |
| diagflat | 3 elements | 2,184.2 | 346.6 | 6.30× faster |
| linspace: dtype=bool | 8 samples | 2,981.9 | 472.7 | 6.31× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 9,780.3 | 1,548.8 | 6.31× faster |
| searchsorted | 3 elements | 627.3 | 99.2 | 6.32× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,712.0 | 902.0 | 6.33× faster |
| Output reuse: nansum | 512 × 3, float64 | 7,309.2 | 1,151.9 | 6.35× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,014.5 | 1,102.0 | 6.37× faster |
| sum | 1,024 elements | 1,080.1 | 169.3 | 6.38× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,812.0 | 902.0 | 6.44× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,861.1 | 442.5 | 6.47× faster |
| zeros like | 1,024 elements | 882.0 | 134.9 | 6.54× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,722.6 | 261.8 | 6.58× faster |
| isclose | 1,024 elements | 9,953.8 | 1,505.0 | 6.61× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 9,951.3 | 1,503.5 | 6.62× faster |
| zeros like | 3 elements | 624.8 | 92.7 | 6.74× faster |
| linspace: retstep=True | 8 samples | 2,715.3 | 402.3 | 6.75× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,327.5 | 196.1 | 6.77× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,516.0 | 1,103.0 | 6.81× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,516.0 | 1,102.0 | 6.82× faster |
| round | 3 elements | 638.6 | 93.6 | 6.82× faster |
| outer | 3 elements | 1,197.9 | 175.5 | 6.83× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,263.0 | 902.0 | 6.94× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,313.5 | 902.0 | 7.00× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,014.0 | 1,002.0 | 7.00× faster |
| linspace | 1,024 elements | 3,194.1 | 451.1 | 7.08× faster |
| tile | 1,024 elements | 2,117.4 | 297.2 | 7.12× faster |
| interp.unordered | 1,024 elements | 35,672.0 | 4,956.9 | 7.20× faster |
| any | 3 elements | 1,246.6 | 172.8 | 7.21× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,812.0 | 802.0 | 7.25× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,812.0 | 802.0 | 7.25× faster |
| linspace: dtype=float64 | 8 samples | 2,956.7 | 397.2 | 7.44× faster |
| prod | 3 elements | 971.1 | 130.4 | 7.45× faster |
| isneginf | 3 elements | 909.3 | 119.9 | 7.58× faster |
| linspace: endpoint=False | 8 samples | 2,373.4 | 311.8 | 7.61× faster |
| nansum | 1,024 elements, finite/NaN | 4,297.0 | 564.1 | 7.62× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 27,450.1 | 3,530.0 | 7.78× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,324.4 | 3,479.7 | 7.85× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,733.1 | 219.9 | 7.88× faster |
| unique with inverse indices | 8 elements, float64, reversed | 7,114.5 | 902.0 | 7.89× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,486.3 | 188.4 | 7.89× faster |
| interp.periodic | 3 elements | 5,264.6 | 663.3 | 7.94× faster |
| cumprod | 3 elements | 918.0 | 115.0 | 7.98× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,413.0 | 802.0 | 8.00× faster |
| allclose | 1,024 elements | 11,229.9 | 1,402.3 | 8.01× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,659.4 | 206.2 | 8.05× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,274.3 | 1,498.5 | 8.19× faster |
| 3D vector squared distance | pre-existing rows | 563.6 | 68.4 | 8.24× faster |
| Arguments: interp period | 8 elements | 6,128.8 | 743.2 | 8.25× faster |
| amax | 3 elements | 926.5 | 111.7 | 8.29× faster |
| 2D vector squared distance | pre-existing rows | 573.7 | 68.9 | 8.33× faster |
| indices | 2 × 2 | 1,632.2 | 196.0 | 8.33× faster |
| squared distance | 3 elements | 589.8 | 70.8 | 8.33× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,534.3 | 3,057.3 | 8.35× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,353.3 | 281.6 | 8.36× faster |
| cumsum | 3 elements | 1,025.6 | 122.6 | 8.37× faster |
| amin | 3 elements | 921.3 | 110.1 | 8.37× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,529.3 | 3,012.0 | 8.48× faster |
| isposinf | 3 elements | 1,071.6 | 125.2 | 8.56× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,748.8 | 204.2 | 8.56× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,157.8 | 3,052.2 | 8.57× faster |
| sum | 3 elements | 920.4 | 106.8 | 8.62× faster |
| 3D vector length (norm) | pre-existing rows | 647.9 | 74.1 | 8.74× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 26,042.1 | 2,956.7 | 8.81× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,946.9 | 219.8 | 8.86× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 16,654.6 | 1,877.1 | 8.87× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,892.0 | 3,027.1 | 8.88× faster |
| Output reuse: arcsin | 512 × 3, float64 | 31,488.5 | 3,518.5 | 8.95× faster |
| Output reuse: mean | 8 × 3, float64 | 2,157.2 | 240.8 | 8.96× faster |
| fabs | 1,024 elements | 1,954.2 | 217.9 | 8.97× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,080.6 | 895.0 | 9.03× faster |
| clip | 3 elements | 1,366.8 | 149.4 | 9.15× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,339.5 | 2,976.8 | 9.18× faster |
| 2D vector length (norm) | pre-existing rows | 705.3 | 76.0 | 9.28× faster |
| roll | 1,024 elements | 4,552.6 | 490.3 | 9.29× faster |
| any | 1,024 elements | 1,382.2 | 147.7 | 9.36× faster |
| linalg.norm | 3 elements | 760.6 | 80.7 | 9.43× faster |
| cross | 1,024 × 3 | 16,320.7 | 1,721.5 | 9.48× faster |
| mean | 1,024 elements | 1,925.9 | 202.7 | 9.50× faster |
| all | 3 elements | 1,099.2 | 114.1 | 9.63× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,534.1 | 261.8 | 9.68× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,256.7 | 335.1 | 9.72× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,765.0 | 181.0 | 9.75× faster |
| 2D vector distance | pre-existing rows | 956.9 | 97.7 | 9.79× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,373.4 | 241.4 | 9.83× faster |
| 3D vector distance | pre-existing rows | 965.2 | 97.4 | 9.91× faster |
| distance | 3 elements | 1,055.5 | 106.0 | 9.96× faster |
| Output reuse: all | 512 × 3, float64 | 5,262.1 | 523.6 | 10.05× faster |
| nansum | 3 elements, finite/NaN | 2,350.2 | 230.5 | 10.20× faster |
| sort | 1,024 elements, non-monotonic, repeated | 15,937.5 | 1,544.4 | 10.32× faster |
| Output reuse: var | 8 × 3, float64 | 4,989.7 | 481.7 | 10.36× faster |
| Output reuse: any | 512 × 3, float64 | 5,042.2 | 481.7 | 10.47× faster |
| mean | 3 elements | 1,701.7 | 161.3 | 10.55× faster |
| Output reuse: std | 8 × 3, float64 | 5,565.7 | 513.1 | 10.85× faster |
| random.randint | 3 elements | 2,581.0 | 224.5 | 11.50× faster |
| linalg.det | 3 × 3 | 1,485.4 | 128.1 | 11.60× faster |
| unique: return counts | 8 elements | 4,384.8 | 372.1 | 11.78× faster |
| linspace | 3 elements | 2,512.1 | 203.3 | 12.36× faster |
| normalize | 3 elements | 1,165.4 | 94.1 | 12.38× faster |
| 2D vector normalization | pre-existing rows | 1,079.2 | 85.9 | 12.56× faster |
| 3D vector normalization | pre-existing rows | 1,096.2 | 86.7 | 12.64× faster |
| determinant | 3 × 3 | 1,422.8 | 109.5 | 12.99× faster |
| tile | 3 elements | 1,868.6 | 141.6 | 13.20× faster |
| argwhere | 3 elements | 1,584.6 | 119.5 | 13.26× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,837.3 | 2,081.8 | 13.37× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,608.0 | 563.2 | 13.51× faster |
| Arguments: unique equal nan | 8 elements | 5,108.1 | 376.8 | 13.56× faster |
| mean method: out | 512 × 4 × 3, float64 | 29,179.9 | 2,152.1 | 13.56× faster |
| roll | 3 elements | 4,231.0 | 307.5 | 13.76× faster |
| Arguments: unique options | 8 elements | 8,792.7 | 638.5 | 13.77× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,653.3 | 533.0 | 14.36× faster |
| Arguments: var correction | 8 × 3, float64 | 5,568.7 | 387.3 | 14.38× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,333.1 | 361.2 | 14.76× faster |
| nanmax | 3 elements, finite/NaN | 1,632.7 | 110.2 | 14.82× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,279.2 | 1,835.4 | 14.86× faster |
| Array protocol: contains | 3 int64 elements | 970.7 | 64.2 | 15.12× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,929.8 | 387.3 | 15.31× faster |
| nanmin | 3 elements, finite/NaN | 1,631.2 | 105.2 | 15.51× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,927.8 | 1,800.2 | 15.51× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,438.8 | 1,614.1 | 15.76× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,636.7 | 355.9 | 15.84× faster |
| Arguments: std ddof | 8 × 3, float64 | 6,024.0 | 366.4 | 16.44× faster |
| Arguments: std correction | 8 × 3, float64 | 5,956.0 | 345.4 | 17.24× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,876.9 | 1,503.5 | 17.88× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,660.0 | 1,397.9 | 18.36× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,509.8 | 1,377.8 | 19.24× faster |
| Output reuse: ptp | 512 × 3, float64 | 16,466.8 | 816.8 | 20.16× faster |
| unique | 3 elements | 4,416.0 | 216.0 | 20.44× faster |
| std | 3 elements | 4,939.0 | 214.4 | 23.04× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 19,930.1 | 758.9 | 26.26× faster |
| unique: axis=0, return index | 8 × 2 | 14,813.8 | 472.7 | 31.34× faster |
| isclose | 3 elements | 8,203.9 | 252.8 | 32.45× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 20,697.0 | 633.6 | 32.67× faster |
| unique: axis=0, return counts | 512 × 2 | 131,905.5 | 3,726.0 | 35.40× faster |
| unique: axis=0, return index | 512 × 2 | 138,502.8 | 3,902.1 | 35.49× faster |
| unique: axis=0, return counts | 8 × 2 | 17,237.4 | 482.7 | 35.71× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 192,816.2 | 5,312.2 | 36.30× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 146,150.9 | 3,992.6 | 36.61× faster |
| allclose | 3 elements | 9,358.8 | 155.1 | 60.34× faster |
| 3D vector cross product | pre-existing rows | 10,143.2 | 89.8 | 112.95× faster |
| cross | 3 elements | 11,509.8 | 99.6 | 115.56× faster |
| Array protocol: repr | 3 int64 elements | 12,440.0 | 105.5 | 117.91× faster |
| coplanar | 4 points | 13,237.9 | 53.9 | 245.60× faster |
| coplanar | 1,024 points | 654,673.0 | 1,080.3 | 606.01× faster |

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

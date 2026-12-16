# nvarray full benchmark (aarch64, linux)

**2026-12-15 19:24 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1991/1997**
Median nvarray vs NumPy: **2.11× faster** · Average nvarray vs NumPy: **3.74× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| ascontiguousarray **NumPy wins** | 3 elements | 57.8 | 61.4 | 1.06× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 58.8 | 61.4 | 1.04× slower |
| asarray **NumPy wins** | 3 elements | 58.3 | 60.4 | 1.04× slower |
| asarray **NumPy wins** | 1,024 elements | 58.3 | 59.3 | 1.02× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 50.9 | 51.1 | 1.00× slower |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,107.0 | 1,107.0 | same speed |
| Array protocol: len | 1,024 int64 elements | 50.8 | 50.7 | 1.00× faster |
| Array method: transpose | 3 elements | 169.4 | 163.9 | 1.03× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 82,200.5 | 79,420.4 | 1.04× faster |
| Array method: tolist | 3 elements | 122.8 | 117.6 | 1.04× faster |
| Array method: tobytes | 1,024 elements | 199.8 | 191.3 | 1.04× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 69,275.8 | 65,507.0 | 1.06× faster |
| Arguments: asarray copy | 512 × 3, float64 | 182.5 | 172.4 | 1.06× faster |
| Arguments: array copy | 512 × 3, float64 | 182.6 | 172.4 | 1.06× faster |
| Array method: tolist | 1,024 elements | 15,857.2 | 14,818.8 | 1.07× faster |
| Arguments: array copy | 8 × 3, float64 | 152.1 | 142.0 | 1.07× faster |
| Arguments: asarray copy | 8 × 3, float64 | 152.1 | 142.0 | 1.07× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 744.5 | 695.0 | 1.07× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 8,655.5 | 8,051.0 | 1.08× faster |
| fromiter | 1,024 elements | 13,233.5 | 12,297.3 | 1.08× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,308.0 | 1,207.0 | 1.08× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,039.3 | 958.5 | 1.08× faster |
| Array method: transpose | 1,024 elements | 165.9 | 152.9 | 1.09× faster |
| Array method: tobytes | 3 elements | 90.7 | 83.3 | 1.09× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,207.0 | 1,107.0 | 1.09× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,207.0 | 1,107.0 | 1.09× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,208.0 | 1,107.0 | 1.09× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,107.0 | 1,007.0 | 1.10× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,107.0 | 1,007.0 | 1.10× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,107.0 | 1,006.5 | 1.10× faster |
| in-place mod | 1,024 elements | 2,231.0 | 2,028.0 | 1.10× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,107.0 | 1,006.0 | 1.10× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,107.0 | 1,006.0 | 1.10× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,107.0 | 1,006.0 | 1.10× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,107.0 | 1,006.0 | 1.10× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,107.0 | 1,006.0 | 1.10× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,107.0 | 1,006.0 | 1.10× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,107.0 | 1,006.0 | 1.10× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,107.0 | 1,006.0 | 1.10× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,714.0 | 2,463.0 | 1.10× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 1,006.0 | 905.0 | 1.11× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 68,219.2 | 61,270.2 | 1.11× faster |
| interp | 1,024 elements | 2,986.4 | 2,680.7 | 1.11× faster |
| Arguments: astype copy | 512 × 3, float64 | 192.8 | 172.4 | 1.12× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 893.5 | 794.0 | 1.13× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 906.0 | 805.0 | 1.13× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 894.0 | 794.0 | 1.13× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,116.0 | 2,764.5 | 1.13× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 794.0 | 695.0 | 1.14× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 794.0 | 695.0 | 1.14× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 794.0 | 695.0 | 1.14× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 892.6 | 781.0 | 1.14× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 55,588.2 | 48,589.3 | 1.14× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,116.0 | 2,714.0 | 1.15× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,157.5 | 1,007.0 | 1.15× faster |
| Arguments: fromiter count | 512 Python integers | 7,084.6 | 6,111.0 | 1.16× faster |
| Output reuse: radians | 8 × 3, float64 | 294.2 | 253.6 | 1.16× faster |
| in-place power | 3 elements | 710.0 | 609.0 | 1.17× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,814.5 | 2,413.0 | 1.17× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,167.0 | 2,714.0 | 1.17× faster |
| Arguments: astype copy | 8 × 3, float64 | 172.4 | 147.1 | 1.17× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,714.0 | 2,312.0 | 1.17× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,235.3 | 1,044.2 | 1.18× faster |
| Output reuse: sqrt | 512 × 3, float64 | 720.1 | 603.6 | 1.19× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,207.0 | 1,007.0 | 1.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,207.0 | 1,007.0 | 1.20× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,207.0 | 1,007.0 | 1.20× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,191.0 | 993.0 | 1.20× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,191.0 | 993.0 | 1.20× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,207.0 | 1,006.0 | 1.20× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,207.0 | 1,006.0 | 1.20× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,191.0 | 992.5 | 1.20× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,207.5 | 1,006.0 | 1.20× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,191.0 | 992.0 | 1.20× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,191.0 | 992.0 | 1.20× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,208.0 | 1,006.0 | 1.20× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,208.0 | 1,006.0 | 1.20× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,208.0 | 1,006.0 | 1.20× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,208.0 | 1,006.0 | 1.20× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 127.4 | 105.9 | 1.20× faster |
| Array method: prod | 1,024 elements | 1,412.3 | 1,171.5 | 1.21× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,283.0 | 1,886.0 | 1.21× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,166.5 | 2,613.0 | 1.21× faster |
| atleast 1d | 3 elements | 182.1 | 150.1 | 1.21× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,375.0 | 2,779.0 | 1.21× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,814.0 | 2,312.0 | 1.22× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,815.0 | 2,312.0 | 1.22× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,092.0 | 894.0 | 1.22× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,107.0 | 906.0 | 1.22× faster |
| in-place power | 1,024 elements | 1,116.0 | 913.0 | 1.22× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,107.0 | 905.5 | 1.22× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,107.5 | 905.5 | 1.22× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,107.0 | 905.0 | 1.22× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,107.0 | 905.0 | 1.22× faster |
| Output reuse: sign | 512 × 3, float64 | 872.3 | 710.1 | 1.23× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,077.0 | 2,481.0 | 1.24× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,006.0 | 805.0 | 1.25× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 1,006.0 | 805.0 | 1.25× faster |
| in-place mod | 3 elements | 1,014.0 | 811.0 | 1.25× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 1,006.5 | 805.0 | 1.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,005.5 | 804.0 | 1.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 993.0 | 794.0 | 1.25× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 1,007.0 | 805.0 | 1.25× faster |
| Output reuse: isnan | 512 × 3, float64 | 497.0 | 395.6 | 1.26× faster |
| Output reuse: isinf | 512 × 3, float64 | 486.9 | 385.5 | 1.26× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,409.0 | 1,107.0 | 1.27× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,390.0 | 1,092.0 | 1.27× faster |
| Array protocol: reversed | 3 int64 elements | 267.5 | 210.1 | 1.27× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,085.0 | 1,637.5 | 1.27× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,157.0 | 906.0 | 1.28× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,157.5 | 906.0 | 1.28× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,157.0 | 905.0 | 1.28× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,157.5 | 905.0 | 1.28× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,765.0 | 3,722.5 | 1.28× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 893.0 | 695.0 | 1.28× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 893.0 | 695.0 | 1.28× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 893.0 | 695.0 | 1.28× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 893.0 | 695.0 | 1.28× faster |
| in-place floor divide | 3 elements | 913.0 | 710.0 | 1.29× faster |
| Output reuse: log1p | 8 × 3, float64 | 365.2 | 284.0 | 1.29× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 893.0 | 694.0 | 1.29× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,368.0 | 3,375.0 | 1.29× faster |
| frombuffer.writable | 3 elements | 156.4 | 120.4 | 1.30× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,308.5 | 1,007.0 | 1.30× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,310.0 | 1,008.0 | 1.30× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,308.0 | 1,006.0 | 1.30× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,308.0 | 1,006.0 | 1.30× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,308.0 | 1,006.0 | 1.30× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,309.0 | 1,006.5 | 1.30× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,309.0 | 1,006.0 | 1.30× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,309.0 | 1,006.0 | 1.30× faster |
| Output reuse: log | 8 × 3, float64 | 344.9 | 263.7 | 1.31× faster |
| Output reuse: log2 | 8 × 3, float64 | 344.9 | 263.7 | 1.31× faster |
| Output reuse: arcsin | 8 × 3, float64 | 344.9 | 263.7 | 1.31× faster |
| Output reuse: arctan | 8 × 3, float64 | 344.9 | 263.7 | 1.31× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,730.0 | 2,084.0 | 1.31× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,084.0 | 1,588.5 | 1.31× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 8,454.0 | 6,441.0 | 1.31× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,516.0 | 1,912.0 | 1.32× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,318.5 | 3,276.0 | 1.32× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 11,832.7 | 8,931.2 | 1.32× faster |
| frombuffer.writable | 1,024 elements | 158.9 | 119.9 | 1.33× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,191.0 | 894.0 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 794.0 | 596.0 | 1.33× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,207.0 | 906.0 | 1.33× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,207.0 | 906.0 | 1.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,005.0 | 754.0 | 1.33× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,191.0 | 893.5 | 1.33× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,619.0 | 2,714.5 | 1.33× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,208.0 | 906.0 | 1.33× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,208.0 | 906.0 | 1.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,208.0 | 906.0 | 1.33× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,208.0 | 906.0 | 1.33× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,208.0 | 906.0 | 1.33× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,208.0 | 906.0 | 1.33× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,208.0 | 906.0 | 1.33× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,208.0 | 906.0 | 1.33× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,207.5 | 905.5 | 1.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,005.5 | 754.0 | 1.33× faster |
| Arguments: empty like shape | 8 × 3, float64 | 324.6 | 243.4 | 1.33× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,191.0 | 893.0 | 1.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,191.0 | 893.0 | 1.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,191.0 | 893.0 | 1.33× faster |
| Array method: ravel | 3 elements | 108.3 | 81.2 | 1.33× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 993.0 | 744.5 | 1.33× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 993.0 | 744.5 | 1.33× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,192.0 | 893.5 | 1.33× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,191.5 | 893.0 | 1.33× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,192.0 | 893.0 | 1.33× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,356.0 | 1,015.5 | 1.34× faster |
| Array method: ravel | 1,024 elements | 109.1 | 81.6 | 1.34× faster |
| zeros | 1,024 elements | 185.9 | 138.9 | 1.34× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,680.1 | 1,985.0 | 1.35× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,315.0 | 1,711.0 | 1.35× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,315.0 | 1,710.0 | 1.35× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 955.0 | 704.0 | 1.36× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 12,109.7 | 8,926.2 | 1.36× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 12,190.3 | 8,976.4 | 1.36× faster |
| Array method: tolist.rows | 3 × 3 float64 | 230.3 | 169.4 | 1.36× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,375.0 | 2,481.5 | 1.36× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,217.0 | 2,362.0 | 1.36× faster |
| Array method: reshape | 1,024 elements | 166.2 | 121.9 | 1.36× faster |
| Output reuse: trunc | 8 × 3, float64 | 284.0 | 207.9 | 1.37× faster |
| Output reuse: logical not | 8 × 3, float64 | 284.0 | 207.9 | 1.37× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,308.0 | 956.0 | 1.37× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 12,982.5 | 9,460.0 | 1.37× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,107.0 | 806.0 | 1.37× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,107.0 | 805.5 | 1.37× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,107.0 | 805.5 | 1.37× faster |
| Output reuse: exp | 8 × 3, float64 | 334.8 | 243.5 | 1.37× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,107.0 | 805.0 | 1.38× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,107.0 | 805.0 | 1.38× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,107.0 | 805.0 | 1.38× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,107.0 | 805.0 | 1.38× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,107.0 | 805.0 | 1.38× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,107.0 | 805.0 | 1.38× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,107.0 | 805.0 | 1.38× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,317.0 | 2,412.0 | 1.38× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,092.0 | 794.0 | 1.38× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,092.0 | 794.0 | 1.38× faster |
| minimum | 1,024 elements | 430.6 | 311.7 | 1.38× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 3,573.0 | 2,581.0 | 1.38× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 893.0 | 645.0 | 1.38× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,504.0 | 6,139.0 | 1.39× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 436.1 | 314.4 | 1.39× faster |
| sqrt out | 512 elements | 432.8 | 312.0 | 1.39× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,258.0 | 906.0 | 1.39× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,516.0 | 1,811.0 | 1.39× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,176.5 | 2,283.0 | 1.39× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,283.0 | 1,638.0 | 1.39× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,409.0 | 1,007.0 | 1.40× faster |
| Output reuse: negative | 8 × 3, float64 | 284.0 | 202.9 | 1.40× faster |
| random.seed | seed value | 1,173.1 | 837.9 | 1.40× faster |
| Arguments: bincount weights | 8 elements | 355.0 | 253.5 | 1.40× faster |
| Output reuse: positive | 8 × 3, float64 | 284.0 | 202.8 | 1.40× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,407.5 | 1,005.0 | 1.40× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,390.0 | 992.5 | 1.40× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,390.0 | 992.5 | 1.40× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,408.0 | 1,005.0 | 1.40× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,021.0 | 2,865.0 | 1.40× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,616.5 | 1,862.0 | 1.41× faster |
| sqrt | 1,024 elements | 511.6 | 363.5 | 1.41× faster |
| count nonzero | 1,024 elements | 520.0 | 369.3 | 1.41× faster |
| atleast 1d | 1,024 elements | 210.0 | 149.1 | 1.41× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,077.5 | 2,184.0 | 1.41× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,115.7 | 791.2 | 1.41× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,415.0 | 1,711.0 | 1.41× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,415.5 | 1,711.0 | 1.41× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,382.0 | 1,687.0 | 1.41× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,416.0 | 1,711.0 | 1.41× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,121.5 | 2,915.0 | 1.41× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,122.0 | 2,915.0 | 1.41× faster |
| arange | 1,024 elements | 549.2 | 388.1 | 1.42× faster |
| maximum | 1,024 elements | 438.3 | 309.7 | 1.42× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,418.0 | 2,412.0 | 1.42× faster |
| Output reuse: multiply | 512 × 3, float64 | 649.1 | 456.5 | 1.42× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 992.0 | 695.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,005.0 | 704.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,005.0 | 704.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,005.0 | 704.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,005.0 | 704.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,005.0 | 704.0 | 1.43× faster |
| in-place bitwise or | 3 elements | 1,014.0 | 710.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,005.5 | 704.0 | 1.43× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 993.0 | 695.0 | 1.43× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,006.0 | 704.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,005.0 | 703.0 | 1.43× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 993.0 | 694.0 | 1.43× faster |
| Output reuse: logical not | 512 × 3, float64 | 857.1 | 598.5 | 1.43× faster |
| subtract | 1,024 elements | 440.5 | 307.5 | 1.43× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,317.0 | 2,312.0 | 1.43× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,317.0 | 2,312.0 | 1.43× faster |
| Output reuse: ceil | 8 × 3, float64 | 284.0 | 197.8 | 1.44× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 10,266.0 | 7,146.0 | 1.44× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 365.1 | 253.5 | 1.44× faster |
| fmin | 1,024 elements | 401.7 | 278.8 | 1.44× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,632.4 | 5,295.2 | 1.44× faster |
| concatenate | 1,024 elements | 617.3 | 428.1 | 1.44× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,290.0 | 894.0 | 1.44× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,308.0 | 906.0 | 1.44× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,308.0 | 906.0 | 1.44× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,308.0 | 906.0 | 1.44× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,308.0 | 906.0 | 1.44× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,308.5 | 906.0 | 1.44× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,308.5 | 906.0 | 1.44× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,308.0 | 905.5 | 1.44× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,309.0 | 906.0 | 1.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,307.0 | 904.0 | 1.45× faster |
| hypot | 1,024 elements | 4,024.3 | 2,774.9 | 1.45× faster |
| fromiter | 3 elements | 397.7 | 273.8 | 1.45× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,216.5 | 2,212.0 | 1.45× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,588.0 | 1,091.0 | 1.46× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,085.2 | 745.5 | 1.46× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 339.8 | 233.3 | 1.46× faster |
| empty | 3 elements | 120.6 | 82.8 | 1.46× faster |
| fmax | 1,024 elements | 396.2 | 271.9 | 1.46× faster |
| divide | 1,024 elements | 452.6 | 310.3 | 1.46× faster |
| add | 1,024 elements | 430.0 | 294.4 | 1.46× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,819.5 | 2,614.0 | 1.46× faster |
| Output reuse: signbit | 512 × 3, float64 | 385.5 | 263.7 | 1.46× faster |
| true divide | 1,024 elements | 453.4 | 309.2 | 1.47× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,184.0 | 1,489.0 | 1.47× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,318.0 | 2,262.0 | 1.47× faster |
| where(condition): 2d | 8 × 2 | 443.3 | 302.2 | 1.47× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 4,516.5 | 3,077.0 | 1.47× faster |
| Output reuse: sqrt | 8 × 3, float64 | 284.0 | 192.7 | 1.47× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,815.0 | 1,910.0 | 1.47× faster |
| multiply | 1,024 elements | 439.0 | 297.7 | 1.47× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,077.0 | 2,085.0 | 1.48× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,116.0 | 2,111.0 | 1.48× faster |
| nvarray | 3 elements | 123.7 | 83.7 | 1.48× faster |
| unique | 1,024 elements | 7,494.1 | 5,069.6 | 1.48× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,375.0 | 2,283.0 | 1.48× faster |
| var | 1,024 elements | 5,088.1 | 3,439.0 | 1.48× faster |
| Array method: reshape | 3 elements | 158.5 | 107.0 | 1.48× faster |
| var | 3 elements | 4,333.2 | 2,921.5 | 1.48× faster |
| Output reuse: less | 512 × 3, float64 | 557.9 | 375.3 | 1.49× faster |
| where(condition): 1d | 8 elements | 292.2 | 196.5 | 1.49× faster |
| divmod | 1,024 elements | 4,831.5 | 3,244.4 | 1.49× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,681.8 | 2,464.7 | 1.49× faster |
| empty | 1,024 elements | 152.8 | 102.0 | 1.50× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,208.0 | 806.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 893.5 | 596.0 | 1.50× faster |
| in-place right shift | 3 elements | 913.0 | 609.0 | 1.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,084.0 | 1,390.0 | 1.50× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,207.0 | 805.0 | 1.50× faster |
| integer divmod | 1,024 elements, int64 | 1,701.1 | 1,134.5 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,489.0 | 993.0 | 1.50× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,084.5 | 1,390.0 | 1.50× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,222.0 | 2,815.0 | 1.50× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,509.0 | 3,673.0 | 1.50× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,207.5 | 805.0 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,207.5 | 805.0 | 1.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,209.0 | 806.0 | 1.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,209.0 | 806.0 | 1.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,191.0 | 794.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,191.0 | 794.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,191.0 | 794.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,191.0 | 794.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,191.0 | 794.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,085.0 | 1,390.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,191.0 | 794.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,191.0 | 794.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,191.0 | 794.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,191.0 | 794.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,191.0 | 794.0 | 1.50× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 894.0 | 596.0 | 1.50× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,191.0 | 794.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 894.0 | 596.0 | 1.50× faster |
| Output reuse: arccos | 8 × 3, float64 | 365.1 | 243.4 | 1.50× faster |
| isnan | 1,024 elements | 318.0 | 212.0 | 1.50× faster |
| Arguments: transpose axes | 8 × 3, float64 | 395.6 | 263.7 | 1.50× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 730.3 | 486.8 | 1.50× faster |
| Output reuse: tan | 8 × 3, float64 | 365.2 | 243.4 | 1.50× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,619.0 | 2,412.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,509.5 | 1,006.0 | 1.50× faster |
| in-place bitwise and | 1,024 elements | 1,217.0 | 811.0 | 1.50× faster |
| in-place left shift | 1,024 elements | 1,217.0 | 811.0 | 1.50× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,208.0 | 805.0 | 1.50× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,208.0 | 805.0 | 1.50× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,208.0 | 805.0 | 1.50× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,208.0 | 805.0 | 1.50× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,208.0 | 805.0 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,208.0 | 805.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,191.5 | 794.0 | 1.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,085.0 | 1,389.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,192.0 | 794.0 | 1.50× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,192.0 | 794.0 | 1.50× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 649.1 | 431.1 | 1.51× faster |
| sign | 1,024 elements | 671.7 | 446.1 | 1.51× faster |
| Arguments: fromiter count | 8 Python integers | 527.4 | 350.0 | 1.51× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 841.8 | 557.9 | 1.51× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,274.1 | 3,485.8 | 1.51× faster |
| concatenate | 3 elements | 399.7 | 263.7 | 1.52× faster |
| fabs | 3 elements | 214.6 | 141.5 | 1.52× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,221.6 | 4,757.5 | 1.52× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,886.0 | 1,241.0 | 1.52× faster |
| Arguments: astype dtype | 512 × 3, float64 | 618.7 | 405.7 | 1.53× faster |
| bincount | 3 elements | 244.5 | 160.3 | 1.53× faster |
| nvarray | 1,024 elements | 189.0 | 123.8 | 1.53× faster |
| integer mod | 1,024 elements, int64 | 1,537.1 | 1,006.3 | 1.53× faster |
| zeros | 3 elements | 123.3 | 80.7 | 1.53× faster |
| copysign | 3 elements | 230.8 | 150.9 | 1.53× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,617.0 | 1,711.0 | 1.53× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,617.0 | 1,711.0 | 1.53× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,308.0 | 855.0 | 1.53× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,617.0 | 1,710.5 | 1.53× faster |
| flip | 1,024 elements | 351.0 | 229.3 | 1.53× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,309.0 | 855.0 | 1.53× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,157.0 | 755.0 | 1.53× faster |
| float64 | scalar 1,024 | 109.6 | 71.5 | 1.53× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,283.0 | 1,489.0 | 1.53× faster |
| isinf | 1,024 elements | 322.1 | 210.0 | 1.53× faster |
| Output reuse: rint | 512 × 3, float64 | 436.1 | 284.0 | 1.54× faster |
| iterable | 3 elements | 112.1 | 73.0 | 1.54× faster |
| integer remainder | 1,024 elements, int64 | 1,538.9 | 1,001.2 | 1.54× faster |
| float64 | scalar 3 | 109.6 | 71.0 | 1.54× faster |
| ndim | 1,024 elements | 141.0 | 91.3 | 1.54× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,417.0 | 2,212.0 | 1.54× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,687.0 | 1,092.0 | 1.54× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,709.0 | 1,106.0 | 1.55× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,709.0 | 1,106.0 | 1.55× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,418.0 | 2,212.0 | 1.55× faster |
| log | 3 elements | 215.6 | 139.5 | 1.55× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,418.0 | 2,211.5 | 1.55× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,034.6 | 669.4 | 1.55× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,267.0 | 2,111.0 | 1.55× faster |
| Arguments: take clip | 512 × 3, float64 | 1,917.0 | 1,237.4 | 1.55× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,123.0 | 2,015.0 | 1.55× faster |
| integer greater equal | 1,024 elements, int64 | 353.2 | 227.7 | 1.55× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,524.0 | 2,915.0 | 1.55× faster |
| Output reuse: divmod | 8 × 3, float64 | 740.4 | 476.8 | 1.55× faster |
| Array protocol: unpickle | 3 int64 elements | 2,305.2 | 1,483.5 | 1.55× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,410.0 | 907.0 | 1.55× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,410.0 | 907.0 | 1.55× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,409.0 | 906.0 | 1.56× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,409.0 | 906.0 | 1.56× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,409.0 | 906.0 | 1.56× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,409.0 | 906.0 | 1.56× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,409.0 | 906.0 | 1.56× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,409.0 | 906.0 | 1.56× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,409.0 | 906.0 | 1.56× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,409.0 | 906.0 | 1.56× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,409.0 | 906.0 | 1.56× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 852.0 | 547.8 | 1.56× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,409.0 | 905.5 | 1.56× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,410.0 | 906.0 | 1.56× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,390.0 | 893.0 | 1.56× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,409.0 | 905.0 | 1.56× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,094.8 | 4,554.7 | 1.56× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,258.0 | 805.5 | 1.56× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 10,064.0 | 6,441.0 | 1.56× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,516.0 | 1,610.0 | 1.56× faster |
| power | 1,024 elements | 5,907.9 | 3,776.2 | 1.56× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,729.8 | 1,743.8 | 1.57× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,611.0 | 6,139.0 | 1.57× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,918.0 | 1,862.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,468.0 | 2,212.0 | 1.57× faster |
| arctan | 1,024 elements | 3,424.6 | 2,184.3 | 1.57× faster |
| flip | 3 elements | 353.1 | 225.2 | 1.57× faster |
| Arguments: transpose axes | 512 × 3, float64 | 461.4 | 294.2 | 1.57× faster |
| remainder | 1,024 elements | 4,307.0 | 2,745.8 | 1.57× faster |
| integer equal | 1,024 elements, int64 | 362.7 | 231.1 | 1.57× faster |
| square | 3 elements | 220.6 | 140.5 | 1.57× faster |
| squeeze | 1 × 3 | 243.0 | 154.7 | 1.57× faster |
| Output reuse: abs | 512 × 3, float64 | 446.3 | 284.1 | 1.57× faster |
| operator.floordiv | 1,024 elements | 1,132.8 | 721.1 | 1.57× faster |
| Output reuse: ceil | 512 × 3, float64 | 446.2 | 284.0 | 1.57× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 1,092.0 | 695.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,318.0 | 2,111.0 | 1.57× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,638.0 | 1,042.0 | 1.57× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 1,092.0 | 694.5 | 1.57× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,166.5 | 2,011.0 | 1.57× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,584.5 | 2,911.3 | 1.57× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,769.0 | 1,754.9 | 1.58× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,509.0 | 956.0 | 1.58× faster |
| integer less | 1,024 elements, int64 | 400.8 | 253.9 | 1.58× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 2,978.0 | 1,886.0 | 1.58× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,016.0 | 1,910.0 | 1.58× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,016.0 | 1,910.0 | 1.58× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,016.0 | 1,910.0 | 1.58× faster |
| integer floor divide | 1,024 elements, int64 | 1,176.5 | 744.6 | 1.58× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 943.0 | 596.0 | 1.58× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,349.0 | 852.0 | 1.58× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,076.9 | 679.3 | 1.59× faster |
| frombuffer | 1,024 elements | 189.3 | 119.4 | 1.59× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,717.0 | 1,711.0 | 1.59× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,714.0 | 1,709.0 | 1.59× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,717.5 | 1,711.0 | 1.59× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,714.0 | 1,708.5 | 1.59× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,718.0 | 1,711.0 | 1.59× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,718.0 | 1,711.0 | 1.59× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,680.0 | 1,687.0 | 1.59× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,717.0 | 1,710.0 | 1.59× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,116.0 | 1,960.0 | 1.59× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,480.0 | 7,850.0 | 1.59× faster |
| floor divide | 1,024 elements | 4,418.8 | 2,774.0 | 1.59× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,461.0 | 5,938.0 | 1.59× faster |
| vecdot | 1,024 elements | 736.0 | 461.1 | 1.60× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,353.0 | 5,233.0 | 1.60× faster |
| deg2rad | 3 elements | 191.9 | 120.2 | 1.60× faster |
| isfinite | 1,024 elements | 337.8 | 211.5 | 1.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,191.0 | 744.5 | 1.60× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,191.0 | 744.5 | 1.60× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,612.0 | 1,007.5 | 1.60× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,383.0 | 1,489.0 | 1.60× faster |
| frombuffer | 3 elements | 190.3 | 118.9 | 1.60× faster |
| Output reuse: abs | 8 × 3, float64 | 324.6 | 202.8 | 1.60× faster |
| power | 3 elements | 253.4 | 158.0 | 1.60× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,309.3 | 3,309.5 | 1.60× faster |
| multiply | 3 elements | 222.3 | 138.5 | 1.61× faster |
| sin out | 8 elements | 307.0 | 191.2 | 1.61× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,327.0 | 3,317.0 | 1.61× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,863.0 | 6,139.0 | 1.61× faster |
| integer less equal | 1,024 elements, int64 | 383.0 | 238.1 | 1.61× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,673.0 | 2,283.0 | 1.61× faster |
| random.rand | 1,024 elements | 3,799.7 | 2,360.7 | 1.61× faster |
| Output reuse: square | 8 × 3, float64 | 294.1 | 182.6 | 1.61× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,168.6 | 725.4 | 1.61× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,353.5 | 5,183.0 | 1.61× faster |
| less equal | 1,024 elements | 373.8 | 231.8 | 1.61× faster |
| Arguments: bincount weights | 512 elements | 852.0 | 527.4 | 1.62× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 10,165.0 | 6,290.0 | 1.62× faster |
| integer greater | 1,024 elements, int64 | 388.8 | 240.5 | 1.62× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,359.0 | 5,787.5 | 1.62× faster |
| operator.divmod | 1,024 elements | 1,745.2 | 1,079.0 | 1.62× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,767.5 | 1,711.0 | 1.62× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,768.0 | 1,711.0 | 1.62× faster |
| Arguments: empty like shape | 512 × 3, float64 | 344.9 | 213.0 | 1.62× faster |
| Output reuse: degrees | 8 × 3, float64 | 344.9 | 213.0 | 1.62× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,963.0 | 6,140.0 | 1.62× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 9,964.0 | 6,139.0 | 1.62× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,815.9 | 4,199.1 | 1.62× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,290.5 | 794.5 | 1.62× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,290.0 | 794.0 | 1.62× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,290.0 | 794.0 | 1.62× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,308.0 | 805.0 | 1.62× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,308.0 | 805.0 | 1.62× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,308.0 | 805.0 | 1.62× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,616.0 | 1,610.0 | 1.62× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,308.0 | 805.0 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,920.0 | 2,412.5 | 1.62× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,616.5 | 1,610.0 | 1.63× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,617.0 | 1,610.0 | 1.63× faster |
| around.decimals | 1,024 elements | 2,044.2 | 1,257.4 | 1.63× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,309.0 | 805.0 | 1.63× faster |
| indices | 32 × 32 | 2,059.5 | 1,266.1 | 1.63× faster |
| mod | 1,024 elements | 4,928.1 | 3,028.3 | 1.63× faster |
| array | 3 elements | 207.0 | 127.1 | 1.63× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,165.0 | 6,240.0 | 1.63× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,077.0 | 1,886.0 | 1.63× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,116.5 | 1,910.0 | 1.63× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,120.0 | 1,912.0 | 1.63× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,116.0 | 1,909.5 | 1.63× faster |
| Output reuse: trunc | 512 × 3, float64 | 497.0 | 304.3 | 1.63× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,717.0 | 1,660.5 | 1.64× faster |
| Output reuse: fmax | 512 × 3, float64 | 781.0 | 476.8 | 1.64× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 831.7 | 507.2 | 1.64× faster |
| Output reuse: expm1 | 8 × 3, float64 | 415.8 | 253.5 | 1.64× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,283.0 | 1,389.5 | 1.64× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,472.0 | 2,113.0 | 1.64× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,814.0 | 1,709.0 | 1.65× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,818.0 | 1,711.0 | 1.65× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,409.0 | 855.5 | 1.65× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,409.0 | 855.5 | 1.65× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,815.0 | 1,709.0 | 1.65× faster |
| less | 1,024 elements | 390.4 | 237.0 | 1.65× faster |
| Output reuse: isnan | 8 × 3, float64 | 284.0 | 172.4 | 1.65× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,581.4 | 959.1 | 1.65× faster |
| Output reuse: square | 512 × 3, float64 | 502.0 | 304.3 | 1.65× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,152.0 | 4,931.5 | 1.65× faster |
| greater equal | 1,024 elements | 390.0 | 235.8 | 1.65× faster |
| equal | 1,024 elements | 391.0 | 236.0 | 1.66× faster |
| degrees | 3 elements | 204.8 | 123.5 | 1.66× faster |
| Array method: astype | 1,024 elements | 430.5 | 259.6 | 1.66× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,375.0 | 2,035.0 | 1.66× faster |
| take | 1,024 elements | 1,353.8 | 815.3 | 1.66× faster |
| pow | 3 elements | 251.0 | 151.1 | 1.66× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,127.0 | 7,296.5 | 1.66× faster |
| add | 3 elements | 232.3 | 139.7 | 1.66× faster |
| Output reuse: log | 512 × 3, float64 | 5,299.5 | 3,185.3 | 1.66× faster |
| greater | 1,024 elements | 390.3 | 234.4 | 1.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,509.0 | 906.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 993.0 | 596.0 | 1.67× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,978.0 | 1,787.0 | 1.67× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,015.5 | 1,809.5 | 1.67× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 355.0 | 213.0 | 1.67× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,516.0 | 1,509.5 | 1.67× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,524.0 | 2,714.0 | 1.67× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 3,019.5 | 1,811.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 993.0 | 595.5 | 1.67× faster |
| subtract | 3 elements | 233.3 | 139.9 | 1.67× faster |
| in-place bitwise and | 3 elements | 1,014.0 | 608.0 | 1.67× faster |
| in-place left shift | 3 elements | 1,014.0 | 608.0 | 1.67× faster |
| round.decimals | 1,024 elements | 2,054.2 | 1,230.9 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 993.0 | 595.0 | 1.67× faster |
| in-place bitwise xor | 3 elements | 1,015.0 | 608.0 | 1.67× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,661.0 | 5,787.0 | 1.67× faster |
| Output reuse: minimum | 512 × 3, float64 | 781.0 | 466.7 | 1.67× faster |
| logical xor | 1,024 elements | 843.2 | 503.4 | 1.68× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,116.0 | 1,859.5 | 1.68× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,868.0 | 1,711.0 | 1.68× faster |
| integer multiply | 1,024 elements, int64 | 573.4 | 341.8 | 1.68× faster |
| Output reuse: isfinite | 512 × 3, float64 | 476.7 | 284.0 | 1.68× faster |
| integer operator.greater | 1,024 elements, int64 | 423.9 | 252.5 | 1.68× faster |
| rad2deg | 3 elements | 208.2 | 124.0 | 1.68× faster |
| radians | 3 elements | 205.2 | 122.2 | 1.68× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,061.2 | 3,012.8 | 1.68× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 426.0 | 253.5 | 1.68× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,370.6 | 3,195.3 | 1.68× faster |
| integer operator.greater equal | 1,024 elements, int64 | 404.7 | 240.5 | 1.68× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,164.5 | 6,039.0 | 1.68× faster |
| Output reuse: rint | 8 × 3, float64 | 324.6 | 192.8 | 1.68× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,216.5 | 1,910.0 | 1.68× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,217.0 | 1,910.0 | 1.68× faster |
| log | 1,024 elements | 3,494.6 | 2,074.0 | 1.68× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,375.2 | 816.0 | 1.69× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,968.5 | 1,761.0 | 1.69× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,358.5 | 805.5 | 1.69× faster |
| Arguments: tobytes order | 8 × 3, float64 | 273.8 | 162.3 | 1.69× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,714.0 | 1,608.5 | 1.69× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,428.0 | 3,217.0 | 1.69× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,720.0 | 1,612.0 | 1.69× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,718.0 | 1,610.0 | 1.69× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,359.0 | 805.0 | 1.69× faster |
| integer operator.equal | 1,024 elements, int64 | 406.6 | 240.5 | 1.69× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 1,092.0 | 645.5 | 1.69× faster |
| Array method: copy | 3 elements | 163.0 | 96.3 | 1.69× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 1,092.0 | 645.0 | 1.69× faster |
| pow | 1,024 elements | 6,699.5 | 3,948.0 | 1.70× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,531.0 | 1,489.0 | 1.70× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 466.6 | 273.9 | 1.70× faster |
| Output reuse: sinh | 8 × 3, float64 | 466.5 | 273.8 | 1.70× faster |
| integer operator.less | 1,024 elements, int64 | 401.7 | 235.7 | 1.70× faster |
| trunc | 3 elements | 211.0 | 123.8 | 1.70× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,919.0 | 1,711.0 | 1.71× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,922.0 | 1,712.5 | 1.71× faster |
| prod | 1,024 elements | 1,917.2 | 1,123.0 | 1.71× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 8,856.5 | 5,183.0 | 1.71× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,261.0 | 3,077.0 | 1.71× faster |
| Output reuse: log10 | 8 × 3, float64 | 451.4 | 263.7 | 1.71× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,206.0 | 704.0 | 1.71× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,206.0 | 704.0 | 1.71× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,208.0 | 705.0 | 1.71× faster |
| atleast 2d | 3 elements | 376.3 | 219.6 | 1.71× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,191.0 | 695.0 | 1.71× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,191.0 | 695.0 | 1.71× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,191.0 | 695.0 | 1.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,191.0 | 695.0 | 1.71× faster |
| in-place bitwise or | 1,024 elements | 1,217.0 | 710.0 | 1.71× faster |
| in-place bitwise xor | 1,024 elements | 1,217.0 | 710.0 | 1.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,191.5 | 695.0 | 1.71× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,383.0 | 1,390.0 | 1.71× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,416.0 | 1,409.0 | 1.71× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,191.5 | 694.0 | 1.72× faster |
| integer not equal | 1,024 elements, int64 | 409.9 | 238.7 | 1.72× faster |
| mod | 3 elements | 247.8 | 144.1 | 1.72× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,116.0 | 1,809.5 | 1.72× faster |
| Array method: copy | 1,024 elements | 315.8 | 183.2 | 1.72× faster |
| fmin.different | 3 elements | 207.8 | 120.4 | 1.73× faster |
| 2D vector subtraction | pre-existing rows | 232.5 | 134.7 | 1.73× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,772.0 | 2,184.0 | 1.73× faster |
| integer subtract | 1,024 elements, int64 | 447.7 | 259.2 | 1.73× faster |
| integer operator.less equal | 1,024 elements, int64 | 407.7 | 235.8 | 1.73× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,177.0 | 1,836.5 | 1.73× faster |
| Array method: flatten | 3 elements | 166.8 | 96.4 | 1.73× faster |
| atleast 2d | 1,024 elements | 387.5 | 223.7 | 1.73× faster |
| log2 | 1,024 elements | 3,534.7 | 2,037.9 | 1.73× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 466.6 | 268.8 | 1.74× faster |
| Output reuse: floor | 8 × 3, float64 | 334.7 | 192.8 | 1.74× faster |
| arctan | 3 elements | 219.1 | 125.8 | 1.74× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,780.0 | 3,317.0 | 1.74× faster |
| log2 | 3 elements | 222.7 | 127.8 | 1.74× faster |
| iterable | 1,024 elements | 114.1 | 65.4 | 1.74× faster |
| remainder | 3 elements | 238.9 | 136.9 | 1.75× faster |
| signbit | 1,024 elements | 342.9 | 196.3 | 1.75× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,389.0 | 795.0 | 1.75× faster |
| fmin | 3 elements | 243.0 | 139.0 | 1.75× faster |
| in-place right shift | 1,024 elements | 1,420.0 | 812.0 | 1.75× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,222.0 | 2,413.0 | 1.75× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,408.5 | 805.0 | 1.75× faster |
| Output reuse: equal | 512 × 3, float64 | 639.0 | 365.2 | 1.75× faster |
| Output reuse: greater equal | 512 × 3, float64 | 639.0 | 365.2 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,084.0 | 1,191.0 | 1.75× faster |
| Output reuse: signbit | 8 × 3, float64 | 284.0 | 162.3 | 1.75× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,389.5 | 794.0 | 1.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,779.0 | 1,588.0 | 1.75× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,389.5 | 794.0 | 1.75× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,409.0 | 805.0 | 1.75× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,409.0 | 805.0 | 1.75× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,409.0 | 805.0 | 1.75× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,409.0 | 805.0 | 1.75× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,409.0 | 805.0 | 1.75× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,818.0 | 1,610.0 | 1.75× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,409.0 | 805.0 | 1.75× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,409.0 | 805.0 | 1.75× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,409.0 | 805.0 | 1.75× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,409.0 | 805.0 | 1.75× faster |
| sqrt out | 8 elements | 281.8 | 161.0 | 1.75× faster |
| left shift | 1,024 elements | 497.0 | 283.9 | 1.75× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,411.0 | 806.0 | 1.75× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,411.0 | 806.0 | 1.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,390.0 | 794.0 | 1.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,390.0 | 794.0 | 1.75× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,390.0 | 794.0 | 1.75× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,390.0 | 794.0 | 1.75× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,390.0 | 794.0 | 1.75× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,390.0 | 794.0 | 1.75× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,390.0 | 794.0 | 1.75× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,390.0 | 794.0 | 1.75× faster |
| log1p | 1,024 elements | 4,833.2 | 2,759.2 | 1.75× faster |
| integer operator.subtract | 1,024 elements, int64 | 482.1 | 275.1 | 1.75× faster |
| not equal | 1,024 elements | 424.1 | 241.9 | 1.75× faster |
| trunc | 1,024 elements | 352.6 | 200.9 | 1.76× faster |
| Arguments: take clip | 8 × 3, float64 | 730.3 | 415.9 | 1.76× faster |
| Array method: flatten | 1,024 elements | 319.0 | 181.6 | 1.76× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 552.8 | 314.5 | 1.76× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 9,913.0 | 5,636.0 | 1.76× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,561.0 | 5,434.0 | 1.76× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 469.3 | 266.3 | 1.76× faster |
| Output reuse: sign | 8 × 3, float64 | 304.3 | 172.5 | 1.76× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,509.5 | 855.5 | 1.76× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,019.0 | 1,711.0 | 1.76× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 3,019.0 | 1,711.0 | 1.76× faster |
| integer operator.power | 1,024 elements, int64 | 1,309.2 | 741.9 | 1.76× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 10,567.0 | 5,988.0 | 1.76× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 466.6 | 263.8 | 1.77× faster |
| Output reuse: add | 512 × 3, float64 | 699.8 | 395.6 | 1.77× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,283.0 | 1,290.5 | 1.77× faster |
| square | 1,024 elements | 393.6 | 222.2 | 1.77× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,266.9 | 1,278.0 | 1.77× faster |
| log10 | 3 elements | 259.2 | 146.1 | 1.77× faster |
| Output reuse: less equal | 512 × 3, float64 | 557.8 | 314.4 | 1.77× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,608.5 | 905.0 | 1.78× faster |
| operator.xor | 1,024 elements | 460.2 | 258.9 | 1.78× faster |
| ndim | 3 elements | 162.3 | 91.3 | 1.78× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,609.0 | 905.0 | 1.78× faster |
| diagonal | 32 × 32 | 508.8 | 286.1 | 1.78× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,013.4 | 1,130.9 | 1.78× faster |
| abs | 1,024 elements | 320.4 | 179.9 | 1.78× faster |
| bitwise or | 1,024 elements | 473.6 | 265.3 | 1.79× faster |
| Arguments: astype dtype | 8 × 3, float64 | 253.5 | 142.0 | 1.79× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,241.0 | 695.0 | 1.79× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,516.0 | 1,409.0 | 1.79× faster |
| bitwise and | 1,024 elements | 474.9 | 265.9 | 1.79× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,222.0 | 2,362.0 | 1.79× faster |
| right shift | 1,024 elements | 535.5 | 299.5 | 1.79× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,375.0 | 1,886.0 | 1.79× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,655.0 | 4,831.0 | 1.79× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,561.0 | 5,334.0 | 1.79× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 527.4 | 294.2 | 1.79× faster |
| Output reuse: negative | 512 × 3, float64 | 527.4 | 294.1 | 1.79× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,002.2 | 1,673.6 | 1.79× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,950.4 | 2,199.3 | 1.80× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,717.0 | 1,510.0 | 1.80× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,717.0 | 1,510.0 | 1.80× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,717.0 | 1,510.0 | 1.80× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,714.0 | 1,508.0 | 1.80× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,360.0 | 2,978.0 | 1.80× faster |
| Array method: all | 1,024 elements | 732.7 | 407.0 | 1.80× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,619.0 | 2,010.0 | 1.80× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,813.5 | 1,007.0 | 1.80× faster |
| 2D vector addition | pre-existing rows | 243.1 | 134.9 | 1.80× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,706.0 | 4,831.0 | 1.80× faster |
| integer maximum | 1,024 elements, int64 | 411.7 | 228.4 | 1.80× faster |
| bitwise xor | 1,024 elements | 479.4 | 265.8 | 1.80× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 10,567.0 | 5,837.5 | 1.81× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 14,392.0 | 7,950.5 | 1.81× faster |
| linalg.norm | 1,024 elements | 1,087.6 | 600.8 | 1.81× faster |
| arcsinh | 1,024 elements | 6,388.8 | 3,525.6 | 1.81× faster |
| 3D vector addition | pre-existing rows | 245.5 | 135.4 | 1.81× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,920.0 | 2,161.0 | 1.81× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,925.0 | 2,714.0 | 1.81× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,978.0 | 1,638.0 | 1.82× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,016.0 | 1,658.5 | 1.82× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,010.5 | 1,105.5 | 1.82× faster |
| fmin.different | 1,024 elements | 383.7 | 210.8 | 1.82× faster |
| Output reuse: floor | 512 × 3, float64 | 517.3 | 284.1 | 1.82× faster |
| integer operator.multiply | 1,024 elements, int64 | 615.5 | 337.9 | 1.82× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,119.0 | 1,711.0 | 1.82× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,120.0 | 1,711.0 | 1.82× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,120.0 | 1,711.0 | 1.82× faster |
| integer minimum | 1,024 elements, int64 | 425.8 | 233.3 | 1.83× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 852.0 | 466.7 | 1.83× faster |
| Output reuse: cos | 8 × 3, float64 | 426.0 | 233.3 | 1.83× faster |
| Output reuse: sin | 8 × 3, float64 | 425.9 | 233.2 | 1.83× faster |
| arcsinh | 3 elements | 261.2 | 143.0 | 1.83× faster |
| Output reuse: subtract | 512 × 3, float64 | 704.9 | 385.5 | 1.83× faster |
| Output reuse: exp | 512 × 3, float64 | 4,706.2 | 2,571.6 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,092.0 | 596.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,092.0 | 596.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,092.0 | 596.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,092.0 | 596.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,092.0 | 596.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,092.0 | 596.0 | 1.83× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 1,092.0 | 596.0 | 1.83× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,658.5 | 905.0 | 1.83× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,211.0 | 1,206.0 | 1.83× faster |
| empty like | 3 elements | 180.6 | 98.4 | 1.84× faster |
| 3D vector component-wise multiplication | pre-existing rows | 246.7 | 134.4 | 1.84× faster |
| arcsin | 3 elements | 253.6 | 138.0 | 1.84× faster |
| integer operator.not equal | 1,024 elements, int64 | 434.8 | 236.6 | 1.84× faster |
| isinf | 3 elements | 220.1 | 119.7 | 1.84× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,658.0 | 3,077.0 | 1.84× faster |
| 2D vector component-wise multiplication | pre-existing rows | 246.7 | 134.1 | 1.84× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,475.0 | 1,886.0 | 1.84× faster |
| operator.right shift | 1,024 elements | 541.0 | 293.3 | 1.84× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,382.5 | 1,291.0 | 1.85× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,191.0 | 645.0 | 1.85× faster |
| true divide | 3 elements | 215.5 | 116.7 | 1.85× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,931.6 | 4,290.4 | 1.85× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 9,863.0 | 5,334.0 | 1.85× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 214.5 | 116.0 | 1.85× faster |
| integer power | 1,024 elements, int64 | 1,279.8 | 692.1 | 1.85× faster |
| in-place floor divide | 1,024 elements | 1,876.5 | 1,014.0 | 1.85× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 507.1 | 273.9 | 1.85× faster |
| rint | 1,024 elements | 386.7 | 208.8 | 1.85× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,170.0 | 1,711.0 | 1.85× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,127.0 | 1,687.0 | 1.85× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,325.6 | 8,266.3 | 1.85× faster |
| sinh | 3 elements | 259.7 | 140.0 | 1.85× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,290.0 | 695.0 | 1.86× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,290.0 | 695.0 | 1.86× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,580.5 | 1,390.0 | 1.86× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,307.0 | 704.0 | 1.86× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,775.0 | 6,340.0 | 1.86× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,617.0 | 1,409.0 | 1.86× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,617.0 | 1,409.0 | 1.86× faster |
| copy | 3 elements | 289.7 | 155.7 | 1.86× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 415.8 | 223.1 | 1.86× faster |
| Output reuse: not equal | 512 × 3, float64 | 699.9 | 375.3 | 1.86× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,818.0 | 1,510.0 | 1.87× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,390.0 | 744.5 | 1.87× faster |
| integer pow | 1,024 elements, int64 | 1,291.6 | 690.5 | 1.87× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 348.7 | 186.3 | 1.87× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,509.5 | 805.5 | 1.87× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,509.0 | 805.0 | 1.87× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,509.0 | 805.0 | 1.87× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,489.0 | 794.0 | 1.88× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 18,317.0 | 9,762.0 | 1.88× faster |
| unique: return counts | 512 elements | 6,194.5 | 3,301.0 | 1.88× faster |
| Output reuse: fmin | 512 × 3, float64 | 781.0 | 415.9 | 1.88× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,120.0 | 1,661.0 | 1.88× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 3,120.0 | 1,661.0 | 1.88× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,725.0 | 2,513.0 | 1.88× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,220.0 | 1,711.0 | 1.88× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,220.0 | 1,711.0 | 1.88× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,221.0 | 1,711.0 | 1.88× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,220.0 | 1,710.0 | 1.88× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,762.0 | 5,183.0 | 1.88× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 4,864.0 | 2,581.0 | 1.88× faster |
| where(condition): 1d | 512 elements | 1,007.5 | 534.0 | 1.89× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,687.0 | 894.0 | 1.89× faster |
| bincount | 1,024 elements | 1,267.1 | 671.1 | 1.89× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,247.0 | 3,834.5 | 1.89× faster |
| ceil | 1,024 elements | 357.7 | 189.0 | 1.89× faster |
| isscalar | 1,024 elements | 469.1 | 247.8 | 1.89× faster |
| exp | 1,024 elements | 3,177.6 | 1,677.3 | 1.89× faster |
| floor | 1,024 elements | 363.0 | 191.6 | 1.89× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 18,115.0 | 9,561.0 | 1.89× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 493.0 | 260.2 | 1.89× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,619.0 | 1,910.0 | 1.89× faster |
| Output reuse: round | 512 × 3, float64 | 1,019.4 | 537.7 | 1.90× faster |
| Output reuse: remainder | 8 × 3, float64 | 481.8 | 253.6 | 1.90× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,910.0 | 1,005.0 | 1.90× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,910.0 | 1,005.0 | 1.90× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,910.0 | 1,005.0 | 1.90× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,910.0 | 1,005.0 | 1.90× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,910.0 | 1,005.0 | 1.90× faster |
| floor divide | 3 elements | 239.3 | 125.6 | 1.91× faster |
| Output reuse: invert | 512 × 3, int64 | 618.7 | 324.6 | 1.91× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,209.0 | 4,831.0 | 1.91× faster |
| Output reuse: vecdot | 8 × 3, float64 | 522.3 | 273.9 | 1.91× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 27,620.9 | 14,482.2 | 1.91× faster |
| 3D vector subtraction | pre-existing rows | 242.5 | 127.1 | 1.91× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,222.0 | 2,211.5 | 1.91× faster |
| squeeze | 1 × 16 × 64 | 237.4 | 124.3 | 1.91× faster |
| Output reuse: divide | 512 × 3, float64 | 755.7 | 395.6 | 1.91× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 10,869.0 | 5,686.0 | 1.91× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 659.3 | 344.8 | 1.91× faster |
| Output reuse: maximum | 512 × 3, float64 | 892.6 | 466.7 | 1.91× faster |
| interp.periodic | 1,024 elements | 21,434.9 | 11,192.8 | 1.92× faster |
| Output reuse: right shift | 8 × 3, int64 | 466.5 | 243.5 | 1.92× faster |
| Output reuse: left shift | 8 × 3, int64 | 466.6 | 243.5 | 1.92× faster |
| Output reuse: floor divide | 8 × 3, float64 | 486.8 | 253.6 | 1.92× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,662.0 | 5,032.0 | 1.92× faster |
| integer negative | 1,024 elements, int64 | 345.0 | 179.3 | 1.92× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 781.0 | 405.7 | 1.93× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,021.0 | 5,204.0 | 1.93× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,581.0 | 1,340.0 | 1.93× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,717.0 | 1,409.0 | 1.93× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,717.5 | 1,409.0 | 1.93× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,511.0 | 4,931.0 | 1.93× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,718.0 | 1,409.0 | 1.93× faster |
| divide | 3 elements | 228.3 | 118.2 | 1.93× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,272.0 | 2,211.5 | 1.93× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,918.5 | 1,510.0 | 1.93× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 923.0 | 476.7 | 1.94× faster |
| arctan2 | 3 elements | 248.7 | 128.4 | 1.94× faster |
| arcsin | 1,024 elements | 4,035.3 | 2,082.6 | 1.94× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,116.0 | 1,608.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,116.0 | 1,608.0 | 1.94× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,120.0 | 1,610.0 | 1.94× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,221.0 | 1,660.5 | 1.94× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 9,863.0 | 5,082.0 | 1.94× faster |
| Output reuse: isinf | 8 × 3, float64 | 334.7 | 172.4 | 1.94× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,321.0 | 1,710.5 | 1.94× faster |
| diagonal | 1 × 3 | 490.5 | 252.6 | 1.94× faster |
| exp | 3 elements | 242.4 | 124.8 | 1.94× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,731.0 | 6,542.0 | 1.95× faster |
| logical xor | 3 elements | 232.4 | 119.4 | 1.95× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,719.0 | 1,910.0 | 1.95× faster |
| Arguments: take wrap | 8 × 3, float64 | 750.5 | 385.4 | 1.95× faster |
| copy | 1,024 elements | 472.3 | 242.5 | 1.95× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,960.0 | 1,005.0 | 1.95× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,259.0 | 4,730.5 | 1.96× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,925.0 | 2,513.0 | 1.96× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,925.5 | 2,513.0 | 1.96× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,664.0 | 1,357.0 | 1.96× faster |
| expm1 | 3 elements | 249.5 | 126.8 | 1.97× faster |
| integer add | 1,024 elements, int64 | 448.9 | 227.9 | 1.97× faster |
| Array method: astype | 3 elements | 208.2 | 105.7 | 1.97× faster |
| Output reuse: isfinite | 8 × 3, float64 | 339.7 | 172.4 | 1.97× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 28,536.8 | 14,457.1 | 1.97× faster |
| operator.divmod | 3 elements | 567.9 | 287.4 | 1.98× faster |
| random.uniform | 1,024 elements | 4,792.9 | 2,425.2 | 1.98× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 9,762.0 | 4,932.0 | 1.98× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 9,963.5 | 5,032.0 | 1.98× faster |
| isnan | 3 elements | 207.4 | 104.5 | 1.98× faster |
| rint | 3 elements | 248.3 | 124.9 | 1.99× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 10,919.5 | 5,485.0 | 1.99× faster |
| fmax | 3 elements | 262.8 | 131.9 | 1.99× faster |
| arange | 3 elements | 261.4 | 131.0 | 2.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,910.0 | 956.0 | 2.00× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,409.0 | 705.0 | 2.00× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,211.0 | 1,106.0 | 2.00× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,815.0 | 1,408.0 | 2.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,809.5 | 905.0 | 2.00× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,613.5 | 1,307.0 | 2.00× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,817.5 | 1,409.0 | 2.00× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,421.5 | 1,711.0 | 2.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,910.0 | 955.0 | 2.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,010.0 | 1,005.0 | 2.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,910.0 | 955.0 | 2.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,614.0 | 1,307.0 | 2.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,010.0 | 1,005.0 | 2.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,010.0 | 1,005.0 | 2.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,810.0 | 905.0 | 2.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,910.0 | 955.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,818.0 | 1,409.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,818.0 | 1,409.0 | 2.00× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,026.0 | 2,013.0 | 2.00× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,066.8 | 533.4 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,612.0 | 806.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,612.0 | 806.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,612.0 | 806.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,559.0 | 2,779.5 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,772.0 | 1,886.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,390.0 | 695.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,390.0 | 695.0 | 2.00× faster |
| Output reuse: concatenate | 8 × 3, float64 | 608.6 | 304.3 | 2.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,423.0 | 2,211.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,779.0 | 1,389.0 | 2.00× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,581.0 | 1,290.0 | 2.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,211.0 | 1,105.0 | 2.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,011.0 | 1,005.0 | 2.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,810.0 | 904.0 | 2.00× faster |
| expm1 | 1,024 elements | 3,620.9 | 1,806.7 | 2.00× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,913.0 | 4,931.0 | 2.01× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 16,656.0 | 8,252.0 | 2.02× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,886.5 | 933.2 | 2.02× faster |
| ceil | 3 elements | 201.4 | 99.6 | 2.02× faster |
| logical and | 1,024 elements | 749.5 | 370.4 | 2.02× faster |
| integer floor divide | 3 elements, int64 | 230.9 | 114.1 | 2.02× faster |
| Output reuse: greater | 512 × 3, float64 | 638.9 | 314.5 | 2.03× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,271.0 | 1,610.0 | 2.03× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 10,266.0 | 5,032.0 | 2.04× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 9,863.0 | 4,831.0 | 2.04× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,318.9 | 3,093.9 | 2.04× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,926.0 | 5,837.0 | 2.04× faster |
| absolute | 1,024 elements | 358.9 | 175.6 | 2.04× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,262.0 | 1,105.5 | 2.05× faster |
| Output reuse: hypot | 8 × 3, float64 | 456.5 | 223.1 | 2.05× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,580.0 | 6,139.0 | 2.05× faster |
| minimum | 3 elements | 235.6 | 114.9 | 2.05× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 30,172.2 | 14,708.7 | 2.05× faster |
| Output reuse: subtract | 8 × 3, float64 | 395.6 | 192.7 | 2.05× faster |
| operator.left shift | 1,024 elements | 511.4 | 248.8 | 2.06× faster |
| normalize | 1,024 elements | 1,693.2 | 823.7 | 2.06× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 13,888.0 | 6,743.0 | 2.06× faster |
| logical or | 3 elements | 241.3 | 117.1 | 2.06× faster |
| Output reuse: invert | 8 × 3, int64 | 334.7 | 162.3 | 2.06× faster |
| Array method: min | 1,024 elements | 447.3 | 216.6 | 2.07× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,120.0 | 1,510.0 | 2.07× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,116.0 | 1,508.0 | 2.07× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,120.0 | 1,509.0 | 2.07× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,918.0 | 1,409.0 | 2.07× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 2,004.8 | 967.1 | 2.07× faster |
| integer operator.negative | 1,024 elements, int64 | 376.7 | 181.6 | 2.07× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,815.0 | 1,357.0 | 2.07× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 30,514.4 | 14,708.7 | 2.07× faster |
| Array method: max | 1,024 elements | 447.9 | 215.8 | 2.08× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,714.0 | 1,307.0 | 2.08× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,714.0 | 1,306.0 | 2.08× faster |
| integer not equal | 3 elements, int64 | 224.0 | 107.7 | 2.08× faster |
| logical or | 1,024 elements | 729.3 | 349.8 | 2.08× faster |
| Output reuse: take | 8 × 3, float64 | 1,080.2 | 517.4 | 2.09× faster |
| size | 3 elements | 203.4 | 97.4 | 2.09× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,517.0 | 5,032.0 | 2.09× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,526.5 | 730.3 | 2.09× faster |
| hypot | 3 elements | 235.5 | 112.4 | 2.10× faster |
| Array protocol: pickle | 3 int64 elements | 3,689.5 | 1,757.3 | 2.10× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,222.0 | 2,010.0 | 2.10× faster |
| Output reuse: take | 512 × 3, float64 | 2,109.6 | 1,004.3 | 2.10× faster |
| integer less equal | 3 elements, int64 | 227.5 | 108.3 | 2.10× faster |
| right shift | 3 elements | 229.5 | 109.2 | 2.10× faster |
| bitwise xor | 3 elements | 231.1 | 109.9 | 2.10× faster |
| integer greater equal | 3 elements, int64 | 210.2 | 99.9 | 2.10× faster |
| Output reuse: multiply | 8 × 3, float64 | 405.7 | 192.7 | 2.11× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,011.0 | 955.0 | 2.11× faster |
| log1p | 3 elements | 248.0 | 117.7 | 2.11× faster |
| floor | 3 elements | 209.7 | 99.4 | 2.11× faster |
| bitwise or | 3 elements | 230.8 | 109.4 | 2.11× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,909.5 | 905.0 | 2.11× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,914.0 | 907.0 | 2.11× faster |
| column stack | 1,024 elements | 1,676.3 | 794.3 | 2.11× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,910.0 | 905.0 | 2.11× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,910.0 | 905.0 | 2.11× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,910.0 | 905.0 | 2.11× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,910.0 | 905.0 | 2.11× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,910.0 | 905.0 | 2.11× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,910.0 | 905.0 | 2.11× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,910.0 | 905.0 | 2.11× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,910.0 | 905.0 | 2.11× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,914.0 | 906.5 | 2.11× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,910.0 | 904.0 | 2.11× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,910.0 | 904.0 | 2.11× faster |
| tan | 3 elements | 214.1 | 101.3 | 2.11× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 935.9 | 442.8 | 2.11× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,574.0 | 2,161.0 | 2.12× faster |
| left shift | 3 elements | 233.4 | 110.1 | 2.12× faster |
| maximum | 3 elements | 235.1 | 110.9 | 2.12× faster |
| negative | 1,024 elements | 373.3 | 176.0 | 2.12× faster |
| integer less | 3 elements, int64 | 234.8 | 110.7 | 2.12× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,127.0 | 2,412.5 | 2.13× faster |
| equal | 3 elements | 235.8 | 110.6 | 2.13× faster |
| integer divide | 1,024 elements, int64 | 1,162.6 | 545.0 | 2.13× faster |
| integer power | 3 elements, int64 | 233.3 | 109.3 | 2.13× faster |
| isscalar | 3 elements | 468.1 | 219.3 | 2.13× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,221.0 | 1,509.0 | 2.13× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,221.0 | 1,509.0 | 2.13× faster |
| integer true divide | 1,024 elements, int64 | 1,165.5 | 545.8 | 2.14× faster |
| integer pow | 3 elements, int64 | 233.3 | 109.2 | 2.14× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,970.0 | 5,133.0 | 2.14× faster |
| bitwise and | 3 elements | 234.7 | 109.8 | 2.14× faster |
| integer divmod | 3 elements, int64 | 520.6 | 243.4 | 2.14× faster |
| Output reuse: power | 8 × 3, float64 | 542.6 | 253.6 | 2.14× faster |
| variable-count repeat | 512 elements, float64, contiguous | 9,047.0 | 4,222.0 | 2.14× faster |
| integer equal | 3 elements, int64 | 213.9 | 99.8 | 2.14× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 11,876.0 | 5,535.0 | 2.15× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,161.0 | 1,005.0 | 2.15× faster |
| tan | 1,024 elements | 4,163.8 | 1,936.0 | 2.15× faster |
| size | 1,024 elements | 202.9 | 94.3 | 2.15× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,779.0 | 1,291.0 | 2.15× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,821.0 | 1,310.0 | 2.15× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,815.0 | 1,307.0 | 2.15× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,333.7 | 618.7 | 2.16× faster |
| cos | 3 elements | 208.8 | 96.7 | 2.16× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 943.2 | 436.2 | 2.16× faster |
| Output reuse: fmin | 8 × 3, float64 | 405.7 | 187.6 | 2.16× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,290.5 | 596.0 | 2.17× faster |
| Output reuse: copysign | 8 × 3, float64 | 395.6 | 182.6 | 2.17× faster |
| less | 3 elements | 237.5 | 109.6 | 2.17× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,614.0 | 1,206.0 | 2.17× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,614.0 | 1,206.0 | 2.17× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,614.0 | 1,206.0 | 2.17× faster |
| integer multiply | 3 elements, int64 | 229.1 | 105.6 | 2.17× faster |
| Output reuse: tan | 512 × 3, float64 | 5,923.3 | 2,728.8 | 2.17× faster |
| integer operator.add | 1,024 elements, int64 | 489.4 | 224.9 | 2.18× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,069.0 | 1,409.0 | 2.18× faster |
| integer negative | 3 elements, int64 | 214.2 | 98.3 | 2.18× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,412.0 | 1,106.0 | 2.18× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,412.5 | 1,106.0 | 2.18× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,869.5 | 4,982.0 | 2.18× faster |
| not equal | 3 elements | 238.6 | 109.3 | 2.18× faster |
| Output reuse: fabs | 8 × 3, float64 | 355.0 | 162.3 | 2.19× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,189.6 | 543.7 | 2.19× faster |
| greater | 3 elements | 235.9 | 107.8 | 2.19× faster |
| arccos | 3 elements | 210.5 | 96.1 | 2.19× faster |
| integer add | 3 elements, int64 | 227.7 | 103.6 | 2.20× faster |
| greater equal | 3 elements | 237.7 | 108.1 | 2.20× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,211.0 | 1,005.0 | 2.20× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,211.0 | 1,005.0 | 2.20× faster |
| logical and | 3 elements | 243.6 | 110.7 | 2.20× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,214.0 | 1,006.0 | 2.20× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,214.0 | 1,006.0 | 2.20× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,212.0 | 1,005.0 | 2.20× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,221.0 | 1,459.0 | 2.21× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,664.0 | 1,206.0 | 2.21× faster |
| less equal | 3 elements | 238.6 | 108.0 | 2.21× faster |
| integer remainder | 3 elements, int64 | 233.3 | 105.6 | 2.21× faster |
| Output reuse: clip | 512 × 3, float64 | 1,886.5 | 852.1 | 2.21× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,116.0 | 1,407.0 | 2.21× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,010.0 | 905.0 | 2.22× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,010.0 | 905.0 | 2.22× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,010.0 | 905.0 | 2.22× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,010.0 | 905.0 | 2.22× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,010.0 | 905.0 | 2.22× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,010.0 | 905.0 | 2.22× faster |
| integer mod | 3 elements, int64 | 233.9 | 105.3 | 2.22× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,026.0 | 1,812.0 | 2.22× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,011.0 | 905.0 | 2.22× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,026.0 | 1,811.0 | 2.22× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,970.0 | 4,931.0 | 2.22× faster |
| invert | 3 elements | 203.5 | 91.4 | 2.23× faster |
| copysign | 1,024 elements | 680.9 | 305.7 | 2.23× faster |
| empty like | 1,024 elements | 218.1 | 97.9 | 2.23× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,918.0 | 1,308.0 | 2.23× faster |
| bitwise not | 3 elements | 204.6 | 91.6 | 2.23× faster |
| operator.xor | 3 elements | 251.4 | 112.4 | 2.24× faster |
| integer subtract | 3 elements, int64 | 231.2 | 103.2 | 2.24× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,630.0 | 2,513.0 | 2.24× faster |
| sign | 3 elements | 209.3 | 93.4 | 2.24× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,267.0 | 1,457.5 | 2.24× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,170.0 | 1,409.0 | 2.25× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,058.0 | 4,026.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,619.0 | 1,608.5 | 2.25× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,809.0 | 804.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,714.0 | 1,206.0 | 2.25× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,004.2 | 446.2 | 2.25× faster |
| sin | 3 elements | 220.6 | 97.9 | 2.25× faster |
| logical not | 1,024 elements | 643.8 | 285.6 | 2.25× faster |
| bitwise invert | 3 elements | 205.0 | 90.9 | 2.26× faster |
| Arguments: tobytes order | 512 × 3, float64 | 846.9 | 375.3 | 2.26× faster |
| integer minimum | 3 elements, int64 | 225.6 | 99.9 | 2.26× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 956.1 | 422.7 | 2.26× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,655.0 | 3,824.0 | 2.26× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 4,323.0 | 1,910.0 | 2.26× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 10,970.0 | 4,831.0 | 2.27× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,513.0 | 1,106.0 | 2.27× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,518.0 | 1,108.0 | 2.27× faster |
| logical not | 3 elements | 208.7 | 91.7 | 2.28× faster |
| Output reuse: equal | 8 × 3, float64 | 415.9 | 182.6 | 2.28× faster |
| Arguments: full like shape | 512 × 3, float64 | 994.0 | 436.1 | 2.28× faster |
| integer positive | 3 elements, int64 | 211.7 | 92.8 | 2.28× faster |
| sum method: out | 8 × 4 × 3, float64 | 895.7 | 392.5 | 2.28× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 17,008.5 | 7,447.0 | 2.28× faster |
| Output reuse: power | 512 × 3, float64 | 9,767.4 | 4,270.7 | 2.29× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,819.0 | 4,730.0 | 2.29× faster |
| positive | 3 elements | 208.1 | 90.9 | 2.29× faster |
| Output reuse: expm1 | 512 × 3, float64 | 5,482.1 | 2,394.0 | 2.29× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,718.5 | 3,367.8 | 2.29× faster |
| integer operator.greater equal | 3 elements, int64 | 249.6 | 108.9 | 2.29× faster |
| integer operator.less | 3 elements, int64 | 251.7 | 109.8 | 2.29× faster |
| 2D vector component-wise division | pre-existing rows | 240.2 | 104.7 | 2.29× faster |
| integer operator.bitwise or | 3 elements, int64 | 254.2 | 110.8 | 2.29× faster |
| Output reuse: stack | 512 × 3, float64 | 4,878.6 | 2,125.2 | 2.30× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,076.0 | 2,211.0 | 2.30× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,312.0 | 1,006.0 | 2.30× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,314.0 | 1,006.0 | 2.30× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,312.0 | 1,005.0 | 2.30× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,312.0 | 1,005.0 | 2.30× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,312.0 | 1,005.0 | 2.30× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,312.0 | 1,005.0 | 2.30× faster |
| operator.floordiv | 3 elements | 247.9 | 107.7 | 2.30× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,158.5 | 3,975.0 | 2.30× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,016.0 | 1,307.0 | 2.31× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,022.5 | 1,309.0 | 2.31× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,719.0 | 1,609.0 | 2.31× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,860.0 | 804.0 | 2.31× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,423.0 | 1,910.0 | 2.32× faster |
| 3D vector absolute value | pre-existing rows | 199.0 | 85.9 | 2.32× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,424.1 | 1,044.7 | 2.32× faster |
| integer greater | 3 elements, int64 | 246.5 | 106.2 | 2.32× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,270.5 | 1,409.0 | 2.32× faster |
| sqrt | 3 elements | 202.4 | 87.1 | 2.32× faster |
| integer operator.equal | 3 elements, int64 | 255.7 | 109.8 | 2.33× faster |
| integer abs | 3 elements, int64 | 211.3 | 90.7 | 2.33× faster |
| integer operator.less equal | 3 elements, int64 | 254.9 | 109.4 | 2.33× faster |
| integer operator.positive | 1,024 elements, int64 | 415.8 | 178.4 | 2.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,389.5 | 596.0 | 2.33× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,814.0 | 1,206.5 | 2.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,111.0 | 905.0 | 2.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,111.0 | 905.0 | 2.33× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,111.0 | 905.0 | 2.33× faster |
| Output reuse: right shift | 512 × 3, int64 | 852.0 | 365.2 | 2.33× faster |
| integer maximum | 3 elements, int64 | 222.4 | 95.3 | 2.33× faster |
| integer operator.greater | 3 elements, int64 | 255.9 | 109.6 | 2.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,111.0 | 904.0 | 2.34× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,111.0 | 904.0 | 2.34× faster |
| column stack | 3 elements | 1,093.5 | 468.1 | 2.34× faster |
| Output reuse: left shift | 512 × 3, int64 | 841.9 | 360.2 | 2.34× faster |
| integer operator.power | 3 elements, int64 | 251.7 | 107.5 | 2.34× faster |
| integer absolute | 3 elements, int64 | 212.2 | 90.6 | 2.34× faster |
| integer operator.bitwise and | 3 elements, int64 | 252.9 | 107.8 | 2.35× faster |
| Arguments: reshape copy | 512 × 3, float64 | 928.1 | 395.5 | 2.35× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,573.5 | 4,931.5 | 2.35× faster |
| abs | 3 elements | 206.1 | 87.8 | 2.35× faster |
| operator.right shift | 3 elements | 247.4 | 105.2 | 2.35× faster |
| signbit | 3 elements | 239.9 | 102.0 | 2.35× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,010.0 | 854.5 | 2.35× faster |
| integer positive | 1,024 elements, int64 | 415.4 | 176.5 | 2.35× faster |
| negative | 3 elements | 208.5 | 88.5 | 2.36× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,321.0 | 1,409.0 | 2.36× faster |
| operator.left shift | 3 elements | 253.1 | 107.2 | 2.36× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,614.0 | 1,106.0 | 2.36× faster |
| nonzero | 3 elements | 399.2 | 168.9 | 2.36× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,613.0 | 1,105.5 | 2.36× faster |
| arccos | 1,024 elements | 4,074.3 | 1,720.5 | 2.37× faster |
| invert | 1,024 elements | 416.6 | 175.8 | 2.37× faster |
| integer operator.not equal | 3 elements, int64 | 259.8 | 109.6 | 2.37× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,910.0 | 805.0 | 2.37× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,910.0 | 804.5 | 2.37× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,910.0 | 804.5 | 2.37× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,825.0 | 1,611.0 | 2.37× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,914.0 | 806.0 | 2.37× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,914.0 | 806.0 | 2.37× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,914.0 | 806.0 | 2.37× faster |
| integer abs | 1,024 elements, int64 | 432.7 | 182.2 | 2.37× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,912.0 | 805.0 | 2.38× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,910.0 | 804.0 | 2.38× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,910.0 | 804.0 | 2.38× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,910.0 | 804.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,910.0 | 804.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,910.0 | 804.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,910.0 | 804.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,910.0 | 804.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,910.0 | 804.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,910.0 | 804.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,910.0 | 804.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,910.0 | 804.0 | 2.38× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,910.0 | 804.0 | 2.38× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,910.0 | 804.0 | 2.38× faster |
| integer absolute | 1,024 elements, int64 | 432.4 | 182.0 | 2.38× faster |
| vstack | 1,024 elements | 1,580.5 | 664.9 | 2.38× faster |
| bitwise invert | 1,024 elements | 421.4 | 177.1 | 2.38× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,120.0 | 1,308.0 | 2.39× faster |
| absolute | 3 elements | 203.8 | 85.2 | 2.39× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 11,322.0 | 4,731.0 | 2.39× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,158.5 | 3,825.0 | 2.39× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,415.0 | 1,007.1 | 2.40× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,412.0 | 1,005.0 | 2.40× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,413.0 | 1,005.0 | 2.40× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,418.0 | 1,007.0 | 2.40× faster |
| result type | 3 elements | 161.9 | 67.4 | 2.40× faster |
| bool | scalar 3 | 175.5 | 73.0 | 2.40× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,706.0 | 6,944.0 | 2.41× faster |
| result type | 1,024 elements | 162.2 | 67.4 | 2.41× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,667.0 | 1,107.0 | 2.41× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,664.0 | 1,105.0 | 2.41× faster |
| Output reuse: not equal | 8 × 3, float64 | 415.9 | 172.5 | 2.41× faster |
| Output reuse: less | 8 × 3, float64 | 415.9 | 172.5 | 2.41× faster |
| Output reuse: greater equal | 8 × 3, float64 | 415.9 | 172.5 | 2.41× faster |
| isfinite | 3 elements | 248.5 | 103.0 | 2.41× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,630.5 | 5,234.0 | 2.41× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,115.6 | 876.5 | 2.41× faster |
| Output reuse: fmax | 8 × 3, float64 | 441.2 | 182.6 | 2.42× faster |
| 3D vector component-wise division | pre-existing rows | 259.7 | 107.4 | 2.42× faster |
| Output reuse: add | 8 × 3, float64 | 466.5 | 192.7 | 2.42× faster |
| Output reuse: divide | 8 × 3, float64 | 466.5 | 192.7 | 2.42× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,312.0 | 955.0 | 2.42× faster |
| integer operator.positive | 3 elements, int64 | 225.1 | 92.7 | 2.43× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,418.0 | 1,407.0 | 2.43× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,058.0 | 3,724.0 | 2.43× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,960.0 | 804.0 | 2.44× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,960.0 | 804.0 | 2.44× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,960.0 | 804.0 | 2.44× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,925.0 | 1,610.0 | 2.44× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,925.0 | 1,610.0 | 2.44× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,925.0 | 1,610.0 | 2.44× faster |
| searchsorted | 1,024 elements | 9,287.5 | 3,807.0 | 2.44× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,567.0 | 4,328.0 | 2.44× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 446.2 | 182.6 | 2.44× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,211.5 | 905.0 | 2.44× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,211.9 | 905.0 | 2.44× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 961.1 | 392.5 | 2.45× faster |
| vector norm: ord=0, axis=0 | 512 elements | 1,803.3 | 735.4 | 2.45× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,714.0 | 1,106.0 | 2.45× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,720.0 | 1,108.0 | 2.45× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,221.0 | 1,308.0 | 2.46× faster |
| repeat | 1,024 elements | 1,769.3 | 717.8 | 2.46× faster |
| log10 | 1,024 elements | 5,182.1 | 2,100.8 | 2.47× faster |
| integer operator.multiply | 3 elements, int64 | 266.9 | 108.1 | 2.47× faster |
| integer operator.absolute | 1,024 elements, int64 | 435.5 | 176.2 | 2.47× faster |
| Output reuse: maximum | 8 × 3, float64 | 476.7 | 192.7 | 2.47× faster |
| integer operator.remainder | 3 elements, int64 | 255.3 | 103.2 | 2.47× faster |
| variable-count repeat | 512 elements, float64, reversed | 10,957.0 | 4,423.0 | 2.48× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,724.5 | 4,730.0 | 2.48× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,116.0 | 1,256.5 | 2.48× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,114.0 | 4,076.0 | 2.48× faster |
| integer operator.invert | 3 elements, int64 | 225.6 | 90.8 | 2.48× faster |
| diag | 3 elements | 735.5 | 295.7 | 2.49× faster |
| integer operator.add | 3 elements, int64 | 257.0 | 103.3 | 2.49× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,007.0 | 4,423.0 | 2.49× faster |
| integer operator.negative | 3 elements, int64 | 222.1 | 89.2 | 2.49× faster |
| array equal | 1,024 elements | 1,053.5 | 423.0 | 2.49× faster |
| unravel index | 1,024 elements | 1,525.2 | 612.0 | 2.49× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,012.0 | 806.0 | 2.50× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,495.4 | 3,002.2 | 2.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,261.5 | 905.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,010.5 | 804.5 | 2.50× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,010.5 | 804.5 | 2.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,262.0 | 905.0 | 2.50× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,764.5 | 1,106.0 | 2.50× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 7,539.0 | 3,016.0 | 2.50× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,555.0 | 4,222.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,010.0 | 804.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,010.0 | 804.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,010.0 | 804.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,010.0 | 804.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,010.0 | 804.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,010.0 | 804.0 | 2.50× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,025.0 | 1,610.0 | 2.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,015.0 | 806.0 | 2.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,015.0 | 806.0 | 2.50× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,774.0 | 1,509.5 | 2.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,015.0 | 805.9 | 2.50× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,513.0 | 1,005.0 | 2.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,013.0 | 805.0 | 2.50× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,026.0 | 1,610.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,010.5 | 804.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,010.5 | 804.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,010.5 | 804.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,764.5 | 1,105.5 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,011.0 | 804.0 | 2.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,011.0 | 804.0 | 2.50× faster |
| round.decimals | 3 elements | 1,478.7 | 590.5 | 2.50× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,641.2 | 1,450.6 | 2.51× faster |
| integer operator.subtract | 3 elements, int64 | 258.9 | 103.0 | 2.51× faster |
| integer operator.invert | 1,024 elements, int64 | 448.6 | 178.4 | 2.51× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,340.5 | 2,516.0 | 2.52× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 11,171.0 | 4,428.0 | 2.52× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 486.8 | 192.7 | 2.53× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 270.8 | 106.9 | 2.53× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 13,787.0 | 5,434.0 | 2.54× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,535.5 | 5,334.0 | 2.54× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,634.0 | 2,614.0 | 2.54× faster |
| 2D vector unary plus | pre-existing rows | 223.1 | 87.9 | 2.54× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 669.4 | 263.7 | 2.54× faster |
| 2D vector absolute value | pre-existing rows | 217.4 | 85.6 | 2.54× faster |
| diag | 32 elements | 957.7 | 376.9 | 2.54× faster |
| array equiv | 1,024 elements | 1,266.0 | 497.6 | 2.54× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,629.0 | 2,212.0 | 2.54× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,769.0 | 4,227.0 | 2.55× faster |
| Output reuse: positive | 512 × 3, float64 | 750.5 | 294.2 | 2.55× faster |
| reshape | 1,024 elements | 511.8 | 200.4 | 2.55× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,312.0 | 905.0 | 2.55× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,312.0 | 905.0 | 2.55× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,312.0 | 905.0 | 2.55× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,312.0 | 905.0 | 2.55× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,312.0 | 905.0 | 2.55× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,312.0 | 905.0 | 2.55× faster |
| Output reuse: minimum | 8 × 3, float64 | 466.5 | 182.6 | 2.55× faster |
| around.decimals | 3 elements | 1,524.2 | 596.0 | 2.56× faster |
| Array method: max | 3 elements | 352.8 | 137.7 | 2.56× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,061.0 | 804.0 | 2.56× faster |
| Array method: any | 3 elements | 672.9 | 261.3 | 2.58× faster |
| Array method: min | 3 elements | 351.3 | 136.3 | 2.58× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,661.5 | 1,420.0 | 2.58× faster |
| eye | 2 × 2 | 675.1 | 261.7 | 2.58× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,116.0 | 1,207.0 | 2.58× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 446.2 | 172.5 | 2.59× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,423.0 | 1,709.0 | 2.59× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,736.5 | 2,214.0 | 2.59× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,227.0 | 2,010.5 | 2.60× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,614.0 | 1,005.0 | 2.60× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,614.0 | 1,005.0 | 2.60× faster |
| nonzero | 1,024 elements | 2,085.9 | 801.5 | 2.60× faster |
| shape | 1,024 elements | 186.2 | 71.5 | 2.60× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,038.5 | 2,314.5 | 2.61× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 10,741.1 | 4,108.4 | 2.61× faster |
| Arguments: index range | 512 × 3, float64 | 16,836.8 | 6,435.5 | 2.62× faster |
| cos | 1,024 elements | 4,106.6 | 1,569.5 | 2.62× faster |
| Output reuse: less equal | 8 × 3, float64 | 451.4 | 172.5 | 2.62× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,418.0 | 1,306.0 | 2.62× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,111.0 | 804.0 | 2.63× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,111.0 | 804.0 | 2.63× faster |
| arctan2 | 1,024 elements | 7,678.0 | 2,911.6 | 2.64× faster |
| intp | scalar 1,024 | 192.8 | 73.0 | 2.64× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,720.0 | 1,407.0 | 2.64× faster |
| integer operator.absolute | 3 elements, int64 | 222.5 | 84.1 | 2.65× faster |
| 3D vector negation | pre-existing rows | 226.2 | 85.3 | 2.65× faster |
| sin out | 512 elements | 1,952.4 | 734.7 | 2.66× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,385.0 | 5,032.0 | 2.66× faster |
| Output reuse: cos | 512 × 3, float64 | 5,619.1 | 2,110.0 | 2.66× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,026.0 | 1,510.0 | 2.67× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,216.0 | 1,206.0 | 2.67× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,418.0 | 906.5 | 2.67× faster |
| full | 1,024 elements | 646.2 | 241.9 | 2.67× faster |
| array equiv | 3 elements | 1,006.3 | 376.3 | 2.67× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,774.0 | 1,409.0 | 2.68× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,938.0 | 2,214.5 | 2.68× faster |
| Arguments: unique equal nan | 512 elements | 6,070.4 | 2,261.8 | 2.68× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,161.0 | 804.0 | 2.69× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,686.0 | 2,113.0 | 2.69× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,736.0 | 644.2 | 2.69× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,714.0 | 1,005.0 | 2.70× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,312.0 | 854.5 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,312.0 | 854.5 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,312.0 | 854.0 | 2.71× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,637.1 | 604.5 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,909.0 | 704.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,910.0 | 704.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,910.0 | 703.5 | 2.71× faster |
| shape | 3 elements | 186.2 | 68.5 | 2.72× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 7,388.0 | 2,714.0 | 2.72× faster |
| 2D vector negation | pre-existing rows | 227.6 | 83.6 | 2.72× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,015.0 | 1,106.0 | 2.73× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,015.5 | 1,106.0 | 2.73× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,016.0 | 1,106.0 | 2.73× faster |
| 3D vector unary plus | pre-existing rows | 240.2 | 87.7 | 2.74× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 1,959.5 | 715.3 | 2.74× faster |
| Arguments: interp period | 512 elements | 9,032.1 | 3,296.4 | 2.74× faster |
| vstack | 3 elements | 1,233.0 | 449.9 | 2.74× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,216.0 | 806.0 | 2.75× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,211.0 | 804.0 | 2.75× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,211.0 | 804.0 | 2.75× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,211.0 | 804.0 | 2.75× faster |
| Output reuse: round | 8 × 3, float64 | 781.0 | 284.0 | 2.75× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,212.0 | 804.0 | 2.75× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,212.0 | 804.0 | 2.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,212.0 | 804.0 | 2.75× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,212.0 | 804.0 | 2.75× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,552.2 | 2,373.8 | 2.76× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,869.5 | 3,925.0 | 2.77× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 3,027.5 | 1,092.0 | 2.77× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,513.0 | 905.0 | 2.78× faster |
| bitwise not | 1,024 elements | 432.7 | 155.8 | 2.78× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,519.0 | 907.0 | 2.78× faster |
| sort | 3 elements, non-monotonic | 501.1 | 180.3 | 2.78× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 1,934.3 | 695.2 | 2.78× faster |
| sin | 1,024 elements | 3,850.9 | 1,383.9 | 2.78× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,925.0 | 1,409.0 | 2.79× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,920.0 | 1,407.0 | 2.79× faster |
| Arguments: index tuple | 512 × 3, float64 | 933.1 | 334.7 | 2.79× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,858.0 | 6,038.0 | 2.79× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,970.0 | 3,925.0 | 2.79× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,629.0 | 2,011.0 | 2.80× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,669.0 | 1,307.0 | 2.81× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,938.0 | 2,113.0 | 2.81× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,116.0 | 1,106.0 | 2.82× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,116.0 | 1,106.0 | 2.82× faster |
| array equal | 3 elements | 810.5 | 287.6 | 2.82× faster |
| Output reuse: greater | 8 × 3, float64 | 486.8 | 172.5 | 2.82× faster |
| Arguments: index range | 8 × 3, float64 | 1,288.2 | 456.4 | 2.82× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,095.4 | 385.5 | 2.84× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,010.0 | 704.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,010.0 | 704.0 | 2.86× faster |
| transpose | 16 × 64 | 281.0 | 98.4 | 2.86× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,038.0 | 2,113.0 | 2.86× faster |
| Output reuse: sinh | 512 × 3, float64 | 8,905.3 | 3,114.2 | 2.86× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,349.0 | 471.7 | 2.86× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,080.5 | 725.4 | 2.87× faster |
| Array method: prod | 3 elements | 430.1 | 149.9 | 2.87× faster |
| nanmin | 1,024 elements, finite/NaN | 1,635.6 | 569.5 | 2.87× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,312.0 | 805.0 | 2.87× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,312.0 | 804.5 | 2.87× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,312.0 | 804.5 | 2.87× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,312.0 | 804.0 | 2.88× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,312.0 | 804.0 | 2.88× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,312.0 | 804.0 | 2.88× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,312.0 | 804.0 | 2.88× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,312.0 | 804.0 | 2.88× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,312.0 | 804.0 | 2.88× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,312.0 | 804.0 | 2.88× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,312.0 | 804.0 | 2.88× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,312.0 | 804.0 | 2.88× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,312.0 | 804.0 | 2.88× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,312.0 | 804.0 | 2.88× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,312.0 | 804.0 | 2.88× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,315.0 | 805.0 | 2.88× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,637.0 | 4,730.0 | 2.88× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,521.4 | 527.4 | 2.88× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,165.0 | 3,522.0 | 2.89× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,617.0 | 906.0 | 2.89× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 735.4 | 253.6 | 2.90× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,216.0 | 1,106.0 | 2.91× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,216.0 | 1,106.0 | 2.91× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,217.0 | 1,106.0 | 2.91× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,217.0 | 1,106.0 | 2.91× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,217.0 | 1,106.0 | 2.91× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,217.0 | 1,105.5 | 2.91× faster |
| eye | 32 × 32 | 931.2 | 320.0 | 2.91× faster |
| transpose | 1 × 3 | 291.2 | 99.9 | 2.91× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,518.5 | 1,207.0 | 2.92× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,523.0 | 1,208.0 | 2.92× faster |
| Arguments: searchsorted right | 512 elements | 710.0 | 243.4 | 2.92× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,518.5 | 1,206.0 | 2.92× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,518.5 | 1,206.0 | 2.92× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,819.5 | 1,307.0 | 2.92× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,820.0 | 1,306.5 | 2.92× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,820.0 | 1,306.0 | 2.92× faster |
| reshape | 3 elements | 497.1 | 169.9 | 2.93× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,362.0 | 804.0 | 2.94× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,362.0 | 804.0 | 2.94× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,582.3 | 537.6 | 2.94× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,753.0 | 594.4 | 2.95× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,989.0 | 4,730.5 | 2.96× faster |
| squared distance | 1,024 elements | 1,167.3 | 394.5 | 2.96× faster |
| trace | 1 × 3 | 737.6 | 248.1 | 2.97× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,290.5 | 2,113.0 | 2.98× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,486.0 | 4,529.0 | 2.98× faster |
| Output reuse: radians | 512 × 3, float64 | 1,480.8 | 497.1 | 2.98× faster |
| Output reuse: stack | 8 × 3, float64 | 1,480.8 | 497.0 | 2.98× faster |
| full like | 1,024 elements | 780.1 | 260.2 | 3.00× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,317.0 | 1,106.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,317.0 | 1,106.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,317.0 | 1,106.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,412.0 | 804.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,412.0 | 804.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,412.0 | 804.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,412.0 | 804.0 | 3.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,412.0 | 804.0 | 3.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,418.0 | 806.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,619.0 | 1,206.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,016.0 | 1,005.0 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,016.0 | 1,005.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,413.0 | 804.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,413.0 | 804.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,317.0 | 1,105.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,524.0 | 1,507.0 | 3.00× faster |
| trace | 32 × 32 | 713.2 | 236.9 | 3.01× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 360.4 | 119.5 | 3.02× faster |
| int64 | scalar 1,024 | 188.2 | 62.4 | 3.02× faster |
| ones | 1,024 elements | 712.5 | 236.0 | 3.02× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,994.5 | 2,315.0 | 3.02× faster |
| diff | 1,024 elements | 1,614.1 | 532.6 | 3.03× faster |
| Array protocol: iter | 1,024 int64 elements | 21,148.7 | 6,963.6 | 3.04× faster |
| random.randint | 1,024 elements | 8,235.2 | 2,708.9 | 3.04× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,820.0 | 1,256.5 | 3.04× faster |
| count nonzero | 3 elements | 242.0 | 79.6 | 3.04× faster |
| Array protocol: reversed | 1,024 int64 elements | 21,261.9 | 6,987.0 | 3.04× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,045.0 | 2,315.0 | 3.04× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,519.0 | 1,156.0 | 3.04× faster |
| Arguments: searchsorted right | 8 elements | 679.6 | 223.1 | 3.05× faster |
| bool | scalar 1,024 | 191.7 | 62.9 | 3.05× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,066.0 | 1,005.0 | 3.05× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 2,879.0 | 943.0 | 3.05× faster |
| where(condition): 2d | 512 × 2 | 4,191.0 | 1,370.1 | 3.06× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,463.0 | 804.0 | 3.06× faster |
| flatnonzero | 1,024 elements | 2,669.2 | 867.9 | 3.08× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,038.0 | 1,963.0 | 3.08× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,989.0 | 4,529.0 | 3.09× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,422.0 | 1,107.0 | 3.09× faster |
| sinh | 1,024 elements | 6,478.3 | 2,092.5 | 3.10× faster |
| divmod | 3 elements | 522.7 | 168.7 | 3.10× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,116.0 | 1,005.0 | 3.10× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,227.3 | 395.6 | 3.10× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,937.5 | 1,912.5 | 3.10× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,938.0 | 1,912.5 | 3.10× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,636.0 | 1,812.0 | 3.11× faster |
| stack | 1,024 elements | 1,646.0 | 528.4 | 3.12× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,171.4 | 375.3 | 3.12× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,513.0 | 804.0 | 3.13× faster |
| Array protocol: iter | 3 int64 elements | 416.5 | 133.1 | 3.13× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,988.5 | 1,912.0 | 3.13× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,642.0 | 2,113.5 | 3.14× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,642.0 | 2,113.5 | 3.14× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,589.5 | 2,413.0 | 3.15× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,212.0 | 703.0 | 3.15× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,212.0 | 703.0 | 3.15× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,083.0 | 4,126.0 | 3.17× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 10,567.5 | 3,321.0 | 3.18× faster |
| Output reuse: sin | 512 × 3, float64 | 5,974.0 | 1,876.6 | 3.18× faster |
| fliplr | 1,024 elements | 290.7 | 91.3 | 3.18× faster |
| Array method: sum | 1,024 elements | 522.8 | 163.8 | 3.19× faster |
| Arguments: reshape copy | 8 × 3, float64 | 841.8 | 263.7 | 3.19× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,441.0 | 2,013.0 | 3.20× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,128.4 | 352.6 | 3.20× faster |
| matmul | 3 elements | 428.9 | 134.0 | 3.20× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,536.0 | 4,227.0 | 3.20× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,523.0 | 1,407.0 | 3.21× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,016.5 | 1,247.7 | 3.22× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,922.0 | 907.0 | 3.22× faster |
| outer | 1,024 elements | 6,354.8 | 1,967.4 | 3.23× faster |
| nanmax | 1,024 elements, finite/NaN | 1,695.0 | 522.0 | 3.25× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,848.2 | 1,491.2 | 3.25× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,921.0 | 1,206.0 | 3.25× faster |
| linspace: dtype=float64 | 512 samples | 2,848.2 | 875.6 | 3.25× faster |
| all | 1,024 elements | 1,258.3 | 386.4 | 3.26× faster |
| random.rand | 3 elements | 422.6 | 129.4 | 3.27× faster |
| positive | 1,024 elements | 569.6 | 174.3 | 3.27× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,618.0 | 1,106.0 | 3.27× faster |
| flatnonzero | 3 elements | 763.4 | 233.3 | 3.27× faster |
| broadcast arrays | 3 elements | 902.9 | 275.5 | 3.28× faster |
| unravel index | 3 elements | 596.5 | 181.8 | 3.28× faster |
| argmax | 1,024 elements | 1,079.5 | 328.7 | 3.28× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,317.0 | 1,006.0 | 3.30× faster |
| Array protocol: repr | 1,024 int64 elements | 16,524.5 | 4,999.6 | 3.31× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 639.0 | 192.7 | 3.32× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,346.5 | 2,214.0 | 3.32× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,347.0 | 2,214.0 | 3.32× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,692.5 | 2,013.0 | 3.32× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,016.0 | 904.5 | 3.33× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,519.0 | 1,055.0 | 3.34× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,391.0 | 1,912.0 | 3.34× faster |
| Arguments: full like shape | 8 × 3, float64 | 781.0 | 233.3 | 3.35× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,685.8 | 503.2 | 3.35× faster |
| int64 | scalar 3 | 211.0 | 62.9 | 3.35× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,362.0 | 704.0 | 3.36× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,362.0 | 704.0 | 3.36× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,008.2 | 598.4 | 3.36× faster |
| frombuffer.offset | 3 elements | 377.7 | 112.4 | 3.36× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,719.0 | 1,106.0 | 3.36× faster |
| cumprod | 1,024 elements | 3,724.4 | 1,106.2 | 3.37× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 1,904.1 | 564.2 | 3.37× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,737.9 | 513.8 | 3.38× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,548.0 | 2,214.0 | 3.41× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,121.0 | 1,206.5 | 3.42× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,121.0 | 1,206.0 | 3.42× faster |
| fliplr | 3 elements | 281.0 | 82.2 | 3.42× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 1,808.4 | 528.9 | 3.42× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 781.0 | 228.2 | 3.42× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 1,863.8 | 544.0 | 3.43× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,116.0 | 905.0 | 3.44× faster |
| 2D vector addition | indexed row, tuple as right operand | 445.2 | 129.2 | 3.45× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,606.9 | 463.4 | 3.47× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,307.1 | 664.9 | 3.47× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,347.0 | 2,113.0 | 3.48× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 11,573.5 | 3,321.0 | 3.48× faster |
| Arguments: ones like shape | 8 × 3, float64 | 781.0 | 223.2 | 3.50× faster |
| Output reuse: argmin | 8 × 3, float64 | 710.0 | 202.9 | 3.50× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,518.0 | 1,005.0 | 3.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,222.0 | 1,206.0 | 3.50× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,518.5 | 1,005.0 | 3.50× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,518.5 | 1,005.0 | 3.50× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,104.6 | 598.4 | 3.52× faster |
| intp | scalar 3 | 221.7 | 62.9 | 3.52× faster |
| identity | 2 × 2 | 1,053.5 | 298.7 | 3.53× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,648.2 | 466.7 | 3.53× faster |
| stack | 3 elements | 1,108.1 | 313.3 | 3.54× faster |
| moveaxis | 1 × 3 | 1,913.4 | 540.8 | 3.54× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,642.2 | 463.5 | 3.54× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,921.0 | 1,106.0 | 3.55× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,850.0 | 2,214.0 | 3.55× faster |
| Output reuse: argmax | 8 × 3, float64 | 720.1 | 202.9 | 3.55× faster |
| broadcast arrays | 1,024 elements | 900.4 | 253.6 | 3.55× faster |
| matmul | 1,024 elements | 756.7 | 213.1 | 3.55× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,750.0 | 4,428.0 | 3.56× faster |
| moveaxis | 16 × 64 | 1,943.3 | 545.8 | 3.56× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,170.6 | 608.6 | 3.57× faster |
| meshgrid | two 32-element vectors | 6,779.6 | 1,900.7 | 3.57× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,513.0 | 704.0 | 3.57× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 470.1 | 131.6 | 3.57× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,418.0 | 955.0 | 3.58× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,619.0 | 1,006.0 | 3.60× faster |
| ravel multi index | 3 elements | 523.5 | 145.4 | 3.60× faster |
| isneginf | 1,024 elements | 1,106.7 | 305.8 | 3.62× faster |
| Output reuse: clip | 8 × 3, float64 | 1,470.7 | 405.8 | 3.62× faster |
| linspace: dtype=int64 | 512 samples | 3,441.9 | 946.1 | 3.64× faster |
| ones like | 1,024 elements | 890.7 | 244.5 | 3.64× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,479.0 | 3,422.0 | 3.65× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 479.0 | 131.1 | 3.65× faster |
| rollaxis | 1 × 3 | 499.1 | 136.5 | 3.66× faster |
| broadcast shapes | 3 elements | 880.1 | 240.4 | 3.66× faster |
| diff | 3 elements | 1,365.1 | 372.8 | 3.66× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,642.0 | 1,812.0 | 3.67× faster |
| vecdot | 3 elements | 357.1 | 97.4 | 3.67× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 485.1 | 132.3 | 3.67× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,397.0 | 2,012.5 | 3.68× faster |
| full like | 3 elements | 527.5 | 143.5 | 3.68× faster |
| 2D vector addition | indexed row, tuple as left operand | 479.3 | 130.3 | 3.68× faster |
| Array method: any | 1,024 elements | 831.8 | 225.3 | 3.69× faster |
| integer operator.matmul | 3 elements, int64 | 442.6 | 119.7 | 3.70× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,720.4 | 1,546.7 | 3.70× faster |
| rollaxis | 16 × 64 | 508.8 | 137.5 | 3.70× faster |
| Arguments: clip aliases | 512 × 3, float64 | 1,952.5 | 527.5 | 3.70× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 478.4 | 129.0 | 3.71× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 492.8 | 132.7 | 3.71× faster |
| broadcast shapes | 1,024 elements | 894.3 | 240.4 | 3.72× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 480.5 | 129.0 | 3.72× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 476.2 | 127.8 | 3.73× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,121.0 | 1,105.5 | 3.73× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 1,878.9 | 503.7 | 3.73× faster |
| 3D vector addition | indexed row, tuple as left operand | 496.7 | 133.0 | 3.73× faster |
| Array method: sum | 3 elements | 370.5 | 99.2 | 3.73× faster |
| frombuffer.offset | 1,024 elements | 418.1 | 111.9 | 3.74× faster |
| linspace: retstep=True | 512 samples | 2,677.0 | 714.6 | 3.75× faster |
| where | 3 elements | 463.5 | 123.3 | 3.76× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,425.0 | 907.0 | 3.78× faster |
| 3D vector addition | indexed row, tuple as right operand | 497.4 | 130.7 | 3.81× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,698.9 | 446.3 | 3.81× faster |
| deg2rad | 1,024 elements | 1,029.5 | 270.1 | 3.81× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 497.5 | 130.4 | 3.82× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,222.0 | 1,105.5 | 3.82× faster |
| Arguments: std correction | 512 × 3, float64 | 16,857.2 | 4,412.1 | 3.82× faster |
| radians | 1,024 elements | 1,033.9 | 270.5 | 3.82× faster |
| identity | 32 × 32 | 1,343.1 | 351.0 | 3.83× faster |
| distance | 1,024 elements | 1,616.9 | 422.3 | 3.83× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 403.9 | 105.4 | 3.83× faster |
| ix  | 1,024 elements | 1,620.4 | 422.2 | 3.84× faster |
| Output reuse: sum | 512 × 3, float64 | 5,801.6 | 1,511.4 | 3.84× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 503.5 | 131.1 | 3.84× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,596.5 | 674.3 | 3.85× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,592.0 | 1,711.0 | 3.85× faster |
| take | 3 elements | 662.4 | 171.3 | 3.87× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 500.5 | 129.3 | 3.87× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,518.0 | 905.0 | 3.89× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,518.5 | 905.0 | 3.89× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,085.2 | 278.9 | 3.89× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 511.1 | 131.1 | 3.90× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,920.0 | 1,005.0 | 3.90× faster |
| where | 1,024 elements | 1,035.3 | 265.2 | 3.90× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 520.2 | 133.0 | 3.91× faster |
| hstack | 1,024 elements | 1,287.9 | 329.2 | 3.91× faster |
| Arguments: std ddof | 512 × 3, float64 | 17,166.5 | 4,386.8 | 3.91× faster |
| Arguments: std dtype | 512 × 3, float64 | 16,669.5 | 4,239.7 | 3.93× faster |
| Output reuse: std | 512 × 3, float64 | 17,455.6 | 4,402.6 | 3.96× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,360.1 | 342.6 | 3.97× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,841.7 | 462.9 | 3.98× faster |
| zeros like: dtype=bool | 8 elements | 725.4 | 181.4 | 4.00× faster |
| 2D vector subtraction | existing row, tuple as left operand | 406.1 | 100.9 | 4.02× faster |
| ix  | 3 elements | 1,622.2 | 402.3 | 4.03× faster |
| 2D vector addition | existing row, tuple as left operand | 406.6 | 100.5 | 4.05× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,509.7 | 372.3 | 4.06× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 408.8 | 100.4 | 4.07× faster |
| 2D vector subtraction | existing row, tuple as right operand | 401.5 | 98.5 | 4.08× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 393.2 | 96.4 | 4.08× faster |
| expand dims | 1,024 elements | 1,179.4 | 289.1 | 4.08× faster |
| linspace: dtype=bool | 512 samples | 3,421.8 | 835.3 | 4.10× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,121.0 | 1,005.5 | 4.10× faster |
| Array method: all | 3 elements | 574.9 | 140.0 | 4.11× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 406.2 | 98.8 | 4.11× faster |
| 3D vector subtraction | existing row, tuple as left operand | 423.8 | 102.6 | 4.13× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,791.4 | 432.8 | 4.14× faster |
| 2D vector addition | existing row, tuple as right operand | 404.9 | 97.7 | 4.14× faster |
| around | 1,024 elements | 853.3 | 205.8 | 4.15× faster |
| 3D vector addition | existing row, tuple as left operand | 421.8 | 101.7 | 4.15× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,484.9 | 598.5 | 4.15× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 400.4 | 96.3 | 4.16× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 28,551.9 | 6,843.6 | 4.17× faster |
| broadcast to | 1,024 elements | 1,605.0 | 382.0 | 4.20× faster |
| integer divide | 3 elements, int64 | 498.6 | 118.6 | 4.20× faster |
| integer true divide | 3 elements, int64 | 500.5 | 118.8 | 4.21× faster |
| zeros like: dtype=bool | 512 elements | 765.7 | 181.4 | 4.22× faster |
| 3D vector subtraction | existing row, tuple as right operand | 421.2 | 99.7 | 4.22× faster |
| 2D vector cross product | pre-existing rows | 290.2 | 67.9 | 4.27× faster |
| repeat | 3 elements | 612.8 | 143.1 | 4.28× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,016.0 | 704.0 | 4.28× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 12,077.0 | 2,818.0 | 4.29× faster |
| full | 3 elements | 427.1 | 99.4 | 4.30× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,491.0 | 344.9 | 4.32× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,132.2 | 1,186.7 | 4.32× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 421.4 | 97.3 | 4.33× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 434.2 | 100.2 | 4.33× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,101.8 | 1,176.6 | 4.34× faster |
| 3D vector addition | existing row, tuple as right operand | 432.3 | 99.6 | 4.34× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,099.9 | 1,632.9 | 4.35× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 28,868.9 | 6,637.3 | 4.35× faster |
| zeros like: dtype=float | 8 elements | 745.5 | 171.3 | 4.35× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,462.8 | 1,024.4 | 4.36× faster |
| operator.matmul | 3 elements | 447.4 | 102.5 | 4.36× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,518.0 | 805.0 | 4.37× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 428.1 | 97.9 | 4.37× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,660.5 | 2,664.0 | 4.38× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,333.8 | 304.3 | 4.38× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,734.4 | 395.6 | 4.38× faster |
| split | 1,024 elements | 4,731.3 | 1,078.5 | 4.39× faster |
| cumsum | 1,024 elements | 3,853.7 | 875.4 | 4.40× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,298.3 | 294.1 | 4.41× faster |
| Output reuse: prod | 512 × 3, float64 | 4,391.8 | 994.1 | 4.42× faster |
| unique with inverse indices | 512 elements, int64, reversed | 9,801.0 | 2,212.0 | 4.43× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,868.5 | 1,095.6 | 4.44× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,026.0 | 906.0 | 4.44× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,996.2 | 897.6 | 4.45× faster |
| linspace: endpoint=False | 512 samples | 2,470.8 | 553.6 | 4.46× faster |
| integer operator.true divide | 3 elements, int64 | 520.9 | 116.5 | 4.47× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,385.2 | 533.4 | 4.47× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,394.6 | 309.4 | 4.51× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,541.2 | 563.6 | 4.51× faster |
| degrees | 1,024 elements | 1,022.0 | 226.3 | 4.52× faster |
| dot | 1,024 elements | 692.5 | 153.3 | 4.52× faster |
| zeros like: dtype=int | 8 elements | 775.8 | 171.3 | 4.53× faster |
| Output reuse: isneginf | 8 × 3, float64 | 781.0 | 172.4 | 4.53× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,288.1 | 284.0 | 4.54× faster |
| array split | 3 elements | 3,694.4 | 814.2 | 4.54× faster |
| expand dims | 3 elements | 1,141.9 | 251.6 | 4.54× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 2,928.7 | 644.2 | 4.55× faster |
| rad2deg | 1,024 elements | 1,033.6 | 227.3 | 4.55× faster |
| isposinf | 1,024 elements | 1,391.8 | 305.8 | 4.55× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,121.0 | 904.0 | 4.56× faster |
| interp.unordered | 3 elements | 467.1 | 102.4 | 4.56× faster |
| array split | 1,024 elements | 4,257.0 | 932.9 | 4.56× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,219.7 | 2,018.7 | 4.57× faster |
| broadcast to | 3 elements | 1,605.5 | 351.5 | 4.57× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 926.9 | 201.5 | 4.60× faster |
| ptp | 1,024 elements | 1,484.1 | 322.6 | 4.60× faster |
| clip | 1,024 elements | 1,586.7 | 342.4 | 4.63× faster |
| meshgrid | two 3-element vectors | 6,289.1 | 1,348.8 | 4.66× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,884.6 | 831.7 | 4.67× faster |
| zeros like: dtype=int | 512 elements | 896.6 | 191.4 | 4.68× faster |
| round | 1,024 elements | 826.9 | 175.6 | 4.71× faster |
| squared length | 1,024 elements | 703.1 | 148.5 | 4.73× faster |
| Output reuse: mean | 512 × 3, float64 | 7,145.5 | 1,501.3 | 4.76× faster |
| 2D vector dot product | pre-existing rows | 337.5 | 70.6 | 4.78× faster |
| Arguments: var dtype | 512 × 3, float64 | 16,177.6 | 3,377.5 | 4.79× faster |
| zeros like: dtype=float | 512 elements | 916.8 | 191.4 | 4.79× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 26,830.9 | 5,565.4 | 4.82× faster |
| Output reuse: var | 512 × 3, float64 | 16,978.9 | 3,519.9 | 4.82× faster |
| split | 3 elements | 4,224.5 | 875.0 | 4.83× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,017.9 | 412.6 | 4.89× faster |
| Output reuse: amax | 512 × 3, float64 | 8,621.3 | 1,754.9 | 4.91× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 25,457.2 | 5,173.0 | 4.92× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,786.3 | 362.3 | 4.93× faster |
| dot | 3 elements | 343.1 | 69.4 | 4.94× faster |
| Output reuse: logical or | 8 × 3, float64 | 907.8 | 182.6 | 4.97× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,002.8 | 402.5 | 4.98× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,153.7 | 432.7 | 4.98× faster |
| array | 1,024 elements | 18,046.8 | 3,604.2 | 5.01× faster |
| inner | 1,024 elements | 894.7 | 178.3 | 5.02× faster |
| Array method: mean | 1,024 elements | 1,522.7 | 302.7 | 5.03× faster |
| inner | 3 elements | 467.6 | 92.4 | 5.06× faster |
| Arguments: var correction | 512 × 3, float64 | 16,314.6 | 3,215.2 | 5.07× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,419.0 | 476.7 | 5.07× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,338.8 | 263.7 | 5.08× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,642.0 | 1,308.0 | 5.08× faster |
| Array method: mean | 3 elements | 1,319.4 | 258.8 | 5.10× faster |
| 3D vector dot product | pre-existing rows | 344.4 | 67.3 | 5.12× faster |
| argwhere | 1,024 elements | 3,292.5 | 642.1 | 5.13× faster |
| Output reuse: logical and | 8 × 3, float64 | 988.9 | 192.8 | 5.13× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,240.0 | 1,208.0 | 5.17× faster |
| vector norm: ord=1, axis=0 | 8 elements | 937.0 | 181.3 | 5.17× faster |
| unique: return index | 512 elements | 8,715.5 | 1,670.6 | 5.22× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,340.0 | 1,208.0 | 5.25× faster |
| Arguments: unique options | 512 elements | 15,462.5 | 2,916.0 | 5.30× faster |
| diagflat | 32 elements | 2,433.9 | 457.1 | 5.32× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,441.0 | 1,208.0 | 5.33× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,767.1 | 892.6 | 5.34× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,034.5 | 192.8 | 5.37× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 2,873.3 | 533.4 | 5.39× faster |
| amin | 1,024 elements | 984.3 | 182.1 | 5.41× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,687.8 | 497.0 | 5.41× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,350.0 | 432.8 | 5.43× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,663.4 | 304.3 | 5.47× faster |
| Output reuse: sum | 8 × 3, float64 | 1,222.2 | 223.2 | 5.48× faster |
| Output reuse: isposinf | 8 × 3, float64 | 948.4 | 172.4 | 5.50× faster |
| squared length | 3 elements | 373.0 | 67.7 | 5.51× faster |
| interp | 3 elements | 566.5 | 102.4 | 5.53× faster |
| Arguments: var ddof | 512 × 3, float64 | 16,623.8 | 2,997.2 | 5.55× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,797.4 | 862.2 | 5.56× faster |
| 3D vector squared length | pre-existing rows | 363.9 | 65.4 | 5.56× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 6,369.6 | 1,141.1 | 5.58× faster |
| std | 1,024 elements | 5,426.3 | 967.7 | 5.61× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,719.2 | 304.3 | 5.65× faster |
| linalg.det | 32 × 32 | 5,756.2 | 1,013.4 | 5.68× faster |
| argmin | 1,024 elements | 1,075.4 | 189.2 | 5.68× faster |
| Output reuse: all | 8 × 3, float64 | 1,156.3 | 202.9 | 5.70× faster |
| amax | 1,024 elements | 1,020.6 | 179.0 | 5.70× faster |
| linspace: dtype=float64 | 8 samples | 2,526.1 | 442.8 | 5.70× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,340.0 | 1,107.5 | 5.72× faster |
| determinant | 32 × 32 | 5,661.1 | 988.4 | 5.73× faster |
| 2D vector squared length | pre-existing rows | 371.4 | 64.3 | 5.78× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,837.0 | 1,006.0 | 5.80× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,441.0 | 1,107.0 | 5.82× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,143.5 | 196.5 | 5.82× faster |
| Arguments: index memoryview | 8 × 3, float64 | 948.4 | 162.3 | 5.84× faster |
| isclose | 1,024 elements | 10,547.6 | 1,799.8 | 5.86× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,967.7 | 334.8 | 5.88× faster |
| around | 3 elements | 715.4 | 121.4 | 5.89× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,636.0 | 956.0 | 5.90× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,938.0 | 1,006.0 | 5.90× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,739.4 | 294.1 | 5.91× faster |
| ptp | 3 elements | 1,203.1 | 202.9 | 5.93× faster |
| unique: return index, return counts, return inverse | 512 elements | 14,587.9 | 2,435.5 | 5.99× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 8,815.3 | 1,470.9 | 5.99× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,642.0 | 1,107.0 | 6.00× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,490.9 | 412.6 | 6.04× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,743.0 | 1,107.0 | 6.09× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,743.0 | 1,107.0 | 6.09× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,174.1 | 1,501.3 | 6.11× faster |
| Output reuse: prod | 8 × 3, float64 | 1,303.3 | 213.0 | 6.12× faster |
| Array protocol: contains | 1,024 int64 elements | 1,086.2 | 177.0 | 6.14× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 8,976.5 | 1,460.9 | 6.14× faster |
| operator.matmul | 1,024 elements | 953.7 | 155.2 | 6.14× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,118.3 | 181.3 | 6.17× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,390.3 | 387.5 | 6.17× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 9,324.1 | 1,511.2 | 6.17× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,636.0 | 906.0 | 6.22× faster |
| diagflat | 3 elements | 2,178.7 | 350.0 | 6.22× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,350.0 | 377.4 | 6.23× faster |
| unique with inverse indices | 512 elements, float64, reversed | 10,655.0 | 1,709.0 | 6.23× faster |
| ones | 3 elements | 521.3 | 83.5 | 6.24× faster |
| argmax | 3 elements | 790.3 | 126.3 | 6.26× faster |
| argsort | 3 elements, non-monotonic | 757.8 | 119.9 | 6.32× faster |
| Output reuse: amax | 8 × 3, float64 | 1,414.9 | 223.2 | 6.34× faster |
| argmin | 3 elements | 794.4 | 124.8 | 6.37× faster |
| unique: return index | 8 elements | 2,833.1 | 442.8 | 6.40× faster |
| searchsorted | 3 elements | 643.2 | 98.4 | 6.54× faster |
| ones like | 3 elements | 668.5 | 102.0 | 6.55× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,938.0 | 906.0 | 6.55× faster |
| Output reuse: amin | 8 × 3, float64 | 1,430.1 | 218.1 | 6.56× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,565.0 | 1,910.0 | 6.58× faster |
| hstack | 3 elements | 925.5 | 140.4 | 6.59× faster |
| ravel multi index | 1,024 elements | 3,596.4 | 545.0 | 6.60× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,634.0 | 1,005.0 | 6.60× faster |
| sum | 1,024 elements | 1,092.5 | 165.2 | 6.61× faster |
| linspace: dtype=int64 | 8 samples | 2,863.2 | 432.8 | 6.62× faster |
| tile | 1,024 elements | 2,139.1 | 323.1 | 6.62× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,038.0 | 906.0 | 6.66× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,222.3 | 182.6 | 6.69× faster |
| Output reuse: any | 8 × 3, float64 | 1,359.1 | 202.9 | 6.70× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,089.5 | 906.0 | 6.72× faster |
| random.uniform | 3 elements | 1,009.7 | 149.4 | 6.76× faster |
| zeros like | 1,024 elements | 870.7 | 128.2 | 6.79× faster |
| Output reuse: amin | 512 × 3, float64 | 8,636.5 | 1,247.7 | 6.92× faster |
| linspace: retstep=True | 8 samples | 2,309.7 | 332.1 | 6.95× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 12,945.9 | 1,853.7 | 6.98× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,340.0 | 906.0 | 7.00× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,987.9 | 284.0 | 7.00× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,391.0 | 906.0 | 7.05× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,680.0 | 804.0 | 7.06× faster |
| isneginf | 3 elements | 844.0 | 119.2 | 7.08× faster |
| any | 3 elements | 1,123.5 | 158.3 | 7.10× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,441.0 | 906.0 | 7.11× faster |
| round | 3 elements | 649.7 | 91.3 | 7.12× faster |
| allclose | 1,024 elements | 11,952.2 | 1,674.0 | 7.14× faster |
| linspace: dtype=bool | 8 samples | 2,732.5 | 382.4 | 7.15× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 5,979.1 | 831.8 | 7.19× faster |
| linspace | 1,024 elements | 2,941.0 | 408.8 | 7.19× faster |
| linspace: endpoint=False | 8 samples | 2,123.6 | 291.9 | 7.28× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,330.0 | 730.3 | 7.30× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,272.9 | 172.4 | 7.38× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,724.3 | 233.3 | 7.39× faster |
| outer | 3 elements | 1,098.6 | 147.6 | 7.44× faster |
| Output reuse: nansum | 512 × 3, float64 | 8,317.0 | 1,105.7 | 7.52× faster |
| zeros like | 3 elements | 647.2 | 85.7 | 7.55× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,693.8 | 223.2 | 7.59× faster |
| linspace: array endpoints, axis=1 | 512 samples | 11,621.1 | 1,531.3 | 7.59× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,936.0 | 905.0 | 7.66× faster |
| interp.unordered | 1,024 elements | 42,446.6 | 5,532.2 | 7.67× faster |
| any | 1,024 elements | 1,315.2 | 170.9 | 7.70× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,045.0 | 906.0 | 7.78× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 23,258.2 | 2,958.8 | 7.86× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,333.0 | 804.0 | 7.88× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 27,691.4 | 3,502.3 | 7.91× faster |
| 2D vector squared distance | pre-existing rows | 578.8 | 73.0 | 7.93× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,938.0 | 3,522.4 | 7.93× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 27,389.5 | 3,441.9 | 7.96× faster |
| mean | 1,024 elements | 1,809.7 | 222.7 | 8.13× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,815.5 | 223.2 | 8.13× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,682.8 | 329.7 | 8.14× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,040.1 | 246.8 | 8.27× faster |
| squared distance | 3 elements | 588.1 | 71.1 | 8.27× faster |
| indices | 2 × 2 | 1,482.7 | 178.0 | 8.33× faster |
| nansum | 1,024 elements, finite/NaN | 4,105.8 | 492.0 | 8.35× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,025.0 | 241.8 | 8.37× faster |
| Arguments: interp period | 8 elements | 5,502.4 | 649.1 | 8.48× faster |
| amax | 3 elements | 877.2 | 103.3 | 8.49× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,729.3 | 202.9 | 8.52× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 7,740.0 | 905.0 | 8.55× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,708.8 | 2,989.0 | 8.60× faster |
| cumprod | 3 elements | 906.1 | 105.2 | 8.61× faster |
| interp.periodic | 3 elements | 5,137.0 | 595.5 | 8.63× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,480.9 | 171.3 | 8.65× faster |
| amin | 3 elements | 877.6 | 101.2 | 8.67× faster |
| 3D vector squared distance | pre-existing rows | 583.7 | 67.3 | 8.67× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,799.3 | 2,958.9 | 8.72× faster |
| prod | 3 elements | 957.1 | 107.0 | 8.94× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,815.5 | 202.9 | 8.95× faster |
| cumsum | 3 elements | 1,079.3 | 120.2 | 8.98× faster |
| fabs | 1,024 elements | 1,848.3 | 203.9 | 9.06× faster |
| roll | 1,024 elements | 4,204.7 | 462.6 | 9.09× faster |
| Output reuse: any | 512 × 3, float64 | 5,010.5 | 547.8 | 9.15× faster |
| sum | 3 elements | 934.3 | 101.5 | 9.20× faster |
| clip | 3 elements | 1,260.4 | 136.3 | 9.25× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,676.3 | 2,979.0 | 9.29× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,742.9 | 186.4 | 9.35× faster |
| linalg.norm | 3 elements | 724.5 | 76.6 | 9.46× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,958.1 | 2,948.8 | 9.48× faster |
| 3D vector distance | pre-existing rows | 974.6 | 101.9 | 9.56× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 16,789.4 | 1,739.0 | 9.65× faster |
| cross | 1,024 × 3 | 15,584.8 | 1,607.7 | 9.69× faster |
| 2D vector length (norm) | pre-existing rows | 717.5 | 73.3 | 9.79× faster |
| Output reuse: mean | 8 × 3, float64 | 2,201.0 | 223.2 | 9.86× faster |
| 3D vector length (norm) | pre-existing rows | 723.7 | 73.2 | 9.89× faster |
| distance | 3 elements | 1,001.0 | 100.7 | 9.94× faster |
| all | 3 elements | 1,095.7 | 108.8 | 10.07× faster |
| isposinf | 3 elements | 1,041.8 | 102.0 | 10.21× faster |
| 2D vector distance | pre-existing rows | 962.3 | 91.0 | 10.57× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,394.8 | 695.1 | 10.64× faster |
| random.randint | 3 elements | 2,492.6 | 231.8 | 10.75× faster |
| nansum | 3 elements, finite/NaN | 2,225.1 | 196.3 | 11.34× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,439.3 | 213.1 | 11.45× faster |
| sort | 1,024 elements, non-monotonic, repeated | 16,199.4 | 1,413.8 | 11.46× faster |
| mean | 3 elements | 1,593.1 | 134.9 | 11.81× faster |
| Output reuse: all | 512 × 3, float64 | 5,142.4 | 426.1 | 12.07× faster |
| normalize | 3 elements | 1,081.2 | 86.5 | 12.50× faster |
| linspace | 3 elements | 2,242.4 | 176.3 | 12.72× faster |
| determinant | 3 × 3 | 1,403.7 | 110.0 | 12.76× faster |
| Arguments: unique equal nan | 8 elements | 4,437.4 | 344.9 | 12.87× faster |
| linalg.det | 3 × 3 | 1,405.8 | 108.8 | 12.92× faster |
| unique: return counts | 8 elements | 4,372.8 | 332.2 | 13.16× faster |
| roll | 3 elements | 3,982.1 | 301.8 | 13.19× faster |
| tile | 3 elements | 1,858.6 | 140.5 | 13.23× faster |
| 3D vector normalization | pre-existing rows | 1,120.6 | 84.7 | 13.23× faster |
| 2D vector normalization | pre-existing rows | 1,122.9 | 83.4 | 13.46× faster |
| Output reuse: var | 8 × 3, float64 | 5,122.1 | 375.3 | 13.65× faster |
| linspace: array endpoints, axis=1 | 8 samples | 6,863.8 | 493.7 | 13.90× faster |
| nanmin | 3 elements, finite/NaN | 1,533.2 | 109.4 | 14.01× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 25,492.4 | 1,816.6 | 14.03× faster |
| mean method: out | 512 × 4 × 3, float64 | 25,447.1 | 1,811.5 | 14.05× faster |
| argwhere | 3 elements | 1,473.4 | 104.4 | 14.11× faster |
| Output reuse: std | 8 × 3, float64 | 5,603.9 | 395.6 | 14.17× faster |
| nanmax | 3 elements, finite/NaN | 1,559.1 | 109.4 | 14.25× faster |
| Arguments: std correction | 8 × 3, float64 | 5,213.4 | 365.1 | 14.28× faster |
| mean function: out | 512 × 4 × 3, float64 | 25,502.4 | 1,781.3 | 14.32× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,040.9 | 349.9 | 14.41× faster |
| Array protocol: contains | 3 int64 elements | 913.1 | 63.0 | 14.49× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 25,945.3 | 1,771.3 | 14.65× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,837.1 | 385.4 | 15.15× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,117.0 | 334.7 | 15.29× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,618.5 | 498.2 | 15.29× faster |
| Arguments: unique options | 8 elements | 7,992.5 | 497.0 | 16.08× faster |
| Arguments: var correction | 8 × 3, float64 | 5,172.8 | 314.4 | 16.45× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 24,667.1 | 1,469.3 | 16.79× faster |
| sum method: out | 512 × 4 × 3, float64 | 23,605.4 | 1,388.8 | 17.00× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,431.4 | 319.5 | 17.00× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 23,711.0 | 1,388.8 | 17.07× faster |
| sum function: out | 512 × 4 × 3, float64 | 24,526.2 | 1,358.7 | 18.05× faster |
| Output reuse: ptp | 512 × 3, float64 | 16,502.2 | 842.0 | 19.60× faster |
| std | 3 elements | 4,717.4 | 221.3 | 21.32× faster |
| unique | 3 elements | 4,339.5 | 192.0 | 22.60× faster |
| unique: axis=0, return index | 8 × 2 | 13,611.8 | 442.8 | 30.74× faster |
| isclose | 3 elements | 8,708.3 | 272.4 | 31.97× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 18,520.5 | 552.7 | 33.51× faster |
| unique: axis=0, return counts | 512 × 2 | 129,172.9 | 3,683.5 | 35.07× faster |
| unique: axis=0, return counts | 8 × 2 | 15,695.0 | 442.8 | 35.44× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 19,630.1 | 553.6 | 35.46× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 143,217.4 | 3,824.4 | 37.45× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 186,980.3 | 4,797.4 | 38.98× faster |
| unique: axis=0, return index | 512 × 2 | 134,013.8 | 3,331.2 | 40.23× faster |
| allclose | 3 elements | 9,849.1 | 155.2 | 63.46× faster |
| 3D vector cross product | pre-existing rows | 9,936.7 | 86.9 | 114.35× faster |
| cross | 3 elements | 10,620.0 | 90.5 | 117.35× faster |
| Array protocol: repr | 3 int64 elements | 12,072.0 | 98.0 | 123.18× faster |
| coplanar | 4 points | 12,432.5 | 46.0 | 270.27× faster |
| coplanar | 1,024 points | 648,756.9 | 869.8 | 745.87× faster |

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

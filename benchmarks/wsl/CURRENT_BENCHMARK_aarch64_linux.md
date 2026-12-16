# nvarray full benchmark (aarch64, linux)

**2026-12-16 04:15 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1987/1997**
Median nvarray vs NumPy: **2.29× faster** · Average nvarray vs NumPy: **3.84× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Array method: transpose **NumPy wins** | 3 elements | 173.5 | 201.8 | 1.16× slower |
| Arguments: array copy **NumPy wins** | 8 × 3, float64 | 149.0 | 158.9 | 1.07× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 59.2 | 61.8 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 60.2 | 61.8 | 1.03× slower |
| asarray **NumPy wins** | 3 elements | 59.2 | 60.7 | 1.03× slower |
| asarray **NumPy wins** | 1,024 elements | 59.7 | 60.7 | 1.02× slower |
| Array method: tolist.rows **NumPy wins** | 3 × 3 float64 | 194.1 | 197.1 | 1.02× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 52.3 | 52.4 | 1.00× slower |
| Arguments: array copy **NumPy wins** | 512 × 3, float64 | 168.9 | 169.0 | 1.00× slower |
| Array method: tobytes | 1,024 elements | 204.5 | 204.5 | same speed |
| Array protocol: len | 3 int64 elements | 54.3 | 53.5 | 1.01× faster |
| Array method: transpose | 1,024 elements | 189.4 | 186.3 | 1.02× faster |
| Array method: tolist | 3 elements | 124.8 | 120.7 | 1.03× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 71,946.9 | 68,063.9 | 1.06× faster |
| Array method: tolist | 1,024 elements | 15,575.5 | 14,701.7 | 1.06× faster |
| Arguments: asarray copy | 512 × 3, float64 | 168.9 | 159.1 | 1.06× faster |
| Arguments: astype copy | 512 × 3, float64 | 168.9 | 159.1 | 1.06× faster |
| Arguments: asarray copy | 8 × 3, float64 | 149.0 | 139.0 | 1.07× faster |
| Array method: tobytes | 3 elements | 92.5 | 85.1 | 1.09× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,109.0 | 1,008.5 | 1.10× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 88,987.7 | 80,876.8 | 1.10× faster |
| Array protocol: reversed | 3 int64 elements | 261.3 | 236.6 | 1.10× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,009.0 | 908.0 | 1.11× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 72,274.5 | 64,985.6 | 1.11× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 908.0 | 807.0 | 1.13× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 908.0 | 807.0 | 1.13× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 908.0 | 807.0 | 1.13× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,039.6 | 922.0 | 1.13× faster |
| Array method: reshape | 1,024 elements | 162.5 | 143.7 | 1.13× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,638.7 | 50,673.1 | 1.16× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 125.6 | 107.6 | 1.17× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 707.0 | 605.0 | 1.17× faster |
| Output reuse: square | 512 × 3, float64 | 427.5 | 362.8 | 1.18× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,261.0 | 1,059.0 | 1.19× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 899.5 | 749.5 | 1.20× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,211.0 | 1,009.0 | 1.20× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,463.0 | 1,210.0 | 1.21× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,275.7 | 1,052.6 | 1.21× faster |
| Arguments: astype copy | 8 × 3, float64 | 168.9 | 139.0 | 1.22× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,474.0 | 6,961.0 | 1.22× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,109.0 | 908.0 | 1.22× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 1,110.0 | 908.0 | 1.22× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,099.0 | 899.0 | 1.22× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 899.0 | 1.22× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,119.0 | 1,715.0 | 1.24× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 999.0 | 800.0 | 1.25× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,513.0 | 1,211.0 | 1.25× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 1,008.5 | 807.0 | 1.25× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,009.0 | 807.0 | 1.25× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 1,009.0 | 807.0 | 1.25× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 1,009.0 | 807.0 | 1.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 999.0 | 799.0 | 1.25× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,421.5 | 1,917.0 | 1.26× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,211.0 | 958.5 | 1.26× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 705.8 | 556.7 | 1.27× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,413.0 | 1,110.0 | 1.27× faster |
| zeros | 1,024 elements | 189.1 | 148.1 | 1.28× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,160.5 | 908.0 | 1.28× faster |
| float64 | scalar 3 | 109.1 | 84.9 | 1.29× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 908.0 | 706.5 | 1.29× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 908.0 | 706.5 | 1.29× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 900.0 | 700.0 | 1.29× faster |
| Array method: reshape | 3 elements | 161.7 | 125.5 | 1.29× faster |
| Array method: ravel | 3 elements | 110.3 | 85.6 | 1.29× faster |
| atleast 1d | 1,024 elements | 188.4 | 146.2 | 1.29× faster |
| Array method: ravel | 1,024 elements | 110.9 | 85.5 | 1.30× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,312.0 | 1,009.0 | 1.30× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,312.0 | 1,009.0 | 1.30× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,312.0 | 1,009.0 | 1.30× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,311.0 | 1,008.0 | 1.30× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,261.0 | 958.0 | 1.32× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 605.9 | 456.8 | 1.33× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,210.0 | 908.0 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 807.0 | 605.5 | 1.33× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,009.0 | 757.0 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 1,009.0 | 757.0 | 1.33× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,399.0 | 1,049.5 | 1.33× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,396.0 | 3,297.0 | 1.33× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,211.0 | 908.0 | 1.33× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,211.0 | 908.0 | 1.33× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,211.0 | 908.0 | 1.33× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,211.0 | 908.0 | 1.33× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,211.0 | 908.0 | 1.33× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,422.0 | 1,816.0 | 1.33× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,211.0 | 908.0 | 1.33× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,614.0 | 1,210.0 | 1.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,000.0 | 749.5 | 1.33× faster |
| minimum | 1,024 elements | 429.0 | 318.9 | 1.35× faster |
| maximum | 1,024 elements | 425.8 | 316.3 | 1.35× faster |
| true divide | 1,024 elements | 441.9 | 327.9 | 1.35× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 958.0 | 706.0 | 1.36× faster |
| in-place floor divide | 3 elements | 943.5 | 695.0 | 1.36× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 958.5 | 706.0 | 1.36× faster |
| nvarray | 3 elements | 125.6 | 92.3 | 1.36× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,514.0 | 1,109.0 | 1.37× faster |
| divide | 1,024 elements | 444.4 | 324.0 | 1.37× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,175.7 | 857.1 | 1.37× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,099.0 | 800.0 | 1.37× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,099.0 | 800.0 | 1.37× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,099.0 | 799.5 | 1.37× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 1,109.5 | 807.0 | 1.37× faster |
| in-place power | 1,024 elements | 1,092.0 | 794.0 | 1.38× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,110.0 | 807.0 | 1.38× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,110.0 | 807.0 | 1.38× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,110.0 | 807.0 | 1.38× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,110.0 | 807.0 | 1.38× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,110.0 | 807.0 | 1.38× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,110.0 | 807.0 | 1.38× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,110.0 | 807.0 | 1.38× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,110.0 | 807.0 | 1.38× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,099.0 | 799.0 | 1.38× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,099.0 | 799.0 | 1.38× faster |
| empty | 1,024 elements | 145.7 | 105.7 | 1.38× faster |
| square | 1,024 elements | 395.8 | 285.7 | 1.39× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,397.0 | 2,448.0 | 1.39× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,261.0 | 908.0 | 1.39× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,261.0 | 908.0 | 1.39× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,261.0 | 908.0 | 1.39× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,261.0 | 908.0 | 1.39× faster |
| random.seed | seed value | 1,162.5 | 836.9 | 1.39× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,273.0 | 5,952.0 | 1.39× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,412.5 | 1,009.0 | 1.40× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,412.5 | 1,009.0 | 1.40× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,412.0 | 1,008.5 | 1.40× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,413.0 | 1,009.0 | 1.40× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,413.0 | 1,009.0 | 1.40× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,413.0 | 1,009.0 | 1.40× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,399.0 | 999.0 | 1.40× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,119.0 | 1,513.0 | 1.40× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,119.0 | 1,513.0 | 1.40× faster |
| isinf | 1,024 elements | 348.5 | 248.6 | 1.40× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,298.0 | 2,348.0 | 1.40× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,785.0 | 6,961.0 | 1.41× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,422.0 | 1,715.5 | 1.41× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,415.7 | 5,238.8 | 1.42× faster |
| in-place power | 3 elements | 844.0 | 596.0 | 1.42× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,715.0 | 1,211.0 | 1.42× faster |
| zeros | 3 elements | 124.3 | 87.4 | 1.42× faster |
| empty | 3 elements | 119.3 | 83.6 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 999.0 | 700.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 999.0 | 700.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 999.0 | 699.5 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 999.0 | 699.5 | 1.43× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 1,009.0 | 706.0 | 1.43× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,009.0 | 706.0 | 1.43× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,297.0 | 2,298.0 | 1.43× faster |
| Arguments: astype dtype | 512 × 3, float64 | 586.0 | 407.2 | 1.44× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,311.0 | 908.0 | 1.44× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,311.0 | 908.0 | 1.44× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,311.5 | 908.0 | 1.44× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,311.5 | 908.0 | 1.44× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,312.0 | 908.0 | 1.44× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,312.0 | 908.0 | 1.44× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,312.0 | 908.0 | 1.44× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,312.0 | 908.0 | 1.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,299.0 | 899.0 | 1.44× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,311.5 | 907.5 | 1.45× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,312.0 | 907.5 | 1.45× faster |
| add | 1,024 elements | 416.3 | 287.7 | 1.45× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 705.2 | 486.7 | 1.45× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,463.0 | 1,009.0 | 1.45× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,614.0 | 1,110.0 | 1.45× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,585.6 | 2,463.2 | 1.46× faster |
| nvarray | 1,024 elements | 190.4 | 130.6 | 1.46× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,497.0 | 2,398.0 | 1.46× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 8,272.0 | 5,649.0 | 1.46× faster |
| array | 3 elements | 199.4 | 136.1 | 1.47× faster |
| Arguments: transpose axes | 512 × 3, float64 | 451.9 | 307.9 | 1.47× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 700.8 | 477.2 | 1.47× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 933.6 | 635.7 | 1.47× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,261.0 | 857.5 | 1.47× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 12,742.6 | 8,661.5 | 1.47× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,412.0 | 958.0 | 1.47× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,412.0 | 958.0 | 1.47× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,413.0 | 958.5 | 1.47× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,413.0 | 958.5 | 1.47× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,412.5 | 958.0 | 1.47× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,413.0 | 958.0 | 1.47× faster |
| where(condition): 1d | 8 elements | 343.1 | 232.1 | 1.48× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,716.0 | 1,160.0 | 1.48× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,321.0 | 1,564.0 | 1.48× faster |
| atleast 1d | 3 elements | 211.0 | 142.1 | 1.48× faster |
| integer greater | 1,024 elements, int64 | 388.1 | 260.6 | 1.49× faster |
| Output reuse: sqrt | 512 × 3, float64 | 815.1 | 546.7 | 1.49× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 8,575.5 | 5,750.0 | 1.49× faster |
| flip | 1,024 elements | 359.8 | 240.4 | 1.50× faster |
| Array method: copy | 1,024 elements | 304.7 | 203.5 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 908.0 | 606.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 908.0 | 606.0 | 1.50× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 908.0 | 606.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 908.0 | 606.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 908.0 | 606.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 908.0 | 606.0 | 1.50× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,199.0 | 800.0 | 1.50× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,210.0 | 807.0 | 1.50× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,210.0 | 807.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,513.0 | 1,009.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,513.0 | 1,009.0 | 1.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,513.0 | 1,009.0 | 1.50× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,513.0 | 1,009.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 908.0 | 605.5 | 1.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,211.0 | 807.5 | 1.50× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,698.0 | 1,799.0 | 1.50× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,597.0 | 2,398.0 | 1.50× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,597.0 | 2,398.0 | 1.50× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,597.0 | 2,398.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 1,059.0 | 706.0 | 1.50× faster |
| in-place left shift | 3 elements | 894.0 | 596.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,211.0 | 807.0 | 1.50× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,211.0 | 807.0 | 1.50× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,211.0 | 807.0 | 1.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,211.0 | 807.0 | 1.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,211.0 | 807.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,211.0 | 807.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,211.0 | 807.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,211.0 | 807.0 | 1.50× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,211.0 | 807.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 908.0 | 605.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 908.0 | 605.0 | 1.50× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,513.0 | 1,008.0 | 1.50× faster |
| frombuffer.writable | 1,024 elements | 161.1 | 107.1 | 1.50× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,725.5 | 3,803.6 | 1.51× faster |
| Arguments: empty like shape | 8 × 3, float64 | 367.5 | 243.3 | 1.51× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,628.0 | 9,684.0 | 1.51× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,825.0 | 1,866.5 | 1.51× faster |
| sqrt out | 512 elements | 504.4 | 332.9 | 1.52× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,082.7 | 4,662.2 | 1.52× faster |
| add | 3 elements | 224.2 | 147.0 | 1.53× faster |
| sqrt out | 8 elements | 292.6 | 191.7 | 1.53× faster |
| integer floor divide | 1,024 elements, int64 | 1,138.6 | 745.9 | 1.53× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,311.0 | 857.5 | 1.53× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,312.0 | 858.0 | 1.53× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,311.0 | 857.0 | 1.53× faster |
| random.rand | 1,024 elements | 3,866.9 | 2,525.8 | 1.53× faster |
| sqrt | 1,024 elements | 516.5 | 337.0 | 1.53× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,321.0 | 1,513.0 | 1.53× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,889.0 | 1,882.9 | 1.53× faster |
| flip | 3 elements | 366.0 | 237.8 | 1.54× faster |
| operator.floordiv | 1,024 elements | 1,152.5 | 747.6 | 1.54× faster |
| fabs | 3 elements | 212.6 | 137.9 | 1.54× faster |
| Output reuse: degrees | 8 × 3, float64 | 338.0 | 218.7 | 1.55× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,699.0 | 1,099.0 | 1.55× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,699.0 | 1,099.0 | 1.55× faster |
| radians | 3 elements | 205.9 | 132.6 | 1.55× faster |
| integer less | 1,024 elements, int64 | 385.2 | 247.8 | 1.55× faster |
| in-place bitwise and | 1,024 elements | 1,390.0 | 894.0 | 1.55× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,412.0 | 908.0 | 1.56× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,412.0 | 908.0 | 1.56× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,412.0 | 908.0 | 1.56× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,412.0 | 908.0 | 1.56× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,412.5 | 908.0 | 1.56× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,412.5 | 908.0 | 1.56× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,825.0 | 1,816.0 | 1.56× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,412.5 | 908.0 | 1.56× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,412.5 | 908.0 | 1.56× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,412.5 | 908.0 | 1.56× faster |
| in-place bitwise or | 1,024 elements | 1,390.0 | 893.5 | 1.56× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,413.0 | 908.0 | 1.56× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,413.0 | 908.0 | 1.56× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,413.0 | 908.0 | 1.56× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,413.0 | 908.0 | 1.56× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,413.0 | 908.0 | 1.56× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,413.0 | 908.0 | 1.56× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,413.0 | 908.0 | 1.56× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,413.0 | 908.0 | 1.56× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,413.0 | 908.0 | 1.56× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,413.0 | 908.0 | 1.56× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,413.0 | 908.0 | 1.56× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,399.0 | 899.0 | 1.56× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,399.0 | 899.0 | 1.56× faster |
| less equal | 1,024 elements | 387.4 | 248.7 | 1.56× faster |
| integer equal | 1,024 elements, int64 | 384.2 | 246.5 | 1.56× faster |
| less | 1,024 elements | 385.8 | 247.5 | 1.56× faster |
| pow | 3 elements | 253.7 | 162.7 | 1.56× faster |
| rad2deg | 3 elements | 207.0 | 132.7 | 1.56× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,935.0 | 2,522.0 | 1.56× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,261.0 | 807.0 | 1.56× faster |
| isnan | 1,024 elements | 330.5 | 211.5 | 1.56× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,249.5 | 799.5 | 1.56× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,697.0 | 2,998.0 | 1.57× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,331.5 | 5,952.0 | 1.57× faster |
| Array method: astype | 1,024 elements | 436.8 | 278.4 | 1.57× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,099.0 | 700.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,110.0 | 707.0 | 1.57× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 12,586.3 | 8,015.8 | 1.57× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,099.5 | 700.0 | 1.57× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,099.0 | 699.5 | 1.57× faster |
| in-place bitwise xor | 3 elements | 1,092.0 | 695.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 699.9 | 1.57× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,298.0 | 2,098.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,110.0 | 706.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,110.0 | 706.0 | 1.57× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,110.0 | 706.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,110.0 | 706.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,110.0 | 706.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,110.0 | 706.0 | 1.57× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 1,110.0 | 706.0 | 1.57× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,110.0 | 706.0 | 1.57× faster |
| in-place mod | 3 elements | 1,093.0 | 695.0 | 1.57× faster |
| in-place bitwise and | 3 elements | 1,093.0 | 695.0 | 1.57× faster |
| in-place bitwise or | 3 elements | 1,093.0 | 695.0 | 1.57× faster |
| degrees | 3 elements | 208.5 | 132.5 | 1.57× faster |
| iterable | 3 elements | 117.4 | 74.6 | 1.57× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 8,575.0 | 5,448.0 | 1.57× faster |
| Array method: copy | 3 elements | 165.9 | 105.4 | 1.57× faster |
| floor divide | 1,024 elements | 4,438.3 | 2,819.4 | 1.57× faster |
| deg2rad | 3 elements | 214.9 | 136.5 | 1.57× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,560.0 | 7,969.5 | 1.58× faster |
| mod | 3 elements | 241.7 | 153.3 | 1.58× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,286.2 | 815.1 | 1.58× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,513.0 | 958.5 | 1.58× faster |
| remainder | 3 elements | 240.9 | 152.6 | 1.58× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,998.0 | 1,899.0 | 1.58× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,027.0 | 1,917.0 | 1.58× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 9,886.5 | 6,254.5 | 1.58× faster |
| integer less equal | 1,024 elements, int64 | 389.2 | 246.1 | 1.58× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,917.0 | 1,210.0 | 1.58× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 12,949.5 | 8,172.2 | 1.58× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,856.7 | 3,692.7 | 1.59× faster |
| iterable | 1,024 elements | 116.8 | 73.6 | 1.59× faster |
| power | 3 elements | 247.0 | 155.6 | 1.59× faster |
| integer greater equal | 1,024 elements, int64 | 389.4 | 245.3 | 1.59× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,446.5 | 2,798.0 | 1.59× faster |
| greater equal | 1,024 elements | 387.6 | 243.8 | 1.59× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 506.5 | 317.9 | 1.59× faster |
| integer divmod | 1,024 elements, int64 | 1,847.0 | 1,158.9 | 1.59× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,573.0 | 1,614.0 | 1.59× faster |
| operator.divmod | 1,024 elements | 1,866.2 | 1,170.4 | 1.59× faster |
| multiply | 1,024 elements | 433.5 | 271.8 | 1.59× faster |
| equal | 1,024 elements | 388.6 | 243.1 | 1.60× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,421.5 | 1,514.0 | 1.60× faster |
| count nonzero | 1,024 elements | 509.6 | 318.6 | 1.60× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,614.0 | 1,009.0 | 1.60× faster |
| greater | 1,024 elements | 388.8 | 243.0 | 1.60× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,047.5 | 1,899.0 | 1.60× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,077.5 | 1,917.0 | 1.61× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 447.4 | 278.3 | 1.61× faster |
| Arguments: bincount weights | 8 elements | 407.2 | 253.2 | 1.61× faster |
| Array method: flatten | 3 elements | 170.1 | 105.6 | 1.61× faster |
| sin out | 8 elements | 292.6 | 181.6 | 1.61× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,463.0 | 908.0 | 1.61× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,463.0 | 908.0 | 1.61× faster |
| Array protocol: unpickle | 3 int64 elements | 2,498.5 | 1,550.6 | 1.61× faster |
| integer operator.multiply | 1,024 elements, int64 | 613.7 | 380.6 | 1.61× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 417.1 | 258.5 | 1.61× faster |
| Output reuse: floor | 512 × 3, float64 | 417.5 | 258.4 | 1.62× faster |
| var | 3 elements | 4,769.9 | 2,943.7 | 1.62× faster |
| subtract | 3 elements | 234.2 | 144.5 | 1.62× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,311.0 | 807.5 | 1.62× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,311.0 | 807.5 | 1.62× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,299.0 | 800.0 | 1.62× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,299.0 | 800.0 | 1.62× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,312.0 | 808.0 | 1.62× faster |
| integer subtract | 1,024 elements, int64 | 458.7 | 282.4 | 1.62× faster |
| Arguments: empty like shape | 512 × 3, float64 | 387.4 | 238.5 | 1.62× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,311.0 | 807.0 | 1.62× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,311.0 | 807.0 | 1.62× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,311.0 | 807.0 | 1.62× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,311.0 | 807.0 | 1.62× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,311.0 | 807.0 | 1.62× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,311.0 | 807.0 | 1.62× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,311.0 | 807.0 | 1.62× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,311.0 | 807.0 | 1.62× faster |
| integer operator.greater equal | 1,024 elements, int64 | 403.1 | 248.1 | 1.62× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,311.5 | 807.0 | 1.63× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,311.5 | 807.0 | 1.63× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,311.9 | 807.0 | 1.63× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,312.0 | 807.0 | 1.63× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,312.0 | 807.0 | 1.63× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,312.0 | 807.0 | 1.63× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,312.0 | 807.0 | 1.63× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,312.0 | 807.0 | 1.63× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,299.0 | 799.0 | 1.63× faster |
| multiply | 3 elements | 234.7 | 144.0 | 1.63× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,231.6 | 755.4 | 1.63× faster |
| var | 1,024 elements | 5,556.4 | 3,407.4 | 1.63× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,036.0 | 2,472.0 | 1.63× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,698.0 | 1,648.5 | 1.64× faster |
| Output reuse: divmod | 8 × 3, float64 | 830.0 | 507.0 | 1.64× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,976.0 | 1,816.0 | 1.64× faster |
| integer operator.greater | 1,024 elements, int64 | 403.1 | 245.6 | 1.64× faster |
| integer operator.equal | 1,024 elements, int64 | 400.3 | 243.8 | 1.64× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,160.0 | 706.0 | 1.64× faster |
| logical xor | 1,024 elements | 825.9 | 502.6 | 1.64× faster |
| integer operator.less | 1,024 elements, int64 | 398.0 | 242.1 | 1.64× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,412.0 | 857.5 | 1.65× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,399.0 | 849.5 | 1.65× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,825.0 | 1,715.0 | 1.65× faster |
| in-place bitwise xor | 1,024 elements | 1,391.0 | 844.0 | 1.65× faster |
| Arguments: fromiter count | 8 Python integers | 605.9 | 367.5 | 1.65× faster |
| take | 1,024 elements | 1,393.9 | 844.7 | 1.65× faster |
| fmin | 1,024 elements | 465.3 | 281.0 | 1.66× faster |
| integer multiply | 1,024 elements, int64 | 597.9 | 360.9 | 1.66× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,207.0 | 7,364.0 | 1.66× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,147.5 | 1,898.5 | 1.66× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,858.2 | 4,135.4 | 1.66× faster |
| fmax | 3 elements | 255.3 | 153.9 | 1.66× faster |
| isfinite | 1,024 elements | 353.6 | 213.1 | 1.66× faster |
| Output reuse: concatenate | 8 × 3, float64 | 511.9 | 308.2 | 1.66× faster |
| arctan | 1,024 elements | 3,458.9 | 2,081.0 | 1.66× faster |
| pow | 1,024 elements | 6,250.4 | 3,754.8 | 1.66× faster |
| in-place right shift | 3 elements | 993.0 | 596.0 | 1.67× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,513.0 | 908.0 | 1.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,513.0 | 908.0 | 1.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,513.0 | 908.0 | 1.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,513.0 | 908.0 | 1.67× faster |
| Arguments: astype dtype | 8 × 3, float64 | 248.3 | 149.0 | 1.67× faster |
| Output reuse: arcsin | 8 × 3, float64 | 348.0 | 208.8 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,513.5 | 908.0 | 1.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,522.0 | 1,513.0 | 1.67× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 447.4 | 268.4 | 1.67× faster |
| Arguments: transpose axes | 8 × 3, float64 | 447.0 | 268.1 | 1.67× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,499.0 | 899.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 1,009.0 | 605.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 1,009.0 | 605.0 | 1.67× faster |
| integer operator.subtract | 1,024 elements, int64 | 478.7 | 287.0 | 1.67× faster |
| Array method: flatten | 1,024 elements | 319.9 | 191.1 | 1.67× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,165.2 | 1,292.3 | 1.68× faster |
| Arguments: bincount weights | 512 elements | 983.3 | 586.5 | 1.68× faster |
| bitwise and | 1,024 elements | 455.0 | 271.3 | 1.68× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,893.0 | 5,896.0 | 1.68× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,643.0 | 5,745.5 | 1.68× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,733.0 | 2,220.0 | 1.68× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 805.2 | 477.1 | 1.69× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,724.0 | 1,614.0 | 1.69× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,724.0 | 1,614.0 | 1.69× faster |
| Output reuse: minimum | 512 × 3, float64 | 755.5 | 447.3 | 1.69× faster |
| integer not equal | 1,024 elements, int64 | 412.9 | 244.0 | 1.69× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,967.3 | 1,160.3 | 1.70× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 472.2 | 278.4 | 1.70× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 466.8 | 275.0 | 1.70× faster |
| concatenate | 1,024 elements | 661.4 | 389.6 | 1.70× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,715.0 | 1,009.0 | 1.70× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 12,005.0 | 7,062.0 | 1.70× faster |
| Output reuse: log2 | 8 × 3, float64 | 338.0 | 198.8 | 1.70× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,572.5 | 1,513.0 | 1.70× faster |
| 2D vector addition | pre-existing rows | 260.0 | 152.9 | 1.70× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 625.7 | 367.8 | 1.70× faster |
| not equal | 1,024 elements | 434.3 | 255.2 | 1.70× faster |
| 3D vector addition | pre-existing rows | 259.8 | 152.5 | 1.70× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,210.0 | 707.0 | 1.71× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,210.0 | 707.0 | 1.71× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,199.0 | 700.0 | 1.71× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,210.0 | 706.0 | 1.71× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,210.0 | 706.0 | 1.71× faster |
| Output reuse: log1p | 8 × 3, float64 | 357.9 | 208.8 | 1.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,211.0 | 706.5 | 1.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,211.0 | 706.5 | 1.71× faster |
| round.decimals | 1,024 elements | 2,142.3 | 1,249.2 | 1.71× faster |
| in-place left shift | 1,024 elements | 1,192.0 | 695.0 | 1.72× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,211.0 | 706.0 | 1.72× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,211.0 | 706.0 | 1.72× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,211.0 | 706.0 | 1.72× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,211.0 | 706.0 | 1.72× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,211.0 | 706.0 | 1.72× faster |
| power | 1,024 elements | 6,567.1 | 3,827.9 | 1.72× faster |
| operator.xor | 1,024 elements | 476.8 | 277.9 | 1.72× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,280.3 | 4,234.7 | 1.72× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 427.4 | 248.5 | 1.72× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 470.1 | 273.0 | 1.72× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 18,260.0 | 10,593.0 | 1.72× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,522.0 | 1,463.0 | 1.72× faster |
| Output reuse: divide | 512 × 3, float64 | 651.2 | 377.7 | 1.72× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 218.5 | 126.7 | 1.72× faster |
| Output reuse: radians | 8 × 3, float64 | 342.9 | 198.8 | 1.72× faster |
| Output reuse: logical not | 8 × 3, float64 | 283.3 | 164.0 | 1.73× faster |
| integer minimum | 1,024 elements, int64 | 424.1 | 245.4 | 1.73× faster |
| around.decimals | 1,024 elements | 2,122.7 | 1,226.1 | 1.73× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,311.0 | 757.0 | 1.73× faster |
| 2D vector component-wise multiplication | pre-existing rows | 260.7 | 150.5 | 1.73× faster |
| floor divide | 3 elements | 241.3 | 139.3 | 1.73× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,598.0 | 1,499.0 | 1.73× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,599.0 | 1,499.0 | 1.73× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,533.0 | 5,498.0 | 1.73× faster |
| bitwise xor | 1,024 elements | 472.5 | 272.4 | 1.73× faster |
| bitwise or | 1,024 elements | 470.2 | 271.0 | 1.74× faster |
| integer operator.less equal | 1,024 elements, int64 | 414.8 | 238.9 | 1.74× faster |
| Output reuse: isfinite | 512 × 3, float64 | 467.2 | 268.4 | 1.74× faster |
| Array method: all | 1,024 elements | 748.9 | 429.7 | 1.74× faster |
| integer maximum | 1,024 elements, int64 | 427.2 | 244.8 | 1.75× faster |
| 2D vector subtraction | pre-existing rows | 261.8 | 150.0 | 1.75× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,412.0 | 808.0 | 1.75× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,412.0 | 807.5 | 1.75× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,399.0 | 800.0 | 1.75× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,399.0 | 800.0 | 1.75× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,413.0 | 808.0 | 1.75× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,413.0 | 808.0 | 1.75× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,098.0 | 1,199.5 | 1.75× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,412.0 | 807.0 | 1.75× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,412.0 | 807.0 | 1.75× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,412.0 | 807.0 | 1.75× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,412.0 | 807.0 | 1.75× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,412.0 | 807.0 | 1.75× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,412.0 | 807.0 | 1.75× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,412.0 | 807.0 | 1.75× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,412.0 | 807.0 | 1.75× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,412.0 | 807.0 | 1.75× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,412.0 | 807.0 | 1.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,412.0 | 807.0 | 1.75× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,412.0 | 807.0 | 1.75× faster |
| Output reuse: expm1 | 8 × 3, float64 | 347.9 | 198.8 | 1.75× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 8,828.0 | 5,044.0 | 1.75× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,828.0 | 5,044.0 | 1.75× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,412.5 | 807.0 | 1.75× faster |
| Output reuse: ceil | 8 × 3, float64 | 278.3 | 159.0 | 1.75× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,099.0 | 1,199.0 | 1.75× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,413.0 | 807.0 | 1.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,413.0 | 807.0 | 1.75× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,413.0 | 807.0 | 1.75× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,413.0 | 807.0 | 1.75× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,413.0 | 807.0 | 1.75× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,413.0 | 807.0 | 1.75× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,990.2 | 2,843.0 | 1.76× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,483.0 | 5,397.0 | 1.76× faster |
| signbit | 1,024 elements | 344.9 | 196.1 | 1.76× faster |
| fmin.different | 1,024 elements | 434.4 | 246.5 | 1.76× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,499.0 | 849.5 | 1.76× faster |
| 3D vector subtraction | pre-existing rows | 263.2 | 149.0 | 1.77× faster |
| bincount | 3 elements | 257.4 | 145.7 | 1.77× faster |
| Output reuse: equal | 512 × 3, float64 | 526.9 | 298.2 | 1.77× faster |
| Output reuse: greater | 512 × 3, float64 | 526.9 | 298.2 | 1.77× faster |
| copysign | 3 elements | 265.6 | 150.3 | 1.77× faster |
| integer add | 1,024 elements, int64 | 461.8 | 261.3 | 1.77× faster |
| arcsinh | 3 elements | 262.0 | 148.2 | 1.77× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,246.0 | 8,623.6 | 1.77× faster |
| integer operator.not equal | 1,024 elements, int64 | 434.8 | 245.9 | 1.77× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,321.0 | 1,311.0 | 1.77× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 387.4 | 218.5 | 1.77× faster |
| Output reuse: isinf | 512 × 3, float64 | 467.2 | 263.5 | 1.77× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,614.0 | 909.0 | 1.78× faster |
| Output reuse: add | 512 × 3, float64 | 671.0 | 377.7 | 1.78× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,421.0 | 1,362.0 | 1.78× faster |
| Output reuse: negative | 512 × 3, float64 | 477.2 | 268.4 | 1.78× faster |
| Output reuse: isnan | 512 × 3, float64 | 477.2 | 268.4 | 1.78× faster |
| float64 | scalar 1,024 | 128.2 | 72.1 | 1.78× faster |
| expm1 | 3 elements | 226.0 | 127.1 | 1.78× faster |
| subtract | 1,024 elements | 416.8 | 233.7 | 1.78× faster |
| arcsin | 1,024 elements | 4,123.9 | 2,311.6 | 1.78× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,522.0 | 1,413.0 | 1.78× faster |
| Output reuse: vecdot | 8 × 3, float64 | 497.1 | 278.3 | 1.79× faster |
| Array method: min | 1,024 elements | 436.1 | 243.4 | 1.79× faster |
| trunc | 3 elements | 247.1 | 137.9 | 1.79× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 605.8 | 337.7 | 1.79× faster |
| 3D vector component-wise multiplication | pre-existing rows | 269.8 | 150.3 | 1.80× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,361.5 | 757.0 | 1.80× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,816.0 | 1,009.0 | 1.80× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,698.0 | 1,499.0 | 1.80× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,698.0 | 1,499.0 | 1.80× faster |
| Output reuse: signbit | 8 × 3, float64 | 268.4 | 149.1 | 1.80× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,724.0 | 1,513.0 | 1.80× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,724.0 | 1,513.0 | 1.80× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,223.5 | 2,345.8 | 1.80× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,699.0 | 1,499.0 | 1.80× faster |
| true divide | 3 elements | 228.4 | 126.8 | 1.80× faster |
| frombuffer.writable | 3 elements | 189.4 | 105.0 | 1.80× faster |
| divide | 3 elements | 226.3 | 125.3 | 1.81× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,825.0 | 1,564.0 | 1.81× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,371.0 | 1,312.0 | 1.81× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,575.0 | 4,741.0 | 1.81× faster |
| Output reuse: subtract | 512 × 3, float64 | 666.0 | 367.8 | 1.81× faster |
| Output reuse: multiply | 512 × 3, float64 | 666.0 | 367.8 | 1.81× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,463.0 | 807.0 | 1.81× faster |
| Output reuse: abs | 512 × 3, float64 | 487.1 | 268.4 | 1.81× faster |
| Arguments: take clip | 512 × 3, float64 | 1,877.2 | 1,033.0 | 1.82× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,998.0 | 1,648.5 | 1.82× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,293.0 | 5,096.5 | 1.82× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,098.5 | 1,149.5 | 1.83× faster |
| integer add | 3 elements, int64 | 235.4 | 128.9 | 1.83× faster |
| sinh | 3 elements | 255.8 | 140.0 | 1.83× faster |
| Output reuse: less equal | 512 × 3, float64 | 526.9 | 288.3 | 1.83× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 8,575.0 | 4,691.0 | 1.83× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 11,904.0 | 6,507.0 | 1.83× faster |
| Output reuse: round | 512 × 3, float64 | 974.2 | 531.8 | 1.83× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,495.0 | 2,998.0 | 1.83× faster |
| Output reuse: signbit | 512 × 3, float64 | 437.4 | 238.6 | 1.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,198.0 | 1,199.0 | 1.83× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,774.0 | 1,513.0 | 1.83× faster |
| fmin | 3 elements | 277.9 | 151.3 | 1.84× faster |
| indices | 32 × 32 | 2,336.8 | 1,271.4 | 1.84× faster |
| frombuffer | 3 elements | 194.1 | 105.5 | 1.84× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,498.0 | 1,899.0 | 1.84× faster |
| Output reuse: tan | 8 × 3, float64 | 348.0 | 188.9 | 1.84× faster |
| ndim | 1,024 elements | 165.2 | 89.6 | 1.84× faster |
| Output reuse: ceil | 512 × 3, float64 | 477.1 | 258.5 | 1.85× faster |
| ndim | 3 elements | 166.3 | 90.1 | 1.85× faster |
| Output reuse: arctan | 512 × 3, float64 | 4,960.4 | 2,684.0 | 1.85× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 422.2 | 228.4 | 1.85× faster |
| rint | 1,024 elements | 395.8 | 214.1 | 1.85× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,849.0 | 999.0 | 1.85× faster |
| integer negative | 1,024 elements, int64 | 349.1 | 188.3 | 1.85× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,311.0 | 707.0 | 1.85× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,312.0 | 707.0 | 1.86× faster |
| Output reuse: arctan | 8 × 3, float64 | 387.7 | 208.8 | 1.86× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,311.0 | 706.0 | 1.86× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 903.8 | 486.7 | 1.86× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,312.0 | 706.5 | 1.86× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 387.4 | 208.6 | 1.86× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,598.5 | 1,399.0 | 1.86× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,311.5 | 706.0 | 1.86× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,312.0 | 706.0 | 1.86× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,299.0 | 699.0 | 1.86× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,412.0 | 757.0 | 1.87× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,442.5 | 5,596.0 | 1.87× faster |
| Output reuse: rint | 8 × 3, float64 | 278.3 | 149.1 | 1.87× faster |
| Output reuse: invert | 8 × 3, int64 | 278.3 | 149.1 | 1.87× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,798.0 | 1,499.0 | 1.87× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,825.0 | 1,513.0 | 1.87× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,825.0 | 1,513.0 | 1.87× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,825.0 | 1,513.0 | 1.87× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 427.1 | 228.4 | 1.87× faster |
| fmax | 1,024 elements | 466.9 | 249.6 | 1.87× faster |
| arcsinh | 1,024 elements | 6,655.3 | 3,556.2 | 1.87× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,682.5 | 1,967.5 | 1.87× faster |
| integer divmod | 3 elements, int64 | 529.0 | 282.5 | 1.87× faster |
| trunc | 1,024 elements | 406.1 | 216.7 | 1.87× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 8,994.0 | 4,797.0 | 1.87× faster |
| Output reuse: fmin | 512 × 3, float64 | 745.6 | 397.6 | 1.88× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,514.0 | 807.0 | 1.88× faster |
| log10 | 3 elements | 250.2 | 133.3 | 1.88× faster |
| diagonal | 1 × 3 | 496.7 | 264.6 | 1.88× faster |
| Output reuse: floor divide | 8 × 3, float64 | 467.2 | 248.5 | 1.88× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,198.0 | 1,699.0 | 1.88× faster |
| logical and | 1,024 elements | 724.5 | 384.7 | 1.88× faster |
| operator.divmod | 3 elements | 557.9 | 295.8 | 1.89× faster |
| atleast 2d | 1,024 elements | 385.5 | 204.3 | 1.89× faster |
| Output reuse: sign | 512 × 3, float64 | 845.0 | 447.4 | 1.89× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,698.0 | 899.0 | 1.89× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,715.0 | 908.0 | 1.89× faster |
| integer multiply | 3 elements, int64 | 234.5 | 124.1 | 1.89× faster |
| arctan2 | 3 elements | 251.7 | 133.1 | 1.89× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 883.9 | 467.2 | 1.89× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 884.0 | 467.2 | 1.89× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,674.0 | 1,413.0 | 1.89× faster |
| integer pow | 1,024 elements, int64 | 1,327.0 | 701.2 | 1.89× faster |
| Arguments: reshape copy | 512 × 3, float64 | 903.8 | 477.2 | 1.89× faster |
| Output reuse: arccos | 8 × 3, float64 | 357.9 | 188.9 | 1.89× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 357.9 | 188.9 | 1.89× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,485.0 | 8,171.5 | 1.90× faster |
| Array method: astype | 3 elements | 215.1 | 113.5 | 1.90× faster |
| frombuffer | 1,024 elements | 199.2 | 105.0 | 1.90× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,391.0 | 5,996.0 | 1.90× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,500.0 | 6,053.0 | 1.90× faster |
| random.uniform | 1,024 elements | 4,866.6 | 2,560.3 | 1.90× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,899.0 | 999.0 | 1.90× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,899.0 | 999.0 | 1.90× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,899.0 | 999.0 | 1.90× faster |
| integer power | 1,024 elements, int64 | 1,329.9 | 699.4 | 1.90× faster |
| integer operator.power | 1,024 elements, int64 | 1,307.5 | 687.4 | 1.90× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,047.5 | 1,599.0 | 1.91× faster |
| empty like | 3 elements | 182.7 | 95.7 | 1.91× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,099.0 | 1,099.0 | 1.91× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,099.0 | 1,099.0 | 1.91× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,762.0 | 6,658.0 | 1.92× faster |
| hypot | 3 elements | 235.2 | 122.5 | 1.92× faster |
| Array method: max | 1,024 elements | 442.1 | 230.1 | 1.92× faster |
| Output reuse: rint | 512 × 3, float64 | 497.0 | 258.5 | 1.92× faster |
| Output reuse: trunc | 512 × 3, float64 | 497.1 | 258.5 | 1.92× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,498.0 | 1,299.0 | 1.92× faster |
| where(condition): 1d | 512 elements | 1,009.0 | 524.6 | 1.92× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,522.0 | 1,311.0 | 1.92× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,522.0 | 1,311.0 | 1.92× faster |
| where(condition): 2d | 8 × 2 | 524.6 | 272.4 | 1.93× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,724.0 | 1,413.0 | 1.93× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,724.0 | 1,413.0 | 1.93× faster |
| Output reuse: remainder | 8 × 3, float64 | 536.8 | 278.3 | 1.93× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,362.0 | 706.0 | 1.93× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,724.0 | 1,412.0 | 1.93× faster |
| in-place right shift | 1,024 elements | 1,341.0 | 695.0 | 1.93× faster |
| logical or | 3 elements | 237.4 | 123.0 | 1.93× faster |
| log | 3 elements | 235.7 | 122.0 | 1.93× faster |
| Output reuse: maximum | 512 × 3, float64 | 864.8 | 447.4 | 1.93× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 9,801.5 | 5,069.7 | 1.93× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 3,027.0 | 1,564.0 | 1.94× faster |
| Output reuse: log | 8 × 3, float64 | 367.8 | 188.9 | 1.95× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,492.0 | 5,896.0 | 1.95× faster |
| fromiter | 3 elements | 382.2 | 195.7 | 1.95× faster |
| integer operator.multiply | 3 elements, int64 | 257.8 | 131.9 | 1.95× faster |
| 3D vector component-wise division | pre-existing rows | 256.2 | 130.9 | 1.96× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,348.5 | 1,199.0 | 1.96× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,993.0 | 5,097.0 | 1.96× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,748.0 | 1,399.0 | 1.96× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,948.0 | 1,499.0 | 1.97× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,178.0 | 1,614.0 | 1.97× faster |
| integer operator.add | 1,024 elements, int64 | 484.2 | 245.8 | 1.97× faster |
| rint | 3 elements | 245.5 | 124.6 | 1.97× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 7,094.0 | 3,597.0 | 1.97× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,284.4 | 1,158.1 | 1.97× faster |
| log1p | 3 elements | 251.7 | 127.6 | 1.97× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,382.0 | 4,741.0 | 1.98× faster |
| signbit | 3 elements | 241.9 | 122.0 | 1.98× faster |
| negative | 1,024 elements | 361.9 | 182.5 | 1.98× faster |
| right shift | 3 elements | 235.5 | 118.7 | 1.98× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,420.3 | 715.7 | 1.98× faster |
| minimum | 3 elements | 236.5 | 119.1 | 1.99× faster |
| abs | 1,024 elements | 371.5 | 186.8 | 1.99× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 325.0 | 163.3 | 1.99× faster |
| exp | 1,024 elements | 3,253.0 | 1,634.2 | 1.99× faster |
| integer pow | 3 elements, int64 | 234.0 | 117.4 | 1.99× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 17,099.5 | 8,575.0 | 1.99× faster |
| logical or | 1,024 elements | 717.5 | 359.8 | 1.99× faster |
| maximum | 3 elements | 234.9 | 117.6 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,211.0 | 606.0 | 2.00× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,399.0 | 700.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,412.0 | 706.5 | 2.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,799.0 | 900.0 | 2.00× faster |
| exp | 3 elements | 242.9 | 121.5 | 2.00× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,228.0 | 1,614.5 | 2.00× faster |
| Output reuse: invert | 512 × 3, int64 | 516.9 | 258.5 | 2.00× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,623.5 | 1,312.0 | 2.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,998.0 | 999.0 | 2.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,899.0 | 949.5 | 2.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,598.0 | 1,299.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,398.0 | 1,199.0 | 2.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,498.0 | 1,249.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,998.0 | 1,499.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,998.0 | 1,499.0 | 2.00× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,598.0 | 1,299.0 | 2.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,127.0 | 1,563.5 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,412.0 | 706.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,026.0 | 1,513.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,412.0 | 706.0 | 2.00× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,614.0 | 807.0 | 2.00× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,018.0 | 1,009.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,825.0 | 1,412.5 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,211.0 | 605.5 | 2.00× faster |
| Output reuse: exp | 8 × 3, float64 | 397.6 | 198.8 | 2.00× faster |
| diagonal | 32 × 32 | 526.0 | 263.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,197.0 | 2,098.0 | 2.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,998.5 | 999.0 | 2.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,816.5 | 908.0 | 2.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,614.5 | 807.0 | 2.00× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,825.0 | 1,412.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,623.0 | 1,311.0 | 2.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,623.0 | 1,311.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,311.5 | 655.5 | 2.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,999.0 | 999.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,615.0 | 807.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,413.0 | 706.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,211.0 | 605.0 | 2.00× faster |
| Array protocol: pickle | 3 int64 elements | 3,800.2 | 1,895.4 | 2.00× faster |
| logical and | 3 elements | 236.6 | 117.8 | 2.01× faster |
| left shift | 3 elements | 236.4 | 117.7 | 2.01× faster |
| absolute | 1,024 elements | 376.2 | 187.3 | 2.01× faster |
| arcsin | 3 elements | 254.3 | 126.6 | 2.01× faster |
| 2D vector component-wise division | pre-existing rows | 257.0 | 127.9 | 2.01× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 10,342.5 | 5,146.0 | 2.01× faster |
| integer power | 3 elements, int64 | 235.6 | 117.2 | 2.01× faster |
| integer less | 3 elements, int64 | 236.5 | 117.5 | 2.01× faster |
| integer subtract | 3 elements, int64 | 244.1 | 121.2 | 2.01× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,341.8 | 665.9 | 2.02× faster |
| concatenate | 3 elements | 393.2 | 195.1 | 2.02× faster |
| log2 | 3 elements | 246.0 | 122.0 | 2.02× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,392.5 | 5,646.0 | 2.02× faster |
| logical xor | 3 elements | 239.7 | 118.6 | 2.02× faster |
| integer floor divide | 3 elements, int64 | 235.3 | 116.4 | 2.02× faster |
| bitwise or | 3 elements | 232.1 | 114.8 | 2.02× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,494.0 | 4,197.0 | 2.02× faster |
| integer divide | 1,024 elements, int64 | 1,155.4 | 569.6 | 2.03× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,943.0 | 4,897.0 | 2.03× faster |
| unique: return counts | 512 elements | 6,638.6 | 3,268.9 | 2.03× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,509.5 | 6,154.0 | 2.03× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,047.5 | 1,499.0 | 2.03× faster |
| fmin.different | 3 elements | 246.0 | 121.0 | 2.03× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,498.3 | 736.6 | 2.03× faster |
| integer operator.add | 3 elements, int64 | 259.3 | 127.4 | 2.04× faster |
| left shift | 1,024 elements | 469.1 | 230.2 | 2.04× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,648.0 | 1,299.0 | 2.04× faster |
| integer equal | 3 elements, int64 | 236.1 | 115.5 | 2.04× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 13,922.0 | 6,810.0 | 2.04× faster |
| integer less equal | 3 elements, int64 | 237.7 | 116.2 | 2.05× faster |
| isinf | 3 elements | 247.6 | 121.0 | 2.05× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,794.0 | 4,297.0 | 2.05× faster |
| square | 3 elements | 245.5 | 119.9 | 2.05× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,193.1 | 3,022.0 | 2.05× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,048.5 | 999.0 | 2.05× faster |
| arctan | 3 elements | 246.0 | 119.9 | 2.05× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,967.0 | 958.5 | 2.05× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,897.0 | 1,898.0 | 2.05× faster |
| bitwise xor | 3 elements | 234.3 | 114.1 | 2.05× faster |
| logical not | 3 elements | 208.5 | 101.4 | 2.06× faster |
| logical not | 1,024 elements | 643.8 | 313.0 | 2.06× faster |
| Output reuse: clip | 512 × 3, float64 | 1,759.5 | 854.9 | 2.06× faster |
| ceil | 1,024 elements | 368.3 | 178.7 | 2.06× faster |
| integer greater equal | 3 elements, int64 | 234.8 | 113.9 | 2.06× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,297.0 | 1,599.0 | 2.06× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,330.0 | 1,615.0 | 2.06× faster |
| Output reuse: abs | 8 × 3, float64 | 328.0 | 159.0 | 2.06× faster |
| Output reuse: sign | 8 × 3, float64 | 328.0 | 159.0 | 2.06× faster |
| integer true divide | 1,024 elements, int64 | 1,169.0 | 566.6 | 2.06× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,665.0 | 807.0 | 2.06× faster |
| Output reuse: square | 8 × 3, float64 | 328.1 | 159.0 | 2.06× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,097.0 | 1,499.0 | 2.07× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 3,127.0 | 1,513.5 | 2.07× faster |
| Arguments: tobytes order | 8 × 3, float64 | 307.9 | 149.0 | 2.07× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,098.0 | 1,499.0 | 2.07× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 616.3 | 298.2 | 2.07× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,127.0 | 1,513.0 | 2.07× faster |
| Output reuse: less | 512 × 3, float64 | 616.4 | 298.2 | 2.07× faster |
| isfinite | 3 elements | 250.2 | 121.0 | 2.07× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,027.0 | 1,463.0 | 2.07× faster |
| integer operator.negative | 1,024 elements, int64 | 379.9 | 183.6 | 2.07× faster |
| isscalar | 1,024 elements | 533.8 | 257.9 | 2.07× faster |
| integer operator.subtract | 3 elements, int64 | 261.0 | 126.0 | 2.07× faster |
| floor | 1,024 elements | 359.5 | 173.5 | 2.07× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,926.0 | 1,412.0 | 2.07× faster |
| sign | 1,024 elements | 671.9 | 324.0 | 2.07× faster |
| integer greater | 3 elements, int64 | 238.3 | 114.9 | 2.07× faster |
| integer mod | 3 elements, int64 | 238.6 | 115.0 | 2.07× faster |
| integer remainder | 3 elements, int64 | 238.4 | 114.9 | 2.07× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,724.0 | 1,312.0 | 2.08× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,724.0 | 1,312.0 | 2.08× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,697.5 | 1,299.0 | 2.08× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,698.0 | 1,299.0 | 2.08× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,724.0 | 1,311.0 | 2.08× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,599.0 | 1,249.5 | 2.08× faster |
| log1p | 1,024 elements | 4,948.0 | 2,376.5 | 2.08× faster |
| column stack | 1,024 elements | 1,666.7 | 798.3 | 2.09× faster |
| isnan | 3 elements | 215.7 | 102.9 | 2.10× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,594.0 | 4,097.0 | 2.10× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 9,643.5 | 4,597.0 | 2.10× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 9,735.0 | 4,640.0 | 2.10× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,692.5 | 5,096.0 | 2.10× faster |
| arccos | 3 elements | 219.4 | 104.5 | 2.10× faster |
| size | 1,024 elements | 204.3 | 97.3 | 2.10× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,394.0 | 3,997.0 | 2.10× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,098.0 | 999.0 | 2.10× faster |
| Output reuse: greater equal | 512 × 3, float64 | 626.3 | 298.2 | 2.10× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,099.0 | 999.0 | 2.10× faster |
| tan | 3 elements | 212.7 | 101.2 | 2.10× faster |
| sin | 3 elements | 212.3 | 100.9 | 2.10× faster |
| Output reuse: fmin | 8 × 3, float64 | 397.7 | 188.9 | 2.11× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 397.3 | 188.7 | 2.11× faster |
| not equal | 3 elements | 234.9 | 111.5 | 2.11× faster |
| cos | 3 elements | 219.2 | 104.0 | 2.11× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,899.0 | 900.0 | 2.11× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,898.0 | 899.5 | 2.11× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,177.2 | 557.7 | 2.11× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,833.5 | 1,816.0 | 2.11× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,899.0 | 899.5 | 2.11× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,917.0 | 908.0 | 2.11× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,898.0 | 899.0 | 2.11× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,898.5 | 899.0 | 2.11× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,899.0 | 899.0 | 2.11× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,899.0 | 899.0 | 2.11× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,774.0 | 1,311.0 | 2.12× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 10,592.0 | 4,996.0 | 2.12× faster |
| integer operator.power | 3 elements, int64 | 248.5 | 117.2 | 2.12× faster |
| less | 3 elements | 237.8 | 112.0 | 2.12× faster |
| equal | 3 elements | 237.3 | 111.7 | 2.12× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,548.5 | 1,199.0 | 2.13× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,548.5 | 1,199.0 | 2.13× faster |
| operator.floordiv | 3 elements | 250.2 | 117.7 | 2.13× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,431.0 | 1,614.0 | 2.13× faster |
| less equal | 3 elements | 239.1 | 112.4 | 2.13× faster |
| copy | 3 elements | 305.7 | 143.6 | 2.13× faster |
| Output reuse: sqrt | 8 × 3, float64 | 318.1 | 149.2 | 2.13× faster |
| Output reuse: trunc | 8 × 3, float64 | 318.1 | 149.2 | 2.13× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,614.0 | 757.0 | 2.13× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,197.0 | 1,499.0 | 2.13× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,198.0 | 1,499.0 | 2.13× faster |
| Output reuse: negative | 8 × 3, float64 | 318.1 | 149.1 | 2.13× faster |
| Output reuse: positive | 8 × 3, float64 | 318.1 | 149.1 | 2.13× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,228.0 | 1,513.0 | 2.13× faster |
| Output reuse: sinh | 8 × 3, float64 | 467.2 | 218.7 | 2.14× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,393.0 | 4,396.9 | 2.14× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,195.0 | 2,897.5 | 2.14× faster |
| expm1 | 1,024 elements | 3,779.6 | 1,767.6 | 2.14× faster |
| tan | 1,024 elements | 4,213.5 | 1,970.5 | 2.14× faster |
| isscalar | 3 elements | 543.0 | 253.8 | 2.14× faster |
| right shift | 1,024 elements | 536.1 | 250.5 | 2.14× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,026.0 | 1,413.0 | 2.14× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,991.0 | 5,596.0 | 2.14× faster |
| greater | 3 elements | 237.2 | 110.6 | 2.14× faster |
| empty like | 1,024 elements | 205.4 | 95.7 | 2.15× faster |
| integer positive | 3 elements, int64 | 209.2 | 97.4 | 2.15× faster |
| integer not equal | 3 elements, int64 | 242.8 | 112.8 | 2.15× faster |
| greater equal | 3 elements | 239.6 | 111.3 | 2.15× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,825.0 | 1,312.0 | 2.15× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,825.0 | 1,311.0 | 2.15× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,825.0 | 1,311.0 | 2.15× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,261.0 | 585.1 | 2.16× faster |
| Output reuse: cos | 8 × 3, float64 | 407.5 | 188.9 | 2.16× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 407.2 | 188.7 | 2.16× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,415.4 | 655.6 | 2.16× faster |
| operator.right shift | 3 elements | 261.3 | 120.9 | 2.16× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,623.0 | 1,211.0 | 2.17× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,897.0 | 1,799.0 | 2.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,948.5 | 899.5 | 2.17× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,598.0 | 1,199.0 | 2.17× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,598.0 | 1,199.0 | 2.17× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,598.0 | 1,199.0 | 2.17× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,279.0 | 1,513.0 | 2.17× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,598.5 | 1,199.0 | 2.17× faster |
| Output reuse: tan | 512 × 3, float64 | 5,795.4 | 2,674.1 | 2.17× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,599.0 | 1,199.0 | 2.17× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,623.0 | 1,210.0 | 2.17× faster |
| integer negative | 3 elements, int64 | 211.5 | 97.4 | 2.17× faster |
| Output reuse: log10 | 8 × 3, float64 | 432.4 | 198.8 | 2.18× faster |
| bitwise and | 3 elements | 221.0 | 101.5 | 2.18× faster |
| positive | 3 elements | 208.3 | 95.5 | 2.18× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 12,106.0 | 5,548.0 | 2.18× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,398.5 | 1,099.0 | 2.18× faster |
| operator.right shift | 1,024 elements | 551.6 | 252.7 | 2.18× faster |
| integer minimum | 3 elements, int64 | 237.2 | 108.6 | 2.18× faster |
| bitwise not | 3 elements | 211.7 | 96.9 | 2.18× faster |
| integer maximum | 3 elements, int64 | 236.8 | 108.1 | 2.19× faster |
| sign | 3 elements | 210.3 | 96.0 | 2.19× faster |
| bitwise invert | 3 elements | 211.9 | 96.7 | 2.19× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,293.0 | 4,696.0 | 2.19× faster |
| invert | 3 elements | 206.1 | 94.0 | 2.19× faster |
| shape | 1,024 elements | 161.6 | 73.6 | 2.20× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 21,488.0 | 9,786.0 | 2.20× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,064.3 | 484.2 | 2.20× faster |
| integer operator.less | 3 elements, int64 | 254.9 | 115.9 | 2.20× faster |
| Output reuse: isfinite | 8 × 3, float64 | 328.0 | 149.1 | 2.20× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,496.0 | 2,498.0 | 2.20× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,198.0 | 999.0 | 2.20× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,198.0 | 999.0 | 2.20× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,198.0 | 999.0 | 2.20× faster |
| Output reuse: fmax | 512 × 3, float64 | 874.8 | 397.6 | 2.20× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,329.0 | 1,513.0 | 2.20× faster |
| Output reuse: isinf | 8 × 3, float64 | 328.1 | 149.1 | 2.20× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,199.0 | 999.0 | 2.20× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,199.0 | 999.0 | 2.20× faster |
| operator.left shift | 3 elements | 263.1 | 119.3 | 2.21× faster |
| operator.xor | 3 elements | 259.6 | 117.6 | 2.21× faster |
| integer operator.bitwise or | 3 elements, int64 | 259.4 | 117.5 | 2.21× faster |
| integer operator.not equal | 3 elements, int64 | 254.7 | 115.3 | 2.21× faster |
| Output reuse: exp | 512 × 3, float64 | 4,612.4 | 2,087.5 | 2.21× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,591.0 | 5,696.0 | 2.21× faster |
| interp.periodic | 1,024 elements | 22,453.1 | 10,157.0 | 2.21× faster |
| integer operator.greater equal | 3 elements, int64 | 255.4 | 115.5 | 2.21× faster |
| integer operator.bitwise and | 3 elements, int64 | 258.6 | 116.8 | 2.21× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,098.0 | 1,399.0 | 2.21× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,098.0 | 1,399.0 | 2.21× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,127.0 | 1,412.0 | 2.21× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,098.0 | 1,398.5 | 2.22× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,998.0 | 900.0 | 2.22× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,998.0 | 900.0 | 2.22× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,998.0 | 900.0 | 2.22× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,998.0 | 900.0 | 2.22× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,998.0 | 900.0 | 2.22× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,998.0 | 899.5 | 2.22× faster |
| integer operator.remainder | 3 elements, int64 | 255.5 | 115.0 | 2.22× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,018.0 | 908.0 | 2.22× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,998.0 | 899.0 | 2.22× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,998.0 | 1,348.5 | 2.22× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,999.0 | 899.0 | 2.22× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,999.0 | 899.0 | 2.22× faster |
| Output reuse: divide | 8 × 3, float64 | 387.7 | 174.0 | 2.23× faster |
| atleast 2d | 3 elements | 392.2 | 176.0 | 2.23× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,934.5 | 1,765.0 | 2.23× faster |
| integer operator.less equal | 3 elements, int64 | 256.5 | 115.0 | 2.23× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,926.0 | 1,311.0 | 2.23× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,380.0 | 1,514.0 | 2.23× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,347.5 | 1,499.0 | 2.23× faster |
| Output reuse: floor | 8 × 3, float64 | 333.0 | 149.1 | 2.23× faster |
| Output reuse: round | 8 × 3, float64 | 666.0 | 298.2 | 2.23× faster |
| Output reuse: not equal | 512 × 3, float64 | 666.0 | 298.2 | 2.23× faster |
| integer operator.equal | 3 elements, int64 | 253.4 | 113.4 | 2.23× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,797.0 | 1,699.0 | 2.23× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,899.0 | 849.5 | 2.24× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,899.0 | 849.5 | 2.24× faster |
| integer operator.greater | 3 elements, int64 | 256.9 | 114.9 | 2.24× faster |
| 2D vector absolute value | pre-existing rows | 216.6 | 96.8 | 2.24× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,798.0 | 1,249.5 | 2.24× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,697.0 | 1,648.5 | 2.24× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,892.5 | 4,846.0 | 2.25× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,632.0 | 1,615.0 | 2.25× faster |
| Output reuse: add | 8 × 3, float64 | 402.6 | 179.0 | 2.25× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,697.5 | 1,199.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,597.5 | 1,599.0 | 2.25× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,698.0 | 1,199.0 | 2.25× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,698.0 | 1,199.0 | 2.25× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,698.0 | 1,199.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,698.0 | 1,199.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,698.0 | 1,199.0 | 2.25× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,816.0 | 807.0 | 2.25× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,799.0 | 799.0 | 2.25× faster |
| integer absolute | 3 elements, int64 | 211.2 | 93.8 | 2.25× faster |
| operator.left shift | 1,024 elements | 523.3 | 231.8 | 2.26× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,531.0 | 1,564.0 | 2.26× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,197.0 | 1,412.5 | 2.26× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,397.0 | 1,499.0 | 2.27× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,397.0 | 1,499.0 | 2.27× faster |
| Output reuse: isnan | 8 × 3, float64 | 337.9 | 149.1 | 2.27× faster |
| integer abs | 3 elements, int64 | 212.5 | 93.6 | 2.27× faster |
| integer absolute | 1,024 elements, int64 | 424.4 | 186.9 | 2.27× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,445.5 | 2,398.0 | 2.27× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,993.0 | 4,397.0 | 2.27× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,499.0 | 1,099.0 | 2.27× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,048.0 | 900.0 | 2.28× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,692.5 | 4,697.0 | 2.28× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,595.0 | 2,897.0 | 2.28× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,875.5 | 1,261.0 | 2.28× faster |
| negative | 3 elements | 209.6 | 91.9 | 2.28× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,228.0 | 1,412.0 | 2.29× faster |
| integer abs | 1,024 elements, int64 | 427.0 | 186.7 | 2.29× faster |
| sqrt | 3 elements | 204.2 | 89.2 | 2.29× faster |
| copysign | 1,024 elements | 730.4 | 318.6 | 2.29× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,098.0 | 1,349.0 | 2.30× faster |
| Output reuse: fabs | 8 × 3, float64 | 342.9 | 149.1 | 2.30× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,298.0 | 999.0 | 2.30× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,298.0 | 999.0 | 2.30× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,298.0 | 999.0 | 2.30× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,298.0 | 999.0 | 2.30× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,298.0 | 999.0 | 2.30× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,298.5 | 999.0 | 2.30× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,298.5 | 999.0 | 2.30× faster |
| Arguments: tobytes order | 512 × 3, float64 | 824.4 | 357.8 | 2.30× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,998.0 | 1,299.0 | 2.31× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,998.0 | 1,299.0 | 2.31× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,998.0 | 1,299.0 | 2.31× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,697.5 | 1,599.0 | 2.31× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,271.7 | 3,141.3 | 2.31× faster |
| arange | 3 elements | 254.9 | 110.1 | 2.32× faster |
| hypot | 1,024 elements | 3,853.8 | 1,663.3 | 2.32× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,796.0 | 2,498.0 | 2.32× faster |
| 3D vector absolute value | pre-existing rows | 214.4 | 92.4 | 2.32× faster |
| Output reuse: maximum | 8 × 3, float64 | 392.7 | 169.0 | 2.32× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,079.4 | 464.1 | 2.33× faster |
| abs | 3 elements | 213.1 | 91.6 | 2.33× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,099.0 | 900.0 | 2.33× faster |
| Output reuse: sin | 8 × 3, float64 | 417.5 | 179.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,498.0 | 1,499.0 | 2.33× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,493.0 | 4,496.5 | 2.33× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,798.0 | 1,199.0 | 2.33× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,531.0 | 1,513.0 | 2.33× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,098.5 | 899.0 | 2.33× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,825.0 | 1,210.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,048.0 | 1,299.0 | 2.35× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,396.0 | 2,299.0 | 2.35× faster |
| 2D vector unary plus | pre-existing rows | 234.1 | 99.7 | 2.35× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,348.0 | 999.0 | 2.35× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,593.0 | 4,496.0 | 2.36× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,297.0 | 1,399.0 | 2.36× faster |
| integer positive | 1,024 elements, int64 | 436.0 | 185.0 | 2.36× faster |
| arccos | 1,024 elements | 4,244.7 | 1,796.1 | 2.36× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,581.0 | 1,513.0 | 2.37× faster |
| result type | 1,024 elements | 160.0 | 67.6 | 2.37× faster |
| shape | 3 elements | 171.9 | 72.6 | 2.37× faster |
| Array method: max | 3 elements | 348.0 | 146.9 | 2.37× faster |
| result type | 3 elements | 160.2 | 67.6 | 2.37× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,910.2 | 1,227.7 | 2.37× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,365.7 | 576.0 | 2.37× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,898.5 | 800.0 | 2.37× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 10,895.5 | 4,590.0 | 2.37× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,899.0 | 800.0 | 2.37× faster |
| bitwise invert | 1,024 elements | 435.8 | 183.5 | 2.37× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,899.0 | 799.5 | 2.38× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,899.0 | 799.5 | 2.38× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,899.0 | 799.5 | 2.38× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,834.0 | 1,614.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,899.0 | 799.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,899.0 | 799.0 | 2.38× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,899.0 | 799.0 | 2.38× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,899.0 | 799.0 | 2.38× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,794.0 | 3,697.0 | 2.38× faster |
| invert | 1,024 elements | 422.8 | 177.5 | 2.38× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 19,470.0 | 8,171.0 | 2.38× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,097.0 | 1,299.0 | 2.38× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,097.0 | 1,299.0 | 2.38× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,098.0 | 1,299.0 | 2.38× faster |
| absolute | 3 elements | 218.3 | 91.5 | 2.39× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,148.5 | 900.0 | 2.39× faster |
| floor | 3 elements | 209.2 | 87.5 | 2.39× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,745.5 | 2,398.5 | 2.40× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 9,943.0 | 4,147.0 | 2.40× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,398.0 | 1,000.0 | 2.40× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,398.0 | 999.5 | 2.40× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,631.0 | 1,513.0 | 2.40× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,394.0 | 3,497.0 | 2.40× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,398.0 | 999.0 | 2.40× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,398.0 | 999.0 | 2.40× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,398.0 | 999.0 | 2.40× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,398.0 | 999.0 | 2.40× faster |
| integer operator.positive | 3 elements, int64 | 229.0 | 95.3 | 2.40× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,541.5 | 4,797.0 | 2.41× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,495.0 | 2,698.0 | 2.41× faster |
| integer operator.negative | 3 elements, int64 | 226.8 | 94.1 | 2.41× faster |
| integer operator.invert | 3 elements, int64 | 226.8 | 94.1 | 2.41× faster |
| ceil | 3 elements | 217.7 | 90.3 | 2.41× faster |
| integer operator.positive | 1,024 elements, int64 | 438.9 | 182.0 | 2.41× faster |
| 3D vector unary plus | pre-existing rows | 236.1 | 97.9 | 2.41× faster |
| Output reuse: minimum | 8 × 3, float64 | 407.6 | 169.0 | 2.41× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 11,197.5 | 4,641.0 | 2.41× faster |
| bitwise not | 1,024 elements | 438.4 | 181.5 | 2.42× faster |
| squeeze | 1 × 16 × 64 | 239.9 | 99.3 | 2.42× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,363.9 | 978.4 | 2.42× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,298.0 | 949.5 | 2.42× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,298.0 | 949.5 | 2.42× faster |
| Output reuse: fmax | 8 × 3, float64 | 457.3 | 188.9 | 2.42× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,178.0 | 1,312.0 | 2.42× faster |
| copy | 1,024 elements | 483.8 | 199.7 | 2.42× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,147.5 | 1,299.0 | 2.42× faster |
| divmod | 1,024 elements | 4,854.2 | 2,001.6 | 2.43× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,573.0 | 1,059.0 | 2.43× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,948.5 | 800.0 | 2.44× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,948.5 | 799.0 | 2.44× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,198.0 | 900.0 | 2.44× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,198.0 | 900.0 | 2.44× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,198.5 | 900.0 | 2.44× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,199.0 | 900.0 | 2.44× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,199.0 | 900.0 | 2.44× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,219.0 | 908.0 | 2.44× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,992.0 | 4,497.0 | 2.44× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,220.0 | 908.0 | 2.44× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,198.0 | 899.0 | 2.44× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,198.0 | 899.0 | 2.44× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,198.0 | 899.0 | 2.44× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,198.0 | 899.0 | 2.44× faster |
| Output reuse: power | 512 × 3, float64 | 10,015.3 | 4,095.6 | 2.45× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,199.0 | 899.0 | 2.45× faster |
| integer operator.absolute | 3 elements, int64 | 226.3 | 92.5 | 2.45× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,293.0 | 3,797.0 | 2.45× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,089.5 | 443.9 | 2.45× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,698.0 | 1,099.0 | 2.45× faster |
| integer operator.absolute | 1,024 elements, int64 | 444.1 | 180.7 | 2.46× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,947.5 | 1,199.0 | 2.46× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,197.0 | 1,299.0 | 2.46× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,198.0 | 1,299.0 | 2.46× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,198.0 | 1,299.0 | 2.46× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,198.0 | 1,299.0 | 2.46× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,228.0 | 1,311.0 | 2.46× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,733.0 | 1,513.0 | 2.47× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,733.0 | 1,513.0 | 2.47× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 3,733.0 | 1,513.0 | 2.47× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,197.0 | 1,699.0 | 2.47× faster |
| vstack | 1,024 elements | 1,559.1 | 631.0 | 2.47× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,393.0 | 4,197.0 | 2.48× faster |
| unravel index | 3 elements | 515.2 | 208.0 | 2.48× faster |
| Array method: min | 3 elements | 353.0 | 142.4 | 2.48× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,945.5 | 2,398.0 | 2.48× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,563.7 | 1,436.4 | 2.48× faster |
| Output reuse: expm1 | 512 × 3, float64 | 5,755.7 | 2,316.2 | 2.48× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 13,720.0 | 5,498.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,998.0 | 800.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,998.0 | 800.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,998.0 | 800.0 | 2.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,998.0 | 800.0 | 2.50× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,998.0 | 800.0 | 2.50× faster |
| reshape | 1,024 elements | 527.1 | 211.0 | 2.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,998.5 | 800.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,248.5 | 900.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,999.0 | 800.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,999.0 | 800.0 | 2.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,999.0 | 800.0 | 2.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,999.0 | 800.0 | 2.50× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,496.0 | 2,199.0 | 2.50× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,027.0 | 1,211.0 | 2.50× faster |
| Output reuse: copysign | 8 × 3, float64 | 447.3 | 178.9 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,999.0 | 799.5 | 2.50× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,036.0 | 1,614.0 | 2.50× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 4,036.0 | 1,614.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,998.0 | 799.0 | 2.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,998.0 | 799.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,998.5 | 799.0 | 2.50× faster |
| Output reuse: not equal | 8 × 3, float64 | 397.7 | 159.0 | 2.50× faster |
| Output reuse: less | 8 × 3, float64 | 397.7 | 159.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,999.0 | 799.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,999.0 | 799.0 | 2.50× faster |
| repeat | 1,024 elements | 1,870.0 | 745.8 | 2.51× faster |
| log | 1,024 elements | 3,646.8 | 1,454.1 | 2.51× faster |
| integer operator.invert | 1,024 elements, int64 | 444.5 | 177.2 | 2.51× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,122.3 | 447.4 | 2.51× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,796.0 | 2,299.0 | 2.52× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,491.0 | 5,346.5 | 2.52× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,565.6 | 1,411.5 | 2.53× faster |
| bool | scalar 3 | 192.5 | 76.2 | 2.53× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 4,296.5 | 1,699.0 | 2.53× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 4,296.0 | 1,698.5 | 2.53× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,339.0 | 1,715.5 | 2.53× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 4,296.5 | 1,698.5 | 2.53× faster |
| Output reuse: less equal | 8 × 3, float64 | 402.6 | 159.0 | 2.53× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,898.0 | 749.5 | 2.53× faster |
| size | 3 elements | 205.9 | 81.3 | 2.53× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,797.0 | 1,499.0 | 2.53× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,329.0 | 1,312.0 | 2.54× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,298.0 | 1,299.5 | 2.54× faster |
| 2D vector negation | pre-existing rows | 239.9 | 94.5 | 2.54× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,114.8 | 438.9 | 2.54× faster |
| Array method: prod | 3 elements | 444.7 | 175.0 | 2.54× faster |
| Output reuse: power | 8 × 3, float64 | 606.4 | 238.6 | 2.54× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,733.0 | 1,463.0 | 2.55× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,298.0 | 900.0 | 2.55× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,298.0 | 900.0 | 2.55× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,298.0 | 900.0 | 2.55× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,298.0 | 900.0 | 2.55× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,298.0 | 900.0 | 2.55× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,298.0 | 899.9 | 2.55× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,298.5 | 900.0 | 2.55× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 4,641.0 | 1,817.0 | 2.55× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,299.0 | 900.0 | 2.55× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,298.0 | 899.5 | 2.55× faster |
| 3D vector negation | pre-existing rows | 237.1 | 92.8 | 2.55× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,480.0 | 1,362.0 | 2.56× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,298.0 | 899.0 | 2.56× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,298.0 | 899.0 | 2.56× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,298.0 | 899.0 | 2.56× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,298.0 | 899.0 | 2.56× faster |
| Output reuse: multiply | 8 × 3, float64 | 457.3 | 178.9 | 2.56× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,197.0 | 1,249.0 | 2.56× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,395.0 | 2,498.0 | 2.56× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,048.5 | 800.0 | 2.56× faster |
| Output reuse: equal | 8 × 3, float64 | 407.6 | 159.1 | 2.56× faster |
| Output reuse: greater | 8 × 3, float64 | 407.6 | 159.1 | 2.56× faster |
| bool | scalar 1,024 | 194.1 | 75.7 | 2.56× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,147.2 | 447.3 | 2.56× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,091.0 | 5,096.0 | 2.57× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,724.5 | 1,059.0 | 2.57× faster |
| log2 | 1,024 elements | 3,678.2 | 1,428.9 | 2.57× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,379.5 | 1,311.0 | 2.58× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,996.5 | 1,548.5 | 2.58× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,098.0 | 1,199.5 | 2.58× faster |
| variable-count repeat | 512 elements, int64, reversed | 9,292.0 | 3,597.0 | 2.58× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,097.5 | 1,199.0 | 2.58× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,097.5 | 1,199.0 | 2.58× faster |
| variable-count repeat | 512 elements, float64, reversed | 9,293.0 | 3,597.0 | 2.58× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,098.0 | 1,199.0 | 2.58× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,098.0 | 1,199.0 | 2.58× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,098.0 | 1,199.0 | 2.58× faster |
| Arguments: take wrap | 8 × 3, float64 | 769.8 | 297.9 | 2.58× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,591.0 | 4,096.0 | 2.59× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,157.1 | 447.3 | 2.59× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,198.5 | 849.5 | 2.59× faster |
| Output reuse: subtract | 8 × 3, float64 | 437.4 | 169.0 | 2.59× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,892.0 | 4,197.0 | 2.60× faster |
| Output reuse: right shift | 512 × 3, int64 | 800.3 | 308.2 | 2.60× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,598.0 | 1,000.0 | 2.60× faster |
| around.decimals | 3 elements | 1,553.9 | 598.1 | 2.60× faster |
| column stack | 3 elements | 1,142.7 | 439.6 | 2.60× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,623.0 | 1,009.0 | 2.60× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,692.0 | 4,497.0 | 2.60× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,598.5 | 999.0 | 2.60× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,876.5 | 721.4 | 2.60× faster |
| Arguments: index tuple | 8 × 3, float64 | 933.6 | 357.5 | 2.61× faster |
| Output reuse: left shift | 512 × 3, int64 | 805.2 | 308.2 | 2.61× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,430.0 | 1,312.0 | 2.61× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,795.0 | 2,598.0 | 2.62× faster |
| cos | 1,024 elements | 4,179.8 | 1,594.2 | 2.62× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 286.4 | 109.2 | 2.62× faster |
| in-place floor divide | 1,024 elements | 2,086.0 | 795.0 | 2.62× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,491.0 | 3,997.0 | 2.62× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,147.5 | 1,199.0 | 2.63× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,295.5 | 2,398.0 | 2.63× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,099.0 | 799.5 | 2.63× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,119.0 | 807.0 | 2.63× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,098.0 | 799.0 | 2.63× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,098.0 | 799.0 | 2.63× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,098.5 | 799.0 | 2.63× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,593.2 | 2,890.3 | 2.63× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,522.0 | 958.0 | 2.63× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,985.0 | 1,513.0 | 2.63× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,926.0 | 1,110.0 | 2.64× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,898.0 | 1,099.0 | 2.64× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,298.0 | 1,249.5 | 2.64× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,697.0 | 1,399.0 | 2.64× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,697.0 | 1,399.0 | 2.64× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,697.0 | 1,399.0 | 2.64× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 10,626.6 | 4,016.0 | 2.65× faster |
| unravel index | 1,024 elements | 1,849.9 | 697.4 | 2.65× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,096.0 | 2,298.0 | 2.65× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 725.0 | 273.2 | 2.65× faster |
| array equiv | 1,024 elements | 1,289.9 | 485.9 | 2.65× faster |
| arctan2 | 1,024 elements | 7,646.6 | 2,872.0 | 2.66× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,241.0 | 4,596.5 | 2.66× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,398.0 | 900.0 | 2.66× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,422.0 | 908.0 | 2.67× faster |
| full | 1,024 elements | 630.5 | 236.3 | 2.67× faster |
| Arguments: index range | 512 × 3, float64 | 16,954.3 | 6,352.1 | 2.67× faster |
| Output reuse: cos | 512 × 3, float64 | 5,507.2 | 2,062.7 | 2.67× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,104.8 | 413.6 | 2.67× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,291.0 | 4,597.0 | 2.67× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,891.0 | 4,796.0 | 2.69× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,497.5 | 1,299.0 | 2.69× faster |
| nonzero | 3 elements | 424.6 | 157.5 | 2.70× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,698.5 | 999.5 | 2.70× faster |
| Output reuse: hypot | 8 × 3, float64 | 536.8 | 198.8 | 2.70× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,698.0 | 999.0 | 2.70× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,298.0 | 849.5 | 2.71× faster |
| diag | 32 elements | 970.8 | 358.8 | 2.71× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,695.0 | 625.5 | 2.71× faster |
| round.decimals | 3 elements | 1,611.1 | 594.0 | 2.71× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,797.0 | 1,399.0 | 2.71× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,834.0 | 1,412.0 | 2.72× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,876.6 | 691.1 | 2.72× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,898.5 | 699.0 | 2.72× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,245.5 | 2,298.0 | 2.72× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,896.0 | 1,798.5 | 2.72× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,997.5 | 1,100.0 | 2.72× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,998.0 | 1,099.0 | 2.73× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,129.9 | 413.6 | 2.73× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,746.0 | 2,099.0 | 2.74× faster |
| reshape | 3 elements | 531.2 | 193.5 | 2.75× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,198.0 | 800.0 | 2.75× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,198.5 | 800.0 | 2.75× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,199.0 | 800.0 | 2.75× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,298.0 | 1,199.5 | 2.75× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 874.1 | 317.9 | 2.75× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,219.0 | 807.0 | 2.75× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,219.0 | 807.0 | 2.75× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,198.0 | 799.0 | 2.75× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,198.0 | 799.0 | 2.75× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,198.0 | 799.0 | 2.75× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,199.0 | 799.0 | 2.75× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,199.0 | 799.0 | 2.75× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,949.0 | 6,153.5 | 2.75× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 769.7 | 278.1 | 2.77× faster |
| sin out | 512 elements | 2,290.0 | 827.3 | 2.77× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,195.0 | 2,598.5 | 2.77× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,597.0 | 1,299.0 | 2.77× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,597.0 | 1,299.0 | 2.77× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,597.0 | 1,299.0 | 2.77× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,597.0 | 1,299.0 | 2.77× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,195.0 | 2,598.0 | 2.77× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,290.5 | 4,796.5 | 2.77× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,421.7 | 2,316.2 | 2.77× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,047.5 | 1,099.0 | 2.77× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,184.3 | 787.0 | 2.78× faster |
| eye | 32 × 32 | 975.9 | 351.6 | 2.78× faster |
| transpose | 16 × 64 | 306.3 | 110.2 | 2.78× faster |
| sin | 1,024 elements | 3,840.1 | 1,380.6 | 2.78× faster |
| searchsorted | 1,024 elements | 9,077.1 | 3,261.8 | 2.78× faster |
| Arguments: take clip | 8 × 3, float64 | 720.0 | 258.3 | 2.79× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,053.7 | 377.8 | 2.79× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 874.0 | 313.2 | 2.79× faster |
| Arguments: reshape copy | 8 × 3, float64 | 804.5 | 288.1 | 2.79× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,825.0 | 1,009.0 | 2.80× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,431.5 | 867.7 | 2.80× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,445.0 | 2,299.0 | 2.80× faster |
| vstack | 3 elements | 1,266.7 | 451.4 | 2.81× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,589.2 | 566.1 | 2.81× faster |
| array equal | 1,024 elements | 1,070.1 | 380.9 | 2.81× faster |
| Output reuse: right shift | 8 × 3, int64 | 447.3 | 159.1 | 2.81× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,248.5 | 799.0 | 2.81× faster |
| divmod | 3 elements | 525.7 | 186.8 | 2.81× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,098.0 | 1,099.5 | 2.82× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,097.0 | 1,099.0 | 2.82× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 3,128.0 | 1,110.0 | 2.82× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,128.0 | 1,110.0 | 2.82× faster |
| Output reuse: greater equal | 8 × 3, float64 | 462.3 | 164.0 | 2.82× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,693.9 | 954.4 | 2.82× faster |
| Arguments: interp period | 512 elements | 9,043.3 | 3,200.9 | 2.83× faster |
| sinh | 1,024 elements | 6,417.0 | 2,270.9 | 2.83× faster |
| count nonzero | 3 elements | 227.5 | 80.3 | 2.83× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,547.0 | 1,249.0 | 2.84× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,697.0 | 1,299.0 | 2.85× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,732.5 | 1,311.0 | 2.85× faster |
| stack | 1,024 elements | 1,718.7 | 602.6 | 2.85× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 5,045.0 | 1,766.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,998.5 | 699.0 | 2.86× faster |
| transpose | 1 × 3 | 315.5 | 110.1 | 2.87× faster |
| normalize | 1,024 elements | 1,729.9 | 603.5 | 2.87× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,595.0 | 2,299.0 | 2.87× faster |
| Arguments: index tuple | 512 × 3, float64 | 998.2 | 347.9 | 2.87× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 14,339.0 | 4,996.0 | 2.87× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,298.0 | 800.0 | 2.87× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,298.0 | 800.0 | 2.87× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,299.0 | 800.0 | 2.87× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,480.5 | 1,211.0 | 2.87× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,298.0 | 799.5 | 2.87× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,298.0 | 799.5 | 2.87× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,298.0 | 799.5 | 2.87× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,298.0 | 799.0 | 2.88× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,298.0 | 799.0 | 2.88× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,298.0 | 799.0 | 2.88× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,298.0 | 799.0 | 2.88× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,298.0 | 799.0 | 2.88× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,481.0 | 1,210.0 | 2.88× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,232.6 | 427.4 | 2.88× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,747.0 | 1,299.0 | 2.88× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,345.5 | 2,198.5 | 2.89× faster |
| Arguments: unique equal nan | 512 elements | 6,629.8 | 2,296.3 | 2.89× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,228.5 | 1,110.0 | 2.91× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,198.0 | 1,099.0 | 2.91× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,498.0 | 1,199.0 | 2.92× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,498.0 | 1,199.0 | 2.92× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 7,145.0 | 2,448.5 | 2.92× faster |
| diag | 3 elements | 763.3 | 261.5 | 2.92× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,834.0 | 1,312.0 | 2.92× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,290.0 | 4,546.5 | 2.92× faster |
| squeeze | 1 × 3 | 211.0 | 72.1 | 2.93× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,396.5 | 1,499.0 | 2.93× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 386.9 | 131.9 | 2.93× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,348.5 | 800.0 | 2.94× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,348.0 | 799.0 | 2.94× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,996.5 | 1,699.0 | 2.94× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,596.0 | 1,898.5 | 2.95× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,596.0 | 1,898.5 | 2.95× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,896.0 | 1,999.0 | 2.95× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,947.5 | 999.0 | 2.95× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,895.5 | 1,998.0 | 2.95× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,398.0 | 1,149.5 | 2.96× faster |
| where(condition): 2d | 512 × 2 | 4,161.8 | 1,402.4 | 2.97× faster |
| full like | 1,024 elements | 780.8 | 263.0 | 2.97× faster |
| ones | 1,024 elements | 734.6 | 247.1 | 2.97× faster |
| sort | 3 elements, non-monotonic | 562.6 | 188.9 | 2.98× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,118.0 | 707.0 | 3.00× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,843.0 | 1,615.0 | 3.00× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 3,026.0 | 1,009.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,998.0 | 999.5 | 3.00× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,329.5 | 1,110.0 | 3.00× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,448.0 | 1,816.0 | 3.00× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,795.0 | 2,598.0 | 3.00× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,296.0 | 2,098.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,998.0 | 999.0 | 3.00× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,398.0 | 799.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,398.0 | 799.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,398.0 | 799.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,398.0 | 799.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,398.0 | 799.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,398.0 | 799.0 | 3.00× faster |
| Output reuse: log | 512 × 3, float64 | 5,273.5 | 1,754.6 | 3.01× faster |
| intp | scalar 1,024 | 222.9 | 74.1 | 3.01× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,268.6 | 1,749.6 | 3.01× faster |
| Array method: sum | 1,024 elements | 499.1 | 164.7 | 3.03× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 14,090.0 | 4,647.0 | 3.03× faster |
| int64 | scalar 1,024 | 224.9 | 74.1 | 3.04× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,788.0 | 5,196.0 | 3.04× faster |
| random.randint | 1,024 elements | 8,617.7 | 2,835.3 | 3.04× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,197.0 | 1,049.5 | 3.05× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,047.5 | 999.0 | 3.05× faster |
| Array protocol: iter | 3 int64 elements | 441.4 | 144.4 | 3.06× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,159.1 | 706.3 | 3.06× faster |
| int64 | scalar 3 | 228.5 | 74.6 | 3.06× faster |
| outer | 1,024 elements | 6,517.9 | 2,125.8 | 3.07× faster |
| array equiv | 3 elements | 1,048.5 | 341.8 | 3.07× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,148.5 | 700.0 | 3.07× faster |
| Arguments: full like shape | 8 × 3, float64 | 884.0 | 288.0 | 3.07× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,296.0 | 1,399.0 | 3.07× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,140.4 | 695.3 | 3.08× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,733.0 | 1,210.5 | 3.08× faster |
| ix  | 1,024 elements | 1,590.5 | 515.6 | 3.08× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,430.0 | 1,110.0 | 3.09× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,398.0 | 1,099.5 | 3.09× faster |
| positive | 1,024 elements | 568.2 | 183.8 | 3.09× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,397.5 | 1,099.0 | 3.09× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,430.5 | 1,109.5 | 3.09× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,310.5 | 746.6 | 3.09× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,691.0 | 4,097.0 | 3.10× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,098.0 | 999.0 | 3.10× faster |
| Output reuse: sinh | 512 × 3, float64 | 9,374.1 | 3,022.0 | 3.10× faster |
| intp | scalar 3 | 228.5 | 73.6 | 3.10× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,048.1 | 655.8 | 3.12× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,783.0 | 1,211.0 | 3.12× faster |
| nanmin | 1,024 elements, finite/NaN | 1,751.6 | 560.5 | 3.13× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,522.0 | 807.0 | 3.13× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,498.0 | 799.0 | 3.13× faster |
| Output reuse: positive | 512 × 3, float64 | 840.0 | 268.4 | 3.13× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,936.5 | 1,257.5 | 3.13× faster |
| Arguments: std dtype | 512 × 3, float64 | 14,476.2 | 4,617.5 | 3.14× faster |
| matmul | 3 elements | 434.1 | 138.4 | 3.14× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,447.5 | 1,099.0 | 3.14× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,709.9 | 544.8 | 3.14× faster |
| Arguments: ones like shape | 8 × 3, float64 | 874.1 | 278.1 | 3.14× faster |
| in-place mod | 1,024 elements | 2,185.0 | 695.0 | 3.14× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,198.0 | 699.0 | 3.14× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,198.0 | 699.0 | 3.14× faster |
| random.rand | 3 elements | 413.1 | 131.3 | 3.15× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,295.0 | 1,999.0 | 3.15× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,177.5 | 1,009.0 | 3.15× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,295.5 | 1,999.0 | 3.15× faster |
| Arguments: std ddof | 512 × 3, float64 | 14,645.1 | 4,648.3 | 3.15× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,997.5 | 949.5 | 3.16× faster |
| eye | 2 × 2 | 726.8 | 230.1 | 3.16× faster |
| array equal | 3 elements | 827.2 | 261.5 | 3.16× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,797.0 | 1,199.0 | 3.17× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,495.0 | 2,048.5 | 3.17× faster |
| stack | 3 elements | 1,255.6 | 395.4 | 3.18× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,489.0 | 1,412.0 | 3.18× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,531.0 | 1,110.0 | 3.18× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,497.0 | 1,099.0 | 3.18× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,497.0 | 1,099.0 | 3.18× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,498.0 | 1,099.0 | 3.18× faster |
| arange | 1,024 elements | 609.0 | 190.9 | 3.19× faster |
| Output reuse: stack | 8 × 3, float64 | 1,650.1 | 516.9 | 3.19× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,265.0 | 706.2 | 3.21× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,884.0 | 1,210.0 | 3.21× faster |
| all | 1,024 elements | 1,246.6 | 387.6 | 3.22× faster |
| Output reuse: sin | 512 × 3, float64 | 5,855.0 | 1,819.2 | 3.22× faster |
| Array protocol: reversed | 1,024 int64 elements | 21,148.5 | 6,553.7 | 3.23× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 466.8 | 144.6 | 3.23× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,197.0 | 1,299.0 | 3.23× faster |
| Output reuse: logical not | 512 × 3, float64 | 964.2 | 298.2 | 3.23× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,549.0 | 1,715.0 | 3.24× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,549.0 | 1,715.0 | 3.24× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 467.7 | 144.5 | 3.24× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,430.0 | 1,059.0 | 3.24× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,247.5 | 1,000.0 | 3.25× faster |
| Output reuse: sum | 512 × 3, float64 | 4,781.5 | 1,471.3 | 3.25× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 10,491.5 | 3,228.0 | 3.25× faster |
| Array method: any | 3 elements | 726.3 | 222.9 | 3.26× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 490.4 | 150.5 | 3.26× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,038.8 | 318.1 | 3.27× faster |
| Arguments: std correction | 512 × 3, float64 | 14,461.3 | 4,423.6 | 3.27× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,597.0 | 1,099.0 | 3.27× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,597.0 | 1,099.0 | 3.27× faster |
| nanmax | 1,024 elements, finite/NaN | 1,770.6 | 539.4 | 3.28× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,298.0 | 699.0 | 3.29× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 621.3 | 188.8 | 3.29× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,947.0 | 1,199.0 | 3.29× faster |
| Output reuse: clip | 8 × 3, float64 | 1,441.4 | 437.4 | 3.30× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 483.2 | 146.6 | 3.30× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,298.0 | 999.0 | 3.30× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,296.5 | 1,299.0 | 3.31× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,347.0 | 1,615.0 | 3.31× faster |
| 2D vector addition | indexed row, tuple as left operand | 489.3 | 147.6 | 3.32× faster |
| trace | 32 × 32 | 788.0 | 237.3 | 3.32× faster |
| Arguments: searchsorted right | 512 elements | 794.6 | 238.6 | 3.33× faster |
| Output reuse: argmin | 8 × 3, float64 | 695.9 | 208.8 | 3.33× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,996.0 | 1,499.0 | 3.33× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,997.0 | 1,199.0 | 3.33× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,998.0 | 899.0 | 3.33× faster |
| Output reuse: left shift | 8 × 3, int64 | 531.8 | 159.1 | 3.34× faster |
| cumprod | 1,024 elements | 3,741.5 | 1,117.5 | 3.35× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,741.0 | 1,412.0 | 3.36× faster |
| Output reuse: std | 512 × 3, float64 | 13,996.5 | 4,165.1 | 3.36× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,697.0 | 1,099.5 | 3.36× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,289.0 | 4,546.5 | 3.36× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,697.0 | 1,099.0 | 3.36× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,395.0 | 1,898.0 | 3.37× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,745.5 | 1,998.0 | 3.38× faster |
| vecdot | 3 elements | 387.6 | 114.8 | 3.38× faster |
| Arguments: searchsorted right | 8 elements | 754.8 | 223.5 | 3.38× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,396.5 | 1,299.0 | 3.38× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 496.2 | 146.5 | 3.39× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,650.0 | 1,665.0 | 3.39× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 492.4 | 145.0 | 3.40× faster |
| fliplr | 1,024 elements | 286.7 | 84.4 | 3.40× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,397.0 | 999.0 | 3.40× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,398.0 | 999.0 | 3.40× faster |
| Array protocol: iter | 1,024 int64 elements | 22,084.4 | 6,486.9 | 3.40× faster |
| zeros like: dtype=float | 8 elements | 721.4 | 211.8 | 3.41× faster |
| trace | 1 × 3 | 789.1 | 231.6 | 3.41× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,747.0 | 1,099.0 | 3.41× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,696.0 | 4,892.5 | 3.41× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,097.0 | 1,199.0 | 3.42× faster |
| fliplr | 3 elements | 286.7 | 83.9 | 3.42× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,097.5 | 1,199.0 | 3.42× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,296.0 | 1,248.5 | 3.44× faster |
| Arguments: index range | 8 × 3, float64 | 1,470.0 | 427.1 | 3.44× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,098.0 | 900.0 | 3.44× faster |
| ix  | 3 elements | 1,592.2 | 462.5 | 3.44× faster |
| integer mod | 1,024 elements, int64 | 1,555.6 | 451.7 | 3.44× faster |
| Array method: sum | 3 elements | 350.0 | 101.6 | 3.44× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 490.8 | 142.3 | 3.45× faster |
| 3D vector addition | indexed row, tuple as left operand | 512.0 | 148.3 | 3.45× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,533.5 | 443.9 | 3.45× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,797.0 | 1,099.0 | 3.45× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,674.7 | 484.3 | 3.46× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 509.1 | 146.3 | 3.48× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 509.8 | 146.1 | 3.49× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,078.4 | 595.2 | 3.49× faster |
| 3D vector addition | indexed row, tuple as right operand | 509.6 | 145.8 | 3.50× faster |
| integer remainder | 1,024 elements, int64 | 1,566.3 | 448.1 | 3.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,197.0 | 1,200.0 | 3.50× faster |
| Output reuse: argmax | 512 × 3, float64 | 1,809.2 | 516.9 | 3.50× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,497.0 | 999.0 | 3.50× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,825.0 | 807.0 | 3.50× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,088.5 | 595.3 | 3.51× faster |
| linspace: dtype=float64 | 512 samples | 3,152.8 | 897.9 | 3.51× faster |
| Arguments: fromiter count | 512 Python integers | 6,947.6 | 1,978.2 | 3.51× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,347.0 | 1,513.5 | 3.53× faster |
| 2D vector addition | indexed row, tuple as right operand | 513.3 | 145.0 | 3.54× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,897.0 | 1,099.5 | 3.54× faster |
| argmax | 1,024 elements | 1,058.8 | 298.5 | 3.55× faster |
| ravel multi index | 3 elements | 590.4 | 166.3 | 3.55× faster |
| isneginf | 1,024 elements | 1,101.5 | 309.9 | 3.55× faster |
| Array method: any | 1,024 elements | 883.3 | 248.1 | 3.56× faster |
| integer operator.matmul | 3 elements, int64 | 437.5 | 122.7 | 3.57× faster |
| linalg.norm | 1,024 elements | 1,054.4 | 295.4 | 3.57× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 508.6 | 142.3 | 3.57× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,611.7 | 1,569.3 | 3.58× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,022.9 | 565.0 | 3.58× faster |
| Array method: prod | 1,024 elements | 1,561.7 | 435.5 | 3.59× faster |
| mod | 1,024 elements | 4,397.9 | 1,225.3 | 3.59× faster |
| flatnonzero | 3 elements | 766.9 | 213.6 | 3.59× faster |
| log10 | 1,024 elements | 5,339.2 | 1,485.0 | 3.60× faster |
| remainder | 1,024 elements | 4,370.8 | 1,215.5 | 3.60× faster |
| moveaxis | 1 × 3 | 2,027.0 | 563.6 | 3.60× faster |
| Array protocol: repr | 1,024 int64 elements | 18,953.0 | 5,267.6 | 3.60× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,180.1 | 605.9 | 3.60× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,597.0 | 999.0 | 3.60× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 4,985.9 | 1,381.7 | 3.61× faster |
| frombuffer.offset | 3 elements | 409.7 | 113.2 | 3.62× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 4,986.0 | 1,376.8 | 3.62× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,898.0 | 800.0 | 3.62× faster |
| Output reuse: radians | 512 × 3, float64 | 1,441.4 | 397.7 | 3.62× faster |
| squared distance | 1,024 elements | 1,158.4 | 319.5 | 3.63× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,898.0 | 799.0 | 3.63× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,997.0 | 1,099.5 | 3.64× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,997.0 | 1,099.5 | 3.64× faster |
| matmul | 1,024 elements | 784.8 | 215.8 | 3.64× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,997.0 | 1,099.0 | 3.64× faster |
| broadcast arrays | 3 elements | 924.9 | 254.3 | 3.64× faster |
| radians | 1,024 elements | 1,060.1 | 291.0 | 3.64× faster |
| zeros like: dtype=int | 8 elements | 736.6 | 201.8 | 3.65× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 725.0 | 198.6 | 3.65× faster |
| frombuffer.offset | 1,024 elements | 421.6 | 115.3 | 3.66× faster |
| 2D vector addition | existing row, tuple as left operand | 404.4 | 110.5 | 3.66× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 402.7 | 109.9 | 3.66× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,396.0 | 1,199.0 | 3.67× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,495.0 | 1,498.0 | 3.67× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,439.0 | 1,210.0 | 3.67× faster |
| identity | 32 × 32 | 1,396.4 | 377.8 | 3.70× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 525.3 | 142.1 | 3.70× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,733.0 | 1,009.0 | 3.70× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,177.9 | 318.1 | 3.70× faster |
| ones like | 1,024 elements | 910.5 | 245.0 | 3.72× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,145.4 | 576.5 | 3.72× faster |
| 2D vector subtraction | existing row, tuple as left operand | 413.7 | 111.0 | 3.73× faster |
| diff | 1,024 elements | 1,659.5 | 444.7 | 3.73× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,543.5 | 413.6 | 3.73× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,112.4 | 298.0 | 3.73× faster |
| broadcast shapes | 1,024 elements | 882.7 | 236.3 | 3.74× faster |
| broadcast arrays | 1,024 elements | 934.7 | 250.2 | 3.74× faster |
| zeros like: dtype=bool | 8 elements | 716.3 | 191.7 | 3.74× faster |
| moveaxis | 16 × 64 | 2,023.9 | 538.9 | 3.76× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,622.9 | 432.0 | 3.76× faster |
| Output reuse: argmax | 8 × 3, float64 | 785.3 | 208.8 | 3.76× faster |
| integer divide | 3 elements, int64 | 501.0 | 133.2 | 3.76× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 414.5 | 110.2 | 3.76× faster |
| deg2rad | 1,024 elements | 1,095.3 | 290.6 | 3.77× faster |
| diff | 3 elements | 1,391.3 | 369.1 | 3.77× faster |
| where | 1,024 elements | 1,043.6 | 276.5 | 3.77× faster |
| hstack | 1,024 elements | 1,292.9 | 342.2 | 3.78× faster |
| 2D vector addition | existing row, tuple as right operand | 416.3 | 110.1 | 3.78× faster |
| where | 3 elements | 488.1 | 129.0 | 3.78× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 420.1 | 110.9 | 3.79× faster |
| fromiter | 1,024 elements | 13,767.1 | 3,632.6 | 3.79× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,836.2 | 484.3 | 3.79× faster |
| broadcast shapes | 3 elements | 895.1 | 235.7 | 3.80× faster |
| 2D vector subtraction | existing row, tuple as right operand | 419.3 | 110.0 | 3.81× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,196.0 | 1,099.5 | 3.82× faster |
| 3D vector subtraction | existing row, tuple as left operand | 428.8 | 112.3 | 3.82× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 408.4 | 106.9 | 3.82× faster |
| zeros like: dtype=int | 512 elements | 887.9 | 232.0 | 3.83× faster |
| meshgrid | two 32-element vectors | 7,794.9 | 2,036.7 | 3.83× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,640.0 | 1,210.0 | 3.83× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,316.7 | 343.0 | 3.84× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 10,088.0 | 2,623.0 | 3.85× faster |
| integer true divide | 3 elements, int64 | 510.6 | 132.5 | 3.85× faster |
| Output reuse: nanmax | 512 × 3, float64 | 7,664.3 | 1,983.2 | 3.86× faster |
| flatnonzero | 1,024 elements | 2,548.4 | 658.3 | 3.87× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,048.0 | 1,819.1 | 3.87× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,045.5 | 1,299.0 | 3.88× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,497.0 | 900.0 | 3.89× faster |
| nonzero | 1,024 elements | 2,204.0 | 567.2 | 3.89× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,498.0 | 899.0 | 3.89× faster |
| 3D vector addition | existing row, tuple as right operand | 430.6 | 110.5 | 3.90× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,554.9 | 1,938.5 | 3.90× faster |
| integer operator.true divide | 3 elements, int64 | 496.0 | 127.2 | 3.90× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,897.5 | 999.0 | 3.90× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 12,005.0 | 3,077.0 | 3.90× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 434.5 | 111.2 | 3.91× faster |
| 3D vector subtraction | existing row, tuple as right operand | 435.0 | 111.0 | 3.92× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 434.0 | 110.4 | 3.93× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 425.4 | 108.2 | 3.93× faster |
| linspace: dtype=int64 | 512 samples | 3,849.0 | 978.7 | 3.93× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 507.8 | 128.7 | 3.95× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 418.3 | 106.0 | 3.95× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,985.0 | 1,009.0 | 3.95× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,787.8 | 452.3 | 3.95× faster |
| vecdot | 1,024 elements | 752.0 | 189.9 | 3.96× faster |
| Output reuse: mean | 512 × 3, float64 | 5,875.0 | 1,476.2 | 3.98× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,997.0 | 1,000.0 | 4.00× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,815.9 | 454.0 | 4.00× faster |
| zeros like: dtype=bool | 512 elements | 766.8 | 191.7 | 4.00× faster |
| Array method: all | 3 elements | 586.8 | 145.8 | 4.02× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,647.0 | 900.0 | 4.05× faster |
| operator.matmul | 3 elements | 409.2 | 100.9 | 4.06× faster |
| linspace: dtype=bool | 512 samples | 3,531.2 | 867.7 | 4.07× faster |
| Output reuse: var | 512 × 3, float64 | 12,137.6 | 2,982.2 | 4.07× faster |
| take | 3 elements | 687.7 | 168.8 | 4.07× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,466.8 | 605.4 | 4.07× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,067.7 | 507.0 | 4.08× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,096.0 | 1,248.5 | 4.08× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,096.5 | 999.5 | 4.10× faster |
| rollaxis | 16 × 64 | 515.7 | 125.6 | 4.11× faster |
| ptp | 1,024 elements | 1,538.5 | 374.2 | 4.11× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,696.5 | 899.0 | 4.11× faster |
| 3D vector addition | existing row, tuple as left operand | 432.5 | 105.0 | 4.12× faster |
| rollaxis | 1 × 3 | 519.4 | 125.6 | 4.14× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,146.5 | 999.0 | 4.15× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,385.1 | 1,053.7 | 4.16× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,977.3 | 474.2 | 4.17× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,644.3 | 393.4 | 4.18× faster |
| Output reuse: amax | 512 × 3, float64 | 7,236.8 | 1,729.7 | 4.18× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,159.1 | 514.6 | 4.20× faster |
| Arguments: var dtype | 512 × 3, float64 | 14,009.4 | 3,335.1 | 4.20× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,197.0 | 999.0 | 4.20× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,908.3 | 929.5 | 4.20× faster |
| linspace: endpoint=False | 512 samples | 2,890.6 | 686.0 | 4.21× faster |
| Arguments: var ddof | 512 × 3, float64 | 14,178.2 | 3,362.1 | 4.22× faster |
| Arguments: var correction | 512 × 3, float64 | 14,103.8 | 3,340.1 | 4.22× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,386.8 | 328.0 | 4.23× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,642.3 | 1,093.5 | 4.25× faster |
| linspace: retstep=True | 512 samples | 3,127.7 | 736.5 | 4.25× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,847.0 | 899.0 | 4.28× faster |
| expand dims | 3 elements | 1,178.7 | 275.4 | 4.28× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 28,234.5 | 6,563.0 | 4.30× faster |
| degrees | 1,024 elements | 1,058.9 | 246.1 | 4.30× faster |
| rad2deg | 1,024 elements | 1,059.1 | 245.9 | 4.31× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 29,604.0 | 6,865.0 | 4.31× faster |
| clip | 1,024 elements | 1,551.0 | 358.4 | 4.33× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,736.7 | 1,093.5 | 4.33× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,987.8 | 918.7 | 4.34× faster |
| around | 1,024 elements | 911.6 | 207.9 | 4.38× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,441.4 | 328.1 | 4.39× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 6,992.3 | 1,590.5 | 4.40× faster |
| cumsum | 1,024 elements | 3,891.8 | 883.8 | 4.40× faster |
| round | 1,024 elements | 800.8 | 181.8 | 4.40× faster |
| bincount | 1,024 elements | 1,235.3 | 280.0 | 4.41× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 9,792.5 | 2,198.5 | 4.45× faster |
| unique: return index | 512 elements | 8,025.9 | 1,800.9 | 4.46× faster |
| argwhere | 1,024 elements | 3,205.2 | 718.9 | 4.46× faster |
| distance | 1,024 elements | 1,587.4 | 355.8 | 4.46× faster |
| dot | 1,024 elements | 679.0 | 150.9 | 4.50× faster |
| interp.unordered | 3 elements | 545.1 | 121.0 | 4.50× faster |
| 2D vector cross product | pre-existing rows | 330.5 | 73.3 | 4.51× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 12,308.0 | 2,724.0 | 4.52× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 26,184.0 | 5,790.7 | 4.52× faster |
| identity | 2 × 2 | 1,077.8 | 237.3 | 4.54× faster |
| isposinf | 1,024 elements | 1,415.0 | 310.4 | 4.56× faster |
| full like | 3 elements | 541.0 | 118.4 | 4.57× faster |
| expand dims | 1,024 elements | 1,213.7 | 265.1 | 4.58× faster |
| broadcast to | 1,024 elements | 1,640.9 | 358.2 | 4.58× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,251.4 | 273.1 | 4.58× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,510.0 | 2,724.0 | 4.59× faster |
| Output reuse: take | 512 × 3, float64 | 2,102.5 | 457.3 | 4.60× faster |
| full | 3 elements | 460.2 | 99.9 | 4.61× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,068.2 | 443.9 | 4.66× faster |
| interp | 1,024 elements | 3,297.3 | 704.1 | 4.68× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,038.0 | 433.9 | 4.70× faster |
| squared length | 1,024 elements | 708.9 | 150.8 | 4.70× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 27,061.8 | 5,740.3 | 4.71× faster |
| dot | 3 elements | 332.2 | 70.4 | 4.72× faster |
| array split | 1,024 elements | 4,391.1 | 928.6 | 4.73× faster |
| amin | 1,024 elements | 945.2 | 199.8 | 4.73× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,605.4 | 338.0 | 4.75× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,305.4 | 484.3 | 4.76× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,683.1 | 983.3 | 4.76× faster |
| interp | 3 elements | 483.3 | 101.4 | 4.77× faster |
| 3D vector dot product | pre-existing rows | 342.4 | 71.8 | 4.77× faster |
| array | 1,024 elements | 17,643.0 | 3,685.9 | 4.79× faster |
| 2D vector dot product | pre-existing rows | 342.4 | 71.4 | 4.80× faster |
| meshgrid | two 3-element vectors | 7,181.4 | 1,491.1 | 4.82× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,297.3 | 268.4 | 4.83× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,494.7 | 307.9 | 4.85× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,260.0 | 464.1 | 4.87× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,650.1 | 338.0 | 4.88× faster |
| Output reuse: logical xor | 8 × 3, float64 | 874.8 | 178.9 | 4.89× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,773.0 | 362.5 | 4.89× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,718.3 | 347.7 | 4.94× faster |
| Arguments: index memoryview | 8 × 3, float64 | 933.7 | 188.7 | 4.95× faster |
| prod | 1,024 elements | 1,937.4 | 389.6 | 4.97× faster |
| repeat | 3 elements | 663.0 | 133.3 | 4.97× faster |
| broadcast to | 3 elements | 1,661.5 | 333.5 | 4.98× faster |
| split | 1,024 elements | 4,955.2 | 993.9 | 4.99× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,496.0 | 1,299.0 | 5.00× faster |
| split | 3 elements | 4,367.9 | 871.4 | 5.01× faster |
| array split | 3 elements | 3,798.6 | 757.2 | 5.02× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,340.7 | 464.1 | 5.04× faster |
| inner | 3 elements | 457.6 | 90.6 | 5.05× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,771.5 | 944.3 | 5.05× faster |
| operator.matmul | 1,024 elements | 833.8 | 164.7 | 5.06× faster |
| Output reuse: isneginf | 8 × 3, float64 | 755.5 | 149.1 | 5.07× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,595.0 | 1,299.5 | 5.08× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,298.0 | 649.5 | 5.08× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,819.1 | 357.8 | 5.08× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,740.5 | 2,298.0 | 5.11× faster |
| Output reuse: logical or | 8 × 3, float64 | 894.7 | 174.0 | 5.14× faster |
| Output reuse: prod | 512 × 3, float64 | 4,294.4 | 835.0 | 5.14× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 9,887.0 | 1,917.0 | 5.16× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,668.2 | 904.6 | 5.16× faster |
| Output reuse: nanmin | 512 × 3, float64 | 7,669.3 | 1,481.2 | 5.18× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,150.2 | 222.0 | 5.18× faster |
| Array method: mean | 1,024 elements | 1,613.6 | 311.4 | 5.18× faster |
| Output reuse: stack | 512 × 3, float64 | 4,846.1 | 934.5 | 5.19× faster |
| amax | 1,024 elements | 984.5 | 189.1 | 5.21× faster |
| zeros like: dtype=float | 512 elements | 1,014.0 | 191.7 | 5.29× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,803.0 | 2,219.0 | 5.32× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,204.5 | 974.2 | 5.34× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,079.5 | 201.8 | 5.35× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,132.4 | 585.1 | 5.35× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,896.0 | 1,099.0 | 5.36× faster |
| unique: return index, return counts, return inverse | 512 elements | 15,769.4 | 2,930.9 | 5.38× faster |
| Output reuse: take | 8 × 3, float64 | 964.3 | 178.9 | 5.39× faster |
| squared length | 3 elements | 365.4 | 67.7 | 5.40× faster |
| Output reuse: any | 8 × 3, float64 | 1,192.8 | 218.7 | 5.45× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,996.0 | 1,099.0 | 5.46× faster |
| hstack | 3 elements | 867.2 | 158.3 | 5.48× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,471.3 | 268.3 | 5.48× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,045.0 | 1,099.0 | 5.50× faster |
| Array method: mean | 3 elements | 1,435.6 | 260.5 | 5.51× faster |
| 2D vector squared length | pre-existing rows | 369.8 | 67.1 | 5.51× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,753.1 | 317.8 | 5.52× faster |
| inner | 1,024 elements | 861.1 | 156.0 | 5.52× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,905.7 | 524.7 | 5.54× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,195.0 | 1,299.0 | 5.54× faster |
| std | 1,024 elements | 5,897.7 | 1,063.9 | 5.54× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,096.0 | 1,099.0 | 5.55× faster |
| isclose | 1,024 elements | 10,192.5 | 1,837.0 | 5.55× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,939.9 | 526.4 | 5.58× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,295.0 | 1,299.0 | 5.62× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,196.0 | 1,099.0 | 5.64× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,024.1 | 181.6 | 5.64× faster |
| argmin | 1,024 elements | 1,070.1 | 189.4 | 5.65× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,014.0 | 178.9 | 5.67× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,708.7 | 474.2 | 5.71× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,295.5 | 1,099.0 | 5.73× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,547.5 | 443.9 | 5.74× faster |
| 3D vector squared length | pre-existing rows | 375.3 | 65.3 | 5.75× faster |
| linspace: retstep=True | 8 samples | 2,381.1 | 413.6 | 5.76× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,794.7 | 484.2 | 5.77× faster |
| ones | 3 elements | 521.4 | 90.3 | 5.77× faster |
| determinant | 32 × 32 | 5,773.7 | 996.3 | 5.80× faster |
| Arguments: unique options | 512 elements | 15,206.3 | 2,619.4 | 5.81× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 12,358.0 | 2,119.0 | 5.83× faster |
| unique: return index | 8 elements | 2,471.9 | 423.7 | 5.83× faster |
| Array protocol: contains | 1,024 int64 elements | 1,020.0 | 174.5 | 5.85× faster |
| Output reuse: sum | 8 × 3, float64 | 1,337.1 | 228.6 | 5.85× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,446.0 | 1,099.0 | 5.87× faster |
| Output reuse: prod | 8 × 3, float64 | 1,287.3 | 218.7 | 5.89× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,596.0 | 949.0 | 5.90× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,496.0 | 1,099.0 | 5.91× faster |
| argmin | 3 elements | 739.6 | 125.1 | 5.91× faster |
| ravel multi index | 1,024 elements | 3,776.5 | 638.3 | 5.92× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,545.5 | 1,099.0 | 5.96× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,595.0 | 1,100.0 | 6.00× faster |
| diagflat | 32 elements | 2,520.6 | 420.0 | 6.00× faster |
| linalg.det | 32 × 32 | 6,056.5 | 1,003.9 | 6.03× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,577.4 | 427.1 | 6.03× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,295.0 | 1,199.0 | 6.08× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,046.9 | 1,153.1 | 6.11× faster |
| linspace: dtype=bool | 8 samples | 2,910.7 | 474.2 | 6.14× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,163.1 | 188.8 | 6.16× faster |
| linspace: dtype=float64 | 8 samples | 2,925.8 | 474.2 | 6.17× faster |
| unique with inverse indices | 512 elements, float64, reversed | 10,492.0 | 1,699.0 | 6.18× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,794.4 | 1,093.5 | 6.21× faster |
| Output reuse: amax | 8 × 3, float64 | 1,421.5 | 228.6 | 6.22× faster |
| random.uniform | 3 elements | 1,064.6 | 171.0 | 6.23× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,306.1 | 208.6 | 6.26× faster |
| linspace: dtype=int64 | 8 samples | 2,900.7 | 459.1 | 6.32× faster |
| zeros like | 1,024 elements | 879.3 | 138.8 | 6.34× faster |
| Output reuse: amin | 8 × 3, float64 | 1,401.6 | 218.7 | 6.41× faster |
| Output reuse: all | 8 × 3, float64 | 1,342.0 | 208.8 | 6.43× faster |
| sum | 1,024 elements | 1,083.4 | 168.3 | 6.44× faster |
| argmax | 3 elements | 778.8 | 119.9 | 6.50× faster |
| searchsorted | 3 elements | 638.8 | 98.3 | 6.50× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,550.7 | 238.6 | 6.50× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 9,756.2 | 1,493.2 | 6.53× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,003.4 | 1,523.5 | 6.57× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 9,700.8 | 1,473.0 | 6.59× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,708.3 | 258.2 | 6.62× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 10,591.5 | 1,599.0 | 6.62× faster |
| unique with inverse indices | 8 elements, float64, reversed | 5,995.0 | 899.0 | 6.67× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,696.0 | 849.5 | 6.71× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 28,083.2 | 4,116.3 | 6.82× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,845.5 | 999.0 | 6.85× faster |
| Output reuse: amin | 512 × 3, float64 | 8,479.4 | 1,232.6 | 6.88× faster |
| ones like | 3 elements | 683.6 | 99.3 | 6.88× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,176.5 | 1,901.8 | 6.93× faster |
| linspace | 1,024 elements | 2,967.3 | 427.8 | 6.94× faster |
| round | 3 elements | 637.1 | 91.6 | 6.96× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,596.0 | 800.0 | 7.00× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,399.7 | 479.2 | 7.09× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,695.0 | 799.0 | 7.13× faster |
| zeros like | 3 elements | 656.8 | 92.1 | 7.13× faster |
| ptp | 3 elements | 1,357.8 | 189.4 | 7.17× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,073.6 | 149.1 | 7.20× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,845.5 | 949.5 | 7.21× faster |
| diagflat | 3 elements | 2,293.6 | 318.1 | 7.21× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,321.7 | 181.6 | 7.28× faster |
| around | 3 elements | 737.1 | 100.9 | 7.31× faster |
| isneginf | 3 elements | 879.7 | 120.4 | 7.31× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,654.5 | 3,510.7 | 7.31× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,594.5 | 899.0 | 7.34× faster |
| linspace: endpoint=False | 8 samples | 2,295.3 | 312.8 | 7.34× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,660.1 | 223.7 | 7.42× faster |
| outer | 3 elements | 1,181.3 | 158.5 | 7.45× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,179.0 | 3,505.7 | 7.47× faster |
| any | 3 elements | 1,209.6 | 159.6 | 7.58× faster |
| allclose | 1,024 elements | 11,442.2 | 1,482.4 | 7.72× faster |
| tile | 1,024 elements | 2,240.1 | 287.2 | 7.80× faster |
| prod | 3 elements | 1,005.8 | 128.7 | 7.82× faster |
| cumsum | 3 elements | 1,027.9 | 131.3 | 7.83× faster |
| cumprod | 3 elements | 878.1 | 112.1 | 7.83× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,295.0 | 799.5 | 7.87× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 23,689.3 | 3,006.6 | 7.88× faster |
| argsort | 3 elements, non-monotonic | 905.4 | 114.3 | 7.92× faster |
| 2D vector squared distance | pre-existing rows | 569.0 | 71.6 | 7.95× faster |
| fabs | 1,024 elements | 1,856.1 | 232.7 | 7.98× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,395.0 | 799.5 | 8.00× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,056.5 | 1,503.3 | 8.02× faster |
| Arguments: interp period | 8 elements | 5,631.6 | 695.3 | 8.10× faster |
| nansum | 1,024 elements, finite/NaN | 4,236.1 | 518.3 | 8.17× faster |
| any | 1,024 elements | 1,308.9 | 159.6 | 8.20× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,659.7 | 201.8 | 8.22× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,877.5 | 3,258.8 | 8.25× faster |
| amin | 3 elements | 867.5 | 104.9 | 8.27× faster |
| 3D vector squared distance | pre-existing rows | 583.8 | 70.5 | 8.28× faster |
| indices | 2 × 2 | 1,629.6 | 196.6 | 8.29× faster |
| squared distance | 3 elements | 586.2 | 70.7 | 8.29× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,649.3 | 3,081.9 | 8.32× faster |
| amax | 3 elements | 874.6 | 104.8 | 8.35× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,827.5 | 218.5 | 8.36× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 19,969.6 | 2,290.0 | 8.72× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 26,153.8 | 2,966.0 | 8.82× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 26,892.7 | 3,021.7 | 8.90× faster |
| Output reuse: any | 512 × 3, float64 | 4,180.0 | 467.2 | 8.95× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,878.8 | 208.8 | 9.00× faster |
| clip | 3 elements | 1,251.0 | 138.5 | 9.03× faster |
| linalg.norm | 3 elements | 673.6 | 74.4 | 9.05× faster |
| Output reuse: mean | 8 × 3, float64 | 2,082.7 | 228.7 | 9.11× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,051.1 | 872.8 | 9.22× faster |
| roll | 1,024 elements | 4,362.8 | 472.0 | 9.24× faster |
| sum | 3 elements | 945.1 | 101.2 | 9.34× faster |
| cross | 1,024 × 3 | 15,408.5 | 1,611.0 | 9.56× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,340.6 | 242.2 | 9.66× faster |
| 2D vector length (norm) | pre-existing rows | 758.8 | 78.4 | 9.68× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,345.7 | 242.2 | 9.68× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,839.0 | 188.9 | 9.74× faster |
| Output reuse: all | 512 × 3, float64 | 4,304.3 | 437.3 | 9.84× faster |
| 3D vector distance | pre-existing rows | 1,015.8 | 103.2 | 9.84× faster |
| distance | 3 elements | 988.1 | 100.2 | 9.86× faster |
| interp.periodic | 3 elements | 5,062.3 | 513.2 | 9.86× faster |
| mean | 1,024 elements | 1,860.7 | 188.4 | 9.88× faster |
| isposinf | 3 elements | 1,031.5 | 103.5 | 9.97× faster |
| 2D vector distance | pre-existing rows | 1,032.0 | 103.1 | 10.01× faster |
| all | 3 elements | 1,088.2 | 108.1 | 10.07× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,624.3 | 258.5 | 10.15× faster |
| sort | 1,024 elements, non-monotonic, repeated | 16,437.6 | 1,611.1 | 10.20× faster |
| interp.unordered | 1,024 elements | 47,747.4 | 4,556.3 | 10.48× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,906.9 | 181.6 | 10.50× faster |
| 3D vector length (norm) | pre-existing rows | 738.7 | 68.4 | 10.80× faster |
| mean | 3 elements | 1,711.4 | 155.4 | 11.01× faster |
| determinant | 3 × 3 | 1,424.9 | 121.9 | 11.69× faster |
| linalg.det | 3 × 3 | 1,419.8 | 121.3 | 11.70× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,634.3 | 218.7 | 12.05× faster |
| linspace | 3 elements | 2,314.4 | 191.0 | 12.12× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,940.2 | 645.7 | 12.30× faster |
| normalize | 3 elements | 1,115.5 | 88.8 | 12.56× faster |
| unique: return counts | 8 elements | 4,706.6 | 373.3 | 12.61× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 28,131.1 | 2,219.4 | 12.68× faster |
| random.randint | 3 elements | 2,585.0 | 203.4 | 12.71× faster |
| Output reuse: std | 8 × 3, float64 | 5,372.9 | 417.5 | 12.87× faster |
| nansum | 3 elements, finite/NaN | 2,323.4 | 180.1 | 12.90× faster |
| Output reuse: var | 8 × 3, float64 | 5,039.9 | 387.7 | 13.00× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 28,812.1 | 2,189.1 | 13.16× faster |
| argwhere | 3 elements | 1,466.9 | 110.9 | 13.23× faster |
| Arguments: unique equal nan | 8 elements | 4,832.1 | 357.6 | 13.51× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 30,131.3 | 2,229.7 | 13.51× faster |
| Arguments: var correction | 8 × 3, float64 | 5,214.4 | 377.4 | 13.82× faster |
| Arguments: std correction | 8 × 3, float64 | 5,214.5 | 377.4 | 13.82× faster |
| Arguments: unique options | 8 elements | 8,526.8 | 615.8 | 13.85× faster |
| 2D vector normalization | pre-existing rows | 1,202.4 | 86.7 | 13.87× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,279.0 | 377.4 | 13.99× faster |
| 3D vector normalization | pre-existing rows | 1,208.1 | 86.2 | 14.02× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,652.6 | 544.9 | 14.04× faster |
| roll | 3 elements | 4,137.3 | 292.9 | 14.13× faster |
| mean function: out | 512 × 4 × 3, float64 | 28,340.4 | 1,982.5 | 14.30× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 28,408.5 | 1,977.3 | 14.37× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 31,566.2 | 2,189.1 | 14.42× faster |
| tile | 3 elements | 1,950.8 | 134.3 | 14.53× faster |
| nanmin | 3 elements, finite/NaN | 1,657.9 | 113.2 | 14.65× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,214.4 | 347.6 | 15.00× faster |
| nanmax | 3 elements, finite/NaN | 1,631.1 | 106.5 | 15.32× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,028.8 | 1,750.4 | 15.44× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,209.4 | 332.7 | 15.66× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,023.7 | 1,725.2 | 15.66× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,641.5 | 347.7 | 16.23× faster |
| Array protocol: contains | 3 int64 elements | 1,031.2 | 61.2 | 16.85× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,644.4 | 1,493.1 | 17.18× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,800.7 | 1,498.1 | 17.22× faster |
| unique | 1,024 elements | 7,688.6 | 443.5 | 17.34× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,633.0 | 1,472.8 | 18.08× faster |
| Output reuse: ptp | 512 × 3, float64 | 13,757.9 | 715.7 | 19.22× faster |
| unique | 3 elements | 4,336.0 | 214.5 | 20.21× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,350.5 | 1,240.9 | 21.23× faster |
| std | 3 elements | 5,089.5 | 207.9 | 24.48× faster |
| unique: axis=0, return index | 8 × 2 | 15,199.3 | 549.9 | 27.64× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 18,871.2 | 591.0 | 31.93× faster |
| isclose | 3 elements | 8,259.7 | 250.7 | 32.95× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 20,723.1 | 625.6 | 33.13× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 147,458.0 | 4,343.4 | 33.95× faster |
| unique: axis=0, return counts | 512 × 2 | 134,140.4 | 3,743.1 | 35.84× faster |
| unique: axis=0, return counts | 8 × 2 | 17,363.5 | 479.2 | 36.23× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 187,495.6 | 5,074.7 | 36.95× faster |
| unique: axis=0, return index | 512 × 2 | 139,250.5 | 3,374.8 | 41.26× faster |
| allclose | 3 elements | 9,454.4 | 128.2 | 73.75× faster |
| cross | 3 elements | 10,010.6 | 90.6 | 110.49× faster |
| 3D vector cross product | pre-existing rows | 10,754.5 | 90.6 | 118.70× faster |
| Array protocol: repr | 3 int64 elements | 12,602.4 | 104.0 | 121.18× faster |
| coplanar | 4 points | 13,114.0 | 56.1 | 233.76× faster |
| coplanar | 1,024 points | 687,420.5 | 979.1 | 702.09× faster |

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

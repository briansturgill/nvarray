# nvarray full benchmark (aarch64, linux)

**2026-12-16 03:29 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1986/1997**
Median nvarray vs NumPy: **2.27× faster** · Average nvarray vs NumPy: **3.91× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| 2D sin finite-domain **NumPy wins** | 48 × 64, float64, reversed | 10,936.0 | 28,896.0 | 2.64× slower |
| Arguments: array copy **NumPy wins** | 512 × 3, float64 | 157.3 | 172.5 | 1.10× slower |
| Arguments: astype copy **NumPy wins** | 8 × 3, float64 | 162.3 | 172.5 | 1.06× slower |
| asarray **NumPy wins** | 3 elements | 57.3 | 59.3 | 1.03× slower |
| 2D std reduction **NumPy wins** | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,220.0 | 6,421.5 | 1.03× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 1,043.6 | 1,071.1 | 1.03× slower |
| asarray **NumPy wins** | 1,024 elements | 57.8 | 59.3 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 57.8 | 59.3 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 58.3 | 59.8 | 1.03× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 51.5 | 52.3 | 1.02× slower |
| Array method: tolist.rows **NumPy wins** | 1,024 × 3 float64 | 83,148.7 | 83,279.8 | 1.00× slower |
| Array protocol: len | 3 int64 elements | 51.9 | 51.6 | 1.01× faster |
| Array method: tobytes | 1,024 elements | 199.1 | 189.9 | 1.05× faster |
| Array method: tolist | 3 elements | 121.5 | 115.7 | 1.05× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 69,840.5 | 66,207.8 | 1.05× faster |
| Array method: tolist | 1,024 elements | 15,590.8 | 14,674.7 | 1.06× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 69,091.2 | 64,808.4 | 1.07× faster |
| Arguments: asarray copy | 8 × 3, float64 | 152.1 | 142.1 | 1.07× faster |
| Arguments: array copy | 8 × 3, float64 | 152.2 | 142.1 | 1.07× faster |
| Array method: tobytes | 3 elements | 90.6 | 82.6 | 1.10× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,104.0 | 1,004.0 | 1.10× faster |
| Array method: tolist.rows | 3 × 3 float64 | 190.4 | 169.4 | 1.12× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 903.0 | 803.0 | 1.12× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 903.0 | 803.0 | 1.12× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 903.0 | 803.0 | 1.12× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 903.0 | 802.0 | 1.13× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,304.5 | 1,154.0 | 1.13× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 56,015.5 | 49,471.4 | 1.13× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 124.1 | 109.2 | 1.14× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,187.7 | 1,044.7 | 1.14× faster |
| Array method: transpose | 3 elements | 180.9 | 156.0 | 1.16× faster |
| Array protocol: reversed | 3 int64 elements | 250.4 | 214.7 | 1.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,405.0 | 1,204.0 | 1.17× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,405.0 | 1,204.0 | 1.17× faster |
| Array method: transpose | 1,024 elements | 184.4 | 158.0 | 1.17× faster |
| Output reuse: isnan | 512 × 3, float64 | 431.3 | 365.3 | 1.18× faster |
| Arguments: astype copy | 512 × 3, float64 | 192.9 | 162.4 | 1.19× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 953.0 | 802.0 | 1.19× faster |
| Array method: reshape | 1,024 elements | 156.7 | 131.7 | 1.19× faster |
| Output reuse: isfinite | 512 × 3, float64 | 405.9 | 339.9 | 1.19× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,204.0 | 1,003.0 | 1.20× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,204.0 | 1,003.0 | 1.20× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,204.0 | 1,003.0 | 1.20× faster |
| Output reuse: degrees | 8 × 3, float64 | 294.3 | 243.6 | 1.21× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,455.0 | 1,204.0 | 1.21× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,104.0 | 903.0 | 1.22× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,107.0 | 1,706.0 | 1.24× faster |
| Arguments: bincount weights | 8 elements | 365.2 | 294.3 | 1.24× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,003.0 | 803.0 | 1.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,003.0 | 803.0 | 1.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,004.0 | 803.0 | 1.25× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,004.0 | 803.0 | 1.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,003.0 | 802.0 | 1.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,003.0 | 802.0 | 1.25× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 1,003.0 | 802.0 | 1.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,254.5 | 1,003.0 | 1.25× faster |
| Output reuse: sqrt | 512 × 3, float64 | 720.5 | 568.3 | 1.27× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,405.0 | 1,104.0 | 1.27× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 903.0 | 703.0 | 1.28× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 639.0 | 497.3 | 1.28× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 903.0 | 702.5 | 1.29× faster |
| Arguments: asarray copy | 512 × 3, float64 | 182.6 | 142.0 | 1.29× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 903.0 | 702.0 | 1.29× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 720.6 | 558.2 | 1.29× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,110.0 | 2,408.0 | 1.29× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,110.0 | 2,408.0 | 1.29× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,104.0 | 853.0 | 1.29× faster |
| Output reuse: square | 512 × 3, float64 | 446.6 | 345.0 | 1.29× faster |
| in-place mod | 1,024 elements | 2,232.0 | 1,724.0 | 1.29× faster |
| Output reuse: add | 512 × 3, float64 | 593.7 | 456.7 | 1.30× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,304.0 | 1,003.0 | 1.30× faster |
| Array method: ravel | 1,024 elements | 107.4 | 82.3 | 1.30× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,136.6 | 862.6 | 1.32× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,364.5 | 3,311.0 | 1.32× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 5,568.5 | 4,214.0 | 1.32× faster |
| zeros | 1,024 elements | 182.2 | 137.8 | 1.32× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,160.1 | 872.5 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 802.0 | 602.0 | 1.33× faster |
| in-place power | 1,024 elements | 1,217.0 | 913.0 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 802.5 | 602.0 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 802.5 | 602.0 | 1.33× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,204.0 | 903.0 | 1.33× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,204.0 | 903.0 | 1.33× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,204.0 | 903.0 | 1.33× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,204.0 | 903.0 | 1.33× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,204.0 | 903.0 | 1.33× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,204.0 | 903.0 | 1.33× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,204.0 | 903.0 | 1.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,204.0 | 903.0 | 1.33× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,204.0 | 903.0 | 1.33× faster |
| in-place power | 3 elements | 811.0 | 608.0 | 1.33× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,606.0 | 1,204.0 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 803.0 | 602.0 | 1.33× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,204.0 | 902.0 | 1.33× faster |
| flip | 3 elements | 332.9 | 249.2 | 1.34× faster |
| Output reuse: isinf | 512 × 3, float64 | 492.2 | 365.4 | 1.35× faster |
| atleast 1d | 1,024 elements | 176.4 | 130.6 | 1.35× faster |
| Array method: ravel | 3 elements | 111.6 | 82.1 | 1.36× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,412.0 | 2,508.0 | 1.36× faster |
| Array method: reshape | 3 elements | 157.2 | 115.5 | 1.36× faster |
| iterable | 1,024 elements | 95.7 | 70.3 | 1.36× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 8,528.0 | 6,220.5 | 1.37× faster |
| minimum | 1,024 elements | 433.8 | 316.2 | 1.37× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,103.0 | 803.0 | 1.37× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,104.0 | 803.0 | 1.37× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,104.0 | 803.0 | 1.37× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,104.0 | 803.0 | 1.37× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,104.0 | 803.0 | 1.37× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,104.0 | 803.0 | 1.37× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,104.0 | 803.0 | 1.37× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,104.0 | 802.0 | 1.38× faster |
| nvarray | 3 elements | 110.0 | 79.9 | 1.38× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,358.0 | 1,706.0 | 1.38× faster |
| Output reuse: logical not | 512 × 3, float64 | 842.3 | 608.9 | 1.38× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,806.0 | 1,304.0 | 1.38× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 903.0 | 652.0 | 1.38× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,254.0 | 903.0 | 1.39× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,227.5 | 5,920.0 | 1.39× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,211.0 | 2,308.0 | 1.39× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 426.2 | 304.5 | 1.40× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,053.5 | 752.5 | 1.40× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,107.0 | 1,505.0 | 1.40× faster |
| maximum | 1,024 elements | 440.5 | 314.5 | 1.40× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,405.0 | 1,003.0 | 1.40× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 8,327.5 | 5,919.0 | 1.41× faster |
| atleast 1d | 3 elements | 178.4 | 126.6 | 1.41× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,204.0 | 853.0 | 1.41× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,204.0 | 853.0 | 1.41× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,408.0 | 1,705.5 | 1.41× faster |
| flip | 1,024 elements | 350.8 | 248.2 | 1.41× faster |
| Output reuse: logical not | 8 × 3, float64 | 294.3 | 208.1 | 1.41× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 634.0 | 446.5 | 1.42× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,708.5 | 1,906.0 | 1.42× faster |
| Output reuse: subtract | 512 × 3, float64 | 649.4 | 456.7 | 1.42× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,565.5 | 5,312.6 | 1.42× faster |
| empty | 1,024 elements | 147.4 | 103.4 | 1.43× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,003.0 | 703.0 | 1.43× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,003.0 | 703.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,003.5 | 703.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,003.0 | 702.5 | 1.43× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 1,003.0 | 702.5 | 1.43× faster |
| in-place floor divide | 3 elements | 1,014.0 | 710.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,003.0 | 702.0 | 1.43× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 1,003.0 | 702.0 | 1.43× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,004.0 | 702.0 | 1.43× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 11,479.3 | 8,022.5 | 1.43× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,308.1 | 1,605.0 | 1.44× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,154.0 | 802.0 | 1.44× faster |
| true divide | 1,024 elements | 454.8 | 316.0 | 1.44× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,529.0 | 5,920.0 | 1.44× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,304.0 | 903.0 | 1.44× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,304.0 | 903.0 | 1.44× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,304.0 | 903.0 | 1.44× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,304.0 | 903.0 | 1.44× faster |
| divide | 1,024 elements | 450.7 | 312.0 | 1.44× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,304.5 | 903.0 | 1.44× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,304.5 | 903.0 | 1.44× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,304.5 | 903.0 | 1.44× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,573.1 | 1,780.4 | 1.45× faster |
| Output reuse: signbit | 8 × 3, float64 | 279.1 | 192.8 | 1.45× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,108.0 | 1,455.0 | 1.45× faster |
| Output reuse: radians | 8 × 3, float64 | 294.3 | 203.0 | 1.45× faster |
| where(condition): 1d | 8 elements | 291.0 | 200.6 | 1.45× faster |
| empty | 3 elements | 115.1 | 79.3 | 1.45× faster |
| random.seed | seed value | 1,175.0 | 808.6 | 1.45× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,210.0 | 2,207.0 | 1.45× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,755.5 | 1,204.0 | 1.46× faster |
| arange | 1,024 elements | 574.5 | 393.9 | 1.46× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,104.0 | 752.5 | 1.47× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,104.0 | 752.5 | 1.47× faster |
| Output reuse: signbit | 512 × 3, float64 | 446.6 | 304.4 | 1.47× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,254.0 | 853.0 | 1.47× faster |
| isinf | 1,024 elements | 312.9 | 212.8 | 1.47× faster |
| copysign | 3 elements | 223.7 | 152.0 | 1.47× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,405.0 | 953.5 | 1.47× faster |
| var | 3 elements | 4,382.1 | 2,970.9 | 1.48× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 10,234.0 | 6,923.0 | 1.48× faster |
| isnan | 1,024 elements | 312.4 | 211.3 | 1.48× faster |
| var | 1,024 elements | 5,133.6 | 3,469.2 | 1.48× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 11,915.8 | 8,042.5 | 1.48× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 842.3 | 568.3 | 1.48× faster |
| zeros | 3 elements | 121.1 | 81.7 | 1.48× faster |
| sqrt out | 512 elements | 431.5 | 290.9 | 1.48× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,616.0 | 3,110.0 | 1.48× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,766.0 | 3,211.0 | 1.48× faster |
| unique | 1,024 elements | 8,135.3 | 5,450.4 | 1.49× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,202.2 | 1,471.5 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 903.0 | 602.5 | 1.50× faster |
| Arguments: transpose axes | 8 × 3, float64 | 395.6 | 263.9 | 1.50× faster |
| in-place bitwise xor | 3 elements | 913.0 | 609.0 | 1.50× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,204.0 | 803.0 | 1.50× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,204.0 | 803.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,204.0 | 803.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,204.0 | 803.0 | 1.50× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,204.0 | 803.0 | 1.50× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,204.0 | 803.0 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,204.0 | 803.0 | 1.50× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,204.0 | 803.0 | 1.50× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,204.0 | 803.0 | 1.50× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,204.0 | 803.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,204.0 | 803.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,204.0 | 803.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,204.0 | 803.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,204.0 | 803.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,204.0 | 803.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,204.0 | 803.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,204.0 | 803.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,204.0 | 803.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,204.0 | 803.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,204.0 | 803.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,204.0 | 803.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,204.0 | 803.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,107.0 | 1,405.0 | 1.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,107.0 | 1,405.0 | 1.50× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,053.5 | 702.5 | 1.50× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,611.5 | 2,408.0 | 1.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,408.0 | 1,605.5 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,354.5 | 903.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 903.0 | 602.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 903.0 | 602.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 903.0 | 602.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 903.0 | 602.0 | 1.50× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 903.0 | 602.0 | 1.50× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 903.0 | 602.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 903.0 | 602.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 903.0 | 602.0 | 1.50× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,096.0 | 730.6 | 1.50× faster |
| Output reuse: equal | 512 × 3, float64 | 548.0 | 365.3 | 1.50× faster |
| Output reuse: less | 512 × 3, float64 | 548.0 | 365.3 | 1.50× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,204.0 | 802.5 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,204.0 | 802.5 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,204.0 | 802.5 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,108.0 | 1,405.0 | 1.50× faster |
| count nonzero | 1,024 elements | 462.9 | 308.5 | 1.50× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,505.0 | 1,003.0 | 1.50× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,204.0 | 802.0 | 1.50× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,204.0 | 802.0 | 1.50× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,204.0 | 802.0 | 1.50× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,204.0 | 802.0 | 1.50× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,204.0 | 802.0 | 1.50× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,204.0 | 802.0 | 1.50× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 1,204.0 | 802.0 | 1.50× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,204.0 | 802.0 | 1.50× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,204.0 | 802.0 | 1.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,204.0 | 802.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,205.0 | 802.0 | 1.50× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 720.5 | 477.0 | 1.51× faster |
| Output reuse: multiply | 512 × 3, float64 | 690.1 | 456.7 | 1.51× faster |
| Arguments: astype dtype | 8 × 3, float64 | 253.5 | 167.4 | 1.51× faster |
| integer floor divide | 1,024 elements, int64 | 1,103.3 | 727.9 | 1.52× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,245.8 | 4,779.8 | 1.52× faster |
| fmax | 3 elements | 234.2 | 154.0 | 1.52× faster |
| add | 1,024 elements | 428.0 | 280.9 | 1.52× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 12,216.9 | 8,017.5 | 1.52× faster |
| frombuffer.writable | 3 elements | 157.5 | 103.2 | 1.53× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,910.0 | 1,906.5 | 1.53× faster |
| Output reuse: less equal | 512 × 3, float64 | 558.1 | 365.3 | 1.53× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,304.0 | 853.0 | 1.53× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,304.0 | 853.0 | 1.53× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,304.5 | 853.0 | 1.53× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,609.0 | 1,705.5 | 1.53× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,729.5 | 2,435.6 | 1.53× faster |
| squeeze | 1 × 3 | 233.7 | 152.5 | 1.53× faster |
| nvarray | 1,024 elements | 181.6 | 118.3 | 1.54× faster |
| deg2rad | 3 elements | 186.3 | 120.8 | 1.54× faster |
| Output reuse: arctan | 8 × 3, float64 | 345.0 | 223.3 | 1.55× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 8,528.5 | 5,518.0 | 1.55× faster |
| Output reuse: greater | 512 × 3, float64 | 558.1 | 360.3 | 1.55× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,959.5 | 1,907.0 | 1.55× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 10,134.0 | 6,521.0 | 1.55× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,404.0 | 903.0 | 1.55× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,404.0 | 903.0 | 1.55× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,404.5 | 903.0 | 1.56× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,405.0 | 903.0 | 1.56× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,405.0 | 903.0 | 1.56× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,405.0 | 903.0 | 1.56× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,405.0 | 903.0 | 1.56× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,405.0 | 903.0 | 1.56× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,405.0 | 903.0 | 1.56× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,405.0 | 903.0 | 1.56× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,405.0 | 903.0 | 1.56× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,405.0 | 903.0 | 1.56× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,405.0 | 903.0 | 1.56× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,405.0 | 903.0 | 1.56× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,107.0 | 1,354.0 | 1.56× faster |
| Arguments: transpose axes | 512 × 3, float64 | 410.8 | 263.9 | 1.56× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 821.6 | 527.7 | 1.56× faster |
| in-place bitwise and | 1,024 elements | 1,420.0 | 912.0 | 1.56× faster |
| pow | 1,024 elements | 6,731.6 | 4,315.8 | 1.56× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,254.0 | 803.0 | 1.56× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,254.0 | 803.0 | 1.56× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,254.5 | 803.0 | 1.56× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,254.5 | 803.0 | 1.56× faster |
| floor divide | 1,024 elements | 4,438.1 | 2,840.8 | 1.56× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,254.0 | 802.5 | 1.56× faster |
| Output reuse: arccos | 8 × 3, float64 | 365.3 | 233.4 | 1.57× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 350.0 | 223.2 | 1.57× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,103.0 | 703.0 | 1.57× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,104.0 | 703.0 | 1.57× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,104.0 | 703.0 | 1.57× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,104.0 | 703.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,104.0 | 703.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,104.0 | 703.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,104.0 | 703.0 | 1.57× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,104.0 | 703.0 | 1.57× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 334.7 | 213.1 | 1.57× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,311.0 | 2,107.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,104.0 | 702.5 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,104.0 | 702.5 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,104.0 | 702.5 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,104.0 | 702.5 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,104.0 | 702.5 | 1.57× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,208.0 | 1,405.0 | 1.57× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,208.0 | 1,405.0 | 1.57× faster |
| in-place mod | 3 elements | 1,116.0 | 710.0 | 1.57× faster |
| iterable | 3 elements | 112.1 | 71.3 | 1.57× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,104.0 | 702.0 | 1.57× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,104.0 | 702.0 | 1.57× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,104.0 | 702.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,104.0 | 702.0 | 1.57× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,999.0 | 9,532.0 | 1.57× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,010.0 | 1,906.0 | 1.58× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,010.0 | 1,906.0 | 1.58× faster |
| operator.divmod | 1,024 elements | 1,790.8 | 1,132.4 | 1.58× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 10,635.5 | 6,722.5 | 1.58× faster |
| multiply | 1,024 elements | 438.9 | 277.4 | 1.58× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 953.0 | 602.0 | 1.58× faster |
| bitwise xor | 1,024 elements | 415.9 | 262.7 | 1.58× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,812.5 | 2,408.1 | 1.58× faster |
| Arguments: astype dtype | 512 × 3, float64 | 618.7 | 390.6 | 1.58× faster |
| in-place right shift | 3 elements | 963.5 | 608.0 | 1.58× faster |
| rint | 3 elements | 198.3 | 125.1 | 1.59× faster |
| array | 3 elements | 215.9 | 136.0 | 1.59× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,709.0 | 1,706.0 | 1.59× faster |
| arcsinh | 3 elements | 224.7 | 141.5 | 1.59× faster |
| frombuffer | 3 elements | 189.4 | 119.1 | 1.59× faster |
| random.rand | 1,024 elements | 3,753.4 | 2,359.0 | 1.59× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,913.0 | 2,458.5 | 1.59× faster |
| around.decimals | 1,024 elements | 1,990.3 | 1,249.3 | 1.59× faster |
| Output reuse: floor | 512 × 3, float64 | 517.5 | 324.7 | 1.59× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,642.8 | 2,912.5 | 1.59× faster |
| frombuffer | 1,024 elements | 189.9 | 119.1 | 1.59× faster |
| integer divmod | 1,024 elements, int64 | 1,827.8 | 1,142.5 | 1.60× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,204.0 | 752.5 | 1.60× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,204.0 | 752.5 | 1.60× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,204.0 | 752.5 | 1.60× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,204.0 | 752.5 | 1.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,204.0 | 752.5 | 1.60× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,605.9 | 1,003.0 | 1.60× faster |
| operator.floordiv | 1,024 elements | 1,126.3 | 703.0 | 1.60× faster |
| Output reuse: negative | 512 × 3, float64 | 537.9 | 334.9 | 1.61× faster |
| Output reuse: square | 8 × 3, float64 | 294.3 | 182.6 | 1.61× faster |
| Output reuse: fmin | 512 × 3, float64 | 761.1 | 471.9 | 1.61× faster |
| signbit | 1,024 elements | 283.0 | 175.4 | 1.61× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,107.0 | 1,304.0 | 1.62× faster |
| integer subtract | 1,024 elements, int64 | 437.0 | 270.4 | 1.62× faster |
| take | 1,024 elements | 1,313.1 | 811.8 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,411.0 | 2,107.0 | 1.62× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,706.0 | 1,053.5 | 1.62× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,304.0 | 803.0 | 1.62× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,304.0 | 803.0 | 1.62× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,304.0 | 803.0 | 1.62× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,304.0 | 803.0 | 1.62× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,304.0 | 803.0 | 1.62× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,304.0 | 803.0 | 1.62× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,304.0 | 803.0 | 1.62× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,304.0 | 803.0 | 1.62× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,304.0 | 803.0 | 1.62× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,304.0 | 803.0 | 1.62× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,304.0 | 803.0 | 1.62× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,304.0 | 803.0 | 1.62× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,304.0 | 803.0 | 1.62× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,304.0 | 803.0 | 1.62× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,304.0 | 803.0 | 1.62× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,304.0 | 803.0 | 1.62× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,304.0 | 803.0 | 1.62× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,304.5 | 803.0 | 1.62× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,304.5 | 803.0 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,261.0 | 2,007.0 | 1.62× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,174.0 | 722.5 | 1.62× faster |
| Output reuse: round | 512 × 3, float64 | 857.5 | 527.7 | 1.62× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,305.0 | 803.0 | 1.63× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,305.0 | 803.0 | 1.63× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,305.0 | 803.0 | 1.63× faster |
| Output reuse: invert | 512 × 3, int64 | 527.7 | 324.7 | 1.63× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,304.0 | 802.0 | 1.63× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,304.0 | 802.0 | 1.63× faster |
| log2 | 3 elements | 202.8 | 124.6 | 1.63× faster |
| integer greater equal | 1,024 elements, int64 | 381.4 | 234.1 | 1.63× faster |
| add | 3 elements | 235.6 | 144.6 | 1.63× faster |
| Output reuse: ceil | 512 × 3, float64 | 446.5 | 274.0 | 1.63× faster |
| Output reuse: arctan | 512 × 3, float64 | 4,830.6 | 2,963.3 | 1.63× faster |
| integer less | 1,024 elements, int64 | 385.5 | 236.3 | 1.63× faster |
| integer greater | 1,024 elements, int64 | 362.0 | 221.5 | 1.63× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 365.1 | 223.3 | 1.64× faster |
| integer multiply | 1,024 elements, int64 | 576.2 | 352.4 | 1.64× faster |
| Output reuse: arcsin | 8 × 3, float64 | 365.3 | 223.3 | 1.64× faster |
| integer equal | 1,024 elements, int64 | 383.4 | 234.3 | 1.64× faster |
| arctan | 3 elements | 205.8 | 125.6 | 1.64× faster |
| Output reuse: not equal | 512 × 3, float64 | 598.7 | 365.3 | 1.64× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,227.5 | 5,017.0 | 1.64× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,154.0 | 703.0 | 1.64× faster |
| fmax | 1,024 elements | 422.1 | 257.1 | 1.64× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,308.0 | 1,405.0 | 1.64× faster |
| Output reuse: divide | 512 × 3, float64 | 750.9 | 456.7 | 1.64× faster |
| arctan | 1,024 elements | 3,226.1 | 1,960.4 | 1.65× faster |
| Output reuse: ceil | 8 × 3, float64 | 284.1 | 172.5 | 1.65× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,810.0 | 1,706.0 | 1.65× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,405.0 | 853.0 | 1.65× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,405.0 | 853.0 | 1.65× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,809.0 | 1,705.0 | 1.65× faster |
| arcsinh | 1,024 elements | 6,206.0 | 3,766.7 | 1.65× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 10,434.0 | 6,321.0 | 1.65× faster |
| signbit | 3 elements | 200.8 | 121.6 | 1.65× faster |
| radians | 3 elements | 204.4 | 123.7 | 1.65× faster |
| Array protocol: unpickle | 3 int64 elements | 2,370.6 | 1,431.3 | 1.66× faster |
| Array method: astype | 1,024 elements | 426.6 | 257.3 | 1.66× faster |
| pow | 3 elements | 252.2 | 152.0 | 1.66× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 8,327.0 | 5,017.0 | 1.66× faster |
| logical xor | 1,024 elements | 856.0 | 515.1 | 1.66× faster |
| equal | 1,024 elements | 393.6 | 236.8 | 1.66× faster |
| less | 1,024 elements | 395.0 | 237.4 | 1.66× faster |
| less equal | 1,024 elements | 394.6 | 236.9 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 1,003.0 | 602.0 | 1.67× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,508.0 | 1,505.0 | 1.67× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,010.0 | 1,806.0 | 1.67× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 3,010.0 | 1,806.0 | 1.67× faster |
| sin out | 8 elements | 301.0 | 180.6 | 1.67× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,010.0 | 1,806.0 | 1.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,254.5 | 752.5 | 1.67× faster |
| in-place bitwise or | 3 elements | 1,014.0 | 608.0 | 1.67× faster |
| in-place left shift | 3 elements | 1,014.0 | 608.0 | 1.67× faster |
| squeeze | 1 × 16 × 64 | 202.8 | 121.6 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,004.0 | 602.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,004.0 | 602.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,004.0 | 602.0 | 1.67× faster |
| isfinite | 1,024 elements | 303.5 | 181.9 | 1.67× faster |
| round.decimals | 1,024 elements | 1,994.2 | 1,195.0 | 1.67× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 8,378.0 | 5,017.0 | 1.67× faster |
| square | 3 elements | 200.3 | 119.6 | 1.67× faster |
| Arguments: sort descending | 512 × 3, float64 | 7,058.1 | 4,211.5 | 1.68× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,608.0 | 1,555.0 | 1.68× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,609.0 | 1,555.0 | 1.68× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,933.0 | 5,920.0 | 1.68× faster |
| trunc | 3 elements | 242.7 | 144.5 | 1.68× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,856.5 | 1,104.0 | 1.68× faster |
| subtract | 3 elements | 238.6 | 141.7 | 1.68× faster |
| greater | 1,024 elements | 396.0 | 235.0 | 1.69× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 436.4 | 258.8 | 1.69× faster |
| Arguments: tobytes order | 8 × 3, float64 | 273.9 | 162.4 | 1.69× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,354.5 | 803.0 | 1.69× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,709.0 | 1,605.0 | 1.69× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,709.0 | 1,605.0 | 1.69× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,709.0 | 1,605.0 | 1.69× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,709.0 | 1,605.0 | 1.69× faster |
| Array method: copy | 1,024 elements | 309.5 | 183.1 | 1.69× faster |
| log1p | 3 elements | 220.8 | 130.6 | 1.69× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 8,227.0 | 4,866.0 | 1.69× faster |
| fabs | 3 elements | 199.8 | 118.1 | 1.69× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,060.0 | 1,806.0 | 1.69× faster |
| fmin.different | 1,024 elements | 416.6 | 245.7 | 1.70× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,809.0 | 1,655.0 | 1.70× faster |
| vecdot | 1,024 elements | 725.0 | 426.6 | 1.70× faster |
| Output reuse: log | 8 × 3, float64 | 345.0 | 203.0 | 1.70× faster |
| Array method: copy | 3 elements | 164.2 | 96.6 | 1.70× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,705.0 | 1,003.0 | 1.70× faster |
| power | 1,024 elements | 6,524.5 | 3,828.6 | 1.70× faster |
| bitwise and | 1,024 elements | 463.6 | 272.0 | 1.70× faster |
| Output reuse: sign | 8 × 3, float64 | 294.3 | 172.6 | 1.71× faster |
| integer operator.greater equal | 1,024 elements, int64 | 403.0 | 236.3 | 1.71× faster |
| multiply | 3 elements | 238.6 | 139.6 | 1.71× faster |
| Array method: flatten | 1,024 elements | 312.8 | 183.0 | 1.71× faster |
| Array method: flatten | 3 elements | 166.5 | 97.3 | 1.71× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,204.0 | 703.0 | 1.71× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,204.0 | 703.0 | 1.71× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,204.0 | 703.0 | 1.71× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,204.0 | 703.0 | 1.71× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,204.0 | 703.0 | 1.71× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,204.0 | 703.0 | 1.71× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,204.0 | 703.0 | 1.71× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,204.0 | 703.0 | 1.71× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,204.0 | 703.0 | 1.71× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,204.0 | 703.0 | 1.71× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,204.0 | 703.0 | 1.71× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,204.0 | 703.0 | 1.71× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,204.0 | 703.0 | 1.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,204.0 | 703.0 | 1.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,204.0 | 703.0 | 1.71× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,544.0 | 3,236.1 | 1.71× faster |
| integer operator.equal | 1,024 elements, int64 | 399.5 | 233.1 | 1.71× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,204.0 | 702.5 | 1.71× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,204.0 | 702.5 | 1.71× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,204.0 | 702.5 | 1.71× faster |
| Output reuse: divmod | 8 × 3, float64 | 852.4 | 497.3 | 1.71× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,204.0 | 702.0 | 1.72× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,408.0 | 1,404.0 | 1.72× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,204.0 | 702.0 | 1.72× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,408.0 | 1,404.0 | 1.72× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,204.0 | 702.0 | 1.72× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,204.0 | 702.0 | 1.72× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,204.0 | 702.0 | 1.72× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,204.0 | 702.0 | 1.72× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 522.3 | 304.5 | 1.72× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,759.5 | 1,606.0 | 1.72× faster |
| bitwise or | 1,024 elements | 462.5 | 268.8 | 1.72× faster |
| atleast 2d | 3 elements | 331.9 | 192.8 | 1.72× faster |
| integer operator.multiply | 1,024 elements, int64 | 603.9 | 350.7 | 1.72× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,127.0 | 4,716.0 | 1.72× faster |
| sqrt | 1,024 elements | 591.7 | 343.1 | 1.72× faster |
| rad2deg | 3 elements | 217.3 | 125.9 | 1.73× faster |
| Output reuse: expm1 | 8 × 3, float64 | 421.1 | 243.6 | 1.73× faster |
| integer operator.subtract | 1,024 elements, int64 | 471.8 | 272.9 | 1.73× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 8,177.0 | 4,716.0 | 1.73× faster |
| integer operator.less equal | 1,024 elements, int64 | 410.7 | 236.6 | 1.74× faster |
| concatenate | 1,024 elements | 598.0 | 344.3 | 1.74× faster |
| Output reuse: invert | 8 × 3, int64 | 334.9 | 192.8 | 1.74× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,311.0 | 1,906.0 | 1.74× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,311.0 | 1,906.0 | 1.74× faster |
| fmin | 1,024 elements | 425.1 | 244.7 | 1.74× faster |
| integer operator.less | 1,024 elements, int64 | 411.4 | 236.8 | 1.74× faster |
| indices | 32 × 32 | 2,227.5 | 1,279.2 | 1.74× faster |
| Output reuse: concatenate | 8 × 3, float64 | 619.0 | 355.2 | 1.74× faster |
| Output reuse: fmax | 512 × 3, float64 | 761.1 | 436.4 | 1.74× faster |
| bincount | 3 elements | 240.7 | 138.0 | 1.74× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,848.8 | 2,206.2 | 1.74× faster |
| fromiter | 3 elements | 427.2 | 244.8 | 1.75× faster |
| integer not equal | 1,024 elements, int64 | 411.5 | 235.6 | 1.75× faster |
| Arguments: fromiter count | 8 Python integers | 532.5 | 304.5 | 1.75× faster |
| sqrt out | 8 elements | 280.9 | 160.6 | 1.75× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,404.0 | 802.5 | 1.75× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,405.0 | 803.0 | 1.75× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,405.0 | 803.0 | 1.75× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,405.0 | 803.0 | 1.75× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,405.0 | 803.0 | 1.75× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,405.0 | 803.0 | 1.75× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,405.0 | 803.0 | 1.75× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,405.0 | 803.0 | 1.75× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,405.0 | 803.0 | 1.75× faster |
| in-place left shift | 1,024 elements | 1,420.0 | 811.5 | 1.75× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,512.0 | 2,007.0 | 1.75× faster |
| Output reuse: negative | 8 × 3, float64 | 284.2 | 162.4 | 1.75× faster |
| Output reuse: floor | 8 × 3, float64 | 284.2 | 162.4 | 1.75× faster |
| Output reuse: isnan | 8 × 3, float64 | 284.2 | 162.4 | 1.75× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,214.0 | 2,408.0 | 1.75× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,107.0 | 1,204.0 | 1.75× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,809.0 | 1,605.0 | 1.75× faster |
| Output reuse: tan | 8 × 3, float64 | 355.2 | 202.9 | 1.75× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,404.0 | 802.0 | 1.75× faster |
| Output reuse: rint | 8 × 3, float64 | 284.2 | 162.3 | 1.75× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,404.5 | 802.0 | 1.75× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,405.0 | 802.0 | 1.75× faster |
| square | 1,024 elements | 332.4 | 189.4 | 1.76× faster |
| integer less equal | 1,024 elements, int64 | 402.1 | 228.9 | 1.76× faster |
| integer operator.greater | 1,024 elements, int64 | 410.9 | 233.9 | 1.76× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 553.1 | 314.6 | 1.76× faster |
| ndim | 1,024 elements | 159.5 | 90.7 | 1.76× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 18,360.5 | 10,435.0 | 1.76× faster |
| Arguments: bincount weights | 512 elements | 928.5 | 527.7 | 1.76× faster |
| Arguments: empty like shape | 8 × 3, float64 | 375.3 | 213.1 | 1.76× faster |
| greater equal | 1,024 elements | 402.3 | 228.2 | 1.76× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 9,133.4 | 5,175.6 | 1.76× faster |
| mod | 3 elements | 246.9 | 139.3 | 1.77× faster |
| trunc | 1,024 elements | 393.2 | 221.7 | 1.77× faster |
| Output reuse: greater equal | 512 × 3, float64 | 558.1 | 314.6 | 1.77× faster |
| float64 | scalar 3 | 125.6 | 70.8 | 1.77× faster |
| not equal | 1,024 elements | 427.9 | 240.4 | 1.78× faster |
| Output reuse: cos | 8 × 3, float64 | 416.1 | 233.4 | 1.78× faster |
| fmin | 3 elements | 270.1 | 151.5 | 1.78× faster |
| empty like | 3 elements | 173.4 | 97.2 | 1.78× faster |
| Output reuse: rint | 512 × 3, float64 | 507.4 | 284.1 | 1.79× faster |
| 2D vector component-wise multiplication | pre-existing rows | 234.9 | 131.5 | 1.79× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,411.0 | 1,906.5 | 1.79× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,411.0 | 1,906.0 | 1.79× faster |
| Array method: all | 1,024 elements | 727.4 | 406.2 | 1.79× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,157.0 | 1,204.0 | 1.79× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,725.9 | 963.3 | 1.79× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,608.0 | 1,455.0 | 1.79× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 10,535.0 | 5,869.5 | 1.79× faster |
| frombuffer.writable | 1,024 elements | 185.4 | 103.2 | 1.80× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,410.0 | 8,575.3 | 1.80× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 8,478.0 | 4,715.0 | 1.80× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,611.0 | 2,007.0 | 1.80× faster |
| where(condition): 2d | 8 × 2 | 451.5 | 250.9 | 1.80× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,709.0 | 1,505.0 | 1.80× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,709.0 | 1,505.0 | 1.80× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,709.0 | 1,505.0 | 1.80× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,709.0 | 1,505.0 | 1.80× faster |
| sinh | 3 elements | 250.2 | 139.0 | 1.80× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,933.0 | 5,518.0 | 1.80× faster |
| Output reuse: sin | 8 × 3, float64 | 365.3 | 202.9 | 1.80× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 480.2 | 266.7 | 1.80× faster |
| float64 | scalar 1,024 | 126.6 | 70.3 | 1.80× faster |
| Output reuse: trunc | 512 × 3, float64 | 512.4 | 284.1 | 1.80× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,358.0 | 1,305.0 | 1.81× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,810.0 | 1,555.0 | 1.81× faster |
| operator.xor | 1,024 elements | 466.6 | 258.2 | 1.81× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,850.0 | 3,231.1 | 1.81× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,632.0 | 5,318.0 | 1.81× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,910.0 | 1,605.9 | 1.81× faster |
| Output reuse: positive | 8 × 3, float64 | 294.3 | 162.4 | 1.81× faster |
| Output reuse: trunc | 8 × 3, float64 | 294.3 | 162.4 | 1.81× faster |
| Output reuse: isfinite | 8 × 3, float64 | 294.3 | 162.4 | 1.81× faster |
| Output reuse: fabs | 8 × 3, float64 | 294.3 | 162.4 | 1.81× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,909.0 | 1,605.0 | 1.81× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,824.3 | 4,307.8 | 1.82× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,010.0 | 1,655.5 | 1.82× faster |
| Output reuse: sinh | 8 × 3, float64 | 406.0 | 223.3 | 1.82× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 10,033.0 | 5,518.0 | 1.82× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 479.5 | 263.6 | 1.82× faster |
| Output reuse: abs | 512 × 3, float64 | 517.6 | 284.1 | 1.82× faster |
| Array method: min | 1,024 elements | 438.6 | 240.6 | 1.82× faster |
| log10 | 3 elements | 205.3 | 112.6 | 1.82× faster |
| remainder | 3 elements | 252.5 | 138.4 | 1.82× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,214.0 | 2,307.0 | 1.83× faster |
| 2D vector addition | pre-existing rows | 243.8 | 133.4 | 1.83× faster |
| 3D vector component-wise multiplication | pre-existing rows | 242.3 | 132.4 | 1.83× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 1,104.0 | 602.5 | 1.83× faster |
| in-place bitwise and | 3 elements | 1,116.0 | 609.0 | 1.83× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,759.0 | 1,505.0 | 1.83× faster |
| Output reuse: floor divide | 8 × 3, float64 | 558.2 | 304.4 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,104.0 | 602.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,104.0 | 602.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,104.0 | 602.0 | 1.83× faster |
| Output reuse: sign | 512 × 3, float64 | 1,014.9 | 553.1 | 1.83× faster |
| diagonal | 32 × 32 | 505.8 | 275.6 | 1.84× faster |
| arcsin | 1,024 elements | 3,979.0 | 2,167.2 | 1.84× faster |
| expm1 | 3 elements | 236.2 | 128.6 | 1.84× faster |
| Output reuse: expm1 | 512 × 3, float64 | 5,074.1 | 2,760.3 | 1.84× faster |
| concatenate | 3 elements | 336.4 | 182.4 | 1.84× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,408.0 | 1,305.0 | 1.85× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,408.0 | 1,305.0 | 1.85× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,408.0 | 1,305.0 | 1.85× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,408.0 | 1,305.0 | 1.85× faster |
| random.uniform | 1,024 elements | 4,649.2 | 2,518.0 | 1.85× faster |
| integer add | 1,024 elements, int64 | 437.4 | 236.8 | 1.85× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,629.0 | 4,665.5 | 1.85× faster |
| log | 3 elements | 201.8 | 109.1 | 1.85× faster |
| in-place floor divide | 1,024 elements | 1,876.5 | 1,014.0 | 1.85× faster |
| Output reuse: tan | 512 × 3, float64 | 5,053.8 | 2,729.9 | 1.85× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 903.2 | 487.1 | 1.85× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,304.0 | 703.0 | 1.85× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,304.5 | 703.0 | 1.86× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,304.0 | 702.5 | 1.86× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,609.0 | 1,405.0 | 1.86× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,609.0 | 1,405.0 | 1.86× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,304.0 | 702.0 | 1.86× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,304.0 | 702.0 | 1.86× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,304.0 | 702.0 | 1.86× faster |
| in-place bitwise xor | 1,024 elements | 1,319.0 | 710.0 | 1.86× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,608.5 | 1,404.0 | 1.86× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,075.8 | 578.5 | 1.86× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,330.5 | 5,016.0 | 1.86× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 214.0 | 114.8 | 1.86× faster |
| power | 3 elements | 266.1 | 142.7 | 1.86× faster |
| integer add | 3 elements, int64 | 225.3 | 120.8 | 1.87× faster |
| 3D vector subtraction | pre-existing rows | 248.8 | 133.4 | 1.87× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,809.0 | 1,505.0 | 1.87× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,809.0 | 1,505.0 | 1.87× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,404.5 | 752.5 | 1.87× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,405.0 | 752.5 | 1.87× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,405.0 | 752.5 | 1.87× faster |
| in-place bitwise or | 1,024 elements | 1,420.0 | 760.5 | 1.87× faster |
| Output reuse: exp | 512 × 3, float64 | 4,647.9 | 2,486.3 | 1.87× faster |
| degrees | 3 elements | 217.7 | 116.3 | 1.87× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,010.0 | 1,606.0 | 1.87× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,505.0 | 803.0 | 1.87× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,505.0 | 803.0 | 1.87× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,505.0 | 803.0 | 1.87× faster |
| integer operator.not equal | 1,024 elements, int64 | 437.5 | 233.3 | 1.88× faster |
| Arguments: take clip | 512 × 3, float64 | 1,693.8 | 903.2 | 1.88× faster |
| arcsin | 3 elements | 243.2 | 129.6 | 1.88× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,505.0 | 802.0 | 1.88× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 801.3 | 426.2 | 1.88× faster |
| Output reuse: minimum | 512 × 3, float64 | 898.1 | 477.0 | 1.88× faster |
| integer power | 1,024 elements, int64 | 1,280.7 | 679.5 | 1.88× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,458.0 | 1,304.0 | 1.88× faster |
| integer pow | 1,024 elements, int64 | 1,274.6 | 675.2 | 1.89× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,411.0 | 1,806.0 | 1.89× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,706.0 | 903.0 | 1.89× faster |
| integer maximum | 1,024 elements, int64 | 435.5 | 230.5 | 1.89× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,659.0 | 1,405.0 | 1.89× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,659.0 | 1,405.0 | 1.89× faster |
| Output reuse: maximum | 512 × 3, float64 | 903.2 | 476.9 | 1.89× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,612.0 | 1,906.0 | 1.90× faster |
| 2D vector subtraction | pre-existing rows | 249.9 | 131.8 | 1.90× faster |
| Output reuse: arcsin | 512 × 3, float64 | 5,901.2 | 3,110.4 | 1.90× faster |
| Output reuse: log10 | 8 × 3, float64 | 385.7 | 203.0 | 1.90× faster |
| exp | 3 elements | 237.7 | 125.1 | 1.90× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,906.0 | 1,003.0 | 1.90× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,907.0 | 1,003.0 | 1.90× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,907.0 | 1,003.0 | 1.90× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,907.0 | 1,003.0 | 1.90× faster |
| logical xor | 3 elements | 236.9 | 124.3 | 1.91× faster |
| integer minimum | 1,024 elements, int64 | 440.5 | 231.0 | 1.91× faster |
| Output reuse: log1p | 8 × 3, float64 | 426.3 | 223.3 | 1.91× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,214.0 | 2,207.0 | 1.91× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,107.0 | 1,103.0 | 1.91× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,399.8 | 732.5 | 1.91× faster |
| Output reuse: sqrt | 8 × 3, float64 | 329.9 | 172.5 | 1.91× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,030.0 | 4,716.0 | 1.91× faster |
| subtract | 1,024 elements | 438.5 | 229.0 | 1.91× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,307.0 | 1,204.0 | 1.92× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,308.0 | 1,204.0 | 1.92× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,462.0 | 1,806.0 | 1.92× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,308.0 | 1,204.0 | 1.92× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,662.0 | 1,906.0 | 1.92× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,509.0 | 1,304.0 | 1.92× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 18,461.0 | 9,582.0 | 1.93× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,709.0 | 1,405.0 | 1.93× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,708.0 | 1,404.0 | 1.93× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,709.0 | 1,404.0 | 1.93× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,709.0 | 1,404.0 | 1.93× faster |
| divide | 3 elements | 227.7 | 117.9 | 1.93× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,910.0 | 1,505.0 | 1.93× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,020.0 | 3,110.0 | 1.94× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,011.0 | 1,555.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,110.0 | 1,605.5 | 1.94× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,111.0 | 1,606.0 | 1.94× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,110.0 | 1,605.0 | 1.94× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 13,445.0 | 6,923.0 | 1.94× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 10,334.0 | 5,317.0 | 1.94× faster |
| floor divide | 3 elements | 242.8 | 124.9 | 1.94× faster |
| integer subtract | 3 elements, int64 | 225.7 | 116.1 | 1.94× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 10,936.0 | 5,618.5 | 1.95× faster |
| true divide | 3 elements | 234.3 | 120.3 | 1.95× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,956.5 | 1,004.0 | 1.95× faster |
| Output reuse: exp | 8 × 3, float64 | 395.8 | 203.0 | 1.95× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,956.5 | 1,003.0 | 1.95× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,956.5 | 1,003.0 | 1.95× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,956.5 | 1,003.0 | 1.95× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,956.5 | 1,003.0 | 1.95× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,956.5 | 1,003.0 | 1.95× faster |
| Array method: astype | 3 elements | 208.3 | 106.5 | 1.96× faster |
| isnan | 3 elements | 204.8 | 104.6 | 1.96× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,715.0 | 2,408.0 | 1.96× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,632.0 | 4,916.0 | 1.96× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 537.9 | 274.0 | 1.96× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 537.9 | 274.0 | 1.96× faster |
| arctan2 | 3 elements | 250.7 | 127.6 | 1.96× faster |
| logical or | 3 elements | 239.7 | 122.0 | 1.96× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 16,856.0 | 8,578.0 | 1.97× faster |
| operator.divmod | 3 elements | 529.5 | 269.1 | 1.97× faster |
| isinf | 3 elements | 205.3 | 104.2 | 1.97× faster |
| integer divmod | 3 elements, int64 | 511.3 | 259.2 | 1.97× faster |
| integer multiply | 3 elements, int64 | 225.1 | 114.1 | 1.97× faster |
| linalg.norm | 1,024 elements | 1,037.6 | 525.9 | 1.97× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,732.0 | 4,917.0 | 1.98× faster |
| integer operator.add | 1,024 elements, int64 | 474.3 | 239.6 | 1.98× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,933.0 | 5,017.0 | 1.98× faster |
| 3D vector addition | pre-existing rows | 267.0 | 134.7 | 1.98× faster |
| Output reuse: log1p | 512 × 3, float64 | 6,383.2 | 3,217.0 | 1.98× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 342.5 | 172.5 | 1.99× faster |
| atleast 2d | 1,024 elements | 381.2 | 191.4 | 1.99× faster |
| bitwise xor | 3 elements | 235.7 | 118.2 | 1.99× faster |
| abs | 1,024 elements | 357.9 | 179.1 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,405.0 | 703.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,405.0 | 703.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,405.0 | 703.0 | 2.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,007.0 | 1,004.0 | 2.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,207.0 | 1,104.0 | 2.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,404.5 | 702.5 | 2.00× faster |
| Arguments: empty like shape | 512 × 3, float64 | 405.9 | 203.0 | 2.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,113.5 | 2,057.0 | 2.00× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,608.0 | 1,304.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,214.0 | 2,107.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,618.0 | 2,809.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,010.0 | 1,505.0 | 2.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,006.0 | 1,003.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,408.0 | 1,204.0 | 2.00× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,010.0 | 1,505.0 | 2.00× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,609.0 | 1,304.5 | 2.00× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,411.0 | 1,705.5 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,405.0 | 702.5 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,609.0 | 1,304.5 | 2.00× faster |
| where(condition): 1d | 512 elements | 1,003.4 | 501.7 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,204.0 | 602.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,204.0 | 602.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,204.0 | 602.0 | 2.00× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,204.0 | 602.0 | 2.00× faster |
| in-place right shift | 1,024 elements | 1,420.0 | 710.0 | 2.00× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 548.0 | 274.0 | 2.00× faster |
| unique: return counts | 512 elements | 6,522.4 | 3,261.1 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,608.5 | 1,304.0 | 2.00× faster |
| Output reuse: log2 | 8 × 3, float64 | 405.9 | 202.9 | 2.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,006.5 | 1,003.0 | 2.00× faster |
| Output reuse: abs | 8 × 3, float64 | 334.9 | 167.4 | 2.00× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,211.0 | 1,605.0 | 2.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,709.0 | 1,354.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,609.0 | 1,304.0 | 2.00× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,609.0 | 1,304.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,609.0 | 1,304.0 | 2.00× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,411.5 | 1,705.0 | 2.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,007.0 | 1,003.0 | 2.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,007.0 | 1,003.0 | 2.00× faster |
| ndim | 3 elements | 161.5 | 80.7 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,405.0 | 702.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,205.0 | 602.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,605.5 | 802.0 | 2.00× faster |
| copy | 1,024 elements | 456.9 | 228.2 | 2.00× faster |
| logical and | 1,024 elements | 755.1 | 376.0 | 2.01× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,093.7 | 541.8 | 2.02× faster |
| isfinite | 3 elements | 212.3 | 105.1 | 2.02× faster |
| rint | 1,024 elements | 376.2 | 185.9 | 2.02× faster |
| empty like | 1,024 elements | 200.3 | 98.7 | 2.03× faster |
| column stack | 1,024 elements | 1,459.1 | 718.6 | 2.03× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,260.5 | 1,605.0 | 2.03× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,582.0 | 4,716.0 | 2.03× faster |
| absolute | 1,024 elements | 365.4 | 179.8 | 2.03× faster |
| integer operator.power | 1,024 elements, int64 | 1,412.5 | 694.0 | 2.04× faster |
| Array method: max | 1,024 elements | 440.6 | 216.3 | 2.04× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 16,555.0 | 8,127.0 | 2.04× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 10,636.0 | 5,217.0 | 2.04× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,659.0 | 1,304.0 | 2.04× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,458.5 | 1,204.0 | 2.04× faster |
| diagonal | 1 × 3 | 508.3 | 248.7 | 2.04× faster |
| logical or | 1,024 elements | 735.8 | 360.0 | 2.04× faster |
| isscalar | 1,024 elements | 506.3 | 247.7 | 2.04× faster |
| integer negative | 1,024 elements, int64 | 365.6 | 178.5 | 2.05× faster |
| Array protocol: pickle | 3 int64 elements | 3,664.1 | 1,787.8 | 2.05× faster |
| Output reuse: equal | 8 × 3, float64 | 416.0 | 202.9 | 2.05× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,114.0 | 2,006.5 | 2.05× faster |
| Output reuse: less | 8 × 3, float64 | 416.1 | 202.9 | 2.05× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,057.0 | 1,003.0 | 2.05× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,956.5 | 953.0 | 2.05× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,511.0 | 1,706.0 | 2.06× faster |
| right shift | 3 elements | 234.0 | 113.7 | 2.06× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 10,635.0 | 5,167.0 | 2.06× faster |
| minimum | 3 elements | 238.5 | 115.8 | 2.06× faster |
| negative | 1,024 elements | 371.7 | 180.4 | 2.06× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,311.0 | 1,606.0 | 2.06× faster |
| Output reuse: isinf | 8 × 3, float64 | 334.9 | 162.4 | 2.06× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 649.5 | 314.6 | 2.06× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,110.0 | 1,505.0 | 2.07× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,110.0 | 1,505.0 | 2.07× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,110.0 | 1,505.0 | 2.07× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,110.0 | 1,505.0 | 2.07× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 10,384.5 | 5,017.0 | 2.07× faster |
| size | 1,024 elements | 189.9 | 91.7 | 2.07× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,729.0 | 4,214.0 | 2.07× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,729.0 | 4,214.0 | 2.07× faster |
| normalize | 1,024 elements | 1,657.1 | 799.9 | 2.07× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,909.0 | 1,404.0 | 2.07× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,709.0 | 1,305.0 | 2.08× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,709.0 | 1,305.0 | 2.08× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,709.0 | 1,305.0 | 2.08× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,709.0 | 1,304.5 | 2.08× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,709.0 | 1,304.5 | 2.08× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,709.0 | 1,304.5 | 2.08× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,708.1 | 1,304.0 | 2.08× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,709.0 | 1,304.0 | 2.08× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,709.0 | 1,304.0 | 2.08× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,709.0 | 1,304.0 | 2.08× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,709.0 | 1,304.0 | 2.08× faster |
| expm1 | 1,024 elements | 3,513.1 | 1,688.8 | 2.08× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,435.0 | 5,016.0 | 2.08× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 61,203.0 | 29,397.5 | 2.08× faster |
| hypot | 3 elements | 233.8 | 112.3 | 2.08× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 593.4 | 284.1 | 2.09× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,307.0 | 1,104.0 | 2.09× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,307.5 | 1,104.0 | 2.09× faster |
| Output reuse: hypot | 8 × 3, float64 | 466.8 | 223.2 | 2.09× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,307.0 | 1,103.0 | 2.09× faster |
| integer pow | 3 elements, int64 | 228.9 | 109.1 | 2.10× faster |
| integer floor divide | 3 elements, int64 | 227.3 | 108.3 | 2.10× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,214.0 | 2,007.0 | 2.10× faster |
| maximum | 3 elements | 238.2 | 113.4 | 2.10× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,107.0 | 1,003.0 | 2.10× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,107.0 | 1,003.0 | 2.10× faster |
| integer power | 3 elements, int64 | 228.1 | 108.5 | 2.10× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 405.7 | 192.8 | 2.10× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 12,040.0 | 5,719.0 | 2.11× faster |
| Output reuse: add | 8 × 3, float64 | 405.9 | 192.8 | 2.11× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,960.0 | 1,404.0 | 2.11× faster |
| integer operator.negative | 1,024 elements, int64 | 373.6 | 177.0 | 2.11× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,906.0 | 903.0 | 2.11× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,906.0 | 903.0 | 2.11× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,906.0 | 903.0 | 2.11× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,906.0 | 903.0 | 2.11× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,907.0 | 903.0 | 2.11× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,906.5 | 902.5 | 2.11× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 933.2 | 441.5 | 2.11× faster |
| ceil | 1,024 elements | 361.3 | 170.6 | 2.12× faster |
| Output reuse: power | 8 × 3, float64 | 537.8 | 253.7 | 2.12× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,636.1 | 5,017.0 | 2.12× faster |
| Output reuse: log | 512 × 3, float64 | 4,597.1 | 2,166.6 | 2.12× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,528.0 | 4,014.0 | 2.12× faster |
| logical and | 3 elements | 240.2 | 112.9 | 2.13× faster |
| left shift | 3 elements | 237.3 | 111.5 | 2.13× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,210.5 | 1,505.0 | 2.13× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,211.0 | 1,505.0 | 2.13× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,211.0 | 1,505.0 | 2.13× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,211.0 | 1,505.0 | 2.13× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,211.0 | 1,505.0 | 2.13× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,211.0 | 1,505.0 | 2.13× faster |
| integer true divide | 1,024 elements, int64 | 1,157.1 | 542.0 | 2.13× faster |
| log1p | 1,024 elements | 4,610.9 | 2,157.2 | 2.14× faster |
| bitwise or | 3 elements | 234.4 | 109.5 | 2.14× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,505.0 | 702.5 | 2.14× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,010.0 | 1,404.0 | 2.14× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 10,334.0 | 4,816.0 | 2.15× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,597.2 | 2,141.2 | 2.15× faster |
| bitwise and | 3 elements | 238.7 | 111.0 | 2.15× faster |
| integer operator.add | 3 elements, int64 | 254.6 | 118.3 | 2.15× faster |
| integer divide | 1,024 elements, int64 | 1,155.9 | 536.9 | 2.15× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,810.0 | 1,304.0 | 2.15× faster |
| sign | 1,024 elements | 669.6 | 310.6 | 2.16× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 415.9 | 192.8 | 2.16× faster |
| exp | 1,024 elements | 3,139.9 | 1,455.1 | 2.16× faster |
| Output reuse: fmin | 8 × 3, float64 | 416.1 | 192.8 | 2.16× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,709.0 | 1,254.0 | 2.16× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,709.0 | 1,254.0 | 2.16× faster |
| copysign | 1,024 elements | 679.2 | 314.4 | 2.16× faster |
| left shift | 1,024 elements | 499.8 | 231.1 | 2.16× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,305.0 | 603.0 | 2.16× faster |
| invert | 3 elements | 198.3 | 91.6 | 2.16× faster |
| Output reuse: divide | 8 × 3, float64 | 395.8 | 182.7 | 2.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,956.5 | 903.0 | 2.17× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,956.5 | 903.0 | 2.17× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,609.0 | 1,204.0 | 2.17× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,609.0 | 1,204.0 | 2.17× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,609.0 | 1,204.0 | 2.17× faster |
| sin | 3 elements | 209.8 | 96.8 | 2.17× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,305.0 | 602.0 | 2.17× faster |
| right shift | 1,024 elements | 545.5 | 251.6 | 2.17× faster |
| cos | 3 elements | 219.9 | 101.3 | 2.17× faster |
| integer operator.subtract | 3 elements, int64 | 247.8 | 114.1 | 2.17× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,972.0 | 3,210.0 | 2.17× faster |
| Output reuse: clip | 512 × 3, float64 | 1,852.0 | 852.4 | 2.17× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,381.0 | 4,314.0 | 2.17× faster |
| floor | 1,024 elements | 367.9 | 169.1 | 2.18× faster |
| arccos | 3 elements | 211.6 | 97.2 | 2.18× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,612.0 | 1,656.0 | 2.18× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,408.0 | 1,104.0 | 2.18× faster |
| tan | 3 elements | 216.4 | 99.2 | 2.18× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 8,980.0 | 4,113.5 | 2.18× faster |
| size | 3 elements | 200.3 | 91.7 | 2.18× faster |
| Output reuse: vecdot | 8 × 3, float64 | 598.8 | 274.0 | 2.19× faster |
| greater equal | 3 elements | 242.8 | 111.1 | 2.19× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 4,616.0 | 2,107.0 | 2.19× faster |
| integer greater equal | 3 elements, int64 | 230.6 | 105.1 | 2.19× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,207.0 | 1,003.5 | 2.20× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,311.0 | 1,505.0 | 2.20× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,207.0 | 1,003.0 | 2.20× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,207.0 | 1,003.0 | 2.20× faster |
| interp.periodic | 1,024 elements | 21,316.3 | 9,687.2 | 2.20× faster |
| tan | 1,024 elements | 4,340.5 | 1,969.3 | 2.20× faster |
| 3D vector component-wise division | pre-existing rows | 245.1 | 111.2 | 2.20× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,207.5 | 547.6 | 2.21× faster |
| not equal | 3 elements | 241.3 | 109.4 | 2.21× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,211.0 | 1,455.0 | 2.21× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11,739.0 | 5,318.0 | 2.21× faster |
| 2D vector component-wise division | pre-existing rows | 243.8 | 110.4 | 2.21× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 953.2 | 431.5 | 2.21× faster |
| integer less | 3 elements, int64 | 236.0 | 106.8 | 2.21× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,110.0 | 1,405.0 | 2.21× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,111.0 | 1,404.0 | 2.22× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,685.0 | 4,816.0 | 2.22× faster |
| integer equal | 3 elements, int64 | 230.8 | 103.9 | 2.22× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,006.0 | 903.0 | 2.22× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,006.0 | 903.0 | 2.22× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,006.0 | 903.0 | 2.22× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,006.0 | 903.0 | 2.22× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,006.0 | 903.0 | 2.22× faster |
| Output reuse: multiply | 8 × 3, float64 | 405.9 | 182.7 | 2.22× faster |
| Output reuse: minimum | 8 × 3, float64 | 405.9 | 182.7 | 2.22× faster |
| Output reuse: fmax | 8 × 3, float64 | 405.9 | 182.7 | 2.22× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,007.0 | 903.0 | 2.22× faster |
| integer operator.multiply | 3 elements, int64 | 253.3 | 113.9 | 2.22× faster |
| shape | 1,024 elements | 157.5 | 70.8 | 2.22× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 903.2 | 405.9 | 2.23× faster |
| integer less equal | 3 elements, int64 | 245.6 | 110.1 | 2.23× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,906.0 | 853.0 | 2.23× faster |
| integer not equal | 3 elements, int64 | 235.6 | 105.4 | 2.24× faster |
| bitwise invert | 3 elements | 206.8 | 92.5 | 2.24× faster |
| vstack | 1,024 elements | 1,344.9 | 601.0 | 2.24× faster |
| positive | 3 elements | 209.8 | 93.7 | 2.24× faster |
| logical not | 1,024 elements | 649.2 | 289.3 | 2.24× faster |
| sign | 3 elements | 207.2 | 92.3 | 2.24× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,806.0 | 803.0 | 2.25× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,806.0 | 803.0 | 2.25× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,806.0 | 803.0 | 2.25× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,806.5 | 803.0 | 2.25× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,709.0 | 1,204.0 | 2.25× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,709.0 | 1,204.0 | 2.25× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,709.0 | 1,204.0 | 2.25× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,612.0 | 1,605.0 | 2.25× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,806.0 | 802.5 | 2.25× faster |
| integer operator.power | 3 elements, int64 | 251.8 | 111.8 | 2.25× faster |
| less equal | 3 elements | 243.3 | 107.9 | 2.25× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,635.5 | 4,716.0 | 2.26× faster |
| integer negative | 3 elements, int64 | 211.5 | 93.6 | 2.26× faster |
| Output reuse: arccos | 512 × 3, float64 | 5,591.6 | 2,471.1 | 2.26× faster |
| Output reuse: cos | 512 × 3, float64 | 4,800.1 | 2,121.0 | 2.26× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 4,314.0 | 1,906.0 | 2.26× faster |
| integer operator.bitwise and | 3 elements, int64 | 261.0 | 115.3 | 2.26× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,370.5 | 2,809.0 | 2.27× faster |
| Output reuse: remainder | 8 × 3, float64 | 553.0 | 243.5 | 2.27× faster |
| arange | 3 elements | 302.6 | 133.2 | 2.27× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,509.0 | 1,104.0 | 2.27× faster |
| Output reuse: maximum | 8 × 3, float64 | 416.0 | 182.7 | 2.28× faster |
| operator.right shift | 1,024 elements | 540.4 | 237.2 | 2.28× faster |
| logical not | 3 elements | 209.4 | 91.8 | 2.28× faster |
| integer minimum | 3 elements, int64 | 231.8 | 101.5 | 2.28× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,019.9 | 446.5 | 2.28× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,211.0 | 1,405.0 | 2.29× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,211.0 | 1,405.0 | 2.29× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,760.3 | 1,207.6 | 2.29× faster |
| integer greater | 3 elements, int64 | 210.9 | 92.2 | 2.29× faster |
| less | 3 elements | 244.6 | 106.9 | 2.29× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 441.2 | 192.8 | 2.29× faster |
| equal | 3 elements | 239.7 | 104.5 | 2.29× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,912.0 | 1,705.0 | 2.29× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,307.0 | 1,004.0 | 2.30× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,308.0 | 1,004.0 | 2.30× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,307.0 | 1,003.0 | 2.30× faster |
| integer maximum | 3 elements, int64 | 231.9 | 100.8 | 2.30× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,307.5 | 1,003.0 | 2.30× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,307.5 | 1,003.0 | 2.30× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,812.0 | 1,655.0 | 2.30× faster |
| integer abs | 3 elements, int64 | 208.5 | 90.5 | 2.30× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,010.0 | 1,304.0 | 2.31× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,010.0 | 1,304.0 | 2.31× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,430.2 | 619.1 | 2.31× faster |
| operator.right shift | 3 elements | 250.5 | 108.4 | 2.31× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,856.0 | 803.0 | 2.31× faster |
| Arguments: reshape copy | 512 × 3, float64 | 938.7 | 406.0 | 2.31× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 3,713.0 | 1,605.0 | 2.31× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,208.0 | 953.5 | 2.32× faster |
| operator.floordiv | 3 elements | 244.8 | 105.7 | 2.32× faster |
| hypot | 1,024 elements | 3,958.6 | 1,704.9 | 2.32× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,612.0 | 1,555.0 | 2.32× faster |
| operator.left shift | 1,024 elements | 516.5 | 222.3 | 2.32× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 4,314.0 | 1,856.0 | 2.32× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,736.0 | 4,615.0 | 2.33× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,284.0 | 4,414.5 | 2.33× faster |
| integer absolute | 3 elements, int64 | 209.7 | 90.0 | 2.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,106.0 | 903.0 | 2.33× faster |
| sum method: out | 8 × 4 × 3, float64 | 913.1 | 391.4 | 2.33× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,809.0 | 1,204.0 | 2.33× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,308.6 | 989.4 | 2.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,107.0 | 903.0 | 2.33× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,810.0 | 1,204.0 | 2.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,405.0 | 602.0 | 2.33× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,810.0 | 1,204.0 | 2.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,106.5 | 902.5 | 2.33× faster |
| sqrt | 3 elements | 203.2 | 87.0 | 2.34× faster |
| copy | 3 elements | 300.5 | 128.6 | 2.34× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,869.5 | 2,508.0 | 2.34× faster |
| full like | 1,024 elements | 728.0 | 310.9 | 2.34× faster |
| Output reuse: greater | 8 × 3, float64 | 416.0 | 177.6 | 2.34× faster |
| operator.xor | 3 elements | 248.1 | 105.8 | 2.34× faster |
| reshape | 1,024 elements | 514.3 | 219.3 | 2.35× faster |
| result type | 3 elements | 155.5 | 66.3 | 2.35× faster |
| result type | 1,024 elements | 155.5 | 66.3 | 2.35× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,357.5 | 1,003.0 | 2.35× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,006.5 | 853.0 | 2.35× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,007.0 | 853.0 | 2.35× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 4,012.5 | 1,705.0 | 2.35× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,635.0 | 4,515.0 | 2.36× faster |
| integer positive | 1,024 elements, int64 | 420.6 | 178.5 | 2.36× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,311.0 | 1,405.0 | 2.36× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,311.0 | 1,404.5 | 2.36× faster |
| column stack | 3 elements | 974.7 | 412.6 | 2.36× faster |
| 3D vector absolute value | pre-existing rows | 203.7 | 86.2 | 2.36× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,609.0 | 1,104.0 | 2.36× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,609.0 | 1,104.0 | 2.36× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,609.0 | 1,104.0 | 2.36× faster |
| integer absolute | 1,024 elements, int64 | 423.4 | 179.1 | 2.36× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,609.0 | 1,103.5 | 2.36× faster |
| fmin.different | 3 elements | 241.7 | 102.2 | 2.36× faster |
| Output reuse: power | 512 × 3, float64 | 9,894.5 | 4,181.1 | 2.37× faster |
| arccos | 1,024 elements | 4,097.1 | 1,730.4 | 2.37× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 456.6 | 192.8 | 2.37× faster |
| operator.left shift | 3 elements | 255.1 | 107.5 | 2.37× faster |
| integer mod | 3 elements, int64 | 247.3 | 104.2 | 2.37× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,906.0 | 803.0 | 2.37× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,906.0 | 803.0 | 2.37× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,906.0 | 803.0 | 2.37× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,906.0 | 803.0 | 2.37× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,906.0 | 803.0 | 2.37× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,906.0 | 803.0 | 2.37× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,906.0 | 803.0 | 2.37× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,906.0 | 803.0 | 2.37× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,906.0 | 803.0 | 2.37× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,906.0 | 803.0 | 2.37× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,906.0 | 803.0 | 2.37× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,906.0 | 803.0 | 2.37× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,906.0 | 803.0 | 2.37× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,906.0 | 803.0 | 2.37× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,906.5 | 803.0 | 2.37× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,906.5 | 803.0 | 2.37× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,906.5 | 803.0 | 2.37× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,906.5 | 803.0 | 2.37× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,906.5 | 803.0 | 2.37× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,907.0 | 803.0 | 2.37× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,907.0 | 803.0 | 2.37× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,907.0 | 803.0 | 2.37× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,907.0 | 803.0 | 2.37× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,907.0 | 803.0 | 2.37× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,907.0 | 803.0 | 2.37× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,907.0 | 803.0 | 2.37× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,907.0 | 803.0 | 2.37× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,906.0 | 802.5 | 2.38× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,906.0 | 802.5 | 2.38× faster |
| integer operator.bitwise or | 3 elements, int64 | 254.9 | 107.3 | 2.38× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,906.5 | 802.0 | 2.38× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,907.0 | 802.0 | 2.38× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,829.0 | 3,712.0 | 2.38× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,829.0 | 3,712.0 | 2.38× faster |
| vstack | 3 elements | 1,132.7 | 475.9 | 2.38× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,110.0 | 1,305.0 | 2.38× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,110.0 | 1,304.5 | 2.38× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,110.0 | 1,304.0 | 2.38× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,315.0 | 1,806.0 | 2.39× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 9,833.0 | 4,113.5 | 2.39× faster |
| negative | 3 elements | 211.1 | 88.3 | 2.39× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,612.0 | 1,505.0 | 2.40× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,612.0 | 1,505.0 | 2.40× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 10,836.0 | 4,515.0 | 2.40× faster |
| integer abs | 1,024 elements, int64 | 430.1 | 178.9 | 2.40× faster |
| around.decimals | 3 elements | 1,483.5 | 616.9 | 2.40× faster |
| abs | 3 elements | 207.8 | 86.4 | 2.41× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,658.5 | 1,103.0 | 2.41× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 9,432.0 | 3,913.0 | 2.41× faster |
| Output reuse: not equal | 8 × 3, float64 | 416.0 | 172.5 | 2.41× faster |
| integer remainder | 3 elements, int64 | 241.4 | 100.0 | 2.41× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,478.0 | 3,512.0 | 2.41× faster |
| absolute | 3 elements | 210.8 | 87.3 | 2.41× faster |
| integer operator.less | 3 elements, int64 | 255.7 | 105.7 | 2.42× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 10,685.0 | 4,414.0 | 2.42× faster |
| Output reuse: copysign | 512 × 3, float64 | 933.7 | 385.6 | 2.42× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,160.5 | 1,304.0 | 2.42× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 9,732.0 | 4,013.0 | 2.43× faster |
| integer operator.equal | 3 elements, int64 | 257.0 | 105.9 | 2.43× faster |
| integer operator.not equal | 3 elements, int64 | 259.4 | 106.8 | 2.43× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,706.0 | 702.0 | 2.43× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,956.5 | 803.0 | 2.44× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,956.5 | 803.0 | 2.44× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,956.5 | 803.0 | 2.44× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,956.5 | 803.0 | 2.44× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,956.5 | 803.0 | 2.44× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,956.5 | 803.0 | 2.44× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,956.5 | 803.0 | 2.44× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,956.5 | 803.0 | 2.44× faster |
| bitwise not | 1,024 elements | 411.0 | 168.5 | 2.44× faster |
| integer operator.less equal | 3 elements, int64 | 258.6 | 105.9 | 2.44× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,207.5 | 903.0 | 2.44× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,207.5 | 903.0 | 2.44× faster |
| bitwise invert | 1,024 elements | 423.2 | 172.9 | 2.45× faster |
| Output reuse: right shift | 512 × 3, int64 | 720.5 | 294.3 | 2.45× faster |
| integer operator.remainder | 3 elements, int64 | 259.0 | 105.7 | 2.45× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,522.0 | 2,659.0 | 2.45× faster |
| divmod | 1,024 elements | 4,861.7 | 1,981.0 | 2.45× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,507.0 | 614.0 | 2.45× faster |
| integer operator.greater | 3 elements, int64 | 255.4 | 103.9 | 2.46× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,211.0 | 1,305.0 | 2.46× faster |
| invert | 1,024 elements | 419.1 | 170.3 | 2.46× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,211.0 | 1,304.5 | 2.46× faster |
| integer operator.positive | 1,024 elements, int64 | 435.7 | 177.0 | 2.46× faster |
| log2 | 1,024 elements | 3,394.5 | 1,378.8 | 2.46× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,883.0 | 4,013.0 | 2.46× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,137.0 | 4,515.0 | 2.47× faster |
| round.decimals | 3 elements | 1,493.9 | 605.4 | 2.47× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,428.0 | 3,412.0 | 2.47× faster |
| array equiv | 1,024 elements | 1,062.4 | 429.0 | 2.48× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,609.0 | 1,053.5 | 2.48× faster |
| diag | 3 elements | 719.6 | 290.5 | 2.48× faster |
| floor | 3 elements | 208.3 | 84.0 | 2.48× faster |
| bitwise not | 3 elements | 215.0 | 86.7 | 2.48× faster |
| 2D vector unary plus | pre-existing rows | 222.0 | 89.5 | 2.48× faster |
| isscalar | 3 elements | 535.7 | 215.8 | 2.48× faster |
| Array method: max | 3 elements | 343.1 | 138.0 | 2.49× faster |
| integer operator.greater equal | 3 elements, int64 | 255.6 | 102.8 | 2.49× faster |
| variable-count repeat | 512 elements, int64, contiguous | 8,978.5 | 3,611.0 | 2.49× faster |
| integer operator.negative | 3 elements, int64 | 226.1 | 90.7 | 2.49× faster |
| reshape | 3 elements | 496.3 | 198.8 | 2.50× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,648.2 | 1,461.3 | 2.50× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,006.0 | 803.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,006.0 | 803.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,006.0 | 803.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,006.0 | 803.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,006.0 | 803.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,006.0 | 803.0 | 2.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,006.0 | 803.0 | 2.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,006.5 | 803.0 | 2.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,006.5 | 803.0 | 2.50× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,509.0 | 1,004.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,007.0 | 803.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,007.0 | 803.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,007.0 | 803.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,007.0 | 803.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,007.0 | 803.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,007.0 | 803.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,007.0 | 803.0 | 2.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,007.0 | 803.0 | 2.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,007.0 | 803.0 | 2.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,007.0 | 803.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,257.0 | 903.0 | 2.50× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,511.5 | 1,404.5 | 2.50× faster |
| variable-count repeat | 512 elements, float64, contiguous | 9,029.0 | 3,611.0 | 2.50× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,014.0 | 1,605.0 | 2.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,006.0 | 802.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,006.5 | 802.0 | 2.50× faster |
| 3D vector unary plus | pre-existing rows | 224.3 | 89.6 | 2.50× faster |
| ceil | 3 elements | 208.9 | 83.3 | 2.51× faster |
| integer positive | 3 elements, int64 | 219.9 | 87.6 | 2.51× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 983.4 | 391.3 | 2.51× faster |
| variable-count repeat | 512 elements, int64, reversed | 9,330.0 | 3,712.0 | 2.51× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,556.9 | 619.0 | 2.52× faster |
| integer operator.positive | 3 elements, int64 | 228.7 | 90.9 | 2.52× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,411.5 | 1,354.5 | 2.52× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,407.0 | 953.0 | 2.53× faster |
| variable-count repeat | 512 elements, float64, reversed | 9,380.0 | 3,712.0 | 2.53× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,003.8 | 1,187.4 | 2.53× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,813.0 | 1,505.0 | 2.53× faster |
| greater | 3 elements | 258.0 | 101.8 | 2.53× faster |
| integer operator.absolute | 1,024 elements, int64 | 475.2 | 187.4 | 2.54× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 669.4 | 263.8 | 2.54× faster |
| 2D vector absolute value | pre-existing rows | 217.9 | 85.8 | 2.54× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,371.0 | 2,508.0 | 2.54× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,060.0 | 1,204.0 | 2.54× faster |
| Array method: min | 3 elements | 342.1 | 134.6 | 2.54× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 11,990.0 | 4,716.0 | 2.54× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,809.0 | 1,104.0 | 2.54× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,809.0 | 1,104.0 | 2.54× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,454.5 | 964.1 | 2.55× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 1,866.4 | 732.5 | 2.55× faster |
| unravel index | 1,024 elements | 1,779.0 | 698.1 | 2.55× faster |
| Output reuse: copysign | 8 × 3, float64 | 466.8 | 182.7 | 2.56× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,308.0 | 903.0 | 2.56× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,308.0 | 903.0 | 2.56× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,308.0 | 903.0 | 2.56× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 4,616.0 | 1,806.0 | 2.56× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,057.0 | 803.0 | 2.56× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,653.3 | 1,425.8 | 2.56× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,919.5 | 2,308.0 | 2.56× faster |
| integer operator.absolute | 3 elements, int64 | 228.8 | 89.2 | 2.57× faster |
| transpose | 1 × 3 | 302.0 | 117.6 | 2.57× faster |
| array equal | 1,024 elements | 901.4 | 350.8 | 2.57× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,418.0 | 2,107.0 | 2.57× faster |
| integer operator.invert | 3 elements, int64 | 237.5 | 92.2 | 2.58× faster |
| full | 1,024 elements | 617.9 | 239.7 | 2.58× faster |
| bool | scalar 3 | 186.4 | 72.3 | 2.58× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 994.5 | 385.6 | 2.58× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,110.0 | 1,204.0 | 2.58× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 3,110.0 | 1,204.0 | 2.58× faster |
| bool | scalar 1,024 | 172.9 | 66.8 | 2.59× faster |
| Output reuse: left shift | 512 × 3, int64 | 842.3 | 324.8 | 2.59× faster |
| Arguments: tobytes order | 512 × 3, float64 | 842.3 | 324.7 | 2.59× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,608.0 | 1,004.0 | 2.60× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,522.0 | 2,509.0 | 2.60× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,608.5 | 1,003.0 | 2.60× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,609.0 | 1,003.0 | 2.60× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,609.0 | 1,003.0 | 2.60× faster |
| arctan2 | 1,024 elements | 7,755.5 | 2,975.2 | 2.61× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,663.0 | 1,405.0 | 2.61× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,344.0 | 5,117.0 | 2.61× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,020.0 | 2,308.0 | 2.61× faster |
| Output reuse: subtract | 8 × 3, float64 | 477.0 | 182.7 | 2.61× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,412.0 | 1,305.0 | 2.61× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,411.5 | 1,304.5 | 2.62× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,411.5 | 1,304.0 | 2.62× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,107.0 | 803.0 | 2.62× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,214.0 | 1,606.0 | 2.62× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,107.0 | 803.0 | 2.62× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,107.0 | 803.0 | 2.62× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,107.0 | 802.5 | 2.63× faster |
| unravel index | 3 elements | 480.9 | 182.9 | 2.63× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,017.0 | 1,907.0 | 2.63× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 11,087.0 | 4,214.0 | 2.63× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,103.5 | 6,120.0 | 2.63× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,836.0 | 4,114.0 | 2.63× faster |
| shape | 3 elements | 183.9 | 69.8 | 2.63× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,910.0 | 1,104.0 | 2.64× faster |
| Arguments: unique equal nan | 512 elements | 6,104.2 | 2,313.8 | 2.64× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,244.0 | 5,017.0 | 2.64× faster |
| diag | 32 elements | 899.0 | 340.4 | 2.64× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,712.0 | 1,405.0 | 2.64× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 1,886.5 | 712.4 | 2.65× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,461.5 | 1,305.0 | 2.65× faster |
| cos | 1,024 elements | 4,042.3 | 1,522.8 | 2.65× faster |
| sin out | 512 elements | 1,946.4 | 732.5 | 2.66× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,468.0 | 2,057.0 | 2.66× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,093.7 | 411.4 | 2.66× faster |
| Arguments: index range | 512 × 3, float64 | 16,815.6 | 6,322.3 | 2.66× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 246.8 | 92.7 | 2.66× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,210.0 | 1,204.0 | 2.67× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,013.0 | 1,505.0 | 2.67× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,210.5 | 1,204.0 | 2.67× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,210.5 | 1,204.0 | 2.67× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 10,836.0 | 4,063.5 | 2.67× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,211.0 | 1,204.0 | 2.67× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,211.0 | 1,204.0 | 2.67× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,211.0 | 1,204.0 | 2.67× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,007.0 | 752.5 | 2.67× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,167.1 | 436.4 | 2.67× faster |
| repeat | 1,024 elements | 1,731.1 | 646.8 | 2.68× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,762.5 | 1,405.0 | 2.68× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,762.5 | 1,404.0 | 2.68× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,157.0 | 803.0 | 2.69× faster |
| Output reuse: positive | 512 × 3, float64 | 872.7 | 324.8 | 2.69× faster |
| integer operator.invert | 1,024 elements, int64 | 461.1 | 171.5 | 2.69× faster |
| 2D vector negation | pre-existing rows | 225.9 | 83.9 | 2.69× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,512.0 | 1,304.0 | 2.69× faster |
| transpose | 16 × 64 | 315.4 | 117.1 | 2.69× faster |
| searchsorted | 1,024 elements | 8,613.8 | 3,193.7 | 2.70× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,708.0 | 1,004.0 | 2.70× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,836.0 | 4,013.5 | 2.70× faster |
| 3D vector negation | pre-existing rows | 226.0 | 83.7 | 2.70× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,709.0 | 1,003.0 | 2.70× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,186.1 | 2,658.9 | 2.70× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,308.0 | 853.0 | 2.71× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,813.0 | 1,405.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,906.5 | 702.5 | 2.71× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,907.0 | 702.5 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,906.0 | 702.0 | 2.72× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,907.0 | 702.0 | 2.72× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 1,976.8 | 727.5 | 2.72× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,635.0 | 3,913.0 | 2.72× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,936.0 | 4,014.0 | 2.72× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,010.0 | 1,104.0 | 2.73× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,010.0 | 1,104.0 | 2.73× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,010.0 | 1,104.0 | 2.73× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,011.0 | 1,103.0 | 2.73× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,249.3 | 4,120.2 | 2.73× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,057.0 | 752.5 | 2.73× faster |
| Arguments: interp period | 512 elements | 8,752.8 | 3,201.8 | 2.73× faster |
| Output reuse: sinh | 512 × 3, float64 | 8,468.7 | 3,095.2 | 2.74× faster |
| eye | 2 × 2 | 635.4 | 232.2 | 2.74× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,609.0 | 953.0 | 2.74× faster |
| eye | 32 × 32 | 859.6 | 313.9 | 2.74× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,157.4 | 787.7 | 2.74× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,207.0 | 803.0 | 2.75× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,207.0 | 803.0 | 2.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,207.5 | 803.0 | 2.75× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,208.0 | 803.0 | 2.75× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,311.0 | 1,204.0 | 2.75× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,311.0 | 1,204.0 | 2.75× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,311.0 | 1,204.0 | 2.75× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,207.0 | 802.5 | 2.75× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,660.7 | 602.1 | 2.76× faster |
| array equiv | 3 elements | 881.5 | 319.4 | 2.76× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,371.0 | 2,308.0 | 2.76× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,535.0 | 3,812.5 | 2.76× faster |
| Array method: any | 3 elements | 669.7 | 242.2 | 2.77× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,612.0 | 1,305.0 | 2.77× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,612.0 | 1,305.0 | 2.77× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,612.0 | 1,304.0 | 2.77× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,121.0 | 2,207.0 | 2.77× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,060.0 | 1,103.0 | 2.77× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,508.0 | 903.0 | 2.78× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,801.2 | 647.2 | 2.78× faster |
| Output reuse: round | 8 × 3, float64 | 791.6 | 284.2 | 2.79× faster |
| Arguments: index tuple | 512 × 3, float64 | 933.6 | 334.9 | 2.79× faster |
| sinh | 1,024 elements | 6,002.7 | 2,140.7 | 2.80× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,662.0 | 1,305.0 | 2.81× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,257.0 | 803.0 | 2.81× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,257.5 | 803.0 | 2.81× faster |
| sin | 1,024 elements | 3,839.0 | 1,364.5 | 2.81× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,257.0 | 802.0 | 2.81× faster |
| log | 1,024 elements | 3,340.2 | 1,186.5 | 2.82× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,110.0 | 1,104.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,110.0 | 1,104.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,110.5 | 1,104.0 | 2.82× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,220.0 | 2,207.5 | 2.82× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,111.0 | 1,104.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,110.0 | 1,103.0 | 2.82× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,110.0 | 1,103.0 | 2.82× faster |
| Output reuse: less equal | 8 × 3, float64 | 487.1 | 172.5 | 2.82× faster |
| Output reuse: greater equal | 8 × 3, float64 | 487.1 | 172.5 | 2.82× faster |
| nonzero | 3 elements | 407.6 | 144.0 | 2.83× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,511.3 | 532.8 | 2.84× faster |
| Arguments: reshape copy | 8 × 3, float64 | 806.4 | 284.2 | 2.84× faster |
| ones | 1,024 elements | 784.7 | 275.2 | 2.85× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 4,013.0 | 1,405.0 | 2.86× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 4,014.0 | 1,405.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,006.0 | 702.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,006.0 | 702.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,006.0 | 702.0 | 2.86× faster |
| intp | scalar 3 | 203.8 | 71.3 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,007.0 | 702.0 | 2.86× faster |
| stack | 1,024 elements | 1,666.2 | 582.5 | 2.86× faster |
| vector norm: ord=0, axis=0 | 512 elements | 1,866.4 | 652.2 | 2.86× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,160.5 | 1,104.0 | 2.86× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,321.0 | 2,207.5 | 2.86× faster |
| trace | 1 × 3 | 712.6 | 248.7 | 2.87× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,310.0 | 1,154.0 | 2.87× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,307.0 | 803.0 | 2.87× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,307.0 | 803.0 | 2.87× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,307.0 | 803.0 | 2.87× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,307.0 | 803.0 | 2.87× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,307.0 | 803.0 | 2.87× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,307.5 | 803.0 | 2.87× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,308.0 | 803.0 | 2.87× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,308.0 | 803.0 | 2.87× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,308.0 | 803.0 | 2.87× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,308.0 | 803.0 | 2.87× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,308.0 | 803.0 | 2.87× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,307.0 | 802.0 | 2.88× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,609.0 | 903.0 | 2.89× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,609.0 | 903.0 | 2.89× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,063.5 | 1,405.0 | 2.89× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,819.0 | 2,007.0 | 2.90× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,910.0 | 1,003.0 | 2.90× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,910.0 | 1,003.0 | 2.90× faster |
| frombuffer.offset | 1,024 elements | 376.2 | 129.6 | 2.90× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,210.0 | 1,104.0 | 2.91× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,210.0 | 1,104.0 | 2.91× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,210.0 | 1,104.0 | 2.91× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,210.5 | 1,104.0 | 2.91× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,211.0 | 1,104.0 | 2.91× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,211.0 | 1,104.0 | 2.91× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,211.0 | 1,104.0 | 2.91× faster |
| Array method: prod | 3 elements | 442.5 | 152.0 | 2.91× faster |
| Output reuse: log10 | 512 × 3, float64 | 6,667.3 | 2,288.4 | 2.91× faster |
| Arguments: take wrap | 8 × 3, float64 | 740.4 | 253.7 | 2.92× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,813.0 | 1,305.0 | 2.92× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,494.5 | 4,615.0 | 2.92× faster |
| trace | 32 × 32 | 720.1 | 246.2 | 2.92× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,414.0 | 1,505.0 | 2.93× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 334.8 | 113.8 | 2.94× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,919.0 | 2,006.5 | 2.95× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,920.0 | 2,006.0 | 2.95× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,522.0 | 2,207.0 | 2.96× faster |
| random.randint | 1,024 elements | 8,086.5 | 2,731.9 | 2.96× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,572.0 | 2,208.0 | 2.98× faster |
| where(condition): 2d | 512 × 2 | 4,084.0 | 1,364.7 | 2.99× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,408.0 | 803.0 | 3.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,408.1 | 803.0 | 3.00× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,816.5 | 1,606.0 | 3.00× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,311.0 | 1,104.0 | 3.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,214.0 | 1,405.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,214.0 | 1,405.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,010.0 | 1,003.5 | 3.00× faster |
| Arguments: clip aliases | 512 × 3, float64 | 1,887.5 | 629.2 | 3.00× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,009.0 | 1,003.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,612.0 | 1,204.0 | 3.00× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,913.0 | 1,304.0 | 3.00× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,923.0 | 2,307.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,010.0 | 1,003.0 | 3.00× faster |
| outer | 1,024 elements | 5,840.2 | 1,937.4 | 3.01× faster |
| Output reuse: argmax | 512 × 3, float64 | 1,867.3 | 619.0 | 3.02× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,886.6 | 624.1 | 3.02× faster |
| isneginf | 1,024 elements | 951.3 | 314.4 | 3.03× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,168.0 | 1,706.0 | 3.03× faster |
| Arguments: ones like shape | 8 × 3, float64 | 801.3 | 263.9 | 3.04× faster |
| broadcast arrays | 1,024 elements | 828.2 | 271.1 | 3.05× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,759.5 | 903.0 | 3.06× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,495.0 | 4,415.0 | 3.06× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,458.0 | 803.0 | 3.06× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 4,917.0 | 1,606.0 | 3.06× faster |
| Output reuse: radians | 512 × 3, float64 | 1,491.8 | 487.1 | 3.06× faster |
| broadcast arrays | 3 elements | 856.1 | 279.1 | 3.07× faster |
| intp | scalar 1,024 | 214.8 | 69.8 | 3.08× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,013.0 | 1,304.0 | 3.08× faster |
| array equal | 3 elements | 721.6 | 234.2 | 3.08× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,712.0 | 1,204.0 | 3.08× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,568.5 | 1,806.0 | 3.08× faster |
| int64 | scalar 1,024 | 218.3 | 70.8 | 3.08× faster |
| divmod | 3 elements | 532.2 | 172.0 | 3.09× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,044.0 | 4,213.5 | 3.10× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,221.0 | 2,007.0 | 3.10× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,110.0 | 1,003.0 | 3.10× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,220.5 | 2,006.0 | 3.10× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,920.0 | 1,907.0 | 3.10× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,920.0 | 1,907.0 | 3.10× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,618.0 | 1,806.0 | 3.11× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,619.0 | 1,806.0 | 3.11× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,619.0 | 1,806.0 | 3.11× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,508.0 | 803.0 | 3.12× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,508.0 | 803.0 | 3.12× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,508.0 | 803.0 | 3.12× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,508.0 | 802.0 | 3.13× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,715.0 | 1,505.0 | 3.13× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,142.3 | 682.3 | 3.14× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,414.0 | 1,405.0 | 3.14× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,415.0 | 1,405.0 | 3.14× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,244.0 | 4,214.0 | 3.14× faster |
| Output reuse: right shift | 8 × 3, int64 | 542.9 | 172.5 | 3.15× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,321.0 | 2,006.0 | 3.15× faster |
| sort | 3 elements, non-monotonic | 523.2 | 165.9 | 3.15× faster |
| Output reuse: sin | 512 × 3, float64 | 5,987.4 | 1,897.7 | 3.16× faster |
| Array method: sum | 1,024 elements | 507.4 | 160.4 | 3.16× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,813.0 | 1,204.0 | 3.17× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,813.0 | 1,204.0 | 3.17× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,113.8 | 351.2 | 3.17× faster |
| Output reuse: left shift | 8 × 3, int64 | 548.0 | 172.5 | 3.18× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,511.0 | 1,104.0 | 3.18× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,512.0 | 1,104.0 | 3.18× faster |
| nanmax | 1,024 elements, finite/NaN | 1,664.9 | 521.7 | 3.19× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,167.1 | 365.3 | 3.19× faster |
| flatnonzero | 3 elements | 740.5 | 231.2 | 3.20× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,194.0 | 4,114.0 | 3.21× faster |
| Arguments: full like shape | 8 × 3, float64 | 781.0 | 243.5 | 3.21× faster |
| Output reuse: sum | 512 × 3, float64 | 4,820.4 | 1,501.9 | 3.21× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,039.0 | 1,258.4 | 3.21× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,694.8 | 527.7 | 3.21× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 1,806.2 | 561.9 | 3.21× faster |
| positive | 1,024 elements | 572.2 | 177.9 | 3.22× faster |
| matmul | 3 elements | 409.8 | 127.4 | 3.22× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,146.2 | 355.1 | 3.23× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,278.7 | 395.8 | 3.23× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,823.0 | 2,107.0 | 3.24× faster |
| Array protocol: iter | 3 int64 elements | 435.6 | 134.4 | 3.24× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,675.7 | 516.8 | 3.24× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,608.5 | 803.0 | 3.25× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,609.0 | 803.0 | 3.25× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,913.0 | 1,204.0 | 3.25× faster |
| integer mod | 1,024 elements, int64 | 1,450.8 | 445.3 | 3.26× faster |
| Arguments: take clip | 8 × 3, float64 | 826.7 | 253.7 | 3.26× faster |
| count nonzero | 3 elements | 224.2 | 68.8 | 3.26× faster |
| vecdot | 3 elements | 357.8 | 109.6 | 3.26× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 730.3 | 223.3 | 3.27× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,612.0 | 1,104.0 | 3.27× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,612.0 | 1,104.0 | 3.27× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,612.0 | 1,104.0 | 3.27× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,612.0 | 1,103.5 | 3.27× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,224.0 | 2,207.0 | 3.27× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,618.0 | 1,706.0 | 3.29× faster |
| all | 1,024 elements | 1,283.2 | 389.1 | 3.30× faster |
| nanmin | 1,024 elements, finite/NaN | 1,719.7 | 520.7 | 3.30× faster |
| moveaxis | 16 × 64 | 1,911.0 | 577.0 | 3.31× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,321.0 | 1,907.0 | 3.31× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 908.3 | 274.0 | 3.31× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 639.3 | 192.8 | 3.32× faster |
| linspace: dtype=float64 | 512 samples | 2,894.9 | 873.0 | 3.32× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,662.0 | 1,104.0 | 3.32× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,669.5 | 1,706.0 | 3.32× faster |
| Array protocol: repr | 1,024 int64 elements | 16,753.4 | 5,039.2 | 3.32× faster |
| Output reuse: std | 512 × 3, float64 | 14,593.1 | 4,389.1 | 3.32× faster |
| Arguments: index range | 8 × 3, float64 | 1,318.6 | 395.8 | 3.33× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,512.0 | 1,054.0 | 3.33× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,511.5 | 1,053.5 | 3.33× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,010.0 | 903.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,010.0 | 903.0 | 3.33× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 1,776.1 | 531.8 | 3.34× faster |
| Arguments: searchsorted right | 8 elements | 679.5 | 202.9 | 3.35× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,361.0 | 1,003.0 | 3.35× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,685.6 | 501.7 | 3.36× faster |
| Arguments: searchsorted right | 512 elements | 852.4 | 253.7 | 3.36× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,712.5 | 1,104.0 | 3.36× faster |
| ravel multi index | 3 elements | 573.1 | 170.4 | 3.36× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 1,896.5 | 562.0 | 3.37× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,415.0 | 1,305.0 | 3.38× faster |
| cumprod | 1,024 elements | 3,722.7 | 1,100.2 | 3.38× faster |
| Array method: any | 1,024 elements | 842.1 | 248.7 | 3.39× faster |
| integer remainder | 1,024 elements, int64 | 1,500.1 | 442.8 | 3.39× faster |
| Arguments: index tuple | 8 × 3, float64 | 963.5 | 284.2 | 3.39× faster |
| Output reuse: mean | 512 × 3, float64 | 5,987.5 | 1,765.8 | 3.39× faster |
| Array method: prod | 1,024 elements | 1,441.6 | 424.6 | 3.40× faster |
| random.rand | 3 elements | 384.9 | 113.2 | 3.40× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 5,117.5 | 1,505.0 | 3.40× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,411.0 | 1,003.0 | 3.40× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,411.0 | 1,003.0 | 3.40× faster |
| identity | 32 × 32 | 1,167.0 | 341.8 | 3.41× faster |
| rollaxis | 1 × 3 | 478.4 | 139.5 | 3.43× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,585.5 | 461.6 | 3.43× faster |
| Array method: sum | 3 elements | 340.4 | 99.1 | 3.43× faster |
| Arguments: std dtype | 512 × 3, float64 | 14,654.0 | 4,252.1 | 3.45× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,016.5 | 1,455.0 | 3.45× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,462.0 | 1,003.0 | 3.45× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,812.0 | 1,104.0 | 3.45× faster |
| log10 | 1,024 elements | 4,920.3 | 1,424.7 | 3.45× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,719.5 | 1,656.0 | 3.45× faster |
| Output reuse: argmax | 8 × 3, float64 | 720.5 | 208.1 | 3.46× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,311.0 | 953.0 | 3.47× faster |
| diff | 3 elements | 1,284.7 | 369.7 | 3.47× faster |
| fliplr | 3 elements | 270.1 | 77.7 | 3.48× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,511.0 | 1,004.0 | 3.50× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,512.0 | 1,004.0 | 3.50× faster |
| 2D vector addition | indexed row, tuple as left operand | 487.5 | 139.3 | 3.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,512.0 | 1,003.5 | 3.50× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,214.0 | 1,204.0 | 3.50× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,511.0 | 1,003.0 | 3.50× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,565.0 | 1,304.0 | 3.50× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,512.0 | 1,003.0 | 3.50× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 11,087.0 | 3,160.5 | 3.51× faster |
| Arguments: std ddof | 512 × 3, float64 | 14,985.8 | 4,247.0 | 3.53× faster |
| Arguments: fromiter count | 512 Python integers | 7,093.6 | 2,009.3 | 3.53× faster |
| matmul | 1,024 elements | 743.7 | 210.5 | 3.53× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,569.4 | 443.7 | 3.54× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 1,846.3 | 521.8 | 3.54× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,155.3 | 608.9 | 3.54× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 492.2 | 139.0 | 3.54× faster |
| int64 | scalar 3 | 215.8 | 60.8 | 3.55× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 483.3 | 136.0 | 3.55× faster |
| frombuffer.offset | 3 elements | 396.7 | 111.6 | 3.55× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 489.5 | 137.3 | 3.57× faster |
| meshgrid | two 32-element vectors | 7,309.7 | 2,050.1 | 3.57× faster |
| Output reuse: stack | 8 × 3, float64 | 1,745.5 | 487.2 | 3.58× faster |
| Output reuse: clip | 8 × 3, float64 | 1,491.8 | 416.1 | 3.59× faster |
| ix  | 1,024 elements | 1,557.1 | 433.9 | 3.59× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 501.8 | 139.6 | 3.59× faster |
| Output reuse: argmin | 8 × 3, float64 | 730.7 | 203.0 | 3.60× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 485.3 | 134.8 | 3.60× faster |
| mod | 1,024 elements | 4,398.1 | 1,221.4 | 3.60× faster |
| squared distance | 1,024 elements | 1,132.6 | 314.5 | 3.60× faster |
| remainder | 1,024 elements | 4,362.2 | 1,210.0 | 3.61× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 492.5 | 136.6 | 3.61× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 501.4 | 139.0 | 3.61× faster |
| 3D vector addition | indexed row, tuple as left operand | 502.9 | 139.4 | 3.61× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,665.7 | 461.5 | 3.61× faster |
| argmax | 1,024 elements | 1,038.0 | 287.5 | 3.61× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,505.2 | 416.4 | 3.61× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,716.0 | 1,304.0 | 3.62× faster |
| Arguments: std correction | 512 × 3, float64 | 14,867.1 | 4,110.0 | 3.62× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,910.0 | 803.0 | 3.62× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 498.7 | 137.1 | 3.64× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,014.0 | 1,103.0 | 3.64× faster |
| diff | 1,024 elements | 1,526.3 | 418.1 | 3.65× faster |
| fliplr | 1,024 elements | 285.5 | 78.2 | 3.65× faster |
| ones like | 1,024 elements | 888.0 | 243.2 | 3.65× faster |
| 2D vector addition | indexed row, tuple as right operand | 497.7 | 136.3 | 3.65× faster |
| deg2rad | 1,024 elements | 1,013.6 | 277.4 | 3.65× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 500.8 | 137.0 | 3.66× faster |
| identity | 2 × 2 | 925.9 | 252.6 | 3.67× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,311.0 | 903.0 | 3.67× faster |
| fromiter | 1,024 elements | 13,154.0 | 3,576.9 | 3.68× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,511.0 | 953.0 | 3.68× faster |
| stack | 3 elements | 1,247.2 | 338.1 | 3.69× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 508.3 | 137.7 | 3.69× faster |
| integer operator.matmul | 3 elements, int64 | 438.2 | 118.5 | 3.70× faster |
| radians | 1,024 elements | 1,026.3 | 277.2 | 3.70× faster |
| where | 3 elements | 451.6 | 121.7 | 3.71× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 506.6 | 136.5 | 3.71× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,710.4 | 1,537.4 | 3.71× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,002.3 | 1,882.5 | 3.72× faster |
| nonzero | 1,024 elements | 2,073.0 | 556.1 | 3.73× faster |
| linspace: dtype=int64 | 512 samples | 3,482.0 | 933.2 | 3.73× faster |
| 3D vector addition | indexed row, tuple as right operand | 509.9 | 136.5 | 3.74× faster |
| zeros like: dtype=bool | 8 elements | 712.5 | 190.6 | 3.74× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 8,629.0 | 2,307.0 | 3.74× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,491.7 | 395.8 | 3.77× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,491.8 | 395.8 | 3.77× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,411.5 | 903.0 | 3.78× faster |
| take | 3 elements | 640.3 | 169.4 | 3.78× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,131.1 | 563.2 | 3.78× faster |
| ix  | 3 elements | 1,589.0 | 419.7 | 3.79× faster |
| linspace: retstep=True | 512 samples | 2,669.2 | 702.4 | 3.80× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,044.7 | 274.0 | 3.81× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 10,335.0 | 2,709.0 | 3.82× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 10,535.0 | 2,759.0 | 3.82× faster |
| moveaxis | 1 × 3 | 1,965.8 | 514.8 | 3.82× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,521.5 | 1,705.0 | 3.82× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 923.2 | 240.9 | 3.83× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,461.5 | 903.0 | 3.83× faster |
| zeros like: dtype=int | 8 elements | 712.5 | 185.6 | 3.84× faster |
| where | 1,024 elements | 1,013.6 | 263.6 | 3.85× faster |
| linspace: dtype=bool | 512 samples | 3,170.9 | 822.8 | 3.85× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,708.5 | 702.0 | 3.86× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 902.7 | 233.4 | 3.87× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,511.5 | 903.0 | 3.89× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,541.0 | 3,211.0 | 3.91× faster |
| around | 1,024 elements | 805.8 | 206.3 | 3.91× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,545.1 | 391.3 | 3.95× faster |
| flatnonzero | 1,024 elements | 2,408.8 | 609.9 | 3.95× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 403.6 | 102.1 | 3.95× faster |
| broadcast shapes | 1,024 elements | 849.6 | 214.8 | 3.96× faster |
| expand dims | 1,024 elements | 1,145.1 | 289.5 | 3.96× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 405.5 | 102.5 | 3.96× faster |
| Output reuse: var | 512 × 3, float64 | 13,918.2 | 3,516.4 | 3.96× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 392.0 | 98.6 | 3.98× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 405.9 | 101.9 | 3.98× faster |
| broadcast shapes | 3 elements | 848.6 | 212.8 | 3.99× faster |
| 2D vector subtraction | existing row, tuple as right operand | 406.8 | 102.0 | 3.99× faster |
| rollaxis | 16 × 64 | 475.4 | 119.1 | 3.99× faster |
| isposinf | 1,024 elements | 1,225.8 | 306.5 | 4.00× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,454.0 | 4,114.0 | 4.00× faster |
| expand dims | 3 elements | 1,150.1 | 287.5 | 4.00× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,013.0 | 1,003.0 | 4.00× faster |
| zeros like: dtype=bool | 512 elements | 762.6 | 190.6 | 4.00× faster |
| 2D vector addition | existing row, tuple as right operand | 410.0 | 102.2 | 4.01× faster |
| 3D vector addition | existing row, tuple as right operand | 422.3 | 105.1 | 4.02× faster |
| Array method: all | 3 elements | 580.4 | 144.3 | 4.02× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 417.1 | 103.3 | 4.04× faster |
| hstack | 1,024 elements | 1,289.4 | 319.3 | 4.04× faster |
| 3D vector subtraction | existing row, tuple as left operand | 416.2 | 102.7 | 4.05× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,485.5 | 1,106.2 | 4.05× faster |
| ptp | 1,024 elements | 1,324.0 | 326.4 | 4.06× faster |
| 2D vector subtraction | existing row, tuple as left operand | 411.0 | 101.3 | 4.06× faster |
| 3D vector addition | existing row, tuple as left operand | 421.6 | 103.9 | 4.06× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,319.0 | 1,304.0 | 4.08× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 400.6 | 97.8 | 4.10× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,479.9 | 361.2 | 4.10× faster |
| 3D vector subtraction | existing row, tuple as right operand | 422.7 | 102.7 | 4.12× faster |
| Output reuse: amax | 512 × 3, float64 | 7,819.2 | 1,897.7 | 4.12× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 425.2 | 102.8 | 4.14× faster |
| bincount | 1,024 elements | 1,169.0 | 282.5 | 4.14× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,910.0 | 703.0 | 4.14× faster |
| integer divide | 3 elements, int64 | 473.2 | 114.3 | 4.14× faster |
| unique: return index | 512 elements | 7,310.0 | 1,756.0 | 4.16× faster |
| full | 3 elements | 409.1 | 98.2 | 4.17× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,576.8 | 1,096.0 | 4.18× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 8,428.0 | 2,006.0 | 4.20× faster |
| Array protocol: reversed | 1,024 int64 elements | 20,929.6 | 4,974.4 | 4.21× faster |
| Output reuse: nanmax | 512 × 3, float64 | 8,504.2 | 2,019.5 | 4.21× faster |
| full like | 3 elements | 510.3 | 121.1 | 4.21× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,887.5 | 446.5 | 4.23× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,475.4 | 1,055.4 | 4.24× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 418.2 | 98.5 | 4.25× faster |
| array split | 1,024 elements | 4,145.0 | 974.2 | 4.25× faster |
| integer true divide | 3 elements, int64 | 496.7 | 116.6 | 4.26× faster |
| interp | 3 elements | 507.8 | 119.1 | 4.26× faster |
| Arguments: var dtype | 512 × 3, float64 | 14,430.8 | 3,379.4 | 4.27× faster |
| interp | 1,024 elements | 3,027.2 | 707.6 | 4.28× faster |
| broadcast to | 3 elements | 1,557.7 | 360.8 | 4.32× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,129.9 | 1,177.2 | 4.36× faster |
| meshgrid | two 3-element vectors | 6,672.4 | 1,527.3 | 4.37× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,124.8 | 1,172.2 | 4.37× faster |
| Arguments: var ddof | 512 × 3, float64 | 14,377.3 | 3,288.1 | 4.37× faster |
| cumsum | 1,024 elements | 3,769.2 | 860.6 | 4.38× faster |
| Arguments: var correction | 512 × 3, float64 | 14,268.4 | 3,242.4 | 4.40× faster |
| zeros like: dtype=int | 512 elements | 863.0 | 195.7 | 4.41× faster |
| linspace: endpoint=False | 512 samples | 2,483.5 | 561.9 | 4.42× faster |
| operator.matmul | 3 elements | 374.7 | 84.7 | 4.42× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,618.6 | 365.3 | 4.43× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,221.0 | 1,404.0 | 4.43× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,001.9 | 451.5 | 4.43× faster |
| 2D vector cross product | pre-existing rows | 312.6 | 70.5 | 4.43× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 28,497.6 | 6,422.0 | 4.44× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,508.6 | 561.9 | 4.46× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 508.2 | 113.8 | 4.47× faster |
| 2D vector addition | existing row, tuple as left operand | 405.5 | 90.8 | 4.47× faster |
| dot | 1,024 elements | 672.5 | 150.4 | 4.47× faster |
| split | 1,024 elements | 4,658.7 | 1,039.5 | 4.48× faster |
| Output reuse: take | 512 × 3, float64 | 2,141.3 | 476.9 | 4.49× faster |
| degrees | 1,024 elements | 1,021.1 | 227.2 | 4.49× faster |
| unique with inverse indices | 512 elements, int64, reversed | 9,931.0 | 2,207.0 | 4.50× faster |
| rad2deg | 1,024 elements | 1,015.7 | 225.7 | 4.50× faster |
| repeat | 3 elements | 644.3 | 143.0 | 4.51× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,540.2 | 341.2 | 4.51× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 9,981.5 | 2,207.0 | 4.52× faster |
| Output reuse: stack | 512 × 3, float64 | 4,850.8 | 1,070.6 | 4.53× faster |
| zeros like: dtype=float | 512 elements | 868.0 | 190.7 | 4.55× faster |
| Array protocol: iter | 1,024 int64 elements | 22,138.4 | 4,845.7 | 4.57× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,745.8 | 381.2 | 4.58× faster |
| integer operator.true divide | 3 elements, int64 | 526.2 | 114.8 | 4.58× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,660.5 | 361.2 | 4.60× faster |
| clip | 1,024 elements | 1,610.4 | 348.3 | 4.62× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,358.3 | 1,156.9 | 4.63× faster |
| Output reuse: logical xor | 8 × 3, float64 | 893.1 | 192.8 | 4.63× faster |
| round | 1,024 elements | 817.4 | 176.2 | 4.64× faster |
| inner | 1,024 elements | 747.5 | 161.0 | 4.64× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,461.3 | 314.5 | 4.65× faster |
| Output reuse: logical or | 8 × 3, float64 | 852.5 | 182.7 | 4.67× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,790.3 | 811.8 | 4.67× faster |
| Output reuse: logical and | 8 × 3, float64 | 903.2 | 192.8 | 4.68× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 26,019.1 | 5,544.0 | 4.69× faster |
| distance | 1,024 elements | 1,608.4 | 342.4 | 4.70× faster |
| broadcast to | 1,024 elements | 1,552.7 | 330.4 | 4.70× faster |
| split | 3 elements | 4,112.1 | 874.0 | 4.70× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,622.0 | 1,405.0 | 4.71× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,441.0 | 304.5 | 4.73× faster |
| squared length | 1,024 elements | 697.4 | 146.6 | 4.76× faster |
| zeros like: dtype=float | 8 elements | 812.7 | 170.6 | 4.76× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 28,643.0 | 6,010.6 | 4.77× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,220.5 | 1,304.0 | 4.77× faster |
| inner | 3 elements | 440.5 | 92.2 | 4.78× faster |
| array | 1,024 elements | 17,713.1 | 3,702.9 | 4.78× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,522.0 | 1,354.5 | 4.82× faster |
| array split | 3 elements | 3,694.0 | 765.9 | 4.82× faster |
| Array method: mean | 1,024 elements | 1,433.6 | 296.5 | 4.84× faster |
| dot | 3 elements | 335.0 | 69.2 | 4.84× faster |
| 3D vector dot product | pre-existing rows | 339.3 | 69.9 | 4.85× faster |
| 2D vector dot product | pre-existing rows | 334.0 | 68.4 | 4.88× faster |
| prod | 1,024 elements | 1,862.2 | 380.2 | 4.90× faster |
| operator.matmul | 1,024 elements | 747.0 | 152.5 | 4.90× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,991.2 | 811.9 | 4.92× faster |
| interp.unordered | 3 elements | 510.8 | 103.7 | 4.93× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,127.3 | 431.5 | 4.93× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,704.9 | 345.0 | 4.94× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,042.0 | 411.4 | 4.96× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,001.9 | 401.3 | 4.99× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 26,693.6 | 5,347.8 | 4.99× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,098.7 | 1,410.6 | 5.03× faster |
| Output reuse: prod | 512 × 3, float64 | 4,373.8 | 862.6 | 5.07× faster |
| argwhere | 1,024 elements | 3,295.3 | 643.3 | 5.12× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,146.1 | 223.3 | 5.13× faster |
| Output reuse: sum | 8 × 3, float64 | 1,364.9 | 263.8 | 5.17× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,531.6 | 294.3 | 5.20× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,779.0 | 1,298.9 | 5.22× faster |
| Array method: mean | 3 elements | 1,355.9 | 258.6 | 5.24× faster |
| vector norm: ord=1, axis=0 | 8 elements | 953.2 | 180.7 | 5.28× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 2,859.8 | 541.9 | 5.28× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,789.2 | 527.7 | 5.29× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,784.8 | 903.2 | 5.30× faster |
| Output reuse: prod | 8 × 3, float64 | 1,131.5 | 213.1 | 5.31× faster |
| amin | 1,024 elements | 1,005.6 | 188.9 | 5.32× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,920.0 | 1,104.0 | 5.36× faster |
| amax | 1,024 elements | 1,012.6 | 186.3 | 5.44× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,721.4 | 862.6 | 5.47× faster |
| std | 1,024 elements | 5,499.4 | 1,000.1 | 5.50× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,348.0 | 421.5 | 5.57× faster |
| Arguments: index memoryview | 8 × 3, float64 | 963.6 | 172.6 | 5.58× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,170.5 | 1,104.0 | 5.59× faster |
| 3D vector squared length | pre-existing rows | 367.3 | 65.6 | 5.60× faster |
| 2D vector squared length | pre-existing rows | 367.2 | 65.4 | 5.61× faster |
| Output reuse: isneginf | 8 × 3, float64 | 913.3 | 162.4 | 5.62× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,775.1 | 314.6 | 5.64× faster |
| argmin | 3 elements | 706.1 | 124.6 | 5.67× faster |
| Output reuse: nanmin | 512 × 3, float64 | 8,529.6 | 1,502.0 | 5.68× faster |
| squared length | 3 elements | 371.4 | 65.1 | 5.71× faster |
| linalg.det | 32 × 32 | 5,728.4 | 1,001.6 | 5.72× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,321.0 | 1,104.0 | 5.73× faster |
| Arguments: unique options | 512 elements | 14,882.4 | 2,582.7 | 5.76× faster |
| argmax | 3 elements | 718.1 | 124.6 | 5.76× faster |
| determinant | 32 × 32 | 5,779.9 | 1,001.6 | 5.77× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,866.1 | 842.3 | 5.78× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,819.5 | 1,003.0 | 5.80× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,825.7 | 314.6 | 5.80× faster |
| Output reuse: amin | 8 × 3, float64 | 1,238.1 | 213.1 | 5.81× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,422.0 | 1,104.0 | 5.82× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 38,126.5 | 6,522.0 | 5.85× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,729.4 | 294.3 | 5.88× faster |
| unique: return index, return counts, return inverse | 512 elements | 14,590.0 | 2,478.5 | 5.89× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,123.8 | 190.7 | 5.89× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,398.8 | 406.0 | 5.91× faster |
| unique with inverse indices | 512 elements, float64, reversed | 10,684.0 | 1,806.0 | 5.92× faster |
| diagflat | 32 elements | 2,418.3 | 407.1 | 5.94× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,448.4 | 411.4 | 5.95× faster |
| ones | 3 elements | 519.4 | 87.2 | 5.96× faster |
| around | 3 elements | 708.6 | 118.1 | 6.00× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,020.0 | 1,003.0 | 6.00× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,252.6 | 208.0 | 6.02× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,577.2 | 258.8 | 6.09× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,519.0 | 903.0 | 6.11× faster |
| hstack | 3 elements | 867.4 | 140.9 | 6.16× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 9,161.3 | 1,485.1 | 6.17× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,538.6 | 411.4 | 6.17× faster |
| Output reuse: amax | 8 × 3, float64 | 1,441.1 | 233.4 | 6.17× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,363.1 | 381.3 | 6.20× faster |
| Array protocol: contains | 1,024 int64 elements | 1,097.4 | 177.0 | 6.20× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,068.2 | 1,136.6 | 6.22× faster |
| argmin | 1,024 elements | 1,029.5 | 164.9 | 6.24× faster |
| isclose | 1,024 elements | 9,614.9 | 1,533.8 | 6.27× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 9,126.3 | 1,445.0 | 6.32× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,408.3 | 381.3 | 6.32× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,718.0 | 903.0 | 6.33× faster |
| Output reuse: take | 8 × 3, float64 | 1,156.9 | 182.7 | 6.33× faster |
| unique: return index | 8 elements | 2,418.3 | 381.3 | 6.34× faster |
| diagflat | 3 elements | 2,166.2 | 340.8 | 6.36× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 9,201.5 | 1,444.9 | 6.37× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,421.0 | 1,003.0 | 6.40× faster |
| Output reuse: amin | 512 × 3, float64 | 8,017.1 | 1,248.3 | 6.42× faster |
| sum | 1,024 elements | 1,038.2 | 161.6 | 6.42× faster |
| Output reuse: any | 8 × 3, float64 | 1,370.0 | 213.1 | 6.43× faster |
| cumsum | 3 elements | 882.0 | 137.0 | 6.44× faster |
| outer | 3 elements | 943.8 | 146.5 | 6.44× faster |
| argsort | 3 elements, non-monotonic | 758.4 | 117.6 | 6.45× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,294.4 | 200.7 | 6.45× faster |
| ones like | 3 elements | 665.7 | 101.7 | 6.55× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,919.0 | 903.0 | 6.55× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,919.5 | 903.0 | 6.56× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 10,634.0 | 1,605.0 | 6.63× faster |
| ravel multi index | 1,024 elements | 3,631.7 | 547.1 | 6.64× faster |
| linspace: dtype=float64 | 8 samples | 2,533.7 | 381.3 | 6.64× faster |
| zeros like | 1,024 elements | 858.2 | 128.7 | 6.67× faster |
| Output reuse: all | 8 × 3, float64 | 1,354.8 | 203.0 | 6.67× faster |
| ptp | 3 elements | 1,175.5 | 174.9 | 6.72× faster |
| isneginf | 3 elements | 704.1 | 104.2 | 6.76× faster |
| linspace | 1,024 elements | 2,636.7 | 388.7 | 6.78× faster |
| tile | 1,024 elements | 2,115.3 | 310.4 | 6.81× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,319.2 | 192.8 | 6.84× faster |
| linspace: dtype=int64 | 8 samples | 2,854.8 | 416.4 | 6.86× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,518.0 | 802.0 | 6.88× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,221.0 | 903.0 | 6.89× faster |
| random.uniform | 3 elements | 1,028.0 | 148.6 | 6.92× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 12,568.0 | 1,816.2 | 6.92× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,618.7 | 233.4 | 6.94× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,126.5 | 162.4 | 6.94× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,628.7 | 233.4 | 6.98× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,618.0 | 802.5 | 7.00× faster |
| linspace: endpoint=False | 8 samples | 2,122.3 | 301.0 | 7.05× faster |
| linspace: dtype=bool | 8 samples | 2,724.3 | 386.3 | 7.05× faster |
| linspace: retstep=True | 8 samples | 2,317.9 | 326.1 | 7.11× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,421.0 | 903.0 | 7.11× faster |
| round | 3 elements | 648.3 | 91.1 | 7.12× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,718.0 | 802.5 | 7.13× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,612.7 | 223.2 | 7.23× faster |
| any | 3 elements | 1,050.9 | 143.5 | 7.32× faster |
| searchsorted | 3 elements | 614.9 | 83.2 | 7.39× faster |
| zeros like | 3 elements | 630.8 | 84.4 | 7.47× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,684.6 | 223.2 | 7.55× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 2,915.0 | 381.3 | 7.64× faster |
| nansum | 1,024 elements, finite/NaN | 3,701.5 | 478.4 | 7.74× faster |
| linspace: array endpoints, axis=1 | 512 samples | 11,343.9 | 1,465.0 | 7.74× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,220.0 | 803.0 | 7.75× faster |
| allclose | 1,024 elements | 10,832.8 | 1,397.3 | 7.75× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 23,395.1 | 2,970.2 | 7.88× faster |
| interp.periodic | 3 elements | 4,981.6 | 631.9 | 7.88× faster |
| prod | 3 elements | 856.6 | 108.6 | 7.89× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,370.5 | 803.0 | 7.93× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,434.9 | 180.6 | 7.95× faster |
| any | 1,024 elements | 1,151.1 | 144.0 | 7.99× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,224.0 | 903.0 | 8.00× faster |
| interp.unordered | 1,024 elements | 38,195.1 | 4,734.5 | 8.07× faster |
| indices | 2 × 2 | 1,547.3 | 190.4 | 8.13× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,689.3 | 324.7 | 8.28× faster |
| mean | 1,024 elements | 1,572.7 | 189.4 | 8.30× faster |
| amax | 3 elements | 895.1 | 107.5 | 8.33× faster |
| 2D vector squared distance | pre-existing rows | 581.0 | 69.4 | 8.37× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 24,566.5 | 2,930.1 | 8.38× faster |
| squared distance | 3 elements | 589.8 | 69.8 | 8.45× faster |
| 3D vector squared distance | pre-existing rows | 588.6 | 69.6 | 8.46× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,055.8 | 2,950.1 | 8.49× faster |
| amin | 3 elements | 896.2 | 105.1 | 8.53× faster |
| cumprod | 3 elements | 899.1 | 105.1 | 8.55× faster |
| Arguments: interp period | 8 elements | 5,654.6 | 649.5 | 8.71× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,102.2 | 240.9 | 8.73× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,576.0 | 3,005.3 | 8.84× faster |
| isposinf | 3 elements | 922.9 | 104.1 | 8.87× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,227.6 | 250.8 | 8.88× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 26,445.6 | 2,960.2 | 8.93× faster |
| clip | 3 elements | 1,260.9 | 139.1 | 9.06× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,947.3 | 2,960.2 | 9.10× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 26,867.0 | 2,940.1 | 9.14× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,892.6 | 203.0 | 9.32× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 16,720.8 | 1,767.5 | 9.46× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 28,010.9 | 2,960.1 | 9.46× faster |
| 3D vector length (norm) | pre-existing rows | 717.6 | 75.6 | 9.49× faster |
| fabs | 1,024 elements | 1,856.2 | 194.3 | 9.55× faster |
| roll | 1,024 elements | 3,933.7 | 411.6 | 9.56× faster |
| Output reuse: mean | 8 × 3, float64 | 2,136.2 | 223.3 | 9.57× faster |
| linalg.norm | 3 elements | 712.1 | 74.4 | 9.57× faster |
| 2D vector length (norm) | pre-existing rows | 723.2 | 75.2 | 9.62× faster |
| cross | 1,024 × 3 | 15,290.3 | 1,580.4 | 9.67× faster |
| 3D vector distance | pre-existing rows | 952.4 | 98.3 | 9.69× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,886.5 | 190.6 | 9.90× faster |
| Output reuse: any | 512 × 3, float64 | 4,724.0 | 476.9 | 9.91× faster |
| distance | 3 elements | 987.8 | 98.0 | 10.08× faster |
| all | 3 elements | 1,113.9 | 109.8 | 10.14× faster |
| sum | 3 elements | 938.6 | 92.2 | 10.18× faster |
| 2D vector distance | pre-existing rows | 1,045.6 | 99.0 | 10.56× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,315.0 | 692.4 | 10.56× faster |
| mean | 3 elements | 1,447.1 | 134.5 | 10.76× faster |
| nansum | 3 elements, finite/NaN | 2,038.1 | 187.4 | 10.88× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,435.6 | 223.2 | 10.91× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 55,434.0 | 5,017.0 | 11.05× faster |
| normalize | 3 elements | 1,076.1 | 95.4 | 11.28× faster |
| sort | 1,024 elements, non-monotonic, repeated | 16,171.7 | 1,420.2 | 11.39× faster |
| Output reuse: std | 8 × 3, float64 | 5,652.5 | 487.1 | 11.60× faster |
| 3D vector normalization | pre-existing rows | 1,114.7 | 94.9 | 11.75× faster |
| random.randint | 3 elements | 2,440.3 | 206.9 | 11.79× faster |
| 2D vector normalization | pre-existing rows | 1,114.3 | 94.2 | 11.83× faster |
| Output reuse: all | 512 × 3, float64 | 5,256.8 | 436.4 | 12.05× faster |
| Output reuse: var | 8 × 3, float64 | 4,673.3 | 375.5 | 12.45× faster |
| unique: return counts | 8 elements | 4,395.1 | 351.2 | 12.51× faster |
| determinant | 3 × 3 | 1,356.8 | 108.2 | 12.54× faster |
| linalg.det | 3 × 3 | 1,371.6 | 109.2 | 12.56× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 27,850.4 | 2,177.5 | 12.79× faster |
| tile | 3 elements | 1,845.2 | 143.0 | 12.90× faster |
| linspace | 3 elements | 2,179.2 | 168.3 | 12.95× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,066.3 | 385.6 | 13.14× faster |
| roll | 3 elements | 3,666.1 | 275.6 | 13.30× faster |
| Arguments: unique equal nan | 8 elements | 4,630.2 | 345.0 | 13.42× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 29,987.6 | 2,167.4 | 13.84× faster |
| argwhere | 3 elements | 1,487.5 | 107.2 | 13.88× faster |
| linspace: array endpoints, axis=1 | 8 samples | 6,833.4 | 491.7 | 13.90× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,106.8 | 365.3 | 13.98× faster |
| nanmin | 3 elements, finite/NaN | 1,528.3 | 109.1 | 14.01× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 30,103.2 | 2,137.3 | 14.08× faster |
| nanmax | 3 elements, finite/NaN | 1,571.2 | 110.1 | 14.27× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,289.4 | 370.4 | 14.28× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,646.2 | 511.8 | 14.94× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 28,514.6 | 1,901.3 | 15.00× faster |
| Arguments: var correction | 8 × 3, float64 | 4,746.8 | 314.6 | 15.09× faster |
| Array protocol: contains | 3 int64 elements | 933.0 | 61.3 | 15.22× faster |
| mean method: out | 512 × 4 × 3, float64 | 26,726.5 | 1,725.9 | 15.49× faster |
| Arguments: unique options | 8 elements | 8,022.8 | 507.4 | 15.81× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 26,721.5 | 1,675.8 | 15.95× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,532.8 | 345.0 | 16.04× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,318.5 | 1,655.6 | 16.50× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,353.7 | 1,655.6 | 16.52× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 75,852.0 | 4,515.0 | 16.80× faster |
| Arguments: std correction | 8 × 3, float64 | 5,456.8 | 314.6 | 17.35× faster |
| Output reuse: ptp | 512 × 3, float64 | 15,952.9 | 852.4 | 18.72× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,306.7 | 1,269.4 | 19.94× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,121.0 | 1,259.3 | 19.95× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,161.8 | 1,224.1 | 21.37× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,237.1 | 1,219.0 | 21.52× faster |
| unique | 3 elements | 4,258.0 | 192.0 | 22.18× faster |
| std | 3 elements | 4,753.4 | 193.3 | 24.59× faster |
| isclose | 3 elements | 7,830.0 | 267.6 | 29.26× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 18,505.3 | 578.4 | 31.99× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 18,804.4 | 571.9 | 32.88× faster |
| unique: axis=0, return counts | 512 × 2 | 127,456.4 | 3,682.6 | 34.61× faster |
| unique: axis=0, return counts | 8 × 2 | 15,678.7 | 451.6 | 34.72× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 144,083.5 | 3,933.5 | 36.63× faster |
| unique: axis=0, return index | 512 × 2 | 125,023.2 | 3,311.3 | 37.76× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 193,810.3 | 5,099.5 | 38.01× faster |
| allclose | 3 elements | 9,011.0 | 151.0 | 59.68× faster |
| 3D vector cross product | pre-existing rows | 10,186.5 | 89.5 | 113.82× faster |
| cross | 3 elements | 10,678.5 | 91.5 | 116.70× faster |
| Array protocol: repr | 3 int64 elements | 12,349.3 | 99.4 | 124.24× faster |
| unique: axis=0, return index | 8 × 2 | 77,972.0 | 431.5 | 180.70× faster |
| coplanar | 4 points | 12,414.7 | 45.4 | 273.45× faster |
| coplanar | 1,024 points | 643,351.2 | 901.7 | 713.49× faster |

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

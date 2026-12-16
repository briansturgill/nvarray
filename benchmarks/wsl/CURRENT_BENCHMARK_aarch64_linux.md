# nvarray full benchmark (aarch64, linux)

**2026-12-15 17:58 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1990/1997**
Median nvarray vs NumPy: **2.11× faster** · Average nvarray vs NumPy: **3.65× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| result type **NumPy wins** | 1,024 elements | 172.9 | 341.7 | 1.98× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 58.9 | 61.4 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 59.4 | 61.4 | 1.03× slower |
| asarray **NumPy wins** | 1,024 elements | 59.9 | 61.4 | 1.03× slower |
| Array method: tolist.rows.int **NumPy wins** | 3 × 3 int64 | 126.4 | 128.9 | 1.02× slower |
| asarray **NumPy wins** | 3 elements | 59.4 | 60.4 | 1.02× slower |
| Array protocol: len | 3 int64 elements | 53.8 | 53.8 | same speed |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,120.0 | 1,119.0 | 1.00× faster |
| Array protocol: len | 1,024 int64 elements | 53.8 | 53.7 | 1.00× faster |
| Array method: tobytes | 1,024 elements | 210.9 | 208.2 | 1.01× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.5 | 2,849.0 | 1.02× faster |
| Array method: tolist | 3 elements | 135.0 | 130.6 | 1.03× faster |
| Array method: tolist | 1,024 elements | 16,089.1 | 15,510.1 | 1.04× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 86,083.6 | 82,660.2 | 1.04× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 72,944.4 | 68,897.4 | 1.06× faster |
| Arguments: asarray copy | 8 × 3, float64 | 182.7 | 172.5 | 1.06× faster |
| Arguments: array copy | 512 × 3, float64 | 182.7 | 172.5 | 1.06× faster |
| Array method: transpose | 3 elements | 188.3 | 177.6 | 1.06× faster |
| interp | 1,024 elements | 3,320.3 | 3,092.5 | 1.07× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,323.0 | 1,221.0 | 1.08× faster |
| Array method: tobytes | 3 elements | 99.3 | 91.2 | 1.09× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,221.0 | 1,119.0 | 1.09× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,221.0 | 1,119.0 | 1.09× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,221.0 | 1,119.0 | 1.09× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,119.5 | 1,018.0 | 1.10× faster |
| in-place mod | 1,024 elements | 2,233.0 | 2,030.0 | 1.10× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 70,505.5 | 63,784.7 | 1.11× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 1,017.5 | 916.0 | 1.11× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 1,018.0 | 916.0 | 1.11× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 1,018.0 | 916.0 | 1.11× faster |
| Array method: tolist.rows | 3 × 3 float64 | 198.4 | 177.6 | 1.12× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,850.0 | 2,544.0 | 1.12× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 915.5 | 814.0 | 1.12× faster |
| Arguments: array copy | 8 × 3, float64 | 182.7 | 162.4 | 1.12× faster |
| Arguments: asarray copy | 512 × 3, float64 | 182.7 | 162.4 | 1.12× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 916.0 | 814.0 | 1.13× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 916.0 | 814.0 | 1.13× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,103.0 | 966.9 | 1.14× faster |
| in-place power | 3 elements | 812.0 | 710.0 | 1.14× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,155.0 | 2,748.0 | 1.15× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,170.5 | 1,018.0 | 1.15× faster |
| Output reuse: degrees | 8 × 3, float64 | 304.5 | 263.9 | 1.15× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,307.5 | 2,850.0 | 1.16× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,303.1 | 50,102.6 | 1.16× faster |
| Array protocol: reversed | 3 int64 elements | 286.4 | 245.5 | 1.17× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 713.0 | 611.0 | 1.17× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,217.3 | 2,750.4 | 1.17× faster |
| Arguments: astype copy | 512 × 3, float64 | 203.0 | 172.6 | 1.18× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,018.0 | 865.0 | 1.18× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,323.0 | 1,119.0 | 1.18× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,323.0 | 1,119.0 | 1.18× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,257.0 | 2,748.0 | 1.19× faster |
| Output reuse: ceil | 512 × 3, float64 | 517.6 | 436.4 | 1.19× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,221.0 | 1,018.0 | 1.20× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,221.0 | 1,018.0 | 1.20× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,221.0 | 1,018.0 | 1.20× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 916.0 | 763.5 | 1.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,222.0 | 1,018.0 | 1.20× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,222.0 | 1,018.0 | 1.20× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,341.0 | 1,934.0 | 1.21× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,460.0 | 2,849.0 | 1.21× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 865.5 | 712.0 | 1.22× faster |
| Arguments: astype copy | 8 × 3, float64 | 197.9 | 162.4 | 1.22× faster |
| Output reuse: divmod | 8 × 3, float64 | 756.1 | 619.1 | 1.22× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,119.0 | 915.5 | 1.22× faster |
| Array method: prod | 1,024 elements | 1,437.1 | 1,168.7 | 1.23× faster |
| Output reuse: sign | 512 × 3, float64 | 1,025.1 | 832.3 | 1.23× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 10,177.0 | 8,243.0 | 1.23× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,228.1 | 989.6 | 1.24× faster |
| fromiter | 1,024 elements | 13,545.6 | 10,911.9 | 1.24× faster |
| Array method: ravel | 1,024 elements | 111.4 | 89.5 | 1.24× faster |
| Array method: ravel | 3 elements | 111.9 | 89.6 | 1.25× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,526.0 | 1,221.0 | 1.25× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 355.2 | 284.2 | 1.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,018.0 | 814.5 | 1.25× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,018.0 | 814.5 | 1.25× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 1,017.5 | 814.0 | 1.25× faster |
| in-place mod | 3 elements | 1,015.0 | 812.0 | 1.25× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,526.5 | 1,221.0 | 1.25× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,018.0 | 814.0 | 1.25× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 1,018.0 | 814.0 | 1.25× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,272.5 | 1,017.0 | 1.25× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,188.0 | 1,731.0 | 1.26× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,348.6 | 1,064.8 | 1.27× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,612.5 | 2,849.0 | 1.27× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,612.5 | 2,849.0 | 1.27× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,358.0 | 2,646.0 | 1.27× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,425.0 | 1,120.0 | 1.27× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,137.0 | 1,679.5 | 1.27× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,424.0 | 1,119.0 | 1.27× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,425.0 | 1,119.5 | 1.27× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,425.0 | 1,119.5 | 1.27× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,425.0 | 1,119.0 | 1.27× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,425.0 | 1,119.0 | 1.27× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,425.0 | 1,119.0 | 1.27× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,425.0 | 1,119.0 | 1.27× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,170.5 | 916.0 | 1.28× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,170.5 | 915.5 | 1.28× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 913.4 | 710.5 | 1.29× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 916.0 | 712.0 | 1.29× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 916.0 | 712.0 | 1.29× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 9,974.0 | 7,734.0 | 1.29× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,577.5 | 1,221.0 | 1.29× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,120.0 | 865.0 | 1.29× faster |
| sqrt | 1,024 elements | 562.8 | 433.9 | 1.30× faster |
| Output reuse: isnan | 512 × 3, float64 | 507.4 | 390.8 | 1.30× faster |
| zeros | 1,024 elements | 209.5 | 161.3 | 1.30× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,323.0 | 1,018.0 | 1.30× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,323.0 | 1,018.0 | 1.30× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,323.0 | 1,018.0 | 1.30× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,323.0 | 1,018.0 | 1.30× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,323.0 | 1,018.0 | 1.30× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,323.0 | 1,018.0 | 1.30× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,323.0 | 1,018.0 | 1.30× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,323.0 | 1,018.0 | 1.30× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,323.0 | 1,018.0 | 1.30× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,323.0 | 1,018.0 | 1.30× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,323.0 | 1,017.5 | 1.30× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,323.0 | 1,017.0 | 1.30× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,323.0 | 1,017.0 | 1.30× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,323.0 | 1,017.0 | 1.30× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,053.0 | 2,341.0 | 1.30× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,730.0 | 1,323.0 | 1.31× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,730.0 | 1,323.0 | 1.31× faster |
| integer mod | 1,024 elements, int64 | 1,635.4 | 1,250.5 | 1.31× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,460.5 | 2,646.0 | 1.31× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,664.0 | 2,798.5 | 1.31× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 933.7 | 710.5 | 1.31× faster |
| Output reuse: isinf | 512 × 3, float64 | 507.5 | 385.7 | 1.32× faster |
| concatenate | 3 elements | 400.4 | 303.5 | 1.32× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 751.0 | 568.3 | 1.32× faster |
| Arguments: fromiter count | 512 Python integers | 7,672.8 | 5,800.3 | 1.32× faster |
| iterable | 1,024 elements | 99.5 | 75.1 | 1.32× faster |
| float64 | scalar 3 | 112.7 | 84.7 | 1.33× faster |
| Array method: reshape | 1,024 elements | 176.2 | 132.3 | 1.33× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 1,017.0 | 763.5 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 814.0 | 611.0 | 1.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,221.0 | 916.0 | 1.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,221.0 | 916.0 | 1.33× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,221.0 | 916.0 | 1.33× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,221.0 | 916.0 | 1.33× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,221.0 | 916.0 | 1.33× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,221.0 | 916.0 | 1.33× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,221.0 | 916.0 | 1.33× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,221.0 | 916.0 | 1.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,018.0 | 763.5 | 1.33× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,628.0 | 1,221.0 | 1.33× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 1,018.0 | 763.5 | 1.33× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 1,017.5 | 763.0 | 1.33× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,425.0 | 1,068.5 | 1.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,221.0 | 915.5 | 1.33× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,257.0 | 2,442.0 | 1.33× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,222.0 | 916.0 | 1.33× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,222.0 | 916.0 | 1.33× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,222.0 | 916.0 | 1.33× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,222.0 | 916.0 | 1.33× faster |
| in-place power | 1,024 elements | 1,218.1 | 913.0 | 1.33× faster |
| squeeze | 1 × 3 | 202.0 | 151.2 | 1.34× faster |
| frombuffer.writable | 3 elements | 162.9 | 121.8 | 1.34× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,373.5 | 1,018.0 | 1.35× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,373.5 | 1,018.0 | 1.35× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,373.5 | 1,018.0 | 1.35× faster |
| hypot | 1,024 elements | 4,200.9 | 3,101.6 | 1.35× faster |
| Arguments: bincount weights | 512 elements | 857.6 | 629.3 | 1.36× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,526.0 | 1,119.5 | 1.36× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,526.5 | 1,119.5 | 1.36× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,526.0 | 1,119.0 | 1.36× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,527.0 | 1,119.0 | 1.36× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,646.0 | 1,933.9 | 1.37× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 8,497.5 | 6,208.0 | 1.37× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,323.0 | 966.5 | 1.37× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,323.0 | 966.5 | 1.37× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,646.0 | 1,933.0 | 1.37× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,922.5 | 7,226.0 | 1.37× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,119.5 | 814.5 | 1.37× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,119.0 | 814.0 | 1.37× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 1,119.0 | 814.0 | 1.37× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,120.0 | 814.0 | 1.38× faster |
| Array method: transpose | 1,024 elements | 194.4 | 141.1 | 1.38× faster |
| Output reuse: log | 8 × 3, float64 | 365.4 | 263.8 | 1.39× faster |
| Output reuse: logical not | 8 × 3, float64 | 345.1 | 248.7 | 1.39× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,256.0 | 2,340.5 | 1.39× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,257.0 | 2,341.0 | 1.39× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,257.0 | 2,341.0 | 1.39× faster |
| Output reuse: sqrt | 512 × 3, float64 | 847.4 | 608.9 | 1.39× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,075.0 | 7,226.0 | 1.39× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 375.5 | 268.9 | 1.40× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,424.0 | 1,018.0 | 1.40× faster |
| arange | 1,024 elements | 572.1 | 408.9 | 1.40× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,425.0 | 1,018.1 | 1.40× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,425.0 | 1,018.0 | 1.40× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,425.0 | 1,018.0 | 1.40× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,425.0 | 1,018.0 | 1.40× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,425.0 | 1,018.0 | 1.40× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,425.0 | 1,018.0 | 1.40× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,425.0 | 1,018.0 | 1.40× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,425.0 | 1,018.0 | 1.40× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,425.0 | 1,018.0 | 1.40× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,425.0 | 1,018.0 | 1.40× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,425.0 | 1,018.0 | 1.40× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,425.0 | 1,018.0 | 1.40× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,425.0 | 1,018.0 | 1.40× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,425.0 | 1,018.0 | 1.40× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,425.0 | 1,018.0 | 1.40× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,425.0 | 1,018.0 | 1.40× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,425.0 | 1,018.0 | 1.40× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,425.0 | 1,018.0 | 1.40× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,425.0 | 1,018.0 | 1.40× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,425.0 | 1,018.0 | 1.40× faster |
| Output reuse: radians | 8 × 3, float64 | 355.2 | 253.7 | 1.40× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,425.0 | 1,017.5 | 1.40× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,138.0 | 1,526.0 | 1.40× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,425.0 | 1,017.0 | 1.40× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,425.0 | 1,017.0 | 1.40× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,425.0 | 1,017.0 | 1.40× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,425.0 | 1,017.0 | 1.40× faster |
| Output reuse: trunc | 512 × 3, float64 | 512.6 | 365.3 | 1.40× faster |
| atleast 1d | 1,024 elements | 207.6 | 147.7 | 1.41× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,577.5 | 1,120.0 | 1.41× faster |
| atleast 1d | 3 elements | 209.6 | 148.7 | 1.41× faster |
| subtract | 1,024 elements | 454.5 | 321.7 | 1.41× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,460.0 | 2,442.5 | 1.42× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,461.0 | 2,443.0 | 1.42× faster |
| Arguments: take clip | 8 × 3, float64 | 740.9 | 522.7 | 1.42× faster |
| flip | 3 elements | 304.5 | 214.7 | 1.42× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 12,990.9 | 9,144.0 | 1.42× faster |
| Output reuse: expm1 | 8 × 3, float64 | 375.6 | 263.8 | 1.42× faster |
| flip | 1,024 elements | 303.5 | 213.1 | 1.42× faster |
| divide | 1,024 elements | 480.7 | 337.5 | 1.42× faster |
| true divide | 1,024 elements | 481.2 | 337.0 | 1.43× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,526.0 | 1,068.5 | 1.43× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,053.0 | 2,137.0 | 1.43× faster |
| maximum | 1,024 elements | 466.8 | 326.6 | 1.43× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 1,018.0 | 712.0 | 1.43× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 1,018.0 | 712.0 | 1.43× faster |
| add | 1,024 elements | 460.0 | 321.3 | 1.43× faster |
| minimum | 1,024 elements | 467.8 | 326.5 | 1.43× faster |
| frombuffer.writable | 1,024 elements | 174.6 | 121.8 | 1.43× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,188.5 | 1,526.0 | 1.43× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,170.5 | 814.0 | 1.44× faster |
| integer remainder | 1,024 elements, int64 | 1,610.1 | 1,118.8 | 1.44× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,664.0 | 2,544.0 | 1.44× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,693.1 | 5,338.5 | 1.44× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,323.0 | 916.0 | 1.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,323.0 | 916.0 | 1.44× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,323.0 | 916.0 | 1.44× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,323.0 | 916.0 | 1.44× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,323.0 | 916.0 | 1.44× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,323.0 | 916.0 | 1.44× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,323.0 | 916.0 | 1.44× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,323.0 | 916.0 | 1.44× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,323.0 | 916.0 | 1.44× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,460.0 | 2,391.5 | 1.45× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,267.8 | 875.9 | 1.45× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,475.5 | 1,018.0 | 1.45× faster |
| Output reuse: negative | 8 × 3, float64 | 294.3 | 203.0 | 1.45× faster |
| Output reuse: isinf | 8 × 3, float64 | 294.3 | 202.9 | 1.45× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 10,483.0 | 7,226.0 | 1.45× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 456.7 | 314.6 | 1.45× faster |
| nvarray | 3 elements | 142.2 | 97.9 | 1.45× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,636.0 | 1,126.1 | 1.45× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,442.0 | 1,679.0 | 1.45× faster |
| Output reuse: isfinite | 512 × 3, float64 | 487.2 | 334.9 | 1.45× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,628.0 | 1,119.0 | 1.45× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,628.0 | 1,119.0 | 1.45× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,190.0 | 3,562.0 | 1.46× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,138.5 | 9,016.8 | 1.46× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,781.0 | 1,222.0 | 1.46× faster |
| random.seed | seed value | 1,201.2 | 823.6 | 1.46× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,648.0 | 3,867.0 | 1.46× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,867.0 | 2,646.0 | 1.46× faster |
| copysign | 3 elements | 232.4 | 158.8 | 1.46× faster |
| integer floor divide | 1,024 elements, int64 | 1,221.0 | 834.3 | 1.46× faster |
| multiply | 1,024 elements | 471.0 | 321.7 | 1.46× faster |
| isnan | 1,024 elements | 365.9 | 249.7 | 1.47× faster |
| vecdot | 1,024 elements | 752.6 | 513.5 | 1.47× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,120.0 | 763.0 | 1.47× faster |
| ceil | 1,024 elements | 411.1 | 279.1 | 1.47× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,849.0 | 1,934.0 | 1.47× faster |
| Output reuse: invert | 8 × 3, int64 | 284.2 | 192.9 | 1.47× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,425.0 | 967.0 | 1.47× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,850.0 | 1,934.0 | 1.47× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 13,433.6 | 9,108.4 | 1.47× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,001.5 | 2,035.0 | 1.47× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,226.9 | 3,542.1 | 1.48× faster |
| divmod | 1,024 elements | 5,118.9 | 3,464.0 | 1.48× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,765.5 | 2,544.0 | 1.48× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 4,070.0 | 2,748.0 | 1.48× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 4,070.5 | 2,748.0 | 1.48× faster |
| Output reuse: arctan | 8 × 3, float64 | 406.0 | 274.0 | 1.48× faster |
| iterable | 3 elements | 111.6 | 75.1 | 1.49× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,597.5 | 3,766.0 | 1.49× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,759.7 | 1,842.5 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,068.5 | 713.0 | 1.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,526.0 | 1,018.0 | 1.50× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,221.0 | 814.5 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 916.0 | 611.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 916.0 | 611.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 916.0 | 611.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 916.0 | 611.0 | 1.50× faster |
| var | 3 elements | 4,904.1 | 3,270.6 | 1.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,373.5 | 916.0 | 1.50× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,373.5 | 916.0 | 1.50× faster |
| Output reuse: abs | 8 × 3, float64 | 304.4 | 203.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,526.0 | 1,017.5 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,526.0 | 1,017.5 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,374.0 | 916.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,527.0 | 1,018.0 | 1.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,527.0 | 1,018.0 | 1.50× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,527.0 | 1,018.0 | 1.50× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,527.0 | 1,018.0 | 1.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,221.0 | 814.0 | 1.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,221.0 | 814.0 | 1.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,442.0 | 1,628.0 | 1.50× faster |
| in-place bitwise or | 1,024 elements | 1,218.0 | 812.0 | 1.50× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,359.0 | 2,239.0 | 1.50× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,442.5 | 1,628.0 | 1.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,526.0 | 1,017.0 | 1.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,221.5 | 814.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,527.0 | 1,017.5 | 1.50× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,526.5 | 1,017.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,222.0 | 814.0 | 1.50× faster |
| empty | 1,024 elements | 167.7 | 111.6 | 1.50× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,292.0 | 3,510.5 | 1.51× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 9,974.0 | 6,615.0 | 1.51× faster |
| unique | 1,024 elements | 8,110.4 | 5,375.3 | 1.51× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 568.4 | 375.6 | 1.51× faster |
| float64 | scalar 1,024 | 126.9 | 83.7 | 1.52× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,650.0 | 5,699.5 | 1.52× faster |
| arctan | 1,024 elements | 3,416.7 | 2,248.6 | 1.52× faster |
| Arguments: bincount weights | 8 elements | 385.7 | 253.8 | 1.52× faster |
| Arguments: transpose axes | 8 × 3, float64 | 487.1 | 319.7 | 1.52× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,951.5 | 1,934.0 | 1.53× faster |
| Output reuse: multiply | 512 × 3, float64 | 720.6 | 472.0 | 1.53× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,302.3 | 4,780.3 | 1.53× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,121.5 | 2,697.0 | 1.53× faster |
| Output reuse: abs | 512 × 3, float64 | 527.7 | 345.1 | 1.53× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,646.0 | 1,730.0 | 1.53× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,646.0 | 1,730.0 | 1.53× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 5,139.5 | 3,358.0 | 1.53× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 761.2 | 497.3 | 1.53× faster |
| operator.floordiv | 1,024 elements | 1,211.4 | 791.3 | 1.53× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,834.0 | 3,155.0 | 1.53× faster |
| sign | 1,024 elements | 735.5 | 479.8 | 1.53× faster |
| Output reuse: signbit | 512 × 3, float64 | 466.9 | 304.5 | 1.53× faster |
| Arguments: fromiter count | 8 Python integers | 568.4 | 370.5 | 1.53× faster |
| empty | 3 elements | 136.7 | 89.1 | 1.53× faster |
| fromiter | 3 elements | 423.2 | 275.6 | 1.54× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,071.0 | 2,646.5 | 1.54× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 1,018.0 | 661.5 | 1.54× faster |
| Arguments: take clip | 512 × 3, float64 | 1,969.0 | 1,278.8 | 1.54× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,765.0 | 2,442.0 | 1.54× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,044.8 | 1,974.0 | 1.54× faster |
| Output reuse: add | 512 × 3, float64 | 720.6 | 466.9 | 1.54× faster |
| Output reuse: subtract | 512 × 3, float64 | 720.6 | 466.9 | 1.54× faster |
| Array method: reshape | 3 elements | 176.1 | 114.1 | 1.54× faster |
| Output reuse: floor | 512 × 3, float64 | 517.6 | 335.0 | 1.55× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 5,190.0 | 3,359.0 | 1.55× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 10,381.0 | 6,716.0 | 1.55× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,307.5 | 2,137.0 | 1.55× faster |
| Arguments: transpose axes | 512 × 3, float64 | 487.1 | 314.7 | 1.55× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,374.9 | 1,532.5 | 1.55× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,424.0 | 916.0 | 1.55× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,424.5 | 916.0 | 1.56× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,424.5 | 916.0 | 1.56× faster |
| Output reuse: greater equal | 512 × 3, float64 | 568.4 | 365.4 | 1.56× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,425.0 | 916.0 | 1.56× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,425.0 | 916.0 | 1.56× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,425.0 | 916.0 | 1.56× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,425.0 | 916.0 | 1.56× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,425.0 | 916.0 | 1.56× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,425.0 | 916.0 | 1.56× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,425.0 | 916.0 | 1.56× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,425.0 | 916.0 | 1.56× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,425.0 | 916.0 | 1.56× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,425.0 | 916.0 | 1.56× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,425.0 | 916.0 | 1.56× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,425.0 | 916.0 | 1.56× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,425.0 | 916.0 | 1.56× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,696.5 | 1,730.0 | 1.56× faster |
| Output reuse: vecdot | 8 × 3, float64 | 537.9 | 345.1 | 1.56× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,969.0 | 2,544.0 | 1.56× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,969.0 | 2,544.0 | 1.56× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,210.0 | 5,902.0 | 1.56× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 507.5 | 324.8 | 1.56× faster |
| Output reuse: rint | 512 × 3, float64 | 507.5 | 324.8 | 1.56× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,544.0 | 1,628.0 | 1.56× faster |
| pow | 3 elements | 260.1 | 166.3 | 1.56× faster |
| ndim | 1,024 elements | 140.6 | 89.8 | 1.57× faster |
| zeros | 3 elements | 141.7 | 90.4 | 1.57× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,119.0 | 713.0 | 1.57× faster |
| Output reuse: square | 8 × 3, float64 | 335.0 | 213.2 | 1.57× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 1,119.0 | 712.0 | 1.57× faster |
| in-place right shift | 3 elements | 1,117.0 | 710.0 | 1.57× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,770.0 | 6,208.0 | 1.57× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 751.0 | 477.0 | 1.57× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,053.0 | 1,934.0 | 1.58× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,053.0 | 1,934.0 | 1.58× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,053.0 | 1,933.9 | 1.58× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,526.0 | 966.5 | 1.58× faster |
| floor divide | 1,024 elements | 4,696.5 | 2,974.5 | 1.58× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 3,053.0 | 1,933.5 | 1.58× faster |
| nvarray | 1,024 elements | 215.9 | 136.7 | 1.58× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,526.5 | 966.5 | 1.58× faster |
| operator.divmod | 1,024 elements | 1,926.6 | 1,219.8 | 1.58× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,527.0 | 966.5 | 1.58× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,527.0 | 966.5 | 1.58× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,527.0 | 966.5 | 1.58× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,721.0 | 8,039.5 | 1.58× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,933.5 | 1,221.5 | 1.58× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,867.0 | 2,442.0 | 1.58× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,867.5 | 2,442.0 | 1.58× faster |
| isinf | 1,024 elements | 369.9 | 232.9 | 1.59× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 15,367.0 | 9,669.0 | 1.59× faster |
| integer subtract | 1,024 elements, int64 | 494.6 | 311.2 | 1.59× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,871.5 | 6,208.0 | 1.59× faster |
| Output reuse: log2 | 8 × 3, float64 | 355.3 | 223.3 | 1.59× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,248.7 | 3,923.2 | 1.59× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 8,600.0 | 5,394.0 | 1.59× faster |
| Output reuse: trunc | 8 × 3, float64 | 340.0 | 213.2 | 1.59× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,221.0 | 763.5 | 1.60× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 1,221.0 | 763.5 | 1.60× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,443.0 | 1,527.0 | 1.60× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,629.0 | 1,018.0 | 1.60× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,071.0 | 2,544.0 | 1.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,222.0 | 763.5 | 1.60× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,850.0 | 1,780.5 | 1.60× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,628.0 | 1,017.0 | 1.60× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,628.0 | 1,017.0 | 1.60× faster |
| concatenate | 1,024 elements | 727.2 | 454.2 | 1.60× faster |
| fmax | 1,024 elements | 459.3 | 286.2 | 1.60× faster |
| remainder | 1,024 elements | 4,647.8 | 2,894.8 | 1.61× faster |
| mod | 1,024 elements | 4,676.9 | 2,910.1 | 1.61× faster |
| Output reuse: sin | 8 × 3, float64 | 375.5 | 233.5 | 1.61× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,765.5 | 2,340.5 | 1.61× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,475.5 | 916.0 | 1.61× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,476.0 | 916.0 | 1.61× faster |
| Output reuse: arcsin | 8 × 3, float64 | 426.2 | 263.9 | 1.62× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,137.5 | 1,323.0 | 1.62× faster |
| integer divmod | 1,024 elements, int64 | 1,930.1 | 1,193.8 | 1.62× faster |
| Output reuse: exp | 8 × 3, float64 | 345.1 | 213.2 | 1.62× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,227.5 | 6,310.0 | 1.62× faster |
| integer less equal | 1,024 elements, int64 | 417.0 | 257.2 | 1.62× faster |
| around.decimals | 1,024 elements | 2,115.1 | 1,303.7 | 1.62× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,323.0 | 815.0 | 1.62× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,323.0 | 815.0 | 1.62× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,323.0 | 815.0 | 1.62× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,323.0 | 815.0 | 1.62× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,323.0 | 814.5 | 1.62× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,323.0 | 814.5 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,969.0 | 2,443.0 | 1.62× faster |
| array | 3 elements | 237.4 | 146.1 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,969.0 | 2,442.0 | 1.63× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,323.0 | 814.0 | 1.63× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,323.0 | 814.0 | 1.63× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,323.0 | 814.0 | 1.63× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,323.0 | 814.0 | 1.63× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,323.0 | 814.0 | 1.63× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,323.0 | 814.0 | 1.63× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,323.0 | 814.0 | 1.63× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,323.0 | 814.0 | 1.63× faster |
| sqrt out | 512 elements | 529.2 | 325.6 | 1.63× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,323.0 | 814.0 | 1.63× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,323.0 | 814.0 | 1.63× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,323.0 | 814.0 | 1.63× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,323.0 | 814.0 | 1.63× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,323.0 | 814.0 | 1.63× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,323.0 | 814.0 | 1.63× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,323.0 | 814.0 | 1.63× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,323.0 | 814.0 | 1.63× faster |
| sqrt out | 8 elements | 330.8 | 203.5 | 1.63× faster |
| equal | 1,024 elements | 425.2 | 261.4 | 1.63× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 11,093.0 | 6,818.0 | 1.63× faster |
| take | 1,024 elements | 1,310.3 | 804.8 | 1.63× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,324.4 | 812.0 | 1.63× faster |
| Output reuse: logical not | 512 × 3, float64 | 994.6 | 609.0 | 1.63× faster |
| integer less | 1,024 elements, int64 | 418.0 | 255.9 | 1.63× faster |
| Array method: copy | 1,024 elements | 322.3 | 197.3 | 1.63× faster |
| Output reuse: right shift | 8 × 3, int64 | 497.3 | 304.4 | 1.63× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,314.0 | 7,531.0 | 1.64× faster |
| random.rand | 1,024 elements | 3,960.2 | 2,421.1 | 1.64× faster |
| integer equal | 1,024 elements, int64 | 417.2 | 255.0 | 1.64× faster |
| Output reuse: square | 512 × 3, float64 | 598.8 | 365.4 | 1.64× faster |
| less | 1,024 elements | 417.4 | 254.7 | 1.64× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 11,093.0 | 6,767.5 | 1.64× faster |
| Arguments: empty like shape | 512 × 3, float64 | 416.1 | 253.8 | 1.64× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,342.5 | 3,257.0 | 1.64× faster |
| integer greater equal | 1,024 elements, int64 | 420.1 | 256.0 | 1.64× faster |
| Array method: flatten | 3 elements | 181.8 | 110.7 | 1.64× faster |
| Output reuse: negative | 512 × 3, float64 | 466.8 | 284.2 | 1.64× faster |
| bincount | 3 elements | 264.4 | 160.9 | 1.64× faster |
| signbit | 3 elements | 207.0 | 125.9 | 1.64× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,765.5 | 2,289.5 | 1.64× faster |
| bitwise and | 1,024 elements | 470.2 | 285.8 | 1.65× faster |
| Output reuse: fmin | 512 × 3, float64 | 801.7 | 487.1 | 1.65× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,849.0 | 1,730.0 | 1.65× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,849.0 | 1,730.0 | 1.65× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,849.5 | 1,730.0 | 1.65× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,850.0 | 1,730.0 | 1.65× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,850.0 | 1,730.0 | 1.65× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,850.0 | 1,730.0 | 1.65× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,850.0 | 1,730.0 | 1.65× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,850.0 | 1,730.0 | 1.65× faster |
| Output reuse: ceil | 8 × 3, float64 | 284.2 | 172.5 | 1.65× faster |
| Output reuse: signbit | 8 × 3, float64 | 284.2 | 172.5 | 1.65× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,566.0 | 5,801.0 | 1.65× faster |
| Output reuse: sqrt | 8 × 3, float64 | 334.9 | 203.0 | 1.65× faster |
| greater | 1,024 elements | 429.4 | 260.2 | 1.65× faster |
| power | 3 elements | 275.7 | 167.0 | 1.65× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,464.8 | 4,521.5 | 1.65× faster |
| fmin | 1,024 elements | 470.9 | 285.2 | 1.65× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,867.0 | 2,341.0 | 1.65× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 385.7 | 233.4 | 1.65× faster |
| ndim | 3 elements | 150.2 | 90.8 | 1.65× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,443.0 | 1,476.0 | 1.66× faster |
| less equal | 1,024 elements | 423.4 | 255.5 | 1.66× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,719.5 | 5,851.5 | 1.66× faster |
| Array method: astype | 1,024 elements | 472.4 | 284.2 | 1.66× faster |
| trunc | 3 elements | 246.6 | 148.2 | 1.66× faster |
| count nonzero | 1,024 elements | 525.2 | 315.6 | 1.66× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,131.7 | 680.0 | 1.66× faster |
| Array method: copy | 3 elements | 179.6 | 107.9 | 1.66× faster |
| round.decimals | 1,024 elements | 2,117.6 | 1,272.2 | 1.66× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,526.0 | 916.0 | 1.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,526.0 | 916.0 | 1.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,526.0 | 916.0 | 1.67× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,798.5 | 1,679.5 | 1.67× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,526.5 | 916.0 | 1.67× faster |
| in-place bitwise and | 3 elements | 1,015.0 | 609.0 | 1.67× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,562.0 | 2,137.0 | 1.67× faster |
| where(condition): 1d | 8 elements | 356.2 | 213.7 | 1.67× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,527.0 | 916.0 | 1.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,527.0 | 916.0 | 1.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,527.0 | 916.0 | 1.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,527.0 | 916.0 | 1.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,527.0 | 916.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,018.0 | 610.5 | 1.67× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,205.1 | 6,120.0 | 1.67× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,526.0 | 915.0 | 1.67× faster |
| integer greater | 1,024 elements, int64 | 426.5 | 255.4 | 1.67× faster |
| greater equal | 1,024 elements | 436.1 | 261.0 | 1.67× faster |
| Output reuse: minimum | 512 × 3, float64 | 933.7 | 558.2 | 1.67× faster |
| multiply | 3 elements | 257.1 | 153.7 | 1.67× faster |
| logical xor | 1,024 elements | 885.0 | 528.9 | 1.67× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 781.5 | 466.9 | 1.67× faster |
| Output reuse: divide | 512 × 3, float64 | 781.5 | 466.9 | 1.67× faster |
| remainder | 3 elements | 271.5 | 162.2 | 1.67× faster |
| mod | 3 elements | 271.4 | 162.1 | 1.67× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,292.0 | 3,155.0 | 1.68× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,399.4 | 3,217.3 | 1.68× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 4,783.0 | 2,850.0 | 1.68× faster |
| frombuffer | 3 elements | 199.4 | 118.7 | 1.68× faster |
| Arguments: sort descending | 512 × 3, float64 | 7,094.3 | 4,222.1 | 1.68× faster |
| subtract | 3 elements | 259.5 | 154.3 | 1.68× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,766.0 | 2,238.5 | 1.68× faster |
| Array method: flatten | 1,024 elements | 333.5 | 198.1 | 1.68× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,256.0 | 1,934.0 | 1.68× faster |
| deg2rad | 3 elements | 232.5 | 138.1 | 1.68× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,747.0 | 1,629.0 | 1.69× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,748.0 | 1,629.0 | 1.69× faster |
| Array protocol: unpickle | 3 int64 elements | 2,522.8 | 1,495.5 | 1.69× faster |
| degrees | 3 elements | 225.1 | 133.4 | 1.69× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,748.0 | 1,628.0 | 1.69× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,748.0 | 1,628.0 | 1.69× faster |
| fabs | 3 elements | 240.0 | 142.1 | 1.69× faster |
| rad2deg | 3 elements | 233.9 | 138.2 | 1.69× faster |
| radians | 3 elements | 233.4 | 137.7 | 1.69× faster |
| bitwise xor | 1,024 elements | 480.7 | 283.6 | 1.69× faster |
| signbit | 1,024 elements | 340.0 | 200.5 | 1.70× faster |
| rint | 1,024 elements | 365.9 | 215.7 | 1.70× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,699.0 | 3,358.5 | 1.70× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,850.0 | 1,679.5 | 1.70× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,889.0 | 6,412.0 | 1.70× faster |
| pow | 1,024 elements | 6,806.2 | 4,006.6 | 1.70× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,730.0 | 1,018.0 | 1.70× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,460.0 | 2,035.0 | 1.70× faster |
| Output reuse: concatenate | 8 × 3, float64 | 639.4 | 375.5 | 1.70× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,192.7 | 3,633.2 | 1.70× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,584.0 | 6,208.0 | 1.70× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,951.0 | 1,730.0 | 1.71× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,951.0 | 1,730.0 | 1.71× faster |
| Output reuse: floor | 8 × 3, float64 | 294.3 | 172.5 | 1.71× faster |
| log | 1,024 elements | 3,595.9 | 2,106.0 | 1.71× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 10,431.0 | 6,106.0 | 1.71× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,172.5 | 2,442.0 | 1.71× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,394.0 | 3,155.0 | 1.71× faster |
| isfinite | 1,024 elements | 364.4 | 213.1 | 1.71× faster |
| power | 1,024 elements | 6,868.0 | 4,013.8 | 1.71× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,221.0 | 713.0 | 1.71× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,221.0 | 713.0 | 1.71× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 1,221.0 | 713.0 | 1.71× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,221.0 | 713.0 | 1.71× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,221.0 | 713.0 | 1.71× faster |
| add | 3 elements | 263.1 | 153.6 | 1.71× faster |
| in-place floor divide | 3 elements | 1,218.0 | 711.0 | 1.71× faster |
| in-place left shift | 3 elements | 1,218.0 | 710.5 | 1.71× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,221.0 | 712.0 | 1.71× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,221.0 | 712.0 | 1.71× faster |
| in-place left shift | 1,024 elements | 1,218.0 | 710.0 | 1.72× faster |
| isnan | 3 elements | 214.1 | 124.8 | 1.72× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,376.0 | 2,545.0 | 1.72× faster |
| log1p | 1,024 elements | 4,889.4 | 2,843.3 | 1.72× faster |
| bitwise or | 1,024 elements | 490.8 | 285.4 | 1.72× faster |
| Output reuse: take | 8 × 3, float64 | 1,187.5 | 690.1 | 1.72× faster |
| square | 3 elements | 245.6 | 142.6 | 1.72× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 10,177.0 | 5,903.0 | 1.72× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,822.6 | 9,174.9 | 1.72× faster |
| integer operator.less equal | 1,024 elements, int64 | 441.3 | 255.6 | 1.73× faster |
| integer multiply | 1,024 elements, int64 | 592.4 | 343.1 | 1.73× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,867.0 | 2,239.0 | 1.73× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,867.0 | 2,239.0 | 1.73× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 3,867.0 | 2,239.0 | 1.73× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,933.0 | 1,119.0 | 1.73× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,867.0 | 2,238.0 | 1.73× faster |
| trunc | 1,024 elements | 412.1 | 238.5 | 1.73× faster |
| Arguments: tobytes order | 8 × 3, float64 | 324.8 | 187.8 | 1.73× faster |
| integer operator.equal | 1,024 elements, int64 | 438.7 | 253.6 | 1.73× faster |
| fmin.different | 1,024 elements | 435.9 | 251.7 | 1.73× faster |
| fmin | 3 elements | 272.5 | 157.3 | 1.73× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,646.0 | 1,527.0 | 1.73× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,646.0 | 1,527.0 | 1.73× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,648.0 | 3,257.0 | 1.73× faster |
| integer operator.greater equal | 1,024 elements, int64 | 440.7 | 254.1 | 1.73× faster |
| log2 | 1,024 elements | 3,660.3 | 2,109.0 | 1.74× faster |
| Output reuse: isnan | 8 × 3, float64 | 299.4 | 172.5 | 1.74× faster |
| var | 1,024 elements | 5,686.6 | 3,274.1 | 1.74× faster |
| Output reuse: rint | 8 × 3, float64 | 334.9 | 192.8 | 1.74× faster |
| fmax | 3 elements | 273.5 | 157.3 | 1.74× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,426.5 | 2,544.0 | 1.74× faster |
| left shift | 1,024 elements | 524.0 | 301.0 | 1.74× faster |
| log | 3 elements | 222.8 | 127.9 | 1.74× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,231.3 | 2,429.0 | 1.74× faster |
| frombuffer | 1,024 elements | 207.0 | 118.7 | 1.74× faster |
| array split | 1,024 elements | 4,376.8 | 2,505.8 | 1.75× faster |
| Output reuse: hypot | 512 × 3, float64 | 5,125.3 | 2,933.1 | 1.75× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,424.0 | 814.0 | 1.75× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,849.0 | 1,628.5 | 1.75× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,274.0 | 2,443.0 | 1.75× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,849.0 | 1,628.0 | 1.75× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,424.5 | 814.0 | 1.75× faster |
| in-place bitwise and | 1,024 elements | 1,421.0 | 812.0 | 1.75× faster |
| in-place bitwise xor | 1,024 elements | 1,421.0 | 812.0 | 1.75× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,850.0 | 1,628.5 | 1.75× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 9,974.0 | 5,699.0 | 1.75× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,137.0 | 1,221.0 | 1.75× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,274.5 | 2,442.0 | 1.75× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,425.0 | 814.0 | 1.75× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,425.0 | 814.0 | 1.75× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,425.0 | 814.0 | 1.75× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,425.0 | 814.0 | 1.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,425.0 | 814.0 | 1.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,425.0 | 814.0 | 1.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,425.0 | 814.0 | 1.75× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,425.0 | 814.0 | 1.75× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 503.5 | 287.0 | 1.75× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,635.0 | 6,055.5 | 1.76× faster |
| Arguments: astype dtype | 512 × 3, float64 | 624.2 | 355.3 | 1.76× faster |
| Output reuse: equal | 512 × 3, float64 | 659.7 | 375.5 | 1.76× faster |
| empty like | 3 elements | 180.2 | 102.5 | 1.76× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,239.0 | 1,272.5 | 1.76× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 446.5 | 253.7 | 1.76× faster |
| integer operator.greater | 1,024 elements, int64 | 446.7 | 253.4 | 1.76× faster |
| right shift | 1,024 elements | 559.6 | 317.4 | 1.76× faster |
| not equal | 1,024 elements | 471.4 | 267.2 | 1.76× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,053.0 | 1,730.0 | 1.76× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,053.0 | 1,730.0 | 1.76× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,053.0 | 1,730.0 | 1.76× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,526.5 | 865.0 | 1.76× faster |
| integer not equal | 1,024 elements, int64 | 455.8 | 258.1 | 1.77× faster |
| diagonal | 32 × 32 | 515.1 | 290.8 | 1.77× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 2,091.4 | 1,180.5 | 1.77× faster |
| atleast 2d | 1,024 elements | 381.6 | 215.2 | 1.77× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 503.1 | 283.6 | 1.77× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,628.0 | 916.0 | 1.78× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,628.0 | 916.0 | 1.78× faster |
| Output reuse: sinh | 8 × 3, float64 | 487.1 | 274.0 | 1.78× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,257.0 | 1,832.0 | 1.78× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,528.5 | 2,544.5 | 1.78× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,900.5 | 1,628.5 | 1.78× faster |
| Output reuse: divide | 8 × 3, float64 | 416.1 | 233.4 | 1.78× faster |
| arcsinh | 3 elements | 258.8 | 145.1 | 1.78× faster |
| square | 1,024 elements | 401.9 | 225.3 | 1.78× faster |
| integer operator.less | 1,024 elements, int64 | 453.1 | 254.0 | 1.78× faster |
| Output reuse: greater | 512 × 3, float64 | 669.9 | 375.5 | 1.78× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,272.5 | 713.0 | 1.78× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,544.0 | 1,425.0 | 1.79× faster |
| Output reuse: cos | 8 × 3, float64 | 426.2 | 238.5 | 1.79× faster |
| operator.xor | 1,024 elements | 508.8 | 284.6 | 1.79× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,460.0 | 1,934.0 | 1.79× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,381.0 | 5,801.0 | 1.79× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,730.0 | 966.5 | 1.79× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,376.0 | 2,443.0 | 1.79× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 619.1 | 345.1 | 1.79× faster |
| Output reuse: fabs | 8 × 3, float64 | 309.5 | 172.5 | 1.79× faster |
| Output reuse: log1p | 8 × 3, float64 | 446.5 | 248.7 | 1.80× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,663.0 | 2,036.0 | 1.80× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,495.0 | 3,053.5 | 1.80× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,748.0 | 1,527.0 | 1.80× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,907.0 | 6,615.0 | 1.80× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,004.8 | 558.2 | 1.80× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,748.0 | 1,526.5 | 1.80× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,748.0 | 1,526.5 | 1.80× faster |
| Array method: all | 1,024 elements | 815.2 | 452.8 | 1.80× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,747.5 | 1,526.0 | 1.80× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,748.0 | 1,526.0 | 1.80× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 969.3 | 538.0 | 1.80× faster |
| Output reuse: power | 8 × 3, float64 | 558.2 | 309.6 | 1.80× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,278.5 | 5,699.0 | 1.80× faster |
| Output reuse: less | 512 × 3, float64 | 659.7 | 365.4 | 1.81× faster |
| Output reuse: less equal | 512 × 3, float64 | 659.7 | 365.4 | 1.81× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,849.0 | 1,577.5 | 1.81× faster |
| diagonal | 1 × 3 | 523.7 | 289.8 | 1.81× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,769.5 | 5,393.0 | 1.81× faster |
| Output reuse: arccos | 8 × 3, float64 | 441.4 | 243.6 | 1.81× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,951.0 | 1,628.5 | 1.81× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 588.7 | 324.8 | 1.81× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 588.7 | 324.8 | 1.81× faster |
| atleast 2d | 3 elements | 389.2 | 214.7 | 1.81× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,493.5 | 1,374.0 | 1.81× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,035.0 | 1,120.0 | 1.82× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,053.0 | 1,679.5 | 1.82× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,071.0 | 2,239.0 | 1.82× faster |
| operator.left shift | 1,024 elements | 553.5 | 304.3 | 1.82× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,749.5 | 3,155.0 | 1.82× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,155.0 | 1,730.0 | 1.82× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,155.0 | 1,730.0 | 1.82× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,155.0 | 1,730.0 | 1.82× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,155.0 | 1,730.0 | 1.82× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,155.0 | 1,730.0 | 1.82× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,155.0 | 1,730.0 | 1.82× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,155.0 | 1,730.0 | 1.82× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 3,155.0 | 1,730.0 | 1.82× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,274.0 | 2,341.0 | 1.83× faster |
| prod | 1,024 elements | 2,052.2 | 1,123.5 | 1.83× faster |
| arcsinh | 1,024 elements | 6,615.8 | 3,617.2 | 1.83× faster |
| integer operator.subtract | 1,024 elements, int64 | 524.4 | 286.2 | 1.83× faster |
| rint | 3 elements | 239.0 | 130.4 | 1.83× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,358.0 | 1,832.0 | 1.83× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 11,195.0 | 6,106.0 | 1.83× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,679.5 | 916.0 | 1.83× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,239.0 | 1,221.0 | 1.83× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,798.5 | 1,526.0 | 1.83× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,798.5 | 1,526.0 | 1.83× faster |
| in-place bitwise xor | 3 elements | 1,117.0 | 609.0 | 1.83× faster |
| Output reuse: exp | 512 × 3, float64 | 4,719.4 | 2,572.8 | 1.83× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,957.5 | 6,514.0 | 1.84× faster |
| Output reuse: round | 512 × 3, float64 | 1,025.1 | 558.2 | 1.84× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,780.9 | 1,512.3 | 1.84× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,801.0 | 3,154.0 | 1.84× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,805.0 | 6,411.0 | 1.84× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,562.0 | 1,934.0 | 1.84× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,562.0 | 1,934.0 | 1.84× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,562.0 | 1,934.0 | 1.84× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,562.0 | 1,933.0 | 1.84× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 232.2 | 126.0 | 1.84× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 12,009.0 | 6,513.0 | 1.84× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,449.5 | 6,208.0 | 1.84× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,333.2 | 722.6 | 1.85× faster |
| indices | 32 × 32 | 2,337.9 | 1,267.1 | 1.85× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,442.0 | 1,323.0 | 1.85× faster |
| size | 3 elements | 176.1 | 95.4 | 1.85× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,093.0 | 6,004.0 | 1.85× faster |
| arcsin | 1,024 elements | 4,073.4 | 2,201.4 | 1.85× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,765.5 | 2,035.0 | 1.85× faster |
| sinh | 3 elements | 260.3 | 140.6 | 1.85× faster |
| integer operator.not equal | 1,024 elements, int64 | 473.9 | 255.9 | 1.85× faster |
| integer operator.multiply | 1,024 elements, int64 | 655.7 | 354.0 | 1.85× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,205.5 | 1,730.0 | 1.85× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,867.0 | 2,086.5 | 1.85× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,343.2 | 3,420.3 | 1.85× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,323.0 | 713.0 | 1.86× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,646.0 | 1,425.0 | 1.86× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,646.0 | 1,425.0 | 1.86× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,646.0 | 1,425.0 | 1.86× faster |
| 2D vector subtraction | pre-existing rows | 285.4 | 153.7 | 1.86× faster |
| Arguments: empty like shape | 8 × 3, float64 | 395.8 | 213.1 | 1.86× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,646.0 | 1,424.5 | 1.86× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,221.1 | 3,887.2 | 1.86× faster |
| operator.right shift | 1,024 elements | 587.4 | 316.2 | 1.86× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,323.0 | 712.0 | 1.86× faster |
| 3D vector component-wise multiplication | pre-existing rows | 287.0 | 154.3 | 1.86× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,991.0 | 5,902.0 | 1.86× faster |
| 3D vector subtraction | pre-existing rows | 286.4 | 153.7 | 1.86× faster |
| expm1 | 3 elements | 249.7 | 134.0 | 1.86× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,068.6 | 4,328.7 | 1.86× faster |
| split | 1,024 elements | 4,874.7 | 2,612.4 | 1.87× faster |
| floor divide | 3 elements | 272.3 | 145.9 | 1.87× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,850.0 | 1,527.0 | 1.87× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,699.0 | 3,053.0 | 1.87× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,849.0 | 1,526.0 | 1.87× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,368.8 | 732.7 | 1.87× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 436.4 | 233.5 | 1.87× faster |
| integer maximum | 1,024 elements, int64 | 455.9 | 243.8 | 1.87× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,569.0 | 6,716.5 | 1.87× faster |
| log10 | 3 elements | 252.7 | 135.0 | 1.87× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 893.1 | 477.0 | 1.87× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,527.0 | 815.0 | 1.87× faster |
| arcsin | 3 elements | 251.2 | 134.0 | 1.87× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,526.0 | 814.0 | 1.87× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,526.0 | 814.0 | 1.87× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,526.0 | 814.0 | 1.87× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,527.0 | 814.0 | 1.88× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,527.0 | 814.0 | 1.88× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,527.0 | 814.0 | 1.88× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,527.0 | 814.0 | 1.88× faster |
| integer minimum | 1,024 elements, int64 | 454.3 | 241.6 | 1.88× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,256.0 | 1,730.0 | 1.88× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,256.0 | 1,730.0 | 1.88× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,256.0 | 1,730.0 | 1.88× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,256.5 | 1,730.0 | 1.88× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 3,257.0 | 1,730.0 | 1.88× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,257.0 | 1,730.0 | 1.88× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,257.0 | 1,730.0 | 1.88× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,257.0 | 1,730.0 | 1.88× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,500.0 | 6,106.0 | 1.88× faster |
| 2D vector addition | pre-existing rows | 288.0 | 152.9 | 1.88× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,493.0 | 1,323.0 | 1.88× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,358.0 | 1,781.0 | 1.89× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,730.0 | 916.0 | 1.89× faster |
| exp | 1,024 elements | 3,208.2 | 1,698.5 | 1.89× faster |
| Output reuse: sign | 8 × 3, float64 | 345.1 | 182.7 | 1.89× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,460.5 | 1,832.0 | 1.89× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 690.2 | 365.3 | 1.89× faster |
| log1p | 3 elements | 250.2 | 132.4 | 1.89× faster |
| 3D vector addition | pre-existing rows | 288.0 | 152.4 | 1.89× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 28,744.8 | 15,204.4 | 1.89× faster |
| Arguments: take wrap | 8 × 3, float64 | 883.0 | 466.9 | 1.89× faster |
| where(condition): 2d | 8 × 2 | 539.4 | 285.0 | 1.89× faster |
| sin out | 8 elements | 366.4 | 193.4 | 1.89× faster |
| 2D vector component-wise multiplication | pre-existing rows | 288.8 | 152.4 | 1.90× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,832.0 | 966.5 | 1.90× faster |
| arctan | 3 elements | 246.6 | 129.9 | 1.90× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,934.0 | 1,018.0 | 1.90× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,774.0 | 8,294.5 | 1.90× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,071.0 | 2,137.0 | 1.91× faster |
| Output reuse: not equal | 512 × 3, float64 | 715.5 | 375.5 | 1.91× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,275.0 | 2,239.0 | 1.91× faster |
| true divide | 3 elements | 253.3 | 132.6 | 1.91× faster |
| array split | 3 elements | 3,792.8 | 1,983.7 | 1.91× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,340.5 | 1,222.0 | 1.92× faster |
| floor | 1,024 elements | 397.7 | 207.6 | 1.92× faster |
| exp | 3 elements | 244.1 | 127.4 | 1.92× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,317.9 | 687.0 | 1.92× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 29,284.1 | 15,250.1 | 1.92× faster |
| integer power | 1,024 elements, int64 | 1,391.8 | 724.5 | 1.92× faster |
| integer pow | 1,024 elements, int64 | 1,394.2 | 723.9 | 1.93× faster |
| divide | 3 elements | 253.2 | 131.4 | 1.93× faster |
| log2 | 3 elements | 245.6 | 127.4 | 1.93× faster |
| Output reuse: right shift | 512 × 3, int64 | 822.0 | 426.3 | 1.93× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,748.0 | 1,425.0 | 1.93× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,748.0 | 1,425.0 | 1.93× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,748.0 | 1,425.0 | 1.93× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,699.0 | 2,951.5 | 1.93× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,602.0 | 6,004.0 | 1.93× faster |
| logical and | 1,024 elements | 782.9 | 404.9 | 1.93× faster |
| Output reuse: left shift | 8 × 3, int64 | 588.7 | 304.4 | 1.93× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,057.5 | 4,681.0 | 1.93× faster |
| integer operator.power | 1,024 elements, int64 | 1,409.6 | 727.6 | 1.94× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,154.0 | 1,628.0 | 1.94× faster |
| interp.periodic | 1,024 elements | 23,122.4 | 11,935.0 | 1.94× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,155.0 | 1,628.0 | 1.94× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,155.0 | 1,628.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,155.0 | 1,628.0 | 1.94× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,710.0 | 10,685.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,359.0 | 1,730.0 | 1.94× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,359.0 | 1,730.0 | 1.94× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 372.5 | 191.8 | 1.94× faster |
| random.uniform | 1,024 elements | 4,865.0 | 2,504.8 | 1.94× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,561.5 | 1,832.0 | 1.94× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,766.0 | 1,934.0 | 1.95× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,766.0 | 1,933.0 | 1.95× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,984.5 | 1,018.0 | 1.95× faster |
| where(condition): 1d | 512 elements | 1,211.1 | 620.8 | 1.95× faster |
| Output reuse: fmin | 8 × 3, float64 | 426.3 | 218.2 | 1.95× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,376.0 | 2,239.0 | 1.95× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,478.0 | 2,290.0 | 1.96× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 933.7 | 477.0 | 1.96× faster |
| Output reuse: maximum | 512 × 3, float64 | 933.7 | 477.0 | 1.96× faster |
| Output reuse: fmax | 512 × 3, float64 | 933.7 | 477.0 | 1.96× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,391.0 | 1,221.0 | 1.96× faster |
| integer divmod | 3 elements, int64 | 575.5 | 293.8 | 1.96× faster |
| arctan2 | 3 elements | 278.6 | 142.0 | 1.96× faster |
| logical xor | 3 elements | 262.8 | 133.8 | 1.96× faster |
| Output reuse: remainder | 8 × 3, float64 | 578.5 | 294.4 | 1.97× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,307.5 | 1,679.5 | 1.97× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,409.5 | 1,730.0 | 1.97× faster |
| Output reuse: log | 512 × 3, float64 | 5,389.3 | 2,730.2 | 1.97× faster |
| copy | 1,024 elements | 455.2 | 230.4 | 1.98× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,928.3 | 974.3 | 1.98× faster |
| operator.divmod | 3 elements | 596.1 | 301.1 | 1.98× faster |
| bincount | 1,024 elements | 1,260.0 | 636.4 | 1.98× faster |
| fmin.different | 3 elements | 246.6 | 124.3 | 1.98× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,619.0 | 6,360.5 | 1.98× faster |
| integer negative | 1,024 elements, int64 | 375.8 | 189.3 | 1.99× faster |
| squeeze | 1 × 16 × 64 | 206.5 | 104.0 | 1.99× faster |
| Array method: astype | 3 elements | 229.4 | 115.4 | 1.99× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,221.0 | 611.0 | 2.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,035.0 | 1,018.0 | 2.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,035.0 | 1,018.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,221.5 | 611.0 | 2.00× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,053.0 | 1,527.0 | 2.00× faster |
| Output reuse: isfinite | 8 × 3, float64 | 334.9 | 167.5 | 2.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,035.5 | 1,018.0 | 2.00× faster |
| Output reuse: copysign | 8 × 3, float64 | 426.3 | 213.2 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,849.5 | 1,425.0 | 2.00× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 649.5 | 324.8 | 2.00× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,646.0 | 1,323.0 | 2.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,035.0 | 1,017.5 | 2.00× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,460.0 | 1,730.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,460.0 | 1,730.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,850.0 | 1,425.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,628.0 | 814.0 | 2.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,933.0 | 966.5 | 2.00× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,832.0 | 916.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,628.0 | 814.0 | 2.00× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,425.0 | 712.5 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,221.0 | 610.5 | 2.00× faster |
| in-place bitwise or | 3 elements | 1,218.0 | 609.0 | 2.00× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 954.0 | 477.0 | 2.00× faster |
| Output reuse: less | 8 × 3, float64 | 426.3 | 213.1 | 2.00× faster |
| Output reuse: less equal | 8 × 3, float64 | 426.3 | 213.1 | 2.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,035.5 | 1,017.5 | 2.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,933.5 | 966.5 | 2.00× faster |
| Output reuse: positive | 8 × 3, float64 | 345.1 | 172.5 | 2.00× faster |
| in-place right shift | 1,024 elements | 1,421.0 | 710.0 | 2.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,035.5 | 1,017.0 | 2.00× faster |
| logical or | 3 elements | 269.3 | 134.4 | 2.00× faster |
| Array protocol: pickle | 3 int64 elements | 3,888.5 | 1,937.7 | 2.01× faster |
| isfinite | 3 elements | 253.7 | 126.4 | 2.01× faster |
| Output reuse: copysign | 512 × 3, float64 | 979.4 | 487.2 | 2.01× faster |
| isinf | 3 elements | 249.7 | 123.8 | 2.02× faster |
| isscalar | 1,024 elements | 519.1 | 256.8 | 2.02× faster |
| minimum | 3 elements | 262.5 | 129.8 | 2.02× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,975.5 | 6,412.0 | 2.02× faster |
| normalize | 1,024 elements | 1,820.4 | 897.4 | 2.03× faster |
| Arguments: astype dtype | 8 × 3, float64 | 309.6 | 152.2 | 2.03× faster |
| logical or | 1,024 elements | 774.5 | 380.7 | 2.03× faster |
| column stack | 1,024 elements | 1,470.1 | 722.1 | 2.04× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,697.0 | 1,323.0 | 2.04× faster |
| empty like | 1,024 elements | 207.0 | 101.5 | 2.04× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,190.0 | 2,544.0 | 2.04× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 31,187.3 | 15,280.6 | 2.04× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 10,075.0 | 4,935.5 | 2.04× faster |
| Output reuse: tan | 512 × 3, float64 | 5,947.4 | 2,912.9 | 2.04× faster |
| abs | 1,024 elements | 395.2 | 193.3 | 2.04× faster |
| Output reuse: left shift | 512 × 3, int64 | 872.8 | 426.3 | 2.05× faster |
| Output reuse: tan | 8 × 3, float64 | 436.4 | 213.1 | 2.05× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,721.0 | 6,208.0 | 2.05× faster |
| integer mod | 3 elements, int64 | 238.4 | 116.3 | 2.05× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 12,518.0 | 6,106.0 | 2.05× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,086.0 | 1,017.5 | 2.05× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,024.0 | 4,885.0 | 2.05× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 31,782.7 | 15,479.2 | 2.05× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,969.0 | 1,933.0 | 2.05× faster |
| integer remainder | 3 elements, int64 | 238.0 | 115.9 | 2.05× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 11,296.0 | 5,496.0 | 2.06× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 7,327.5 | 3,562.0 | 2.06× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 14,146.0 | 6,869.5 | 2.06× faster |
| maximum | 3 elements | 262.1 | 127.2 | 2.06× faster |
| integer add | 1,024 elements, int64 | 490.6 | 238.0 | 2.06× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,699.5 | 824.4 | 2.06× faster |
| unravel index | 3 elements | 448.1 | 217.2 | 2.06× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,257.0 | 1,577.5 | 2.06× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,155.0 | 1,527.0 | 2.07× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,155.0 | 1,526.5 | 2.07× faster |
| integer power | 3 elements, int64 | 253.6 | 122.7 | 2.07× faster |
| integer floor divide | 3 elements, int64 | 255.4 | 123.4 | 2.07× faster |
| size | 1,024 elements | 195.4 | 94.4 | 2.07× faster |
| negative | 1,024 elements | 393.6 | 190.1 | 2.07× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,805.0 | 5,699.0 | 2.07× faster |
| expm1 | 1,024 elements | 3,772.5 | 1,819.2 | 2.07× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,748.0 | 1,323.0 | 2.08× faster |
| not equal | 3 elements | 264.6 | 127.3 | 2.08× faster |
| left shift | 3 elements | 256.8 | 123.4 | 2.08× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,544.0 | 1,222.0 | 2.08× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,272.0 | 611.0 | 2.08× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,544.5 | 1,222.0 | 2.08× faster |
| integer true divide | 1,024 elements, int64 | 1,236.0 | 593.5 | 2.08× faster |
| floor | 3 elements | 234.8 | 112.7 | 2.08× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,544.0 | 1,221.0 | 2.08× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,544.0 | 1,221.0 | 2.08× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,544.0 | 1,221.0 | 2.08× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,545.0 | 1,221.0 | 2.08× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,714.5 | 1,780.5 | 2.09× faster |
| integer operator.negative | 1,024 elements, int64 | 403.5 | 193.2 | 2.09× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,805.0 | 5,648.5 | 2.09× faster |
| Output reuse: log10 | 8 × 3, float64 | 466.8 | 223.3 | 2.09× faster |
| less equal | 3 elements | 261.6 | 125.1 | 2.09× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 466.8 | 223.2 | 2.09× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 11,296.0 | 5,394.0 | 2.09× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 11,296.0 | 5,394.0 | 2.09× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,955.5 | 4,274.5 | 2.10× faster |
| equal | 3 elements | 266.2 | 126.9 | 2.10× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,137.0 | 1,018.0 | 2.10× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,275.0 | 2,036.0 | 2.10× faster |
| in-place floor divide | 1,024 elements | 2,132.0 | 1,015.0 | 2.10× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,070.0 | 1,934.0 | 2.10× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,035.0 | 966.5 | 2.11× faster |
| unique: return counts | 512 elements | 7,190.1 | 3,414.4 | 2.11× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,036.0 | 966.5 | 2.11× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,933.0 | 916.0 | 2.11× faster |
| bitwise or | 3 elements | 256.2 | 121.4 | 2.11× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,934.0 | 916.0 | 2.11× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,934.0 | 916.0 | 2.11× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,934.0 | 916.0 | 2.11× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,934.0 | 916.0 | 2.11× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,934.0 | 916.0 | 2.11× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,867.0 | 1,831.5 | 2.11× faster |
| linalg.norm | 1,024 elements | 1,178.7 | 558.2 | 2.11× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,933.0 | 915.0 | 2.11× faster |
| absolute | 1,024 elements | 401.0 | 189.8 | 2.11× faster |
| integer greater equal | 3 elements, int64 | 261.0 | 123.5 | 2.11× faster |
| integer equal | 3 elements, int64 | 257.3 | 121.7 | 2.11× faster |
| right shift | 3 elements | 255.5 | 120.7 | 2.12× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,664.0 | 1,730.0 | 2.12× faster |
| hypot | 3 elements | 265.8 | 125.4 | 2.12× faster |
| integer less | 3 elements, int64 | 259.8 | 122.5 | 2.12× faster |
| integer pow | 3 elements, int64 | 255.4 | 120.4 | 2.12× faster |
| integer less equal | 3 elements, int64 | 258.8 | 122.0 | 2.12× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,460.0 | 1,628.0 | 2.13× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,730.0 | 814.0 | 2.13× faster |
| Output reuse: expm1 | 512 × 3, float64 | 5,957.6 | 2,801.2 | 2.13× faster |
| tan | 1,024 elements | 4,414.7 | 2,074.6 | 2.13× faster |
| greater | 3 elements | 267.5 | 125.7 | 2.13× faster |
| greater equal | 3 elements | 268.9 | 126.3 | 2.13× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,851.0 | 2,748.0 | 2.13× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,987.0 | 2,341.0 | 2.13× faster |
| integer greater | 3 elements, int64 | 260.6 | 122.3 | 2.13× faster |
| integer not equal | 3 elements, int64 | 260.3 | 122.1 | 2.13× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 11,500.5 | 5,394.0 | 2.13× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,257.0 | 1,527.0 | 2.13× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,256.8 | 589.1 | 2.13× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,257.0 | 1,526.5 | 2.13× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,257.0 | 1,526.0 | 2.13× faster |
| bitwise xor | 3 elements | 256.5 | 120.1 | 2.14× faster |
| logical and | 3 elements | 269.6 | 126.2 | 2.14× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,053.0 | 1,425.0 | 2.14× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,053.0 | 1,424.0 | 2.14× faster |
| Output reuse: add | 8 × 3, float64 | 446.5 | 208.1 | 2.15× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 7,429.5 | 3,460.0 | 2.15× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,188.0 | 1,018.0 | 2.15× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 4,376.0 | 2,035.0 | 2.15× faster |
| logical not | 1,024 elements | 696.1 | 323.7 | 2.15× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,188.0 | 1,017.0 | 2.15× faster |
| less | 3 elements | 274.0 | 127.2 | 2.15× faster |
| variable-count repeat | 512 elements, float64, reversed | 9,566.5 | 4,427.5 | 2.16× faster |
| Array method: min | 1,024 elements | 506.5 | 234.4 | 2.16× faster |
| Array method: max | 1,024 elements | 509.2 | 235.2 | 2.16× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,646.0 | 1,222.0 | 2.17× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,323.0 | 611.0 | 2.17× faster |
| variable-count repeat | 512 elements, float64, contiguous | 9,261.0 | 4,274.0 | 2.17× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,646.0 | 1,221.0 | 2.17× faster |
| integer subtract | 3 elements, int64 | 256.9 | 118.4 | 2.17× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,057.5 | 4,173.0 | 2.17× faster |
| integer operator.add | 1,024 elements, int64 | 514.4 | 236.9 | 2.17× faster |
| integer divide | 1,024 elements, int64 | 1,249.1 | 574.7 | 2.17× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,765.0 | 1,730.0 | 2.18× faster |
| integer multiply | 3 elements, int64 | 245.3 | 112.7 | 2.18× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,766.0 | 1,730.0 | 2.18× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,766.0 | 1,730.0 | 2.18× faster |
| split | 3 elements | 4,317.0 | 1,981.1 | 2.18× faster |
| shape | 3 elements | 158.3 | 72.6 | 2.18× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,783.0 | 2,188.0 | 2.19× faster |
| Output reuse: clip | 512 × 3, float64 | 1,908.1 | 872.8 | 2.19× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,562.0 | 1,628.5 | 2.19× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,685.0 | 4,885.0 | 2.19× faster |
| bitwise and | 3 elements | 262.5 | 120.0 | 2.19× faster |
| Output reuse: floor divide | 8 × 3, float64 | 588.7 | 268.9 | 2.19× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,925.0 | 5,903.0 | 2.19× faster |
| arccos | 3 elements | 239.7 | 109.4 | 2.19× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 13,942.0 | 6,360.5 | 2.19× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,900.5 | 1,323.0 | 2.19× faster |
| shape | 1,024 elements | 160.4 | 73.1 | 2.19× faster |
| sin | 3 elements | 239.9 | 109.2 | 2.20× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,007.5 | 458.0 | 2.20× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,358.0 | 1,526.5 | 2.20× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,239.0 | 1,017.0 | 2.20× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,239.0 | 1,017.0 | 2.20× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,239.0 | 1,017.0 | 2.20× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,239.0 | 1,017.0 | 2.20× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,239.0 | 1,017.0 | 2.20× faster |
| 2D vector component-wise division | pre-existing rows | 281.7 | 127.9 | 2.20× faster |
| vector norm: ord=0, axis=0 | 512 elements | 1,918.4 | 870.1 | 2.20× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,257.0 | 1,475.5 | 2.21× faster |
| 3D vector component-wise division | pre-existing rows | 283.0 | 128.2 | 2.21× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 4,274.0 | 1,934.0 | 2.21× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,137.0 | 966.5 | 2.21× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,137.5 | 966.5 | 2.21× faster |
| Output reuse: hypot | 8 × 3, float64 | 583.5 | 263.8 | 2.21× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,619.5 | 5,699.0 | 2.21× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,155.0 | 1,424.1 | 2.22× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,155.0 | 1,424.0 | 2.22× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 21,880.0 | 9,872.0 | 2.22× faster |
| integer add | 3 elements, int64 | 258.1 | 116.3 | 2.22× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,648.0 | 2,544.0 | 2.22× faster |
| tan | 3 elements | 241.6 | 108.8 | 2.22× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,035.0 | 916.0 | 2.22× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,035.0 | 916.0 | 2.22× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,035.0 | 916.0 | 2.22× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,035.0 | 916.0 | 2.22× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,035.0 | 916.0 | 2.22× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,035.0 | 916.0 | 2.22× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,035.0 | 916.0 | 2.22× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,036.0 | 916.0 | 2.22× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,036.0 | 916.0 | 2.22× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,564.5 | 2,951.0 | 2.22× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,493.5 | 1,120.0 | 2.23× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,934.0 | 865.5 | 2.23× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,867.0 | 1,730.0 | 2.24× faster |
| copysign | 1,024 elements | 722.6 | 322.2 | 2.24× faster |
| ceil | 3 elements | 251.2 | 112.0 | 2.24× faster |
| bitwise invert | 3 elements | 231.5 | 103.0 | 2.25× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,373.5 | 611.0 | 2.25× faster |
| logical not | 3 elements | 237.3 | 105.5 | 2.25× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 10,991.0 | 4,885.0 | 2.25× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,748.0 | 1,221.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,748.0 | 1,221.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,664.0 | 1,628.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,748.0 | 1,221.0 | 2.25× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,832.0 | 814.0 | 2.25× faster |
| Output reuse: invert | 512 × 3, int64 | 619.1 | 274.0 | 2.26× faster |
| integer operator.power | 3 elements, int64 | 276.2 | 122.1 | 2.26× faster |
| Output reuse: minimum | 8 × 3, float64 | 436.4 | 192.9 | 2.26× faster |
| integer positive | 3 elements, int64 | 231.3 | 102.2 | 2.26× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 4,376.0 | 1,933.5 | 2.26× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,460.0 | 1,527.0 | 2.27× faster |
| operator.floordiv | 3 elements | 278.2 | 122.6 | 2.27× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,002.5 | 1,323.0 | 2.27× faster |
| integer negative | 3 elements, int64 | 231.8 | 102.1 | 2.27× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,109.3 | 488.5 | 2.27× faster |
| Output reuse: multiply | 8 × 3, float64 | 507.4 | 223.3 | 2.27× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,088.0 | 2,239.0 | 2.27× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,544.0 | 1,119.5 | 2.27× faster |
| Output reuse: maximum | 8 × 3, float64 | 507.5 | 223.3 | 2.27× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,544.0 | 1,119.0 | 2.27× faster |
| sign | 3 elements | 238.1 | 104.7 | 2.27× faster |
| cos | 3 elements | 241.0 | 105.9 | 2.28× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,086.5 | 916.0 | 2.28× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,086.5 | 916.0 | 2.28× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,086.5 | 916.0 | 2.28× faster |
| integer minimum | 3 elements, int64 | 256.9 | 112.7 | 2.28× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,314.5 | 5,393.5 | 2.28× faster |
| invert | 3 elements | 231.9 | 101.5 | 2.28× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,256.0 | 1,425.0 | 2.28× faster |
| Output reuse: stack | 512 × 3, float64 | 4,963.0 | 2,171.9 | 2.29× faster |
| Output reuse: round | 8 × 3, float64 | 811.9 | 355.3 | 2.29× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,723.5 | 3,379.7 | 2.29× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,082.9 | 4,846.3 | 2.29× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,257.0 | 1,424.0 | 2.29× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 20,048.0 | 8,752.0 | 2.29× faster |
| integer maximum | 3 elements, int64 | 258.0 | 112.6 | 2.29× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,566.0 | 4,173.0 | 2.29× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,984.5 | 865.5 | 2.29× faster |
| vstack | 1,024 elements | 1,618.3 | 705.4 | 2.29× faster |
| integer operator.less equal | 3 elements, int64 | 282.3 | 123.0 | 2.30× faster |
| operator.left shift | 3 elements | 286.0 | 124.4 | 2.30× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,341.0 | 1,018.0 | 2.30× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,341.0 | 1,018.0 | 2.30× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,341.0 | 1,018.0 | 2.30× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,882.4 | 1,253.4 | 2.30× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,340.0 | 1,017.5 | 2.30× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,340.5 | 1,017.5 | 2.30× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,341.0 | 1,017.5 | 2.30× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,341.0 | 1,017.5 | 2.30× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,340.0 | 1,017.0 | 2.30× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,340.0 | 1,017.0 | 2.30× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,340.0 | 1,017.0 | 2.30× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,340.5 | 1,017.0 | 2.30× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,340.5 | 1,017.0 | 2.30× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,340.5 | 1,017.0 | 2.30× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,341.0 | 1,017.0 | 2.30× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,341.0 | 1,017.0 | 2.30× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,341.0 | 1,017.0 | 2.30× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,341.0 | 1,017.0 | 2.30× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,341.0 | 1,017.0 | 2.30× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,341.0 | 1,017.0 | 2.30× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,341.0 | 1,017.0 | 2.30× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,697.0 | 1,170.5 | 2.30× faster |
| positive | 3 elements | 235.4 | 102.1 | 2.31× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,053.0 | 1,323.0 | 2.31× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,053.0 | 1,323.0 | 2.31× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,053.0 | 1,323.0 | 2.31× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,390.2 | 1,035.2 | 2.31× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,765.0 | 1,629.0 | 2.31× faster |
| arange | 3 elements | 315.0 | 136.1 | 2.31× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,109.2 | 478.3 | 2.32× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,805.5 | 5,088.0 | 2.32× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,732.0 | 2,035.0 | 2.33× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 11,602.0 | 4,987.0 | 2.33× faster |
| integer operator.remainder | 3 elements, int64 | 275.9 | 118.5 | 2.33× faster |
| integer operator.bitwise or | 3 elements, int64 | 285.8 | 122.7 | 2.33× faster |
| integer operator.greater equal | 3 elements, int64 | 282.1 | 121.1 | 2.33× faster |
| bitwise not | 3 elements | 237.7 | 102.0 | 2.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,424.0 | 611.0 | 2.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,425.0 | 611.0 | 2.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,137.0 | 916.0 | 2.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,137.0 | 916.0 | 2.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,137.0 | 916.0 | 2.33× faster |
| Arguments: tobytes order | 512 × 3, float64 | 852.5 | 365.4 | 2.33× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,849.0 | 1,221.0 | 2.33× faster |
| Output reuse: greater | 8 × 3, float64 | 497.3 | 213.1 | 2.33× faster |
| integer abs | 3 elements, int64 | 232.6 | 99.5 | 2.34× faster |
| integer operator.greater | 3 elements, int64 | 285.1 | 121.8 | 2.34× faster |
| integer operator.less | 3 elements, int64 | 282.1 | 120.5 | 2.34× faster |
| integer absolute | 3 elements, int64 | 231.1 | 98.7 | 2.34× faster |
| copy | 3 elements | 306.5 | 130.9 | 2.34× faster |
| integer operator.not equal | 3 elements, int64 | 282.9 | 120.8 | 2.34× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,690.0 | 7,124.0 | 2.34× faster |
| operator.right shift | 3 elements | 284.1 | 121.1 | 2.35× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,747.0 | 1,170.5 | 2.35× faster |
| integer positive | 1,024 elements, int64 | 447.4 | 190.6 | 2.35× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,748.0 | 1,170.5 | 2.35× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,748.0 | 1,170.5 | 2.35× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,391.5 | 1,018.0 | 2.35× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,391.5 | 1,018.0 | 2.35× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,391.5 | 1,018.0 | 2.35× faster |
| integer operator.equal | 3 elements, int64 | 284.3 | 120.9 | 2.35× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,036.0 | 865.5 | 2.35× faster |
| diag | 32 elements | 929.2 | 394.8 | 2.35× faster |
| 2D vector absolute value | pre-existing rows | 237.5 | 100.7 | 2.36× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 11,297.0 | 4,783.0 | 2.36× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,646.0 | 1,120.0 | 2.36× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,646.0 | 1,120.0 | 2.36× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,486.8 | 629.3 | 2.36× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,646.0 | 1,119.0 | 2.36× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,646.0 | 1,119.0 | 2.36× faster |
| sqrt | 3 elements | 230.0 | 97.0 | 2.37× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,257.0 | 1,373.5 | 2.37× faster |
| operator.xor | 3 elements | 285.8 | 120.4 | 2.37× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,867.0 | 1,629.0 | 2.37× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,934.0 | 814.0 | 2.38× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,934.0 | 814.0 | 2.38× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 19,845.0 | 8,345.0 | 2.38× faster |
| integer operator.bitwise and | 3 elements, int64 | 287.8 | 120.9 | 2.38× faster |
| integer abs | 1,024 elements, int64 | 448.8 | 188.5 | 2.38× faster |
| arccos | 1,024 elements | 4,341.8 | 1,823.3 | 2.38× faster |
| Array method: prod | 3 elements | 451.6 | 189.3 | 2.39× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,686.0 | 4,478.0 | 2.39× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,564.5 | 2,748.0 | 2.39× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,188.5 | 916.0 | 2.39× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,188.0 | 915.0 | 2.39× faster |
| isscalar | 3 elements | 520.7 | 217.7 | 2.39× faster |
| log10 | 1,024 elements | 5,254.8 | 2,192.7 | 2.40× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,442.0 | 1,018.1 | 2.40× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,442.0 | 1,018.0 | 2.40× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,053.0 | 1,272.5 | 2.40× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,443.0 | 1,017.0 | 2.40× faster |
| Output reuse: take | 512 × 3, float64 | 2,121.2 | 883.0 | 2.40× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,146.8 | 477.1 | 2.40× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,696.5 | 1,119.0 | 2.41× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,340.0 | 966.5 | 2.42× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,340.0 | 966.5 | 2.42× faster |
| integer absolute | 1,024 elements, int64 | 453.3 | 187.2 | 2.42× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,341.0 | 966.5 | 2.42× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,341.0 | 966.5 | 2.42× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,341.0 | 966.5 | 2.42× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,341.0 | 966.5 | 2.42× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 12,212.0 | 5,038.0 | 2.42× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,211.0 | 498.7 | 2.43× faster |
| absolute | 3 elements | 237.5 | 97.8 | 2.43× faster |
| invert | 1,024 elements | 463.6 | 190.7 | 2.43× faster |
| integer operator.multiply | 3 elements, int64 | 277.0 | 113.9 | 2.43× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,714.5 | 1,527.0 | 2.43× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,969.0 | 1,628.5 | 2.44× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,984.5 | 814.0 | 2.44× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,238.5 | 916.0 | 2.44× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,478.0 | 1,832.0 | 2.44× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,239.0 | 916.0 | 2.44× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,239.0 | 916.0 | 2.44× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,239.0 | 916.0 | 2.44× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,239.0 | 916.0 | 2.44× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,239.0 | 916.0 | 2.44× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,239.0 | 916.0 | 2.44× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,239.0 | 916.0 | 2.44× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,717.0 | 2,748.0 | 2.44× faster |
| bitwise invert | 1,024 elements | 466.4 | 190.4 | 2.45× faster |
| Output reuse: subtract | 8 × 3, float64 | 497.3 | 203.0 | 2.45× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,748.0 | 1,120.0 | 2.45× faster |
| abs | 3 elements | 238.8 | 97.3 | 2.45× faster |
| 3D vector absolute value | pre-existing rows | 237.8 | 96.7 | 2.46× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,649.3 | 669.8 | 2.46× faster |
| Output reuse: power | 512 × 3, float64 | 10,347.1 | 4,201.8 | 2.46× faster |
| bitwise not | 1,024 elements | 469.7 | 190.6 | 2.46× faster |
| reshape | 1,024 elements | 489.2 | 198.4 | 2.47× faster |
| negative | 3 elements | 238.0 | 96.3 | 2.47× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,391.5 | 967.0 | 2.47× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 8,073.7 | 3,263.0 | 2.47× faster |
| 2D vector unary plus | pre-existing rows | 256.5 | 103.6 | 2.48× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,646.0 | 1,068.5 | 2.48× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,310.0 | 2,544.0 | 2.48× faster |
| array equiv | 1,024 elements | 1,299.1 | 522.7 | 2.49× faster |
| result type | 3 elements | 173.1 | 69.5 | 2.49× faster |
| integer operator.negative | 3 elements, int64 | 251.5 | 100.9 | 2.49× faster |
| bool | scalar 1,024 | 189.8 | 76.1 | 2.49× faster |
| bool | scalar 3 | 192.3 | 77.1 | 2.49× faster |
| integer operator.subtract | 3 elements, int64 | 285.0 | 114.2 | 2.50× faster |
| integer operator.add | 3 elements, int64 | 287.6 | 115.2 | 2.50× faster |
| 3D vector unary plus | pre-existing rows | 256.9 | 102.9 | 2.50× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,674.0 | 1,471.6 | 2.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,035.0 | 814.5 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,289.5 | 916.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,289.5 | 916.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,035.0 | 814.0 | 2.50× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,615.0 | 2,646.0 | 2.50× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,053.0 | 1,221.0 | 2.50× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,053.0 | 1,221.0 | 2.50× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,562.0 | 1,424.5 | 2.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,035.5 | 814.0 | 2.50× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,054.0 | 1,221.0 | 2.50× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,544.0 | 1,017.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,544.0 | 1,017.0 | 2.50× faster |
| integer operator.invert | 3 elements, int64 | 253.2 | 101.1 | 2.50× faster |
| unravel index | 1,024 elements | 1,806.1 | 718.1 | 2.52× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,920.0 | 2,748.0 | 2.52× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,411.5 | 2,544.0 | 2.52× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,903.0 | 2,341.0 | 2.52× faster |
| round.decimals | 3 elements | 1,600.0 | 634.3 | 2.52× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,787.0 | 4,274.0 | 2.52× faster |
| nonzero | 3 elements | 432.4 | 171.0 | 2.53× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,310.0 | 2,493.5 | 2.53× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,868.0 | 1,527.0 | 2.53× faster |
| integer operator.positive | 3 elements, int64 | 255.3 | 100.7 | 2.54× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,359.0 | 1,323.5 | 2.54× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,104.5 | 1,222.0 | 2.54× faster |
| around.decimals | 3 elements | 1,609.7 | 631.8 | 2.55× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,061.5 | 5,903.0 | 2.55× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 11,958.0 | 4,681.5 | 2.55× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,339.9 | 916.0 | 2.55× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,340.0 | 916.0 | 2.55× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,340.5 | 916.0 | 2.56× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,341.0 | 916.0 | 2.56× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,341.0 | 916.0 | 2.56× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,341.0 | 916.0 | 2.56× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,341.0 | 916.0 | 2.56× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,341.0 | 916.0 | 2.56× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,341.0 | 916.0 | 2.56× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,341.0 | 916.0 | 2.56× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,341.0 | 916.0 | 2.56× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,341.0 | 916.0 | 2.56× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,341.0 | 916.0 | 2.56× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,341.0 | 916.0 | 2.56× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,341.0 | 916.0 | 2.56× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,341.0 | 916.0 | 2.56× faster |
| integer operator.absolute | 3 elements, int64 | 252.6 | 98.2 | 2.57× faster |
| repeat | 1,024 elements | 1,851.2 | 719.6 | 2.57× faster |
| eye | 32 × 32 | 963.2 | 373.5 | 2.58× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,903.1 | 737.8 | 2.58× faster |
| Output reuse: fmax | 8 × 3, float64 | 497.4 | 192.8 | 2.58× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,155.0 | 1,221.0 | 2.58× faster |
| vstack | 3 elements | 1,280.3 | 495.3 | 2.58× faster |
| Array method: any | 3 elements | 711.0 | 275.0 | 2.59× faster |
| array equal | 1,024 elements | 1,111.8 | 429.8 | 2.59× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,207.8 | 466.8 | 2.59× faster |
| Output reuse: positive | 512 × 3, float64 | 867.7 | 334.9 | 2.59× faster |
| Array method: max | 3 elements | 387.9 | 149.7 | 2.59× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,825.5 | 6,106.0 | 2.59× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,289.0 | 497.3 | 2.59× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,684.8 | 649.6 | 2.59× faster |
| integer operator.invert | 1,024 elements, int64 | 488.7 | 188.4 | 2.59× faster |
| integer operator.absolute | 1,024 elements, int64 | 481.6 | 185.4 | 2.60× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,300.0 | 885.4 | 2.60× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,969.0 | 1,527.0 | 2.60× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,615.0 | 2,544.0 | 2.60× faster |
| diag | 3 elements | 770.8 | 295.9 | 2.60× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,075.0 | 3,867.0 | 2.61× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,391.5 | 916.0 | 2.61× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 583.6 | 223.3 | 2.61× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,723.5 | 6,005.0 | 2.62× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,197.6 | 456.7 | 2.62× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,040.2 | 395.8 | 2.63× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,544.0 | 966.5 | 2.63× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 507.5 | 192.8 | 2.63× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,971.5 | 2,646.0 | 2.63× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,951.0 | 1,119.5 | 2.64× faster |
| integer operator.positive | 1,024 elements, int64 | 492.2 | 186.7 | 2.64× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,903.0 | 2,239.0 | 2.64× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,289.5 | 865.5 | 2.65× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,580.0 | 1,730.5 | 2.65× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,579.0 | 1,730.0 | 2.65× faster |
| Output reuse: sinh | 512 × 3, float64 | 9,677.3 | 3,653.8 | 2.65× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 619.1 | 233.4 | 2.65× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,230.0 | 4,987.0 | 2.65× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 288.2 | 108.6 | 2.65× faster |
| Arguments: reshape copy | 8 × 3, float64 | 862.7 | 324.8 | 2.66× faster |
| sin out | 512 elements | 2,330.5 | 875.2 | 2.66× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,442.0 | 916.0 | 2.67× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,442.0 | 916.0 | 2.67× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,663.5 | 1,374.0 | 2.67× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,442.5 | 916.0 | 2.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,442.5 | 916.0 | 2.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,442.5 | 916.0 | 2.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,443.0 | 916.0 | 2.67× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,443.0 | 916.0 | 2.67× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,442.0 | 915.5 | 2.67× faster |
| Output reuse: cos | 512 × 3, float64 | 5,637.9 | 2,111.0 | 2.67× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,774.0 | 5,902.0 | 2.67× faster |
| Array method: min | 3 elements | 397.1 | 148.5 | 2.67× faster |
| Arguments: index range | 512 × 3, float64 | 17,390.7 | 6,485.3 | 2.68× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 2,035.4 | 758.2 | 2.68× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,188.0 | 814.5 | 2.69× faster |
| 3D vector negation | pre-existing rows | 259.4 | 96.3 | 2.69× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,155.0 | 1,170.5 | 2.70× faster |
| cos | 1,024 elements | 4,380.0 | 1,615.2 | 2.71× faster |
| 2D vector negation | pre-existing rows | 257.9 | 95.1 | 2.71× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,867.0 | 1,424.5 | 2.71× faster |
| array equiv | 3 elements | 1,044.9 | 384.7 | 2.72× faster |
| arctan2 | 1,024 elements | 8,199.1 | 3,014.3 | 2.72× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,894.0 | 6,208.0 | 2.72× faster |
| sinh | 1,024 elements | 6,636.6 | 2,437.3 | 2.72× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,925.0 | 4,732.5 | 2.73× faster |
| column stack | 3 elements | 1,171.2 | 427.3 | 2.74× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,239.0 | 814.0 | 2.75× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,239.0 | 814.0 | 2.75× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,239.0 | 814.0 | 2.75× faster |
| Arguments: interp period | 512 elements | 9,332.2 | 3,389.8 | 2.75× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,310.0 | 2,289.5 | 2.76× faster |
| eye | 2 × 2 | 748.5 | 271.0 | 2.76× faster |
| where(condition): 2d | 512 × 2 | 4,274.3 | 1,546.9 | 2.76× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,663.5 | 1,323.0 | 2.77× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,576.7 | 2,374.9 | 2.77× faster |
| transpose | 1 × 3 | 322.7 | 116.2 | 2.78× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,544.0 | 916.0 | 2.78× faster |
| Output reuse: not equal | 8 × 3, float64 | 507.5 | 182.7 | 2.78× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,816.5 | 1,373.5 | 2.78× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 7,073.0 | 2,544.0 | 2.78× faster |
| Output reuse: stack | 8 × 3, float64 | 1,806.5 | 649.5 | 2.78× faster |
| sin | 1,024 elements | 3,996.3 | 1,436.7 | 2.78× faster |
| searchsorted | 1,024 elements | 9,033.3 | 3,244.2 | 2.78× faster |
| transpose | 16 × 64 | 322.2 | 115.7 | 2.78× faster |
| nonzero | 1,024 elements | 2,186.1 | 781.0 | 2.80× faster |
| count nonzero | 3 elements | 226.8 | 80.7 | 2.81× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,289.5 | 814.0 | 2.81× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,289.5 | 814.0 | 2.81× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,580.0 | 1,628.0 | 2.81× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,867.0 | 1,374.0 | 2.81× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,734.0 | 2,748.0 | 2.81× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,219.4 | 4,694.0 | 2.82× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,442.0 | 865.0 | 2.82× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,615.0 | 2,341.0 | 2.83× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,381.4 | 839.6 | 2.84× faster |
| Output reuse: argmin | 8 × 3, float64 | 720.6 | 253.7 | 2.84× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,765.0 | 1,323.0 | 2.85× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,766.0 | 1,323.0 | 2.85× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,766.0 | 1,323.0 | 2.85× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,766.0 | 1,323.0 | 2.85× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,766.0 | 1,323.0 | 2.85× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,766.0 | 1,323.0 | 2.85× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,900.5 | 1,018.0 | 2.85× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,035.5 | 713.0 | 2.85× faster |
| Output reuse: greater equal | 8 × 3, float64 | 507.5 | 177.6 | 2.86× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,035.0 | 712.1 | 2.86× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,340.0 | 815.0 | 2.87× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,341.0 | 815.0 | 2.87× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,341.0 | 814.5 | 2.87× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,340.0 | 814.0 | 2.87× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,341.0 | 814.0 | 2.88× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,341.0 | 814.0 | 2.88× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,341.0 | 814.0 | 2.88× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,341.0 | 814.0 | 2.88× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,341.0 | 814.0 | 2.88× faster |
| Output reuse: equal | 8 × 3, float64 | 497.3 | 172.6 | 2.88× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 822.1 | 284.2 | 2.89× faster |
| Output reuse: clip | 8 × 3, float64 | 1,542.7 | 532.9 | 2.89× faster |
| Arguments: unique equal nan | 512 elements | 6,896.4 | 2,374.9 | 2.90× faster |
| trace | 32 × 32 | 747.0 | 256.8 | 2.91× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,113.0 | 5,190.0 | 2.91× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,562.0 | 1,221.0 | 2.92× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 7,124.0 | 2,442.0 | 2.92× faster |
| diff | 1,024 elements | 1,617.8 | 553.6 | 2.92× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,867.0 | 1,323.0 | 2.92× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,869.5 | 2,341.0 | 2.93× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,385.3 | 472.0 | 2.93× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,391.5 | 814.5 | 2.94× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,783.0 | 1,628.5 | 2.94× faster |
| intp | scalar 3 | 219.2 | 74.6 | 2.94× faster |
| reshape | 3 elements | 524.2 | 178.1 | 2.94× faster |
| sort | 3 elements, non-monotonic | 561.8 | 190.8 | 2.94× faster |
| int64 | scalar 1,024 | 221.3 | 75.1 | 2.95× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,850.0 | 966.5 | 2.95× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,244.1 | 758.2 | 2.96× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,978.0 | 5,394.0 | 2.96× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,684.7 | 568.4 | 2.96× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,528.5 | 1,526.0 | 2.97× faster |
| outer | 1,024 elements | 6,382.8 | 2,150.1 | 2.97× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,195.0 | 3,766.0 | 2.97× faster |
| full | 1,024 elements | 725.2 | 243.6 | 2.98× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,694.3 | 1,238.2 | 2.98× faster |
| intp | scalar 1,024 | 222.8 | 74.6 | 2.99× faster |
| squared distance | 1,024 elements | 1,253.6 | 418.3 | 3.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,358.5 | 1,120.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,663.0 | 1,221.0 | 3.00× faster |
| Output reuse: radians | 512 × 3, float64 | 1,491.9 | 497.3 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,443.0 | 814.0 | 3.00× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,696.9 | 895.6 | 3.01× faster |
| trace | 1 × 3 | 746.0 | 247.6 | 3.01× faster |
| array equal | 3 elements | 871.8 | 289.3 | 3.01× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 16,333.5 | 5,394.0 | 3.03× faster |
| stack | 1,024 elements | 1,820.8 | 599.3 | 3.04× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,222.7 | 730.7 | 3.04× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,714.5 | 1,221.0 | 3.04× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,429.0 | 2,442.0 | 3.04× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,562.0 | 1,170.5 | 3.04× faster |
| divmod | 3 elements | 597.3 | 195.9 | 3.05× faster |
| nanmax | 1,024 elements, finite/NaN | 1,914.1 | 627.2 | 3.05× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,903.0 | 1,934.0 | 3.05× faster |
| nanmin | 1,024 elements, finite/NaN | 1,907.0 | 623.7 | 3.06× faster |
| Arguments: searchsorted right | 8 elements | 715.5 | 233.4 | 3.07× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,071.0 | 1,323.0 | 3.08× faster |
| full like | 1,024 elements | 828.2 | 267.9 | 3.09× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 408.5 | 132.0 | 3.09× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,887.5 | 2,544.0 | 3.10× faster |
| Array protocol: iter | 3 int64 elements | 470.7 | 151.8 | 3.10× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,155.0 | 1,017.0 | 3.10× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,579.0 | 1,475.5 | 3.10× faster |
| fliplr | 3 elements | 241.0 | 77.6 | 3.11× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,427.0 | 1,425.0 | 3.11× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,544.0 | 814.5 | 3.12× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,633.0 | 2,443.0 | 3.12× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 2,035.4 | 651.3 | 3.13× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,544.0 | 814.0 | 3.13× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,663.0 | 1,170.5 | 3.13× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,511.5 | 1,120.0 | 3.14× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,994.6 | 636.0 | 3.14× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,239.0 | 713.0 | 3.14× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,717.0 | 2,138.0 | 3.14× faster |
| random.randint | 1,024 elements | 8,693.3 | 2,766.7 | 3.14× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,239.0 | 712.0 | 3.14× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,239.0 | 712.0 | 3.14× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,172.0 | 1,323.0 | 3.15× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,172.5 | 1,323.0 | 3.15× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,055.7 | 651.3 | 3.16× faster |
| flatnonzero | 1,024 elements | 2,557.6 | 809.4 | 3.16× faster |
| Arguments: std dtype | 512 × 3, float64 | 15,162.9 | 4,795.5 | 3.16× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,283.9 | 405.9 | 3.16× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,080.0 | 1,288.9 | 3.17× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,867.0 | 1,221.0 | 3.17× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,867.0 | 1,221.0 | 3.17× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,867.0 | 1,221.0 | 3.17× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,806.4 | 569.9 | 3.17× faster |
| Arguments: index range | 8 × 3, float64 | 1,563.0 | 492.2 | 3.18× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 2,004.8 | 631.0 | 3.18× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,562.0 | 1,120.0 | 3.18× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,562.0 | 1,120.0 | 3.18× faster |
| Arguments: std correction | 512 × 3, float64 | 15,274.6 | 4,795.5 | 3.19× faster |
| Output reuse: sin | 512 × 3, float64 | 5,977.9 | 1,867.5 | 3.20× faster |
| Output reuse: sum | 512 × 3, float64 | 4,846.3 | 1,512.2 | 3.20× faster |
| Array method: sum | 1,024 elements | 555.9 | 173.4 | 3.21× faster |
| frombuffer.offset | 1,024 elements | 420.7 | 130.4 | 3.23× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,274.0 | 1,323.0 | 3.23× faster |
| flatnonzero | 3 elements | 754.1 | 233.4 | 3.23× faster |
| positive | 1,024 elements | 621.9 | 192.3 | 3.23× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,969.0 | 1,221.5 | 3.25× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,969.0 | 1,221.5 | 3.25× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 7,276.5 | 2,239.0 | 3.25× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,969.0 | 1,221.0 | 3.25× faster |
| all | 1,024 elements | 1,327.7 | 407.8 | 3.26× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,155.0 | 966.5 | 3.26× faster |
| vecdot | 3 elements | 381.1 | 116.7 | 3.27× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,664.0 | 1,120.0 | 3.27× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,327.0 | 2,239.0 | 3.27× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,664.0 | 1,119.5 | 3.27× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,664.0 | 1,119.0 | 3.27× faster |
| fliplr | 1,024 elements | 254.2 | 77.6 | 3.28× faster |
| broadcast arrays | 3 elements | 924.6 | 282.1 | 3.28× faster |
| ones | 1,024 elements | 832.6 | 253.6 | 3.28× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,341.0 | 713.0 | 3.28× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,341.0 | 712.0 | 3.29× faster |
| Array protocol: repr | 1,024 int64 elements | 17,743.5 | 5,374.5 | 3.30× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 7,226.0 | 2,188.5 | 3.30× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,876.0 | 4,783.0 | 3.32× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,146.9 | 345.0 | 3.32× faster |
| Output reuse: argmax | 8 × 3, float64 | 847.4 | 253.7 | 3.34× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,386.5 | 712.4 | 3.35× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,175.0 | 2,137.0 | 3.36× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,274.0 | 1,272.0 | 3.36× faster |
| cumprod | 1,024 elements | 3,841.8 | 1,133.3 | 3.39× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,460.0 | 1,018.0 | 3.40× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,172.5 | 1,221.0 | 3.42× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,173.0 | 1,221.0 | 3.42× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,173.0 | 1,221.0 | 3.42× faster |
| diff | 3 elements | 1,359.0 | 397.3 | 3.42× faster |
| matmul | 3 elements | 494.5 | 144.5 | 3.42× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,442.0 | 713.0 | 3.42× faster |
| Arguments: searchsorted right | 512 elements | 730.7 | 213.2 | 3.43× faster |
| random.rand | 3 elements | 445.5 | 129.9 | 3.43× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,847.2 | 537.9 | 3.43× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 8,040.0 | 2,341.0 | 3.43× faster |
| moveaxis | 16 × 64 | 2,080.6 | 596.8 | 3.49× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,750.4 | 498.7 | 3.51× faster |
| ravel multi index | 3 elements | 619.6 | 176.1 | 3.52× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 964.2 | 274.0 | 3.52× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,232.8 | 634.3 | 3.52× faster |
| moveaxis | 1 × 3 | 2,095.3 | 595.2 | 3.52× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,819.0 | 1,933.5 | 3.53× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 12,213.0 | 3,460.0 | 3.53× faster |
| stack | 3 elements | 1,368.6 | 387.7 | 3.53× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,969.0 | 1,120.0 | 3.54× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,613.0 | 1,018.0 | 3.55× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 12,314.0 | 3,460.0 | 3.56× faster |
| int64 | scalar 3 | 225.8 | 63.4 | 3.56× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,699.9 | 477.0 | 3.56× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,142.3 | 600.4 | 3.57× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 540.7 | 151.5 | 3.57× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 5,088.0 | 1,425.0 | 3.57× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 566.4 | 158.4 | 3.58× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,567.3 | 437.6 | 3.58× faster |
| Array method: any | 1,024 elements | 874.4 | 244.1 | 3.58× faster |
| meshgrid | two 32-element vectors | 7,493.2 | 2,088.7 | 3.59× faster |
| argmax | 1,024 elements | 1,056.0 | 294.3 | 3.59× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 549.5 | 153.0 | 3.59× faster |
| 2D vector subtraction | existing row, tuple as left operand | 430.1 | 119.6 | 3.60× faster |
| Output reuse: std | 512 × 3, float64 | 15,254.2 | 4,237.4 | 3.60× faster |
| broadcast arrays | 1,024 elements | 910.4 | 252.7 | 3.60× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,268.3 | 629.3 | 3.60× faster |
| Array method: sum | 3 elements | 389.6 | 108.0 | 3.61× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,795.2 | 1,603.6 | 3.61× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,157.0 | 319.7 | 3.62× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,363.7 | 376.6 | 3.62× faster |
| isneginf | 1,024 elements | 1,122.5 | 309.5 | 3.63× faster |
| linspace: dtype=float64 | 512 samples | 3,327.8 | 915.9 | 3.63× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,070.0 | 1,120.0 | 3.63× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,070.5 | 1,120.0 | 3.63× faster |
| 2D vector addition | indexed row, tuple as left operand | 551.9 | 151.8 | 3.64× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,070.5 | 1,119.5 | 3.64× faster |
| matmul | 1,024 elements | 813.3 | 223.6 | 3.64× faster |
| Arguments: full like shape | 8 × 3, float64 | 979.4 | 268.9 | 3.64× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 558.1 | 153.2 | 3.64× faster |
| Output reuse: argmax | 512 × 3, float64 | 1,887.7 | 517.6 | 3.65× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,481.8 | 406.0 | 3.65× faster |
| rollaxis | 16 × 64 | 507.5 | 139.0 | 3.65× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 550.1 | 150.2 | 3.66× faster |
| zeros like: dtype=int | 8 elements | 783.7 | 213.7 | 3.67× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 564.9 | 154.0 | 3.67× faster |
| identity | 2 × 2 | 1,095.6 | 298.4 | 3.67× faster |
| ix  | 1,024 elements | 1,719.9 | 467.9 | 3.68× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,721.0 | 3,460.0 | 3.68× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,536.7 | 417.3 | 3.68× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,121.5 | 1,119.0 | 3.68× faster |
| Array protocol: reversed | 1,024 int64 elements | 26,617.3 | 7,219.4 | 3.69× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,201.5 | 1,410.7 | 3.69× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 3,002.5 | 814.0 | 3.69× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,349.9 | 365.4 | 3.69× faster |
| hstack | 1,024 elements | 1,286.1 | 348.0 | 3.70× faster |
| broadcast shapes | 1,024 elements | 876.9 | 237.0 | 3.70× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 549.3 | 148.4 | 3.70× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,177.0 | 2,748.0 | 3.70× faster |
| 2D vector addition | indexed row, tuple as right operand | 554.4 | 149.5 | 3.71× faster |
| rollaxis | 1 × 3 | 515.6 | 139.0 | 3.71× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,969.0 | 1,068.5 | 3.71× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,269.5 | 610.7 | 3.72× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,172.0 | 1,119.5 | 3.73× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 556.1 | 149.2 | 3.73× faster |
| Arguments: var ddof | 512 × 3, float64 | 12,899.6 | 3,450.7 | 3.74× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,869.5 | 1,832.0 | 3.75× faster |
| Array protocol: iter | 1,024 int64 elements | 26,738.4 | 7,127.8 | 3.75× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 560.8 | 149.3 | 3.76× faster |
| radians | 1,024 elements | 1,134.8 | 301.8 | 3.76× faster |
| identity | 32 × 32 | 1,391.0 | 368.9 | 3.77× faster |
| 3D vector addition | indexed row, tuple as left operand | 575.6 | 152.5 | 3.77× faster |
| distance | 1,024 elements | 1,693.9 | 448.3 | 3.78× faster |
| broadcast shapes | 3 elements | 900.2 | 237.5 | 3.79× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,578.3 | 416.1 | 3.79× faster |
| frombuffer.offset | 3 elements | 423.7 | 111.6 | 3.80× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 573.6 | 151.0 | 3.80× faster |
| 3D vector addition | indexed row, tuple as right operand | 571.5 | 150.3 | 3.80× faster |
| ix  | 3 elements | 1,704.8 | 447.1 | 3.81× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,274.0 | 1,120.0 | 3.82× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,709.7 | 447.8 | 3.82× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,274.0 | 1,119.0 | 3.82× faster |
| where | 3 elements | 524.7 | 136.7 | 3.84× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 579.9 | 151.0 | 3.84× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 569.9 | 147.8 | 3.86× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,887.0 | 2,036.0 | 3.87× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,172.0 | 1,068.5 | 3.90× faster |
| linspace: dtype=int64 | 512 samples | 3,938.4 | 1,007.5 | 3.91× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,791.1 | 457.9 | 3.91× faster |
| ones like | 1,024 elements | 972.8 | 248.2 | 3.92× faster |
| where | 1,024 elements | 1,110.6 | 282.8 | 3.93× faster |
| isposinf | 1,024 elements | 1,435.1 | 364.4 | 3.94× faster |
| integer operator.matmul | 3 elements, int64 | 499.7 | 126.6 | 3.95× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 883.0 | 223.2 | 3.96× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,633.4 | 913.4 | 3.98× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 468.3 | 117.4 | 3.99× faster |
| integer divide | 3 elements, int64 | 541.9 | 135.6 | 4.00× faster |
| unique: return index | 512 elements | 8,380.8 | 2,096.4 | 4.00× faster |
| linspace: dtype=bool | 512 samples | 3,506.0 | 875.2 | 4.01× faster |
| 3D vector subtraction | existing row, tuple as left operand | 482.4 | 120.4 | 4.01× faster |
| integer true divide | 3 elements, int64 | 550.7 | 137.1 | 4.02× faster |
| Output reuse: mean | 512 × 3, float64 | 6,104.7 | 1,512.2 | 4.04× faster |
| Arguments: ones like shape | 8 × 3, float64 | 984.5 | 243.5 | 4.04× faster |
| 2D vector addition | existing row, tuple as left operand | 483.3 | 119.5 | 4.04× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 479.1 | 118.1 | 4.06× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,126.3 | 522.6 | 4.07× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 473.7 | 116.2 | 4.08× faster |
| Arguments: array split axis | 8 × 3, float64 | 4,186.6 | 1,025.1 | 4.08× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,151.1 | 1,014.9 | 4.09× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 482.0 | 117.6 | 4.10× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 468.6 | 114.1 | 4.11× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 29,157.0 | 7,098.5 | 4.11× faster |
| 2D vector subtraction | existing row, tuple as right operand | 474.3 | 115.2 | 4.12× faster |
| zeros like: dtype=bool | 512 elements | 966.8 | 234.1 | 4.13× faster |
| 2D vector addition | existing row, tuple as right operand | 477.7 | 115.3 | 4.14× faster |
| Output reuse: isneginf | 8 × 3, float64 | 842.4 | 203.0 | 4.15× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 493.0 | 118.4 | 4.16× faster |
| expand dims | 1,024 elements | 1,044.4 | 250.7 | 4.17× faster |
| Array method: all | 3 elements | 642.7 | 154.1 | 4.17× faster |
| full like | 3 elements | 618.6 | 148.2 | 4.17× faster |
| 3D vector addition | existing row, tuple as left operand | 489.4 | 117.1 | 4.18× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 493.9 | 118.0 | 4.19× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,605.3 | 620.8 | 4.20× faster |
| broadcast to | 1,024 elements | 1,610.2 | 382.6 | 4.21× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,216.7 | 1,238.2 | 4.21× faster |
| zeros like: dtype=int | 512 elements | 987.2 | 234.0 | 4.22× faster |
| 3D vector subtraction | existing row, tuple as right operand | 492.2 | 116.4 | 4.23× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,238.9 | 529.2 | 4.23× faster |
| ptp | 1,024 elements | 1,526.4 | 359.8 | 4.24× faster |
| around | 1,024 elements | 894.7 | 210.1 | 4.26× faster |
| operator.matmul | 1,024 elements | 785.0 | 184.2 | 4.26× faster |
| 3D vector addition | existing row, tuple as right operand | 496.6 | 116.4 | 4.27× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 3,083.6 | 722.5 | 4.27× faster |
| broadcast to | 3 elements | 1,598.5 | 374.0 | 4.27× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,480.5 | 814.1 | 4.28× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 30,078.0 | 7,032.3 | 4.28× faster |
| Arguments: var dtype | 512 × 3, float64 | 14,680.9 | 3,410.1 | 4.31× faster |
| Arguments: var correction | 512 × 3, float64 | 14,736.7 | 3,420.3 | 4.31× faster |
| inner | 1,024 elements | 776.9 | 180.1 | 4.31× faster |
| integer operator.true divide | 3 elements, int64 | 572.1 | 132.6 | 4.31× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,861.4 | 1,126.6 | 4.32× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 12,518.0 | 2,900.5 | 4.32× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,886.9 | 1,126.5 | 4.34× faster |
| zeros like: dtype=bool | 8 elements | 839.7 | 193.4 | 4.34× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 487.8 | 112.1 | 4.35× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 26,480.4 | 6,080.7 | 4.35× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,562.0 | 814.0 | 4.38× faster |
| Output reuse: prod | 512 × 3, float64 | 4,419.9 | 1,009.9 | 4.38× faster |
| degrees | 1,024 elements | 1,099.5 | 250.5 | 4.39× faster |
| linspace: retstep=True | 512 samples | 3,261.7 | 743.0 | 4.39× faster |
| cumsum | 1,024 elements | 3,848.1 | 873.8 | 4.40× faster |
| zeros like: dtype=float | 8 elements | 809.1 | 183.2 | 4.42× faster |
| repeat | 3 elements | 638.9 | 144.6 | 4.42× faster |
| interp.unordered | 3 elements | 540.9 | 121.8 | 4.44× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,516.4 | 1,014.9 | 4.45× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,170.4 | 1,608.6 | 4.46× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,007.5 | 223.9 | 4.50× faster |
| linspace: endpoint=False | 512 samples | 2,666.4 | 590.2 | 4.52× faster |
| deg2rad | 1,024 elements | 1,233.1 | 272.7 | 4.52× faster |
| inner | 3 elements | 437.9 | 96.4 | 4.54× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,235.8 | 2,029.8 | 4.55× faster |
| take | 3 elements | 690.7 | 151.7 | 4.55× faster |
| interp | 3 elements | 550.1 | 120.8 | 4.55× faster |
| rad2deg | 1,024 elements | 1,140.8 | 250.5 | 4.55× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 27,462.5 | 5,968.8 | 4.60× faster |
| operator.matmul | 3 elements | 402.4 | 87.3 | 4.61× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,139.8 | 244.3 | 4.67× faster |
| dot | 1,024 elements | 744.5 | 159.3 | 4.67× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,096.1 | 233.4 | 4.70× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,437.4 | 519.0 | 4.70× faster |
| squared length | 1,024 elements | 739.0 | 157.0 | 4.71× faster |
| clip | 1,024 elements | 1,700.6 | 361.1 | 4.71× faster |
| round | 1,024 elements | 882.4 | 187.3 | 4.71× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,503.5 | 529.2 | 4.73× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,595.2 | 544.5 | 4.77× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,381.4 | 498.7 | 4.78× faster |
| Output reuse: var | 512 × 3, float64 | 14,635.2 | 3,034.6 | 4.82× faster |
| array | 1,024 elements | 18,486.3 | 3,822.1 | 4.84× faster |
| full | 3 elements | 491.2 | 101.5 | 4.84× faster |
| Output reuse: amax | 512 × 3, float64 | 8,647.1 | 1,765.9 | 4.90× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,898.0 | 386.8 | 4.91× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,892.8 | 385.6 | 4.91× faster |
| expand dims | 3 elements | 1,248.4 | 251.7 | 4.96× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,892.9 | 380.6 | 4.97× faster |
| Array method: mean | 1,024 elements | 1,586.8 | 317.7 | 4.99× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,562.0 | 713.0 | 5.00× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,091.1 | 218.2 | 5.00× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,014.9 | 202.9 | 5.00× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,891.9 | 974.3 | 5.02× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,588.4 | 314.7 | 5.05× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,720.0 | 537.9 | 5.06× faster |
| Output reuse: any | 8 × 3, float64 | 1,283.9 | 253.8 | 5.06× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,745.7 | 345.0 | 5.06× faster |
| argwhere | 1,024 elements | 3,454.7 | 681.9 | 5.07× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,457.7 | 478.3 | 5.14× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,819.0 | 1,323.0 | 5.15× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,781.2 | 345.0 | 5.16× faster |
| dot | 3 elements | 387.2 | 74.8 | 5.18× faster |
| 3D vector dot product | pre-existing rows | 393.2 | 75.5 | 5.21× faster |
| 2D vector dot product | pre-existing rows | 389.8 | 74.7 | 5.22× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,820.9 | 923.6 | 5.22× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,921.0 | 1,323.0 | 5.23× faster |
| Output reuse: prod | 8 × 3, float64 | 1,329.5 | 253.7 | 5.24× faster |
| amin | 1,024 elements | 1,053.6 | 200.3 | 5.26× faster |
| Arguments: unique options | 512 elements | 15,492.8 | 2,943.2 | 5.26× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,022.0 | 1,323.0 | 5.31× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,907.0 | 2,239.0 | 5.32× faster |
| Array method: mean | 3 elements | 1,404.7 | 263.9 | 5.32× faster |
| Output reuse: amax | 8 × 3, float64 | 1,461.5 | 274.0 | 5.33× faster |
| diagflat | 32 elements | 2,483.0 | 465.3 | 5.34× faster |
| meshgrid | two 3-element vectors | 7,375.9 | 1,380.3 | 5.34× faster |
| amax | 1,024 elements | 1,053.9 | 195.2 | 5.40× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,096.1 | 203.0 | 5.40× faster |
| zeros like: dtype=float | 512 elements | 1,099.1 | 203.5 | 5.40× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,268.6 | 233.4 | 5.44× faster |
| 2D vector cross product | pre-existing rows | 397.9 | 73.0 | 5.45× faster |
| unique: return index, return counts, return inverse | 512 elements | 16,502.0 | 3,022.5 | 5.46× faster |
| Output reuse: all | 8 × 3, float64 | 1,375.2 | 248.7 | 5.53× faster |
| argmin | 1,024 elements | 1,067.7 | 191.3 | 5.58× faster |
| hstack | 3 elements | 952.8 | 170.6 | 5.58× faster |
| determinant | 32 × 32 | 5,930.1 | 1,061.2 | 5.59× faster |
| std | 1,024 elements | 5,628.8 | 1,000.2 | 5.63× faster |
| linalg.det | 32 × 32 | 5,988.4 | 1,063.7 | 5.63× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,981.9 | 519.0 | 5.75× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,633.0 | 1,323.0 | 5.77× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,890.3 | 498.7 | 5.80× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 3,151.4 | 543.0 | 5.80× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,903.0 | 1,017.0 | 5.80× faster |
| squared length | 3 elements | 414.8 | 71.1 | 5.83× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,734.5 | 1,323.0 | 5.85× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,365.0 | 233.4 | 5.85× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,490.7 | 590.3 | 5.91× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,859.8 | 483.4 | 5.92× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,836.0 | 1,323.0 | 5.92× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,146.9 | 192.8 | 5.95× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,665.5 | 1,119.5 | 5.95× faster |
| 2D vector squared length | pre-existing rows | 418.0 | 70.2 | 5.95× faster |
| Output reuse: sum | 8 × 3, float64 | 1,390.5 | 233.4 | 5.96× faster |
| random.uniform | 3 elements | 1,082.9 | 181.7 | 5.96× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,176.2 | 857.6 | 6.04× faster |
| around | 3 elements | 738.4 | 122.3 | 6.04× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,525.1 | 2,239.0 | 6.04× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,735.0 | 1,272.0 | 6.08× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,220.5 | 1,512.2 | 6.10× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,416.0 | 2,035.0 | 6.10× faster |
| 3D vector squared length | pre-existing rows | 420.1 | 68.6 | 6.12× faster |
| argmax | 3 elements | 791.1 | 128.9 | 6.14× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,259.0 | 1,017.0 | 6.15× faster |
| ravel multi index | 1,024 elements | 3,750.1 | 608.9 | 6.16× faster |
| unique: return index | 8 elements | 3,012.4 | 488.5 | 6.17× faster |
| argmin | 3 elements | 781.0 | 126.4 | 6.18× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,882.7 | 304.5 | 6.18× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,920.0 | 1,119.0 | 6.18× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,389.1 | 223.9 | 6.20× faster |
| ones | 3 elements | 596.0 | 95.5 | 6.24× faster |
| searchsorted | 3 elements | 645.5 | 103.0 | 6.27× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,464.7 | 1,182.4 | 6.31× faster |
| Output reuse: nansum | 512 × 3, float64 | 7,084.1 | 1,116.5 | 6.34× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,740.5 | 274.0 | 6.35× faster |
| linspace: dtype=int64 | 8 samples | 3,042.9 | 478.3 | 6.36× faster |
| linspace: dtype=float64 | 8 samples | 3,078.6 | 478.3 | 6.44× faster |
| sum | 1,024 elements | 1,123.0 | 173.7 | 6.47× faster |
| Array protocol: contains | 1,024 int64 elements | 1,255.5 | 193.9 | 6.47× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,276.5 | 1,120.0 | 6.50× faster |
| Output reuse: amin | 8 × 3, float64 | 1,456.3 | 223.3 | 6.52× faster |
| diagflat | 3 elements | 2,317.6 | 355.2 | 6.52× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,327.0 | 1,120.0 | 6.54× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,328.0 | 1,120.0 | 6.54× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,666.0 | 1,017.0 | 6.55× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,014.6 | 304.5 | 6.62× faster |
| ptp | 3 elements | 1,362.0 | 205.5 | 6.63× faster |
| isclose | 1,024 elements | 10,211.1 | 1,539.1 | 6.63× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,212.5 | 1,536.7 | 6.65× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,106.0 | 916.0 | 6.67× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,492.4 | 1,572.4 | 6.67× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,192.2 | 1,526.5 | 6.68× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,818.0 | 1,018.0 | 6.70× faster |
| ones like | 3 elements | 706.4 | 105.0 | 6.73× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,514.0 | 966.5 | 6.74× faster |
| outer | 3 elements | 1,149.9 | 170.5 | 6.74× faster |
| isneginf | 3 elements | 840.4 | 123.8 | 6.79× faster |
| zeros like | 1,024 elements | 945.3 | 138.9 | 6.81× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,632.5 | 1,120.0 | 6.81× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,938.5 | 284.1 | 6.82× faster |
| Output reuse: amin | 512 × 3, float64 | 8,672.5 | 1,268.7 | 6.84× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,394.2 | 203.5 | 6.85× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,683.5 | 1,120.0 | 6.86× faster |
| linspace: retstep=True | 8 samples | 2,864.9 | 417.3 | 6.87× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 7,174.5 | 1,018.0 | 7.05× faster |
| any | 3 elements | 1,039.3 | 146.2 | 7.11× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,522.7 | 1,755.5 | 7.13× faster |
| tile | 1,024 elements | 2,185.6 | 305.5 | 7.15× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,920.5 | 966.5 | 7.16× faster |
| round | 3 elements | 712.3 | 99.0 | 7.19× faster |
| linspace | 1,024 elements | 3,211.6 | 441.8 | 7.27× faster |
| any | 1,024 elements | 1,259.0 | 172.5 | 7.30× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,055.5 | 814.0 | 7.44× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,129.3 | 3,500.9 | 7.46× faster |
| argsort | 3 elements, non-monotonic | 911.4 | 121.3 | 7.51× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,541.5 | 3,531.4 | 7.52× faster |
| prod | 3 elements | 958.1 | 127.4 | 7.52× faster |
| cumsum | 3 elements | 1,056.0 | 139.0 | 7.60× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,735.0 | 1,018.0 | 7.60× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,619.5 | 1,629.0 | 7.75× faster |
| interp.unordered | 1,024 elements | 39,866.6 | 5,141.6 | 7.75× faster |
| nansum | 1,024 elements, finite/NaN | 4,298.2 | 553.6 | 7.76× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,442.2 | 3,531.4 | 7.77× faster |
| linspace: dtype=bool | 8 samples | 3,246.5 | 417.2 | 7.78× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 27,798.3 | 3,562.0 | 7.80× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,426.0 | 182.7 | 7.81× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,994.3 | 253.7 | 7.86× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,684.3 | 213.7 | 7.88× faster |
| unique with inverse indices | 8 elements, float64, reversed | 7,633.0 | 966.5 | 7.90× faster |
| zeros like | 3 elements | 745.4 | 94.0 | 7.93× faster |
| allclose | 1,024 elements | 11,670.1 | 1,468.1 | 7.95× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,664.5 | 208.1 | 8.00× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,699.7 | 335.0 | 8.06× faster |
| cumprod | 3 elements | 965.0 | 118.9 | 8.12× faster |
| linspace: endpoint=False | 8 samples | 2,651.1 | 325.6 | 8.14× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 60,089.9 | 7,266.4 | 8.27× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 26,175.1 | 3,154.9 | 8.30× faster |
| isposinf | 3 elements | 1,034.2 | 124.3 | 8.32× faster |
| fabs | 1,024 elements | 1,940.0 | 230.9 | 8.40× faster |
| Arguments: interp period | 8 elements | 6,059.0 | 720.6 | 8.41× faster |
| indices | 2 × 2 | 1,664.0 | 196.9 | 8.45× faster |
| amin | 3 elements | 940.6 | 110.1 | 8.54× faster |
| amax | 3 elements | 949.8 | 109.2 | 8.70× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,765.4 | 3,042.9 | 8.80× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 26,490.6 | 3,002.2 | 8.82× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,610.4 | 295.1 | 8.85× faster |
| squared distance | 3 elements | 656.5 | 73.7 | 8.91× faster |
| 2D vector squared distance | pre-existing rows | 664.2 | 74.5 | 8.92× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 17,245.5 | 1,912.1 | 9.02× faster |
| 3D vector squared distance | pre-existing rows | 667.6 | 73.7 | 9.06× faster |
| sum | 3 elements | 1,001.5 | 109.9 | 9.11× faster |
| Output reuse: mean | 8 × 3, float64 | 2,511.9 | 274.0 | 9.17× faster |
| clip | 3 elements | 1,374.9 | 146.7 | 9.37× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,918.2 | 203.0 | 9.45× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,116.8 | 223.8 | 9.46× faster |
| interp.periodic | 3 elements | 5,462.8 | 577.0 | 9.47× faster |
| cross | 1,024 × 3 | 16,428.6 | 1,714.8 | 9.58× faster |
| mean | 1,024 elements | 1,890.3 | 195.9 | 9.65× faster |
| 2D vector length (norm) | pre-existing rows | 787.5 | 81.5 | 9.66× faster |
| linalg.norm | 3 elements | 781.3 | 80.8 | 9.67× faster |
| 3D vector length (norm) | pre-existing rows | 796.9 | 80.3 | 9.92× faster |
| all | 3 elements | 1,138.6 | 113.7 | 10.01× faster |
| sort | 1,024 elements, non-monotonic, repeated | 16,319.9 | 1,622.9 | 10.06× faster |
| nansum | 3 elements, finite/NaN | 2,285.1 | 223.8 | 10.21× faster |
| roll | 1,024 elements | 4,423.0 | 429.8 | 10.29× faster |
| 2D vector distance | pre-existing rows | 1,079.8 | 104.2 | 10.36× faster |
| 3D vector distance | pre-existing rows | 1,079.8 | 104.0 | 10.38× faster |
| Output reuse: any | 512 × 3, float64 | 5,013.7 | 477.0 | 10.51× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,887.4 | 274.1 | 10.53× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,625.7 | 244.3 | 10.75× faster |
| distance | 3 elements | 1,101.4 | 101.3 | 10.87× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,431.7 | 773.4 | 10.90× faster |
| linalg.det | 3 × 3 | 1,526.6 | 132.5 | 11.52× faster |
| random.randint | 3 elements | 2,636.8 | 226.8 | 11.63× faster |
| Output reuse: std | 8 × 3, float64 | 5,911.9 | 507.5 | 11.65× faster |
| Output reuse: var | 8 × 3, float64 | 5,587.1 | 477.0 | 11.71× faster |
| Output reuse: all | 512 × 3, float64 | 5,165.9 | 436.4 | 11.84× faster |
| mean | 3 elements | 1,656.3 | 136.0 | 12.18× faster |
| Arguments: unique equal nan | 8 elements | 5,333.4 | 426.3 | 12.51× faster |
| normalize | 3 elements | 1,186.8 | 93.7 | 12.67× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,871.9 | 620.8 | 12.68× faster |
| unique: return counts | 8 elements | 4,874.8 | 381.7 | 12.77× faster |
| linspace | 3 elements | 2,532.8 | 197.5 | 12.82× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,834.0 | 2,167.7 | 12.84× faster |
| roll | 3 elements | 4,150.5 | 320.7 | 12.94× faster |
| 3D vector normalization | pre-existing rows | 1,236.1 | 94.1 | 13.14× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 28,551.5 | 2,147.3 | 13.30× faster |
| 2D vector normalization | pre-existing rows | 1,249.4 | 93.9 | 13.31× faster |
| tile | 3 elements | 1,941.5 | 143.6 | 13.52× faster |
| determinant | 3 × 3 | 1,525.8 | 112.8 | 13.53× faster |
| unique: return index, return counts, return inverse | 8 elements | 9,093.2 | 671.7 | 13.54× faster |
| argwhere | 3 elements | 1,644.2 | 116.7 | 14.09× faster |
| Arguments: unique options | 8 elements | 8,926.2 | 629.2 | 14.19× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,947.4 | 416.1 | 14.29× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,732.1 | 1,898.0 | 14.61× faster |
| Arguments: var correction | 8 × 3, float64 | 5,769.8 | 380.6 | 15.16× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,966.3 | 1,831.9 | 15.27× faster |
| nanmin | 3 elements, finite/NaN | 1,699.0 | 111.1 | 15.29× faster |
| nanmax | 3 elements, finite/NaN | 1,754.8 | 114.7 | 15.30× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,769.8 | 365.4 | 15.79× faster |
| Arguments: std dtype | 8 × 3, float64 | 6,028.6 | 380.6 | 15.84× faster |
| sum method: out | 512 × 4 × 3, float64 | 26,149.7 | 1,628.3 | 16.06× faster |
| Array protocol: contains | 3 int64 elements | 1,066.2 | 65.6 | 16.25× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 26,327.8 | 1,613.0 | 16.32× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 27,075.8 | 1,582.6 | 17.11× faster |
| Arguments: std correction | 8 × 3, float64 | 6,059.1 | 340.0 | 17.82× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,719.6 | 1,394.3 | 19.16× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,754.6 | 294.3 | 19.55× faster |
| unique | 3 elements | 4,625.5 | 219.9 | 21.03× faster |
| std | 3 elements | 4,686.9 | 218.7 | 21.43× faster |
| Output reuse: ptp | 512 × 3, float64 | 16,203.2 | 730.7 | 22.17× faster |
| unique: axis=0, return index | 8 × 2 | 15,972.7 | 559.7 | 28.54× faster |
| isclose | 3 elements | 8,318.8 | 267.4 | 31.11× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 19,717.9 | 631.0 | 31.25× faster |
| unique: axis=0, return counts | 512 × 2 | 139,897.6 | 4,406.6 | 31.75× faster |
| unique: axis=0, return counts | 8 × 2 | 18,954.7 | 569.9 | 33.26× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 20,425.3 | 609.0 | 33.54× faster |
| unique: axis=0, return index | 512 × 2 | 141,744.7 | 3,979.2 | 35.62× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 188,399.7 | 5,135.5 | 36.69× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 148,812.6 | 4,050.5 | 36.74× faster |
| allclose | 3 elements | 9,568.2 | 155.8 | 61.41× faster |
| cross | 3 elements | 11,228.6 | 97.9 | 114.69× faster |
| 3D vector cross product | pre-existing rows | 11,222.1 | 97.1 | 115.57× faster |
| Array protocol: repr | 3 int64 elements | 13,001.1 | 108.6 | 119.72× faster |
| coplanar | 4 points | 13,118.9 | 55.8 | 235.11× faster |
| coplanar | 1,024 points | 679,698.6 | 1,000.7 | 679.22× faster |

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

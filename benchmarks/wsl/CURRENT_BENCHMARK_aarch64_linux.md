# nvarray full benchmark (aarch64, linux)

**2026-12-15 16:57 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1989/1997**
Median nvarray vs NumPy: **2.10× faster** · Average nvarray vs NumPy: **3.69× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Arguments: array copy **NumPy wins** | 8 × 3, float64 | 151.7 | 161.9 | 1.07× slower |
| Arguments: asarray copy **NumPy wins** | 8 × 3, float64 | 151.7 | 161.9 | 1.07× slower |
| asarray **NumPy wins** | 3 elements | 58.7 | 61.7 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 58.7 | 61.2 | 1.04× slower |
| asarray **NumPy wins** | 1,024 elements | 59.2 | 61.7 | 1.04× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 50.6 | 52.6 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 59.2 | 61.2 | 1.03× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 52.2 | 52.5 | 1.01× slower |
| Array method: tolist.rows | 1,024 × 3 float64 | 86,638.0 | 86,437.7 | 1.00× faster |
| Array method: tolist | 3 elements | 126.3 | 123.8 | 1.02× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,759.0 | 2,661.0 | 1.04× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 72,763.0 | 69,734.7 | 1.04× faster |
| Array method: tolist | 1,024 elements | 15,942.9 | 14,926.1 | 1.07× faster |
| Array method: transpose | 3 elements | 171.0 | 159.9 | 1.07× faster |
| Array method: tobytes | 1,024 elements | 208.2 | 192.3 | 1.08× faster |
| Array protocol: reversed | 3 int64 elements | 262.6 | 242.0 | 1.09× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 72,022.0 | 66,203.2 | 1.09× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,187.0 | 1,088.0 | 1.09× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,025.8 | 935.7 | 1.10× faster |
| in-place power | 1,024 elements | 1,112.0 | 1,011.0 | 1.10× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,088.0 | 989.0 | 1.10× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,088.0 | 989.0 | 1.10× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,088.0 | 989.0 | 1.10× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,088.0 | 989.0 | 1.10× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,088.0 | 989.0 | 1.10× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,088.0 | 989.0 | 1.10× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,088.0 | 989.0 | 1.10× faster |
| Array method: tobytes | 3 elements | 94.8 | 86.0 | 1.10× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 989.0 | 890.0 | 1.11× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 57,747.9 | 51,588.0 | 1.12× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 893.0 | 794.0 | 1.12× faster |
| in-place floor divide | 3 elements | 910.5 | 809.0 | 1.13× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 891.0 | 791.0 | 1.13× faster |
| Arguments: asarray copy | 512 × 3, float64 | 171.9 | 151.7 | 1.13× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 794.0 | 695.0 | 1.14× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,187.0 | 1,038.5 | 1.14× faster |
| Array method: tolist.rows | 3 × 3 float64 | 196.8 | 172.0 | 1.14× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,055.0 | 2,661.0 | 1.15× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,055.0 | 2,661.0 | 1.15× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,380.0 | 1,183.0 | 1.17× faster |
| interp | 1,024 elements | 3,243.4 | 2,757.7 | 1.18× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 333.7 | 283.2 | 1.18× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 125.5 | 106.3 | 1.18× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,285.0 | 1,088.0 | 1.18× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,285.5 | 1,088.0 | 1.18× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,286.0 | 1,088.0 | 1.18× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,286.0 | 1,088.0 | 1.18× faster |
| atleast 1d | 3 elements | 178.1 | 150.3 | 1.18× faster |
| Arguments: astype copy | 8 × 3, float64 | 192.1 | 161.9 | 1.19× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,808.5 | 2,365.0 | 1.19× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 637.0 | 536.2 | 1.19× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,186.5 | 989.0 | 1.20× faster |
| Output reuse: radians | 8 × 3, float64 | 303.5 | 252.9 | 1.20× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,190.5 | 992.0 | 1.20× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,187.0 | 989.0 | 1.20× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,187.0 | 989.0 | 1.20× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,187.0 | 989.0 | 1.20× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,191.0 | 992.0 | 1.20× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,202.5 | 2,661.0 | 1.20× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,153.5 | 2,611.5 | 1.21× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,429.0 | 1,183.0 | 1.21× faster |
| Arguments: array copy | 512 × 3, float64 | 171.9 | 141.6 | 1.21× faster |
| Arguments: astype copy | 512 × 3, float64 | 197.2 | 161.9 | 1.22× faster |
| Arguments: fromiter count | 512 Python integers | 7,068.2 | 5,796.5 | 1.22× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,252.0 | 2,661.0 | 1.22× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,088.0 | 890.0 | 1.22× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,088.0 | 890.0 | 1.22× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,088.0 | 890.0 | 1.22× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,088.0 | 890.0 | 1.22× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 1,088.0 | 890.0 | 1.22× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,267.8 | 1,031.6 | 1.23× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 793.5 | 645.0 | 1.23× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 794.0 | 645.0 | 1.23× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 9,891.0 | 8,011.0 | 1.23× faster |
| Array method: reshape | 1,024 elements | 163.0 | 132.0 | 1.23× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,373.5 | 2,728.5 | 1.24× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,331.5 | 1,885.0 | 1.24× faster |
| Array method: prod | 1,024 elements | 1,439.6 | 1,162.3 | 1.24× faster |
| Arguments: empty like shape | 8 × 3, float64 | 313.5 | 252.9 | 1.24× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,054.5 | 2,463.0 | 1.24× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,483.0 | 1,187.0 | 1.25× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 992.0 | 794.0 | 1.25× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,036.5 | 829.5 | 1.25× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 989.0 | 791.0 | 1.25× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 989.0 | 791.0 | 1.25× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 989.0 | 791.0 | 1.25× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 992.0 | 793.0 | 1.25× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 992.0 | 793.0 | 1.25× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,484.0 | 1,186.0 | 1.25× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 889.8 | 708.1 | 1.26× faster |
| Output reuse: arctan | 8 × 3, float64 | 343.9 | 273.1 | 1.26× faster |
| Arguments: astype dtype | 512 × 3, float64 | 616.8 | 485.6 | 1.27× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,389.0 | 1,092.0 | 1.27× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,384.0 | 1,088.0 | 1.27× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,385.0 | 1,088.0 | 1.27× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,385.0 | 1,088.0 | 1.27× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,389.0 | 1,091.0 | 1.27× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,316.0 | 3,373.0 | 1.28× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,350.0 | 2,611.0 | 1.28× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 893.0 | 695.0 | 1.28× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 728.0 | 566.5 | 1.29× faster |
| in-place bitwise and | 3 elements | 910.0 | 708.0 | 1.29× faster |
| in-place bitwise xor | 3 elements | 910.0 | 708.0 | 1.29× faster |
| in-place right shift | 3 elements | 910.0 | 708.0 | 1.29× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,560.0 | 2,769.0 | 1.29× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,548.0 | 2,759.0 | 1.29× faster |
| in-place mod | 3 elements | 910.0 | 707.5 | 1.29× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 893.0 | 694.0 | 1.29× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 893.0 | 694.0 | 1.29× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 893.0 | 694.0 | 1.29× faster |
| Output reuse: isnan | 512 × 3, float64 | 495.7 | 384.4 | 1.29× faster |
| maximum | 1,024 elements | 422.6 | 327.6 | 1.29× faster |
| zeros | 1,024 elements | 192.9 | 149.4 | 1.29× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,088.0 | 841.0 | 1.29× faster |
| in-place mod | 1,024 elements | 2,224.5 | 1,719.0 | 1.29× faster |
| Array method: transpose | 1,024 elements | 208.0 | 160.4 | 1.30× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,286.0 | 990.0 | 1.30× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,285.0 | 989.0 | 1.30× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,285.0 | 989.0 | 1.30× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,286.0 | 989.5 | 1.30× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,286.0 | 989.5 | 1.30× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,285.5 | 989.0 | 1.30× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,285.5 | 989.0 | 1.30× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,286.0 | 989.0 | 1.30× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,286.0 | 989.0 | 1.30× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,286.0 | 989.0 | 1.30× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,286.0 | 989.0 | 1.30× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,286.0 | 989.0 | 1.30× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,286.0 | 989.0 | 1.30× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,286.0 | 989.0 | 1.30× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,286.0 | 989.0 | 1.30× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,286.0 | 989.0 | 1.30× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,286.0 | 989.0 | 1.30× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,286.0 | 989.0 | 1.30× faster |
| Array method: ravel | 1,024 elements | 112.5 | 86.4 | 1.30× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,977.0 | 2,283.0 | 1.30× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,350.0 | 2,562.5 | 1.31× faster |
| minimum | 1,024 elements | 426.1 | 325.6 | 1.31× faster |
| Array method: ravel | 3 elements | 112.8 | 86.1 | 1.31× faster |
| Output reuse: subtract | 512 × 3, float64 | 596.9 | 455.2 | 1.31× faster |
| empty | 1,024 elements | 141.4 | 107.6 | 1.31× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 794.0 | 596.0 | 1.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,182.0 | 887.0 | 1.33× faster |
| in-place power | 3 elements | 809.0 | 607.0 | 1.33× faster |
| in-place bitwise xor | 1,024 elements | 1,213.0 | 910.0 | 1.33× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,389.0 | 1,042.0 | 1.33× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,182.5 | 887.0 | 1.33× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,153.0 | 2,365.0 | 1.33× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,154.0 | 2,365.0 | 1.33× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,191.0 | 893.0 | 1.33× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,191.0 | 893.0 | 1.33× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,191.0 | 893.0 | 1.33× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,187.0 | 890.0 | 1.33× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,187.0 | 890.0 | 1.33× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,187.0 | 890.0 | 1.33× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,187.0 | 890.0 | 1.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,187.0 | 890.0 | 1.33× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,187.0 | 890.0 | 1.33× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,187.0 | 890.0 | 1.33× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,187.0 | 890.0 | 1.33× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,187.0 | 890.0 | 1.33× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,187.0 | 890.0 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 794.0 | 595.0 | 1.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,183.0 | 886.5 | 1.33× faster |
| add | 1,024 elements | 423.6 | 317.1 | 1.34× faster |
| subtract | 1,024 elements | 426.8 | 319.0 | 1.34× faster |
| true divide | 1,024 elements | 451.1 | 336.5 | 1.34× faster |
| nvarray | 3 elements | 126.5 | 94.3 | 1.34× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,522.0 | 1,879.0 | 1.34× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 9,692.0 | 7,220.0 | 1.34× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,267.0 | 3,175.0 | 1.34× faster |
| Output reuse: arcsin | 8 × 3, float64 | 354.1 | 263.0 | 1.35× faster |
| multiply | 1,024 elements | 424.4 | 314.8 | 1.35× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,660.0 | 1,971.0 | 1.35× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,335.0 | 989.0 | 1.35× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,308.0 | 6,132.0 | 1.35× faster |
| divide | 1,024 elements | 449.7 | 331.6 | 1.36× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 942.5 | 694.5 | 1.36× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 942.5 | 694.0 | 1.36× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,350.0 | 2,463.0 | 1.36× faster |
| Output reuse: degrees | 8 × 3, float64 | 344.0 | 252.9 | 1.36× faster |
| Arguments: bincount weights | 512 elements | 854.5 | 627.2 | 1.36× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,483.0 | 1,088.0 | 1.36× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,483.0 | 1,088.0 | 1.36× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,483.5 | 1,088.0 | 1.36× faster |
| Output reuse: divmod | 8 × 3, float64 | 834.6 | 612.0 | 1.36× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,571.0 | 1,879.5 | 1.37× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,286.0 | 940.0 | 1.37× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,290.0 | 942.5 | 1.37× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 430.0 | 313.6 | 1.37× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,374.0 | 1,731.0 | 1.37× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 1,091.0 | 794.0 | 1.37× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,091.0 | 794.0 | 1.37× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 1,091.0 | 794.0 | 1.37× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,088.0 | 791.5 | 1.37× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,088.0 | 791.5 | 1.37× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,710.0 | 1,971.0 | 1.37× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,092.0 | 794.0 | 1.38× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,092.0 | 794.0 | 1.38× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,275.0 | 2,381.0 | 1.38× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,088.0 | 791.0 | 1.38× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,088.0 | 791.0 | 1.38× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,088.0 | 791.0 | 1.38× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 1,088.0 | 791.0 | 1.38× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,088.0 | 791.0 | 1.38× faster |
| atleast 1d | 1,024 elements | 206.4 | 149.3 | 1.38× faster |
| Output reuse: sqrt | 512 × 3, float64 | 839.6 | 607.0 | 1.38× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 893.0 | 645.0 | 1.38× faster |
| Arguments: take clip | 512 × 3, float64 | 1,754.4 | 1,264.5 | 1.39× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,236.0 | 890.5 | 1.39× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,240.0 | 893.0 | 1.39× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,473.0 | 1,780.0 | 1.39× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,385.0 | 3,153.0 | 1.39× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,175.0 | 2,282.0 | 1.39× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,380.3 | 991.4 | 1.39× faster |
| hypot | 1,024 elements | 4,047.5 | 2,901.7 | 1.39× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,218.3 | 873.3 | 1.40× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,384.0 | 989.0 | 1.40× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,384.0 | 989.0 | 1.40× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,384.0 | 989.0 | 1.40× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,384.0 | 989.0 | 1.40× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,384.0 | 989.0 | 1.40× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,384.0 | 989.0 | 1.40× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,384.0 | 989.0 | 1.40× faster |
| Output reuse: logical not | 8 × 3, float64 | 283.3 | 202.4 | 1.40× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,384.5 | 989.0 | 1.40× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,384.5 | 989.0 | 1.40× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,384.5 | 989.0 | 1.40× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,384.5 | 989.0 | 1.40× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,384.5 | 989.0 | 1.40× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,384.5 | 989.0 | 1.40× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 8,308.0 | 5,934.0 | 1.40× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,389.0 | 992.0 | 1.40× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,389.0 | 992.0 | 1.40× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,389.0 | 992.0 | 1.40× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,473.0 | 2,480.0 | 1.40× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,385.0 | 989.0 | 1.40× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,385.0 | 989.0 | 1.40× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,385.0 | 989.0 | 1.40× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,385.0 | 989.0 | 1.40× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,385.0 | 989.0 | 1.40× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,385.0 | 989.0 | 1.40× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,385.0 | 989.0 | 1.40× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,385.0 | 989.0 | 1.40× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,385.0 | 989.0 | 1.40× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,084.0 | 1,488.0 | 1.40× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 12,581.3 | 8,959.7 | 1.40× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 910.0 | 647.4 | 1.41× faster |
| integer remainder | 1,024 elements, int64 | 1,540.3 | 1,093.3 | 1.41× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,055.0 | 2,168.0 | 1.41× faster |
| unique | 1,024 elements | 7,282.5 | 5,158.6 | 1.41× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 12,596.2 | 8,905.1 | 1.41× faster |
| Output reuse: isfinite | 512 × 3, float64 | 465.4 | 328.8 | 1.42× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 12,774.8 | 9,014.3 | 1.42× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,541.6 | 5,321.1 | 1.42× faster |
| Output reuse: sign | 512 × 3, float64 | 1,006.6 | 708.2 | 1.42× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,646.0 | 2,562.0 | 1.42× faster |
| empty | 3 elements | 122.3 | 85.9 | 1.42× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 985.0 | 690.0 | 1.43× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 992.0 | 694.5 | 1.43× faster |
| Output reuse: trunc | 512 × 3, float64 | 505.8 | 354.1 | 1.43× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,488.5 | 1,042.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 986.0 | 690.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 986.0 | 690.0 | 1.43× faster |
| fromiter | 1,024 elements | 13,343.3 | 9,337.6 | 1.43× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 992.0 | 694.0 | 1.43× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,251.0 | 2,267.0 | 1.43× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,252.0 | 2,266.5 | 1.43× faster |
| zeros | 3 elements | 127.6 | 88.8 | 1.44× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 465.3 | 323.8 | 1.44× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,141.0 | 794.0 | 1.44× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,282.0 | 1,588.0 | 1.44× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,282.0 | 1,587.0 | 1.44× faster |
| Output reuse: expm1 | 8 × 3, float64 | 364.2 | 252.9 | 1.44× faster |
| Array method: reshape | 3 elements | 163.6 | 113.6 | 1.44× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,548.0 | 2,463.0 | 1.44× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,058.0 | 3,510.2 | 1.44× faster |
| arange | 1,024 elements | 572.8 | 397.4 | 1.44× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,289.0 | 893.0 | 1.44× faster |
| Arguments: fromiter count | 8 Python integers | 525.8 | 364.2 | 1.44× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,290.0 | 893.0 | 1.44× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,290.0 | 893.0 | 1.44× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,290.0 | 893.0 | 1.44× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,290.0 | 893.0 | 1.44× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,124.0 | 3,547.0 | 1.44× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,286.0 | 890.0 | 1.44× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,286.0 | 890.0 | 1.44× faster |
| Arguments: transpose axes | 8 × 3, float64 | 455.0 | 313.6 | 1.45× faster |
| sqrt out | 512 elements | 445.1 | 306.6 | 1.45× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,636.8 | 1,815.9 | 1.45× faster |
| flip | 1,024 elements | 358.2 | 246.4 | 1.45× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,588.0 | 1,092.0 | 1.45× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,175.5 | 2,183.0 | 1.45× faster |
| Output reuse: isinf | 512 × 3, float64 | 485.6 | 333.8 | 1.45× faster |
| isinf | 1,024 elements | 349.6 | 240.3 | 1.45× faster |
| sign | 1,024 elements | 684.1 | 469.9 | 1.46× faster |
| concatenate | 3 elements | 384.6 | 264.1 | 1.46× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,624.6 | 1,113.2 | 1.46× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,744.5 | 2,562.0 | 1.46× faster |
| divmod | 1,024 elements | 4,955.6 | 3,387.0 | 1.46× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 1,091.0 | 744.0 | 1.47× faster |
| nvarray | 1,024 elements | 194.3 | 132.5 | 1.47× faster |
| Output reuse: signbit | 512 × 3, float64 | 445.1 | 303.5 | 1.47× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,632.0 | 3,153.5 | 1.47× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,480.0 | 1,687.0 | 1.47× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,621.0 | 1,780.5 | 1.47× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 834.5 | 566.5 | 1.47× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,385.0 | 940.0 | 1.47× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,389.0 | 942.5 | 1.47× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,759.0 | 1,872.0 | 1.47× faster |
| Output reuse: abs | 8 × 3, float64 | 283.3 | 192.2 | 1.47× faster |
| Output reuse: ceil | 8 × 3, float64 | 283.3 | 192.2 | 1.47× faster |
| Output reuse: sign | 8 × 3, float64 | 283.3 | 192.2 | 1.47× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,350.0 | 2,266.5 | 1.48× faster |
| flip | 3 elements | 364.3 | 246.4 | 1.48× faster |
| random.seed | seed value | 1,481.5 | 1,001.2 | 1.48× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,968.5 | 2,679.0 | 1.48× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,969.0 | 2,679.0 | 1.48× faster |
| Arguments: transpose axes | 512 × 3, float64 | 465.2 | 313.6 | 1.48× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,721.2 | 2,498.7 | 1.49× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,972.9 | 1,992.8 | 1.49× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,556.0 | 3,721.0 | 1.49× faster |
| Array method: copy | 3 elements | 149.3 | 99.7 | 1.50× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,187.0 | 792.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,190.0 | 794.0 | 1.50× faster |
| sqrt | 1,024 elements | 549.2 | 366.3 | 1.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,190.5 | 794.0 | 1.50× faster |
| Arguments: take wrap | 8 × 3, float64 | 728.1 | 485.6 | 1.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,483.0 | 989.0 | 1.50× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,483.0 | 989.0 | 1.50× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,786.0 | 1,191.0 | 1.50× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,506.5 | 3,672.0 | 1.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,187.0 | 791.5 | 1.50× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,187.0 | 791.5 | 1.50× faster |
| Output reuse: add | 512 × 3, float64 | 698.0 | 465.4 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,182.0 | 788.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,182.0 | 788.0 | 1.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,483.5 | 989.0 | 1.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,191.0 | 794.0 | 1.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,191.0 | 794.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,488.0 | 992.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,488.0 | 992.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,191.0 | 794.0 | 1.50× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,083.5 | 1,389.0 | 1.50× faster |
| Output reuse: signbit | 8 × 3, float64 | 288.3 | 192.2 | 1.50× faster |
| Output reuse: hypot | 512 × 3, float64 | 5,098.5 | 3,399.0 | 1.50× faster |
| Output reuse: multiply | 512 × 3, float64 | 698.0 | 465.3 | 1.50× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,548.0 | 2,365.0 | 1.50× faster |
| in-place bitwise or | 1,024 elements | 1,213.0 | 808.5 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,084.0 | 1,389.0 | 1.50× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,483.9 | 989.0 | 1.50× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,400.0 | 2,266.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,484.0 | 989.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,484.0 | 989.0 | 1.50× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,187.0 | 791.0 | 1.50× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 893.0 | 595.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,183.0 | 788.0 | 1.50× faster |
| squeeze | 1 × 3 | 243.9 | 162.4 | 1.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,191.0 | 793.0 | 1.50× faster |
| integer floor divide | 1,024 elements, int64 | 1,150.1 | 765.6 | 1.50× faster |
| mod | 1,024 elements | 4,261.0 | 2,834.4 | 1.50× faster |
| array | 3 elements | 214.7 | 142.4 | 1.51× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 839.7 | 556.4 | 1.51× faster |
| Output reuse: floor | 512 × 3, float64 | 505.8 | 333.9 | 1.51× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,335.5 | 2,858.0 | 1.52× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,844.1 | 3,849.8 | 1.52× faster |
| Arguments: bincount weights | 8 elements | 384.2 | 252.9 | 1.52× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,233.0 | 4,759.6 | 1.52× faster |
| Output reuse: cos | 8 × 3, float64 | 354.1 | 232.6 | 1.52× faster |
| Output reuse: square | 8 × 3, float64 | 293.4 | 192.2 | 1.53× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,849.2 | 3,829.9 | 1.53× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,572.0 | 1,681.5 | 1.53× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,286.0 | 840.5 | 1.53× faster |
| float64 | scalar 3 | 127.0 | 83.0 | 1.53× faster |
| float64 | scalar 1,024 | 127.0 | 83.0 | 1.53× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,282.0 | 1,489.0 | 1.53× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,282.0 | 1,489.0 | 1.53× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,325.7 | 1,517.4 | 1.53× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,282.0 | 1,488.0 | 1.53× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,941.0 | 2,562.0 | 1.54× faster |
| Output reuse: ceil | 512 × 3, float64 | 505.8 | 328.8 | 1.54× faster |
| Output reuse: log | 8 × 3, float64 | 404.6 | 263.0 | 1.54× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,977.0 | 1,935.0 | 1.54× faster |
| operator.divmod | 1,024 elements | 1,877.7 | 1,219.3 | 1.54× faster |
| greater | 1,024 elements | 401.7 | 260.6 | 1.54× faster |
| Output reuse: log1p | 8 × 3, float64 | 374.3 | 242.8 | 1.54× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,670.0 | 1,731.0 | 1.54× faster |
| pow | 3 elements | 253.7 | 164.2 | 1.55× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,350.0 | 2,168.0 | 1.55× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,363.0 | 2,176.0 | 1.55× faster |
| remainder | 3 elements | 243.9 | 157.8 | 1.55× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,687.0 | 1,091.0 | 1.55× faster |
| integer less | 1,024 elements, int64 | 394.0 | 254.8 | 1.55× faster |
| isnan | 1,024 elements | 359.3 | 232.3 | 1.55× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,381.0 | 1,538.0 | 1.55× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 4,763.0 | 3,076.0 | 1.55× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,741.5 | 1,770.3 | 1.55× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,087.9 | 702.2 | 1.55× faster |
| integer greater equal | 1,024 elements, int64 | 381.5 | 246.2 | 1.55× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,890.0 | 6,379.5 | 1.55× faster |
| iterable | 1,024 elements | 113.8 | 73.4 | 1.55× faster |
| arctan | 1,024 elements | 3,439.2 | 2,217.3 | 1.55× faster |
| integer less equal | 1,024 elements, int64 | 388.8 | 250.6 | 1.55× faster |
| Array method: flatten | 3 elements | 169.6 | 109.3 | 1.55× faster |
| operator.floordiv | 1,024 elements | 1,178.3 | 758.3 | 1.55× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,384.5 | 891.0 | 1.55× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,384.0 | 890.0 | 1.56× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,389.0 | 893.0 | 1.56× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,389.0 | 893.0 | 1.56× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,389.0 | 893.0 | 1.56× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,778.0 | 1,786.0 | 1.56× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,389.0 | 893.0 | 1.56× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,389.0 | 893.0 | 1.56× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,389.0 | 893.0 | 1.56× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,389.0 | 893.0 | 1.56× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,389.0 | 893.0 | 1.56× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,384.5 | 890.0 | 1.56× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,385.0 | 890.1 | 1.56× faster |
| in-place bitwise and | 1,024 elements | 1,416.0 | 910.0 | 1.56× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,385.0 | 890.0 | 1.56× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,385.0 | 890.0 | 1.56× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,385.0 | 890.0 | 1.56× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,385.0 | 890.0 | 1.56× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,396.0 | 6,033.0 | 1.56× faster |
| integer equal | 1,024 elements, int64 | 391.4 | 251.1 | 1.56× faster |
| Arguments: empty like shape | 512 × 3, float64 | 394.5 | 252.9 | 1.56× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,473.0 | 1,583.0 | 1.56× faster |
| Output reuse: rint | 512 × 3, float64 | 505.8 | 323.7 | 1.56× faster |
| concatenate | 1,024 elements | 686.1 | 438.7 | 1.56× faster |
| pow | 1,024 elements | 6,745.6 | 4,310.4 | 1.56× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 1,091.0 | 695.0 | 1.57× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 1,091.0 | 695.0 | 1.57× faster |
| radians | 3 elements | 207.8 | 132.3 | 1.57× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,152.1 | 4,552.2 | 1.57× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,275.0 | 2,084.0 | 1.57× faster |
| Output reuse: trunc | 8 × 3, float64 | 333.8 | 212.4 | 1.57× faster |
| floor divide | 1,024 elements | 4,530.2 | 2,881.8 | 1.57× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,092.0 | 694.5 | 1.57× faster |
| remainder | 1,024 elements | 4,519.6 | 2,873.6 | 1.57× faster |
| less | 1,024 elements | 393.8 | 250.3 | 1.57× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,786.0 | 9,396.0 | 1.57× faster |
| mod | 3 elements | 256.2 | 162.6 | 1.58× faster |
| less equal | 1,024 elements | 397.4 | 252.1 | 1.58× faster |
| greater equal | 1,024 elements | 394.2 | 249.7 | 1.58× faster |
| sin out | 8 elements | 296.7 | 187.9 | 1.58× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,956.0 | 1,872.0 | 1.58× faster |
| Output reuse: fabs | 8 × 3, float64 | 303.5 | 192.2 | 1.58× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,957.0 | 1,872.0 | 1.58× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,745.0 | 2,365.0 | 1.58× faster |
| in-place floor divide | 1,024 elements | 1,921.0 | 1,213.0 | 1.58× faster |
| Array protocol: unpickle | 3 int64 elements | 2,338.9 | 1,475.7 | 1.58× faster |
| Array method: copy | 1,024 elements | 309.6 | 195.3 | 1.59× faster |
| count nonzero | 1,024 elements | 495.9 | 312.7 | 1.59× faster |
| Output reuse: left shift | 8 × 3, int64 | 465.3 | 293.4 | 1.59× faster |
| empty like | 3 elements | 180.6 | 113.8 | 1.59× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,670.0 | 1,681.5 | 1.59× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,670.0 | 1,681.5 | 1.59× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,346.5 | 5,884.5 | 1.59× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,670.0 | 1,681.0 | 1.59× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,670.0 | 1,681.0 | 1.59× faster |
| integer greater | 1,024 elements, int64 | 395.7 | 249.1 | 1.59× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 9,742.0 | 6,132.0 | 1.59× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,671.0 | 1,681.0 | 1.59× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,671.0 | 1,681.0 | 1.59× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,673.8 | 4,198.2 | 1.59× faster |
| integer mod | 1,024 elements, int64 | 1,681.3 | 1,057.5 | 1.59× faster |
| var | 3 elements | 4,730.0 | 2,974.7 | 1.59× faster |
| degrees | 3 elements | 212.3 | 133.5 | 1.59× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 353.9 | 222.5 | 1.59× faster |
| rad2deg | 3 elements | 214.5 | 134.7 | 1.59× faster |
| where(condition): 2d | 8 × 2 | 426.7 | 267.9 | 1.59× faster |
| multiply | 3 elements | 237.6 | 149.1 | 1.59× faster |
| integer operator.equal | 1,024 elements, int64 | 396.8 | 249.0 | 1.59× faster |
| var | 1,024 elements | 5,499.1 | 3,448.8 | 1.59× faster |
| add | 3 elements | 238.0 | 149.1 | 1.60× faster |
| integer divmod | 1,024 elements, int64 | 1,874.4 | 1,173.9 | 1.60× faster |
| random.rand | 1,024 elements | 3,839.7 | 2,401.7 | 1.60× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 1,187.0 | 742.0 | 1.60× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,587.0 | 992.0 | 1.60× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,587.5 | 992.0 | 1.60× faster |
| deg2rad | 3 elements | 214.5 | 134.0 | 1.60× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,346.5 | 5,835.0 | 1.60× faster |
| subtract | 3 elements | 240.0 | 149.8 | 1.60× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,363.0 | 7,715.0 | 1.60× faster |
| Array method: astype | 1,024 elements | 455.2 | 284.0 | 1.60× faster |
| vecdot | 1,024 elements | 771.6 | 480.7 | 1.61× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,026.0 | 1,885.0 | 1.61× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,223.0 | 3,252.0 | 1.61× faster |
| Output reuse: vecdot | 8 × 3, float64 | 536.2 | 333.8 | 1.61× faster |
| equal | 1,024 elements | 395.1 | 245.9 | 1.61× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,671.0 | 2,282.0 | 1.61× faster |
| Output reuse: divide | 512 × 3, float64 | 748.6 | 465.3 | 1.61× faster |
| integer operator.greater | 1,024 elements, int64 | 396.8 | 246.6 | 1.61× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,434.5 | 891.0 | 1.61× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 9,396.0 | 5,835.0 | 1.61× faster |
| Output reuse: maximum | 512 × 3, float64 | 880.1 | 546.2 | 1.61× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,439.0 | 893.0 | 1.61× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,439.0 | 893.0 | 1.61× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,069.0 | 1,281.0 | 1.62× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 1,042.0 | 645.0 | 1.62× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,720.0 | 1,681.5 | 1.62× faster |
| Arguments: take clip | 8 × 3, float64 | 819.1 | 505.9 | 1.62× faster |
| integer operator.less | 1,024 elements, int64 | 415.0 | 256.3 | 1.62× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 369.1 | 227.7 | 1.62× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,285.5 | 792.0 | 1.62× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,285.0 | 791.5 | 1.62× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,285.5 | 791.5 | 1.62× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,285.5 | 791.5 | 1.62× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,290.0 | 794.0 | 1.62× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,290.0 | 794.0 | 1.62× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,580.0 | 1,588.0 | 1.62× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,290.0 | 794.0 | 1.62× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,562.5 | 1,577.0 | 1.62× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,843.0 | 2,365.0 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,843.0 | 2,365.0 | 1.62× faster |
| power | 3 elements | 258.7 | 159.2 | 1.62× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 8,357.5 | 5,143.0 | 1.63× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,357.5 | 5,143.0 | 1.63× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,281.0 | 788.0 | 1.63× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,572.0 | 1,582.0 | 1.63× faster |
| unique with inverse indices | 512 elements, float64, reversed | 10,593.5 | 6,504.0 | 1.63× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,066.0 | 1,879.0 | 1.63× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,055.0 | 1,872.0 | 1.63× faster |
| interp.periodic | 1,024 elements | 22,656.3 | 13,852.0 | 1.64× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 10,682.0 | 6,528.0 | 1.64× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 10,682.0 | 6,528.0 | 1.64× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,358.0 | 3,274.0 | 1.64× faster |
| Output reuse: round | 512 × 3, float64 | 895.2 | 546.3 | 1.64× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,769.0 | 1,682.0 | 1.65× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,778.0 | 1,687.0 | 1.65× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,770.0 | 1,682.0 | 1.65× faster |
| Output reuse: sqrt | 8 × 3, float64 | 283.3 | 172.0 | 1.65× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,759.0 | 1,675.0 | 1.65× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,769.0 | 1,681.0 | 1.65× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,769.0 | 1,681.0 | 1.65× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,632.0 | 989.5 | 1.65× faster |
| arcsinh | 3 elements | 228.7 | 138.6 | 1.65× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,770.0 | 2,282.5 | 1.65× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,611.5 | 1,577.0 | 1.66× faster |
| bincount | 3 elements | 244.4 | 147.2 | 1.66× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 992.0 | 596.0 | 1.66× faster |
| integer operator.greater equal | 1,024 elements, int64 | 417.0 | 250.4 | 1.67× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,967.0 | 1,781.0 | 1.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,488.0 | 893.0 | 1.67× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,473.0 | 2,084.0 | 1.67× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,396.0 | 5,638.0 | 1.67× faster |
| Output reuse: square | 512 × 3, float64 | 505.8 | 303.5 | 1.67× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,473.0 | 2,083.5 | 1.67× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,594.0 | 5,736.0 | 1.67× faster |
| square | 3 elements | 230.2 | 137.6 | 1.67× faster |
| Output reuse: minimum | 512 × 3, float64 | 778.9 | 465.4 | 1.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,069.0 | 1,232.0 | 1.68× faster |
| Array method: flatten | 1,024 elements | 330.1 | 196.4 | 1.68× faster |
| logical xor | 1,024 elements | 855.6 | 508.6 | 1.68× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,175.0 | 1,886.0 | 1.68× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,160.5 | 4,846.0 | 1.68× faster |
| integer subtract | 1,024 elements, int64 | 462.8 | 274.8 | 1.68× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,175.0 | 1,885.0 | 1.68× faster |
| sqrt out | 8 elements | 316.5 | 187.9 | 1.68× faster |
| fmax | 1,024 elements | 457.9 | 271.7 | 1.69× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,371.7 | 3,186.6 | 1.69× faster |
| not equal | 1,024 elements | 428.2 | 254.0 | 1.69× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,339.5 | 794.0 | 1.69× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,679.0 | 1,588.0 | 1.69× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,679.0 | 1,588.0 | 1.69× faster |
| take | 1,024 elements | 1,336.3 | 789.9 | 1.69× faster |
| Output reuse: isfinite | 8 × 3, float64 | 333.9 | 197.3 | 1.69× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 616.8 | 364.2 | 1.69× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,843.0 | 2,267.0 | 1.70× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,843.0 | 2,266.0 | 1.70× faster |
| Output reuse: positive | 8 × 3, float64 | 283.3 | 166.9 | 1.70× faster |
| where(condition): 1d | 8 elements | 337.4 | 198.5 | 1.70× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,088.0 | 5,934.5 | 1.70× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 483.9 | 284.5 | 1.70× faster |
| fmin | 1,024 elements | 463.5 | 272.2 | 1.70× faster |
| floor divide | 3 elements | 244.7 | 143.5 | 1.71× faster |
| bitwise or | 1,024 elements | 477.2 | 279.8 | 1.71× faster |
| left shift | 1,024 elements | 504.5 | 295.5 | 1.71× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 475.5 | 278.2 | 1.71× faster |
| bitwise and | 1,024 elements | 475.4 | 278.1 | 1.71× faster |
| integer operator.not equal | 1,024 elements, int64 | 447.2 | 261.6 | 1.71× faster |
| Output reuse: concatenate | 8 × 3, float64 | 536.1 | 313.6 | 1.71× faster |
| integer multiply | 1,024 elements, int64 | 601.3 | 351.5 | 1.71× faster |
| bitwise xor | 1,024 elements | 480.3 | 280.7 | 1.71× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,182.0 | 690.1 | 1.71× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,187.0 | 693.0 | 1.71× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,190.5 | 695.0 | 1.71× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,182.0 | 690.0 | 1.71× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,547.0 | 2,070.0 | 1.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,191.0 | 695.0 | 1.71× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,182.5 | 690.0 | 1.71× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,763.0 | 2,779.0 | 1.71× faster |
| isfinite | 1,024 elements | 351.2 | 204.9 | 1.71× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,381.0 | 1,389.0 | 1.71× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,183.0 | 690.0 | 1.71× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,371.5 | 4,299.4 | 1.71× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,381.5 | 1,389.0 | 1.71× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,191.0 | 694.5 | 1.71× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,191.0 | 694.0 | 1.72× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 480.5 | 279.9 | 1.72× faster |
| power | 1,024 elements | 6,633.8 | 3,863.0 | 1.72× faster |
| around.decimals | 1,024 elements | 2,117.6 | 1,231.6 | 1.72× faster |
| Array method: all | 1,024 elements | 733.8 | 426.7 | 1.72× faster |
| log2 | 1,024 elements | 3,595.1 | 2,088.7 | 1.72× faster |
| fabs | 3 elements | 237.8 | 138.1 | 1.72× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,076.0 | 1,786.0 | 1.72× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 17,901.5 | 10,385.0 | 1.72× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,890.5 | 5,736.0 | 1.72× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 829.5 | 480.5 | 1.73× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 455.0 | 263.1 | 1.73× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,434.0 | 2,562.0 | 1.73× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,434.0 | 2,562.0 | 1.73× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,314.5 | 758.7 | 1.73× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,290.0 | 744.5 | 1.73× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,572.0 | 1,484.0 | 1.73× faster |
| operator.xor | 1,024 elements | 481.9 | 278.0 | 1.73× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,572.0 | 1,483.0 | 1.73× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,731.5 | 6,182.0 | 1.74× faster |
| Output reuse: negative | 8 × 3, float64 | 333.9 | 192.3 | 1.74× faster |
| prod | 1,024 elements | 1,945.5 | 1,120.3 | 1.74× faster |
| Output reuse: isinf | 8 × 3, float64 | 333.9 | 192.2 | 1.74× faster |
| right shift | 1,024 elements | 544.3 | 312.1 | 1.74× faster |
| 3D vector subtraction | pre-existing rows | 252.6 | 144.7 | 1.75× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,384.0 | 792.0 | 1.75× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,385.0 | 792.0 | 1.75× faster |
| in-place left shift | 1,024 elements | 1,415.0 | 809.0 | 1.75× faster |
| in-place right shift | 1,024 elements | 1,415.0 | 809.0 | 1.75× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,769.0 | 1,583.0 | 1.75× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,389.0 | 794.0 | 1.75× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,389.0 | 794.0 | 1.75× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,389.0 | 794.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,389.0 | 794.0 | 1.75× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,389.0 | 794.0 | 1.75× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,389.0 | 794.0 | 1.75× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,389.0 | 794.0 | 1.75× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,389.0 | 794.0 | 1.75× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,389.0 | 794.0 | 1.75× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,389.0 | 794.0 | 1.75× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,389.0 | 794.0 | 1.75× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,385.0 | 791.5 | 1.75× faster |
| Output reuse: isnan | 8 × 3, float64 | 283.3 | 161.9 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,778.0 | 1,587.5 | 1.75× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,389.5 | 794.0 | 1.75× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,389.5 | 794.0 | 1.75× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,139.0 | 2,365.0 | 1.75× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,384.5 | 791.0 | 1.75× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,389.0 | 793.5 | 1.75× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,389.0 | 793.5 | 1.75× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,759.0 | 1,576.0 | 1.75× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,385.0 | 791.0 | 1.75× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,385.0 | 791.0 | 1.75× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,385.0 | 791.0 | 1.75× faster |
| log | 1,024 elements | 3,629.0 | 2,072.5 | 1.75× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,617.7 | 8,892.1 | 1.76× faster |
| round.decimals | 1,024 elements | 2,141.4 | 1,218.9 | 1.76× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 657.6 | 374.3 | 1.76× faster |
| 2D vector subtraction | pre-existing rows | 251.9 | 143.2 | 1.76× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,396.0 | 5,341.0 | 1.76× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,671.0 | 2,084.0 | 1.76× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,313.0 | 1,879.0 | 1.76× faster |
| log1p | 1,024 elements | 4,856.0 | 2,754.1 | 1.76× faster |
| 3D vector component-wise multiplication | pre-existing rows | 252.7 | 143.3 | 1.76× faster |
| ndim | 1,024 elements | 163.4 | 92.6 | 1.76× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,976.0 | 1,686.5 | 1.76× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,967.0 | 1,681.0 | 1.77× faster |
| iterable | 3 elements | 114.4 | 64.8 | 1.77× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,484.0 | 840.5 | 1.77× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 930.3 | 526.0 | 1.77× faster |
| 2D vector component-wise multiplication | pre-existing rows | 251.5 | 142.0 | 1.77× faster |
| Output reuse: exp | 8 × 3, float64 | 394.5 | 222.6 | 1.77× faster |
| operator.left shift | 1,024 elements | 525.0 | 296.1 | 1.77× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,396.0 | 5,291.5 | 1.78× faster |
| trunc | 1,024 elements | 405.3 | 228.2 | 1.78× faster |
| Arguments: tobytes order | 8 × 3, float64 | 323.6 | 182.1 | 1.78× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,587.0 | 893.0 | 1.78× faster |
| Output reuse: equal | 512 × 3, float64 | 647.4 | 364.2 | 1.78× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,577.0 | 887.0 | 1.78× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,588.0 | 893.0 | 1.78× faster |
| integer maximum | 1,024 elements, int64 | 427.5 | 240.4 | 1.78× faster |
| integer operator.subtract | 1,024 elements, int64 | 486.7 | 273.6 | 1.78× faster |
| operator.right shift | 1,024 elements | 553.1 | 310.5 | 1.78× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 217.9 | 122.2 | 1.78× faster |
| integer minimum | 1,024 elements, int64 | 426.5 | 239.1 | 1.78× faster |
| Arguments: astype dtype | 8 × 3, float64 | 252.8 | 141.7 | 1.78× faster |
| Output reuse: abs | 512 × 3, float64 | 505.8 | 283.3 | 1.79× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,480.0 | 1,389.0 | 1.79× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,473.0 | 1,385.0 | 1.79× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,473.0 | 1,385.0 | 1.79× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,480.5 | 1,389.0 | 1.79× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 10,434.5 | 5,836.0 | 1.79× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,374.0 | 1,885.0 | 1.79× faster |
| Output reuse: floor divide | 8 × 3, float64 | 561.5 | 313.6 | 1.79× faster |
| signbit | 1,024 elements | 343.1 | 191.3 | 1.79× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,572.0 | 1,434.0 | 1.79× faster |
| copysign | 3 elements | 266.2 | 148.3 | 1.80× faster |
| integer operator.multiply | 1,024 elements, int64 | 625.4 | 348.4 | 1.80× faster |
| Output reuse: tan | 8 × 3, float64 | 364.2 | 202.4 | 1.80× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,786.0 | 992.5 | 1.80× faster |
| fmin | 3 elements | 273.2 | 151.8 | 1.80× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,679.0 | 1,488.5 | 1.80× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,671.0 | 1,484.0 | 1.80× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,679.0 | 1,488.0 | 1.80× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,661.0 | 1,478.0 | 1.80× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,548.0 | 1,970.5 | 1.80× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,670.5 | 1,483.0 | 1.80× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,671.0 | 1,483.0 | 1.80× faster |
| Output reuse: sinh | 8 × 3, float64 | 419.9 | 232.6 | 1.81× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,778.0 | 1,538.0 | 1.81× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 384.4 | 212.5 | 1.81× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,495.0 | 5,242.0 | 1.81× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,439.0 | 794.0 | 1.81× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,439.0 | 794.0 | 1.81× faster |
| indices | 32 × 32 | 2,337.2 | 1,288.3 | 1.81× faster |
| frombuffer.writable | 1,024 elements | 192.3 | 105.8 | 1.82× faster |
| fmin.different | 1,024 elements | 433.6 | 238.3 | 1.82× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,522.0 | 1,385.0 | 1.82× faster |
| integer operator.less equal | 1,024 elements, int64 | 418.5 | 229.8 | 1.82× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 10,088.5 | 5,539.0 | 1.82× faster |
| atleast 2d | 3 elements | 392.6 | 215.5 | 1.82× faster |
| floor | 1,024 elements | 368.4 | 202.2 | 1.82× faster |
| arcsinh | 1,024 elements | 6,500.5 | 3,566.7 | 1.82× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,066.0 | 1,682.0 | 1.82× faster |
| ceil | 1,024 elements | 368.9 | 202.3 | 1.82× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,066.0 | 1,681.0 | 1.82× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,066.0 | 1,681.0 | 1.82× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 3,066.0 | 1,681.0 | 1.82× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,275.0 | 6,181.5 | 1.82× faster |
| Output reuse: right shift | 8 × 3, int64 | 536.1 | 293.4 | 1.83× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,571.0 | 6,330.0 | 1.83× faster |
| Output reuse: arccos | 8 × 3, float64 | 435.0 | 237.7 | 1.83× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,091.0 | 596.0 | 1.83× faster |
| in-place bitwise or | 3 elements | 1,112.0 | 607.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,092.0 | 596.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,092.0 | 596.0 | 1.83× faster |
| fmax | 3 elements | 272.7 | 148.8 | 1.83× faster |
| logical xor | 3 elements | 238.3 | 130.0 | 1.83× faster |
| Output reuse: remainder | 8 × 3, float64 | 556.4 | 303.5 | 1.83× faster |
| frombuffer.writable | 3 elements | 189.2 | 103.2 | 1.83× faster |
| Output reuse: less equal | 512 × 3, float64 | 667.7 | 364.2 | 1.83× faster |
| in-place left shift | 3 elements | 1,112.0 | 606.5 | 1.83× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,091.0 | 595.0 | 1.83× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,794.0 | 2,069.0 | 1.83× faster |
| Output reuse: exp | 512 × 3, float64 | 4,693.9 | 2,559.3 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,092.0 | 595.1 | 1.83× faster |
| trunc | 3 elements | 248.9 | 135.6 | 1.84× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,989.5 | 5,440.0 | 1.84× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,533.5 | 5,736.0 | 1.84× faster |
| arctan2 | 3 elements | 254.1 | 138.3 | 1.84× faster |
| square | 1,024 elements | 410.9 | 223.6 | 1.84× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,616.0 | 3,055.0 | 1.84× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,275.0 | 6,132.0 | 1.84× faster |
| bincount | 1,024 elements | 1,232.6 | 669.9 | 1.84× faster |
| Output reuse: divide | 8 × 3, float64 | 409.7 | 222.6 | 1.84× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,462.0 | 1,879.0 | 1.84× faster |
| divide | 3 elements | 232.4 | 126.1 | 1.84× faster |
| 3D vector addition | pre-existing rows | 252.3 | 136.8 | 1.84× faster |
| Output reuse: take | 8 × 3, float64 | 1,148.2 | 622.1 | 1.85× faster |
| true divide | 3 elements | 233.8 | 126.5 | 1.85× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,693.0 | 5,242.0 | 1.85× faster |
| array split | 1,024 elements | 4,458.8 | 2,411.1 | 1.85× faster |
| arcsin | 1,024 elements | 4,063.1 | 2,195.5 | 1.85× faster |
| rint | 3 elements | 228.7 | 123.5 | 1.85× faster |
| sum method: out | 8 × 4 × 3, float64 | 880.3 | 474.8 | 1.85× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,302.4 | 3,399.0 | 1.85× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,544.5 | 5,143.0 | 1.86× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,281.0 | 690.0 | 1.86× faster |
| Output reuse: negative | 512 × 3, float64 | 526.0 | 283.3 | 1.86× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,572.0 | 1,385.0 | 1.86× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,290.0 | 694.5 | 1.86× faster |
| arange | 3 elements | 262.4 | 141.2 | 1.86× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,942.0 | 2,119.0 | 1.86× faster |
| Output reuse: log2 | 8 × 3, float64 | 414.7 | 222.6 | 1.86× faster |
| unique: return counts | 512 elements | 6,121.9 | 3,284.2 | 1.86× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,498.2 | 803.7 | 1.86× faster |
| Output reuse: fmax | 8 × 3, float64 | 414.8 | 222.5 | 1.86× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,264.5 | 677.7 | 1.87× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,518.0 | 2,956.0 | 1.87× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,778.0 | 1,488.0 | 1.87× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,334.6 | 714.4 | 1.87× faster |
| rint | 1,024 elements | 395.2 | 211.5 | 1.87× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,483.0 | 791.5 | 1.87× faster |
| fromiter | 3 elements | 449.5 | 239.9 | 1.87× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,483.0 | 791.0 | 1.87× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,967.0 | 1,582.5 | 1.87× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 10,347.0 | 5,518.5 | 1.87× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 27,930.6 | 14,895.0 | 1.88× faster |
| logical or | 3 elements | 238.8 | 127.3 | 1.88× faster |
| integer divmod | 3 elements, int64 | 532.7 | 283.5 | 1.88× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,587.0 | 843.5 | 1.88× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,165.0 | 1,682.0 | 1.88× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,165.0 | 1,682.0 | 1.88× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 894.9 | 475.5 | 1.88× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,165.0 | 1,681.5 | 1.88× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,165.0 | 1,681.0 | 1.88× faster |
| integer power | 1,024 elements, int64 | 1,337.5 | 710.1 | 1.88× faster |
| split | 1,024 elements | 4,814.0 | 2,554.2 | 1.88× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 11,374.0 | 6,033.0 | 1.89× faster |
| isinf | 3 elements | 224.2 | 118.9 | 1.89× faster |
| integer pow | 1,024 elements, int64 | 1,341.0 | 710.6 | 1.89× faster |
| integer not equal | 1,024 elements, int64 | 442.8 | 234.6 | 1.89× faster |
| tan | 3 elements | 191.6 | 101.5 | 1.89× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 10,830.5 | 5,736.0 | 1.89× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,675.0 | 887.0 | 1.89× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,675.0 | 887.0 | 1.89× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,686.5 | 893.0 | 1.89× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,407.0 | 4,450.0 | 1.89× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,363.0 | 1,780.0 | 1.89× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,363.0 | 1,780.0 | 1.89× faster |
| ndim | 3 elements | 165.5 | 87.5 | 1.89× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,621.0 | 1,385.0 | 1.89× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 899.9 | 475.5 | 1.89× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,802.5 | 4,649.0 | 1.89× faster |
| Output reuse: fmax | 512 × 3, float64 | 900.3 | 475.4 | 1.89× faster |
| Output reuse: fmin | 512 × 3, float64 | 900.3 | 475.4 | 1.89× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,786.0 | 942.5 | 1.89× faster |
| Output reuse: sin | 8 × 3, float64 | 374.3 | 197.3 | 1.90× faster |
| integer remainder | 3 elements, int64 | 220.0 | 115.9 | 1.90× faster |
| Array method: max | 1,024 elements | 442.2 | 232.9 | 1.90× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,879.0 | 989.0 | 1.90× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,879.0 | 989.0 | 1.90× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,879.0 | 989.0 | 1.90× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 9,396.0 | 4,945.0 | 1.90× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,873.0 | 985.0 | 1.90× faster |
| Output reuse: logical not | 512 × 3, float64 | 981.3 | 515.9 | 1.90× faster |
| sinh | 3 elements | 257.0 | 135.1 | 1.90× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,016.5 | 1,582.5 | 1.91× faster |
| Output reuse: invert | 512 × 3, int64 | 617.1 | 323.7 | 1.91× faster |
| Array method: min | 1,024 elements | 442.3 | 232.0 | 1.91× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,280.5 | 8,011.0 | 1.91× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 424.7 | 222.6 | 1.91× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,077.0 | 1,088.0 | 1.91× faster |
| Output reuse: floor | 8 × 3, float64 | 328.8 | 172.0 | 1.91× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 11,918.0 | 6,231.0 | 1.91× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,275.0 | 5,885.0 | 1.92× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 11,572.0 | 6,033.0 | 1.92× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 28,311.4 | 14,756.5 | 1.92× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,597.0 | 1,872.0 | 1.92× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,560.5 | 6,527.0 | 1.92× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 536.1 | 278.2 | 1.93× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,339.5 | 695.0 | 1.93× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,660.0 | 1,380.0 | 1.93× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,661.0 | 1,380.0 | 1.93× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,679.0 | 1,389.0 | 1.93× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,088.0 | 563.7 | 1.93× faster |
| Output reuse: power | 8 × 3, float64 | 566.5 | 293.3 | 1.93× faster |
| operator.divmod | 3 elements | 576.6 | 298.4 | 1.93× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,406.7 | 1,244.3 | 1.93× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,967.0 | 1,533.0 | 1.94× faster |
| Array protocol: pickle | 3 int64 elements | 3,855.8 | 1,991.7 | 1.94× faster |
| exp | 1,024 elements | 3,231.8 | 1,669.3 | 1.94× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,435.3 | 3,839.1 | 1.94× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,076.0 | 1,587.0 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,252.0 | 1,675.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,252.0 | 1,675.0 | 1.94× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,264.0 | 1,681.0 | 1.94× faster |
| Output reuse: invert | 8 × 3, int64 | 333.9 | 171.9 | 1.94× faster |
| integer negative | 1,024 elements, int64 | 366.5 | 188.5 | 1.94× faster |
| hypot | 3 elements | 240.0 | 123.4 | 1.94× faster |
| random.uniform | 1,024 elements | 4,754.3 | 2,444.2 | 1.95× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,646.0 | 1,872.0 | 1.95× faster |
| 3D vector component-wise division | pre-existing rows | 247.8 | 126.9 | 1.95× faster |
| diagonal | 1 × 3 | 526.7 | 269.7 | 1.95× faster |
| Array method: astype | 3 elements | 227.0 | 116.2 | 1.95× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 434.8 | 222.5 | 1.95× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,237.0 | 2,168.0 | 1.95× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,063.2 | 544.0 | 1.95× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,266.5 | 2,183.0 | 1.95× faster |
| 2D vector addition | pre-existing rows | 251.5 | 128.6 | 1.96× faster |
| minimum | 3 elements | 240.4 | 122.7 | 1.96× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,828.5 | 2,464.0 | 1.96× faster |
| log10 | 3 elements | 248.9 | 127.0 | 1.96× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,710.0 | 1,379.0 | 1.97× faster |
| maximum | 3 elements | 240.7 | 122.4 | 1.97× faster |
| isnan | 3 elements | 215.0 | 109.3 | 1.97× faster |
| integer power | 3 elements, int64 | 235.5 | 119.7 | 1.97× faster |
| integer operator.power | 1,024 elements, int64 | 1,306.7 | 663.8 | 1.97× faster |
| integer add | 1,024 elements, int64 | 463.5 | 235.4 | 1.97× faster |
| logical and | 1,024 elements | 750.5 | 380.5 | 1.97× faster |
| Output reuse: log | 512 × 3, float64 | 5,371.7 | 2,721.2 | 1.97× faster |
| integer pow | 3 elements, int64 | 236.9 | 120.0 | 1.97× faster |
| log1p | 3 elements | 250.5 | 126.5 | 1.98× faster |
| ceil | 3 elements | 215.3 | 108.7 | 1.98× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,187.0 | 5,143.0 | 1.98× faster |
| integer floor divide | 3 elements, int64 | 237.2 | 119.2 | 1.99× faster |
| arcsin | 3 elements | 249.0 | 125.0 | 1.99× faster |
| arctan | 3 elements | 241.9 | 121.4 | 1.99× faster |
| logical and | 3 elements | 244.3 | 122.6 | 1.99× faster |
| integer less | 3 elements, int64 | 237.6 | 119.2 | 1.99× faster |
| array split | 3 elements | 3,800.0 | 1,906.1 | 1.99× faster |
| absolute | 1,024 elements | 365.5 | 183.3 | 1.99× faster |
| floor | 3 elements | 216.2 | 108.4 | 1.99× faster |
| expm1 | 3 elements | 247.4 | 124.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,190.0 | 596.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,191.0 | 596.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,389.0 | 695.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,769.0 | 1,385.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,769.0 | 1,385.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,165.0 | 1,583.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,165.0 | 1,583.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,587.5 | 794.0 | 2.00× faster |
| Output reuse: log10 | 8 × 3, float64 | 445.1 | 222.6 | 2.00× faster |
| Output reuse: greater equal | 512 × 3, float64 | 667.7 | 333.9 | 2.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,971.0 | 985.5 | 2.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,572.0 | 1,286.0 | 2.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,572.0 | 1,286.0 | 2.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,978.0 | 989.0 | 2.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,978.0 | 989.0 | 2.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,978.0 | 989.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,588.0 | 794.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,151.0 | 3,075.5 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,190.0 | 595.0 | 2.00× faster |
| Output reuse: not equal | 512 × 3, float64 | 728.4 | 364.2 | 2.00× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,944.7 | 972.3 | 2.00× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 7,095.0 | 3,547.0 | 2.00× faster |
| Output reuse: minimum | 8 × 3, float64 | 424.9 | 212.4 | 2.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,780.5 | 890.0 | 2.00× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,571.0 | 1,285.1 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,957.0 | 1,478.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,967.5 | 1,483.0 | 2.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,971.0 | 985.0 | 2.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,971.0 | 985.0 | 2.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,572.0 | 1,285.0 | 2.00× faster |
| bitwise or | 3 elements | 237.4 | 118.6 | 2.00× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 30,309.2 | 15,132.3 | 2.00× faster |
| left shift | 3 elements | 236.8 | 118.2 | 2.00× faster |
| logical or | 1,024 elements | 731.3 | 364.9 | 2.00× faster |
| log2 | 3 elements | 244.4 | 121.9 | 2.00× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,424.6 | 5,189.6 | 2.01× faster |
| negative | 1,024 elements | 371.7 | 184.7 | 2.01× faster |
| integer equal | 3 elements, int64 | 239.1 | 118.6 | 2.02× faster |
| abs | 1,024 elements | 367.8 | 182.3 | 2.02× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,370.5 | 2,661.0 | 2.02× faster |
| linalg.norm | 1,024 elements | 1,103.1 | 546.4 | 2.02× faster |
| integer operator.negative | 1,024 elements, int64 | 376.2 | 186.2 | 2.02× faster |
| right shift | 3 elements | 236.4 | 117.0 | 2.02× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 979.2 | 484.6 | 2.02× faster |
| atleast 2d | 1,024 elements | 387.1 | 191.3 | 2.02× faster |
| bitwise xor | 3 elements | 235.1 | 115.9 | 2.03× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,335.5 | 5,093.5 | 2.03× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,355.0 | 667.7 | 2.03× faster |
| integer greater | 3 elements, int64 | 241.7 | 118.9 | 2.03× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 596.5 | 293.4 | 2.03× faster |
| integer true divide | 1,024 elements, int64 | 1,183.7 | 581.4 | 2.04× faster |
| less equal | 3 elements | 243.3 | 119.5 | 2.04× faster |
| less | 3 elements | 243.1 | 119.4 | 2.04× faster |
| Output reuse: expm1 | 512 × 3, float64 | 5,685.2 | 2,792.1 | 2.04× faster |
| integer greater equal | 3 elements, int64 | 248.6 | 122.0 | 2.04× faster |
| bitwise and | 3 elements | 240.1 | 117.8 | 2.04× faster |
| expm1 | 1,024 elements | 3,707.9 | 1,816.0 | 2.04× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 337.1 | 165.0 | 2.04× faster |
| exp | 3 elements | 241.9 | 118.4 | 2.04× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 13,747.5 | 6,725.0 | 2.04× faster |
| integer divide | 1,024 elements, int64 | 1,191.1 | 582.5 | 2.04× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,901.0 | 4,352.0 | 2.05× faster |
| equal | 3 elements | 241.4 | 117.9 | 2.05× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 12,165.0 | 5,934.0 | 2.05× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,040.0 | 1,970.5 | 2.05× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,858.0 | 1,879.0 | 2.05× faster |
| Output reuse: take | 512 × 3, float64 | 2,099.0 | 1,021.7 | 2.05× faster |
| integer add | 3 elements, int64 | 238.2 | 115.9 | 2.06× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,646.0 | 1,774.0 | 2.06× faster |
| integer operator.add | 1,024 elements, int64 | 478.8 | 232.9 | 2.06× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,830.0 | 890.0 | 2.06× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,830.0 | 890.0 | 2.06× faster |
| normalize | 1,024 elements | 1,788.2 | 869.0 | 2.06× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,461.5 | 1,681.0 | 2.06× faster |
| isfinite | 3 elements | 245.9 | 119.4 | 2.06× faster |
| not equal | 3 elements | 242.8 | 117.8 | 2.06× faster |
| greater | 3 elements | 242.4 | 117.6 | 2.06× faster |
| Output reuse: rint | 8 × 3, float64 | 333.8 | 161.9 | 2.06× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,264.0 | 1,583.0 | 2.06× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,522.5 | 5,587.5 | 2.06× faster |
| diagonal | 32 × 32 | 532.8 | 258.1 | 2.06× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 30,556.4 | 14,801.0 | 2.06× faster |
| copy | 1,024 elements | 482.7 | 233.8 | 2.06× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,083.0 | 524.2 | 2.07× faster |
| log | 3 elements | 247.9 | 119.9 | 2.07× faster |
| signbit | 3 elements | 246.4 | 118.9 | 2.07× faster |
| sin | 3 elements | 218.0 | 105.1 | 2.07× faster |
| Output reuse: round | 8 × 3, float64 | 703.0 | 338.9 | 2.07× faster |
| 2D vector component-wise division | pre-existing rows | 246.9 | 118.9 | 2.08× faster |
| arccos | 3 elements | 217.0 | 104.4 | 2.08× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,571.0 | 1,236.0 | 2.08× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,472.5 | 1,187.0 | 2.08× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,473.0 | 1,187.0 | 2.08× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,473.0 | 1,187.0 | 2.08× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,890.0 | 4,747.0 | 2.08× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,522.5 | 1,686.0 | 2.09× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,459.8 | 2,132.8 | 2.09× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,939.5 | 4,747.0 | 2.09× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,115.0 | 1,484.0 | 2.10× faster |
| integer subtract | 3 elements, int64 | 237.2 | 113.0 | 2.10× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,083.0 | 992.0 | 2.10× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,139.0 | 1,971.0 | 2.10× faster |
| split | 3 elements | 4,281.2 | 2,038.6 | 2.10× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,104.0 | 1,478.0 | 2.10× faster |
| integer mod | 3 elements, int64 | 244.7 | 116.5 | 2.10× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,115.0 | 1,483.0 | 2.10× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,077.5 | 989.0 | 2.10× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,016.5 | 1,434.0 | 2.10× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,213.6 | 576.9 | 2.10× faster |
| cos | 3 elements | 218.1 | 103.6 | 2.11× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,971.0 | 936.0 | 2.11× faster |
| integer operator.bitwise and | 3 elements, int64 | 247.0 | 117.1 | 2.11× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,872.0 | 887.0 | 2.11× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,872.0 | 887.0 | 2.11× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,872.0 | 887.0 | 2.11× faster |
| greater equal | 3 elements | 247.4 | 117.1 | 2.11× faster |
| Output reuse: less | 512 × 3, float64 | 662.6 | 313.6 | 2.11× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,710.0 | 1,281.0 | 2.12× faster |
| integer multiply | 3 elements, int64 | 237.8 | 112.4 | 2.12× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,686.5 | 794.0 | 2.12× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,373.0 | 1,588.0 | 2.12× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,522.0 | 1,187.0 | 2.12× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,363.0 | 1,582.5 | 2.13× faster |
| integer positive | 3 elements, int64 | 214.1 | 100.7 | 2.13× faster |
| fmin.different | 3 elements | 245.4 | 115.4 | 2.13× faster |
| Output reuse: greater | 512 × 3, float64 | 667.7 | 313.6 | 2.13× faster |
| size | 1,024 elements | 200.9 | 94.1 | 2.13× faster |
| bitwise invert | 3 elements | 211.9 | 99.1 | 2.14× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,583.0 | 4,945.0 | 2.14× faster |
| logical not | 1,024 elements | 663.1 | 309.8 | 2.14× faster |
| copy | 3 elements | 314.2 | 146.7 | 2.14× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,967.0 | 1,385.0 | 2.14× faster |
| bitwise not | 3 elements | 211.8 | 98.8 | 2.14× faster |
| operator.floordiv | 3 elements | 256.9 | 119.8 | 2.14× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,187.5 | 4,747.0 | 2.15× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 4,237.5 | 1,970.0 | 2.15× faster |
| integer operator.less equal | 3 elements, int64 | 236.1 | 109.7 | 2.15× faster |
| invert | 3 elements | 212.1 | 98.5 | 2.15× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,556.0 | 2,580.0 | 2.15× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,759.0 | 1,281.0 | 2.15× faster |
| isscalar | 3 elements | 537.4 | 249.5 | 2.15× faster |
| squeeze | 1 × 16 × 64 | 239.8 | 111.3 | 2.15× faster |
| Output reuse: tan | 512 × 3, float64 | 5,917.9 | 2,746.5 | 2.15× faster |
| tan | 1,024 elements | 4,275.4 | 1,983.7 | 2.16× faster |
| integer maximum | 3 elements, int64 | 237.5 | 110.1 | 2.16× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,358.0 | 2,481.0 | 2.16× faster |
| column stack | 1,024 elements | 1,681.9 | 778.2 | 2.16× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,412.5 | 5,736.0 | 2.16× faster |
| isscalar | 1,024 elements | 533.3 | 246.4 | 2.16× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,290.0 | 596.0 | 2.16× faster |
| Output reuse: clip | 512 × 3, float64 | 1,861.4 | 859.9 | 2.16× faster |
| integer operator.greater | 3 elements, int64 | 241.2 | 111.4 | 2.17× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,214.0 | 1,484.0 | 2.17× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,572.0 | 1,187.0 | 2.17× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,572.0 | 1,187.0 | 2.17× faster |
| integer less equal | 3 elements, int64 | 250.2 | 115.4 | 2.17× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 20,819.0 | 9,593.5 | 2.17× faster |
| integer minimum | 3 elements, int64 | 237.4 | 109.3 | 2.17× faster |
| size | 3 elements | 193.8 | 89.1 | 2.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,646.0 | 1,675.0 | 2.18× faster |
| frombuffer | 3 elements | 191.8 | 88.0 | 2.18× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,587.6 | 728.4 | 2.18× faster |
| integer negative | 3 elements, int64 | 216.6 | 99.3 | 2.18× faster |
| Output reuse: multiply | 8 × 3, float64 | 485.6 | 222.6 | 2.18× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 11,868.0 | 5,439.5 | 2.18× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,082.5 | 495.7 | 2.18× faster |
| integer operator.not equal | 3 elements, int64 | 261.0 | 119.5 | 2.18× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 707.8 | 323.7 | 2.19× faster |
| positive | 3 elements | 216.3 | 98.9 | 2.19× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 667.3 | 303.5 | 2.20× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,168.0 | 986.0 | 2.20× faster |
| operator.left shift | 3 elements | 263.0 | 119.6 | 2.20× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,176.0 | 989.5 | 2.20× faster |
| Output reuse: greater | 8 × 3, float64 | 445.1 | 202.4 | 2.20× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,420.0 | 2,464.0 | 2.20× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,176.0 | 989.0 | 2.20× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,176.0 | 989.0 | 2.20× faster |
| logical not | 3 elements | 218.5 | 99.0 | 2.21× faster |
| sign | 3 elements | 215.2 | 97.5 | 2.21× faster |
| integer operator.bitwise or | 3 elements, int64 | 264.7 | 119.9 | 2.21× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 424.7 | 192.2 | 2.21× faster |
| frombuffer | 1,024 elements | 195.8 | 88.6 | 2.21× faster |
| Output reuse: add | 8 × 3, float64 | 424.8 | 192.2 | 2.21× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,055.0 | 1,380.0 | 2.21× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,055.0 | 1,380.0 | 2.21× faster |
| integer operator.power | 3 elements, int64 | 262.2 | 118.3 | 2.22× faster |
| where(condition): 1d | 512 elements | 1,165.8 | 525.9 | 2.22× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,978.0 | 891.0 | 2.22× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,978.0 | 891.0 | 2.22× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,971.0 | 887.0 | 2.22× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,971.0 | 887.0 | 2.22× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,971.0 | 887.0 | 2.22× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,971.0 | 887.0 | 2.22× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,971.0 | 887.0 | 2.22× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,978.0 | 890.0 | 2.22× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,978.0 | 890.0 | 2.22× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,956.0 | 1,780.0 | 2.22× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,985.0 | 893.0 | 2.22× faster |
| Output reuse: fmin | 8 × 3, float64 | 495.6 | 222.6 | 2.23× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,422.5 | 1,088.0 | 2.23× faster |
| operator.right shift | 3 elements | 261.4 | 117.4 | 2.23× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,828.0 | 2,168.0 | 2.23× faster |
| integer operator.less | 3 elements, int64 | 265.3 | 119.0 | 2.23× faster |
| Output reuse: stack | 512 × 3, float64 | 4,835.5 | 2,164.8 | 2.23× faster |
| integer operator.greater equal | 3 elements, int64 | 265.7 | 118.9 | 2.23× faster |
| operator.xor | 3 elements | 260.4 | 116.4 | 2.24× faster |
| Output reuse: hypot | 8 × 3, float64 | 566.5 | 252.9 | 2.24× faster |
| Arguments: tobytes order | 512 × 3, float64 | 839.3 | 374.3 | 2.24× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 7,193.0 | 3,202.0 | 2.25× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,661.0 | 1,183.0 | 2.25× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,670.0 | 1,187.0 | 2.25× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,786.0 | 794.0 | 2.25× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,115.5 | 1,385.0 | 2.25× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,115.5 | 1,385.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,670.5 | 1,187.0 | 2.25× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,462.0 | 5,539.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,671.0 | 1,187.0 | 2.25× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,217.0 | 985.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,660.5 | 1,182.0 | 2.25× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,681.0 | 2,069.5 | 2.26× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 4,237.0 | 1,873.0 | 2.26× faster |
| Output reuse: copysign | 8 × 3, float64 | 480.5 | 212.4 | 2.26× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 4,237.0 | 1,872.0 | 2.26× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,237.0 | 1,872.0 | 2.26× faster |
| integer abs | 3 elements, int64 | 217.2 | 95.9 | 2.26× faster |
| integer absolute | 3 elements, int64 | 217.7 | 96.0 | 2.27× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,472.5 | 1,088.0 | 2.27× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,473.0 | 1,088.0 | 2.27× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,264.0 | 1,434.0 | 2.28× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,020.0 | 886.5 | 2.28× faster |
| Output reuse: cos | 512 × 3, float64 | 5,614.4 | 2,463.2 | 2.28× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,275.0 | 4,945.0 | 2.28× faster |
| 2D vector unary plus | pre-existing rows | 217.6 | 95.4 | 2.28× faster |
| integer operator.equal | 3 elements, int64 | 255.3 | 111.9 | 2.28× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,967.0 | 5,242.0 | 2.28× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,165.0 | 1,385.1 | 2.29× faster |
| integer positive | 1,024 elements, int64 | 429.2 | 187.8 | 2.29× faster |
| Output reuse: right shift | 512 × 3, int64 | 834.6 | 364.2 | 2.29× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,858.0 | 1,681.0 | 2.30× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,011.6 | 440.0 | 2.30× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,274.0 | 989.0 | 2.30× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,274.5 | 989.0 | 2.30× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,275.0 | 989.0 | 2.30× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,266.0 | 985.0 | 2.30× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,267.0 | 985.0 | 2.30× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,267.0 | 985.0 | 2.30× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,267.0 | 985.0 | 2.30× faster |
| copysign | 1,024 elements | 714.0 | 310.2 | 2.30× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 18,692.5 | 8,110.0 | 2.30× faster |
| integer operator.positive | 3 elements, int64 | 231.9 | 100.6 | 2.31× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,891.8 | 819.4 | 2.31× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,823.0 | 788.5 | 2.31× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,659.0 | 1,582.5 | 2.31× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,978.0 | 4,747.5 | 2.31× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,533.5 | 4,550.0 | 2.32× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,168.0 | 936.0 | 2.32× faster |
| invert | 1,024 elements | 434.1 | 187.0 | 2.32× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,561.0 | 1,533.0 | 2.32× faster |
| 3D vector unary plus | pre-existing rows | 222.9 | 95.8 | 2.33× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,389.0 | 596.0 | 2.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,069.0 | 887.0 | 2.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,069.0 | 887.0 | 2.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,083.0 | 893.0 | 2.33× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,084.0 | 893.0 | 2.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,077.0 | 890.0 | 2.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,070.0 | 886.5 | 2.34× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,017.0 | 5,143.0 | 2.34× faster |
| abs | 3 elements | 215.2 | 92.1 | 2.34× faster |
| negative | 3 elements | 216.4 | 92.6 | 2.34× faster |
| integer operator.add | 3 elements, int64 | 262.7 | 112.4 | 2.34× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 17,110.5 | 7,319.0 | 2.34× faster |
| Output reuse: left shift | 512 × 3, int64 | 839.6 | 359.1 | 2.34× faster |
| result type | 1,024 elements | 162.6 | 69.5 | 2.34× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,562.2 | 667.6 | 2.34× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,671.9 | 714.4 | 2.34× faster |
| bitwise invert | 1,024 elements | 434.8 | 185.7 | 2.34× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,187.5 | 4,351.0 | 2.34× faster |
| absolute | 3 elements | 216.6 | 92.5 | 2.34× faster |
| integer operator.subtract | 3 elements, int64 | 262.8 | 112.1 | 2.34× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,016.5 | 1,286.0 | 2.35× faster |
| result type | 3 elements | 162.8 | 69.4 | 2.35× faster |
| bitwise not | 1,024 elements | 434.3 | 185.1 | 2.35× faster |
| integer abs | 1,024 elements, int64 | 430.6 | 183.5 | 2.35× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,730.5 | 3,292.8 | 2.35× faster |
| integer operator.remainder | 3 elements, int64 | 268.4 | 114.1 | 2.35× faster |
| integer operator.negative | 3 elements, int64 | 232.7 | 98.9 | 2.35× faster |
| integer operator.multiply | 3 elements, int64 | 262.7 | 111.5 | 2.36× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,264.0 | 1,385.0 | 2.36× faster |
| integer operator.invert | 1,024 elements, int64 | 434.4 | 184.3 | 2.36× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,835.0 | 2,472.0 | 2.36× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,580.0 | 1,092.0 | 2.36× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,580.0 | 1,091.0 | 2.36× faster |
| integer absolute | 1,024 elements, int64 | 433.5 | 183.3 | 2.36× faster |
| arccos | 1,024 elements | 4,184.5 | 1,769.2 | 2.37× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,879.0 | 792.0 | 2.37× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,879.0 | 791.5 | 2.37× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,885.0 | 794.0 | 2.37× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,872.0 | 788.5 | 2.37× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,872.0 | 788.5 | 2.37× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,879.0 | 791.0 | 2.38× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,879.0 | 791.0 | 2.38× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,879.0 | 791.0 | 2.38× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,745.0 | 1,576.0 | 2.38× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,880.0 | 791.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,872.9 | 788.0 | 2.38× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,873.0 | 788.0 | 2.38× faster |
| sqrt | 3 elements | 210.6 | 88.6 | 2.38× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,406.6 | 1,011.6 | 2.38× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,107.7 | 465.4 | 2.38× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,066.0 | 1,286.0 | 2.38× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,055.0 | 1,281.0 | 2.38× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,132.0 | 2,571.0 | 2.39× faster |
| integer operator.positive | 1,024 elements, int64 | 441.9 | 185.1 | 2.39× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,506.0 | 3,561.0 | 2.39× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,029.0 | 848.4 | 2.39× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,313.5 | 1,385.1 | 2.39× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,313.5 | 5,143.0 | 2.39× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,560.5 | 5,242.0 | 2.40× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,373.5 | 989.0 | 2.40× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,373.5 | 989.0 | 2.40× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,373.5 | 989.0 | 2.40× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,374.0 | 989.0 | 2.40× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,365.0 | 985.0 | 2.40× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,365.0 | 985.0 | 2.40× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,365.0 | 985.0 | 2.40× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,365.0 | 985.0 | 2.40× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,365.0 | 985.0 | 2.40× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,418.0 | 6,825.0 | 2.41× faster |
| log10 | 1,024 elements | 5,214.3 | 2,163.1 | 2.41× faster |
| Output reuse: equal | 8 × 3, float64 | 414.8 | 172.0 | 2.41× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 2,877.0 | 1,190.0 | 2.42× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,266.5 | 936.0 | 2.42× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,231.0 | 2,572.0 | 2.42× faster |
| Array method: max | 3 elements | 354.7 | 146.1 | 2.43× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,025.0 | 2,069.0 | 2.43× faster |
| Array method: min | 3 elements | 353.0 | 145.3 | 2.43× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,769.0 | 1,137.0 | 2.44× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,921.5 | 789.0 | 2.44× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 10,864.6 | 4,456.1 | 2.44× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,921.5 | 788.0 | 2.44× faster |
| integer not equal | 3 elements, int64 | 300.0 | 122.8 | 2.44× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,176.0 | 890.5 | 2.44× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,167.5 | 887.0 | 2.44× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,183.0 | 893.0 | 2.44× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,176.0 | 890.1 | 2.44× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,176.0 | 890.0 | 2.44× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,176.0 | 890.0 | 2.44× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,176.0 | 890.0 | 2.44× faster |
| Output reuse: power | 512 × 3, float64 | 10,212.2 | 4,167.8 | 2.45× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,431.0 | 992.0 | 2.45× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,681.5 | 4,351.5 | 2.45× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,661.0 | 1,084.0 | 2.45× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 11,671.0 | 4,747.5 | 2.46× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 11,671.0 | 4,747.0 | 2.46× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,917.5 | 1,186.5 | 2.46× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,907.0 | 1,182.0 | 2.46× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,153.0 | 1,281.0 | 2.46× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,153.0 | 1,281.0 | 2.46× faster |
| empty like | 1,024 elements | 234.3 | 95.1 | 2.46× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,412.5 | 1,385.0 | 2.46× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,077.0 | 841.0 | 2.47× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,385.0 | 1,774.0 | 2.47× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,324.0 | 940.0 | 2.47× faster |
| Output reuse: maximum | 8 × 3, float64 | 475.5 | 192.2 | 2.47× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,316.0 | 936.0 | 2.47× faster |
| repeat | 1,024 elements | 1,811.0 | 731.7 | 2.48× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,885.0 | 2,373.0 | 2.48× faster |
| shape | 3 elements | 176.1 | 70.8 | 2.49× faster |
| vstack | 1,024 elements | 1,635.9 | 657.3 | 2.49× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,010.5 | 2,414.5 | 2.49× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,626.6 | 1,456.7 | 2.49× faster |
| integer operator.absolute | 3 elements, int64 | 241.1 | 96.8 | 2.49× faster |
| 3D vector absolute value | pre-existing rows | 208.5 | 83.5 | 2.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,971.0 | 788.9 | 2.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,984.0 | 794.0 | 2.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,978.0 | 791.5 | 2.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,978.0 | 791.5 | 2.50× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,112.8 | 445.2 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,971.0 | 788.5 | 2.50× faster |
| variable-count repeat | 512 elements, int64, contiguous | 8,869.0 | 3,548.0 | 2.50× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,927.0 | 1,971.0 | 2.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,225.0 | 890.0 | 2.50× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,163.4 | 465.3 | 2.50× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,463.0 | 985.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,978.0 | 791.0 | 2.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,978.0 | 791.0 | 2.50× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,935.0 | 2,373.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,971.0 | 788.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,971.0 | 788.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,971.0 | 788.0 | 2.50× faster |
| Array method: prod | 3 elements | 448.3 | 179.1 | 2.50× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,460.7 | 982.3 | 2.51× faster |
| unravel index | 3 elements | 511.6 | 203.9 | 2.51× faster |
| integer operator.invert | 3 elements, int64 | 235.8 | 93.8 | 2.51× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,153.1 | 853.3 | 2.52× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,373.0 | 940.0 | 2.52× faster |
| Output reuse: subtract | 8 × 3, float64 | 485.6 | 192.2 | 2.53× faster |
| diag | 32 elements | 925.5 | 366.3 | 2.53× faster |
| Output reuse: not equal | 8 × 3, float64 | 435.0 | 172.0 | 2.53× faster |
| integer operator.absolute | 1,024 elements, int64 | 467.6 | 184.4 | 2.54× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 13,550.0 | 5,341.0 | 2.54× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,528.0 | 2,571.0 | 2.54× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,183.6 | 465.3 | 2.54× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,759.0 | 1,084.0 | 2.55× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,759.0 | 1,084.0 | 2.55× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,539.0 | 2,176.0 | 2.55× faster |
| Output reuse: less equal | 8 × 3, float64 | 515.9 | 202.4 | 2.55× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,266.0 | 887.0 | 2.55× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,266.0 | 887.0 | 2.55× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,266.0 | 887.0 | 2.55× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,266.0 | 887.0 | 2.55× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,275.0 | 890.5 | 2.55× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,275.0 | 890.5 | 2.55× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,275.0 | 890.5 | 2.55× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,266.5 | 887.0 | 2.56× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,266.5 | 887.0 | 2.56× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,266.5 | 887.0 | 2.56× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,267.0 | 887.0 | 2.56× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,267.0 | 887.0 | 2.56× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,275.0 | 890.0 | 2.56× faster |
| around.decimals | 3 elements | 1,523.5 | 595.6 | 2.56× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,028.0 | 792.0 | 2.56× faster |
| Output reuse: positive | 512 × 3, float64 | 854.8 | 333.8 | 2.56× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,020.0 | 788.0 | 2.56× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,890.0 | 3,857.0 | 2.56× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,638.1 | 637.3 | 2.57× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,560.0 | 1,385.0 | 2.57× faster |
| bool | scalar 1,024 | 191.3 | 74.4 | 2.57× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,396.0 | 4,040.5 | 2.57× faster |
| 2D vector absolute value | pre-existing rows | 209.3 | 81.3 | 2.57× faster |
| shape | 1,024 elements | 187.7 | 72.9 | 2.57× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,500.5 | 5,242.0 | 2.58× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,701.0 | 1,436.5 | 2.58× faster |
| nonzero | 3 elements | 415.9 | 161.4 | 2.58× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,313.0 | 1,285.0 | 2.58× faster |
| 3D vector negation | pre-existing rows | 232.6 | 90.1 | 2.58× faster |
| bool | scalar 3 | 190.8 | 73.9 | 2.58× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 14,687.0 | 5,687.0 | 2.58× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,066.0 | 1,187.0 | 2.58× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,066.0 | 1,187.0 | 2.58× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,066.0 | 1,187.0 | 2.58× faster |
| Arguments: reshape copy | 8 × 3, float64 | 839.2 | 323.7 | 2.59× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,572.0 | 989.0 | 2.60× faster |
| round.decimals | 3 elements | 1,550.4 | 596.1 | 2.60× faster |
| unravel index | 1,024 elements | 1,797.8 | 689.2 | 2.61× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,316.0 | 887.0 | 2.61× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,177.9 | 833.5 | 2.61× faster |
| 2D vector negation | pre-existing rows | 232.4 | 88.9 | 2.61× faster |
| Arguments: index range | 8 × 3, float64 | 1,324.7 | 505.8 | 2.62× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,069.5 | 788.5 | 2.62× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,069.0 | 788.0 | 2.63× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,983.5 | 2,275.0 | 2.63× faster |
| Output reuse: less | 8 × 3, float64 | 505.9 | 192.3 | 2.63× faster |
| random.randint | 3 elements | 2,712.5 | 1,029.5 | 2.63× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 14,984.0 | 5,687.0 | 2.63× faster |
| column stack | 3 elements | 1,133.4 | 429.6 | 2.64× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,504.0 | 2,463.0 | 2.64× faster |
| cos | 1,024 elements | 4,160.0 | 1,574.7 | 2.64× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,659.0 | 1,385.0 | 2.64× faster |
| Arguments: index range | 512 × 3, float64 | 17,089.0 | 6,464.2 | 2.64× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,646.0 | 1,379.0 | 2.64× faster |
| arctan2 | 1,024 elements | 7,922.6 | 2,994.5 | 2.65× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,611.0 | 985.0 | 2.65× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,373.0 | 891.0 | 2.66× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,374.0 | 890.5 | 2.67× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,335.0 | 1,626.0 | 2.67× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,365.0 | 887.0 | 2.67× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,365.0 | 887.0 | 2.67× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,365.0 | 887.0 | 2.67× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,365.0 | 887.0 | 2.67× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,381.0 | 893.0 | 2.67× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,165.0 | 1,187.0 | 2.67× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,374.0 | 890.0 | 2.67× faster |
| Output reuse: stack | 8 × 3, float64 | 1,704.6 | 637.3 | 2.67× faster |
| vstack | 3 elements | 1,233.1 | 461.0 | 2.67× faster |
| array equal | 1,024 elements | 1,084.3 | 404.8 | 2.68× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,695.0 | 1,379.0 | 2.68× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,688.2 | 2,867.9 | 2.68× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,462.0 | 1,286.0 | 2.69× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,449.0 | 1,281.0 | 2.69× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,266.0 | 838.0 | 2.70× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,885.0 | 695.0 | 2.71× faster |
| Output reuse: sin | 512 × 3, float64 | 5,958.4 | 2,195.2 | 2.71× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,744.5 | 1,379.0 | 2.72× faster |
| sin | 1,024 elements | 3,943.7 | 1,452.3 | 2.72× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,745.0 | 1,379.0 | 2.72× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,414.0 | 887.0 | 2.72× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,423.0 | 890.0 | 2.72× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,956.0 | 1,084.0 | 2.73× faster |
| Arguments: index tuple | 512 × 3, float64 | 965.7 | 354.1 | 2.73× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,957.0 | 1,084.0 | 2.73× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,957.0 | 1,084.0 | 2.73× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,977.0 | 1,091.0 | 2.73× faster |
| squared distance | 1,024 elements | 1,182.5 | 433.3 | 2.73× faster |
| array equiv | 1,024 elements | 1,364.2 | 498.9 | 2.73× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,571.0 | 940.0 | 2.74× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,231.0 | 2,275.0 | 2.74× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,104.0 | 1,133.0 | 2.74× faster |
| sinh | 1,024 elements | 6,282.9 | 2,287.6 | 2.75× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,264.0 | 1,187.0 | 2.75× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,168.0 | 788.0 | 2.75× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,168.0 | 788.0 | 2.75× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,168.0 | 788.0 | 2.75× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,168.0 | 788.0 | 2.75× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,168.0 | 788.0 | 2.75× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,540.0 | 2,372.3 | 2.76× faster |
| Arguments: interp period | 512 elements | 9,378.7 | 3,388.9 | 2.77× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,463.0 | 887.0 | 2.78× faster |
| eye | 2 × 2 | 697.3 | 251.0 | 2.78× faster |
| searchsorted | 1,024 elements | 9,007.7 | 3,241.9 | 2.78× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,401.0 | 1,582.0 | 2.78× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,306.0 | 2,266.5 | 2.78× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,127.5 | 404.7 | 2.79× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,076.8 | 1,461.8 | 2.79× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,939.5 | 3,560.0 | 2.79× faster |
| count nonzero | 3 elements | 226.7 | 81.0 | 2.80× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,769.0 | 989.0 | 2.80× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,616.0 | 5,934.0 | 2.80× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,779.0 | 992.0 | 2.80× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 255.6 | 91.1 | 2.81× faster |
| full | 1,024 elements | 688.7 | 245.4 | 2.81× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,217.0 | 789.0 | 2.81× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,232.5 | 794.0 | 2.81× faster |
| divmod | 3 elements | 543.4 | 192.9 | 2.82× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,066.0 | 1,088.0 | 2.82× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,066.0 | 1,088.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,055.0 | 1,084.0 | 2.82× faster |
| diag | 3 elements | 746.3 | 264.1 | 2.83× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,001.0 | 354.1 | 2.83× faster |
| eye | 32 × 32 | 974.5 | 344.6 | 2.83× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,362.0 | 1,187.0 | 2.83× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,646.0 | 1,281.0 | 2.85× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,646.0 | 1,281.0 | 2.85× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,646.0 | 1,281.0 | 2.85× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,646.0 | 1,281.0 | 2.85× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,646.0 | 1,281.0 | 2.85× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,971.0 | 690.0 | 2.86× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,956.0 | 1,384.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,978.0 | 692.0 | 2.86× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,923.6 | 672.5 | 2.86× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 637.3 | 222.6 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,275.0 | 792.0 | 2.87× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,267.0 | 789.0 | 2.87× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,267.0 | 789.0 | 2.87× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,400.0 | 1,182.5 | 2.88× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,549.0 | 1,582.0 | 2.88× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,266.0 | 788.0 | 2.88× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,266.0 | 788.0 | 2.88× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,266.0 | 788.0 | 2.88× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,266.0 | 788.0 | 2.88× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,275.0 | 791.0 | 2.88× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,275.0 | 791.0 | 2.88× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,275.0 | 791.0 | 2.88× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,267.0 | 788.0 | 2.88× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,267.0 | 788.0 | 2.88× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,267.0 | 788.0 | 2.88× faster |
| array equiv | 3 elements | 1,040.8 | 360.8 | 2.88× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,280.5 | 2,176.0 | 2.89× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,451.0 | 4,649.0 | 2.89× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,736.5 | 1,978.0 | 2.90× faster |
| transpose | 1 × 3 | 320.3 | 110.3 | 2.90× faster |
| transpose | 16 × 64 | 321.8 | 110.8 | 2.90× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,164.0 | 1,088.0 | 2.91× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,153.0 | 1,084.0 | 2.91× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,165.0 | 1,088.0 | 2.91× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,472.0 | 1,191.0 | 2.92× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,994.5 | 4,797.5 | 2.92× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 738.2 | 252.9 | 2.92× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,758.0 | 1,286.0 | 2.92× faster |
| stack | 1,024 elements | 1,738.5 | 594.6 | 2.92× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,168.0 | 739.0 | 2.93× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,336.0 | 1,478.0 | 2.93× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,379.5 | 5,242.0 | 2.93× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,316.0 | 789.0 | 2.94× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,316.0 | 788.5 | 2.94× faster |
| Array method: any | 3 elements | 716.5 | 243.9 | 2.94× faster |
| Output reuse: argmin | 8 × 3, float64 | 728.4 | 247.9 | 2.94× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,315.5 | 788.0 | 2.94× faster |
| Output reuse: clip | 8 × 3, float64 | 1,487.0 | 505.8 | 2.94× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,566.0 | 2,572.0 | 2.94× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 377.5 | 128.2 | 2.94× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,538.5 | 1,879.5 | 2.95× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,539.0 | 1,879.0 | 2.95× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,835.5 | 1,978.0 | 2.95× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,511.0 | 1,187.0 | 2.96× faster |
| variable-count repeat | 512 elements, float64, reversed | 10,790.0 | 3,646.0 | 2.96× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,292.0 | 2,463.0 | 2.96× faster |
| where(condition): 2d | 512 × 2 | 4,087.9 | 1,379.1 | 2.96× faster |
| Output reuse: greater equal | 8 × 3, float64 | 510.9 | 172.0 | 2.97× faster |
| variable-count repeat | 512 elements, int64, reversed | 10,839.0 | 3,646.0 | 2.97× faster |
| Arguments: searchsorted right | 8 elements | 677.4 | 227.6 | 2.98× faster |
| Array method: sum | 1,024 elements | 508.6 | 169.8 | 3.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,365.0 | 789.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,365.0 | 789.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,560.0 | 1,187.0 | 3.00× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,934.0 | 1,978.5 | 3.00× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,277.2 | 759.1 | 3.00× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,252.0 | 1,084.0 | 3.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,373.0 | 791.0 | 3.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,373.0 | 791.0 | 3.00× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,528.0 | 2,176.0 | 3.00× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,231.0 | 2,077.0 | 3.00× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,714.0 | 2,571.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,957.0 | 985.5 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,365.0 | 788.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,365.0 | 788.0 | 3.00× faster |
| full like | 1,024 elements | 835.9 | 278.3 | 3.00× faster |
| trace | 32 × 32 | 737.2 | 244.9 | 3.01× faster |
| Output reuse: std | 512 × 3, float64 | 14,926.3 | 4,956.8 | 3.01× faster |
| outer | 1,024 elements | 6,408.4 | 2,127.2 | 3.01× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,380.0 | 5,094.0 | 3.02× faster |
| nonzero | 1,024 elements | 2,174.8 | 715.5 | 3.04× faster |
| int64 | scalar 3 | 221.6 | 72.9 | 3.04× faster |
| intp | scalar 1,024 | 221.6 | 72.9 | 3.04× faster |
| positive | 1,024 elements | 562.1 | 184.9 | 3.04× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,214.5 | 728.3 | 3.04× faster |
| reshape | 3 elements | 520.7 | 171.0 | 3.05× faster |
| diff | 1,024 elements | 1,635.9 | 536.9 | 3.05× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,005.5 | 986.0 | 3.05× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,845.5 | 605.2 | 3.05× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,033.5 | 1,978.0 | 3.05× faster |
| Array protocol: reversed | 1,024 int64 elements | 21,430.7 | 7,021.5 | 3.05× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,224.6 | 728.3 | 3.05× faster |
| Arguments: full like shape | 8 × 3, float64 | 900.0 | 293.4 | 3.07× faster |
| matmul | 3 elements | 440.6 | 143.4 | 3.07× faster |
| Array protocol: iter | 3 int64 elements | 438.2 | 142.6 | 3.07× faster |
| Output reuse: radians | 512 × 3, float64 | 1,492.2 | 485.5 | 3.07× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,948.4 | 632.9 | 3.08× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,659.0 | 1,187.0 | 3.08× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,660.0 | 4,104.5 | 3.08× faster |
| sort | 3 elements, non-monotonic | 552.5 | 179.1 | 3.08× faster |
| ones | 1,024 elements | 755.6 | 244.9 | 3.09× faster |
| random.rand | 3 elements | 398.9 | 129.1 | 3.09× faster |
| Array protocol: iter | 1,024 int64 elements | 21,603.8 | 6,970.4 | 3.10× faster |
| sin out | 512 elements | 2,255.0 | 726.9 | 3.10× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,539.0 | 1,780.0 | 3.11× faster |
| flatnonzero | 1,024 elements | 2,513.8 | 807.6 | 3.11× faster |
| Output reuse: sinh | 512 × 3, float64 | 9,772.1 | 3,136.0 | 3.12× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 1,919.9 | 615.2 | 3.12× faster |
| frombuffer.offset | 3 elements | 361.8 | 115.9 | 3.12× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,463.0 | 788.0 | 3.13× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,463.5 | 788.0 | 3.13× faster |
| intp | scalar 3 | 220.1 | 70.3 | 3.13× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,824.0 | 2,176.0 | 3.14× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,824.0 | 2,176.0 | 3.14× faster |
| linspace: dtype=float64 | 512 samples | 3,209.8 | 1,022.0 | 3.14× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,336.0 | 1,380.0 | 3.14× faster |
| Arguments: unique equal nan | 512 elements | 7,235.0 | 2,296.4 | 3.15× faster |
| Arguments: std ddof | 512 × 3, float64 | 15,177.8 | 4,815.3 | 3.15× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,055.0 | 1,286.0 | 3.15× faster |
| Arguments: std dtype | 512 × 3, float64 | 12,948.3 | 4,091.9 | 3.16× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,220.0 | 2,274.0 | 3.18× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 899.9 | 283.2 | 3.18× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,264.0 | 3,857.5 | 3.18× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,449.0 | 1,084.0 | 3.18× faster |
| trace | 1 × 3 | 757.5 | 236.3 | 3.21× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,139.0 | 1,281.0 | 3.23× faster |
| stack | 3 elements | 1,289.9 | 398.8 | 3.23× faster |
| Arguments: searchsorted right | 512 elements | 819.1 | 252.9 | 3.24× faster |
| argmax | 1,024 elements | 1,044.9 | 322.3 | 3.24× faster |
| Arguments: ones like shape | 8 × 3, float64 | 920.2 | 283.2 | 3.25× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 470.7 | 144.5 | 3.26× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,815.7 | 555.6 | 3.27× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,188.0 | 1,281.0 | 3.27× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,548.0 | 1,084.0 | 3.27× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,548.0 | 1,084.0 | 3.27× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,247.3 | 684.6 | 3.28× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,824.5 | 2,077.0 | 3.29× faster |
| fliplr | 1,024 elements | 279.3 | 85.0 | 3.29× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,275.0 | 692.0 | 3.29× faster |
| Array method: sum | 3 elements | 349.9 | 106.4 | 3.29× faster |
| zeros like: dtype=bool | 8 elements | 719.4 | 218.3 | 3.30× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,168.0 | 354.1 | 3.30× faster |
| array equal | 3 elements | 859.7 | 260.1 | 3.31× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 486.0 | 146.9 | 3.31× faster |
| reshape | 1,024 elements | 532.3 | 160.4 | 3.32× faster |
| int64 | scalar 1,024 | 222.6 | 66.8 | 3.33× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,449.0 | 1,035.0 | 3.33× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,957.0 | 1,187.0 | 3.33× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,957.0 | 887.0 | 3.33× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,956.0 | 1,186.0 | 3.34× faster |
| fliplr | 3 elements | 282.3 | 84.5 | 3.34× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 486.3 | 145.4 | 3.34× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 493.2 | 147.3 | 3.35× faster |
| Array protocol: repr | 1,024 int64 elements | 17,363.8 | 5,182.5 | 3.35× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 5,638.0 | 1,681.0 | 3.35× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,646.0 | 1,084.0 | 3.36× faster |
| Output reuse: sum | 512 × 3, float64 | 5,083.4 | 1,507.3 | 3.37× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,608.4 | 475.4 | 3.38× faster |
| cumprod | 1,024 elements | 3,793.8 | 1,121.3 | 3.38× faster |
| nanmax | 1,024 elements, finite/NaN | 1,794.2 | 528.3 | 3.40× faster |
| 2D vector addition | indexed row, tuple as left operand | 494.4 | 145.4 | 3.40× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,362.9 | 989.0 | 3.40× faster |
| nanmin | 1,024 elements, finite/NaN | 1,802.8 | 528.3 | 3.41× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,877.0 | 843.0 | 3.41× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,055.0 | 1,187.0 | 3.42× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,055.5 | 1,187.0 | 3.42× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,055.5 | 1,187.0 | 3.42× faster |
| all | 1,024 elements | 1,314.8 | 383.8 | 3.43× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,365.0 | 690.0 | 3.43× faster |
| flatnonzero | 3 elements | 762.0 | 222.1 | 3.43× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,840.5 | 535.8 | 3.44× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 505.0 | 146.8 | 3.44× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 493.1 | 143.3 | 3.44× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 501.8 | 145.7 | 3.44× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 384.9 | 111.2 | 3.46× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 5,835.5 | 1,681.0 | 3.47× faster |
| 3D vector addition | indexed row, tuple as right operand | 501.7 | 144.4 | 3.47× faster |
| 3D vector addition | indexed row, tuple as left operand | 505.9 | 145.4 | 3.48× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 379.9 | 109.1 | 3.48× faster |
| 2D vector addition | indexed row, tuple as right operand | 499.8 | 143.2 | 3.49× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 501.8 | 143.7 | 3.49× faster |
| ix  | 3 elements | 1,504.2 | 430.5 | 3.49× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,139.0 | 1,183.0 | 3.50× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,153.5 | 1,187.0 | 3.50× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,615.0 | 2,176.0 | 3.50× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,154.0 | 1,187.0 | 3.50× faster |
| moveaxis | 1 × 3 | 1,981.5 | 566.2 | 3.50× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,231.0 | 4,352.0 | 3.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,462.0 | 989.0 | 3.50× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,462.0 | 989.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,449.0 | 985.0 | 3.50× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 491.1 | 140.1 | 3.51× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,880.8 | 536.1 | 3.51× faster |
| integer operator.matmul | 3 elements, int64 | 445.9 | 127.0 | 3.51× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 11,818.5 | 3,362.0 | 3.52× faster |
| ix  | 1,024 elements | 1,633.4 | 464.4 | 3.52× faster |
| radians | 1,024 elements | 1,063.0 | 302.0 | 3.52× faster |
| broadcast arrays | 1,024 elements | 922.9 | 262.1 | 3.52× faster |
| Array method: any | 1,024 elements | 879.4 | 249.5 | 3.52× faster |
| Arguments: std correction | 512 × 3, float64 | 15,051.4 | 4,269.0 | 3.53× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 388.5 | 110.1 | 3.53× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 5,934.0 | 1,681.0 | 3.53× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,935.0 | 1,681.0 | 3.53× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 512.7 | 145.0 | 3.54× faster |
| ones like | 1,024 elements | 939.1 | 265.1 | 3.54× faster |
| diff | 3 elements | 1,369.7 | 386.6 | 3.54× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,907.8 | 816.0 | 3.56× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,123.4 | 595.3 | 3.57× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,927.0 | 1,379.0 | 3.57× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 516.5 | 144.5 | 3.57× faster |
| moveaxis | 16 × 64 | 2,038.1 | 569.7 | 3.58× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,260.1 | 352.2 | 3.58× faster |
| where | 3 elements | 476.5 | 133.0 | 3.58× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,063.8 | 575.5 | 3.59× faster |
| broadcast arrays | 3 elements | 933.6 | 260.1 | 3.59× faster |
| vecdot | 3 elements | 412.9 | 114.9 | 3.59× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 506.8 | 140.9 | 3.60× faster |
| frombuffer.offset | 1,024 elements | 421.0 | 116.9 | 3.60× faster |
| matmul | 1,024 elements | 794.3 | 219.6 | 3.62× faster |
| deg2rad | 1,024 elements | 1,085.6 | 300.1 | 3.62× faster |
| ravel multi index | 3 elements | 597.6 | 165.0 | 3.62× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,858.0 | 788.0 | 3.63× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,956.0 | 1,088.0 | 3.64× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 11,868.5 | 3,264.0 | 3.64× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,789.0 | 1,588.2 | 3.65× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,220.0 | 1,978.0 | 3.65× faster |
| isneginf | 1,024 elements | 1,104.6 | 302.6 | 3.65× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,484.0 | 2,868.0 | 3.66× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,406.2 | 384.4 | 3.66× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,527.0 | 1,780.5 | 3.67× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,523.1 | 415.4 | 3.67× faster |
| linspace: retstep=True | 512 samples | 2,669.1 | 724.3 | 3.69× faster |
| broadcast shapes | 1,024 elements | 892.6 | 241.9 | 3.69× faster |
| 2D vector addition | existing row, tuple as right operand | 399.0 | 108.0 | 3.69× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,755.5 | 474.7 | 3.70× faster |
| distance | 1,024 elements | 1,643.8 | 444.2 | 3.70× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,830.5 | 1,305.0 | 3.70× faster |
| 2D vector subtraction | existing row, tuple as left operand | 413.1 | 111.3 | 3.71× faster |
| meshgrid | two 32-element vectors | 7,634.9 | 2,056.3 | 3.71× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,771.1 | 476.3 | 3.72× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,487.0 | 399.6 | 3.72× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,820.3 | 1,294.9 | 3.72× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,055.0 | 1,088.0 | 3.73× faster |
| integer divide | 3 elements, int64 | 516.1 | 137.8 | 3.75× faster |
| 2D vector addition | existing row, tuple as left operand | 412.1 | 110.0 | 3.75× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 407.3 | 108.7 | 3.75× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 6,676.0 | 1,781.0 | 3.75× faster |
| integer true divide | 3 elements, int64 | 516.6 | 137.2 | 3.77× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 9,657.0 | 2,562.0 | 3.77× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,058.8 | 545.7 | 3.77× faster |
| where | 1,024 elements | 1,048.0 | 277.5 | 3.78× faster |
| Output reuse: mean | 512 × 3, float64 | 6,044.4 | 1,593.3 | 3.79× faster |
| Output reuse: logical xor | 8 × 3, float64 | 885.2 | 232.7 | 3.80× faster |
| identity | 32 × 32 | 1,374.8 | 360.8 | 3.81× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 421.2 | 110.3 | 3.82× faster |
| linspace: dtype=int64 | 512 samples | 3,760.5 | 982.3 | 3.83× faster |
| broadcast shapes | 3 elements | 901.7 | 234.8 | 3.84× faster |
| 3D vector addition | existing row, tuple as left operand | 426.7 | 110.6 | 3.86× faster |
| Array method: all | 3 elements | 600.7 | 155.6 | 3.86× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 410.7 | 106.1 | 3.87× faster |
| 3D vector subtraction | existing row, tuple as right operand | 424.0 | 109.3 | 3.88× faster |
| Arguments: array split axis | 512 × 3, float64 | 4,024.5 | 1,031.8 | 3.90× faster |
| zeros like: dtype=int | 8 elements | 813.7 | 208.4 | 3.90× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 427.5 | 109.3 | 3.91× faster |
| rollaxis | 16 × 64 | 500.4 | 127.5 | 3.92× faster |
| 2D vector subtraction | existing row, tuple as right operand | 423.4 | 107.8 | 3.93× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,430.8 | 364.2 | 3.93× faster |
| rollaxis | 1 × 3 | 507.5 | 127.5 | 3.98× faster |
| 3D vector subtraction | existing row, tuple as left operand | 440.5 | 110.5 | 3.99× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,969.0 | 992.5 | 4.00× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 5,935.0 | 1,484.0 | 4.00× faster |
| zeros like: dtype=float | 8 elements | 833.5 | 208.3 | 4.00× faster |
| isposinf | 1,024 elements | 1,389.5 | 347.1 | 4.00× faster |
| 3D vector addition | existing row, tuple as right operand | 435.2 | 108.5 | 4.01× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 424.3 | 105.7 | 4.01× faster |
| identity | 2 × 2 | 1,087.9 | 270.7 | 4.02× faster |
| integer operator.true divide | 3 elements, int64 | 531.4 | 132.2 | 4.02× faster |
| Output reuse: argmax | 8 × 3, float64 | 859.9 | 212.4 | 4.05× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,134.5 | 526.1 | 4.06× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,131.8 | 1,264.5 | 4.06× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 5,638.0 | 1,385.0 | 4.07× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,157.0 | 1,264.5 | 4.08× faster |
| Output reuse: var | 512 × 3, float64 | 14,506.5 | 3,550.8 | 4.09× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 28,603.1 | 6,992.6 | 4.09× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,214.4 | 541.2 | 4.09× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,542.9 | 375.8 | 4.11× faster |
| take | 3 elements | 680.1 | 165.5 | 4.11× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 13,649.0 | 3,313.0 | 4.12× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,893.0 | 697.3 | 4.15× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,089.5 | 985.5 | 4.15× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,293.5 | 791.2 | 4.16× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,309.4 | 553.9 | 4.17× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 7,022.0 | 1,681.0 | 4.18× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 7,022.0 | 1,681.0 | 4.18× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,739.9 | 414.7 | 4.20× faster |
| unique: return index | 512 elements | 7,185.4 | 1,701.6 | 4.22× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,416.3 | 333.9 | 4.24× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,190.1 | 515.9 | 4.25× faster |
| expand dims | 1,024 elements | 1,188.1 | 279.8 | 4.25× faster |
| full like | 3 elements | 606.2 | 142.7 | 4.25× faster |
| around | 1,024 elements | 889.0 | 209.0 | 4.25× faster |
| expand dims | 3 elements | 1,196.2 | 279.8 | 4.28× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,093.4 | 1,654.0 | 4.29× faster |
| Arguments: var ddof | 512 × 3, float64 | 14,743.0 | 3,434.4 | 4.29× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,453.6 | 337.4 | 4.31× faster |
| ptp | 1,024 elements | 1,545.8 | 358.2 | 4.32× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,720.1 | 627.2 | 4.34× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 28,845.4 | 6,641.5 | 4.34× faster |
| linspace: dtype=bool | 512 samples | 3,621.6 | 833.5 | 4.35× faster |
| Arguments: var dtype | 512 × 3, float64 | 12,594.2 | 2,898.2 | 4.35× faster |
| rad2deg | 1,024 elements | 1,079.7 | 248.1 | 4.35× faster |
| Arguments: var correction | 512 × 3, float64 | 14,293.0 | 3,277.6 | 4.36× faster |
| Output reuse: logical or | 8 × 3, float64 | 971.1 | 222.5 | 4.36× faster |
| degrees | 1,024 elements | 1,075.4 | 245.6 | 4.38× faster |
| zeros like: dtype=float | 512 elements | 1,002.1 | 228.3 | 4.39× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 26,130.5 | 5,944.1 | 4.40× faster |
| zeros like: dtype=bool | 512 elements | 833.4 | 188.5 | 4.42× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,893.1 | 880.1 | 4.42× faster |
| cumsum | 1,024 elements | 3,846.6 | 869.3 | 4.42× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,101.0 | 2,266.0 | 4.46× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,013.5 | 2,013.1 | 4.48× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 7,121.0 | 1,583.0 | 4.50× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,047.0 | 232.7 | 4.50× faster |
| inner | 1,024 elements | 822.2 | 182.2 | 4.51× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,520.0 | 1,001.5 | 4.51× faster |
| clip | 1,024 elements | 1,605.9 | 355.5 | 4.52× faster |
| broadcast to | 3 elements | 1,597.9 | 353.7 | 4.52× faster |
| dot | 1,024 elements | 705.6 | 155.5 | 4.54× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,711.0 | 375.9 | 4.55× faster |
| inner | 3 elements | 429.6 | 94.1 | 4.57× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,314.3 | 504.4 | 4.59× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,452.8 | 534.0 | 4.59× faster |
| full | 3 elements | 470.6 | 102.2 | 4.60× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,871.5 | 404.6 | 4.63× faster |
| interp | 3 elements | 539.9 | 116.4 | 4.64× faster |
| operator.matmul | 3 elements | 408.3 | 88.0 | 4.64× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,784.7 | 384.4 | 4.64× faster |
| broadcast to | 1,024 elements | 1,603.5 | 343.6 | 4.67× faster |
| round | 1,024 elements | 860.0 | 183.7 | 4.68× faster |
| linspace: endpoint=False | 512 samples | 2,698.8 | 575.4 | 4.69× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,803.1 | 1,021.7 | 4.70× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,373.7 | 504.4 | 4.71× faster |
| 2D vector cross product | pre-existing rows | 321.3 | 68.0 | 4.73× faster |
| 3D vector dot product | pre-existing rows | 334.8 | 70.3 | 4.76× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,132.0 | 1,286.0 | 4.77× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,132.0 | 1,285.0 | 4.77× faster |
| array | 1,024 elements | 18,440.4 | 3,859.2 | 4.78× faster |
| dot | 3 elements | 342.3 | 71.6 | 4.78× faster |
| squared length | 1,024 elements | 733.3 | 153.3 | 4.78× faster |
| interp.unordered | 3 elements | 481.7 | 100.7 | 4.78× faster |
| Output reuse: all | 8 × 3, float64 | 1,163.4 | 242.8 | 4.79× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,799.9 | 374.3 | 4.81× faster |
| 2D vector dot product | pre-existing rows | 334.4 | 69.5 | 4.81× faster |
| meshgrid | two 3-element vectors | 7,072.3 | 1,464.8 | 4.83× faster |
| repeat | 3 elements | 653.7 | 134.6 | 4.86× faster |
| Output reuse: amax | 512 × 3, float64 | 8,608.8 | 1,760.2 | 4.89× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,244.1 | 662.7 | 4.90× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 972.3 | 198.5 | 4.90× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,820.3 | 976.2 | 4.94× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,798.0 | 971.1 | 4.94× faster |
| argwhere | 1,024 elements | 3,331.5 | 668.0 | 4.99× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,449.0 | 690.0 | 5.00× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,429.0 | 1,286.0 | 5.00× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,116.3 | 223.2 | 5.00× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,690.2 | 534.1 | 5.04× faster |
| Arguments: index memoryview | 8 × 3, float64 | 945.4 | 187.1 | 5.05× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,178.1 | 232.7 | 5.06× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,527.0 | 1,286.0 | 5.08× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,528.0 | 1,286.0 | 5.08× faster |
| Output reuse: isneginf | 8 × 3, float64 | 900.3 | 177.1 | 5.08× faster |
| Output reuse: prod | 512 × 3, float64 | 4,380.2 | 849.8 | 5.15× faster |
| Output reuse: nanmin | 512 × 3, float64 | 8,892.0 | 1,719.7 | 5.17× faster |
| operator.matmul | 1,024 elements | 814.1 | 157.4 | 5.17× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 26,620.1 | 5,118.2 | 5.20× faster |
| amin | 1,024 elements | 1,014.1 | 193.2 | 5.25× faster |
| amax | 1,024 elements | 1,004.7 | 191.2 | 5.25× faster |
| Output reuse: amax | 8 × 3, float64 | 1,436.5 | 273.1 | 5.26× faster |
| Array method: mean | 1,024 elements | 1,639.9 | 311.2 | 5.27× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,101.3 | 208.4 | 5.28× faster |
| zeros like: dtype=int | 512 elements | 1,012.1 | 188.5 | 5.37× faster |
| Output reuse: sum | 8 × 3, float64 | 1,203.8 | 222.6 | 5.41× faster |
| squared length | 3 elements | 375.0 | 69.0 | 5.43× faster |
| hstack | 3 elements | 891.6 | 162.9 | 5.47× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,533.3 | 1,375.8 | 5.48× faster |
| std | 1,024 elements | 5,867.5 | 1,069.7 | 5.49× faster |
| Arguments: unique options | 512 elements | 16,189.0 | 2,943.8 | 5.50× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,440.0 | 989.0 | 5.50× faster |
| diagflat | 32 elements | 2,442.4 | 443.8 | 5.50× faster |
| linalg.det | 32 × 32 | 5,922.8 | 1,070.3 | 5.53× faster |
| 2D vector squared length | pre-existing rows | 372.1 | 67.1 | 5.55× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,971.8 | 354.1 | 5.57× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,220.0 | 1,286.0 | 5.61× faster |
| Output reuse: prod | 8 × 3, float64 | 1,198.8 | 212.5 | 5.64× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,858.4 | 504.4 | 5.67× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,181.0 | 1,088.0 | 5.68× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,102.7 | 192.2 | 5.74× faster |
| unique: return index, return counts, return inverse | 512 elements | 14,292.9 | 2,490.5 | 5.74× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,567.9 | 273.2 | 5.74× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,680.3 | 464.9 | 5.77× faster |
| Output reuse: any | 8 × 3, float64 | 1,375.7 | 237.8 | 5.79× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,759.4 | 303.5 | 5.80× faster |
| determinant | 32 × 32 | 5,935.6 | 1,021.4 | 5.81× faster |
| argmin | 1,024 elements | 1,069.7 | 183.7 | 5.82× faster |
| unique: return index | 8 elements | 2,363.8 | 405.5 | 5.83× faster |
| Array method: mean | 3 elements | 1,432.0 | 245.4 | 5.84× faster |
| 3D vector squared length | pre-existing rows | 394.1 | 67.5 | 5.84× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,608.8 | 445.1 | 5.86× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,566.0 | 1,286.0 | 5.88× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 8,159.0 | 1,385.0 | 5.89× faster |
| ones | 3 elements | 534.8 | 90.5 | 5.91× faster |
| ravel multi index | 1,024 elements | 3,742.3 | 633.0 | 5.91× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,504.0 | 1,084.0 | 6.00× faster |
| Array protocol: contains | 1,024 int64 elements | 1,120.5 | 186.2 | 6.02× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,576.5 | 1,088.0 | 6.04× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 8,406.0 | 1,385.0 | 6.07× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,289.8 | 212.5 | 6.07× faster |
| linspace: retstep=True | 8 samples | 2,440.8 | 396.9 | 6.15× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,334.0 | 859.9 | 6.20× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,141.0 | 183.6 | 6.21× faster |
| random.randint | 1,024 elements | 18,239.9 | 2,931.7 | 6.22× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,539.0 | 890.1 | 6.22× faster |
| linspace: dtype=float64 | 8 samples | 2,535.2 | 406.8 | 6.23× faster |
| Output reuse: amin | 512 × 3, float64 | 8,618.9 | 1,375.8 | 6.26× faster |
| argmax | 3 elements | 759.5 | 120.4 | 6.31× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,561.6 | 405.5 | 6.32× faster |
| Output reuse: nansum | 512 × 3, float64 | 7,076.3 | 1,112.8 | 6.36× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,923.0 | 1,088.0 | 6.36× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,923.5 | 1,088.0 | 6.36× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,622.9 | 252.9 | 6.42× faster |
| argmin | 3 elements | 773.7 | 119.9 | 6.45× faster |
| Output reuse: amin | 8 × 3, float64 | 1,436.5 | 222.6 | 6.45× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,022.0 | 1,088.0 | 6.45× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 9,857.7 | 1,523.1 | 6.47× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 9,604.7 | 1,478.4 | 6.50× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,405.0 | 985.0 | 6.50× faster |
| sum | 1,024 elements | 1,115.6 | 170.0 | 6.56× faster |
| searchsorted | 3 elements | 622.9 | 94.6 | 6.58× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,934.0 | 890.0 | 6.67× faster |
| linspace: dtype=bool | 8 samples | 3,115.6 | 466.3 | 6.68× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 9,823.0 | 1,468.5 | 6.69× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,319.0 | 1,088.0 | 6.73× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,221.3 | 1,964.6 | 6.73× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,841.1 | 273.1 | 6.74× faster |
| isclose | 1,024 elements | 10,150.7 | 1,501.8 | 6.76× faster |
| zeros like | 1,024 elements | 896.3 | 132.4 | 6.77× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,233.6 | 182.1 | 6.77× faster |
| linspace: dtype=int64 | 8 samples | 3,165.2 | 466.3 | 6.79× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,418.0 | 1,088.0 | 6.82× faster |
| diagflat | 3 elements | 2,235.0 | 325.9 | 6.86× faster |
| ptp | 3 elements | 1,288.3 | 187.2 | 6.88× faster |
| tile | 1,024 elements | 2,252.7 | 325.4 | 6.92× faster |
| round | 3 elements | 667.4 | 96.0 | 6.95× faster |
| outer | 3 elements | 1,090.9 | 156.4 | 6.98× faster |
| ones like | 3 elements | 757.5 | 108.3 | 6.99× faster |
| Arguments: interp period | 8 elements | 5,025.6 | 718.3 | 7.00× faster |
| argsort | 3 elements, non-monotonic | 892.6 | 127.5 | 7.00× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,231.0 | 890.0 | 7.00× faster |
| zeros like | 3 elements | 657.1 | 92.9 | 7.07× faster |
| isneginf | 3 elements | 834.9 | 117.9 | 7.08× faster |
| linspace: endpoint=False | 8 samples | 2,187.8 | 307.6 | 7.11× faster |
| linspace | 1,024 elements | 3,067.6 | 429.5 | 7.14× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,715.0 | 788.0 | 7.25× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,835.5 | 791.0 | 7.38× faster |
| around | 3 elements | 746.8 | 100.2 | 7.45× faster |
| hstack | 1,024 elements | 2,371.6 | 316.9 | 7.48× faster |
| prod | 3 elements | 964.4 | 128.5 | 7.51× faster |
| any | 3 elements | 1,210.3 | 160.4 | 7.55× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,962.0 | 788.0 | 7.57× faster |
| cumprod | 3 elements | 883.8 | 114.6 | 7.71× faster |
| random.uniform | 3 elements | 1,095.8 | 141.2 | 7.76× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 27,124.5 | 3,461.6 | 7.84× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,901.8 | 242.7 | 7.84× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,366.8 | 3,471.6 | 7.88× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,996.0 | 887.0 | 7.89× faster |
| cumsum | 3 elements | 1,057.5 | 133.1 | 7.95× faster |
| nansum | 1,024 elements, finite/NaN | 4,276.1 | 537.4 | 7.96× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,725.0 | 841.0 | 8.00× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,680.8 | 333.8 | 8.03× faster |
| allclose | 1,024 elements | 11,377.7 | 1,412.7 | 8.05× faster |
| interp.unordered | 1,024 elements | 42,179.5 | 5,231.5 | 8.06× faster |
| fabs | 1,024 elements | 1,882.3 | 232.8 | 8.09× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,050.4 | 1,488.3 | 8.10× faster |
| 2D vector squared distance | pre-existing rows | 576.1 | 70.9 | 8.13× faster |
| amax | 3 elements | 874.5 | 107.6 | 8.13× faster |
| squared distance | 3 elements | 595.6 | 72.3 | 8.24× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 24,993.0 | 3,026.5 | 8.26× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,178.9 | 3,278.7 | 8.29× faster |
| amin | 3 elements | 885.6 | 106.8 | 8.29× faster |
| 3D vector squared distance | pre-existing rows | 589.0 | 70.9 | 8.31× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,948.6 | 2,962.2 | 8.42× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,725.0 | 3,036.4 | 8.47× faster |
| indices | 2 × 2 | 1,664.7 | 194.3 | 8.57× faster |
| sum | 3 elements | 949.6 | 109.9 | 8.64× faster |
| Output reuse: mean | 8 × 3, float64 | 2,397.5 | 273.1 | 8.78× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 25,596.4 | 2,907.8 | 8.80× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,202.8 | 248.0 | 8.88× faster |
| clip | 3 elements | 1,296.8 | 144.8 | 8.96× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,887.2 | 2,967.1 | 9.06× faster |
| isposinf | 3 elements | 1,065.6 | 117.4 | 9.08× faster |
| interp.periodic | 3 elements | 5,402.0 | 594.0 | 9.09× faster |
| linalg.norm | 3 elements | 707.6 | 77.5 | 9.13× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 16,996.3 | 1,856.5 | 9.16× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,962.5 | 212.4 | 9.24× faster |
| roll | 1,024 elements | 4,489.2 | 475.1 | 9.45× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,607.4 | 168.7 | 9.53× faster |
| cross | 1,024 × 3 | 16,001.2 | 1,676.7 | 9.54× faster |
| 2D vector length (norm) | pre-existing rows | 724.2 | 75.7 | 9.57× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,371.3 | 243.2 | 9.75× faster |
| 3D vector length (norm) | pre-existing rows | 738.3 | 75.5 | 9.78× faster |
| all | 3 elements | 1,108.0 | 112.6 | 9.84× faster |
| distance | 3 elements | 1,021.1 | 102.8 | 9.93× faster |
| 3D vector distance | pre-existing rows | 999.1 | 100.0 | 9.99× faster |
| 2D vector distance | pre-existing rows | 1,001.8 | 100.1 | 10.01× faster |
| sort | 1,024 elements, non-monotonic, repeated | 16,150.3 | 1,600.5 | 10.09× faster |
| mean | 1,024 elements | 1,893.9 | 186.2 | 10.17× faster |
| any | 1,024 elements | 1,407.2 | 137.1 | 10.26× faster |
| Arguments: unique equal nan | 8 elements | 4,383.5 | 424.8 | 10.32× faster |
| Output reuse: all | 512 × 3, float64 | 5,108.7 | 490.7 | 10.41× faster |
| Output reuse: any | 512 × 3, float64 | 4,997.3 | 475.4 | 10.51× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,056.8 | 744.2 | 10.83× faster |
| nansum | 3 elements, finite/NaN | 2,325.5 | 209.0 | 11.13× faster |
| Output reuse: std | 8 × 3, float64 | 5,634.7 | 505.8 | 11.14× faster |
| mean | 3 elements | 1,699.6 | 152.3 | 11.16× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,029.0 | 178.6 | 11.36× faster |
| linalg.det | 3 × 3 | 1,452.9 | 127.0 | 11.44× faster |
| determinant | 3 × 3 | 1,467.4 | 127.1 | 11.55× faster |
| unique: return counts | 8 elements | 4,276.5 | 367.2 | 11.65× faster |
| linspace | 3 elements | 2,386.9 | 193.3 | 12.35× faster |
| normalize | 3 elements | 1,139.2 | 90.7 | 12.56× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,842.6 | 222.5 | 12.78× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,645.0 | 595.3 | 12.84× faster |
| 3D vector normalization | pre-existing rows | 1,142.6 | 88.5 | 12.91× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,243.1 | 2,106.7 | 12.93× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,569.6 | 2,106.6 | 13.09× faster |
| 2D vector normalization | pre-existing rows | 1,148.1 | 87.5 | 13.12× faster |
| argwhere | 3 elements | 1,528.2 | 114.5 | 13.35× faster |
| Output reuse: var | 8 × 3, float64 | 5,316.0 | 394.5 | 13.48× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,411.9 | 545.7 | 13.58× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,302.5 | 1,992.9 | 13.70× faster |
| roll | 3 elements | 4,134.0 | 294.5 | 14.04× faster |
| Arguments: var correction | 8 × 3, float64 | 5,430.1 | 384.4 | 14.13× faster |
| tile | 3 elements | 1,952.6 | 137.6 | 14.19× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,814.3 | 404.6 | 14.37× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,342.0 | 1,884.1 | 14.51× faster |
| Arguments: unique options | 8 elements | 7,695.1 | 526.1 | 14.63× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,237.9 | 354.1 | 14.79× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,733.4 | 384.4 | 14.92× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,177.2 | 343.9 | 15.05× faster |
| nanmin | 3 elements, finite/NaN | 1,663.2 | 109.8 | 15.15× faster |
| Array protocol: contains | 3 int64 elements | 953.8 | 62.8 | 15.19× faster |
| nanmax | 3 elements, finite/NaN | 1,711.8 | 111.3 | 15.38× faster |
| Arguments: std correction | 8 × 3, float64 | 5,784.0 | 374.3 | 15.45× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,551.8 | 1,547.8 | 16.51× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,021.6 | 1,503.3 | 17.31× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,136.5 | 1,374.8 | 18.28× faster |
| sum function: out | 512 × 4 × 3, float64 | 25,967.3 | 1,355.0 | 19.16× faster |
| unique | 3 elements | 4,531.0 | 207.0 | 21.89× faster |
| Output reuse: ptp | 512 × 3, float64 | 16,160.4 | 723.3 | 22.34× faster |
| std | 3 elements | 5,126.2 | 181.1 | 28.31× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 18,656.2 | 617.1 | 30.23× faster |
| unique: axis=0, return index | 8 × 2 | 13,866.2 | 456.4 | 30.38× faster |
| isclose | 3 elements | 8,343.3 | 256.5 | 32.53× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 20,409.9 | 615.1 | 33.18× faster |
| unique: axis=0, return counts | 8 × 2 | 16,550.2 | 476.2 | 34.75× faster |
| unique: axis=0, return counts | 512 × 2 | 130,416.9 | 3,740.6 | 34.87× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 142,834.4 | 3,939.1 | 36.26× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 186,841.1 | 5,139.0 | 36.36× faster |
| unique: axis=0, return index | 512 × 2 | 135,725.3 | 3,383.4 | 40.12× faster |
| allclose | 3 elements | 9,488.4 | 143.7 | 66.03× faster |
| cross | 3 elements | 10,819.5 | 94.1 | 114.98× faster |
| 3D vector cross product | pre-existing rows | 10,468.4 | 90.8 | 115.29× faster |
| Array protocol: repr | 3 int64 elements | 12,564.9 | 104.6 | 120.12× faster |
| coplanar | 4 points | 13,895.5 | 46.1 | 301.42× faster |
| coplanar | 1,024 points | 675,448.4 | 963.5 | 701.04× faster |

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

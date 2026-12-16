# nvarray full benchmark (aarch64, linux)

**2026-12-16 00:13 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1992/1997**
Median nvarray vs NumPy: **2.17× faster** · Average nvarray vs NumPy: **3.73× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| ascontiguousarray **NumPy wins** | 3 elements | 58.6 | 60.6 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 59.1 | 61.1 | 1.03× slower |
| asarray **NumPy wins** | 3 elements | 58.1 | 59.6 | 1.03× slower |
| asarray **NumPy wins** | 1,024 elements | 58.6 | 60.1 | 1.03× slower |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 747.5 | 747.5 | same speed |
| Array protocol: len | 1,024 int64 elements | 49.7 | 49.5 | 1.00× faster |
| Array protocol: len | 3 int64 elements | 49.7 | 49.4 | 1.01× faster |
| Array method: tolist | 3 elements | 119.9 | 115.8 | 1.04× faster |
| Array method: tobytes | 1,024 elements | 194.2 | 186.0 | 1.04× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 81,946.5 | 77,872.7 | 1.05× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 69,881.4 | 65,689.0 | 1.06× faster |
| Arguments: array copy | 8 × 3, float64 | 151.5 | 141.5 | 1.07× faster |
| Arguments: asarray copy | 8 × 3, float64 | 151.5 | 141.5 | 1.07× faster |
| Arguments: array copy | 512 × 3, float64 | 151.5 | 141.5 | 1.07× faster |
| Arguments: asarray copy | 512 × 3, float64 | 151.5 | 141.4 | 1.07× faster |
| interp | 1,024 elements | 2,945.0 | 2,712.0 | 1.09× faster |
| Array method: tobytes | 3 elements | 89.8 | 81.8 | 1.10× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,027.2 | 935.5 | 1.10× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 67,813.3 | 60,975.0 | 1.11× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 897.0 | 797.5 | 1.12× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 897.0 | 797.0 | 1.13× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 896.0 | 796.0 | 1.13× faster |
| Array method: tolist.rows | 3 × 3 float64 | 193.5 | 171.3 | 1.13× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,169.6 | 1,032.9 | 1.13× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 54,900.5 | 48,158.3 | 1.14× faster |
| Arguments: astype copy | 8 × 3, float64 | 161.6 | 141.5 | 1.14× faster |
| Arguments: astype copy | 512 × 3, float64 | 161.7 | 141.5 | 1.14× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 798.0 | 698.0 | 1.14× faster |
| Array protocol: reversed | 3 int64 elements | 247.7 | 215.9 | 1.15× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,687.0 | 2,289.0 | 1.17× faster |
| Output reuse: sqrt | 512 × 3, float64 | 707.3 | 601.2 | 1.18× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,736.5 | 2,289.0 | 1.20× faster |
| Array method: tolist | 1,024 elements | 15,825.3 | 13,231.9 | 1.20× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 127.9 | 106.6 | 1.20× faster |
| Output reuse: sign | 512 × 3, float64 | 848.7 | 707.2 | 1.20× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,194.5 | 995.0 | 1.20× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 897.5 | 747.5 | 1.20× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,786.0 | 2,289.0 | 1.22× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,786.0 | 2,289.0 | 1.22× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,094.0 | 896.0 | 1.22× faster |
| shape | 1,024 elements | 158.7 | 129.9 | 1.22× faster |
| Array method: transpose | 1,024 elements | 197.6 | 161.7 | 1.22× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,095.0 | 896.0 | 1.22× faster |
| in-place power | 1,024 elements | 1,111.0 | 909.0 | 1.22× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,095.0 | 895.5 | 1.22× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,095.0 | 895.0 | 1.22× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,095.0 | 895.0 | 1.22× faster |
| Array method: prod | 1,024 elements | 1,429.0 | 1,155.7 | 1.24× faster |
| Output reuse: isinf | 512 × 3, float64 | 414.3 | 333.4 | 1.24× faster |
| Array method: ravel | 1,024 elements | 105.5 | 84.8 | 1.24× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 11,097.1 | 8,913.6 | 1.24× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 8,558.0 | 6,866.0 | 1.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 995.0 | 796.0 | 1.25× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 995.0 | 796.0 | 1.25× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 995.0 | 796.0 | 1.25× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 995.0 | 796.0 | 1.25× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 995.0 | 796.0 | 1.25× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,986.0 | 2,388.0 | 1.25× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 995.5 | 796.0 | 1.25× faster |
| round.decimals | 1,024 elements | 1,993.0 | 1,588.7 | 1.25× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,195.0 | 945.5 | 1.26× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 11,152.0 | 8,793.9 | 1.27× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 11,281.5 | 8,873.7 | 1.27× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,144.5 | 895.5 | 1.28× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,144.5 | 895.0 | 1.28× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,144.5 | 895.0 | 1.28× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,144.5 | 895.0 | 1.28× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,742.0 | 2,143.5 | 1.28× faster |
| Output reuse: isnan | 512 × 3, float64 | 414.2 | 323.3 | 1.28× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 897.0 | 698.0 | 1.29× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 897.0 | 698.0 | 1.29× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 897.0 | 698.0 | 1.29× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 897.0 | 698.0 | 1.29× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 897.0 | 698.0 | 1.29× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 897.0 | 698.0 | 1.29× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 897.0 | 698.0 | 1.29× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 897.0 | 698.0 | 1.29× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 897.0 | 698.0 | 1.29× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 896.0 | 697.0 | 1.29× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 897.5 | 698.0 | 1.29× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 898.0 | 698.0 | 1.29× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 898.0 | 698.0 | 1.29× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 898.0 | 698.0 | 1.29× faster |
| Array method: reshape | 1,024 elements | 154.3 | 119.6 | 1.29× faster |
| in-place mod | 1,024 elements | 2,222.0 | 1,717.0 | 1.29× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,095.0 | 845.5 | 1.30× faster |
| flip | 1,024 elements | 317.8 | 244.6 | 1.30× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,293.0 | 995.0 | 1.30× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,293.0 | 995.0 | 1.30× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,293.0 | 995.0 | 1.30× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,293.0 | 995.0 | 1.30× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,592.0 | 1,994.0 | 1.30× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,293.5 | 995.0 | 1.30× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,294.0 | 995.0 | 1.30× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,294.0 | 995.0 | 1.30× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,294.0 | 995.0 | 1.30× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,985.5 | 2,289.0 | 1.30× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,986.0 | 2,289.0 | 1.30× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,986.0 | 2,289.0 | 1.30× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 879.1 | 672.0 | 1.31× faster |
| bincount | 3 elements | 208.7 | 159.2 | 1.31× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 8,359.0 | 6,369.0 | 1.31× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,045.0 | 796.0 | 1.31× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,445.5 | 1,096.5 | 1.32× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,150.9 | 868.4 | 1.33× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,566.5 | 1,935.0 | 1.33× faster |
| Array method: ravel | 3 elements | 106.0 | 79.9 | 1.33× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,194.0 | 896.0 | 1.33× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,194.0 | 896.0 | 1.33× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,194.0 | 896.0 | 1.33× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,194.0 | 896.0 | 1.33× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,194.0 | 896.0 | 1.33× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,194.0 | 896.0 | 1.33× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,194.0 | 896.0 | 1.33× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,194.0 | 896.0 | 1.33× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,194.0 | 896.0 | 1.33× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 995.0 | 746.5 | 1.33× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,194.0 | 895.5 | 1.33× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,194.0 | 895.5 | 1.33× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,792.0 | 2,094.0 | 1.33× faster |
| in-place power | 3 elements | 808.0 | 606.0 | 1.33× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,196.1 | 897.0 | 1.33× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,195.0 | 896.0 | 1.33× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,194.0 | 895.0 | 1.33× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,194.0 | 895.0 | 1.33× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,194.0 | 895.0 | 1.33× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,194.0 | 895.0 | 1.33× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,194.0 | 895.0 | 1.33× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,194.0 | 895.0 | 1.33× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,194.0 | 895.0 | 1.33× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,194.0 | 895.0 | 1.33× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,194.0 | 895.0 | 1.33× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,194.0 | 895.0 | 1.33× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,194.0 | 895.0 | 1.33× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,197.0 | 897.0 | 1.33× faster |
| fromiter | 1,024 elements | 13,783.6 | 10,299.8 | 1.34× faster |
| hypot | 1,024 elements | 3,761.7 | 2,806.0 | 1.34× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,687.0 | 1,990.0 | 1.35× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,687.0 | 1,990.0 | 1.35× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,687.0 | 1,990.0 | 1.35× faster |
| Output reuse: multiply | 512 × 3, float64 | 581.0 | 429.5 | 1.35× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 888.9 | 656.8 | 1.35× faster |
| in-place mod | 3 elements | 960.0 | 707.0 | 1.36× faster |
| frombuffer.writable | 1,024 elements | 160.2 | 117.2 | 1.37× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,293.0 | 945.5 | 1.37× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,094.5 | 797.0 | 1.37× faster |
| minimum | 1,024 elements | 395.1 | 287.6 | 1.37× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,095.0 | 797.0 | 1.37× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,095.0 | 797.0 | 1.37× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,094.0 | 796.0 | 1.37× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,094.0 | 796.0 | 1.37× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,097.0 | 798.0 | 1.37× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,097.0 | 798.0 | 1.37× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,095.0 | 796.5 | 1.37× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,095.0 | 796.5 | 1.37× faster |
| sqrt out | 512 elements | 438.7 | 319.0 | 1.38× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,094.9 | 796.0 | 1.38× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,095.0 | 796.0 | 1.38× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,095.0 | 796.0 | 1.38× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,095.0 | 796.0 | 1.38× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,095.0 | 796.0 | 1.38× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,095.0 | 796.0 | 1.38× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,095.0 | 796.0 | 1.38× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,095.0 | 796.0 | 1.38× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,095.0 | 796.0 | 1.38× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,095.0 | 796.0 | 1.38× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,095.0 | 796.0 | 1.38× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,095.0 | 796.0 | 1.38× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,095.0 | 796.0 | 1.38× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,095.0 | 796.0 | 1.38× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,095.0 | 796.0 | 1.38× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,095.0 | 796.0 | 1.38× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,095.0 | 796.0 | 1.38× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,095.0 | 796.0 | 1.38× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,095.0 | 796.0 | 1.38× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,095.0 | 796.0 | 1.38× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,095.0 | 796.0 | 1.38× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,095.0 | 796.0 | 1.38× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,095.0 | 796.0 | 1.38× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,095.0 | 796.0 | 1.38× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,095.0 | 796.0 | 1.38× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,095.0 | 796.0 | 1.38× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,359.5 | 6,070.0 | 1.38× faster |
| Array method: transpose | 3 elements | 189.0 | 136.9 | 1.38× faster |
| Output reuse: degrees | 8 × 3, float64 | 293.0 | 212.2 | 1.38× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 897.0 | 648.5 | 1.38× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 8,260.0 | 5,971.0 | 1.38× faster |
| zeros | 1,024 elements | 179.6 | 129.6 | 1.39× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,244.0 | 896.0 | 1.39× faster |
| Output reuse: isfinite | 512 × 3, float64 | 394.1 | 282.9 | 1.39× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,156.0 | 6,568.0 | 1.39× faster |
| maximum | 1,024 elements | 410.1 | 293.6 | 1.40× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,172.1 | 838.7 | 1.40× faster |
| true divide | 1,024 elements | 433.4 | 310.0 | 1.40× faster |
| sqrt | 1,024 elements | 497.6 | 355.5 | 1.40× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,394.0 | 995.0 | 1.40× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,290.5 | 2,343.5 | 1.40× faster |
| count nonzero | 1,024 elements | 438.6 | 312.3 | 1.40× faster |
| arange | 1,024 elements | 538.8 | 382.6 | 1.41× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,545.5 | 1,096.0 | 1.41× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,194.0 | 846.0 | 1.41× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,194.0 | 846.0 | 1.41× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,194.0 | 846.0 | 1.41× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,194.0 | 846.0 | 1.41× faster |
| unique | 1,024 elements | 7,242.3 | 5,131.0 | 1.41× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,196.5 | 847.5 | 1.41× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,194.0 | 845.5 | 1.41× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,194.0 | 845.5 | 1.41× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,194.0 | 845.5 | 1.41× faster |
| Arguments: empty like shape | 512 × 3, float64 | 343.6 | 242.5 | 1.42× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,522.5 | 5,279.4 | 1.42× faster |
| Output reuse: logical not | 8 × 3, float64 | 288.0 | 202.1 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 995.0 | 697.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 995.0 | 697.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 995.0 | 697.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 995.0 | 697.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 995.0 | 697.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 995.0 | 697.0 | 1.43× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 995.0 | 697.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 995.5 | 697.0 | 1.43× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 997.0 | 698.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 995.0 | 696.5 | 1.43× faster |
| in-place floor divide | 3 elements | 1,010.0 | 707.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 996.0 | 697.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 996.0 | 697.0 | 1.43× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 997.5 | 698.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 995.0 | 696.0 | 1.43× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 333.4 | 232.4 | 1.43× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,786.0 | 1,940.5 | 1.44× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,144.5 | 797.0 | 1.44× faster |
| Output reuse: arctan | 512 × 3, float64 | 4,309.4 | 2,990.8 | 1.44× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,294.0 | 896.0 | 1.44× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,294.0 | 896.0 | 1.44× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,296.0 | 897.0 | 1.44× faster |
| empty | 1,024 elements | 132.9 | 91.9 | 1.45× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,390.0 | 2,343.0 | 1.45× faster |
| concatenate | 1,024 elements | 623.0 | 430.5 | 1.45× faster |
| random.seed | seed value | 1,188.2 | 820.8 | 1.45× faster |
| sign | 1,024 elements | 637.6 | 440.2 | 1.45× faster |
| divide | 1,024 elements | 426.0 | 294.1 | 1.45× faster |
| multiply | 1,024 elements | 406.3 | 280.2 | 1.45× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,443.0 | 995.0 | 1.45× faster |
| Output reuse: radians | 8 × 3, float64 | 293.1 | 202.1 | 1.45× faster |
| concatenate | 3 elements | 383.5 | 264.3 | 1.45× faster |
| Arguments: fromiter count | 512 Python integers | 7,002.1 | 4,824.7 | 1.45× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,478.0 | 3,085.0 | 1.45× faster |
| subtract | 1,024 elements | 408.2 | 280.9 | 1.45× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,595.0 | 1,097.0 | 1.45× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,185.0 | 2,189.0 | 1.46× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,185.0 | 2,189.0 | 1.46× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,333.5 | 2,288.0 | 1.46× faster |
| nvarray | 3 elements | 119.2 | 81.7 | 1.46× faster |
| Array method: reshape | 3 elements | 151.5 | 103.8 | 1.46× faster |
| Output reuse: signbit | 512 × 3, float64 | 383.9 | 262.7 | 1.46× faster |
| atleast 1d | 1,024 elements | 178.4 | 121.8 | 1.46× faster |
| add | 1,024 elements | 414.5 | 282.9 | 1.47× faster |
| squeeze | 1 × 3 | 222.3 | 151.6 | 1.47× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,379.0 | 2,986.0 | 1.47× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,095.0 | 746.5 | 1.47× faster |
| divmod | 1,024 elements | 4,500.4 | 3,066.1 | 1.47× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,686.0 | 3,191.0 | 1.47× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,686.0 | 3,190.0 | 1.47× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,393.0 | 945.5 | 1.47× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,396.0 | 947.5 | 1.47× faster |
| Output reuse: square | 8 × 3, float64 | 282.9 | 192.0 | 1.47× faster |
| fabs | 3 elements | 207.2 | 140.5 | 1.47× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,085.0 | 2,090.0 | 1.48× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,085.0 | 2,089.5 | 1.48× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,390.0 | 2,293.0 | 1.48× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,383.0 | 2,288.0 | 1.48× faster |
| flip | 3 elements | 339.1 | 228.9 | 1.48× faster |
| Output reuse: trunc | 512 × 3, float64 | 434.5 | 293.0 | 1.48× faster |
| Output reuse: floor | 512 × 3, float64 | 434.5 | 293.0 | 1.48× faster |
| Output reuse: square | 512 × 3, float64 | 434.5 | 293.0 | 1.48× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,287.5 | 2,891.0 | 1.48× faster |
| pow | 1,024 elements | 6,374.5 | 4,287.3 | 1.49× faster |
| isinf | 1,024 elements | 311.8 | 209.7 | 1.49× faster |
| Output reuse: add | 512 × 3, float64 | 586.0 | 394.1 | 1.49× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,057.7 | 4,738.8 | 1.49× faster |
| zeros | 3 elements | 120.1 | 80.3 | 1.50× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 897.0 | 599.0 | 1.50× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,194.0 | 797.0 | 1.50× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,344.7 | 2,899.9 | 1.50× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,194.5 | 797.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,196.0 | 798.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,196.0 | 798.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,196.0 | 798.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,196.0 | 798.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 897.0 | 598.5 | 1.50× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,194.0 | 796.5 | 1.50× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,194.0 | 796.5 | 1.50× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,194.0 | 796.5 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,093.0 | 1,396.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,196.5 | 798.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,196.5 | 798.0 | 1.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,492.0 | 995.0 | 1.50× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 636.4 | 424.4 | 1.50× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,194.0 | 796.0 | 1.50× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,194.0 | 796.0 | 1.50× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,194.0 | 796.0 | 1.50× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,194.0 | 796.0 | 1.50× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,388.0 | 1,592.0 | 1.50× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,194.0 | 796.0 | 1.50× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,194.0 | 796.0 | 1.50× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,194.0 | 796.0 | 1.50× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,194.0 | 796.0 | 1.50× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,194.0 | 796.0 | 1.50× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,194.0 | 796.0 | 1.50× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,194.0 | 796.0 | 1.50× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,194.0 | 796.0 | 1.50× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,194.0 | 796.0 | 1.50× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,194.0 | 796.0 | 1.50× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,194.0 | 796.0 | 1.50× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,194.0 | 796.0 | 1.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,197.0 | 798.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,197.0 | 798.0 | 1.50× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,392.5 | 1,595.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,197.0 | 798.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,197.0 | 798.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,197.0 | 798.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,197.0 | 798.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,197.0 | 798.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,197.0 | 798.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,197.0 | 798.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,197.0 | 798.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,197.0 | 798.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,197.0 | 798.0 | 1.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,094.0 | 1,396.0 | 1.50× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,197.0 | 798.0 | 1.50× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 897.0 | 598.0 | 1.50× faster |
| in-place bitwise and | 1,024 elements | 1,212.0 | 808.0 | 1.50× faster |
| in-place bitwise or | 1,024 elements | 1,212.0 | 808.0 | 1.50× faster |
| Output reuse: ceil | 512 × 3, float64 | 424.4 | 282.9 | 1.50× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,284.0 | 2,189.0 | 1.50× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,091.3 | 727.4 | 1.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,194.5 | 796.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,197.0 | 797.5 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,197.0 | 797.5 | 1.50× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,195.0 | 796.0 | 1.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,195.0 | 796.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,197.0 | 797.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,197.0 | 797.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,197.0 | 797.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,197.0 | 797.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,197.0 | 797.0 | 1.50× faster |
| Arguments: round decimals | 512 × 3, float64 | 1,980.4 | 1,318.6 | 1.50× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,299.9 | 4,183.1 | 1.51× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,287.0 | 2,841.5 | 1.51× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,480.0 | 1,640.9 | 1.51× faster |
| isnan | 1,024 elements | 316.3 | 209.2 | 1.51× faster |
| Output reuse: subtract | 512 × 3, float64 | 596.2 | 394.0 | 1.51× faster |
| ndim | 3 elements | 138.5 | 91.5 | 1.51× faster |
| empty | 3 elements | 115.8 | 76.5 | 1.51× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,015.2 | 3,310.2 | 1.52× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,378.5 | 2,886.0 | 1.52× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,379.0 | 2,886.0 | 1.52× faster |
| var | 1,024 elements | 5,157.2 | 3,391.7 | 1.52× faster |
| Output reuse: divmod | 8 × 3, float64 | 737.6 | 485.0 | 1.52× faster |
| Output reuse: remainder | 512 × 3, float64 | 6,901.0 | 4,536.7 | 1.52× faster |
| Output reuse: log1p | 8 × 3, float64 | 368.8 | 242.4 | 1.52× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,190.0 | 2,094.0 | 1.52× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,185.0 | 2,090.0 | 1.52× faster |
| atleast 1d | 3 elements | 193.5 | 126.8 | 1.53× faster |
| where(condition): 1d | 8 elements | 289.2 | 189.5 | 1.53× faster |
| integer mod | 1,024 elements, int64 | 1,476.0 | 966.6 | 1.53× faster |
| Arguments: fromiter count | 8 Python integers | 525.2 | 343.6 | 1.53× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,015.2 | 3,280.3 | 1.53× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,587.0 | 1,692.0 | 1.53× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,296.0 | 847.5 | 1.53× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,587.0 | 1,691.0 | 1.53× faster |
| arctan | 1,024 elements | 3,234.0 | 2,110.7 | 1.53× faster |
| indices | 32 × 32 | 2,207.2 | 1,440.2 | 1.53× faster |
| operator.floordiv | 1,024 elements | 1,092.2 | 712.6 | 1.53× faster |
| integer remainder | 1,024 elements, int64 | 1,476.3 | 962.6 | 1.53× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,289.0 | 1,492.5 | 1.53× faster |
| Output reuse: abs | 512 × 3, float64 | 434.5 | 283.0 | 1.54× faster |
| var | 3 elements | 4,386.1 | 2,856.0 | 1.54× faster |
| copysign | 3 elements | 236.0 | 153.1 | 1.54× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 717.4 | 464.8 | 1.54× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,691.5 | 1,095.0 | 1.54× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,383.0 | 2,190.0 | 1.54× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,692.0 | 1,095.0 | 1.55× faster |
| Output reuse: arctan | 8 × 3, float64 | 343.5 | 222.3 | 1.55× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,384.0 | 2,189.5 | 1.55× faster |
| Output reuse: log2 | 8 × 3, float64 | 343.6 | 222.3 | 1.55× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,384.0 | 2,189.0 | 1.55× faster |
| fromiter | 3 elements | 359.8 | 232.5 | 1.55× faster |
| fmin | 3 elements | 234.0 | 151.1 | 1.55× faster |
| take | 1,024 elements | 1,260.3 | 813.1 | 1.55× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,085.0 | 1,990.0 | 1.55× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,396.0 | 897.0 | 1.56× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,396.0 | 897.0 | 1.56× faster |
| frombuffer.writable | 3 elements | 159.7 | 102.6 | 1.56× faster |
| integer floor divide | 1,024 elements, int64 | 1,087.0 | 697.1 | 1.56× faster |
| Arguments: transpose axes | 8 × 3, float64 | 394.0 | 252.6 | 1.56× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 8,309.5 | 5,324.5 | 1.56× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 646.6 | 414.3 | 1.56× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,488.0 | 1,593.0 | 1.56× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,246.5 | 798.0 | 1.56× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,244.0 | 796.0 | 1.56× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,246.5 | 797.5 | 1.56× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,369.5 | 1,515.6 | 1.56× faster |
| Output reuse: rint | 512 × 3, float64 | 434.5 | 277.9 | 1.56× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,246.5 | 797.0 | 1.56× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,246.5 | 797.0 | 1.56× faster |
| Arguments: bincount weights | 8 elements | 363.7 | 232.4 | 1.56× faster |
| nvarray | 1,024 elements | 181.7 | 116.1 | 1.57× faster |
| float64 | scalar 3 | 110.7 | 70.7 | 1.57× faster |
| floor divide | 1,024 elements | 4,138.9 | 2,642.2 | 1.57× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 808.2 | 515.3 | 1.57× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,290.0 | 2,094.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,284.0 | 2,090.0 | 1.57× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,097.0 | 698.0 | 1.57× faster |
| trunc | 3 elements | 227.4 | 144.5 | 1.57× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,160.0 | 5,175.0 | 1.58× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,161.0 | 5,175.0 | 1.58× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 12,788.0 | 8,061.0 | 1.59× faster |
| radians | 3 elements | 199.4 | 125.6 | 1.59× faster |
| Output reuse: log | 8 × 3, float64 | 353.6 | 222.3 | 1.59× faster |
| iterable | 3 elements | 99.0 | 62.2 | 1.59× faster |
| mod | 1,024 elements | 4,150.2 | 2,607.3 | 1.59× faster |
| logical xor | 1,024 elements | 797.5 | 501.0 | 1.59× faster |
| Arguments: take clip | 512 × 3, float64 | 1,692.4 | 1,060.9 | 1.60× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 8,260.0 | 5,175.0 | 1.60× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 8,260.0 | 5,174.5 | 1.60× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 10,648.0 | 6,668.0 | 1.60× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,146.6 | 717.9 | 1.60× faster |
| Output reuse: log | 512 × 3, float64 | 5,072.3 | 3,172.7 | 1.60× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,184.0 | 1,991.0 | 1.60× faster |
| Arguments: empty like shape | 8 × 3, float64 | 323.3 | 202.1 | 1.60× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,388.0 | 1,492.5 | 1.60× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,389.0 | 1,493.0 | 1.60× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,191.0 | 1,994.0 | 1.60× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,191.0 | 1,994.0 | 1.60× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,185.0 | 1,990.0 | 1.60× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,388.0 | 1,492.0 | 1.60× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,388.0 | 1,492.0 | 1.60× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,196.5 | 747.5 | 1.60× faster |
| iterable | 1,024 elements | 98.0 | 61.1 | 1.60× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,444.7 | 899.9 | 1.61× faster |
| Output reuse: negative | 512 × 3, float64 | 454.7 | 282.9 | 1.61× faster |
| Output reuse: maximum | 512 × 3, float64 | 747.7 | 464.8 | 1.61× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,445.5 | 898.0 | 1.61× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 2,892.0 | 1,794.0 | 1.61× faster |
| Output reuse: minimum | 512 × 3, float64 | 757.8 | 469.8 | 1.61× faster |
| power | 3 elements | 225.5 | 139.6 | 1.62× faster |
| fmin | 1,024 elements | 437.6 | 270.9 | 1.62× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 424.4 | 262.7 | 1.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,094.0 | 1,296.0 | 1.62× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 767.9 | 474.9 | 1.62× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 768.0 | 474.9 | 1.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,390.0 | 2,094.0 | 1.62× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 343.5 | 212.1 | 1.62× faster |
| sin out | 8 elements | 299.1 | 184.5 | 1.62× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 449.3 | 276.8 | 1.62× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,296.0 | 798.0 | 1.62× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,296.0 | 798.0 | 1.62× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,296.0 | 798.0 | 1.62× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,296.0 | 798.0 | 1.62× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,296.0 | 798.0 | 1.62× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,293.0 | 796.0 | 1.62× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,293.0 | 796.0 | 1.62× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,293.0 | 796.0 | 1.62× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,587.0 | 1,592.0 | 1.62× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,587.0 | 1,592.0 | 1.62× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,293.5 | 796.0 | 1.62× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,296.0 | 797.5 | 1.63× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,234.5 | 1,990.0 | 1.63× faster |
| random.rand | 1,024 elements | 3,734.5 | 2,297.6 | 1.63× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,294.0 | 796.0 | 1.63× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,294.0 | 796.0 | 1.63× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,294.0 | 796.0 | 1.63× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,294.0 | 796.0 | 1.63× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,294.0 | 796.0 | 1.63× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,296.0 | 797.0 | 1.63× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,296.0 | 797.0 | 1.63× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,296.0 | 797.0 | 1.63× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,086.8 | 668.0 | 1.63× faster |
| arcsin | 3 elements | 211.7 | 129.9 | 1.63× faster |
| less equal | 1,024 elements | 363.6 | 222.7 | 1.63× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 7,962.0 | 4,876.0 | 1.63× faster |
| signbit | 1,024 elements | 312.8 | 191.5 | 1.63× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,763.8 | 2,303.8 | 1.63× faster |
| integer less | 1,024 elements, int64 | 368.1 | 225.3 | 1.63× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 10,250.0 | 6,269.5 | 1.63× faster |
| Output reuse: arcsin | 8 × 3, float64 | 363.7 | 222.3 | 1.64× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 363.7 | 222.2 | 1.64× faster |
| array | 3 elements | 199.0 | 121.4 | 1.64× faster |
| around.decimals | 1,024 elements | 1,978.8 | 1,205.2 | 1.64× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,289.0 | 1,394.0 | 1.64× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,293.0 | 1,396.1 | 1.64× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,146.5 | 698.0 | 1.64× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,293.0 | 1,396.0 | 1.64× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,293.0 | 1,396.0 | 1.64× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,293.5 | 1,396.0 | 1.64× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 9,156.0 | 5,573.0 | 1.64× faster |
| greater equal | 1,024 elements | 373.5 | 227.3 | 1.64× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,293.0 | 1,395.0 | 1.64× faster |
| degrees | 3 elements | 198.9 | 121.0 | 1.64× faster |
| integer less equal | 1,024 elements, int64 | 371.9 | 226.1 | 1.64× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 10,151.0 | 6,170.0 | 1.65× faster |
| integer greater equal | 1,024 elements, int64 | 372.5 | 226.4 | 1.65× faster |
| fmax | 1,024 elements | 454.8 | 276.4 | 1.65× faster |
| rad2deg | 3 elements | 196.4 | 119.3 | 1.65× faster |
| Output reuse: trunc | 8 × 3, float64 | 282.9 | 171.8 | 1.65× faster |
| Output reuse: isfinite | 8 × 3, float64 | 282.9 | 171.8 | 1.65× faster |
| Output reuse: signbit | 8 × 3, float64 | 282.9 | 171.8 | 1.65× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,396.0 | 847.5 | 1.65× faster |
| Output reuse: sqrt | 8 × 3, float64 | 282.9 | 171.7 | 1.65× faster |
| Output reuse: exp | 8 × 3, float64 | 333.5 | 202.1 | 1.65× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,284.0 | 1,990.0 | 1.65× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,284.0 | 1,990.0 | 1.65× faster |
| operator.divmod | 1,024 elements | 1,768.7 | 1,070.0 | 1.65× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,143.5 | 1,296.0 | 1.65× faster |
| vecdot | 1,024 elements | 739.3 | 446.7 | 1.66× faster |
| Output reuse: logical not | 512 × 3, float64 | 838.6 | 505.2 | 1.66× faster |
| integer divmod | 1,024 elements, int64 | 1,753.9 | 1,056.5 | 1.66× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 4,636.5 | 2,792.0 | 1.66× faster |
| deg2rad | 3 elements | 197.3 | 118.7 | 1.66× faster |
| integer greater | 1,024 elements, int64 | 375.6 | 225.9 | 1.66× faster |
| Output reuse: log1p | 512 × 3, float64 | 6,355.5 | 3,819.4 | 1.66× faster |
| in-place bitwise and | 3 elements | 1,010.0 | 606.0 | 1.67× faster |
| in-place bitwise xor | 3 elements | 1,010.0 | 606.0 | 1.67× faster |
| in-place left shift | 3 elements | 1,010.0 | 606.0 | 1.67× faster |
| in-place right shift | 3 elements | 1,010.0 | 606.0 | 1.67× faster |
| Output reuse: expm1 | 8 × 3, float64 | 353.7 | 212.2 | 1.67× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,495.5 | 897.0 | 1.67× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 997.0 | 598.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 997.0 | 598.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 997.0 | 598.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 997.0 | 598.0 | 1.67× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,483.0 | 2,089.0 | 1.67× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,488.0 | 1,492.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 997.5 | 598.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 998.0 | 598.0 | 1.67× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 8,061.0 | 4,826.5 | 1.67× faster |
| frombuffer | 1,024 elements | 192.5 | 115.2 | 1.67× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 8,161.0 | 4,876.5 | 1.67× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,334.0 | 1,990.0 | 1.68× faster |
| less | 1,024 elements | 374.6 | 223.4 | 1.68× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,686.0 | 2,792.0 | 1.68× faster |
| expm1 | 3 elements | 213.8 | 127.3 | 1.68× faster |
| power | 1,024 elements | 6,187.4 | 3,682.1 | 1.68× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 3,689.0 | 2,194.0 | 1.68× faster |
| greater | 1,024 elements | 373.8 | 222.1 | 1.68× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,190.5 | 1,894.5 | 1.68× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,190.0 | 1,894.0 | 1.68× faster |
| prod | 1,024 elements | 1,885.3 | 1,119.3 | 1.68× faster |
| Output reuse: rint | 8 × 3, float64 | 272.8 | 161.7 | 1.69× faster |
| Arguments: tobytes order | 8 × 3, float64 | 272.7 | 161.6 | 1.69× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 545.6 | 323.3 | 1.69× faster |
| sqrt out | 8 elements | 269.2 | 159.5 | 1.69× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,692.0 | 1,595.0 | 1.69× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,687.0 | 1,592.0 | 1.69× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,687.0 | 1,592.0 | 1.69× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,687.0 | 1,592.0 | 1.69× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,687.0 | 1,592.0 | 1.69× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,343.5 | 796.0 | 1.69× faster |
| log | 1,024 elements | 3,367.9 | 1,995.0 | 1.69× faster |
| Array method: astype | 1,024 elements | 423.3 | 250.7 | 1.69× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,366.0 | 807.6 | 1.69× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,284.0 | 1,940.5 | 1.69× faster |
| multiply | 3 elements | 220.4 | 130.2 | 1.69× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,194.0 | 1,296.0 | 1.69× faster |
| add | 3 elements | 223.9 | 132.1 | 1.69× faster |
| Output reuse: sinh | 8 × 3, float64 | 394.1 | 232.4 | 1.70× faster |
| Output reuse: isnan | 8 × 3, float64 | 282.9 | 166.7 | 1.70× faster |
| Output reuse: invert | 8 × 3, int64 | 282.9 | 166.7 | 1.70× faster |
| integer equal | 1,024 elements, int64 | 372.0 | 219.2 | 1.70× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,254.7 | 4,274.1 | 1.70× faster |
| Output reuse: isinf | 8 × 3, float64 | 283.0 | 166.7 | 1.70× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,537.5 | 1,493.0 | 1.70× faster |
| Output reuse: concatenate | 8 × 3, float64 | 515.3 | 303.1 | 1.70× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 464.8 | 272.8 | 1.70× faster |
| pow | 3 elements | 245.2 | 143.8 | 1.71× faster |
| subtract | 3 elements | 224.6 | 131.7 | 1.71× faster |
| Output reuse: sign | 8 × 3, float64 | 293.0 | 171.8 | 1.71× faster |
| equal | 1,024 elements | 377.6 | 221.3 | 1.71× faster |
| Output reuse: positive | 8 × 3, float64 | 293.0 | 171.7 | 1.71× faster |
| Output reuse: fabs | 8 × 3, float64 | 293.0 | 171.7 | 1.71× faster |
| log1p | 3 elements | 221.3 | 129.4 | 1.71× faster |
| Array method: copy | 3 elements | 160.1 | 93.6 | 1.71× faster |
| diagonal | 32 × 32 | 490.2 | 286.5 | 1.71× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,194.0 | 697.0 | 1.71× faster |
| in-place bitwise xor | 1,024 elements | 1,212.0 | 707.5 | 1.71× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,196.0 | 698.0 | 1.71× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,196.0 | 698.0 | 1.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,196.0 | 698.0 | 1.71× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,196.1 | 698.0 | 1.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,196.1 | 698.0 | 1.71× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,582.0 | 2,090.0 | 1.71× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,196.5 | 698.0 | 1.71× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,393.0 | 1,396.0 | 1.71× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,393.0 | 1,396.0 | 1.71× faster |
| in-place left shift | 1,024 elements | 1,212.0 | 707.0 | 1.71× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,583.0 | 2,090.0 | 1.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,197.0 | 698.0 | 1.71× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,197.0 | 698.0 | 1.71× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,389.0 | 1,393.0 | 1.72× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,077.3 | 2,960.5 | 1.72× faster |
| log | 3 elements | 213.2 | 124.3 | 1.72× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 520.3 | 303.1 | 1.72× faster |
| remainder | 3 elements | 224.4 | 130.7 | 1.72× faster |
| integer operator.greater | 1,024 elements, int64 | 389.1 | 226.4 | 1.72× faster |
| Arguments: take clip | 8 × 3, float64 | 712.2 | 414.3 | 1.72× faster |
| integer operator.equal | 1,024 elements, int64 | 387.9 | 225.5 | 1.72× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,682.0 | 2,139.5 | 1.72× faster |
| Array method: flatten | 3 elements | 160.3 | 93.1 | 1.72× faster |
| Array method: copy | 1,024 elements | 303.8 | 176.3 | 1.72× faster |
| square | 3 elements | 209.2 | 121.3 | 1.72× faster |
| Output reuse: log10 | 8 × 3, float64 | 384.0 | 222.3 | 1.73× faster |
| fmin.different | 1,024 elements | 370.4 | 214.2 | 1.73× faster |
| remainder | 1,024 elements | 4,391.3 | 2,538.9 | 1.73× faster |
| Array protocol: unpickle | 3 int64 elements | 2,272.8 | 1,314.0 | 1.73× faster |
| arcsinh | 1,024 elements | 6,064.3 | 3,504.9 | 1.73× faster |
| bitwise and | 1,024 elements | 429.7 | 248.2 | 1.73× faster |
| integer multiply | 1,024 elements, int64 | 571.2 | 329.9 | 1.73× faster |
| log2 | 1,024 elements | 3,441.7 | 1,987.4 | 1.73× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,587.0 | 1,493.0 | 1.73× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 10,001.5 | 5,772.0 | 1.73× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,296.0 | 747.5 | 1.73× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,296.0 | 747.5 | 1.73× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,588.0 | 1,492.0 | 1.73× faster |
| trunc | 1,024 elements | 406.8 | 234.5 | 1.73× faster |
| Output reuse: round | 512 × 3, float64 | 929.6 | 535.5 | 1.74× faster |
| Array method: flatten | 1,024 elements | 306.9 | 176.7 | 1.74× faster |
| integer operator.less equal | 1,024 elements, int64 | 391.2 | 225.2 | 1.74× faster |
| frombuffer | 3 elements | 190.5 | 109.6 | 1.74× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 474.9 | 272.8 | 1.74× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 474.9 | 272.8 | 1.74× faster |
| Output reuse: greater equal | 512 × 3, float64 | 545.6 | 313.3 | 1.74× faster |
| Output reuse: equal | 512 × 3, float64 | 545.6 | 313.2 | 1.74× faster |
| Output reuse: less equal | 512 × 3, float64 | 545.6 | 313.2 | 1.74× faster |
| isfinite | 1,024 elements | 310.8 | 178.4 | 1.74× faster |
| integer operator.less | 1,024 elements, int64 | 393.6 | 225.9 | 1.74× faster |
| mod | 3 elements | 228.5 | 131.1 | 1.74× faster |
| Arguments: bincount weights | 512 elements | 899.3 | 515.3 | 1.75× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 838.6 | 480.0 | 1.75× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,483.0 | 1,991.0 | 1.75× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,396.0 | 798.0 | 1.75× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,396.0 | 798.0 | 1.75× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,396.0 | 798.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,094.0 | 1,197.0 | 1.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,094.0 | 1,197.0 | 1.75× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,396.0 | 798.0 | 1.75× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,396.0 | 798.0 | 1.75× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,787.0 | 1,593.0 | 1.75× faster |
| Output reuse: abs | 8 × 3, float64 | 282.9 | 161.7 | 1.75× faster |
| Output reuse: negative | 8 × 3, float64 | 282.9 | 161.7 | 1.75× faster |
| Output reuse: floor | 8 × 3, float64 | 282.9 | 161.7 | 1.75× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 8,359.5 | 4,777.0 | 1.75× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,393.0 | 796.0 | 1.75× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,393.0 | 796.0 | 1.75× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,393.0 | 796.0 | 1.75× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,786.0 | 1,592.0 | 1.75× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,393.0 | 796.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,094.0 | 1,196.5 | 1.75× faster |
| Output reuse: cos | 8 × 3, float64 | 353.7 | 202.1 | 1.75× faster |
| Output reuse: arccos | 8 × 3, float64 | 353.7 | 202.1 | 1.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,791.5 | 1,595.0 | 1.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,094.0 | 1,196.1 | 1.75× faster |
| Array method: all | 1,024 elements | 718.4 | 410.0 | 1.75× faster |
| not equal | 1,024 elements | 397.5 | 226.7 | 1.75× faster |
| integer subtract | 1,024 elements, int64 | 441.2 | 251.1 | 1.76× faster |
| left shift | 1,024 elements | 478.0 | 272.0 | 1.76× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 8,409.0 | 4,777.0 | 1.76× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,765.8 | 2,136.9 | 1.76× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,991.0 | 1,695.0 | 1.76× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,991.0 | 1,695.0 | 1.76× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 2,991.0 | 1,695.0 | 1.76× faster |
| Arguments: astype dtype | 512 × 3, float64 | 606.3 | 343.5 | 1.77× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,637.5 | 1,492.0 | 1.77× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,852.0 | 5,573.0 | 1.77× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,852.0 | 5,572.5 | 1.77× faster |
| log1p | 1,024 elements | 4,598.4 | 2,600.9 | 1.77× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,293.0 | 1,296.0 | 1.77× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,294.0 | 1,296.0 | 1.77× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,459.0 | 4,777.0 | 1.77× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 9,568.6 | 5,390.5 | 1.78× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,776.5 | 2,687.0 | 1.78× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,554.0 | 5,374.0 | 1.78× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,554.0 | 5,373.5 | 1.78× faster |
| atleast 2d | 1,024 elements | 335.5 | 188.5 | 1.78× faster |
| ndim | 1,024 elements | 139.5 | 78.3 | 1.78× faster |
| bitwise or | 1,024 elements | 450.3 | 252.6 | 1.78× faster |
| integer operator.multiply | 1,024 elements, int64 | 583.2 | 327.0 | 1.78× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,488.0 | 1,393.0 | 1.79× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,488.0 | 1,393.0 | 1.79× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,488.0 | 1,393.0 | 1.79× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,488.0 | 1,393.0 | 1.79× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,488.0 | 1,393.0 | 1.79× faster |
| Arguments: astype dtype | 8 × 3, float64 | 252.6 | 141.4 | 1.79× faster |
| isfinite | 3 elements | 215.8 | 120.8 | 1.79× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 848.7 | 474.8 | 1.79× faster |
| float64 | scalar 1,024 | 128.4 | 71.8 | 1.79× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,695.0 | 947.5 | 1.79× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,384.0 | 1,890.0 | 1.79× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 434.5 | 242.5 | 1.79× faster |
| integer not equal | 1,024 elements, int64 | 403.0 | 224.8 | 1.79× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,587.5 | 1,443.0 | 1.79× faster |
| operator.xor | 1,024 elements | 446.6 | 248.8 | 1.80× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 450.7 | 250.7 | 1.80× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,694.9 | 942.2 | 1.80× faster |
| Output reuse: tan | 8 × 3, float64 | 363.7 | 202.1 | 1.80× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,687.0 | 1,493.0 | 1.80× faster |
| where(condition): 2d | 8 × 2 | 448.7 | 249.3 | 1.80× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,687.0 | 1,492.0 | 1.80× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,687.0 | 1,492.0 | 1.80× faster |
| in-place floor divide | 1,024 elements | 1,819.0 | 1,010.0 | 1.80× faster |
| right shift | 1,024 elements | 513.9 | 284.4 | 1.81× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,677.0 | 2,588.0 | 1.81× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,782.0 | 2,090.0 | 1.81× faster |
| integer minimum | 1,024 elements, int64 | 407.3 | 225.0 | 1.81× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,558.0 | 4,726.5 | 1.81× faster |
| Output reuse: ceil | 8 × 3, float64 | 293.0 | 161.7 | 1.81× faster |
| integer operator.subtract | 1,024 elements, int64 | 449.5 | 248.0 | 1.81× faster |
| Output reuse: vecdot | 8 × 3, float64 | 495.1 | 272.8 | 1.81× faster |
| in-place bitwise or | 3 elements | 1,010.0 | 555.5 | 1.82× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 9,952.0 | 5,473.0 | 1.82× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,085.0 | 1,692.0 | 1.82× faster |
| Output reuse: floor divide | 8 × 3, float64 | 480.0 | 262.7 | 1.83× faster |
| Output reuse: take | 512 × 3, float64 | 1,793.5 | 980.1 | 1.83× faster |
| logical xor | 3 elements | 222.9 | 121.8 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,097.0 | 599.0 | 1.83× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,096.5 | 598.5 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,097.0 | 598.5 | 1.83× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,194.0 | 1,197.0 | 1.83× faster |
| Output reuse: take | 8 × 3, float64 | 1,000.3 | 545.6 | 1.83× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,190.0 | 1,194.5 | 1.83× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,736.5 | 1,492.0 | 1.83× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,736.5 | 1,492.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,097.0 | 598.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,097.0 | 598.0 | 1.83× faster |
| copy | 1,024 elements | 442.7 | 241.0 | 1.84× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 4,586.0 | 2,493.0 | 1.84× faster |
| Arguments: transpose axes | 512 × 3, float64 | 464.8 | 252.6 | 1.84× faster |
| Output reuse: left shift | 8 × 3, int64 | 464.8 | 252.6 | 1.84× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,941.5 | 1,595.0 | 1.84× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,393.0 | 1,297.0 | 1.85× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,393.0 | 1,296.0 | 1.85× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,393.0 | 1,296.0 | 1.85× faster |
| 2D vector addition | pre-existing rows | 233.4 | 126.3 | 1.85× faster |
| fmax | 3 elements | 243.1 | 131.4 | 1.85× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 8,857.1 | 4,777.0 | 1.85× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 8,857.0 | 4,776.5 | 1.85× faster |
| unique: return counts | 512 elements | 6,176.7 | 3,330.2 | 1.85× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,294.0 | 697.0 | 1.86× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,588.0 | 1,394.0 | 1.86× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,296.0 | 698.0 | 1.86× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,296.0 | 698.0 | 1.86× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,313.5 | 707.3 | 1.86× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,587.0 | 1,393.0 | 1.86× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,587.0 | 1,393.0 | 1.86× faster |
| isscalar | 1,024 elements | 467.4 | 251.6 | 1.86× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,588.0 | 1,393.0 | 1.86× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,588.0 | 1,393.0 | 1.86× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,588.0 | 1,393.0 | 1.86× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,588.0 | 1,393.0 | 1.86× faster |
| 3D vector addition | pre-existing rows | 234.6 | 126.2 | 1.86× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 4,835.5 | 2,593.0 | 1.86× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 4,835.5 | 2,593.0 | 1.86× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,786.0 | 1,493.0 | 1.87× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,786.0 | 1,493.0 | 1.87× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,787.0 | 1,493.0 | 1.87× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,786.0 | 1,492.0 | 1.87× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,786.1 | 1,492.0 | 1.87× faster |
| Arguments: take wrap | 8 × 3, float64 | 737.5 | 394.1 | 1.87× faster |
| operator.right shift | 1,024 elements | 535.6 | 286.1 | 1.87× faster |
| integer operator.not equal | 1,024 elements, int64 | 424.0 | 226.4 | 1.87× faster |
| 2D vector component-wise multiplication | pre-existing rows | 234.6 | 125.2 | 1.87× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,985.0 | 1,593.0 | 1.87× faster |
| empty like | 3 elements | 179.9 | 96.0 | 1.87× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,985.0 | 1,592.0 | 1.88× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,985.0 | 1,592.0 | 1.88× faster |
| sinh | 3 elements | 259.7 | 138.5 | 1.88× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,991.0 | 1,595.0 | 1.88× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,986.0 | 1,592.0 | 1.88× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,495.0 | 797.0 | 1.88× faster |
| arcsin | 1,024 elements | 3,894.0 | 2,074.3 | 1.88× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,156.0 | 4,876.0 | 1.88× faster |
| Output reuse: exp | 512 × 3, float64 | 4,678.2 | 2,490.7 | 1.88× faster |
| arctan | 3 elements | 212.7 | 113.2 | 1.88× faster |
| 3D vector component-wise multiplication | pre-existing rows | 234.5 | 124.8 | 1.88× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,677.0 | 2,488.0 | 1.88× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,190.0 | 1,695.0 | 1.88× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,777.0 | 2,538.0 | 1.88× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 203.0 | 107.8 | 1.88× faster |
| 3D vector subtraction | pre-existing rows | 262.9 | 139.6 | 1.88× faster |
| operator.left shift | 1,024 elements | 503.6 | 267.4 | 1.88× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 9,653.0 | 5,124.5 | 1.88× faster |
| fmin.different | 3 elements | 216.3 | 114.7 | 1.89× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 515.2 | 272.8 | 1.89× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,695.0 | 897.0 | 1.89× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,583.0 | 1,891.0 | 1.89× faster |
| floor | 1,024 elements | 352.4 | 185.9 | 1.90× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 363.8 | 191.9 | 1.90× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 576.0 | 303.1 | 1.90× faster |
| square | 1,024 elements | 387.1 | 203.6 | 1.90× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,268.1 | 666.9 | 1.90× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 9,653.0 | 5,076.0 | 1.90× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,654.0 | 5,075.0 | 1.90× faster |
| integer negative | 1,024 elements, int64 | 344.7 | 181.2 | 1.90× faster |
| Output reuse: not equal | 512 × 3, float64 | 596.1 | 313.2 | 1.90× faster |
| bincount | 1,024 elements | 1,086.4 | 570.0 | 1.91× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 18,211.0 | 9,553.5 | 1.91× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,035.5 | 1,592.0 | 1.91× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 14,853.0 | 7,780.1 | 1.91× faster |
| divide | 3 elements | 209.4 | 109.6 | 1.91× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,901.5 | 5,175.0 | 1.91× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,146.5 | 599.0 | 1.91× faster |
| Output reuse: right shift | 8 × 3, int64 | 464.8 | 242.5 | 1.92× faster |
| Output reuse: clip | 512 × 3, float64 | 1,626.8 | 848.7 | 1.92× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,146.5 | 598.0 | 1.92× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,146.5 | 598.0 | 1.92× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 9,355.0 | 4,877.0 | 1.92× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,354.0 | 4,876.0 | 1.92× faster |
| exp | 3 elements | 241.5 | 125.8 | 1.92× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 330.0 | 171.8 | 1.92× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,488.0 | 1,294.0 | 1.92× faster |
| Output reuse: divide | 512 × 3, float64 | 757.8 | 394.1 | 1.92× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,952.0 | 5,175.0 | 1.92× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 13,236.0 | 6,867.0 | 1.93× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,687.0 | 1,394.0 | 1.93× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,687.0 | 1,394.0 | 1.93× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,687.0 | 1,394.0 | 1.93× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,687.0 | 1,393.5 | 1.93× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,692.0 | 1,396.0 | 1.93× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 10,748.0 | 5,573.0 | 1.93× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,687.0 | 1,393.0 | 1.93× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,687.0 | 1,393.0 | 1.93× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,687.0 | 1,393.0 | 1.93× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,687.0 | 1,393.0 | 1.93× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,687.0 | 1,393.0 | 1.93× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,687.0 | 1,393.0 | 1.93× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,687.0 | 1,393.0 | 1.93× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,687.0 | 1,393.0 | 1.93× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,687.0 | 1,393.0 | 1.93× faster |
| diagonal | 1 × 3 | 512.4 | 265.3 | 1.93× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,886.0 | 1,492.5 | 1.93× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,985.0 | 1,542.5 | 1.94× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,085.0 | 1,592.0 | 1.94× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,091.0 | 1,595.0 | 1.94× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 9,454.0 | 4,876.0 | 1.94× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,653.0 | 4,976.0 | 1.94× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 9,653.0 | 4,976.0 | 1.94× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,483.0 | 1,791.5 | 1.94× faster |
| Output reuse: sin | 8 × 3, float64 | 373.8 | 192.0 | 1.95× faster |
| bitwise xor | 1,024 elements | 500.3 | 256.5 | 1.95× faster |
| floor divide | 3 elements | 230.8 | 118.3 | 1.95× faster |
| integer maximum | 1,024 elements, int64 | 433.7 | 222.1 | 1.95× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,080.0 | 2,089.0 | 1.95× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,139.5 | 1,095.0 | 1.95× faster |
| logical and | 1,024 elements | 682.9 | 349.5 | 1.95× faster |
| integer pow | 1,024 elements, int64 | 1,275.1 | 652.0 | 1.96× faster |
| linalg.norm | 1,024 elements | 1,019.6 | 521.1 | 1.96× faster |
| logical or | 1,024 elements | 681.4 | 346.5 | 1.97× faster |
| Output reuse: arcsin | 512 × 3, float64 | 5,951.3 | 3,026.1 | 1.97× faster |
| integer power | 1,024 elements, int64 | 1,280.8 | 650.9 | 1.97× faster |
| arctan2 | 3 elements | 236.6 | 120.2 | 1.97× faster |
| Output reuse: right shift | 512 × 3, int64 | 717.4 | 363.8 | 1.97× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,732.0 | 1,891.0 | 1.97× faster |
| operator.divmod | 3 elements | 526.5 | 266.3 | 1.98× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,234.5 | 624.2 | 1.98× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,056.9 | 533.4 | 1.98× faster |
| Array method: astype | 3 elements | 205.7 | 103.8 | 1.98× faster |
| true divide | 3 elements | 218.8 | 110.4 | 1.98× faster |
| integer operator.greater equal | 1,024 elements, int64 | 425.2 | 213.7 | 1.99× faster |
| column stack | 3 elements | 1,064.7 | 533.6 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,196.0 | 599.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,196.5 | 599.0 | 2.00× faster |
| Array method: max | 1,024 elements | 427.5 | 214.0 | 2.00× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,786.0 | 1,394.0 | 2.00× faster |
| integer operator.power | 1,024 elements, int64 | 1,303.7 | 652.1 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,786.0 | 1,393.5 | 2.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,588.0 | 1,294.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,986.0 | 1,493.0 | 2.00× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,786.0 | 1,393.0 | 2.00× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,786.0 | 1,393.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,196.0 | 598.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,196.0 | 598.0 | 2.00× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,196.0 | 598.0 | 2.00× faster |
| in-place right shift | 1,024 elements | 1,212.0 | 606.0 | 2.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,981.0 | 1,990.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,787.0 | 1,393.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,787.0 | 1,393.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,787.0 | 1,393.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,787.0 | 1,393.0 | 2.00× faster |
| interp.periodic | 1,024 elements | 21,683.1 | 10,837.5 | 2.00× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 26,825.5 | 13,405.3 | 2.00× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,792.0 | 1,395.0 | 2.00× faster |
| arange | 3 elements | 246.5 | 123.1 | 2.00× faster |
| random.uniform | 1,024 elements | 4,780.2 | 2,385.5 | 2.00× faster |
| integer operator.add | 1,024 elements, int64 | 453.1 | 225.8 | 2.01× faster |
| logical or | 3 elements | 219.8 | 109.3 | 2.01× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 17,814.0 | 8,857.0 | 2.01× faster |
| integer divmod | 3 elements, int64 | 505.1 | 251.1 | 2.01× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,425.0 | 1,202.4 | 2.02× faster |
| exp | 1,024 elements | 3,206.7 | 1,589.7 | 2.02× faster |
| signbit | 3 elements | 213.2 | 105.6 | 2.02× faster |
| where(condition): 1d | 512 elements | 1,007.0 | 498.5 | 2.02× faster |
| Array method: min | 1,024 elements | 428.8 | 212.1 | 2.02× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,329.0 | 2,139.5 | 2.02× faster |
| Output reuse: fmin | 512 × 3, float64 | 818.4 | 404.2 | 2.02× faster |
| expm1 | 1,024 elements | 3,509.4 | 1,731.7 | 2.03× faster |
| integer add | 1,024 elements, int64 | 441.7 | 217.6 | 2.03× faster |
| arcsinh | 3 elements | 261.8 | 128.9 | 2.03× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,071.0 | 2,986.0 | 2.03× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 10,549.0 | 5,175.0 | 2.04× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 10,549.0 | 5,175.0 | 2.04× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,284.0 | 2,592.0 | 2.04× faster |
| negative | 1,024 elements | 344.9 | 169.1 | 2.04× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,672.3 | 818.4 | 2.04× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,355.0 | 4,578.0 | 2.04× faster |
| normalize | 1,024 elements | 1,615.6 | 789.6 | 2.05× faster |
| bitwise xor | 3 elements | 221.4 | 108.2 | 2.05× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,378.0 | 2,139.5 | 2.05× faster |
| size | 3 elements | 171.3 | 83.4 | 2.05× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,404.5 | 4,578.0 | 2.05× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,449.5 | 5,076.0 | 2.06× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 10,449.0 | 5,075.0 | 2.06× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,251.0 | 4,976.0 | 2.06× faster |
| 2D vector subtraction | pre-existing rows | 261.5 | 126.8 | 2.06× faster |
| Output reuse: less | 512 × 3, float64 | 646.6 | 313.2 | 2.06× faster |
| Output reuse: greater | 512 × 3, float64 | 646.7 | 313.2 | 2.06× faster |
| integer less | 3 elements, int64 | 227.9 | 110.3 | 2.07× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 939.7 | 454.7 | 2.07× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,085.0 | 1,492.0 | 2.07× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,085.0 | 1,492.0 | 2.07× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 907.3 | 438.7 | 2.07× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 11,743.0 | 5,673.0 | 2.07× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,886.0 | 1,394.0 | 2.07× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,891.5 | 1,396.0 | 2.07× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,886.0 | 1,393.0 | 2.07× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,010.7 | 970.0 | 2.07× faster |
| absolute | 1,024 elements | 351.0 | 169.3 | 2.07× faster |
| integer floor divide | 3 elements, int64 | 232.0 | 111.9 | 2.07× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,687.0 | 1,294.0 | 2.08× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,692.0 | 1,296.0 | 2.08× faster |
| Array protocol: pickle | 3 int64 elements | 3,500.2 | 1,684.2 | 2.08× faster |
| Output reuse: divide | 8 × 3, float64 | 399.1 | 192.0 | 2.08× faster |
| Output reuse: fmax | 8 × 3, float64 | 399.1 | 192.0 | 2.08× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,488.0 | 1,194.0 | 2.08× faster |
| abs | 1,024 elements | 351.8 | 168.8 | 2.08× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,533.0 | 1,692.0 | 2.09× faster |
| isinf | 3 elements | 211.2 | 101.1 | 2.09× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,289.0 | 1,095.0 | 2.09× faster |
| Output reuse: hypot | 8 × 3, float64 | 464.8 | 222.3 | 2.09× faster |
| isnan | 3 elements | 211.7 | 101.1 | 2.09× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,189.0 | 1,045.0 | 2.09× faster |
| integer operator.negative | 1,024 elements, int64 | 357.3 | 170.5 | 2.10× faster |
| copy | 3 elements | 273.4 | 130.4 | 2.10× faster |
| Output reuse: power | 512 × 3, float64 | 9,199.8 | 4,385.1 | 2.10× faster |
| right shift | 3 elements | 217.7 | 103.7 | 2.10× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,089.5 | 995.0 | 2.10× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,090.0 | 995.0 | 2.10× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,090.0 | 995.0 | 2.10× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 10,349.5 | 4,926.0 | 2.10× faster |
| integer true divide | 1,024 elements, int64 | 1,121.8 | 533.7 | 2.10× faster |
| floor | 3 elements | 202.4 | 96.2 | 2.10× faster |
| minimum | 3 elements | 210.7 | 100.1 | 2.10× faster |
| maximum | 3 elements | 224.5 | 106.3 | 2.11× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,891.0 | 895.0 | 2.11× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,583.0 | 1,691.0 | 2.12× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 29,178.6 | 13,764.2 | 2.12× faster |
| Output reuse: power | 8 × 3, float64 | 535.5 | 252.6 | 2.12× faster |
| bitwise invert | 1,024 elements | 383.1 | 180.4 | 2.12× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,384.0 | 1,592.0 | 2.13× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,130.0 | 1,940.5 | 2.13× faster |
| rint | 3 elements | 226.9 | 106.6 | 2.13× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 409.1 | 192.0 | 2.13× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 27,498.6 | 12,901.8 | 2.13× faster |
| integer divide | 1,024 elements, int64 | 1,141.0 | 535.3 | 2.13× faster |
| Output reuse: expm1 | 512 × 3, float64 | 5,052.0 | 2,369.4 | 2.13× faster |
| cos | 3 elements | 196.1 | 91.9 | 2.13× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,185.0 | 1,492.5 | 2.13× faster |
| less equal | 3 elements | 229.3 | 107.4 | 2.14× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 28,819.7 | 13,485.1 | 2.14× faster |
| empty like | 1,024 elements | 206.7 | 96.5 | 2.14× faster |
| Output reuse: invert | 512 × 3, int64 | 606.2 | 282.9 | 2.14× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,732.0 | 1,741.5 | 2.14× faster |
| variable-count repeat | 512 elements, int64, contiguous | 8,957.0 | 4,179.5 | 2.14× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,139.5 | 995.0 | 2.15× faster |
| hypot | 3 elements | 226.7 | 105.4 | 2.15× faster |
| log2 | 3 elements | 241.5 | 112.2 | 2.15× faster |
| integer equal | 3 elements, int64 | 223.9 | 104.0 | 2.15× faster |
| rint | 1,024 elements | 387.6 | 179.9 | 2.15× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,787.0 | 1,293.5 | 2.15× faster |
| ceil | 3 elements | 218.5 | 101.4 | 2.15× faster |
| integer less equal | 3 elements, int64 | 226.7 | 105.1 | 2.16× faster |
| Output reuse: multiply | 8 × 3, float64 | 414.2 | 192.0 | 2.16× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 414.1 | 191.9 | 2.16× faster |
| Output reuse: tan | 512 × 3, float64 | 5,895.7 | 2,728.1 | 2.16× faster |
| integer power | 3 elements, int64 | 223.7 | 103.4 | 2.16× faster |
| tan | 3 elements | 203.6 | 94.0 | 2.17× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11,643.0 | 5,373.0 | 2.17× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,588.0 | 1,194.0 | 2.17× faster |
| integer not equal | 3 elements, int64 | 227.9 | 105.1 | 2.17× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 10,151.0 | 4,677.5 | 2.17× faster |
| squeeze | 1 × 16 × 64 | 224.9 | 103.6 | 2.17× faster |
| integer pow | 3 elements, int64 | 223.9 | 103.1 | 2.17× faster |
| Output reuse: fmax | 512 × 3, float64 | 879.0 | 404.2 | 2.17× faster |
| left shift | 3 elements | 223.4 | 102.6 | 2.18× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,035.5 | 1,394.0 | 2.18× faster |
| logical and | 3 elements | 246.7 | 113.2 | 2.18× faster |
| bitwise not | 3 elements | 188.1 | 86.3 | 2.18× faster |
| bitwise and | 3 elements | 222.6 | 102.1 | 2.18× faster |
| Output reuse: add | 8 × 3, float64 | 419.3 | 192.0 | 2.18× faster |
| bitwise or | 3 elements | 221.6 | 101.4 | 2.19× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,483.0 | 1,592.0 | 2.19× faster |
| not equal | 3 elements | 227.0 | 103.6 | 2.19× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,250.0 | 4,677.0 | 2.19× faster |
| integer greater equal | 3 elements, int64 | 229.3 | 104.5 | 2.19× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,189.5 | 995.5 | 2.20× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,189.0 | 995.0 | 2.20× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,189.0 | 995.0 | 2.20× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,189.0 | 995.0 | 2.20× faster |
| integer greater | 3 elements, int64 | 228.4 | 103.8 | 2.20× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 10,299.5 | 4,677.0 | 2.20× faster |
| equal | 3 elements | 226.0 | 102.5 | 2.20× faster |
| arccos | 3 elements | 203.1 | 92.1 | 2.21× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,637.5 | 1,194.0 | 2.21× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,179.0 | 1,891.0 | 2.21× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,179.5 | 1,891.0 | 2.21× faster |
| tan | 1,024 elements | 4,118.0 | 1,861.8 | 2.21× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,363.7 | 616.3 | 2.21× faster |
| less | 3 elements | 229.5 | 103.7 | 2.21× faster |
| sin | 3 elements | 206.1 | 93.1 | 2.21× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,085.0 | 1,393.5 | 2.21× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,085.0 | 1,393.0 | 2.21× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,085.0 | 1,393.0 | 2.21× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,598.5 | 4,777.0 | 2.22× faster |
| greater | 3 elements | 227.1 | 102.3 | 2.22× faster |
| logical not | 1,024 elements | 641.5 | 288.7 | 2.22× faster |
| Output reuse: maximum | 8 × 3, float64 | 404.2 | 181.9 | 2.22× faster |
| Output reuse: copysign | 8 × 3, float64 | 404.2 | 181.9 | 2.22× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,990.0 | 895.0 | 2.22× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,991.0 | 895.0 | 2.22× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 10,648.0 | 4,777.0 | 2.23× faster |
| Output reuse: remainder | 8 × 3, float64 | 540.6 | 242.5 | 2.23× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,658.0 | 3,881.5 | 2.23× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,658.0 | 3,881.0 | 2.23× faster |
| integer remainder | 3 elements, int64 | 224.0 | 100.4 | 2.23× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 383.9 | 171.8 | 2.23× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,781.5 | 1,692.0 | 2.23× faster |
| greater equal | 3 elements | 230.4 | 103.0 | 2.24× faster |
| log10 | 3 elements | 251.1 | 112.2 | 2.24× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 937.2 | 418.7 | 2.24× faster |
| integer mod | 3 elements, int64 | 223.7 | 99.9 | 2.24× faster |
| integer add | 3 elements, int64 | 222.9 | 99.5 | 2.24× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,682.0 | 1,642.5 | 2.24× faster |
| integer maximum | 3 elements, int64 | 227.8 | 101.6 | 2.24× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,682.0 | 1,642.0 | 2.24× faster |
| integer subtract | 3 elements, int64 | 223.8 | 99.8 | 2.24× faster |
| integer multiply | 3 elements, int64 | 224.5 | 100.1 | 2.24× faster |
| Output reuse: subtract | 8 × 3, float64 | 419.3 | 186.9 | 2.24× faster |
| ceil | 1,024 elements | 381.4 | 170.0 | 2.24× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,583.0 | 1,593.0 | 2.25× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,795.0 | 798.0 | 2.25× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,508.5 | 3,782.0 | 2.25× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,000.3 | 444.6 | 2.25× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,791.0 | 796.0 | 2.25× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,687.0 | 1,194.0 | 2.25× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,687.0 | 1,194.0 | 2.25× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,687.0 | 1,194.0 | 2.25× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,791.5 | 796.0 | 2.25× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,792.0 | 796.0 | 2.25× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,792.0 | 796.0 | 2.25× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,794.5 | 797.0 | 2.25× faster |
| 2D vector component-wise division | pre-existing rows | 254.7 | 113.1 | 2.25× faster |
| sign | 3 elements | 203.8 | 90.4 | 2.25× faster |
| integer operator.greater equal | 3 elements, int64 | 252.5 | 111.8 | 2.26× faster |
| integer positive | 3 elements, int64 | 199.3 | 88.1 | 2.26× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,383.5 | 1,493.0 | 2.27× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,384.0 | 1,493.0 | 2.27× faster |
| positive | 3 elements | 201.3 | 88.8 | 2.27× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,459.0 | 3,731.5 | 2.27× faster |
| unravel index | 3 elements | 481.1 | 212.2 | 2.27× faster |
| Arguments: tobytes order | 512 × 3, float64 | 848.7 | 373.9 | 2.27× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,180.0 | 1,841.0 | 2.27× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,488.0 | 1,095.0 | 2.27× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,493.0 | 1,097.0 | 2.27× faster |
| atleast 2d | 3 elements | 422.9 | 186.0 | 2.27× faster |
| integer negative | 3 elements, int64 | 203.3 | 89.4 | 2.27× faster |
| sum method: out | 8 × 4 × 3, float64 | 887.4 | 388.8 | 2.28× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,185.0 | 1,393.5 | 2.29× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,184.0 | 1,393.0 | 2.29× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,184.0 | 1,393.0 | 2.29× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,184.0 | 1,393.0 | 2.29× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,184.5 | 1,393.0 | 2.29× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 16,620.0 | 7,265.0 | 2.29× faster |
| result type | 1,024 elements | 153.6 | 67.0 | 2.29× faster |
| bool | scalar 1,024 | 169.3 | 73.8 | 2.29× faster |
| integer operator.bitwise or | 3 elements, int64 | 232.6 | 101.3 | 2.30× faster |
| isscalar | 3 elements | 521.0 | 226.9 | 2.30× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,289.0 | 996.0 | 2.30× faster |
| 3D vector component-wise division | pre-existing rows | 224.9 | 97.8 | 2.30× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,472.0 | 3,248.4 | 2.30× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,289.0 | 995.0 | 2.30× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,289.0 | 995.0 | 2.30× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,289.0 | 995.0 | 2.30× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,289.0 | 995.0 | 2.30× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,289.0 | 994.9 | 2.30× faster |
| result type | 3 elements | 154.0 | 66.9 | 2.30× faster |
| integer positive | 1,024 elements, int64 | 392.5 | 170.5 | 2.30× faster |
| logical not | 3 elements | 195.9 | 85.0 | 2.30× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,844.5 | 798.0 | 2.31× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,844.5 | 798.0 | 2.31× faster |
| invert | 3 elements | 199.5 | 86.3 | 2.31× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,840.5 | 796.0 | 2.31× faster |
| integer operator.less | 3 elements, int64 | 243.3 | 105.1 | 2.31× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,189.0 | 945.5 | 2.32× faster |
| Output reuse: stack | 512 × 3, float64 | 4,238.6 | 1,828.8 | 2.32× faster |
| operator.floordiv | 3 elements | 235.9 | 101.6 | 2.32× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 293.6 | 126.4 | 2.32× faster |
| integer minimum | 3 elements, int64 | 225.8 | 97.1 | 2.33× faster |
| integer absolute | 3 elements, int64 | 203.1 | 87.2 | 2.33× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,090.0 | 896.0 | 2.33× faster |
| Output reuse: minimum | 8 × 3, float64 | 424.3 | 181.9 | 2.33× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,180.0 | 1,791.0 | 2.33× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 9,578.6 | 4,102.3 | 2.33× faster |
| Output reuse: left shift | 512 × 3, int64 | 838.6 | 358.7 | 2.34× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,111.5 | 474.9 | 2.34× faster |
| column stack | 1,024 elements | 2,000.5 | 854.5 | 2.34× faster |
| Output reuse: less | 8 × 3, float64 | 414.2 | 176.8 | 2.34× faster |
| negative | 3 elements | 193.3 | 82.5 | 2.34× faster |
| integer abs | 3 elements, int64 | 203.6 | 86.7 | 2.35× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,338.5 | 995.0 | 2.35× faster |
| Output reuse: greater equal | 8 × 3, float64 | 404.2 | 171.8 | 2.35× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,990.0 | 845.5 | 2.35× faster |
| Arguments: reshape copy | 512 × 3, float64 | 939.6 | 399.1 | 2.35× faster |
| arccos | 1,024 elements | 3,922.7 | 1,665.0 | 2.36× faster |
| bitwise not | 1,024 elements | 399.4 | 169.3 | 2.36× faster |
| integer operator.not equal | 3 elements, int64 | 246.9 | 104.6 | 2.36× faster |
| integer operator.power | 3 elements, int64 | 240.4 | 101.8 | 2.36× faster |
| integer operator.subtract | 3 elements, int64 | 229.4 | 97.1 | 2.36× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,587.0 | 1,095.0 | 2.36× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,592.0 | 1,097.0 | 2.36× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,587.5 | 1,095.0 | 2.36× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,587.5 | 1,095.0 | 2.36× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,588.0 | 1,095.0 | 2.36× faster |
| integer operator.equal | 3 elements, int64 | 246.8 | 104.4 | 2.36× faster |
| copysign | 1,024 elements | 674.1 | 285.0 | 2.37× faster |
| integer operator.less equal | 3 elements, int64 | 247.6 | 104.6 | 2.37× faster |
| integer operator.greater | 3 elements, int64 | 246.8 | 104.1 | 2.37× faster |
| 2D vector absolute value | pre-existing rows | 193.3 | 81.5 | 2.37× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 13,932.0 | 5,872.0 | 2.37× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,891.0 | 797.0 | 2.37× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,891.1 | 797.0 | 2.37× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,891.0 | 796.5 | 2.37× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,891.0 | 796.5 | 2.37× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,891.0 | 796.5 | 2.37× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,890.0 | 796.0 | 2.37× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,895.0 | 798.0 | 2.37× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,890.5 | 796.0 | 2.38× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,890.5 | 796.0 | 2.38× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,890.5 | 796.0 | 2.38× faster |
| integer operator.bitwise and | 3 elements, int64 | 246.3 | 103.7 | 2.38× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,891.0 | 796.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,891.0 | 796.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,891.0 | 796.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,891.0 | 796.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,891.0 | 796.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,891.0 | 796.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,891.0 | 796.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,891.0 | 796.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,891.0 | 796.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,891.0 | 796.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,891.0 | 796.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,891.0 | 796.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,891.0 | 796.0 | 2.38× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,891.0 | 796.0 | 2.38× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,891.0 | 796.0 | 2.38× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,891.0 | 796.0 | 2.38× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,891.0 | 796.0 | 2.38× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,891.0 | 796.0 | 2.38× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,891.0 | 796.0 | 2.38× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,891.0 | 796.0 | 2.38× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,891.0 | 796.0 | 2.38× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,891.0 | 796.0 | 2.38× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,891.0 | 796.0 | 2.38× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,891.0 | 796.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,891.1 | 796.0 | 2.38× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,891.1 | 796.0 | 2.38× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,894.0 | 797.0 | 2.38× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,894.0 | 797.0 | 2.38× faster |
| integer abs | 1,024 elements, int64 | 403.0 | 169.3 | 2.38× faster |
| sqrt | 3 elements | 197.7 | 82.9 | 2.38× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,170.0 | 2,587.0 | 2.39× faster |
| operator.right shift | 3 elements | 245.8 | 103.0 | 2.39× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 16,420.0 | 6,867.0 | 2.39× faster |
| integer absolute | 1,024 elements, int64 | 406.0 | 169.7 | 2.39× faster |
| Output reuse: round | 8 × 3, float64 | 677.0 | 282.9 | 2.39× faster |
| vector norm: ord=0, axis=0 | 512 elements | 1,744.8 | 727.9 | 2.40× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,388.0 | 995.0 | 2.40× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,388.0 | 995.0 | 2.40× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,388.0 | 995.0 | 2.40× faster |
| 3D vector absolute value | pre-existing rows | 195.1 | 81.2 | 2.40× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,637.5 | 1,095.0 | 2.41× faster |
| Output reuse: greater | 8 × 3, float64 | 414.2 | 171.8 | 2.41× faster |
| Output reuse: equal | 8 × 3, float64 | 414.3 | 171.8 | 2.41× faster |
| log10 | 1,024 elements | 4,991.5 | 2,068.8 | 2.41× faster |
| operator.left shift | 3 elements | 247.2 | 102.3 | 2.42× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,289.0 | 945.5 | 2.42× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,289.0 | 945.5 | 2.42× faster |
| operator.xor | 3 elements | 243.9 | 100.7 | 2.42× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,707.5 | 3,583.0 | 2.43× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,940.5 | 797.0 | 2.43× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,940.5 | 797.0 | 2.43× faster |
| abs | 3 elements | 201.4 | 82.7 | 2.44× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,940.5 | 796.0 | 2.44× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,940.5 | 796.0 | 2.44× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,940.5 | 796.0 | 2.44× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,940.5 | 796.0 | 2.44× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,940.5 | 796.0 | 2.44× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,940.5 | 796.0 | 2.44× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,940.5 | 796.0 | 2.44× faster |
| bitwise invert | 3 elements | 193.2 | 79.2 | 2.44× faster |
| diag | 32 elements | 907.5 | 371.9 | 2.44× faster |
| Output reuse: less equal | 8 × 3, float64 | 419.3 | 171.8 | 2.44× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,189.0 | 896.0 | 2.44× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,758.0 | 3,583.0 | 2.44× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,098.8 | 857.5 | 2.45× faster |
| variable-count repeat | 512 elements, int64, reversed | 9,255.0 | 3,781.0 | 2.45× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,687.0 | 1,095.0 | 2.45× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,687.0 | 1,095.0 | 2.45× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,687.0 | 1,095.0 | 2.45× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,687.0 | 1,095.0 | 2.45× faster |
| absolute | 3 elements | 202.0 | 82.3 | 2.45× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,558.0 | 3,483.0 | 2.46× faster |
| integer operator.remainder | 3 elements, int64 | 254.2 | 103.3 | 2.46× faster |
| Array method: prod | 3 elements | 408.3 | 165.7 | 2.46× faster |
| vstack | 1,024 elements | 1,527.6 | 619.0 | 2.47× faster |
| Output reuse: not equal | 8 × 3, float64 | 424.3 | 171.8 | 2.47× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,090.0 | 846.0 | 2.47× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,180.0 | 1,692.0 | 2.47× faster |
| integer operator.invert | 1,024 elements, int64 | 424.7 | 171.8 | 2.47× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,847.0 | 4,379.0 | 2.48× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,847.0 | 4,378.0 | 2.48× faster |
| integer operator.negative | 3 elements, int64 | 218.3 | 88.1 | 2.48× faster |
| integer operator.positive | 1,024 elements, int64 | 413.5 | 166.4 | 2.48× faster |
| integer operator.multiply | 3 elements, int64 | 244.8 | 98.1 | 2.50× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,990.0 | 797.0 | 2.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,990.0 | 797.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,990.0 | 796.5 | 2.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,990.0 | 796.5 | 2.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,990.0 | 796.5 | 2.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,994.0 | 798.0 | 2.50× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,994.0 | 798.0 | 2.50× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,474.0 | 2,190.0 | 2.50× faster |
| variable-count repeat | 512 elements, float64, contiguous | 8,957.0 | 3,583.0 | 2.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,989.9 | 796.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,990.0 | 796.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,990.0 | 796.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,990.0 | 796.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,990.0 | 796.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,990.0 | 796.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,990.0 | 796.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,990.0 | 796.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,990.0 | 796.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,990.0 | 796.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,990.0 | 796.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,990.0 | 796.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,990.0 | 796.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,990.0 | 796.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,990.0 | 796.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,990.0 | 796.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,990.0 | 796.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,990.0 | 796.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,990.0 | 796.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,990.0 | 796.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,990.0 | 796.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,990.0 | 796.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,990.0 | 796.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,990.0 | 796.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,990.0 | 796.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,990.0 | 796.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,990.0 | 796.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,990.0 | 796.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,990.0 | 796.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,990.0 | 796.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,990.0 | 796.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,990.0 | 796.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,990.0 | 796.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,990.0 | 796.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,990.0 | 796.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,990.0 | 796.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,990.0 | 796.0 | 2.50× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,990.0 | 796.0 | 2.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,990.0 | 796.0 | 2.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,990.0 | 796.0 | 2.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,990.0 | 796.0 | 2.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,990.0 | 796.0 | 2.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,990.0 | 796.0 | 2.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,990.0 | 796.0 | 2.50× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,474.0 | 2,189.5 | 2.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,994.0 | 797.5 | 2.50× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,990.5 | 796.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,990.5 | 796.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,990.5 | 796.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,990.5 | 796.0 | 2.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,990.5 | 796.0 | 2.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,990.5 | 796.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,991.0 | 796.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,991.0 | 796.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,991.0 | 796.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,991.0 | 796.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,991.0 | 796.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,991.0 | 796.0 | 2.50× faster |
| shape | 3 elements | 158.2 | 63.2 | 2.50× faster |
| count nonzero | 3 elements | 199.1 | 79.3 | 2.51× faster |
| variable-count repeat | 512 elements, float64, reversed | 9,255.0 | 3,682.5 | 2.51× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,508.5 | 3,384.0 | 2.51× faster |
| integer operator.absolute | 1,024 elements, int64 | 421.2 | 167.5 | 2.51× faster |
| Array method: max | 3 elements | 341.5 | 135.7 | 2.52× faster |
| 2D vector unary plus | pre-existing rows | 209.9 | 83.3 | 2.52× faster |
| integer operator.add | 3 elements, int64 | 246.5 | 97.7 | 2.52× faster |
| integer operator.invert | 3 elements, int64 | 220.3 | 87.3 | 2.52× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,548.5 | 4,179.5 | 2.52× faster |
| Output reuse: fmin | 8 × 3, float64 | 485.0 | 192.0 | 2.53× faster |
| 3D vector unary plus | pre-existing rows | 211.4 | 83.6 | 2.53× faster |
| Output reuse: arccos | 512 × 3, float64 | 5,991.7 | 2,364.4 | 2.53× faster |
| integer operator.positive | 3 elements, int64 | 220.3 | 86.9 | 2.54× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,648.5 | 4,180.0 | 2.55× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,289.0 | 896.0 | 2.55× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,040.0 | 796.5 | 2.56× faster |
| intp | scalar 3 | 185.4 | 72.3 | 2.56× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 972.1 | 378.9 | 2.57× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,582.0 | 1,393.0 | 2.57× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,583.0 | 1,393.0 | 2.57× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 676.8 | 262.7 | 2.58× faster |
| Array method: min | 3 elements | 339.7 | 131.7 | 2.58× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,085.0 | 1,194.0 | 2.58× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,587.0 | 995.5 | 2.60× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 6,724.3 | 2,586.6 | 2.60× faster |
| integer operator.absolute | 3 elements, int64 | 220.2 | 84.7 | 2.60× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,587.0 | 995.0 | 2.60× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,587.0 | 995.0 | 2.60× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,588.0 | 995.0 | 2.60× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,588.0 | 995.0 | 2.60× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,588.0 | 995.0 | 2.60× faster |
| unravel index | 1,024 elements | 1,817.6 | 698.8 | 2.60× faster |
| searchsorted | 1,024 elements | 8,365.0 | 3,208.8 | 2.61× faster |
| arctan2 | 1,024 elements | 7,304.4 | 2,799.3 | 2.61× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,665.1 | 638.1 | 2.61× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,373.8 | 525.4 | 2.61× faster |
| array equiv | 1,024 elements | 1,218.8 | 465.9 | 2.62× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,089.0 | 796.0 | 2.62× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,089.0 | 796.0 | 2.62× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,089.5 | 796.0 | 2.62× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,090.0 | 796.0 | 2.63× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,090.0 | 796.0 | 2.63× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,090.0 | 796.0 | 2.63× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,090.0 | 796.0 | 2.63× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,090.0 | 796.0 | 2.63× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,493.0 | 947.5 | 2.63× faster |
| where(condition): 2d | 512 × 2 | 3,569.4 | 1,356.0 | 2.63× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,172.0 | 444.6 | 2.64× faster |
| diag | 3 elements | 724.6 | 272.9 | 2.66× faster |
| sin out | 512 elements | 1,934.3 | 727.8 | 2.66× faster |
| Arguments: reshape copy | 8 × 3, float64 | 727.3 | 272.8 | 2.67× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,573.0 | 2,090.0 | 2.67× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,369.0 | 2,388.0 | 2.67× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,393.0 | 897.0 | 2.67× faster |
| Output reuse: cos | 512 × 3, float64 | 5,607.7 | 2,101.6 | 2.67× faster |
| 3D vector negation | pre-existing rows | 212.5 | 79.6 | 2.67× faster |
| vstack | 3 elements | 1,149.6 | 430.5 | 2.67× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,732.0 | 1,393.0 | 2.68× faster |
| cos | 1,024 elements | 3,966.0 | 1,476.8 | 2.69× faster |
| 2D vector negation | pre-existing rows | 213.4 | 79.3 | 2.69× faster |
| Arguments: unique equal nan | 512 elements | 6,067.4 | 2,253.2 | 2.69× faster |
| full | 1,024 elements | 646.3 | 240.0 | 2.69× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,585.4 | 588.2 | 2.70× faster |
| frombuffer.offset | 1,024 elements | 355.7 | 131.9 | 2.70× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 14,231.0 | 5,274.0 | 2.70× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,615.2 | 598.2 | 2.70× faster |
| Arguments: index range | 512 × 3, float64 | 16,596.0 | 6,133.2 | 2.71× faster |
| repeat | 1,024 elements | 1,772.6 | 654.9 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,891.0 | 697.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,891.0 | 697.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,891.0 | 697.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,891.0 | 697.0 | 2.71× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,894.0 | 698.0 | 2.71× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,894.0 | 698.0 | 2.71× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,781.0 | 1,393.0 | 2.71× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,782.0 | 1,393.0 | 2.72× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,782.0 | 1,393.0 | 2.72× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,454.6 | 535.5 | 2.72× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,891.0 | 696.0 | 2.72× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,891.0 | 696.0 | 2.72× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 1,869.4 | 688.0 | 2.72× faster |
| Output reuse: sinh | 512 × 3, float64 | 8,436.9 | 3,102.0 | 2.72× faster |
| array equal | 1,024 elements | 1,004.1 | 368.9 | 2.72× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 1,874.5 | 688.0 | 2.72× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,847.0 | 3,981.0 | 2.72× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,986.0 | 1,095.0 | 2.73× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,986.0 | 1,095.0 | 2.73× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,991.0 | 1,096.0 | 2.73× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,598.5 | 3,881.0 | 2.73× faster |
| array equiv | 3 elements | 975.8 | 355.7 | 2.74× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,081.2 | 394.1 | 2.74× faster |
| round.decimals | 3 elements | 1,501.8 | 546.8 | 2.75× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,947.0 | 3,980.5 | 2.75× faster |
| around.decimals | 3 elements | 1,480.6 | 537.7 | 2.75× faster |
| eye | 2 × 2 | 648.3 | 234.5 | 2.76× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,899.5 | 687.0 | 2.76× faster |
| reshape | 1,024 elements | 467.4 | 168.8 | 2.77× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 1,964.2 | 707.9 | 2.77× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,648.0 | 3,831.5 | 2.78× faster |
| diff | 1,024 elements | 1,566.5 | 562.9 | 2.78× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,940.5 | 697.0 | 2.78× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,881.0 | 1,393.0 | 2.79× faster |
| Array method: any | 3 elements | 645.8 | 231.4 | 2.79× faster |
| sinh | 1,024 elements | 5,936.4 | 2,112.7 | 2.81× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,085.0 | 1,095.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,085.0 | 1,095.0 | 2.82× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,085.0 | 1,095.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,085.0 | 1,094.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,085.0 | 1,094.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,085.0 | 1,094.0 | 2.82× faster |
| Output reuse: positive | 512 × 3, float64 | 798.2 | 282.9 | 2.82× faster |
| sin | 1,024 elements | 3,809.4 | 1,349.1 | 2.82× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,343.9 | 474.8 | 2.83× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,687.0 | 945.5 | 2.84× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,682.0 | 1,294.0 | 2.85× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,990.0 | 697.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,990.0 | 697.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,990.0 | 697.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,990.0 | 697.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,991.0 | 697.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,991.0 | 697.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,989.9 | 696.0 | 2.86× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,236.0 | 4,627.5 | 2.86× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,134.5 | 1,095.0 | 2.86× faster |
| transpose | 16 × 64 | 282.0 | 98.5 | 2.86× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,434.5 | 4,678.0 | 2.87× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,442.5 | 847.5 | 2.88× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,587.0 | 896.0 | 2.89× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,587.5 | 896.0 | 2.89× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 12,937.0 | 4,479.0 | 2.89× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,881.0 | 1,343.5 | 2.89× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,592.0 | 897.0 | 2.89× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,081.1 | 373.9 | 2.89× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 555.7 | 191.9 | 2.90× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 2,891.0 | 997.0 | 2.90× faster |
| nonzero | 3 elements | 426.5 | 147.0 | 2.90× faster |
| transpose | 1 × 3 | 286.0 | 98.5 | 2.90× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,184.0 | 1,095.0 | 2.91× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,184.0 | 1,095.0 | 2.91× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,184.0 | 1,095.0 | 2.91× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,184.5 | 1,095.0 | 2.91× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,184.9 | 1,095.0 | 2.91× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,185.0 | 1,095.0 | 2.91× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,185.0 | 1,095.0 | 2.91× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,184.0 | 1,094.5 | 2.91× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,185.0 | 1,094.5 | 2.91× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,184.0 | 1,094.0 | 2.91× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,972.0 | 6,862.1 | 2.91× faster |
| Arguments: searchsorted right | 512 elements | 707.3 | 242.5 | 2.92× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,086.5 | 4,478.5 | 2.92× faster |
| Arguments: interp period | 512 elements | 8,255.1 | 2,819.0 | 2.93× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,120.5 | 2,090.0 | 2.93× faster |
| random.randint | 1,024 elements | 8,159.9 | 2,767.1 | 2.95× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,871.0 | 1,990.5 | 2.95× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,871.0 | 1,990.0 | 2.95× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,872.0 | 1,990.0 | 2.95× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,170.0 | 2,090.0 | 2.95× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,170.0 | 2,090.0 | 2.95× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,234.5 | 1,095.0 | 2.95× faster |
| array equal | 3 elements | 735.2 | 248.1 | 2.96× faster |
| positive | 1,024 elements | 544.5 | 183.2 | 2.97× faster |
| Array protocol: iter | 1,024 int64 elements | 20,173.7 | 6,770.8 | 2.98× faster |
| invert | 1,024 elements | 464.3 | 155.0 | 3.00× faster |
| bool | scalar 3 | 189.5 | 63.2 | 3.00× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,881.0 | 1,294.0 | 3.00× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,269.0 | 2,090.0 | 3.00× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 1,974.1 | 658.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,985.5 | 995.0 | 3.00× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,151.9 | 383.9 | 3.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,986.0 | 995.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,986.0 | 995.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,881.0 | 1,293.0 | 3.00× faster |
| ones | 1,024 elements | 701.3 | 232.7 | 3.01× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,733.5 | 1,227.6 | 3.04× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,333.5 | 1,095.0 | 3.04× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,601.5 | 525.4 | 3.05× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,035.5 | 995.0 | 3.05× faster |
| Array method: sum | 1,024 elements | 492.2 | 161.3 | 3.05× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,772.0 | 1,891.0 | 3.05× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,385.5 | 4,379.0 | 3.06× faster |
| intp | scalar 1,024 | 188.5 | 61.6 | 3.06× faster |
| squared distance | 1,024 elements | 1,090.1 | 355.1 | 3.07× faster |
| Arguments: clip aliases | 512 × 3, float64 | 1,879.3 | 611.3 | 3.07× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 3,981.0 | 1,294.0 | 3.08× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,335.0 | 4,329.0 | 3.08× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,859.8 | 1,252.9 | 3.08× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,383.0 | 1,095.0 | 3.09× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,469.0 | 2,090.0 | 3.10× faster |
| Output reuse: clip | 8 × 3, float64 | 1,283.2 | 414.3 | 3.10× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,085.0 | 995.0 | 3.10× faster |
| eye | 32 × 32 | 1,054.1 | 339.6 | 3.10× faster |
| fliplr | 1,024 elements | 240.0 | 77.3 | 3.10× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,871.5 | 1,891.0 | 3.10× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,872.0 | 1,890.0 | 3.11× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,573.0 | 1,791.0 | 3.11× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,573.0 | 1,791.0 | 3.11× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,488.0 | 796.0 | 3.13× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,488.0 | 796.0 | 3.13× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,921.5 | 1,891.0 | 3.13× faster |
| sort | 3 elements, non-monotonic | 522.5 | 166.8 | 3.13× faster |
| all | 1,024 elements | 1,185.6 | 378.3 | 3.13× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,433.5 | 1,095.0 | 3.14× faster |
| trace | 32 × 32 | 703.9 | 224.4 | 3.14× faster |
| outer | 1,024 elements | 6,220.4 | 1,981.8 | 3.14× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,622.5 | 1,791.0 | 3.14× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,189.0 | 697.0 | 3.14× faster |
| divmod | 3 elements | 507.9 | 161.7 | 3.14× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,136.0 | 4,180.0 | 3.14× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,568.0 | 2,090.0 | 3.14× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,568.0 | 2,089.5 | 3.14× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,185.5 | 4,180.0 | 3.15× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,605.2 | 508.5 | 3.16× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,971.0 | 1,891.0 | 3.16× faster |
| Array protocol: iter | 3 int64 elements | 408.3 | 129.3 | 3.16× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,617.5 | 2,090.0 | 3.17× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,672.0 | 1,791.0 | 3.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,781.5 | 1,194.0 | 3.17× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,106.7 | 349.0 | 3.17× faster |
| int64 | scalar 1,024 | 205.2 | 64.7 | 3.17× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,483.0 | 1,095.0 | 3.18× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,483.0 | 1,095.0 | 3.18× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,483.0 | 1,094.0 | 3.18× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,020.5 | 1,891.0 | 3.18× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,667.5 | 2,090.0 | 3.19× faster |
| Output reuse: sin | 512 × 3, float64 | 5,951.3 | 1,864.2 | 3.19× faster |
| matmul | 3 elements | 411.6 | 128.9 | 3.19× faster |
| size | 1,024 elements | 268.3 | 83.9 | 3.20× faster |
| nanmax | 1,024 elements, finite/NaN | 1,682.7 | 525.5 | 3.20× faster |
| reshape | 3 elements | 489.1 | 152.6 | 3.21× faster |
| Output reuse: sum | 512 × 3, float64 | 4,794.3 | 1,495.4 | 3.21× faster |
| nanmin | 1,024 elements, finite/NaN | 1,696.8 | 529.1 | 3.21× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,891.0 | 897.0 | 3.22× faster |
| frombuffer.offset | 3 elements | 366.3 | 112.7 | 3.25× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,881.0 | 1,194.0 | 3.25× faster |
| Arguments: index range | 8 × 3, float64 | 1,282.9 | 394.1 | 3.26× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 339.0 | 104.1 | 3.26× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,909.2 | 586.0 | 3.26× faster |
| Output reuse: stack | 8 × 3, float64 | 1,647.0 | 505.2 | 3.26× faster |
| broadcast arrays | 3 elements | 881.3 | 270.3 | 3.26× faster |
| Arguments: full like shape | 8 × 3, float64 | 757.8 | 232.4 | 3.26× faster |
| Array protocol: repr | 1,024 int64 elements | 15,470.7 | 4,740.7 | 3.26× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,583.0 | 1,095.0 | 3.27× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,583.0 | 1,094.0 | 3.28× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,871.0 | 1,792.0 | 3.28× faster |
| Arguments: std correction | 512 × 3, float64 | 14,469.0 | 4,405.4 | 3.28× faster |
| Arguments: index tuple | 8 × 3, float64 | 929.4 | 282.9 | 3.29× faster |
| argmax | 1,024 elements | 915.6 | 278.4 | 3.29× faster |
| stack | 1,024 elements | 1,649.4 | 501.4 | 3.29× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,573.0 | 1,692.0 | 3.29× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,573.0 | 1,692.0 | 3.29× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,284.0 | 995.0 | 3.30× faster |
| rollaxis | 16 × 64 | 447.7 | 135.4 | 3.31× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,270.0 | 1,891.0 | 3.32× faster |
| Arguments: index tuple | 512 × 3, float64 | 939.7 | 282.9 | 3.32× faster |
| Array method: any | 1,024 elements | 814.6 | 245.1 | 3.32× faster |
| linspace: dtype=float64 | 512 samples | 2,851.6 | 857.5 | 3.33× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,985.0 | 896.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,985.0 | 896.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,985.0 | 896.0 | 3.33× faster |
| Arguments: ones like shape | 8 × 3, float64 | 778.0 | 232.4 | 3.35× faster |
| isneginf | 1,024 elements | 1,020.2 | 304.2 | 3.35× faster |
| identity | 32 × 32 | 1,369.4 | 408.3 | 3.35× faster |
| Output reuse: std | 512 × 3, float64 | 14,388.2 | 4,284.2 | 3.36× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 1,774.8 | 528.4 | 3.36× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,675.0 | 498.5 | 3.36× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,369.0 | 1,891.0 | 3.37× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,369.0 | 1,891.0 | 3.37× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,369.0 | 1,891.0 | 3.37× faster |
| full like | 1,024 elements | 889.9 | 263.8 | 3.37× faster |
| moveaxis | 16 × 64 | 1,904.5 | 563.9 | 3.38× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,035.5 | 896.0 | 3.39× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,384.0 | 995.0 | 3.40× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,384.0 | 995.0 | 3.40× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,384.0 | 995.0 | 3.40× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,384.0 | 995.0 | 3.40× faster |
| 2D vector addition | indexed row, tuple as left operand | 436.3 | 128.2 | 3.40× faster |
| Array method: sum | 3 elements | 338.5 | 99.2 | 3.41× faster |
| trace | 1 × 3 | 712.5 | 208.7 | 3.41× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,080.0 | 1,194.0 | 3.42× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 1,874.4 | 548.4 | 3.42× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 727.3 | 212.2 | 3.43× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,979.0 | 4,076.9 | 3.43× faster |
| broadcast arrays | 1,024 elements | 858.0 | 248.6 | 3.45× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,585.3 | 458.6 | 3.46× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 1,774.8 | 513.4 | 3.46× faster |
| Output reuse: argmax | 8 × 3, float64 | 717.4 | 207.1 | 3.46× faster |
| Output reuse: concatenate | 512 × 3, float64 | 4,885.4 | 1,409.6 | 3.47× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 437.9 | 126.3 | 3.47× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 443.0 | 127.3 | 3.48× faster |
| moveaxis | 1 × 3 | 1,958.1 | 562.4 | 3.48× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,565.4 | 448.7 | 3.49× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,483.0 | 996.0 | 3.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,483.0 | 995.0 | 3.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,483.0 | 995.0 | 3.50× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,483.0 | 995.0 | 3.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,180.0 | 1,194.0 | 3.50× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,483.5 | 995.0 | 3.50× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,484.0 | 995.0 | 3.50× faster |
| nonzero | 1,024 elements | 1,955.6 | 557.9 | 3.51× faster |
| Arguments: searchsorted right | 8 elements | 676.8 | 192.0 | 3.52× faster |
| flatnonzero | 3 elements | 714.5 | 202.1 | 3.54× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 788.1 | 222.3 | 3.55× faster |
| Output reuse: argmin | 8 × 3, float64 | 717.4 | 202.1 | 3.55× faster |
| expand dims | 1,024 elements | 1,033.4 | 290.6 | 3.56× faster |
| fliplr | 3 elements | 273.4 | 76.8 | 3.56× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,488.0 | 697.0 | 3.57× faster |
| Output reuse: mean | 512 × 3, float64 | 5,339.9 | 1,495.4 | 3.57× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,536.7 | 1,268.1 | 3.58× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 461.5 | 128.9 | 3.58× faster |
| Output reuse: argmax | 512 × 3, float64 | 1,854.1 | 515.3 | 3.60× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 455.9 | 126.7 | 3.60× faster |
| stack | 3 elements | 1,221.5 | 339.4 | 3.60× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 456.1 | 126.6 | 3.60× faster |
| ones like | 1,024 elements | 875.2 | 242.6 | 3.61× faster |
| rollaxis | 1 × 3 | 488.6 | 135.4 | 3.61× faster |
| 2D vector addition | indexed row, tuple as right operand | 458.7 | 127.1 | 3.61× faster |
| Arguments: std ddof | 512 × 3, float64 | 14,858.0 | 4,102.3 | 3.62× faster |
| 2D vector subtraction | existing row, tuple as left operand | 382.9 | 105.7 | 3.62× faster |
| integer operator.matmul | 3 elements, int64 | 414.0 | 113.6 | 3.64× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 459.1 | 125.8 | 3.65× faster |
| Output reuse: radians | 512 × 3, float64 | 1,475.2 | 404.2 | 3.65× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,495.5 | 408.8 | 3.66× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 10,200.5 | 2,787.0 | 3.66× faster |
| matmul | 1,024 elements | 760.8 | 207.8 | 3.66× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,284.0 | 896.0 | 3.67× faster |
| meshgrid | two 32-element vectors | 7,191.1 | 1,960.1 | 3.67× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 10,250.0 | 2,786.5 | 3.68× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 454.4 | 123.4 | 3.68× faster |
| take | 3 elements | 650.3 | 175.9 | 3.70× faster |
| linspace: dtype=int64 | 512 samples | 3,474.7 | 937.2 | 3.71× faster |
| vecdot | 3 elements | 357.8 | 96.5 | 3.71× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,482.6 | 668.1 | 3.72× faster |
| 3D vector addition | indexed row, tuple as left operand | 481.8 | 129.1 | 3.73× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 476.8 | 127.7 | 3.73× faster |
| 3D vector addition | indexed row, tuple as right operand | 478.1 | 128.0 | 3.74× faster |
| ravel multi index | 3 elements | 556.9 | 148.6 | 3.75× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 10,449.0 | 2,787.0 | 3.75× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 477.1 | 127.2 | 3.75× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 464.8 | 123.9 | 3.75× faster |
| random.rand | 3 elements | 421.5 | 112.2 | 3.76× faster |
| linspace: retstep=True | 512 samples | 2,667.1 | 707.9 | 3.77× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,383.5 | 896.0 | 3.78× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,389.5 | 897.0 | 3.78× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,549.0 | 2,787.0 | 3.79× faster |
| where | 3 elements | 446.4 | 117.8 | 3.79× faster |
| linspace: dtype=bool | 512 samples | 3,100.9 | 817.6 | 3.79× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 1,854.5 | 488.6 | 3.80× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,306.1 | 344.0 | 3.80× faster |
| ix  | 1,024 elements | 1,539.5 | 405.2 | 3.80× faster |
| distance | 1,024 elements | 1,547.5 | 405.9 | 3.81× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 361.4 | 94.6 | 3.82× faster |
| identity | 2 × 2 | 1,019.7 | 264.3 | 3.86× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,131.4 | 293.0 | 3.86× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 371.2 | 95.9 | 3.87× faster |
| diff | 3 elements | 1,327.0 | 341.6 | 3.88× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,483.0 | 896.0 | 3.89× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,483.0 | 895.5 | 3.89× faster |
| zeros like: dtype=bool | 8 elements | 717.9 | 184.5 | 3.89× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 500.5 | 128.4 | 3.90× faster |
| Output reuse: nanmax | 512 × 3, float64 | 7,845.8 | 2,010.7 | 3.90× faster |
| deg2rad | 1,024 elements | 1,017.7 | 260.5 | 3.91× faster |
| interp | 3 elements | 476.0 | 121.3 | 3.92× faster |
| 2D vector addition | existing row, tuple as right operand | 371.5 | 94.6 | 3.93× faster |
| where | 1,024 elements | 1,008.9 | 256.9 | 3.93× faster |
| flatnonzero | 1,024 elements | 2,399.7 | 609.9 | 3.93× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,530.4 | 388.9 | 3.94× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,237.8 | 313.2 | 3.95× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,242.8 | 313.2 | 3.97× faster |
| 2D vector addition | existing row, tuple as left operand | 383.6 | 96.6 | 3.97× faster |
| cumprod | 1,024 elements | 4,438.2 | 1,115.7 | 3.98× faster |
| broadcast shapes | 1,024 elements | 858.5 | 214.8 | 4.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,985.0 | 746.5 | 4.00× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,475.6 | 368.9 | 4.00× faster |
| Output reuse: logical or | 8 × 3, float64 | 848.8 | 212.1 | 4.00× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,582.0 | 895.0 | 4.00× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 517.8 | 129.2 | 4.01× faster |
| ix  | 3 elements | 1,549.6 | 385.0 | 4.02× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 382.2 | 94.7 | 4.04× faster |
| broadcast shapes | 3 elements | 834.3 | 206.2 | 4.05× faster |
| 2D vector subtraction | existing row, tuple as right operand | 382.6 | 94.4 | 4.05× faster |
| 3D vector addition | existing row, tuple as left operand | 398.0 | 98.0 | 4.06× faster |
| hstack | 1,024 elements | 1,270.7 | 312.6 | 4.06× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,451.2 | 1,338.8 | 4.07× faster |
| repeat | 3 elements | 575.6 | 141.0 | 4.08× faster |
| 3D vector addition | existing row, tuple as right operand | 392.6 | 96.0 | 4.09× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 376.4 | 91.9 | 4.10× faster |
| radians | 1,024 elements | 1,190.5 | 289.4 | 4.11× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,121.8 | 515.3 | 4.12× faster |
| array | 1,024 elements | 15,772.1 | 3,817.9 | 4.13× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,485.9 | 843.7 | 4.13× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,886.0 | 696.0 | 4.15× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 4,824.7 | 1,162.0 | 4.15× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,450.8 | 1,071.0 | 4.16× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 396.1 | 95.3 | 4.16× faster |
| 3D vector subtraction | existing row, tuple as left operand | 398.8 | 95.7 | 4.17× faster |
| Array method: all | 3 elements | 572.0 | 137.0 | 4.18× faster |
| zeros like: dtype=float | 8 elements | 707.9 | 169.5 | 4.18× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 399.2 | 95.3 | 4.19× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,490.1 | 828.5 | 4.21× faster |
| 3D vector subtraction | existing row, tuple as right operand | 401.3 | 95.2 | 4.22× faster |
| broadcast to | 1,024 elements | 1,537.2 | 364.3 | 4.22× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 394.0 | 93.1 | 4.23× faster |
| zeros like: dtype=int | 8 elements | 717.9 | 169.5 | 4.24× faster |
| Arguments: var dtype | 512 × 3, float64 | 12,513.8 | 2,950.4 | 4.24× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,673.1 | 1,101.3 | 4.24× faster |
| Output reuse: var | 512 × 3, float64 | 13,317.2 | 3,137.3 | 4.24× faster |
| around | 1,024 elements | 792.8 | 186.5 | 4.25× faster |
| ptp | 1,024 elements | 1,379.0 | 323.9 | 4.26× faster |
| unique with inverse indices | 512 elements, int64, reversed | 9,753.0 | 2,289.0 | 4.26× faster |
| integer divide | 3 elements, int64 | 485.3 | 113.2 | 4.29× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,475.2 | 343.5 | 4.29× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,475.2 | 343.5 | 4.29× faster |
| integer true divide | 3 elements, int64 | 489.2 | 113.4 | 4.31× faster |
| full | 3 elements | 426.0 | 98.5 | 4.32× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,555.4 | 358.9 | 4.33× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,036.9 | 1,162.0 | 4.33× faster |
| zeros like: dtype=bool | 512 elements | 777.7 | 179.4 | 4.34× faster |
| unique: return index | 512 elements | 7,318.4 | 1,685.1 | 4.34× faster |
| isposinf | 1,024 elements | 1,329.0 | 305.7 | 4.35× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 2,836.7 | 648.1 | 4.38× faster |
| Output reuse: amax | 512 × 3, float64 | 7,663.9 | 1,748.0 | 4.38× faster |
| cumsum | 1,024 elements | 3,823.7 | 871.7 | 4.39× faster |
| broadcast to | 3 elements | 1,471.5 | 335.0 | 4.39× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 425.4 | 96.5 | 4.41× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,462.7 | 558.4 | 4.41× faster |
| int64 | scalar 3 | 267.8 | 60.6 | 4.42× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,984.2 | 448.7 | 4.42× faster |
| linspace: endpoint=False | 512 samples | 2,472.7 | 558.4 | 4.43× faster |
| Output reuse: prod | 512 × 3, float64 | 3,768.8 | 848.7 | 4.44× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,303.1 | 293.0 | 4.45× faster |
| Output reuse: logical and | 8 × 3, float64 | 899.3 | 202.1 | 4.45× faster |
| array split | 1,024 elements | 4,133.0 | 928.8 | 4.45× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 9,753.0 | 2,190.0 | 4.45× faster |
| Output reuse: prod | 8 × 3, float64 | 1,131.6 | 252.6 | 4.48× faster |
| round | 1,024 elements | 751.1 | 167.6 | 4.48× faster |
| rad2deg | 1,024 elements | 1,007.4 | 224.2 | 4.49× faster |
| integer operator.true divide | 3 elements, int64 | 502.0 | 111.6 | 4.50× faster |
| operator.matmul | 3 elements | 398.7 | 88.4 | 4.51× faster |
| zeros like: dtype=int | 512 elements | 877.4 | 194.4 | 4.51× faster |
| degrees | 1,024 elements | 1,009.4 | 222.7 | 4.53× faster |
| expand dims | 3 elements | 1,139.0 | 250.6 | 4.55× faster |
| 2D vector cross product | pre-existing rows | 292.6 | 64.0 | 4.57× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 912.3 | 199.4 | 4.58× faster |
| Output reuse: logical xor | 8 × 3, float64 | 879.1 | 192.0 | 4.58× faster |
| interp.unordered | 3 elements | 483.6 | 105.6 | 4.58× faster |
| split | 1,024 elements | 4,626.7 | 1,010.1 | 4.58× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 27,438.7 | 5,982.3 | 4.59× faster |
| dot | 1,024 elements | 678.6 | 147.5 | 4.60× faster |
| Output reuse: isneginf | 8 × 3, float64 | 767.9 | 166.7 | 4.61× faster |
| array split | 3 elements | 3,639.3 | 787.8 | 4.62× faster |
| zeros like: dtype=float | 512 elements | 877.4 | 189.4 | 4.63× faster |
| split | 3 elements | 3,971.3 | 856.5 | 4.64× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 27,653.1 | 5,932.4 | 4.66× faster |
| Arguments: var correction | 512 × 3, float64 | 13,832.5 | 2,950.4 | 4.69× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 6,587.8 | 1,404.5 | 4.69× faster |
| operator.matmul | 1,024 elements | 753.4 | 158.2 | 4.76× faster |
| dot | 3 elements | 330.2 | 69.3 | 4.76× faster |
| Output reuse: amax | 8 × 3, float64 | 1,252.9 | 262.7 | 4.77× faster |
| Arguments: var ddof | 512 × 3, float64 | 14,186.1 | 2,970.6 | 4.78× faster |
| 3D vector dot product | pre-existing rows | 316.2 | 65.9 | 4.80× faster |
| meshgrid | two 3-element vectors | 6,601.9 | 1,375.0 | 4.80× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,657.1 | 343.6 | 4.82× faster |
| 2D vector dot product | pre-existing rows | 318.5 | 65.6 | 4.86× faster |
| Output reuse: amin | 8 × 3, float64 | 1,232.7 | 252.6 | 4.88× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 24,931.2 | 5,104.9 | 4.88× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,093.8 | 428.7 | 4.88× faster |
| squared length | 1,024 elements | 701.0 | 143.5 | 4.89× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,405.4 | 899.3 | 4.90× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,014.1 | 408.8 | 4.93× faster |
| argwhere | 1,024 elements | 3,081.5 | 623.7 | 4.94× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 1,984.1 | 398.9 | 4.97× faster |
| Array method: mean | 1,024 elements | 1,511.9 | 301.7 | 5.01× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 25,434.7 | 5,070.0 | 5.02× faster |
| inner | 1,024 elements | 766.1 | 152.6 | 5.02× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 4,951.0 | 980.1 | 5.05× faster |
| 2D vector squared length | pre-existing rows | 343.6 | 68.0 | 5.05× faster |
| clip | 1,024 elements | 1,631.6 | 321.5 | 5.07× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,136.5 | 222.2 | 5.11× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,535.4 | 298.1 | 5.15× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,565.7 | 303.1 | 5.17× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,440.7 | 858.8 | 5.17× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 2,791.8 | 538.4 | 5.19× faster |
| vector norm: ord=1, axis=0 | 8 elements | 937.2 | 179.5 | 5.22× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,616.3 | 495.1 | 5.28× faster |
| Output reuse: sum | 8 × 3, float64 | 1,177.1 | 222.3 | 5.30× faster |
| Output reuse: nanmin | 512 × 3, float64 | 7,926.6 | 1,495.4 | 5.30× faster |
| amax | 1,024 elements | 937.8 | 175.4 | 5.35× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,293.2 | 428.7 | 5.35× faster |
| amin | 1,024 elements | 937.9 | 174.7 | 5.37× faster |
| Output reuse: nansum | 512 × 3, float64 | 5,991.7 | 1,111.5 | 5.39× faster |
| argmax | 3 elements | 681.7 | 125.3 | 5.44× faster |
| determinant | 32 × 32 | 5,454.2 | 1,001.4 | 5.45× faster |
| squared length | 3 elements | 351.9 | 64.6 | 5.45× faster |
| 3D vector squared length | pre-existing rows | 340.1 | 62.2 | 5.47× faster |
| Output reuse: isposinf | 8 × 3, float64 | 949.8 | 171.8 | 5.53× faster |
| around | 3 elements | 664.5 | 119.3 | 5.57× faster |
| std | 1,024 elements | 5,518.0 | 989.9 | 5.57× faster |
| inner | 3 elements | 446.2 | 79.8 | 5.59× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,262.8 | 404.2 | 5.60× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,121.6 | 199.4 | 5.62× faster |
| Arguments: index memoryview | 8 × 3, float64 | 939.4 | 166.7 | 5.64× faster |
| full like | 3 elements | 695.3 | 123.3 | 5.64× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,219.5 | 1,095.0 | 5.68× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,219.5 | 1,094.0 | 5.69× faster |
| Output reuse: all | 8 × 3, float64 | 1,151.9 | 202.1 | 5.70× faster |
| argmin | 1,024 elements | 912.6 | 159.7 | 5.71× faster |
| Array method: mean | 3 elements | 1,399.7 | 244.6 | 5.72× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,270.0 | 1,094.0 | 5.73× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 6,501.9 | 1,131.7 | 5.75× faster |
| isclose | 1,024 elements | 10,633.9 | 1,842.9 | 5.77× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,121.6 | 192.0 | 5.84× faster |
| Output reuse: any | 8 × 3, float64 | 1,182.2 | 202.1 | 5.85× faster |
| unique: return index, return counts, return inverse | 512 elements | 14,397.4 | 2,452.7 | 5.87× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,895.5 | 833.6 | 5.87× faster |
| diagflat | 32 elements | 2,429.6 | 411.8 | 5.90× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 8,823.8 | 1,495.5 | 5.90× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,422.9 | 408.8 | 5.93× faster |
| Arguments: unique options | 512 elements | 14,484.1 | 2,440.1 | 5.94× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 8,604.5 | 1,445.8 | 5.95× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,518.5 | 1,094.0 | 5.96× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,568.0 | 1,095.0 | 6.00× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 8,614.5 | 1,425.8 | 6.04× faster |
| Array protocol: contains | 1,024 int64 elements | 1,046.2 | 173.0 | 6.05× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,618.0 | 1,094.0 | 6.05× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,358.0 | 388.8 | 6.06× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,668.0 | 1,094.0 | 6.10× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,070.0 | 995.0 | 6.10× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,313.1 | 378.9 | 6.10× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,737.5 | 282.9 | 6.14× faster |
| hstack | 3 elements | 850.4 | 137.8 | 6.17× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,170.0 | 996.0 | 6.19× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,505.5 | 242.5 | 6.21× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,269.5 | 995.0 | 6.30× faster |
| ones | 3 elements | 510.5 | 80.7 | 6.33× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,672.0 | 896.0 | 6.33× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,136.6 | 179.5 | 6.33× faster |
| sum | 1,024 elements | 1,037.7 | 163.4 | 6.35× faster |
| linalg.det | 32 × 32 | 6,411.1 | 1,008.1 | 6.36× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 11,550.8 | 1,814.7 | 6.37× faster |
| random.uniform | 3 elements | 977.5 | 151.6 | 6.45× faster |
| unique with inverse indices | 512 elements, float64, reversed | 10,947.0 | 1,692.0 | 6.47× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 10,648.0 | 1,642.0 | 6.48× faster |
| Output reuse: amin | 512 × 3, float64 | 8,073.2 | 1,242.8 | 6.50× faster |
| argmin | 3 elements | 682.2 | 104.6 | 6.52× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,871.0 | 896.0 | 6.55× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,872.0 | 896.0 | 6.55× faster |
| ravel multi index | 1,024 elements | 3,645.3 | 554.8 | 6.57× faster |
| round | 3 elements | 591.1 | 89.9 | 6.58× faster |
| unique: return index | 8 elements | 2,427.8 | 368.9 | 6.58× faster |
| diagflat | 3 elements | 2,199.1 | 331.5 | 6.63× faster |
| linspace: dtype=int64 | 8 samples | 2,856.5 | 428.7 | 6.66× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,971.0 | 896.0 | 6.66× faster |
| ones like | 3 elements | 674.6 | 101.1 | 6.67× faster |
| argsort | 3 elements, non-monotonic | 772.1 | 115.7 | 6.67× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,566.2 | 232.4 | 6.74× faster |
| linspace: dtype=float64 | 8 samples | 2,492.6 | 368.9 | 6.76× faster |
| searchsorted | 3 elements | 562.9 | 82.9 | 6.79× faster |
| zeros like | 1,024 elements | 840.5 | 120.8 | 6.96× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,269.0 | 896.0 | 7.00× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,573.0 | 796.0 | 7.00× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,573.0 | 796.0 | 7.00× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,573.0 | 796.0 | 7.00× faster |
| linspace: dtype=bool | 8 samples | 2,672.1 | 378.9 | 7.05× faster |
| outer | 3 elements | 1,056.6 | 149.6 | 7.06× faster |
| allclose | 1,024 elements | 10,081.5 | 1,420.9 | 7.10× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,369.0 | 896.0 | 7.11× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,369.0 | 896.0 | 7.11× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,672.0 | 796.0 | 7.13× faster |
| linspace: endpoint=False | 8 samples | 2,133.6 | 299.1 | 7.13× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,586.3 | 222.3 | 7.14× faster |
| ptp | 3 elements | 1,275.4 | 177.4 | 7.19× faster |
| linspace | 1,024 elements | 2,839.5 | 394.2 | 7.20× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,242.5 | 171.8 | 7.23× faster |
| linspace: retstep=True | 8 samples | 2,313.2 | 319.1 | 7.25× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,772.0 | 796.0 | 7.25× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,772.0 | 796.0 | 7.25× faster |
| isneginf | 3 elements | 747.9 | 101.6 | 7.36× faster |
| cumsum | 3 elements | 966.7 | 129.9 | 7.44× faster |
| 3D vector squared distance | pre-existing rows | 538.3 | 71.4 | 7.54× faster |
| zeros like | 3 elements | 630.0 | 83.1 | 7.58× faster |
| Arguments: interp period | 8 elements | 4,980.1 | 646.6 | 7.70× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,170.0 | 796.0 | 7.75× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 22,553.2 | 2,901.5 | 7.77× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,611.2 | 207.1 | 7.78× faster |
| isposinf | 3 elements | 928.8 | 118.8 | 7.82× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,270.0 | 796.0 | 7.88× faster |
| tile | 1,024 elements | 2,208.7 | 276.4 | 7.99× faster |
| interp.unordered | 1,024 elements | 37,013.8 | 4,598.9 | 8.05× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,626.7 | 202.1 | 8.05× faster |
| prod | 3 elements | 883.3 | 109.7 | 8.05× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,445.7 | 179.4 | 8.06× faster |
| nansum | 1,024 elements, finite/NaN | 3,901.5 | 483.6 | 8.07× faster |
| any | 3 elements | 1,415.9 | 173.3 | 8.17× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 23,994.0 | 2,931.3 | 8.19× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 23,998.9 | 2,921.4 | 8.21× faster |
| squared distance | 3 elements | 561.9 | 68.3 | 8.23× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,318.0 | 2,951.2 | 8.24× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,667.2 | 202.1 | 8.25× faster |
| amax | 3 elements | 827.1 | 99.7 | 8.30× faster |
| 2D vector squared distance | pre-existing rows | 548.5 | 66.0 | 8.31× faster |
| mean | 1,024 elements | 1,609.4 | 193.0 | 8.34× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,009.0 | 239.3 | 8.40× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,014.0 | 239.3 | 8.42× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,130.6 | 2,981.2 | 8.43× faster |
| amin | 3 elements | 835.4 | 97.7 | 8.55× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,160.5 | 2,941.3 | 8.55× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 25,285.1 | 2,951.3 | 8.57× faster |
| cumprod | 3 elements | 869.6 | 101.0 | 8.61× faster |
| sum | 3 elements | 870.5 | 100.3 | 8.68× faster |
| interp.periodic | 3 elements | 4,991.0 | 569.0 | 8.77× faster |
| indices | 2 × 2 | 1,579.6 | 178.9 | 8.83× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 25,953.2 | 2,921.3 | 8.88× faster |
| fabs | 1,024 elements | 1,842.4 | 202.1 | 9.12× faster |
| clip | 3 elements | 1,245.3 | 133.1 | 9.36× faster |
| Output reuse: mean | 8 × 3, float64 | 2,081.4 | 222.3 | 9.36× faster |
| roll | 1,024 elements | 4,103.7 | 437.6 | 9.38× faster |
| 3D vector length (norm) | pre-existing rows | 674.4 | 71.6 | 9.42× faster |
| nansum | 3 elements, finite/NaN | 2,080.9 | 220.8 | 9.42× faster |
| linalg.norm | 3 elements | 699.8 | 74.2 | 9.43× faster |
| linspace: array endpoints, axis=1 | 512 samples | 13,749.3 | 1,445.7 | 9.51× faster |
| Output reuse: any | 512 × 3, float64 | 4,420.5 | 464.8 | 9.51× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,404.8 | 252.6 | 9.52× faster |
| 2D vector length (norm) | pre-existing rows | 680.3 | 71.0 | 9.58× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,667.5 | 277.9 | 9.60× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,744.9 | 179.5 | 9.72× faster |
| cross | 1,024 × 3 | 14,980.4 | 1,534.6 | 9.76× faster |
| any | 1,024 elements | 1,454.8 | 147.1 | 9.89× faster |
| 3D vector distance | pre-existing rows | 922.3 | 92.8 | 9.94× faster |
| distance | 3 elements | 965.8 | 96.9 | 9.97× faster |
| all | 3 elements | 1,031.0 | 103.2 | 9.99× faster |
| 2D vector distance | pre-existing rows | 931.8 | 92.5 | 10.07× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,248.6 | 697.9 | 10.39× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 16,860.4 | 1,602.4 | 10.52× faster |
| mean | 3 elements | 1,477.0 | 137.4 | 10.75× faster |
| Output reuse: all | 512 × 3, float64 | 4,890.4 | 434.5 | 11.26× faster |
| sort | 1,024 elements, non-monotonic, repeated | 16,148.9 | 1,423.5 | 11.34× faster |
| linalg.det | 3 × 3 | 1,356.7 | 116.1 | 11.69× faster |
| Output reuse: std | 8 × 3, float64 | 4,824.6 | 404.2 | 11.94× faster |
| Output reuse: var | 8 × 3, float64 | 4,602.4 | 384.0 | 11.99× faster |
| random.randint | 3 elements | 2,384.0 | 195.1 | 12.22× faster |
| determinant | 3 × 3 | 1,287.2 | 104.5 | 12.32× faster |
| normalize | 3 elements | 1,059.1 | 83.3 | 12.71× faster |
| unique: return counts | 8 elements | 4,362.1 | 339.0 | 12.87× faster |
| 3D vector normalization | pre-existing rows | 1,057.2 | 81.7 | 12.94× faster |
| 2D vector normalization | pre-existing rows | 1,057.9 | 81.2 | 13.03× faster |
| Arguments: unique equal nan | 8 elements | 4,353.8 | 333.4 | 13.06× faster |
| linspace | 3 elements | 2,230.7 | 170.0 | 13.12× faster |
| roll | 3 elements | 3,796.9 | 275.9 | 13.76× faster |
| argwhere | 3 elements | 1,388.1 | 100.1 | 13.87× faster |
| nanmin | 3 elements, finite/NaN | 1,526.6 | 109.1 | 13.99× faster |
| linspace: array endpoints, axis=1 | 8 samples | 6,725.0 | 478.6 | 14.05× faster |
| mean method: out | 512 × 4 × 3, float64 | 25,923.2 | 1,804.6 | 14.37× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 26,033.0 | 1,784.7 | 14.59× faster |
| Arguments: var ddof | 8 × 3, float64 | 4,863.9 | 333.4 | 14.59× faster |
| mean function: out | 512 × 4 × 3, float64 | 26,033.0 | 1,774.7 | 14.67× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 26,032.9 | 1,759.8 | 14.79× faster |
| tile | 3 elements | 1,861.1 | 123.8 | 15.03× faster |
| Arguments: var correction | 8 × 3, float64 | 4,712.4 | 313.2 | 15.05× faster |
| Array protocol: contains | 3 int64 elements | 890.8 | 59.2 | 15.05× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,020.5 | 333.4 | 15.06× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,527.7 | 498.5 | 15.10× faster |
| Arguments: unique options | 8 elements | 7,550.9 | 485.0 | 15.57× faster |
| Arguments: var dtype | 8 × 3, float64 | 4,682.0 | 298.0 | 15.71× faster |
| Arguments: std dtype | 8 × 3, float64 | 4,934.7 | 313.3 | 15.75× faster |
| Arguments: std correction | 8 × 3, float64 | 4,934.6 | 313.2 | 15.76× faster |
| nanmax | 3 elements, finite/NaN | 1,550.3 | 94.5 | 16.41× faster |
| sum method: out | 512 × 4 × 3, float64 | 24,138.6 | 1,375.9 | 17.54× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 24,168.5 | 1,356.0 | 17.82× faster |
| sum function: out | 512 × 4 × 3, float64 | 24,766.7 | 1,341.1 | 18.47× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 24,921.2 | 1,336.0 | 18.65× faster |
| Output reuse: ptp | 512 × 3, float64 | 14,893.4 | 717.4 | 20.76× faster |
| std | 3 elements | 4,859.1 | 210.2 | 23.12× faster |
| unique | 3 elements | 4,479.5 | 186.3 | 24.04× faster |
| isclose | 3 elements | 7,734.4 | 276.9 | 27.93× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 17,531.2 | 565.8 | 30.98× faster |
| unique: axis=0, return index | 8 × 2 | 13,654.5 | 428.7 | 31.85× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 18,834.3 | 558.3 | 33.74× faster |
| unique: axis=0, return counts | 512 × 2 | 123,997.8 | 3,669.1 | 33.80× faster |
| unique: axis=0, return counts | 8 × 2 | 15,439.3 | 438.7 | 35.19× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 137,433.1 | 3,848.6 | 35.71× faster |
| unique: axis=0, return index | 512 × 2 | 130,364.1 | 3,320.2 | 39.26× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 180,954.0 | 4,597.4 | 39.36× faster |
| allclose | 3 elements | 10,025.5 | 133.4 | 75.15× faster |
| 3D vector cross product | pre-existing rows | 9,607.8 | 82.9 | 115.90× faster |
| cross | 3 elements | 10,020.2 | 85.4 | 117.33× faster |
| Array protocol: repr | 3 int64 elements | 12,333.0 | 91.2 | 135.23× faster |
| coplanar | 4 points | 12,316.4 | 46.5 | 264.87× faster |
| coplanar | 1,024 points | 648,879.0 | 897.7 | 722.82× faster |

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
